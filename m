Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842844;
	b=zLfrpwWibE+HYxCVMuOE1/rBCt+wL6Mu6eoaRW1jgb23Qf2ltcNMWshF45OHj0dhpn4z
	 W7s5Dj8756CKl4q+F1C3RKsope8CKdeRSFXJqAIpqCJTcVV5zhANSJuUNMTjIrmEsOGxY
	 F1Jw05I5cySuI+uPtuLo8Afm4dGCiEgkwuXUykt8btF6PbDhD0OkTR0bZxbNEs/NjpRpD
	 6Hv7eroPU2F29X0MSPW80xb0gghVznHhA4Q5C2sCOsyDpIzSAHMBNCoxtZ/13rz6nNuqd
	 8yBtRyCTIPbKXXGEAlEulypGUft+IIFoQd0zGrHQrah10tixDilPsJLrNHAcsPfHq+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842844;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KDZUlP1kR0TYHBYOb94TEv8FSt0gAu4Fc8BjqApa9JU=;
	b=zHBq9kzayNVlZZD1xOdWxsJqVDm+FwXMGBCV6lOs1WI1RACPBGlHBoGeuVqbw+hWOauM
	 GRH7guahcdGTKTJPsaOapFG2ZqcAif6QGZJUQvEe0l3kK39QoCBb26PYk/nD7dLTFvWOJ
	 2fs9uGs+OGEOlcqjFa5q/BJg7NPWDnAJahRF7GI6GuNWbaZhX1ivwBRtErrQCuJ7M/Nv4
	 eHG+Gtaav7EGzM/Ac4ZS/nWkH3SODH4TTtS5fiOa46TDHCcCiyRo4bFwIG043z3QOGS1A
	 wak/qsq52r0jEy6o9WqErJQw9QNVMOzv9JB4vqPb1HhERg0mG5A01G4gkNPqhsEhc8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMJdjzkP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA44606A68C;
	Mon, 21 Dec 2026 08:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMJdjzkP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842844;
	b=NZjuZOqItjNxVciac8Q4Uenh0mU8pTI4H8b6uu/OnzWxyRbLNIrX76ej/M02DphHd5e/
	 nIFHeUy1lCbbUb7WZfjflCM8IPBwSzIvniGGz69u1awlq6FFi0N7kMqSxo0fag2/JgyX/
	 5q+N9+680Aeoz0dOYDsY2LINlPxgb4xBtlLDKIRRP9GOCEJ1NMyry16WIzAm9f9sbJBPI
	 lNSNgTeCB9yHXxUkZwrokLq45/ikrwD2e8YyZdGG22r3gmjrl8nfoEWFnVQXVsZi3DkMA
	 S/oBuopwuuZF4xxQOSsRpyL0sEL7Q1J0hjKmR3lYCFWM/g7Y68o4zFeqRDHyz1Le1/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842844;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KDZUlP1kR0TYHBYOb94TEv8FSt0gAu4Fc8BjqApa9JU=;
	b=unBsJs57rtTtQnSwWt9kA0hLPoxRAD1t4bEqmO1BHh2bQAWTw7GJG4A2stymlwRlu7M9
	 LOD2R/OR/5FXNq38uQv7AAZFWphRFfrjly4Y/K2O6RAxm/Un0KkfvMZEiE8AICiP8SxkB
	 w0JzdEoC83PaHCWrm+L0jSAJw5NFUjtOUvauRj5TIHU3hvWEclKivwoy/8woeLk5kC2dC
	 p97aYhUtgAEJmsA5MMzvbHptnPRt485Z1i6LVYm8BgwhE/2R500/7JIsnmEIx9lUQ+3eM
	 htsl1SUo+gD5B+BNUx33Y62XDECCfMhBNzN3VS7vFfMnvXXArO+Z9gcp84sWhhtKxMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE9071F000D9;
	Mon, 21 Dec 2026 08:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842844;
	bh=KDZUlP1kR0TYHBYOb94TEv8FSt0gAu4Fc8BjqApa9JU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gMJdjzkPKiPR6yCYT2OTLPl4kK/SGaVL+LEfbOx72YMKiLfLPZAAYM75lqecFjMwK
	 BL7U0fL42fT2KvgI2QyDIQBJMglC61L/V29VlP7CKolrnaFB/Km/XicaXFmqH5x+Q9
	 PnqCJv00/mw8hRQci0G3B47nrZh3cjE2fo3moKYrebS6x2ITyDnTkNOPY2JA9uAVIh
	 aIUp+0qKJ4iBiRTzYbUVo3DFKJW41MP5bG7yp9XjNYglsGAShDBtG9GZN+yxu+lKpm
	 d7CqCWU/+M0BSR9W3UZZmMGCcv36wnjDMKHqbUg0r+kaxjXv5YuY1wlbM25pk5xPch
	 FkDwe719ho42g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D73A56128;
	Mon, 21 Dec 2026 08:47:23 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:47:24 +0100
Subject: [PATCH v6 4/4] btrfs: test a failed truncate of a compressed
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
Message-Id: <20261221-btrfs-dio-cow-rewrite-v6-4-00f4ae09f255@proton.me>
References: <20261221-btrfs-dio-cow-rewrite-v6-0-00f4ae09f255@proton.me>
In-Reply-To: <20261221-btrfs-dio-cow-rewrite-v6-0-00f4ae09f255@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6259;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=w+CZcSJakZXxnuLKezJqydU3iYbYCQtU3jAxuW+S4ck=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN5zOvfGBn79b8kOOTMSX6Fdv5JyzNe55cOK6cPvnH2
 Tu12olzOkpZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjARk3BGhsXZixkTetysf3mE
 2FtfOMN7xswsQ3pFgbZLQwF7xYmkfoa/kpJTPz4ID3svZzF5U/P7H5/9NVaF7NEvU9/rcGtSV40
 SBwA=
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
 tests/btrfs/369     | 111 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out |   2 +
 2 files changed, 113 insertions(+)

diff --git a/tests/btrfs/369 b/tests/btrfs/369
new file mode 100755
index 00000000..f2daa05c
--- /dev/null
+++ b/tests/btrfs/369
@@ -0,0 +1,111 @@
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
+# The first problem only shows on a kernel that has "btrfs: do not enforce
+# qgroup limits on truncate transactions". Without it the truncate already
+# fails when it starts its transaction, and the test fails because of the
+# zeroes in the page cache.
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


