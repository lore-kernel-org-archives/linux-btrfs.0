Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836804;
	b=YuHV9F6JGebJLfUTnM+ef0rjPUCGHJzDarfx6YaJLYUho8mP5l4Zsy/XQedSIeAC9dQR
	 JBpQUqHk2/7HeDEXL1QNkY9ynZMhEz/OP7yvDDYBcudrWVXLpuSxAM9dNtBGHSEgOAn3h
	 MiMpg8MBv7xPLNiFYoHfwXolwgCslzkL5E9ewAewb82IKT+c8AMDkxE+Br8tPg6/Z5BsI
	 Kemch6O2Bjci3gWwl/X962qGZlACjhrs/Mf5IQ19byeCWD/TiMUlfTRZbZXdR51n4qGDG
	 I7L0Hbgb7oEcWIVf0Nc9jaL4+ANUFZNoCp7u5EvPoKRwZlPAt5woTMIwWtbrxi6pBjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836804;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OOrADSMmyUGBwO6m/1qvn3B6beZgO/0sb1YHoRvPT/w=;
	b=vI7W+T09c/UzhuPvftBVRxRvwKP4d+hYz3G7N9zIlZuiQHPA24Zh2NsJsTazzdDH8I6z
	 Ze3n9jFSNOXYg8f9bcePKINtomCWndBrNHqClvX/gA1+WCxLvNCurYe1EfLWv1q8Y7s8X
	 u6Ihb2IwXFXmdzEfP8YyxypDOBF4OrmqIQUxjmzxBNJO3AI4bIIWjLWixUo2FKF0jINI7
	 7X6MjwOn4Ix7FMnDzOStH0dle0KjZq3jaeUqUh7sfklMQbDDhGtLCrK5oBhavLeb4s2fm
	 P6/YEi9yk3bgTN2+t8NZkCt+ctWU8pzADdRqfrLOGgnPC0MmTqdC8VoOhGhkGqrejoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yiz/TsqC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3674606A33B;
	Mon, 21 Dec 2026 07:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yiz/TsqC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836804;
	b=EDvm1Sb5XYbWj2zgoiT+8QjQ9rh4p3cFUWdipSWZmuURDlcpZ2ho+Qnph18N9iCvy73R
	 5hFmrlIWn+dDp0FIqK3t+TipYpXjNaOmJ3K2Vrk74BQSZC+bAZlTy2Z0Kea7PHdNt41JO
	 If//h5xW5JAoZROMS84PDpmhcm2tBFgP9Jz1q0nQ+p/B0hZ6WB+f2XxBMVqKzOmF9gq0z
	 d3mYtshWEcYWOziKVZ0+Mf9G5/KV6Wd8ZEK5Jb3pgZtI6x/ybkjGXGFa+vzfwZ1L5nrHy
	 h9T/CN/qjhVcyXjRDAL2LK31Hdo4jb2+YhazmrP+QDHEYRS4RdXazZkyq7AtMtzTTzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836804;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OOrADSMmyUGBwO6m/1qvn3B6beZgO/0sb1YHoRvPT/w=;
	b=r+nQs3dlz2UX0R9PjxMulwGnOJA7V+MmYsZ8XQJXhuFdjfoq3C1ZhISQ9/y7HfE5TvOr
	 TsjeFkIZhguyqeJ25Y3+dtyOGGKZ9DKVtw8vhh8cgUzi7aljQ9Gc0oSMV2VTSApG+Wa6c
	 mstwL93kbs4mQ9pQv4Z4gXddXsl5SYWyCsoCRlq6qPpjyPkx179dRsnbtAhJKWoLGdJJc
	 aIUNBbY637SByxKzlnGBf7zSujl2gd02PKy5ICM67thwS93a0wFBtyJXlYjkJXsHCSFbg
	 SRzDP7b+VCDrKil2tiddDMdceg4xAZ+HBaKqTrNIG8hYWZIsogXj91AbvNXP8ywjFcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 25ABA1F000DC;
	Mon, 21 Dec 2026 07:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836804;
	bh=OOrADSMmyUGBwO6m/1qvn3B6beZgO/0sb1YHoRvPT/w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Yiz/TsqCJl9IUklnxrpTXPuh/VMtMFicV9W09Ggy5vb/2h49EEDy4kQvenveTXT93
	 PP0FyprkG0hCFbD4gqX4U11DsR9kEcg1OVTziUynBGuQYQNxJKdi8e3PeRNrqEHbut
	 0Z37OWQGTbwTPqtAkN7FL1EqtX0i0hbyEBDQuFDyGHQjrDoNN/wexzEqfRltnvOUao
	 XKk+AOZOeZYAEFo8bitbvTCsTQOSqNdAUSdVRu6cdKAdIcNHG2wn9StreJ8Gxh7zqF
	 fyRmpij8xBzDaxKrFzMGfMyq/ghDMGSLw8mD34ubafncSmcx93RegQw8pHXdM9IM0I
	 JQcwFlrR+gCuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA45D55FEF;
	Mon, 21 Dec 2026 07:06:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:06:43 +0100
Subject: [PATCH v5 4/4] btrfs: test a failed truncate of a compressed
 inline extent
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
Message-Id: <20261221-btrfs-dio-cow-rewrite-v5-4-241007f7ff21@proton.me>
References: <20261221-btrfs-dio-cow-rewrite-v5-0-241007f7ff21@proton.me>
In-Reply-To: <20261221-btrfs-dio-cow-rewrite-v5-0-241007f7ff21@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6226;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=JiacxaXu9h+Uq5kzFUfS0piVMi97JorkyXu8jXdrXQk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8/8fztl51K6i83i87/F3333WvP0vLnF5yzc51Re7H
 e/+O2Ayt6OUhUGMi0FWTJGl4/+NEJ+Qb5+WxWn1wcxhZQIZwsDFKQATEfnCyHDIacnyt5oHCiVO
 eU18/t3N7mtA1zuJ2X9Lly/YY5d861syw//0ZSFvCoLNrXKtq02NN4dcULnKO7VD859Sx7lpSeu
 efGMCAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A compressed inline extent cannot be shrunk in place, so a shrinking
truncate reserves space for its last block and zeroes the rest
of the block outside the transaction, after it has set the inode's
disk_i_size to the new size. When that reservation failed with EDQUOT,
the file kept the new size although the inline extent still held the old
data, and after the next inode update a read through mmap of the last
page returned the old bytes past EOF. The test truncates a 3000-byte
file to 1000 bytes at qgroup headrooms from 0 to 192 KiB in steps
of 4 KiB, each on its own file, touches it and remounts. A truncate that
failed must have left the size at 3000, and the last page must hold
zeroes past EOF. Reads right after the truncate must return the data
of the file, not zeroes left in the page cache.

This exercises a bug fixed by the following kernel patch:

  btrfs: keep the size when truncating a compressed inline extent fails

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/btrfs/369     | 110 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out |   2 +
 2 files changed, 112 insertions(+)

diff --git a/tests/btrfs/369 b/tests/btrfs/369
new file mode 100755
index 00000000..a01a0692
--- /dev/null
+++ b/tests/btrfs/369
@@ -0,0 +1,110 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ernest Borowski.  All Rights Reserved.
+#
+# FS QA Test 369
+#
+# Test that a shrinking truncate of a file whose only extent is a compressed
+# inline extent keeps the file's size when it fails at the qgroup limit.
+# Such an extent cannot be shrunk in place, so the truncate zeroes the rest
+# of its block outside the transaction, after it had already set the
+# inode's on-disk size to the new size. When the zeroing failed with
+# EDQUOT, the file kept that new size although the inline extent still
+# held the old data. The next inode update wrote the size to the inode
+# item, and a read through mmap of the last page returned the old bytes
+# past EOF.
+#
+# A failed truncate must also not leave the file with its old size but zeroes
+# in the page cache in place of the data past the new size.
+#
+# This only shows on a kernel that has "btrfs: do not enforce qgroup limits on
+# truncate transactions". Without it the truncate already fails when it starts
+# its transaction, or the block fits too, and the test passes.
+#
+. ./common/preamble
+_begin_fstest auto quick qgroup limit compress
+
+_require_scratch
+_require_qgroup_rescan
+_require_xfs_io_command "fiemap"
+_require_xfs_io_command "mmap"
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: keep the size when truncating a compressed inline extent fails"
+
+_scratch_mkfs >> "$seqres.full" 2>&1 || _fail "mkfs failed"
+# max_inline=2048 is the default; name it so a MOUNT_OPTIONS value does not
+# turn off inline extents.
+_scratch_mount "-o compress=zlib,max_inline=2048"
+blksz=$(_get_block_size "$SCRATCH_MNT")
+$BTRFS_UTIL_PROG quota enable "$SCRATCH_MNT" >> "$seqres.full"
+_qgroup_rescan "$SCRATCH_MNT" >> "$seqres.full"
+
+old_size=3000
+new_size=1000
+max_headroom=196608
+[ "$blksz" -gt "$old_size" ] || _notrun "needs blocks larger than $old_size bytes"
+
+# The zeroing fails only when the qgroup headroom is too small for the
+# reservation of the block, which depends on the node size: try every
+# headroom up to 192 KiB in steps of 4 KiB, each on its own file.
+for ((headroom = 0; headroom <= max_headroom; headroom += 4096)); do
+	f=$SCRATCH_MNT/file.$headroom
+	# One compressed inline extent.
+	$XFS_IO_PROG -f -c "pwrite -S 0xab 0 $old_size" "$f" >> "$seqres.full"
+	# Qgroup numbers are only updated when the transaction commits.
+	_scratch_sync
+	if [ "$headroom" = 0 ]; then
+		# FIEMAP_EXTENT_INLINE (0x200) and FIEMAP_EXTENT_ENCODED (0x8)
+		# shellcheck disable=SC2016 # $NF is an awk field
+		flags=$($XFS_IO_PROG -c "fiemap -v" "$f" |
+			$AWK_PROG '$1 == "0:" { print $NF }')
+		(( (flags & 0x208) == 0x208 )) ||
+			_notrun "no compressed inline extent (fiemap flags $flags)"
+	fi
+	# shellcheck disable=SC2016 # $1 and $2 are awk fields
+	rfer=$($BTRFS_UTIL_PROG qgroup show --raw "$SCRATCH_MNT" |
+		$AWK_PROG '$1 == "0/5" { print $2 }')
+	$BTRFS_UTIL_PROG qgroup limit $((rfer + headroom)) 0/5 "$SCRATCH_MNT"
+	if $XFS_IO_PROG -c "truncate $new_size" "$f" >> "$seqres.full" 2>&1; then
+		echo ok > "$tmp.result.$headroom"
+	else
+		echo failed > "$tmp.result.$headroom"
+	fi
+	echo "headroom $headroom: truncate $(cat "$tmp.result.$headroom")," \
+		"size $(stat -c %s "$f")" >> "$seqres.full"
+	$BTRFS_UTIL_PROG qgroup limit none 0/5 "$SCRATCH_MNT"
+	# Whatever size the file has now, all of it is 0xab (octal 253).
+	wrong=$(tr -d '\253' < "$f" | wc -c)
+	[ "$wrong" = 0 ] ||
+		echo "headroom $headroom: $wrong wrong bytes in the page cache"
+	# Any inode update writes the in-memory size to the inode item.
+	touch "$f"
+done
+
+# shellcheck disable=SC2119 # it takes no arguments here
+_scratch_cycle_mount
+
+for ((headroom = 0; headroom <= max_headroom; headroom += 4096)); do
+	f=$SCRATCH_MNT/file.$headroom
+	size=$(stat -c %s "$f")
+	if [ "$(cat "$tmp.result.$headroom")" = failed ]; then
+		[ "$size" = $old_size ] ||
+			echo "headroom $headroom: failed truncate left size $size"
+	else
+		[ "$size" = $new_size ] ||
+			echo "headroom $headroom: truncate left size $size"
+	fi
+	# The kernel maps the whole last page: past EOF it must hold zeroes.
+	# shellcheck disable=SC2016 # awk fields and variables
+	stale=$($XFS_IO_PROG -r -c "mmap -r 0 4096" \
+		-c "mread -v $size $((4096 - size))" "$f" |
+		$AWK_PROG '{ for (i = 2; i <= 17 && i <= NF; i++)
+			if ($i ~ /^[0-9a-f][0-9a-f]$/ && $i != "00") n++ }
+			END { print n + 0 }')
+	[ "$stale" = 0 ] ||
+		echo "headroom $headroom: $stale old bytes past EOF at size $size"
+done
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/369.out b/tests/btrfs/369.out
new file mode 100644
index 00000000..65fd0b64
--- /dev/null
+++ b/tests/btrfs/369.out
@@ -0,0 +1,2 @@
+QA output created by 369
+Silence is golden

-- 
2.56.1


