Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796580930;
	b=pOpEfYwVPNvRH8fwFVrhDrXeq318PSOv8KtySUOf2zt5F/Xr7VLZB6d2Afnh2Efia6fA
	 hAJsgniCYr85nyWSErQZcXJEVYcQovo122a2KX59y+MkhPStMFZ2J1YnoN081pmr/k7c/
	 sZi3P94EsPqAF0lnFDADJ/GTq8WhS0gOJBAeoDyBx/odk6JQ2cdAXDf0jb88npXK8s4FL
	 imU9ES5iJ/eBzPura2J+g7pkb09lhtljUolqByf6miHkAm5pq10pvqRhwrICOaqNVqlF2
	 xdop9IsAdSZbvKDgwlXRWft11v438b/7mK4pFXZ/Hzv4Jx6GpGA7AZ8o2op1Hfv8Nlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580930;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gwDHyi8HPmCIixDVQ0dELWM3C9l8gc67UtK5ubkrXJ4=;
	b=Yq51R4W6p/bFN6Qz8cDVAoBL2RonPvf5KK6ZTnQ2eSkH6KanPsM1dxMhGEhpSajhK95k
	 7mX2BhJNmvgZQWbAZYxOBPgjRAlZJwoMnCLR/bebSZvnGrYsVHp0iAWlSsFlHSA46zyOS
	 WSlH7gHlKwEybS3nMJQTdtP7cxBTK6vd+DGT0CFnEvy3/LqrY/ePtIo646vqNDiGJM331
	 anLyPjHSJ0DmvpaC93RybD/DTM2cNL8Xlw4F0z3xxzZz6QRKxwk6wT0lPZizPHgAoRNrz
	 86hOjBDdXPbAtrpBTzOEcAPHONQi6Hp+ChK6MOIPzuSACDCsCXsuIQE9D6MEHSehIpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRSvDJ02;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E475C606A324;
	Sun,  6 Dec 2026 18:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRSvDJ02
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796580929;
	b=E6ewPKV8Cu/tizpWsOQxG6oA0GX574mXZOymmEHW9zGNsxKFcGHoTZMrP1mpCWJSpDR1
	 yQouifRiK3tZgMzxsCOqJaD2BX9ffxd8EohJph7hhBRSc44X3xEt5oMHfocbQrzjPpmQo
	 byLeW7o/CXHIqbWDDYRWJ7S7fJg7QRwYHdrnsBdZgyVFc3Y5M/4uUJcxyCdH7gJB4D1qG
	 uYxLxfXbFGLO9tzr3mqPQLl8i4RHoHJ7VPh72wj3lpQ33gaRYZaH8wbW8V097rU1J+iqN
	 EN8weAT8OKUk05S6KBfyT3fYu/VZOYpnnYX2rqAk2eY29aG18BrP6wDwwTwXwgu3JAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796580929;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gwDHyi8HPmCIixDVQ0dELWM3C9l8gc67UtK5ubkrXJ4=;
	b=x6ibfcjg/SlBPgw18DF3OG7VlmmLZEAlPQYVpN7tC/X21QP3asCLls33J03RqeC8+7cp
	 7zADzg9znAEs3+CBruuX187xwrNdNs70Ui6PKynXvgES+9M/2hhdQpDUFeK7x6gdLA6bO
	 1tDHChipVX+uFQHXv9x+Y7a3oRPsuzMH+oF5/S87kEBOdmjI5TRo4bewBkgFVDNbdM3Da
	 jGsFBx8i8cz4fPblO+ZO654BQZk4el5mgt9bAWlf6B0qLwMPjboUfSxJSGrTYjt5YRgAP
	 LovR8QLtP4i971rcO/fJ9yc2pRiF8XPKpZ6qeBRFlUT+G1K+OGdSS2iqKkIkGGxIsaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1DA1E1F00A07;
	Sun,  6 Dec 2026 18:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580929;
	bh=gwDHyi8HPmCIixDVQ0dELWM3C9l8gc67UtK5ubkrXJ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kRSvDJ02GbxiOkzcdGUf4usxY+4xetFX/S4g5ZcS8hTWYThBHziPW3IEdcRzFGaU0
	 +uZoVts8Th2Ec+xZ9ubCnp55gcQig0qDfRI/csfT3zICZw4Oj9SrLcFhLqJgYhiUb9
	 T2DxU+H+z6Rb7nGwrwTYa30yYPsRIkWVppG+lASwBVCKy5VZrdspcmrJ2j3L23eVth
	 4BZ1xxwteyViCFHA1ytVsc3eQdb8TZ/vYHgRb8z390BMrG80w8rX7uFvDVVQduORj3
	 NbhO/TY99IgLcO26mEV5x924AhoTbT/+yKdOlkKFbrW6+f2SJH3ZF7ofLVF6/lxelh
	 nLncTToe+vN+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A22DB5084D;
	Sun,  6 Dec 2026 18:15:28 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 19:15:29 +0100
Subject: [PATCH v2 2/3] btrfs: test that a reflink starting with a hole
 keeps nbytes right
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
Message-Id: <20261206-btrfs-dio-cow-rewrite-v2-2-0cf467e5a845@proton.me>
References: <20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me>
In-Reply-To: <20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3257;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=TnAuYjvhq6tUKjXtocZ8rQuw/z9G+2XHGVB8XPLdmyQ=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzRZfbXeJK/XnALnBqSrcy/J5CtueBa2IvdOxZuFah+/
 ET95qrijlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEwk4zPDP+P8d3fuiMXyr/ij
 emrGze9pHgVX9+3a97N1EfsD/2+OesZAFbHKOrs3+9ilvF7x4vK+rt3zjgqYGLjdtMw2v1K+SzC
 eBwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A reflink whose source range starts with a hole drops the destination's
extents under that hole in several transactions when there are many.
The bytes dropped in a transaction that inserts no extent stayed in the
destination's byte count, so stat() reported too many blocks and btrfs
check reported "nbytes wrong". The test reflinks such a source over a
file with 8000 small extents and checks the block count before and
after a mount cycle; the fsck at the end checks it too.

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/btrfs/367     | 58 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/367.out |  3 +++
 2 files changed, 61 insertions(+)

diff --git a/tests/btrfs/367 b/tests/btrfs/367
new file mode 100755
index 00000000..39d96091
--- /dev/null
+++ b/tests/btrfs/367
@@ -0,0 +1,58 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ernest Borowski.  All Rights Reserved.
+#
+# FS QA Test 367
+#
+# Test that a reflink whose source range starts with a hole keeps the number
+# of bytes used by the destination file right when it drops many extents of
+# the destination. The extents under the hole are dropped in several
+# transactions when the block reserve of one runs out, and the bytes dropped
+# in a transaction that inserted no extent used to stay counted, so stat()
+# reported too many blocks and "btrfs check" reported "nbytes wrong".
+#
+. ./common/preamble
+_begin_fstest auto quick clone
+
+. ./common/filter
+. ./common/reflink
+
+_require_scratch_reflink
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: update nbytes for every round of btrfs_replace_file_extents()"
+
+# Enough file extent items to fill several dozen leaves, so that dropping
+# them takes more than one transaction.
+nr_extents=8000
+
+_scratch_mkfs >> "$seqres.full" 2>&1 || _fail "mkfs failed"
+_scratch_mount
+blksz=$(_get_block_size "$SCRATCH_MNT")
+_require_fs_space "$SCRATCH_MNT" $((nr_extents * 2 * blksz / 1024 + 1024))
+len=$((nr_extents * 2 * blksz))
+
+# The destination has nr_extents separate extents: every other block is
+# written.
+cmds=()
+for ((i = 0; i < nr_extents * 2; i += 2)); do
+	cmds+=(-c "pwrite -S 0xcd -b $blksz $((i * blksz)) $blksz")
+done
+{
+	$XFS_IO_PROG -f "${cmds[@]}" -c fsync "$SCRATCH_MNT/dst"
+	# The source is a hole over the destination's extents, then one block.
+	$XFS_IO_PROG -f -c "pwrite -S 0xab -b $blksz $len $blksz" -c fsync \
+		"$SCRATCH_MNT/src"
+	$XFS_IO_PROG -c "reflink $SCRATCH_MNT/src 0 0 $((len + blksz))" \
+		"$SCRATCH_MNT/dst"
+} >> "$seqres.full"
+
+# The destination now has only the cloned block.
+echo "blocks after reflink: $(($(stat -c %b "$SCRATCH_MNT/dst") * 512 / blksz))"
+_scratch_unmount
+_scratch_mount
+echo "blocks after mount cycle: $(($(stat -c %b "$SCRATCH_MNT/dst") * 512 / blksz))"
+
+# The fsck at the end of the test checks the inode's byte count too.
+status=0
+exit
diff --git a/tests/btrfs/367.out b/tests/btrfs/367.out
new file mode 100644
index 00000000..90847750
--- /dev/null
+++ b/tests/btrfs/367.out
@@ -0,0 +1,3 @@
+QA output created by 367
+blocks after reflink: 1
+blocks after mount cycle: 1

-- 
2.56.1


