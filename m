Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693331;
	b=rdKN94TdSmLkBCT0PiS0qS/4ShzB/ITvQo0hFt7aYzZXnIhOimoJKZjzmtb7IZ9sImuO
	 eRKzzA/ahJ7KNiNdT2BSAToGNzHB1z3Fbl+G4AdxYigxRp6AyrBGXE4dZDwUnGOFDM5ls
	 yJNlhjYA1aKHsfwK8XreEq8SRE+ZB6LpTy59pOOeVES69hFonNEwVwPGp93M4myrzMQ1j
	 ppa1/TPjFGVA9EbGamJhN06fE08wFqzhr0gLKdcFNQYYsXEusHS0WGA3r+lnfRxdp13pG
	 AODFx5Oru2H9yXjnTZ/mU8i8b1yNgRGpE0HYXntgy4lCvv15OWVNT3lCFlfFlWhYR+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693331;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iPO9cCaqNDPnfgODtR2OHVV4zmAX2oW1yIovs89Fahk=;
	b=aGnUXXdISXgSC5RClH1jS2zHvMn9omLYMocJnwg7AMFffhptaFGkyAAK6o+kHUIVpUI9
	 sPgeD8CbDlqGxNJ547Tx2EZ6N0VcY3B/m3746n5ZYI0aBZ8Os+kKmyvdHTBBa4agX+ZjU
	 qs0ASev/CvxhVSup0Ef3H8jrlT9z8CfDsvd3y1wC7DBSVjMOBiOu7hKbikLgMamFkoGfS
	 cvrSo9iMvDqvGd+yELNeNWxmeUa/xx1JnKeAiTV7iJgrLxSsmKoxN4K3yG7dEMhrG5I2v
	 A0CUzQUoV7/txRQYfAe52pag3clgYqduhl69h5CET3xHkH7C6aKG4kF4R7WK7bINwQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVNUOjks;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52BD606A333;
	Tue,  8 Dec 2026 01:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVNUOjks
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796693331;
	b=MnkHQ9aVCIMLhorOod53AqeWF+i6RrTedzTETcKEdZjqBqf7FvW1Mer5uexjehfGENIw
	 o6xGrPDfYrXKuGdipHjSPwX2F6AKnqoV0/zW6WKb/SQ/yKC+u58wsrv9wgoO7EAhHnytF
	 qh5ep3d0/fE4rwmjmbCvaKA9cEGzkkRDsL3XJFK7ufXdQw1rggv0Weqd4BAY9+UttIiDQ
	 zC3eVOoB2wCKFrqoLn/7NGMCgVmx4RUJL4UVDIKQBWbErO2xV6ND5HlRSfMTnKkvI0jOX
	 hnfuDuLNAbWrseoPw7y3ulYKBUjuauiNmc3+VwdCBjwpPYJiEjWF9oKw/zSgXKp3lrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693331;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iPO9cCaqNDPnfgODtR2OHVV4zmAX2oW1yIovs89Fahk=;
	b=bB2vjMOYTkypaDPy3y0i8WotKpRuex1huCNxU8VKPJSogdjKj4aaiwTU0M/SVPT2dNZB
	 802MDdxyo1nB5djsFW2viqxUyEsznlHtfmGnENezK5BxP+ti89z/bqC9gDO+sdVv/0O/I
	 q9FsMOY93F/Qw3JgdUXlByFvcZM32Kzuf/CWuiqpECniKo9Oxs0f9oynQm6UVg/XJwg+F
	 /7ewFTAqxLGjrOXGhuPkAqOpPdDxW17Hp/7gx++5kbZUsLjxplDyGx/x8nnKREgfa2TDi
	 0PwCB0EZnr+ExWfSjE5B/dl0qY2pDTPqTJMj/IkSawLXjR1IALdar0xQ4zgMc7Vb5wg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B6A2A1F0092B;
	Tue,  8 Dec 2026 01:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693331;
	bh=iPO9cCaqNDPnfgODtR2OHVV4zmAX2oW1yIovs89Fahk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JVNUOjks9zetaQAS6Xnd7W9QikruRhQ8H351ZPKMqncfNJxyy0n6AGrmQVXCcEUkp
	 f30rBsRfSz76w6CmRrAgV0/O+nSCm/5zoPstEzBXOsJDYVsKhmXBy63OMe1MIY0N8u
	 JTlAFKwrLIY53nHgOa47X7z7lkI8+j/tS6SXHbcxl3GYXTLsfHH2EXqFZz9iScceft
	 +VdR3I4DZ7tGKlkfEC240/Ir+DkSqP89N6uBV77msINQbxppGSPWJLDwspnhYZCw7E
	 KuRDQei4lE0Nx6L8LuI0Tvp5WyexYTrz3N7ZxkSkugEZxmgsTiVEprVC4jUVj8d8lo
	 mTT6wa6q1kGMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A01B51056;
	Tue,  8 Dec 2026 01:28:50 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:28:50 +0100
Subject: [PATCH v3 2/4] generic: test that a reflink starting with a hole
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
Message-Id: <20261208-btrfs-dio-cow-rewrite-v3-2-2d3a7df21a38@proton.me>
References: <20261208-btrfs-dio-cow-rewrite-v3-0-2d3a7df21a38@proton.me>
In-Reply-To: <20261208-btrfs-dio-cow-rewrite-v3-0-2d3a7df21a38@proton.me>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4205;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=NCra8yME7lk4NgvSSLFxeSn/dHsOE9EhvApzuqrU80Q=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx2ACmf4IzF622/dmz3c/yxLv+FNW8T9+2BC0UutP2y
 +FULKNRRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbicpXhn+WRhLJWh2tce6wl
 KlLPpLROqIuyXBmwYvGmHwsZL1xJ02Bk+NPZf3cTr77FmsnPJxizlz8W1ar2lRf5eunBvhj50K+
 MzAA=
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
index 00000000..ba1b6905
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
+blksz=$(_get_block_size "$SCRATCH_MNT")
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


