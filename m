Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.189.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959805;
	b=S5gsQpoJh+FTpY+wGd1+GgRCiYAV8NAy9HRuwAdInKzCtRydFCzyma5Rr2BbePMvAdK4
	 WmBoVpqQsNTokUXnKOwMflqIPJrCvML1qO4seIl6AhJOILgViMz+2s7jh2nFxJPWZBPno
	 qSTqaaL/umvmPcL2fE+AtlCMAldWEUmUYODAF0jv/25eJ0kdZOLfZYnmtMKkj+DQt4uRk
	 PePr6OIAoGoYLXoGVpcYlqxkSsMX0gli4ztCQvfT/CVli7lS/GMdE7wAc59iPZ9NkWcZB
	 FFQZWI0T9/Xj+zxKC35nLGvzX6fgnOXWuP1eXh2KMA0SzuC1FoGs1tG4BByhfTSGSvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959805;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KyUgIZAHQ/sEyZyYbbW08dc46JBeWDg1iJiUdk0f3Jw=;
	b=i/oK+p/YesdU/wvl/6gTwtWCZP/wNK4HMRquUmOqnSm+G393ScN8qC0IoCEOVr+L4Rih
	 bc9votQbPHz4aB8/L1V7lgec5620/bEjplqLL6WP/cb7viUHDeJeHP1LlSpvzLzb9UaZa
	 BmbEKeeOG7iX4/GrKxRD6Fe42lqB7fY03TU2sGQ29bPNX1xYrNLM2Xig+ufjX/rTDE3bW
	 o4HWVtJFJDwik2/hcVEpcmk0vc5a2kJ9C2Lwd70IsB0uB4kmb1xY0ZglD5jlmitxpqfYG
	 nKpE3PemeXYxks6NkLJrPhi6YqJYTwVUDsVSlFB2ZAAG3yX43BYPzTpMrV85u4CQ9Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iodev.co.uk;
	spf=pass smtp.mailfrom=iodev.co.uk;
	arc=none smtp.remote-ip=46.30.189.100
Received: from iodev.co.uk (iodev.co.uk [46.30.189.100])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19B99606A323;
	Sun, 29 Nov 2026 13:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19B99606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iodev.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iodev.co.uk
Received: from localhost (unknown [79.116.217.174])
	by iodev.co.uk (Postfix) with ESMTPSA id 613A35F0BBC;
	Sun, 29 Nov 2026 14:43:24 +0100 (CET)
From: Ismael Luceno <ismael@iodev.co.uk>
To: fstests@vger.kernel.org
Cc: Ismael Luceno <ismael@iodev.co.uk>,
	linux-btrfs@vger.kernel.org,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>
Subject: [PATCH 1/3] btrfs/361: balance frees dead bytes of a partly overwritten extent
Date: Sun, 29 Nov 2026 14:43:04 +0100
Message-ID: <20261129134315.11987-2-ismael@iodev.co.uk>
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

A data balance copies every data extent whole, so bytes of an extent that
no file references are copied along and stay allocated. Check that a
balance of a 64 MiB extent with 16 dead 1 MiB holes leaves no data
allocated beyond the file size, and that the file content is unchanged.
The test first checks that the holes are at least 15 MiB of dead space.

The test needs a kernel that relocates only the referenced bytes of a data
extent. On kernels without that, the 16 MiB of dead space stays allocated.

---
 tests/btrfs/361     | 93 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/361.out |  2 +
 2 files changed, 95 insertions(+)
 create mode 100755 tests/btrfs/361
 create mode 100644 tests/btrfs/361.out

diff --git a/tests/btrfs/361 b/tests/btrfs/361
new file mode 100755
index 0000000..2d8fe5d
--- /dev/null
+++ b/tests/btrfs/361
@@ -0,0 +1,93 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# FS QA Test No. btrfs/361
+#
+# A data balance (relocation) of a partly overwritten extent should copy only
+# the bytes the file still references and free the dead bytes.
+#
+# One 64 MiB extent with 16 dead 1 MiB holes. Before the balance the holes
+# must be dead space (at least 15 MiB). After the balance no data may remain
+# allocated beyond the file size, and the file content must not change.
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
+f=$SCRATCH_MNT/holes
+dd if=/dev/urandom of=$f bs=1M count=64 >> $seqres.full 2>&1
+sync
+for i in $(seq 0 15); do
+	dd if=/dev/urandom of=$f bs=1M seek=$((i * 4 + 1)) count=1 \
+		conv=notrunc >> $seqres.full 2>&1
+done
+sync
+md5sum $f > $tmp.before
+
+dead=$(_dead_bytes $f)
+echo "dead bytes before balance: $dead" >> $seqres.full
+[ $dead -ge $((15 * MB)) ] || \
+	_fail "setup error: $dead dead bytes before balance, expected 16 MiB"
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
diff --git a/tests/btrfs/361.out b/tests/btrfs/361.out
new file mode 100644
index 0000000..bd93aad
--- /dev/null
+++ b/tests/btrfs/361.out
@@ -0,0 +1,2 @@
+QA output created by 361
+Silence is golden
-- 
2.56.0

