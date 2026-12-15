Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297267;
	b=FnIdl73QfTTiA8fMCwXRFCAeRUBdDvIMKxmi3Hc3sLdCfunAWGTkiF90ndGP1JJ6EPJe
	 Imid2qXKWca8Jea4aCdkewkQSGLm9EUyz+wdiWtC3kyIgzjvL3S1u4OabrMA4cKuGqFrl
	 3509UV7SZ6mFTDqOxGFeBZiZu/xibkjdzgI2lGiMo/8bd1KoLMhFpC7J8KqBcfFHQWjB7
	 tbXQ3RFIQXiwjjkH7ZhgA4ps7gxxkLGavMIfKQ2/Lmf//eWqLa48ulIvv6SDm2E+prByF
	 sSbhfh8/zbmgdR4pv2yqsAf+9rqjBietY37vufx4I9u8TKPNKzz3F5TRzKnw2xq3OJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297267;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SYJY57b+9VlzkDc0Df7xcjzd00vAOJO+gCp3gDQjx7I=;
	b=rXkOpm28EpK6zI3KJ0kTiuPgDFgs5GB9P5X66wRe7N6UJ+du+2JASWWLhs7I2/TBYP1Y
	 IB87/LjecwucZb6T9hDsmDbDdqqqFjOohMDSFo5ylFWPjo8XmcaDl3YDk4XMVRgGBeR5F
	 tI25pAsStrWBfWwjnIuYzRO5m7XTSJ+dcX/I3Z47rxUoBLDFpyvoBtsC4oCrPIwHRrRL9
	 VdYCyNS9mjTLFOktBbYyjuByIbrpMDADlgmGxCdx7JU9RJ0EqfN8kCFNIWmkhfaTLnbG8
	 LiYtf7ZbpRPqhlZQk7wwj08tFhoTG7vgC4rpx9YyPDZivAtdqATRB41JG2NJ5pLFfGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTgEfWcO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B492606A6AD;
	Tue, 15 Dec 2026 01:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTgEfWcO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297267;
	b=KPjQPfRxR8K7WOWPku3f1x/i/a6KojzmAbEvf0+w++Shj2LIeHMsmK8Dm1cc3wudLtxO
	 saIrirmuNTYIyBZP95yqUnvRTLkTYQ9DQeCaOaCezcRofSgoZq/j0mfT2dtWBpfGgZNJ9
	 IulEIRrsBukTum7lazLJG+hgl7z65sPx2EMM25uQWWhh9Qw4VxoQFqlnR3ZDouCUDr2i2
	 vYu5WXunxH+cfFr7JV3bmLR/9XKtYZmZ55Qz5UUBCRBvpZSUPhcsOUkj58aT/Q+cQmx3P
	 ocd1oh4KSlXE0WAOM2R8O5KfBnCqUefYMhEtxmKI3kM2OOoMhZaZL7+q2D1wUiaBFBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297267;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SYJY57b+9VlzkDc0Df7xcjzd00vAOJO+gCp3gDQjx7I=;
	b=f/qYUHezkTlEx1K6JK6+SCzgx2b9hAhRZAWzRyGKv6jFhHitbqLdJoxoiLRgt7Jhwliz
	 pxjoGUcdANf72kjdiYn4ey5C5KSVElqSOw7w6DTrwoY8k8ZMJApZjBC/byWwPNTygjg0Q
	 LA2rMobGgK95ZT1Xg+qpfT4HaQ3f99+HpavakMIkJMJqAIT8F32p76aArhG7QjG3vsapX
	 7YFDiAnpr+EK00mxer9nE2MOnoDaO9Arilr3MUJe4Mp+6P8yOUX58/E+QmybQ3yzd3ERh
	 qlP08LYKmkdrVdCnhgBKnJJKXcjGNpP7MTH72J5jP57ylUOxin9woFMQb6WnFbYN62Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 550AF1F01567;
	Tue, 15 Dec 2026 01:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297267;
	bh=SYJY57b+9VlzkDc0Df7xcjzd00vAOJO+gCp3gDQjx7I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aTgEfWcOrjYE3tVtqo5v4Bnsj+aINe+YRbZfJF9DQGPYCDk89ES0hj9W9aaxeyr5g
	 29zw8xDbY0gqvkgfyCHw0fNdOUK05o7N2SbZ1yMzb3DMWcfGa+1R04DOEd64bQsb+I
	 VByhRLKDuwRCPo/eUinvMvGUH0P7jRplrFTda4EExM01EpFwwVzVJwnj3EYGWVBoWW
	 u3foXaTrWs8mAGOxixx0v5tBIaarCxDBcQ0xv1Oml18zP29SYvAdBFQoWJSf3VYB9c
	 tT2Aymbyw2LhTLmxhjxj/W4XGTU8aaOvBYOFw9XuQR3WJzwpr8VVmQwtdRnGClk5zB
	 ClilTSBhW36Hg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D966153EE2;
	Tue, 15 Dec 2026 01:14:25 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:14:27 +0100
Subject: [PATCH v4 4/4] btrfs: test a failed truncate of a compressed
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
Message-Id: <20261215-btrfs-dio-cow-rewrite-v4-4-f4a25a34c2ef@proton.me>
References: <20261215-btrfs-dio-cow-rewrite-v4-0-f4a25a34c2ef@proton.me>
In-Reply-To: <20261215-btrfs-dio-cow-rewrite-v4-0-f4a25a34c2ef@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5779;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=g5OmKypSxi2IUoMJGxZEEcyFV8JhpkxoV1gzy1TXANg=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKQUOzgz8Sy8oH62/2d6kZZlx3+PxwqXT97R13mq5M
 s2Y2eBCRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACaiv57hf+Raa32mekveGUcO
 7Pj26mGfP8+3hPhF4r+vPnaouvaQQZGR4Vvg2mP1/44bp06daagzJc3I94ZwzqX5hyuLeR4rF1s
 f4AQA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A compressed inline extent cannot be shrunk in place, so a shrinking
truncate reserves space for its last block and zeroes the rest of the
block outside the transaction, after it has set the inode's disk_i_size
to the new size. When that reservation failed with EDQUOT, the file kept
the new size although the inline extent still held the old data, and
after the next inode update a read through mmap of the last page
returned the old bytes past EOF. The test truncates a 3000-byte file to
1000 bytes at qgroup headrooms from 0 to 192 KiB in steps of 4 KiB, each
on its own file, touches it and remounts. A truncate that failed must
have left the size at 3000, and the last page must hold zeroes past EOF.

This exercises a bug fixed by the following kernel patch:

  btrfs: keep the size when truncating a compressed inline extent fails

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/btrfs/369     | 103 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out |   2 +
 2 files changed, 105 insertions(+)

diff --git a/tests/btrfs/369 b/tests/btrfs/369
new file mode 100755
index 00000000..4dd16003
--- /dev/null
+++ b/tests/btrfs/369
@@ -0,0 +1,103 @@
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


