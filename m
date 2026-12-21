Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842843;
	b=Ocbb+tm5ro/+lyq/beoODkEVbof/IUzthfPhWQGakucxo6Jor4UbTL/zjIlKFkkgXXLO
	 SEd24MgqI/ph0XkjxgZM/zHaSyiyhPem55wJC818j2BM2P65zinLxxvJuvgsVWlocEqSS
	 9dTZ8P/9Xm3t4e4xKddzyxSTTc6EoLTu37OnTfexEN+F/FwCgtZHiSNTduYqIQbqq6zmT
	 P3Ccsb+niPg3QfSplmrsy+rNF9GXIMF6FDm9hymn9BhIfTfj19uOR5fMNhbidF/dvUgZe
	 uzlkKMWea/eRKCTiqbVhcaN1xUtQ2fjBKe1E/U4795t+w+3Dzj6gZ5UlfFAMPsBRCPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842843;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A1ykoVOAKzW8ahXhP6DD850z8ym6e1wNusphCP63ZHU=;
	b=iiiFvRsKd3YGFUlj7s5ePDzWN8CL0752mzo5UGNyXdgd5LpftRtvKiSidolnWVIHvwzg
	 DLw4dJ2aOULVuIbqupYaE0vytlLe1ajJmif0up+Pu0dnBTqvbQ1FhVYrkiV2rwS+vPxKh
	 yvJK2kRGAvWvJZ9dRGqBvRKI1Xda09Oc3fYJe4TnNf4eCSbFMSChTjZrGsrHBzRCNDA5c
	 uAfi85z0txOrAMMB6MjjycnXlYf7+v/eE4641oNEDnlVtk6eGZgFHG96pEgkCfqkSFCl7
	 7F0B5JwNEbxV1UNNvYbr8lHiHBOzZnFIUfKWYv80RNX+QrOAMIe/06zA+zzea5zR6Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5k37QfQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C57606A31A;
	Mon, 21 Dec 2026 08:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5k37QfQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842843;
	b=XwpYPMhs3DeSFO+dJ48jEc6p2wtZP9GUtllXhT0fVjzfOCE9Gnp1GNaxfDr/akUriwbk
	 SmcAysCfxi7L37a9CNvmAEDSYg8A29vVkHtp7nbnOXE6IEGT0khLPctmJIUrdNeY7Sea4
	 tDONF/CWJ+qMQ5fKtOa4oSaYG3QbA0E/UJ+O5ruV18S8DBJFc8IXN94dKQdI2WH0Was7j
	 0DpPfV7+SSHEQneVnSG6WsqlvzBUqy5WAUmSOd7u4X01NcSh2zu8YHVNUUGs8NjdiIHao
	 uko4tMweAqeogygb8uwYukZ2drNlugBWgvYvmf4OgXHK/yaxAu+S0juqvQmiCFDtd3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842843;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A1ykoVOAKzW8ahXhP6DD850z8ym6e1wNusphCP63ZHU=;
	b=XuP2GRA2uXHpTnOFUR9UjtLzFeNSxitp7LBu4doWZzn6elDgGiAl9dkxNMAVg/eJmsBI
	 pqeY3eQnozDBW2Cr0mrlOogXLlbeERxXHgBqongrI2W9wh2j+FsaI4aQU+NOQ1e3cIhqm
	 bm6I/lAgmvID8uLBSUGMTLVhEfDe9MAwzPyb+WRxd2U11h25ZDHg10mPsMwl67aGIBVyh
	 DJY5PuMq4UNyL2ObNVxYPL5rL0ZMXK6VKbh54ixYkDQz9wjZnEk8mRN5WKiFNb37qHuLe
	 yf22fNB21cKIhP9OmsUtvXy/gUPtz/nPVTK1MBZFURCt72QgNBSVIm8P027Y/VWe49w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A8AF1F000DA;
	Mon, 21 Dec 2026 08:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842843;
	bh=A1ykoVOAKzW8ahXhP6DD850z8ym6e1wNusphCP63ZHU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S5k37QfQl2OA0YKNRnN185kFwv8F3RDAr6DOKaVQgDceaJu0+O1Kro4iQtokbdAdI
	 Avch1F1zYqrMPlRG1LnoI0Dskm9kr3IOU8/LgUc/wc+YmS/zzAsQsVZwHLnoBSwlVZ
	 qEDchqZph//3f9SYbnC8rYc5+tZI0zzulPWxvsL6NUmI42bM4TwdJaaywnZCmPh3iO
	 Ur/nZzhqk2bmrCXFYJ0YjuQ1uMpIWzk7r37SYWrioZdrPJUc8eHZQ8EzLmCMioPWff
	 svSloy4/TydwkhHaV1VnYAiR7gbFOOP76xYI6B70HVE/bU7r/sjhNyW16TqcJ0hmxY
	 HiMuOrbX2JWYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9073A5611D;
	Mon, 21 Dec 2026 08:47:22 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:47:21 +0100
Subject: [PATCH v6 1/4] btrfs: test that a direct IO rewrite does not keep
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
Message-Id: <20261221-btrfs-dio-cow-rewrite-v6-1-00f4ae09f255@proton.me>
References: <20261221-btrfs-dio-cow-rewrite-v6-0-00f4ae09f255@proton.me>
In-Reply-To: <20261221-btrfs-dio-cow-rewrite-v6-0-00f4ae09f255@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6714;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=JaaXsvxXF2/t4H0gK1CsIetyO8GYZLTiTuuQ1DZNTcY=;
 b=kA0DAAoWcwdpo3piFP8ByyZiAGso55mh8P4XkCV2bYiWE3BKyyibvRQkPZoGd49D5yAEQifNq
 Yh1BAAWCgAdFiEEiP/YVExU9vKmXiqOcwdpo3piFP8FAmso55kACgkQcwdpo3piFP9uBQEAhOZg
 QJy83ES3IjjgC8mA+F0O0b8zlpf25hm8QspD7UMBAMyuvemZN1h/evHJ+T5pKfg14axyZ45QrXL
 bgDmP6TED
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


