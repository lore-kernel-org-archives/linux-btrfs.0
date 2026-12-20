Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797766262;
	b=dafM/CIyItSE8XdWjYmrAUtAymp2X6xixeh+azzF29OwjgPnEuZGVn5M0IWtj11nAzVq
	 sQGALpHWwJDHO7KvdhOvF+xEPrfosj5r+n1Y1mgSzv7rmJUBP3suYslZoMwZXFxN7cDIv
	 bKIWc8/nFgNFi3sQSrP8GMPdbUO10UM9FI0FNADXuFsdNi3Rix0/CgTFVTn6/ghk5JAjy
	 klB/uvY4p+Y8KMDgSqY/QV/hfrpHO4xjOkLqd9Oqa+pMiyzHo3wjFspwkaZs8K20n6ZDK
	 07SkUowGcYwqnYBWolub6UKIf4p7GYHnXDBfagfjIdrhGG6EvILTTgD85o8DfTmSQzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766262;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eK+kfLpxxGBmC2C8I3XsoMPASvmbz0BVzNvz5KyEOq8=;
	b=WTWkIe2gxn27xHlqx+uaJPenVCgQvgl8Pzbpsz2yTJ0Qgo5ZuViCg9Ay+CLXAncCiE2A
	 uOh2TBI2UmDIAnYR2yBlGgdFhGrWyOjcnj5u4vzYxmdzG1ImmwwANO5lbDX/sgDVYxF9O
	 jfWq6WEawaV/Kbjvms/pwSlYmmq0NOCvfPiBdPCLqBfNIWN/LMFuck6RdqyxOk/M2yO32
	 lrfltWy2+3qZiEA0AaEdNhuMWVJdUgpIQ04yCkWJhEFUPVSapQGTqBJAk+TTk3un74PxP
	 qQOHSfoOli+Uozdb3tb0XSabmVhfFH9sU578pWL/iSGXjhgGVMfND0PAmbwhORD59OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnZwwZlu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41CC606A32F
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 11:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnZwwZlu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797766261;
	b=FhEXiMyCbdYUpFbGZVlFG/+zdnuhd346JNGTtu7xfSBC60AxSbsfFYIqepsIwMbXccmv
	 jMEg3hv22tdv5nKpgDLq48DVKg983o0LJk7uapuAjmpw3ZzGBlGke0RowjPfVxonAsQvo
	 yZZ+SXffDFyZZlDMp6MDRyWhkNzLexkveb9VC9TTzml8mubcY02fSHXVy//QV3aeB2JKG
	 s6DVmi63x67LzZNxoPJQrxWjaQZRsfZDQULBFiDYGVKTqxlab6/My5CF0trHMIQxdXdaH
	 v4ECdMcYYBWi3jmOFGE/qDjgGeh16TrnfLhcA1froLS7uzpDbzwvWZtsxY3XLYyRdhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797766261;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eK+kfLpxxGBmC2C8I3XsoMPASvmbz0BVzNvz5KyEOq8=;
	b=X3k7cfZgM7ePE3XvkkAqNSApNgfeXfojrgNMHdY8aBS64i/SoFr+dPIW89G6G/tQ7+9+
	 uJax1r3jaR9Yim/hhuoYMqg3qOgwpHVP3P+5YjCdY4KU1N8JsLK/8EmlWzkTSvs+LnCw6
	 FFwK+WtlW3EhHvDdQeaoKDvmRdT3mawH7bcaitH3JKkGds2sh9bHwysGEGVUXLOQdtAFZ
	 2R1wyTvz58seT58b7MHelyKw4iV+4ZGQFmBuxtOvMnNDiGGhJ9NEyBvDg+R60AYiBC03U
	 zQvSda4ehRfqK68sWW0Uz0vaUDLjfbnrCsyhzSdJZ61sX4GCzktJqYV+HYOfX+3PC6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CB771F000D9;
	Sun, 20 Dec 2026 11:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766261;
	bh=eK+kfLpxxGBmC2C8I3XsoMPASvmbz0BVzNvz5KyEOq8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FnZwwZluK4gxZsCE/si3iZbZQMReGlLYqulRN6XVE0j+ObVxza2X5Kwj3uzxDffTr
	 Di2x9J5Sk8SM09gu9DbVNaWXQ1vPTe2ZCriNuHtRdXaor+Xin/7MzN5SyqlzaKG4KF
	 hb0NFEqy2oaHFwkcEZ1XyGC5Er9DAcOTHYeUCMimynzrYINyohfNOaVW/BDfdbwuzG
	 eVOAirWb5q7f/hSNDBUO5hUaqwzLX3qkiCHDrwS8Umu/CEjO3BwBxHa0hKzM454dv0
	 AWYoesx0pPsMp0ELQGVTwwhFTIKFegFaxl4ovu9ccZUmh1E5uw2ndN9TVAtvjJ6ozv
	 Cjj2OpvxA5OOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D7CA55C82;
	Sun, 20 Dec 2026 11:31:00 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 12:30:55 +0100
Subject: [PATCH 1/3] btrfs: send: select the clone source during backref
 walking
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
Message-Id: <20261220-perf-btrfs-send-clone-source-v1-1-471cfc8a64a4@gmail.com>
References: <20261220-perf-btrfs-send-clone-source-v1-0-471cfc8a64a4@gmail.com>
In-Reply-To: <20261220-perf-btrfs-send-clone-source-v1-0-471cfc8a64a4@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797766259; l=8422;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=pQwvN609NutfkSW5RjqWFjKm/M+Jntwd8FELtfMek3Q=;
 b=FXqh6yW70N84TJrcXIjNH1TEDEJ7yGOvndlYb2vIELt6jMhgpm1OFtwuv1FK4Wri/TpeCkfe9
 eA3aa1Wf9TxBO7LTBpUHDm4vw1vhFtfeQrWupmx8ichkm8B8m71RRNw
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

For every data extent, find_extent_clone() resets the candidate in
every clone root. If we find a usable backref we then scan the roots
to choose the longest match. Both loops can touch thousands of entries
even when only one root shares the extent.

Keep the best match in the backref walk context instead. Prefer the
earlier entry in the sorted root array for equal partial matches and
keep the first match within a root. As before, stop the walk on the
first complete match. Only return the selected source after checking
for relocation.

Reuse the per-root flag to record whether this is the send root,
including when supplied by userspace. This keeps the entry size and
the limit on the number of sources unchanged.

In a two-vCPU KVM guest, sending a file with 4096 separate 8 KiB runs
to a memory-backed file with 2048 extra roots, one sharing the data,
took 13.9 ms in the ioctl instead of 21.6 ms. With one source it took
12.4 ms in both cases.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/btrfs/send.c | 103 +++++++++++++++-----------------------------------------
 1 file changed, 28 insertions(+), 75 deletions(-)

diff --git a/fs/btrfs/send.c b/fs/btrfs/send.c
index 3cc7749f04522a..d991bf4ea02264 100644
--- a/fs/btrfs/send.c
+++ b/fs/btrfs/send.c
@@ -82,7 +82,7 @@ struct clone_root {
 	u64 ino;
 	u64 offset;
 	u64 num_bytes;
-	bool found_ref;
+	bool is_send_root;
 };
 
 #define SEND_MAX_NAME_CACHE_SIZE			256
@@ -1249,8 +1249,8 @@ static int get_inode_path(struct btrfs_root *root,
 struct backref_ctx {
 	struct send_ctx *sctx;
 
-	/* number of total found references */
-	u64 found;
+	/* Best usable source for this extent, if any. */
+	struct clone_root *best;
 
 	/*
 	 * used for clones found in send_root. clones found behind cur_objectid
@@ -1296,12 +1296,13 @@ static int __clone_root_cmp_sort(const void *e1, const void *e2)
 
 /*
  * Called for every backref that is found for the current extent.
- * Results are collected in sctx->clone_roots->ino/offset.
+ * Keep the best source as we go, avoiding a scan of all clone roots.
  */
 static int iterate_backrefs(u64 ino, u64 offset, u64 num_bytes, u64 root_id,
 			    void *ctx_)
 {
 	struct backref_ctx *bctx = ctx_;
+	const struct clone_root *best = bctx->best;
 	struct clone_root *clone_root;
 
 	/* First check if the root is in the list of accepted clone sources */
@@ -1313,7 +1314,7 @@ static int iterate_backrefs(u64 ino, u64 offset, u64 num_bytes, u64 root_id,
 		return 0;
 
 	/* This is our own reference, bail out as we can't clone from it. */
-	if (clone_root->root == bctx->sctx->send_root &&
+	if (clone_root->is_send_root &&
 	    ino == bctx->cur_objectid &&
 	    offset == bctx->cur_offset)
 		return 0;
@@ -1322,7 +1323,7 @@ static int iterate_backrefs(u64 ino, u64 offset, u64 num_bytes, u64 root_id,
 	 * Make sure we don't consider clones from send_root that are
 	 * behind the current inode/offset.
 	 */
-	if (clone_root->root == bctx->sctx->send_root) {
+	if (clone_root->is_send_root) {
 		/*
 		 * If the source inode was not yet processed we can't issue a
 		 * clone operation, as the source extent does not exist yet at
@@ -1342,27 +1343,22 @@ static int iterate_backrefs(u64 ino, u64 offset, u64 num_bytes, u64 root_id,
 			return 0;
 	}
 
-	bctx->found++;
-	clone_root->found_ref = true;
-
 	/*
-	 * If the given backref refers to a file extent item with a larger
-	 * number of bytes than what we found before, use the new one so that
-	 * we clone more optimally and end up doing less writes and getting
-	 * less exclusive, non-shared extents at the destination.
+	 * Prefer the longest match. For equal lengths keep the first root
+	 * in the sorted clone_roots array and the first match in that root.
 	 */
-	if (num_bytes > clone_root->num_bytes) {
-		clone_root->ino = ino;
-		clone_root->offset = offset;
-		clone_root->num_bytes = num_bytes;
+	if (best && (num_bytes < best->num_bytes ||
+		     (num_bytes == best->num_bytes && clone_root >= best)))
+		return 0;
 
-		/*
-		 * Found a perfect candidate, so there's no need to continue
-		 * backref walking.
-		 */
-		if (num_bytes >= bctx->extent_len)
-			return BTRFS_ITERATE_EXTENT_INODES_STOP;
-	}
+	bctx->best = clone_root;
+	clone_root->ino = num_bytes ? ino : (u64)-1;
+	clone_root->offset = num_bytes ? offset : 0;
+	clone_root->num_bytes = num_bytes;
+
+	/* Stop walking as soon as we have a complete match. */
+	if (num_bytes && num_bytes >= bctx->extent_len)
+		return BTRFS_ITERATE_EXTENT_INODES_STOP;
 
 	return 0;
 }
@@ -1552,9 +1548,7 @@ static int find_extent_clone(struct send_ctx *sctx,
 	struct extent_buffer *eb = path->nodes[0];
 	struct backref_ctx backref_ctx = { 0 };
 	struct btrfs_backref_walk_ctx backref_walk_ctx = { 0 };
-	struct clone_root *cur_clone_root;
 	int compressed;
-	u32 i;
 
 	/*
 	 * With fallocate we can get prealloc extents beyond the inode's i_size,
@@ -1577,17 +1571,6 @@ static int find_extent_clone(struct send_ctx *sctx,
 	compressed = btrfs_file_extent_compression(eb, fi);
 	num_bytes = btrfs_file_extent_num_bytes(eb, fi);
 
-	/*
-	 * Setup the clone roots.
-	 */
-	for (i = 0; i < sctx->clone_roots_cnt; i++) {
-		cur_clone_root = sctx->clone_roots + i;
-		cur_clone_root->ino = (u64)-1;
-		cur_clone_root->offset = 0;
-		cur_clone_root->num_bytes = 0;
-		cur_clone_root->found_ref = false;
-	}
-
 	backref_ctx.sctx = sctx;
 	backref_ctx.cur_objectid = ino;
 	backref_ctx.cur_offset = data_offset;
@@ -1657,42 +1640,11 @@ static int find_extent_clone(struct send_ctx *sctx,
 	}
 	up_read(&fs_info->commit_root_sem);
 
-	if (!backref_ctx.found)
+	if (!backref_ctx.best)
 		return -ENOENT;
 
-	cur_clone_root = NULL;
-	for (i = 0; i < sctx->clone_roots_cnt; i++) {
-		struct clone_root *clone_root = &sctx->clone_roots[i];
-
-		if (!clone_root->found_ref)
-			continue;
-
-		/*
-		 * Choose the root from which we can clone more bytes, to
-		 * minimize write operations and therefore have more extent
-		 * sharing at the destination (the same as in the source).
-		 */
-		if (!cur_clone_root ||
-		    clone_root->num_bytes > cur_clone_root->num_bytes) {
-			cur_clone_root = clone_root;
-
-			/*
-			 * We found an optimal clone candidate (any inode from
-			 * any root is fine), so we're done.
-			 */
-			if (clone_root->num_bytes >= backref_ctx.extent_len)
-				break;
-		}
-	}
-
-	if (cur_clone_root) {
-		*found = cur_clone_root;
-		ret = 0;
-	} else {
-		ret = -ENOENT;
-	}
-
-	return ret;
+	*found = backref_ctx.best;
+	return 0;
 }
 
 static int read_symlink(struct btrfs_root *root,
@@ -5294,7 +5246,7 @@ static int send_clone(struct send_ctx *sctx,
 	TLV_PUT_U64(sctx, BTRFS_SEND_A_CLONE_LEN, len);
 	TLV_PUT_PATH(sctx, BTRFS_SEND_A_PATH, cur_inode_path);
 
-	if (clone_root->root == sctx->send_root) {
+	if (clone_root->is_send_root) {
 		ret = get_inode_gen(sctx->send_root, clone_root->ino, &gen);
 		if (ret < 0)
 			goto out;
@@ -6010,7 +5962,7 @@ static int clone_range(struct send_ctx *sctx, struct btrfs_path *dst_path,
 		 * receiver to fail. So if we reach the current eof, bail out
 		 * and fallback to a regular write.
 		 */
-		if (clone_root->root == sctx->send_root &&
+		if (clone_root->is_send_root &&
 		    clone_root->ino == sctx->cur_ino &&
 		    clone_root->offset >= sctx->cur_inode_next_write_offset)
 			break;
@@ -8208,6 +8160,7 @@ long btrfs_ioctl_send(struct btrfs_root *send_root, const struct btrfs_ioctl_sen
 			spin_unlock(&clone_root->root_item_lock);
 
 			sctx->clone_roots[i].root = clone_root;
+			sctx->clone_roots[i].is_send_root = (clone_root == sctx->send_root);
 			clone_sources_to_rollback = i + 1;
 		}
 		kvfree(clone_sources_tmp);
@@ -8244,8 +8197,8 @@ long btrfs_ioctl_send(struct btrfs_root *send_root, const struct btrfs_ioctl_sen
 	 * is behind the current send position. This is checked while searching
 	 * for possible clone sources.
 	 */
-	sctx->clone_roots[sctx->clone_roots_cnt++].root =
-		btrfs_grab_root(sctx->send_root);
+	sctx->clone_roots[sctx->clone_roots_cnt].root = btrfs_grab_root(sctx->send_root);
+	sctx->clone_roots[sctx->clone_roots_cnt++].is_send_root = true;
 
 	/* We do a bsearch later */
 	sort(sctx->clone_roots, sctx->clone_roots_cnt,

-- 
2.56.1


