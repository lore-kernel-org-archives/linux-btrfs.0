Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660353;
	b=HON2qngGD4IC6K1zYK2ZFWMxCBYVHUCnNqe7eWeXGhAVjnyUDCXk6N10Rx/TItrYqpZB
	 YesWkPowDoOQwKjyIVOb4wbU64uxlyWz1ceeVjxglMAV4q3pU0Nsjxr0ttscwZfAqZerm
	 xlLZBmXscGd84/bgVwU1YDV481mOFWJ+QSq/B2Y98HCKGGtPg83tQ260jD1+MrLMiB2hO
	 yj0RykRrCA9FOC1dneZIxaVZTZxeKMaOBlUgBT55h38qW/iYFXFPe4gfV4vWwETaYoKuR
	 VqN8P3SDRfd1iuCu4/MWzG92nPFXNrcPVqXz34oQX32qi9ZqU3QqOwTZ5BpGkJy8nXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660353;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZpjZ7qkiVZRs0oqxwUqdT4ksUSLD3IcPHiFYIB09CYc=;
	b=jOGwz6kF0UaRGyhxu89gRU+yKqYTA7hf6iIJsxJoczBQ+Hp+Y9rwZOn4YJbd9j/prtOt
	 yfaayttJbz0W2U4jj2UAqTRoKpxp/Qm6QN/miCVOjCd68wvdGJ8JIB1n0ERLu2IczFDDx
	 kFmEXRgH3wIBSYXva2l6YaOMUWg1LiOPiaW57anVws2Ux42KxpN6regg1DF7VZ7prcHbr
	 JrPtbQTozE0c6Ku8jCuEATApWQ1o+bvW4HVfYmCI15awMNH1pAJCX9MWWEcB1uL1UCmeA
	 PVWeyrYsPxWKLeY4lxCQLLQ03efFH+KDj+0IdRBI8hWD4GTdZjYR1pgpU1qbK7hnJtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrdNn9BP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8AD606A31F
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrdNn9BP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322691F00936
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660352;
	bh=ZpjZ7qkiVZRs0oqxwUqdT4ksUSLD3IcPHiFYIB09CYc=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=lrdNn9BPe3d4raFRljv2dWXjuiJjmJ3rfrp3h6+XqVGpZdi7n4CxeQ3c6Nbj1nvMY
	 SxGIi6g2WHP7fnmbWjUvP8mtkUDXhZLwem8FlyO/Mbf3I5TECcIqAgzzwL2TVqgyz6
	 1nuPeA1T6lqi27tvWbhQ90kDThys/0Mv7vnkdaT/XeqJ6EsoxSChgVP4ohCUwXo1bV
	 BPNIhcC+fuJks/Ap7hOp0k4slLuDpbz1JXsAR02yKm4LPhX6qbuN7tWrVDuqDihq+T
	 jAtGmqYATOlREO4hoJ7yFLjp1WvY0zK3E3u0joDsIXZ0oMXXrmEC6h6mUmz/F4IMDb
	 S+M4vcDH/eTBQ==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 4/6] btrfs: simplify ordered extent iteration when logging csums
Date: Mon,  7 Dec 2026 16:19:02 +0000
Message-ID: <c5385b81a5fb4a78edee006a404543ce3d87c9d8.1796660254.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796660253.git.fdmanana@suse.com>
References: <cover.1796660253.git.fdmanana@suse.com>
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

The current logic is more complex, and larger, then it needs to be.
Make it easier to follow and shorter.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 78 +++++++++++++++++----------------------------
 1 file changed, 30 insertions(+), 48 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 44c1149f2a3c..5c740c53b799 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5068,12 +5068,12 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 			    struct btrfs_log_ctx *ctx)
 {
 	struct btrfs_ordered_extent *ordered;
-	u64 block_start;
+	const u64 em_end = btrfs_extent_map_end(em);
+	/* block_start is already adjusted for the file extent offset. */
+	const u64 block_start = btrfs_extent_map_block_start(em);
 	u64 csum_offset;
 	u64 csum_len;
 	u64 mod_start = em->start;
-	u64 mod_len = em->len;
-	int ret = 0;
 
 	if (inode->flags & BTRFS_INODE_NODATASUM ||
 	    (em->flags & EXTENT_FLAG_PREALLOC) ||
@@ -5082,72 +5082,54 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 
 	list_for_each_entry(ordered, &ctx->ordered_extents, log_list) {
 		const u64 ordered_end = ordered->file_offset + ordered->num_bytes;
-		const u64 mod_end = mod_start + mod_len;
-
-		if (mod_len == 0)
-			break;
+		int ret;
 
 		if (ordered_end <= mod_start)
 			continue;
-		if (mod_end <= ordered->file_offset)
+		if (em_end <= ordered->file_offset)
 			break;
 
 		/*
-		 * We are going to copy all the csums on this ordered extent, so
-		 * go ahead and adjust mod_start and mod_len in case this ordered
-		 * extent has already been logged.
+		 * Log csums from the csum root for any subrange before this
+		 * ordered extent. This avoids double-counting or masking
+		 * missing csums if an interior ordered extent hasn't completed
+		 * yet or completes concurrently.
 		 */
 		if (ordered->file_offset > mod_start) {
-			if (ordered_end >= mod_end)
-				mod_len = ordered->file_offset - mod_start;
-			/*
-			 * If we have this case
-			 *
-			 * |--------- logged extent ---------|
-			 *       |----- ordered extent ----|
-			 *
-			 * Just don't mess with mod_start and mod_len, we'll
-			 * just end up logging more csums than we need and it
-			 * will be ok.
-			 */
-		} else {
-			if (ordered_end < mod_end) {
-				mod_len = mod_end - ordered_end;
-				mod_start = ordered_end;
-			} else {
-				mod_len = 0;
-			}
+			const u64 gap_len = ordered->file_offset - mod_start;
+
+			csum_offset = mod_start - em->start;
+			ASSERT(!btrfs_extent_map_is_compressed(em));
+			ret = log_csums_from_csum_root(trans, inode,
+						       block_start + csum_offset,
+						       gap_len);
+			if (ret)
+				return ret;
 		}
 
-		/*
-		 * To keep us from looping for the above case of an ordered
-		 * extent that falls inside of the logged extent.
-		 */
-		if (test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered->flags))
-			continue;
+		if (!test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered->flags)) {
+			ret = log_csums_from_ordered_extent(trans, inode, ordered);
+			if (ret)
+				return ret;
+		}
 
-		ret = log_csums_from_ordered_extent(trans, inode, ordered);
-		if (ret)
-			return ret;
-	}
+		if (ordered_end >= em_end)
+			return 0;
 
-	/* We're done, found all csums in the ordered extents. */
-	if (mod_len == 0)
-		return 0;
+		mod_start = ordered_end;
+	}
 
 	/* If we're compressed we have to save the entire range of csums. */
 	if (btrfs_extent_map_is_compressed(em)) {
+		ASSERT(mod_start == em->start);
 		csum_offset = 0;
 		csum_len = em->disk_num_bytes;
 	} else {
 		csum_offset = mod_start - em->start;
-		csum_len = mod_len;
+		csum_len = em_end - mod_start;
 	}
 
-	/* block start is already adjusted for the file extent offset. */
-	block_start = btrfs_extent_map_block_start(em) + csum_offset;
-
-	return log_csums_from_csum_root(trans, inode, block_start, csum_len);
+	return log_csums_from_csum_root(trans, inode, block_start + csum_offset, csum_len);
 }
 
 static int log_one_extent(struct btrfs_trans_handle *trans,
-- 
2.53.0

