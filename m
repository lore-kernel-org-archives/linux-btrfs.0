Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.189.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960227;
	b=ldVkxuNUez+cCBecFyMZjNW51DE8IXJFlmkmF7IRfVT9c2XrX1Vi+qUWMBdx0F31ni8a
	 ReSqK8a3TAvTP5EaYAZEUiSyXQW5yuq3EEg6tlr4Pf4t8mICl8Eyd60ifFVuDAYCiI7gQ
	 jhTuZABa3q/9C+GHfnE3cSdo9o56iw1yJn5H5eqWiLldwPGjU9BiWqY4+vTarKuEdg/b3
	 Tcw1abk9xlcJLgpffEcH/Ih/lcWYduRLkw3VUJAkDVptomuwm5OHX27SCSb1wZuqfV/CR
	 UeIInzSOZMQlQ550vnCFI2t8r8avO2gH1eNVbZ8/gELATtoDqp6vQAfhNRu6mnYshdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960227;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VaNAb0cNU5d3g9lJWiKkU5DDs6STp5CPrkeAXqGkrdg=;
	b=wqaSX4SwgsdO5VxeMpvEaWh1c+YJl1vCVlnVdeTyuqJmQcJQE91Ttyml3UH48uv/3CdH
	 BuwGMQbBA/3Ms/DgiXaU/cNUCF2Yy+zJG7FhyYMxPuQeLCMor8NAa9cE3ab8H2s/ZoSPu
	 o8RFecta0N+Do+H/oIw2E20bz0pt8RWxUVcH/RJAmk0gDvGZKozpDCMurflTTx8ILwZU1
	 4vkIyvshvTAifnZ2PE6REnhfva5RDNph5INHwpBlAXYQ7f/RSn98Ce2zHc/0CMzE5MjpH
	 fXH1J2nd4mIS2oU+O643q9K1tKFBerPs6KfGgH9Hl6l1k5Cex+EniY/h8LwyzFrLjZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iodev.co.uk;
	spf=pass smtp.mailfrom=iodev.co.uk;
	arc=none smtp.remote-ip=46.30.189.100
Received: from iodev.co.uk (iodev.co.uk [46.30.189.100])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD893606A31C;
	Sun, 29 Nov 2026 13:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD893606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iodev.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iodev.co.uk
Received: from localhost (unknown [79.116.217.174])
	by iodev.co.uk (Postfix) with ESMTPSA id 46D2B5F0BBF;
	Sun, 29 Nov 2026 14:43:30 +0100 (CET)
From: Ismael Luceno <ismael@iodev.co.uk>
To: fstests@vger.kernel.org
Cc: Ismael Luceno <ismael@iodev.co.uk>,
	linux-btrfs@vger.kernel.org,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>
Subject: [PATCH 2/3] btrfs/362: balance frees dead bytes after random overwrites
Date: Sun, 29 Nov 2026 14:43:05 +0100
Message-ID: <20261129134315.11987-3-ismael@iodev.co.uk>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129134315.11987-1-ismael@iodev.co.uk>
References: <20261129134315.11987-1-ismael@iodev.co.uk>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A file that is overwritten at random keeps dead bytes in its extents until
they are relocated. Write a 256 MiB file, overwrite 600 random 4 KiB blocks
at fixed offsets, balance, and check that no data remains allocated beyond
the file size and that the content is unchanged.

The test needs a kernel that relocates only the referenced bytes of a data
extent.

---
 tests/btrfs/362     | 89 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/362.out |  2 +
 2 files changed, 91 insertions(+)
 create mode 100755 tests/btrfs/362
 create mode 100644 tests/btrfs/362.out

diff --git a/tests/btrfs/362 b/tests/btrfs/362
new file mode 100755
index 0000000..29e0756
--- /dev/null
+++ b/tests/btrfs/362
@@ -0,0 +1,89 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# FS QA Test No. btrfs/362
+#
+# A data balance should free the dead bytes of a file that was partly
+# overwritten at random.
+#
+# A 256 MiB file takes 600 random 4 KiB overwrites at fixed offsets. After the
+# balance no data may remain allocated beyond the file size, and the file
+# content must not change.
+#
+. ./common/preamble
+_begin_fstest auto balance
+. ./common/filter
+
+_require_scratch_size $((3 * 1024 * 1024))
+
+MB=$((1024 * 1024))
+
+# Data used is the "Data used" value of "btrfs filesystem df -b". The test file
+# is the only file on the filesystem, so data used beyond its size is dead
+# space that a balance should have freed.
+_scratch_used()
+{
+	$BTRFS_UTIL_PROG filesystem df -b $SCRATCH_MNT | \
+		$AWK_PROG '/^Data/ { sub(/.*used=/, ""); print $1 }'
+}
+
+# bytes of data used beyond the file size
+_dead_bytes()
+{
+	local size=$(stat -c %s $1)
+	echo $(( $(_scratch_used) - size ))
+}
+
+_balance()
+{
+	_run_btrfs_balance_start $SCRATCH_MNT >> $seqres.full 2>&1 || \
+		_fail "balance failed"
+	sync
+}
+
+# 32 chunks of 2 MiB, each synced so it becomes its own extent. 1 MiB in the
+# middle of each chunk is then overwritten: the live ends of neighbouring
+# chunks touch, so a balance can merge them.
+_chunked_layout()
+{
+	local f=$1 i
+	: > $f
+	for i in $(seq 0 31); do
+		dd if=/dev/urandom of=$f bs=2M seek=$i count=1 conv=notrunc \
+			>> $seqres.full 2>&1
+		sync
+	done
+	for i in $(seq 0 31); do
+		dd if=/dev/urandom of=$f bs=512k seek=$((i * 4 + 1)) count=2 \
+			conv=notrunc >> $seqres.full 2>&1
+	done
+	sync
+}
+
+_scratch_mkfs >> $seqres.full 2>&1 || _fail "mkfs failed"
+_scratch_mount
+
+f=$SCRATCH_MNT/random
+dd if=/dev/urandom of=$f bs=1M count=256 >> $seqres.full 2>&1
+sync
+# 600 offsets in 4 KiB units over the 256 MiB file, from a fixed seed
+for off in $(awk 'BEGIN { srand(42); for (i = 0; i < 600; i++) print int(rand() * 65536) }'); do
+	dd if=/dev/urandom of=$f bs=4k seek=$off count=1 conv=notrunc \
+		>> $seqres.full 2>&1
+done
+sync
+md5sum $f > $tmp.before
+
+_balance
+md5sum -c --quiet $tmp.before >/dev/null || _fail "content changed by balance"
+dead=$(_dead_bytes $f)
+echo "dead bytes after balance: $dead" >> $seqres.full
+[ $dead -eq 0 ] || \
+	_fail "$dead bytes allocated beyond file size after balance, expected 0"
+
+_scratch_unmount
+_check_scratch_fs
+
+echo "Silence is golden"
+status=0
+exit
diff --git a/tests/btrfs/362.out b/tests/btrfs/362.out
new file mode 100644
index 0000000..0ff4090
--- /dev/null
+++ b/tests/btrfs/362.out
@@ -0,0 +1,2 @@
+QA output created by 362
+Silence is golden
-- 
2.56.0

