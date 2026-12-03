Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305295;
	b=J2V/YnMbZdOnNgJfmxUwIEc14SwZpOfAIiiWCJsE0yxt7B9fWo2AVwr45GZRguKfWaW/
	 rdimJ4Wt2IQZu6W+zqkbOWbAFxD0OL2D2sgyf3vs4lIdbmf+ig8D/73k7jrPJiVS/bkji
	 hLafcE9IJy6TDrAANeFPYtTnkrZj4u2TnNzpjcUjecEGOhAjCigLxfxc/3KgG/pVG5Gic
	 12pa6E6EIIxoTuKhwM6k2bLwshLgL+qZ4Ji0mCImK+msMo7IK0F+NVIRqrymcpsSj20V9
	 joqfCcrXJa8sQS0pUApTDmHw5U0nlszFTziF31CIJHESJfl77BmUXroz8cbDx4Hm71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305295;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2EUGkgE8UCPurqijwMnfRhjfNejQPfOC2iURIy2ra1w=;
	b=cyLzqbFtoqVCiNgOgKlXT6bh9+8kwegZUiaRuxhhyhzA75E8Npw/mmTnzs1u8iNkG1wk
	 MmKVZ7EPpcxw9iBFpCAHlYevnwh8VxALBPNRKhPTu5RJ+xc55euOBamTBfvQvNgm6/wtX
	 0IWiK5vB9hYvpxKV7rjwTyfzrpi4Yr5fnEjU58hS77FWFvyvPzlDJW8/umoZVs/fwxZ57
	 2mHSoFTPBc4LIoknMSe/TNIqkten/Xcg1jd9N2i9dzV+UVm47Ufv5sJPsV0Jv0BvNGHOm
	 jlDrcWP2m/Z/Ss/q6CDVidkqzJ88yvVKmSXi4paNDGTTLGlbXXzhQRTKbUJ+eX4BvhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3MaAuG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2845B606A682;
	Thu,  3 Dec 2026 13:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3MaAuG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341821F0089C;
	Thu,  3 Dec 2026 13:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305295;
	bh=2EUGkgE8UCPurqijwMnfRhjfNejQPfOC2iURIy2ra1w=;
	h=From:To:Cc:Subject:Date;
	b=a3MaAuG0JtRfkpQ+0cNmjwpgNOI/ORpsj5um5Q17+H2bTEieISd9Sf/dCy46SuhXR
	 lkIHGyiuODlXhQD7tGb/4/UdZio0DZPIszUd1M4j/DoCTHVtVmaAonjtZ11cJJI3sV
	 0wdYb+GqRcY25frZC3QZsk/ZDh4I5x+Y5gKdD5C0tlbMtGGfjs8rgmaUtMLV09ekQr
	 FuleYTo5XNk+RhBzzvqs48ArAX1SRfyUTr+j2jAQYrqoQLF7DCS/cGO24gp5X9VK2H
	 rGTIzLuwy2BpMtkK7S+vquPKak13HqXM97nzKMTQIP0tIu0gmVvadXaDwfGXWPth87
	 0wz1+8HNBtliw==
From: fdmanana@kernel.org
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH] generic: test fsync of file written with direct IO after inode eviction
Date: Thu,  3 Dec 2026 13:41:28 +0000
Message-ID: <6b753eda6aa996301d0ed075f305f1927459046a.1796305225.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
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

From: Filipe Manana <fdmanana@suse.com>

Test writing data to a new file with direct IO, then evict its inode
from memory while its parent directory's inode is still in memory (not
evicted), then fsync the directory and the file. After a power failure
we expect the data we wrote before to be in the file.

This exercises a bug in btrfs fixed by the following kernel patch:

  btrfs: fix fsync of an evicted file logged only as existing

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 tests/generic/901     | 70 +++++++++++++++++++++++++++++++++++++++++++
 tests/generic/901.out |  7 +++++
 2 files changed, 77 insertions(+)
 create mode 100755 tests/generic/901
 create mode 100644 tests/generic/901.out

diff --git a/tests/generic/901 b/tests/generic/901
new file mode 100755
index 00000000..ba1dcf18
--- /dev/null
+++ b/tests/generic/901
@@ -0,0 +1,70 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 SUSE S.A.  All Rights Reserved.
+#
+# FS QA Test 901
+#
+# Test writing data to a new file with direct IO, then evict its inode from
+# memory while its parent directory's inode is still in memory (not evicted),
+# then fsync the directory and the file. After a power failure we expect the
+# data we wrote before to be in the file.
+#
+. ./common/preamble
+_begin_fstest auto quick log
+
+_cleanup()
+{
+	_cleanup_flakey
+	cd /
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+. ./common/dmflakey
+
+_require_scratch
+_require_odirect
+_require_dm_target flakey
+
+_fixed_by_fs_commit btrfs xxxxxxxxxxxx \
+	"btrfs: fix fsync of an evicted file logged only as existing"
+
+_scratch_mkfs >> $seqres.full 2>&1 || _fail "mkfs failed"
+_require_metadata_journaling $SCRATCH_DEV
+_init_flakey
+_scratch_mount
+
+# Create our test directory and persist it.
+mkdir $SCRATCH_MNT/testdir
+_scratch_sync
+
+# Create a file with some data inside the test directory.
+# We use direct IO to trigger the original bug in btrfs, because it ensures
+# that when we fsync the file later, there will be no ordered extents.
+$XFS_IO_PROG -f -d -c "pwrite -S 0xab 0K 64K" $SCRATCH_MNT/testdir/foo | _filter_xfs_io
+
+# Keep an open file descriptor on our directory while we evict inodes. We just
+# want to evict the file's inode, the directory's inode must not be evicted.
+exec 73< $SCRATCH_MNT/testdir
+
+# Evict all inodes, except the test directory since it's open / being in use.
+echo 2 > /proc/sys/vm/drop_caches
+
+# Fsync the directory first.
+$XFS_IO_PROG -c "fsync" $SCRATCH_MNT/testdir
+
+# Now fsync the file, it should persist the data we wrote and the previous fsync
+# against the parent directory should not skip persisting the data.
+$XFS_IO_PROG -c "fsync" $SCRATCH_MNT/testdir/foo
+
+exec 73<&-
+
+# Simulate a power failure and replay the log/journal.
+# Our file should exist and with all the data we wrote.
+_flakey_drop_and_remount
+
+echo "File data after power failure:"
+_hexdump $SCRATCH_MNT/testdir/foo
+
+# success, all done
+_exit 0
diff --git a/tests/generic/901.out b/tests/generic/901.out
new file mode 100644
index 00000000..bb9f8d3c
--- /dev/null
+++ b/tests/generic/901.out
@@ -0,0 +1,7 @@
+QA output created by 901
+wrote 65536/65536 bytes at offset 0
+XXX Bytes, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+File data after power failure:
+000000 ab ab ab ab ab ab ab ab ab ab ab ab ab ab ab ab  >................<
+*
+010000
-- 
2.53.0

