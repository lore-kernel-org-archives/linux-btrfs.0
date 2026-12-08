Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693331;
	b=SKVvb/Viy5BBLehOY1ikLRxrL3mukmQmCj5BMfRgu3LkMCRL2RZsK5TkL89x4ixlfHK1
	 2/XZYbtrrMDB00BSFIuLkkPxf5rVNCbVqPBlrslIt/VKZqy+wpr2SvqxwEoACn7OGM0x6
	 8NUTsxfe6poJFrTsxBWYCSDka2SUMzDFH6XXD310k85fi9wRBy98et9FGKQY3n19ublyb
	 KatDBWH6Zxnp2YnPIB1/agdDqmCOTEHG1yjDi2aVaZLhcUrWDv1Jzk9huWpiNacUwXxAS
	 IAnUeQW7YF7wH9vykcl/DxYHh9t0YLqW6YZquh4FKsXDJt0sxUQNxbHff+R1X8zkT2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693331;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ggXrXYGuLFUxCUcdC7vTpDjiI5k+g1vyDn3UXV2PnSw=;
	b=qKj4QD2Ov4N/fO8vS3XL1tEzBvJSPRxQnpXV7p2hU/S20joAHZP0zvGPJru/bysnekZY
	 JzRyJrJ44yeaoYVW9ijitWL2iQNS/D9qSbmUDyxRxSAF1/xULXR7aWSW/po+HQVD+RhcL
	 Ej0Nyf8DWSIaC5CoDnK4Sj3u5C1/z8bCcrUQPu5H5hid9D7/OsXtqJT99WRlaDp30MFPd
	 SDXfXBSktYxdY08fu0+0t5qRFE1mTZlSk+xFA7CUAsbDU1f3/43tDekR4r78/B2Nc3PKZ
	 BRsACEgYVEyPHaIEKN/H5xv7M2siwRMAGFI/aJisTFVarr6GE0DG8GfkzwHrLhVtqSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epcuYIPh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4F2606A32D;
	Tue,  8 Dec 2026 01:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epcuYIPh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796693331;
	b=IjfdNH0Ai873+Hk1qmjoUl7lbFchx0OQnn3I0pq3l3iKVE84XcUo8As5xJWojHEZFJX/
	 71BE30RkIYVrTXr9sbS3unAY8NYRelcnhq7oQIDqFf92oOBN1X4YusCslR1BtrwsB0Xv7
	 XrSWIKQql63aOEiSwZzgXOOVwF1mYv73/lWd8+d8GFWhzAmxYNkc8qpwvAW4YBWoSn+LY
	 j8qQQpCVqdWoyY3IM0AnJ/gj+xx4tnc0fDtfNAbhav2AZc7P7dgwQmbHK+2dmT1QFgew1
	 6Domw0UOdR58+Q/uVMEPZdmCSf9y8MVm+vhiaX6KYa8uNzed5Qc2CTblF9PGlRFVaRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693331;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ggXrXYGuLFUxCUcdC7vTpDjiI5k+g1vyDn3UXV2PnSw=;
	b=Hrt5ac6+vk/lgJblwUqvfesHc8tKd5wBtz1YMuX9JyWhki9IxIEGSuWpRxfA6dqXbR7r
	 q9fZ0fuwEXwyTTuzK+N1ts9y8nnFjgbF6wrPAnucbGIreN/eRpo4SWooFCdobvDx+eoKq
	 ZWvAEkQztcH+mIFQxuLftnTpzUcH9ZdVOfie3ZcfdfpnGS9UgE2rMJ4rSo4QBudEfkXCJ
	 undNbPQvv6n6aP30ni5wset3tx/3KY7o1iShnz6OHd6WFJXDZfY/Lg4s+dV6f/7hnDrB0
	 Qe2qsYPef5JyoYgX+QORqX30JDKlZvgX1Ivz4S/o8X7HXX1WLcl9a7c7UsDrdRnnKtw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E8C81F00A04;
	Tue,  8 Dec 2026 01:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693331;
	bh=ggXrXYGuLFUxCUcdC7vTpDjiI5k+g1vyDn3UXV2PnSw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=epcuYIPhAjnnfPr1ce601UhTSkLOoleDc5lqQ6DbXi/QFKR7vyhJOee3Lz7uF9sNS
	 llivDd2VTSpteQRdCtuw+3ONlcutdUafMXXuXdH/sLRhHwVJt9o8EvEzRFClse2iYI
	 5uH4kGIJoUPXDNt3+sW4+Uf4uontzY1aMQ+IjlGNnepdenWelolcXP0EPFy/XHrgVH
	 YRImYMmm/pQgHW1ldiVAg8duEWUEJMJchlIVgmvqB+06vDh0oCm9t8GSe7W61uNeQM
	 0vc/AMRjCUGS0UNuP79468GSEsos90FVoQFX44vvMqCj8IiSI0GhItPiWXHpuW2kGX
	 egof6I8iXW5GQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22C575105A;
	Tue,  8 Dec 2026 01:28:50 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:28:49 +0100
Subject: [PATCH v3 1/4] btrfs: test that a direct IO rewrite does not keep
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
Message-Id: <20261208-btrfs-dio-cow-rewrite-v3-1-2d3a7df21a38@proton.me>
References: <20261208-btrfs-dio-cow-rewrite-v3-0-2d3a7df21a38@proton.me>
In-Reply-To: <20261208-btrfs-dio-cow-rewrite-v3-0-2d3a7df21a38@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6488;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=sz5n8dGAHz1A0fRkUDn/7N7qu5xtUPv2ugM4Q9B89Xk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx2ACFqIob+6YIyv2ffu1TSZZXbXrh7o9lWftWSzXKX
 N19LVWlo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABORecXwv6JA/c+JW7Gzlts5
 sT0rnDZTt8SxVFJX5s0kY+Xza4/zCDMyNEWvtrloaNXsm5RQ8E2jSVPt17QzmYnO0au9rlzaPv8
 sNwA=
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
 tests/btrfs/366     | 116 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/366.out |   9 ++++
 2 files changed, 125 insertions(+)

diff --git a/tests/btrfs/366 b/tests/btrfs/366
new file mode 100755
index 00000000..2ed3a2dc
--- /dev/null
+++ b/tests/btrfs/366
@@ -0,0 +1,116 @@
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
+echo "Extent items after the random writes: $(count_file_extent_items "$ino")" \
+	>> "$seqres.full"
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
+max_extents=$((size / (1024 * 1024)))
+if [ "$nr_extents" -gt "$max_extents" ]; then
+	echo "file has $nr_extents extent items after the rewrite, expected at most $max_extents"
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


