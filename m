Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796413246;
	b=T4aNDTueCyUDCoKhcUhpSfVxGSfmZ7qsOZsEOzd0t07O8KbPesZPIdPBW/QnJDwC+jao
	 sOCl1DXQWPGN4s9y6jQs1FlUxGXLREjOdP+rKcMkTub9q2Hpl1IqazIQCzXy5BcJcr2Ez
	 5aMKN7ZMAFUqnFazUwazfWSZBflyDKTQu3KT3rN8xZIiBesL9tEnw7aIMaPbMlKrBXWZq
	 zQy/nPBPyD0cW2ZUPOCjB5hMK7UJJBFNhL2kWLRtslOvKVbM6lAsGTJgjfE0EnLiCxejf
	 SffrM90q+YZoJLbM1Ht4LytRTUzct4ADzuyWpoZIvGQCnaIzM4lUns13FMxpLGixDfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413246;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6zfChSiL+N9vjAejOvWOzZUYb3Gon7QtVruDw1PvHbg=;
	b=p4+IDe2Hhapy54Iy5bBcenN783heN2pnId81XTXKQ0CVNxJh0ivnX0bF8fZU9+gNw/Kj
	 nq17oLYi8dW0tEtzC3yKvNNKUZ3GfzvwYQ44mIO2IO5kddn2KcSoRTbimCQSZIkUYAsi9
	 SN3dXZvR+KB9x50qex2F58qMVpZNcYsUnP4NRwjzhSneHanKeBTE7sv80nYO/UZ7eGlqo
	 3GVXC2PoyuX1SJwQCf2LJei6+bklBDbGXYjdlzyi2fnL5Pm1t7czLEPpebJzVYbZdCgEE
	 R4q4J6ZlD3WHHCM3N12ZY/iqfaLBbQ5IY1tUtIBy7cdK06SvPCvmpRU866cU3GMWNbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGuC5XoU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3556C606A330;
	Fri,  4 Dec 2026 19:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGuC5XoU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796413245;
	b=Dobi50VQBEjqgibVLaU1mwzqq4aH7KACDq6mexfWkdBGsbch+uVzDm9/+/GnEJxHjgzk
	 hUwhci1LEk1kxKVumhXcTjGx7MikkiV9aK92TZR6ym/5SOYP/0FaZ/7hOO8FAZpRs3Ro6
	 I5/bw6yRthyRxOUasbpdU6csCuWZm/2SuO9T8ji2Okb/GYwE42FrXHappMXmuiThlhnVU
	 vswPQAeJTvIEcbQiYkuYZMbXZFWK/M4TUsCsejLoyvmvrRU+l6vaXVg2FKqI6p/X6m5u6
	 Tq8gucXTQF2CkiSp+Kxaq3hHMDCDSVrcRpv08SP+ZGZQ5YYTwK+mUiy+5zMz5jyLmBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796413245;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6zfChSiL+N9vjAejOvWOzZUYb3Gon7QtVruDw1PvHbg=;
	b=sHkLgsaU5k/N1oPAmh8O2ZdwtGGVp8NVbY7+tBoN+is4UYgSwSYof7c0n0RjRzNTxS7m
	 HXUwqb4fjKb6OCfXfWEoB5cgk9LZIdufArgLl2ICYudIHj/+Lsu/XVjT8LfDNG12MyOAp
	 ZaXmrww8cTHvViS+dKa1gubujbZvSRrjTy9tBlZgJ19HZhvuEoVsyG0aW7J2xDuMDUsw3
	 JCcR+5cLQTy8Gnv5O+ERbydnoGylerhEG/1+cyCvodJeLLqJMTtuMCNTyRc70hA2uS63n
	 tdvYsH2aU6z6+2FEwV+Z5Kxm9rMXwnS1a65wvMHaAp7rFjEFDjRBOj23X4VnTMQhvxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF50A1F00A11;
	Fri,  4 Dec 2026 19:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413245;
	bh=6zfChSiL+N9vjAejOvWOzZUYb3Gon7QtVruDw1PvHbg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IGuC5XoUw92clDs+vscjNpjvJ4UXT/zZ3iYXcKlnBCxd153eOQHnusbyowsnmPipY
	 Ir7asusvqMvNQUO+cu6MkzOIE3dUfPJyp3J+WTaxUrPzbQ3PVVZpiwaIyZRcYb47Jb
	 6VsrD9vAFTPTumNEun3l5atE/t24NoSDHXhdKcn8wYpvkte6t6ehO/Zp2VM5f6bL6T
	 QvOQcHC6Iiy1RHXc+YsdzcHWT8Aa/+dkmnBindwfFJR7NH1mcqo6qw8hvb6+yuYDno
	 jKjQHjCsYg18CfzzGYWWWNy4tY9Pwa+LoNTw9Zc9rX3249Ca8pvNxl6rY67w8nIHrT
	 7yTyVCzRMndMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5FE604DC54;
	Fri,  4 Dec 2026 19:40:44 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 04 Dec 2026 20:40:44 +0100
Subject: [PATCH] btrfs: test that a direct IO rewrite does not keep old
 extent boundaries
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
Message-Id: <20261204-btrfs-dio-cow-rewrite-v1-1-b3cd036def18@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CIBBFr9LM2olAjaJXMS6ADu24ADOgbdL07
 lJdvp//3gqFhKnArVtB6MOFc2qgDx2EyaWRkIfGYJQ5a6NO6KvEggNnDHlGoVm4EkbbW3Ulqy8
 9QXNfQpGXX/f++HN5+yeFusf2h3eF0ItLYdqnLDxyOsYsmGipsG1fjd6FDJsAAAA=
X-Change-ID: 20261204-btrfs-dio-cow-rewrite-f83809e8173e
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6447;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=daRGe8+XQcyHVtWERpimCy/2EjeFCr6Vm1u2kwgEgVU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxhcetApj/iEUGTM8V3lrPxv2tlNzp9ahJz6h4O39n8K
 l9duYM7SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCMJH1DxgZ+lwrzn++9+jpVJuN
 u4OfPvtpFBdjcuQe54+vb/z02G37njP8la7VEdM5Mf3qq+DWQzeOf2I4uXapyJPX5w+e2/S2n3t
 5Li8A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Test that a sequential direct IO rewrite of a file that small random
direct IO writes have fragmented gets one extent per write again, instead
of one new extent per old one. Since 7.3 direct writes to files with data
checksums no longer fall back to buffered IO, so on such a kernel the
rewrite keeps all 2048 file extent items of the fragmented file, and every
write pays for one extent allocation per old extent.

Also test that a direct write that starts in a regular extent still fills
the preallocated extent that follows it in place, which a fix must keep.

The extent items are counted with dump-tree, not fiemap: fiemap merges
extents that are next to each other on disk, and the small extents of a
split rewrite usually are.

This exercises a regression fixed by the following kernel patch:

  btrfs: do not split COW direct writes at old extent boundaries

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
The kernel fix is posted to linux-btrfs@ at the same time:
"btrfs: do not split COW direct writes at old extent boundaries"
https://lore.kernel.org/r/20261204-btrfs-cow-dio-extent-split-v1-1-7d0b7e2b2bc6@proton.me
The hash in _fixed_by_kernel_commit gets filled in once it is merged.

Results on btrfs for-next d7a35bfad4, 3 runs per kernel: the test fails
without the fix (all 2058 file extent items stay after the rewrite) and
passes with it (8 items). On misc-next 4927a8fb73 it also failed on a
variant of the fix that writes over the preallocated extent with a new
one. btrfs/365 is taken by two patches on the list (Filipe Manana's
rename exchange test and Karthick Kumaran's fileattr test), so this is
366; renumber as needed.
---
 tests/btrfs/366     | 101 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/366.out |   7 ++++
 2 files changed, 108 insertions(+)

diff --git a/tests/btrfs/366 b/tests/btrfs/366
new file mode 100755
index 00000000..05815b90
--- /dev/null
+++ b/tests/btrfs/366
@@ -0,0 +1,101 @@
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
+	# dump-tree reads the committed tree from the device.
+	$BTRFS_UTIL_PROG filesystem sync "$SCRATCH_MNT"
+	$BTRFS_UTIL_PROG inspect-internal dump-tree -t 5 "$SCRATCH_DEV" | \
+		grep -c "key ($ino EXTENT_DATA "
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
+	cmds+=(-c "pwrite -S 0xcd $((i * blksz)) $blksz")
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
+prealloc_bytenr=$(_btrfs_get_file_extent_item_bytenr "$SCRATCH_MNT/bar" 1048576)
+echo "Preallocated extent at disk bytenr $prealloc_bytenr" >> "$seqres.full"
+
+# One direct write over both extents. It must COW the regular extent and
+# write into the preallocated one, not allocate new space for it.
+$XFS_IO_PROG -d -c "pwrite -S 0xcd -b 2M 0 2M" "$SCRATCH_MNT/bar" \
+	>> "$seqres.full"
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

---
base-commit: 71641219a506ac62bfa231592394265ca812670e
change-id: 20261204-btrfs-dio-cow-rewrite-f83809e8173e

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


