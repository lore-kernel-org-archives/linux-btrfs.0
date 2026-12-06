Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796580930;
	b=mS33szEb7z+E7+sKhbrpOvMgWepWZO7ofzvUFHAz0i0AMAGh6CERo4JJS1P30eQ+w8bq
	 vFVx5HlJdIFrnH4dKG7WjY/nphYXkwAeiBsHCABImb1U3FSInN3g9cWellCxk8dCp7zEc
	 lkGLVbzvRX5glT21IZdcyfB6BASGrMv2ukk3B3ACd/vDtkDMfX03wOTGDT72ZeaKy7UAr
	 unOlf9KINyD8AUgoAZpm2Cc+NivqcerzN6w6Md9ODAhbAdXBRrObM8qk4uY56J0WAtqDt
	 FSMb0Y8NRtV10KHF7r58OA4X+MnFk/zRDN4LiWNYFFDafGKC0+ymM3QOiFFeCmEBsUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580930;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=riDrv15/xCnN8I6xqzxvfNBt7xzo4Aqr2LJFU2iw7Qg=;
	b=Ym1/nK2Gv0auur5Oecx0bXijperQt/bjm9kBMcQBn+PkGz6LJk01qLsSNH6dtT674jua
	 pfwxZ2Qo/X+oEA+4pp+EdajBVTOiSO50H8qQZEIOCyeY+kBVuygDgOgLNwZLRrZYOQubb
	 QQme6YEyqvygT/H5IAyHYgiVg0q72sHq7QRItEh608X69xx4cmJo0y6CYzj2bSXYYNljg
	 XNqbi6RT5eZ6qz1+g9gdW48JWvGKE+vGooVE8GzB/X3jcEdNqhATOU/fIGoW99vcOiav5
	 CzbVfmzlhYCZ7Kfr/OLFF51HOQsCjK/2+BVWGN94ewtPlQQYrT5/X7+gth9CIteRL4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDgGiJmM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0E2606A33D;
	Sun,  6 Dec 2026 18:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDgGiJmM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796580930;
	b=t1lh7/5DLGbos+FDwTvH1BqIEAiAs8sFMr57Y2JjntGTD5r/t72t0wITLLsUmFKGQE82
	 5t14QpTAw1A9ngJX3ZZljZxFikzia3xV9Hraq44Z8ZhRdDEcPVUO36U/yXdW/uljQZkVy
	 My+agitINQUxMiTJeZamhbK4sxLLJdjL+ijCF3jIc7/Zl1jQaAYHjQjOMVQn0L0rryjZm
	 6NVObkkL3T+DUmCmMjyinzcftgaVlUpEP9nnh3UhHQ4hrgXfb1tHgC4uX+0GFRzO19xNZ
	 RZT0A6u2WfhLgRec5XQL8mlwdLhgB0ZfnXNw1obnOCNpa4yeuSqqqO2BdzLmFZZF0qg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796580930;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=riDrv15/xCnN8I6xqzxvfNBt7xzo4Aqr2LJFU2iw7Qg=;
	b=V8PDSDyMRYLKipgvruooRxS1RHS+w/+p1GRUj3xyIGvJXFcnySNQ8/4Bka2rI/zQB5WV
	 FIqjVqg3u8JUExHz6uyPuTbXxUdzhTMbyRL9OPIyCvNqtZLmAkN/pEc0/Tkddn/77AT8i
	 VhbKK13H/z/9zF/SXA0eeh6odp72QWCbTShTCM6/JhH958ElkoKFJxPEM0D+f2FryGHxj
	 FicR8PawunYTNMBzC+Mrp/1OsTD4xRx0TREr6Wa5KBTNkW5sevPmt+f/he1uODWjuODK9
	 kgG/x2qzZdL0C+GeMVFk17mUwRl7/LKkh8oSzr7tZv3rvdMoq0qtg7Yu63L0u3SUKnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EAD6A1F0093B;
	Sun,  6 Dec 2026 18:15:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580930;
	bh=riDrv15/xCnN8I6xqzxvfNBt7xzo4Aqr2LJFU2iw7Qg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VDgGiJmMq2yg4kRz3YTOv+f4agXGekskfspgWgwFPXZa7Bnc0QDGwQn4d0sG4WwOu
	 sWYggv6YxAtCO/LUUs00+X/cXsHvkLgLeSIQZR2YjEsOe+8u9jcpGvTsimx3Yjl9e4
	 z283q+aWNVz0kX0pYuXg3hI0YlIx4WymNE9n8mKbtVIt+qeS64FNNdnmwdFLkBINyI
	 whI2jUnl1/n6gokC1x8M1sgsjtoHFIIDMN6Eub7/LTjGpFhyxV/JkRyC3EU0WooUux
	 QDg2P1MDeucifg7KSMNU0fi+CUbPHMyNcg6KjvtiNwsLP17OfZniNy2JXheuTFyybu
	 a4c2FOgL3OAHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7AE7150851;
	Sun,  6 Dec 2026 18:15:28 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 19:15:28 +0100
Subject: [PATCH v2 1/3] btrfs: test that a direct IO rewrite does not keep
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
Message-Id: <20261206-btrfs-dio-cow-rewrite-v2-1-0cf467e5a845@proton.me>
References: <20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me>
In-Reply-To: <20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5837;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=q/bWJ7L/3zEHpcn/cZGWD95ckj96FYbK3nMJdprDNtA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzRZfZbWvR4TL8p/HmfWvvHV3ua1dSAaH2VbPWf3z9lt
 i/Vnjajo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABPZEMjIsGPi7/Cjr6wYp/99
 1iPaur7b+Y/NGe6b+rrGHuY7Nf6/XMHIsPrEi3/mcoe7jLJnnGEy69sWnl7Fdt1UP/Vk/rcQu/p
 //AA=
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
2048 file extent items still has 2058 after the rewrite.

Also test that a direct write starting in a regular extent still fills
a following preallocated extent in place. Extent items are counted
with dump-tree because fiemap merges extents that are adjacent on disk.

This exercises a regression fixed by the following kernel patch:

  btrfs: do not split COW direct writes at old extent boundaries

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/btrfs/366     | 113 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/366.out |   7 ++++
 2 files changed, 120 insertions(+)

diff --git a/tests/btrfs/366 b/tests/btrfs/366
new file mode 100755
index 00000000..91031208
--- /dev/null
+++ b/tests/btrfs/366
@@ -0,0 +1,113 @@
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
+# Count the file extent items of a file. Fiemap is no use here: it merges
+# extents that are next to each other on disk, and the allocator places the
+# small extents of a split rewrite next to each other.
+count_file_extent_items()
+{
+	local ino
+
+	ino=$(stat -c "%i" "$1")
+
+	# dump-tree reads the tree from the device. Unmount first, so that it
+	# sees all of it and no blocks that an earlier dump-tree left in the
+	# page cache of the block device.
+	_scratch_unmount
+	$BTRFS_UTIL_PROG inspect-internal dump-tree -t 5 "$SCRATCH_DEV" | \
+		grep -c "key ($ino EXTENT_DATA "
+	_scratch_mount
+}
+
+_scratch_mkfs >> "$seqres.full" 2>&1 || _fail "mkfs failed"
+_scratch_mount
+
+blksz=$(_get_block_size "$SCRATCH_MNT")
+nr_blocks=2048
+size=$((nr_blocks * blksz))
+
+# A file of 2048 blocks written with 1M direct writes.
+$XFS_IO_PROG -f -d -c "pwrite -S 0xab -b 1M 0 $size" "$SCRATCH_MNT/foo" \
+	>> "$seqres.full"
+
+# Overwrite every other block with direct IO. Each write gets a new extent,
+# so the file has 2048 file extent items after this.
+cmds=()
+for ((i = 0; i < nr_blocks; i += 2)); do
+	cmds+=(-c "pwrite -S 0xcd -b $blksz $((i * blksz)) $blksz")
+done
+{
+	$XFS_IO_PROG -d "${cmds[@]}" "$SCRATCH_MNT/foo"
+	echo "Extent items after the random writes:" \
+		"$(count_file_extent_items "$SCRATCH_MNT/foo")"
+} >> "$seqres.full"
+
+# Rewrite the whole file sequentially with 1M direct writes. Each write must
+# get one extent, not one per extent it replaces.
+$XFS_IO_PROG -d -c "pwrite -S 0xef -b 1M 0 $size" "$SCRATCH_MNT/foo" \
+	>> "$seqres.full"
+nr_extents=$(count_file_extent_items "$SCRATCH_MNT/foo")
+echo "Extent items after the rewrite: $nr_extents" >> "$seqres.full"
+max_extents=$((size / (1024 * 1024)))
+if [ "$nr_extents" -gt "$max_extents" ]; then
+	echo "file has $nr_extents extent items after the rewrite, expected at most $max_extents"
+fi
+
+# A file with a 1M regular extent followed by a 1M preallocated extent.
+$XFS_IO_PROG -f -d -c "pwrite -S 0xab -b 1M 0 1M" -c "falloc 1M 1M" \
+	"$SCRATCH_MNT/bar" >> "$seqres.full"
+# The helper runs dump-tree on the mounted device; unmounting drops what an
+# earlier dump-tree left in the page cache of the block device.
+_scratch_unmount
+_scratch_mount
+prealloc_bytenr=$(_btrfs_get_file_extent_item_bytenr "$SCRATCH_MNT/bar" 1048576)
+echo "Preallocated extent at disk bytenr $prealloc_bytenr" >> "$seqres.full"
+
+# One direct write over both extents. It must COW the regular extent and
+# write into the preallocated one, not allocate new space for it.
+$XFS_IO_PROG -d -c "pwrite -S 0xcd -b 2M 0 2M" "$SCRATCH_MNT/bar" \
+	>> "$seqres.full"
+_scratch_unmount
+_scratch_mount
+bytenr=$(_btrfs_get_file_extent_item_bytenr "$SCRATCH_MNT/bar" 1048576)
+if [ "$bytenr" != "$prealloc_bytenr" ]; then
+	echo "extent at 1M has disk bytenr ${bytenr:-none}, expected the preallocated $prealloc_bytenr"
+fi
+
+# Check the data after reading it back from disk.
+_scratch_unmount
+_scratch_mount
+echo "File foo:"
+od -A n -t x1 "$SCRATCH_MNT/foo"
+echo "File bar:"
+od -A n -t x1 "$SCRATCH_MNT/bar"
+
+# success, all done
+_exit 0
diff --git a/tests/btrfs/366.out b/tests/btrfs/366.out
new file mode 100644
index 00000000..a78c3307
--- /dev/null
+++ b/tests/btrfs/366.out
@@ -0,0 +1,7 @@
+QA output created by 366
+File foo:
+ ef ef ef ef ef ef ef ef ef ef ef ef ef ef ef ef
+*
+File bar:
+ cd cd cd cd cd cd cd cd cd cd cd cd cd cd cd cd
+*

-- 
2.56.1


