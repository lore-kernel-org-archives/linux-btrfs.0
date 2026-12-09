Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823153;
	b=ZAAaZam551+pY4rA3w60ExDLTWWAxP4J6XxRmm1c8A5LvcEeCq7DoRc8dcZ1hGhr/ErY
	 HQQwrzRsnsb21FBEh9qdIg004qIPJEth35dfJE7hV/HmHIrvW0EtwKEtUCp/w3yrUWp80
	 2SyS9IY/UbrCN2ct6VFPPqvi369p1WCZACPdCquEjKv2ZwyghqcYAHJRbl+BoTzMFsTeF
	 g06Rk0jZoDwdRNT5nfgV1DMXsyEW9XRCQHh/NZeSrssOBqOyZW0amG8Cn37CMSLPSqjPn
	 WgkCF/cx0JJsjeQqljUjK6sjPCXJTiMG+TdDrGN0okeVUKWveujseyNdUtsCedyE0MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823153;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o2JglGciJslI5ApalL3bpify1Ob5X3iybfjTsD9b/14=;
	b=rZJ0qmD9u1JUzswbpH7nYla/UXVIG6JKzltjok2tYqVOWWw6CsZi9XQjXWhKWeD5ECN6
	 /cIz+O4T1tCfZbFxKwRP0jdMdZTjywTsDbZ3Uar6T3UwiraeWqBd1e54npSZgNuySTAdK
	 ezwavhjvWOfenHy/Bo896cCwthAzTtu1jlGsrFS8q9DtCsg4NLfBprPLmzbEP6WVr94xJ
	 AmiXw+waxHYO9uricHYOh1FSGIcN1ZYcup2eAJ9kBbuBNQbzWTfWneoycG3wZejmUhhDc
	 GkMBwAfcXqO4qB2EZPofsGGDf7IfibmFErhcyeY1kgWDhegQaLDvY1rdnicSskMxoQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VN0QWJsx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE4C606A31D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 13:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VN0QWJsx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 158E41F0092B
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 13:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823153;
	bh=o2JglGciJslI5ApalL3bpify1Ob5X3iybfjTsD9b/14=;
	h=From:To:Subject:Date;
	b=VN0QWJsxdSA3Q+xbp0E1NL6cdVsYqFIHmldidWD4XlupIhF3t/VCqJDMgIIwoR0h0
	 it1CiqzZFCwzxtMlkMsh5jXb1bO8X0KcjiectZlaL+NPHyPw70HO3KKxKo27qyYjsY
	 aFvkB3quhCdWhK/N3sR/pp2GGAUBbd7Se/Ntk7ZAXZsgElAlpNKI4QSMTO9DFPynYP
	 vckJYooRpgU9oFLRbUn8gglp9eOizsaq/PipV/k1o9Tev4o24chtunn8UPuYupPJ/r
	 ICjeA+DWOVQXepb/lxQLVxmgIMAhGKdemkoLDFECC7Xqp+neUOkx2NJCIx3/gC0Xt6
	 fliIT8mFekwNA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: avoid unnecessary extent state allocation when unlocking range
Date: Wed,  9 Dec 2026 13:32:29 +0000
Message-ID: <adb7a214e1774065fdc6d0a2dbad364fe9bc0069.1796822035.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Filipe Manana <fdmanana@suse.com>

When we enter btrfs_clear_extent_bit_changeset() we always preallocate an
extent state before we lock the iotree and iterate the rbtree, so that we
have an extent state in case we need to split extent state records in the
rbtree. While holding the iotree locked, we also try to allocate an extent
state, using GFP_ATOMIC, in case we failed to allocate before locking the
tree or in case we need to split twice an existing extent state record.

However if we are unlocking a range (EXTENT_LOCKED or EXTENT_DIO_LOCKED
bits), we almost always have no need to split, as a caller usually
unlocks the entire range that it locked before and we never merge extent
state records that have EXTENT_LOCKED or EXTENT_DIO_LOCKED set. This
means we basically never need the extent state we preallocate, so we are
just wasting time allocating it and freeing it, which can add a
significant overhead in case we are under memory pressure.

So stop preallocating in the first iteration in case we are unlocking a
range. If we end up needing to allocate an extent state record, we just
try the GFP_ATOMIC allocation and if that fails we do what we did before,
unlock the tree, allocate without GFP_ATOMIC, lock the tree and try again.

Having the need to preallocate when unlocking is extremely rare. For
example when running the fstests suite, we had 135745721 calls to unlock,
but only 19 of them had the need to split and allocate an extent state
record - so that's 0.000014%.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/extent-io-tree.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/extent-io-tree.c b/fs/btrfs/extent-io-tree.c
index 992b8b42bdb4..ef9d9680d796 100644
--- a/fs/btrfs/extent-io-tree.c
+++ b/fs/btrfs/extent-io-tree.c
@@ -658,6 +658,7 @@ int btrfs_clear_extent_bit_changeset(struct extent_io_tree *tree, u64 start, u64
 	u64 last_end;
 	int ret = 0;
 	bool clear;
+	bool need_prealloc;
 	const bool delete = (bits & EXTENT_CLEAR_ALL_BITS);
 	const u32 bits_to_clear = (bits & ~EXTENT_CTLBITS);
 	gfp_t mask;
@@ -666,6 +667,17 @@ int btrfs_clear_extent_bit_changeset(struct extent_io_tree *tree, u64 start, u64
 	btrfs_debug_check_extent_io_range(tree, start, end);
 	trace_btrfs_clear_extent_bit(tree, start, end - start + 1, bits);
 
+	/*
+	 * When unlocking we should not need to allocate extent states because
+	 * state records with locking bits are not mergeable so there should be
+	 * no need to split state records (unless a caller unlocks part of a
+	 * range it locked before, but that is very rare). So don't waste time
+	 * trying to allocate before we actually find out we need an extent
+	 * state record due to a split and we fail to allocate it with
+	 * alloc_extent_state_atomic().
+	 */
+	need_prealloc = !(bits & EXTENT_LOCK_BITS);
+
 	if (delete)
 		bits |= ~EXTENT_CTLBITS;
 
@@ -674,7 +686,7 @@ int btrfs_clear_extent_bit_changeset(struct extent_io_tree *tree, u64 start, u64
 
 	clear = (bits & (EXTENT_LOCK_BITS | EXTENT_BOUNDARY));
 again:
-	if (!prealloc) {
+	if (!prealloc && need_prealloc) {
 		/*
 		 * Don't care for allocation failure here because we might end
 		 * up not needing the pre-allocated extent state at all, which
@@ -779,8 +791,10 @@ int btrfs_clear_extent_bit_changeset(struct extent_io_tree *tree, u64 start, u64
 		}
 
 		prealloc = alloc_extent_state_atomic(prealloc);
-		if (!prealloc)
+		if (!prealloc) {
+			need_prealloc = true;
 			goto search_again;
+		}
 		ret = split_state(tree, state, prealloc, start);
 		prealloc = NULL;
 		if (unlikely(ret)) {
@@ -841,8 +855,10 @@ int btrfs_clear_extent_bit_changeset(struct extent_io_tree *tree, u64 start, u64
 		}
 
 		prealloc = alloc_extent_state_atomic(prealloc);
-		if (!prealloc)
+		if (!prealloc) {
+			need_prealloc = true;
 			goto search_again;
+		}
 		ret = split_state(tree, state, prealloc, end + 1);
 		if (unlikely(ret)) {
 			extent_io_tree_panic(tree, state, "split", ret);
-- 
2.53.0

