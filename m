Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327438;
	b=mn+xg0huFHQbEvtmtimCIQC88R0oLc3TqMBbbTwMDYcet7Vl6wlNGj/JOngNGVwJEcd8
	 hm8gC4tqT93AhCLq/v84QfIvVtdehkt5mzGiMtT2LXePFs4OoXjvqLnKAqureQ/Um8MTF
	 DSNs+Ab0LQCvjoXcBeKwELYsxCxU6OIUHkKzkM+sW5ANtYnpLlxnNQiLXIdkT8ShE7Fdh
	 i2tC8uShpqr6Z6UrGRlXsDvN+g9ekluQi+ILjY0es66lC0YP+bO4/lyhzptScKZheBiKh
	 BVlDOkyNf74+1QsnKht806r+mQR2ZAvJ0as7ruL7q3lwhzfWDzFhfHgGwzf37cYjpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D7Moe6o12co/egQNRIAI2DfQ9otLJn1fVBkcz5xqTZE=;
	b=eoBgTyznmbtpKs4gu09SA+unjCRk+Iok03SlgiZmj1RwsfxtjavtirFSuMW0JOorLb2K
	 og31P9vHnTQwp3PCNzei7aw2cTuHiON/Q5CZLXjP1L/HjS9aA2DoLKo5fpoOe/XuwDdw0
	 YUasrO+SSxyfGxWxWOCeDzP6skiL2/AMb+REs5Z/sjgPqW/vRVGOWPyIlNite7f+it6q2
	 I7QDUj1SrK6VwS6E7dPYaFX2qcaRo9zwLF20ZCvLUNj9gP2Z3MBJlUj9XOdlPC8KQn0a8
	 rkp5lbrQ9hzJGNnEukj0l+pJBKNkyMhos8S6ckr09ZIog/pJE9KCOlRVyOa0GNcV93w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8GB2njA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D198A606A32C;
	Thu,  3 Dec 2026 19:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8GB2njA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95BDB1F0092C;
	Thu,  3 Dec 2026 19:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327438;
	bh=D7Moe6o12co/egQNRIAI2DfQ9otLJn1fVBkcz5xqTZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h8GB2njA8Hx9EbAx7PxfKY0wSvnz4383IHjM3u/VH8FrXV+j7Y2hOOiOAd5lx+CaD
	 hP4X1JySJN+XYISo+7ExZTJraTAuotl4dybcRdZWAv2MLvkYZuLUFX043rc4IMoaNl
	 TsZh+OMT1oQleu+QB9rZVsObGSxjSChkdbW4Vq2F8phQxrcBAVGeXAAiY0uR5bjsAB
	 1sExBDDQZaNM/dHdWTWUNeap/RYA0kgFkyh+/BkIW2PpQgtoXo/iR4JPEANTFHwMrL
	 TMdw2aiXTHQk0sxedeWHIAhYmY+paofvI7TlpjTgcopO3L2i0+kKLEPU61BvlLK8l9
	 EKxLkHmkbP2+A==
From: fdmanana@kernel.org
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH v2] generic: test fsync of file written with direct IO after inode eviction
Date: Thu,  3 Dec 2026 19:50:30 +0000
Message-ID: <ccf7ea4b1f1b955a83525cd91b3702ecba35bfef.1796327047.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <6b753eda6aa996301d0ed075f305f1927459046a.1796305225.git.fdmanana@suse.com>
References: <6b753eda6aa996301d0ed075f305f1927459046a.1796305225.git.fdmanana@suse.com>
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

v2: Pass -b 64K to the direct IO write, otherwise it could fail on
    some fses when their block size is greater than 4K.

    Close the file descriptor in the _cleanup function, necessary
    in case the test is interrupted.

 tests/generic/901     | 72 +++++++++++++++++++++++++++++++++++++++++++
 tests/generic/901.out |  7 +++++
 2 files changed, 79 insertions(+)
 create mode 100755 tests/generic/901
 create mode 100644 tests/generic/901.out

diff --git a/tests/generic/901 b/tests/generic/901
new file mode 100755
index 00000000..ac407316
--- /dev/null
+++ b/tests/generic/901
@@ -0,0 +1,72 @@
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
+	exec 73<&-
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
+$XFS_IO_PROG -f -d -c "pwrite -S 0xab -b 64K 0K 64K" \
+	$SCRATCH_MNT/testdir/foo | _filter_xfs_io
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

