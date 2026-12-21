Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842844;
	b=LHNrh4joe923juCsZLPqqISvn4XIdeE9M/AOfAhpqTT0+eWZg4xvG5laOT94uEGFFvAK
	 j3bB1kpyQSOsMnjh184F5cQPQLZ0L23RLiUni9xHjEZ5PM8z+d0deDQD9zeB7jiB5EfAf
	 9hNdc0fjdVBG29VK7B3eRlJx0GRin/huPv+w20uP0RJGsYZ4clE6P8nxipyq8DzCNDUZW
	 KhchBhZhzlDhA87TbA+vQluifaJuM6GuTNsJ2LZkUZswOQwtg0hAfXsdZfg7ZlAYzwJGM
	 AXIu8wNlpNsGPVblArcIaN+uDTfIJvZKgv3VL1KA5yJ30j7F8Z71Hqe1DmDBAV4TiVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842844;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4aS//acL/tnLF8RvJAEYZpHRU4r6GH/8bPMVGQm9Inw=;
	b=ChCqFUbW0rfG/BgrRlCQg0Oc2k9TLhVH5vNMjeUAwxeW/tXa7l0WMkj1orqfp/8lgoJt
	 MVZv5k9tlLVxTk9NmaW9GyqzJVr5dXH3ThQOJyzyTntlIjPQcxhOjcmyhrLmvoK/mBZrm
	 F3s2m9ASckfd0XslWEv3wh9w1JA/B3w8CBnmGwpRz/UPv7wAnzDoW6KfZqcYDnB80AQ1p
	 L+c+3y7K/ZgqhcVCM5pV02VxZ99crwLk5huKlT/K0hUhkxufP3J9qX4a1EVJeOwRzbxrQ
	 X1nOZ3jzs+BruBN5YCwbKw2nGcAD2AwI9NgDTeV5Rvr49Gq7wHUr+j/xzWJL+V2+i6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkgNu+g0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCBC606A680;
	Mon, 21 Dec 2026 08:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkgNu+g0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842843;
	b=lSumZ0avAc0ISwE6rVsFo9BbkbSeHa7cFSXMbiKqBvAkscZAKbu7LyvL9g8ju0c+1sYg
	 nVjjROyUtEICRielBZYuOgxvMLNruPJ9/q7+wdPWDHSnGkr7htvaV9VOa//gC7q55U/3L
	 pOdScDhg1JArLkCHu8cbioLeP5mxxWynqbF3lhpBsC/XvhBKbxRM7rXZMazfnhGDr5yq5
	 72aq8S9Y47lcSZFDy5JqD6X2E/son5f+zEpQB0a6v2LGeqMVCDqiLFoXT08QFEJS6dxh3
	 zBoVQYarhZEyGA0gaUuJpzX1PBHaLfLh/V+LM/SUoHP4hb8Ej03oSibzkVHrKyqvw3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842843;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4aS//acL/tnLF8RvJAEYZpHRU4r6GH/8bPMVGQm9Inw=;
	b=0M8PdotcWXP1l8fB1Ot/XLJvypWQcFW69EHw0VwBY3+wsqJki36TIOE9b1hlER1Wd1bK
	 eZwkzgbAxpUX4ja8ztRC1rTI988CBXNRKEJ0q9NsaKSgYj3ey5tf+ijjPosBopq1Oz5EO
	 0N5dNu1xNLNdg6k3euNR4HCjePGGnUGooUidrOJiGUysADOylvHoR9qhgbEWesaYIYQSC
	 uwmbTzlcDWCpOsAZSaEdH1wyLpr439pzRSswbZcvl5s4PmKe2UO84Z0RTEfUHZ7raGdhZ
	 GcDZAaULliMHc2287ynAoiSxOPN/eUmdAKozQZz8t3UaCLKdUFnaPe/OyKXiNs8R+xQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 461431F000DD;
	Mon, 21 Dec 2026 08:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842843;
	bh=4aS//acL/tnLF8RvJAEYZpHRU4r6GH/8bPMVGQm9Inw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MkgNu+g0SVvP09PmbvdtYsadtOid51M+13IzKMK4hWWcuQQviCw/vz9uax6vIxAdK
	 LILVEIMzwTI1mlW5v31chceCL00YWJb88/lhn5Dld2YKIazFId6PXjRmTco86WmaWK
	 m83bUiXwV6x3tK4g7Y4RQx2MlKLYwdT7V3opOZ88o/fReVXbULTHumWuk8nAbb5ci+
	 zU1tRtckkQA9O8lGmmYN/1KjXu7eRaVUV0r2rEL3Nxa3Qg7f4RPdXLuOXeu3PrT/6y
	 jhVGkiE8ndKQ5kseaCjwgoaqFxnko3fCcB35v5XHj3hlCMgYrQP6UTFSOxWI7MqnPC
	 nZwlAOx4cI6aA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CAD9756119;
	Mon, 21 Dec 2026 08:47:22 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:47:22 +0100
Subject: [PATCH v6 2/4] generic: test that a reflink starting with a hole
 keeps the block count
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
Message-Id: <20261221-btrfs-dio-cow-rewrite-v6-2-00f4ae09f255@proton.me>
References: <20261221-btrfs-dio-cow-rewrite-v6-0-00f4ae09f255@proton.me>
In-Reply-To: <20261221-btrfs-dio-cow-rewrite-v6-0-00f4ae09f255@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4210;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=go9H2IK+5YH7P8/PoTDn3AwJIapQIIojpwYKhOGmIgw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN5zN5uZf1hCfNdFg2tdB25zThr+sqV3tmqelu1N62t
 iI57N3njlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAExEaRnDP4WZirf8l5xO4zro
 wPdu08NncRmC5klbzNXY+15+/h2wUYqR4ZpaNXPyquKJH93mrrBqWu7b4d9/5Z7ayctBpx81iWm
 bswMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A reflink whose source range starts with a hole drops the destination's
extents under that hole. Btrfs drops them in several transactions when
there are many, and the bytes dropped in a transaction that inserted no
extent stayed in the destination's byte count, so stat() reported too
many blocks and btrfs check reported "nbytes wrong".

The test punches out every other block of a preallocated range, which
leaves 32768 extents, enough to fill about 40 leaves on btrfs even with
64K nodes. It then reflinks a source that is a hole except for its last
block over it, and checks the block count before and after a mount
cycle; the fsck at the end checks it too. Nothing in it is specific to
btrfs. On btrfs the bug needs the no-holes feature, which mkfs.btrfs
enables by default since btrfs-progs 5.15.

This exercises a bug fixed by the following kernel patch:

  btrfs: update nbytes for every round of btrfs_replace_file_extents()

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 tests/generic/819     | 62 +++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/819.out |  3 +++
 2 files changed, 65 insertions(+)

diff --git a/tests/generic/819 b/tests/generic/819
new file mode 100755
index 00000000..15eeb77a
--- /dev/null
+++ b/tests/generic/819
@@ -0,0 +1,62 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ernest Borowski.  All Rights Reserved.
+#
+# FS QA Test 819
+#
+# Test that a reflink whose source range starts with a hole keeps the number
+# of blocks used by the destination file right when it drops many extents of
+# the destination. Btrfs drops the extents under the hole in several
+# transactions when the block reserve of one runs out, and the bytes dropped
+# in a transaction that inserted no extent used to stay counted, so stat()
+# reported too many blocks and "btrfs check" reported "nbytes wrong".
+#
+. ./common/preamble
+_begin_fstest auto quick clone punch prealloc
+
+. ./common/reflink
+
+_require_scratch_reflink
+_require_xfs_io_command "falloc"
+_require_xfs_io_command "fpunch"
+_require_test_program "punch-alternating"
+
+_fixed_by_fs_commit btrfs xxxxxxxxxxxx \
+	"btrfs: update nbytes for every round of btrfs_replace_file_extents()"
+
+# Enough file extent items to fill several dozen leaves even with 64K nodes
+# on btrfs, so that dropping them takes more than one transaction. Btrfs
+# only hits this with the no-holes feature, the mkfs default since
+# btrfs-progs 5.15: without it the hole at the start of the source is an
+# extent item that every transaction inserts.
+nr_extents=32768
+
+_scratch_mkfs >> "$seqres.full" 2>&1 || _fail "mkfs failed"
+_scratch_mount
+blksz=$(_get_file_block_size "$SCRATCH_MNT")
+len=$((nr_extents * 2 * blksz))
+_require_fs_space "$SCRATCH_MNT" $((len / 1024 + 65536))
+
+{
+	# The destination has nr_extents separate extents: every other block
+	# of a preallocated range is punched out.
+	$XFS_IO_PROG -f -c "falloc 0 $len" "$SCRATCH_MNT/dst"
+	"$here/src/punch-alternating" "$SCRATCH_MNT/dst"
+	# The source is a hole over the destination's extents, then one block.
+	$XFS_IO_PROG -f -c "pwrite -S 0xab -b $blksz $len $blksz" \
+		"$SCRATCH_MNT/src"
+} >> "$seqres.full"
+# Commit the extents, so that the reflink has to drop them from the tree
+# rather than from a transaction that is still open.
+_scratch_sync
+_reflink_range "$SCRATCH_MNT/src" 0 "$SCRATCH_MNT/dst" 0 $((len + blksz)) \
+	>> "$seqres.full"
+
+# The destination now has only the cloned block.
+echo "blocks after reflink: $(($(stat -c %b "$SCRATCH_MNT/dst") * 512 / blksz))"
+# shellcheck disable=SC2119 # the mount options argument is optional
+_scratch_cycle_mount
+echo "blocks after mount cycle: $(($(stat -c %b "$SCRATCH_MNT/dst") * 512 / blksz))"
+
+# The fsck at the end of the test checks the inode's byte count too.
+_exit 0
diff --git a/tests/generic/819.out b/tests/generic/819.out
new file mode 100644
index 00000000..f93fae74
--- /dev/null
+++ b/tests/generic/819.out
@@ -0,0 +1,3 @@
+QA output created by 819
+blocks after reflink: 1
+blocks after mount cycle: 1

-- 
2.56.1


