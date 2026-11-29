Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.189.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959819;
	b=DutPWCy6F0kua7rbsRl+W1y0EQL/3ufS5Dc22Wun6pTzqZN6rtKJ6IwisxfUYZIfJH2H
	 6yWPaL52rvM++sH+N2my0SSttegUiXV5CJsA7f7W+LpkQXYgn6XckinvmVjxcfF7LY+PN
	 eEm7Bk1lLkF/6s/LVARgFIkp4fC7FbV0u3Nkk+uhGo4W60KNmD73Yz0Fwmsqt0iihy8Bt
	 oZ0BG5VD0k4doGKcYnARIw5+0oGJZxKFPNruoAA7VQWZpVO4LolMCuZCz28K5W4w9joZX
	 mSNI9nI4gxJebAMFxw/GmAouhlvbG0cIqhj29gX5kcbEVEYe8ogqC2LKb9grxxjQwNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959819;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5j+dDenUkpPGLscXQwEBANY7TRxi7pL9/rfzdcI/JMU=;
	b=u6QT7XPHQgq5oA0dQnOcyaWmESl0kS1hBZdxjDyzaW852bJ7ClSA1PvPivQBb8+UnwtM
	 aZ302peJAGRpbxM2muyIL4gi0qQKaVl4ZEi2zkwgVOZDV0yC6bm/u2pMm1mmtgMeUQHU0
	 7Qi58O4pE3+FMef2jtiL5eZTEQjHfSh7AW7sn8MDgZVT+7fRXJey7LIxYRMjsUZXvJqUm
	 o255nvZU7WRLate6fzZ/q7Kkbdh/JqL7WvIOyxirGkwm9Punm/CVnNkw3qt4pM6I43tL/
	 AapjLg5TU7PUdx8WSI1vwaHpsZfutrHtGK3/HABFseFdzuywtV+2Fzqn26HKXcqQhbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iodev.co.uk;
	spf=pass smtp.mailfrom=iodev.co.uk;
	arc=none smtp.remote-ip=46.30.189.100
Received: from iodev.co.uk (iodev.co.uk [46.30.189.100])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6391A606A31C;
	Sun, 29 Nov 2026 13:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6391A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iodev.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iodev.co.uk
Received: from localhost (unknown [79.116.217.174])
	by iodev.co.uk (Postfix) with ESMTPSA id 1C4705F0BC2;
	Sun, 29 Nov 2026 14:43:36 +0100 (CET)
From: Ismael Luceno <ismael@iodev.co.uk>
To: fstests@vger.kernel.org
Cc: Ismael Luceno <ismael@iodev.co.uk>,
	linux-btrfs@vger.kernel.org,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>
Subject: [PATCH 3/3] btrfs/363: second balance frees space pinned by a balance
Date: Sun, 29 Nov 2026 14:43:06 +0100
Message-ID: <20261129134315.11987-4-ismael@iodev.co.uk>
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

A large extent holds its dead bytes until its last referencing file extent
is gone. Write a chunked 64 MiB file that leaves dead bytes in every chunk,
balance it, rewrite the first 80% of the file, and balance again. Check
that no data remains allocated beyond the file size after the second
balance and that the content is unchanged.

The test needs a kernel that relocates only the referenced bytes of a data
extent. On kernels without that, the space pinned by the first balance is
still allocated after the second.

---
 tests/btrfs/363     | 85 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/363.out |  2 ++
 2 files changed, 87 insertions(+)
 create mode 100755 tests/btrfs/363
 create mode 100644 tests/btrfs/363.out

diff --git a/tests/btrfs/363 b/tests/btrfs/363
new file mode 100755
index 0000000..14d499e
--- /dev/null
+++ b/tests/btrfs/363
@@ -0,0 +1,85 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# FS QA Test No. btrfs/363
+#
+# Space that a balance does not free is held by the file until a later
+# balance. A chunked layout is balanced, then the first 80% of the file is
+# rewritten and balanced again. After the second balance no data beyond
+# the file size may remain allocated, and the file content must not change
+# across that balance.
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
+f=$SCRATCH_MNT/pinned
+_chunked_layout $f
+_balance
+dd if=/dev/urandom of=$f bs=1M count=51 conv=notrunc >> $seqres.full 2>&1
+sync
+md5sum $f > $tmp.before
+echo "dead bytes before second balance: $(_dead_bytes $f)" >> $seqres.full
+
+_balance
+md5sum -c --quiet $tmp.before >/dev/null || _fail "content changed by balance"
+dead=$(_dead_bytes $f)
+echo "dead bytes after second balance: $dead" >> $seqres.full
+[ $dead -eq 0 ] || \
+	_fail "$dead bytes allocated beyond file size after second balance, expected 0"
+
+_scratch_unmount
+_check_scratch_fs
+
+echo "Silence is golden"
+status=0
+exit
diff --git a/tests/btrfs/363.out b/tests/btrfs/363.out
new file mode 100644
index 0000000..d03d2dc
--- /dev/null
+++ b/tests/btrfs/363.out
@@ -0,0 +1,2 @@
+QA output created by 363
+Silence is golden
-- 
2.56.0

