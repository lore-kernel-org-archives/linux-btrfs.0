Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836802;
	b=22R1L9tQBZmN8w1wkstN2XqUp3w8KL5GTvkanlfR5B4ke5Kmx/KlUUsXM5bYMpCcpoNA
	 Wai66FiJa26x4rtiUxPvLD/8cX76ROAn4N3PRJcl+J/uI1wTRflDcnCnJiI3D72MwHEcj
	 l9DeId0LxVIQcZqWTwaAeRcmleYWf6Ual74NlRIKbsCr3BdwXx7wK4gy65LMEiB3FeYmT
	 sAzKq+Hok8osVOiQWu28m6v9wLRgT0nOCinvysqmxryn2xIDjtGvIG8+0wVFGV4Yj4Nip
	 oZU5B/NcgMvxovyc0/8Gk/eQhcdNm1DrSZL251ejKEzec/6T7CUYXG6Fw0giJGOOp1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836802;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A1ykoVOAKzW8ahXhP6DD850z8ym6e1wNusphCP63ZHU=;
	b=J9DuVQ96DUuzcHllqNzz5O/gKgQj44m3kfqo9wZfxSLZ4MPhmhsNQt4EUb93RxE1Lg7T
	 FVpg6eIBLAhAhtLMpoKt21yba6+8hWjJ3xgyzGIXvwg4Myjc6MXrNWf2Qs00bbdL4Cr41
	 Ub+wdeMeYXLH3/RymoM0ZwfgrDNPWBSIQ+sNielUemjdcIzEd8rH7ZZWAPlw0DPyqyNod
	 b5/S+mVb+2tfyBknOdZW3+a9/bL86xTGMaXx8sMGE6L7NL1L0WBeTp5+rZnViJ/AsKDWX
	 Kg1Q6XfLsgipt3MRrotNz9AqtrurI2tZBPoS7j6u3LflH6BA5Xa5v19yAKhI1KYo6WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eg9u/hML";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84012606A31A;
	Mon, 21 Dec 2026 07:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eg9u/hML
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836802;
	b=dv/s6HrIsNH8xONfl7/yGmcMs88KCnNR7kjs9QrYn+03vnfRll9UNAg1IZu612PjMNhR
	 mQgg9Rjm8HGv8+35QGK2E3urHt7OVIJw8xXMdBku8MdZi99J5//NdiDmEUgk1HEImsfyx
	 /XycD8skerTaMyqs/u7tCxlf6XO0ZJYmF/JvO4enoGBBsIbrXa8cbKG5Wp+wF9Sz5KLqS
	 wjeB2jGQeQlcH4LcSy97DsGDQpxACGU8Vjuv9gN9XSPHDmsvzEXxkembNBXGKMpJ5pPV8
	 cy9QHyqL+l4OSOdggI7yifroCPgGJeVLYUB1a23T0VNpQMlQJnhpRYTQJKjKnMi0rGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836802;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A1ykoVOAKzW8ahXhP6DD850z8ym6e1wNusphCP63ZHU=;
	b=bSCiZOw7f0MqGxgoQo4LFB5vE7JYYV+4fnwxFt+e0D6d55ki1JgX+/QoOarIGmHXFb2U
	 axLNZP1VO62h9G9Ho2DwOB/AJbftKYlA9c4KXX5Wa0Xz/IFTvIHnIB83cEbHZt903r0pa
	 Td/yFl7BoS/cwHjmGCb0jOYXhkSra04KsGt1SxIGNa0iRyZYvIdcd+puaw2NwDPpvQDvN
	 NLYhLNei1HHp6ZVtiyTVec5C6IUP1iBFByvyBivJLtqYQpkcvFky0hlUskCtFu+PggmAl
	 ylW7FBMxe7osmZfBpIfCUN/uoXZBRO4tSeyhU2zZS/h9HbpqV+7P21hFu0lNO9r3JwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7175B1F000E4;
	Mon, 21 Dec 2026 07:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836802;
	bh=A1ykoVOAKzW8ahXhP6DD850z8ym6e1wNusphCP63ZHU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eg9u/hMLTsM3EM8PU9bqto2YukZobfiBvHSDBWP8UNyEAXcSP7TFb4BuJl23Im+O1
	 MB2Om0EyZZh6XY+C20//709zZfBIb48K3bhn2PO58VadUG9Q+T6+ipP/BF23sGotu1
	 Lv3kkh+CpL/6mCIOQjcsio0FYvf1uhiPANIgVoUNexpDsnzRW8KHEnyfcWrdvQVG3b
	 XWAiP/JmVi0GcdVix2BvPrqMcIFsGxX5asnRC5DZCaGggq6UaXxjbWeuepUUZFn4nm
	 AkQItlhxb9YBAvVRQRxI9FdAELqrH6hauEvSpwVf/ti4LcWdlkqnDbbqrpMYY8PyAr
	 TTVE26Hml53ZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 020E055FE7;
	Mon, 21 Dec 2026 07:06:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:06:40 +0100
Subject: [PATCH v5 1/4] btrfs: test that a direct IO rewrite does not keep
 old extent boundaries
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-btrfs-dio-cow-rewrite-v5-1-241007f7ff21@proton.me>
References: <20261221-btrfs-dio-cow-rewrite-v5-0-241007f7ff21@proton.me>
In-Reply-To: <20261221-btrfs-dio-cow-rewrite-v5-0-241007f7ff21@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6714;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=JaaXsvxXF2/t4H0gK1CsIetyO8GYZLTiTuuQ1DZNTcY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8/9T7SU/Gaoq60t98ro69dEeqbtpPtx5h6v3/f6wh
 GHh4l+bOkpZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCRq2mMDD9CKp2Cg25V3RVs
 YYyrWhyYf2Kjz7TtzYp3gide3SzfYsrI0Hv9hfycq6YxF5T+9rXNOsjarsFsZrLmsG5jz5EFZzf
 /5QIA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Test that a sequential direct IO rewrite of a file fragmented by small
random direct IO writes allocates one extent per write instead of one
per old extent. Since 7.3, checksummed direct writes no longer fall
back to buffered IO, so on an unpatched kernel the fragmented file of
2048 file extent items still has 2048 after the rewrite, against 8 with
the fix.

Also test that a direct write starting in a regular extent still fills
a following preallocated extent in place. Extent items are counted
with dump-tree because fiemap merges extents that are adjacent on disk.

This exercises a regression fixed by the following kernel patch:

  btrfs: do not split COW direct writes at old extent boundaries

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/btrfs/366     | 119 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/366.out |   9 ++++
 2 files changed, 128 insertions(+)

diff --git a/tests/btrfs/366 b/tests/btrfs/366
new file mode 100755
index 00000000..54c78252
--- /dev/null
+++ b/tests/btrfs/366
@@ -0,0 +1,119 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ernest Borowski.  All Rights Reserved.
+#
+# FS QA Test 366
+#
+# Test that a sequential direct IO rewrite of a file that small random direct
+# IO writes have fragmented gets large extents again. Direct IO COW writes
+# used to end each mapping at the end of the existing extent, so the rewrite
+# allocated one new extent per old one and the file stayed fragmented. Also
+# test that a direct IO write that starts in a regular extent still fills the
+# preallocated extent that follows it in place.
+#
+. ./common/preamble
+_begin_fstest auto quick rw prealloc
+
+_require_scratch
+# shellcheck disable=SC2119 # the block size argument is optional
+_require_odirect
+# Zoned btrfs has no preallocation and limits extents to the zone append
+# size, which can be smaller than the 1M writes.
+_require_non_zoned_device "$SCRATCH_DEV"
+_require_btrfs_command inspect-internal dump-tree
+_require_xfs_io_command "falloc"
+# Compression would make extents of at most 128K, and with nodatacow the
+# random writes would not fragment the file at all.
+_require_btrfs_no_compress
+_require_btrfs_no_nodatacow
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: do not split COW direct writes at old extent boundaries"
+
+# Count the file extent items of a file on the unmounted scratch device.
+# Fiemap is no use here: it merges extents that are next to each other on
+# disk, and the allocator places the small extents of a split rewrite next
+# to each other. The pattern matches leaf items only, not the keys that
+# internal nodes print for their children.
+count_file_extent_items()
+{
+	$BTRFS_UTIL_PROG inspect-internal dump-tree -t 5 "$SCRATCH_DEV" | \
+		grep -c "item [0-9]* key ($1 EXTENT_DATA "
+}
+
+_scratch_mkfs >> "$seqres.full" 2>&1 || _fail "mkfs failed"
+_scratch_mount
+# foo is 8M and written twice, bar is 2M: 64M leaves room for metadata.
+_require_fs_space "$SCRATCH_MNT" $((64 * 1024))
+
+blksz=$(_get_block_size "$SCRATCH_MNT")
+size=$((8 * 1024 * 1024))
+nr_blocks=$((size / blksz))
+
+# An 8M file written with 1M direct writes.
+$XFS_IO_PROG -f -d -c "pwrite -S 0xab -b 1M 0 $size" "$SCRATCH_MNT/foo" \
+	>> "$seqres.full"
+ino=$(stat -c "%i" "$SCRATCH_MNT/foo")
+
+# Overwrite every other block with direct IO. Each write gets a new extent,
+# so the file has one file extent item per block after this.
+cmds=()
+for ((i = 0; i < nr_blocks; i += 2)); do
+	cmds+=(-c "pwrite -S 0xcd -b $blksz $((i * blksz)) $blksz")
+done
+$XFS_IO_PROG -d "${cmds[@]}" "$SCRATCH_MNT/foo" >> "$seqres.full"
+# dump-tree reads the tree from the device. Unmount first, so that it sees
+# all of it and no blocks that an earlier dump-tree left in the page cache
+# of the block device.
+_scratch_unmount
+nr_extents=$(count_file_extent_items "$ino")
+echo "Extent items after the random writes: $nr_extents" >> "$seqres.full"
+max_extents=$((size / (1024 * 1024)))
+[ "$nr_extents" -gt "$max_extents" ] || \
+	echo "file has only $nr_extents extent items after the random writes"
+_scratch_mount
+
+# Rewrite the whole file sequentially with 1M direct writes. Each write must
+# get one extent, not one per extent it replaces.
+$XFS_IO_PROG -d -c "pwrite -S 0xef -b 1M 0 $size" "$SCRATCH_MNT/foo" \
+	>> "$seqres.full"
+_scratch_unmount
+nr_extents=$(count_file_extent_items "$ino")
+_scratch_mount
+echo "Extent items after the rewrite: $nr_extents" >> "$seqres.full"
+if [ "$nr_extents" -lt 1 ] || [ "$nr_extents" -gt "$max_extents" ]; then
+	echo "file has $nr_extents extent items after the rewrite, expected 1 to $max_extents"
+fi
+
+# A file with a 1M regular extent followed by a 1M preallocated extent.
+$XFS_IO_PROG -f -d -c "pwrite -S 0xab -b 1M 0 1M" -c "falloc 1M 1M" \
+	"$SCRATCH_MNT/bar" >> "$seqres.full"
+# The helper runs dump-tree on the mounted device; the mount cycle drops
+# what an earlier dump-tree left in the page cache of the block device.
+# shellcheck disable=SC2119 # the mount options argument is optional
+_scratch_cycle_mount
+prealloc_bytenr=$(_btrfs_get_file_extent_item_bytenr "$SCRATCH_MNT/bar" 1048576)
+echo "Preallocated extent at disk bytenr $prealloc_bytenr" >> "$seqres.full"
+[ -n "$prealloc_bytenr" ] || _fail "no file extent item at 1M"
+
+# One direct write over both extents. It must COW the regular extent and
+# write into the preallocated one, not allocate new space for it.
+$XFS_IO_PROG -d -c "pwrite -S 0xcd -b 2M 0 2M" "$SCRATCH_MNT/bar" \
+	>> "$seqres.full"
+# shellcheck disable=SC2119 # the mount options argument is optional
+_scratch_cycle_mount
+bytenr=$(_btrfs_get_file_extent_item_bytenr "$SCRATCH_MNT/bar" 1048576)
+if [ "$bytenr" != "$prealloc_bytenr" ]; then
+	echo "extent at 1M has disk bytenr ${bytenr:-none}, expected the preallocated $prealloc_bytenr"
+fi
+
+# Check the data and the sizes after reading them back from disk.
+# shellcheck disable=SC2119 # the mount options argument is optional
+_scratch_cycle_mount
+echo "File foo:"
+_hexdump "$SCRATCH_MNT/foo"
+echo "File bar:"
+_hexdump "$SCRATCH_MNT/bar"
+
+# success, all done
+_exit 0
diff --git a/tests/btrfs/366.out b/tests/btrfs/366.out
new file mode 100644
index 00000000..39173ee4
--- /dev/null
+++ b/tests/btrfs/366.out
@@ -0,0 +1,9 @@
+QA output created by 366
+File foo:
+000000 ef ef ef ef ef ef ef ef ef ef ef ef ef ef ef ef  >................<
+*
+800000
+File bar:
+000000 cd cd cd cd cd cd cd cd cd cd cd cd cd cd cd cd  >................<
+*
+200000

-- 
2.56.1


