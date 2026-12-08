Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733872;
	b=thwlweiXlmrn3AQRCwncikx3MMacjJscluy9SdtEjXvmSGvxPn7OAzWde+U5qoY6LbVU
	 oAhWCIFpBPBW4cHAC373D291xV5sLhHtLYtJSu4ZzfkO78I8FwEWZvXNS2oVVOAVbTEwK
	 Rblj+X1/VnsYIRxhgN87191dG3zwxDZY8q6Hp23BSyk6Ap7Tkk5yQLT/EiAHut8FbaHHb
	 7ukBAU0Prb3JhWvUk9fdMR5bnx3FvPTjRZLV6xsX1rvSp6dH3NEDeznViuRh21yEWHJhT
	 qjbH6oRPA3qobN+jf3B1QC+iZuul26jnJQcZy+imsHB2UtUUTG1NdV0oCjizSqIWfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733872;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yqWXfmr1Et2J+/oM+pqBp3BXroh/n9q0muYNtEzP+KI=;
	b=mRGhI++YWN/5OtCULGQcQmeeIwLKWBzy+TwNhJs0OFZCtOHg5ctp0ikG5CG7nY/MXDkn
	 IdZt2PRrkWIqifnkEMWD63THVKGRA4WFg8oOg5jzbZuWSvOT9xfcZ7MM63kkmah3TRree
	 x1ZgQHx4m3Wv9za2ZQI83tGFKD6tHYBfhGUs201+T+w+LIP7k4lhRUkuwAbC5tn1jIk4e
	 zc1+hurVNbCuL3uuOTXxHMM62U33xKQ9mdcjOhk/vJQ+b4HdC7q2DGxYHUYq3LkmpEbUc
	 CyynEBY2m0xyvdlNMH9mfPWWs3221lQxgZ28BrR7t6DMLJJ+PYIadHL0slL/AtX3+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJoJcrTm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C03606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 12:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJoJcrTm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804DD1F00A07
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 12:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733872;
	bh=yqWXfmr1Et2J+/oM+pqBp3BXroh/n9q0muYNtEzP+KI=;
	h=From:To:Subject:Date;
	b=RJoJcrTmw9Zgs+KL9ucjQcJNfTsipbCaZuepi7g+0v3ZUujwmzasmGeD8cOOeeG3J
	 o1SKKc/ZB0OJ7W/TRUsGxs0N+Z+haeKWPm8o82H+SskvGj92A26AkqNxGW5gDyNlBh
	 0wPCnWEs4LcK2BrS713g731hbaLjLc2SoIlN3qa4cjbAbupv/UJt1at925QvhjsgqO
	 8A0PqCOl9pM9b+/AqutnQ7KMWadGZgrIfEcOA72hkxb4znPZgb3/3++mIlnMFDyGH7
	 MNODjXgE0dzeZbEXm5sccR5KpKL3prXvuKWDyfH+Vgy51yGUx1AXRMBOzzEW9nUPlt
	 wJIfPOFC6CVOA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: remove last_em_start from btrfs_bio_ctrl and simplify btrfs_do_readpage()
Date: Tue,  8 Dec 2026 12:44:26 +0000
Message-ID: <48d90a0ed495bb7a0d5eb7978ae16ffa7ee29c86.1796733601.git.fdmanana@suse.com>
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

We now have a pointer to a compressed extent map in struct btrfs_bio_ctrl,
introduced by the patch:

  "btrfs: pass the extent map to btrfs_submit_compressed_read()"

so the last_em_start field is now redundant as it can be used to determine
if the extent map we have in each iteration inside btrfs_do_readpage()
matches the previous one.

So remove last_em_start from btrfs_bio_ctrl and the logic that uses it
in btrfs_do_readpage(), as we already have logic there that accomplishes
the same but using btrfs_bio_ctrl::compressed_em:

    if (compress_type != BTRFS_COMPRESS_NONE &&
        bio_ctrl->compressed_em != em) {
           (...)
    }

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/extent_io.c | 81 +++++++++++++-------------------------------
 1 file changed, 23 insertions(+), 58 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 46a211460901..892f9a6f35a8 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -135,24 +135,6 @@ struct btrfs_bio_ctrl {
 
 	struct readahead_control *ractl;
 
-	/*
-	 * The start offset of the last used extent map by a read operation.
-	 *
-	 * This is for proper compressed read merge.
-	 * U64_MAX means we are starting the read and have made no progress yet.
-	 *
-	 * The current btrfs_bio_is_contig() only uses disk_bytenr as
-	 * the condition to check if the read can be merged with previous
-	 * bio, which is not correct. E.g. two file extents pointing to the
-	 * same extent but with different offset.
-	 *
-	 * So here we need to do extra checks to only merge reads that are
-	 * covered by the same extent map.
-	 * Just extent_map::start will be enough, as they are unique
-	 * inside the same inode.
-	 */
-	u64 last_em_start;
-
 	/* Referenced extent map of the last compressed range added to a bio. */
 	struct extent_map *compressed_em;
 };
@@ -1055,7 +1037,6 @@ static int btrfs_do_readpage(struct folio *folio, struct extent_map **em_cached,
 	u64 extent_offset;
 	u64 locked_end;
 	u64 last_byte = i_size_read(inode);
-	struct extent_map *em;
 	int ret = 0;
 	const size_t blocksize = fs_info->sectorsize;
 
@@ -1082,10 +1063,10 @@ static int btrfs_do_readpage(struct folio *folio, struct extent_map **em_cached,
 	for (u64 cur = start; cur <= end; cur += blocksize) {
 		enum btrfs_compression_type compress_type = BTRFS_COMPRESS_NONE;
 		unsigned long pg_offset = offset_in_folio(folio, cur);
-		bool force_bio_submit = false;
 		u64 disk_bytenr;
 		u64 block_start;
 		u64 em_gen;
+		struct extent_map *em;
 
 		ASSERT(IS_ALIGNED(cur, fs_info->sectorsize));
 		if (cur >= last_byte) {
@@ -1135,6 +1116,25 @@ static int btrfs_do_readpage(struct folio *folio, struct extent_map **em_cached,
 		else
 			block_start = btrfs_extent_map_block_start(em);
 
+		/* We've found a hole, just zero and go on. */
+		if (block_start == EXTENT_MAP_HOLE) {
+			btrfs_free_extent_map(em);
+			folio_zero_range(folio, pg_offset, blocksize);
+			end_folio_read(vi, folio, true, cur, blocksize);
+			continue;
+		}
+		/* The get_extent function already copied into the folio. */
+		if (block_start == EXTENT_MAP_INLINE) {
+			btrfs_free_extent_map(em);
+			end_folio_read(vi, folio, true, cur, blocksize);
+			continue;
+		}
+
+		if (bio_ctrl->compress_type != compress_type) {
+			submit_one_bio(bio_ctrl);
+			bio_ctrl->compress_type = compress_type;
+		}
+
 		/*
 		 * If we have a file range that points to a compressed extent
 		 * and it's followed by a consecutive file range that points
@@ -1169,41 +1169,6 @@ static int btrfs_do_readpage(struct folio *folio, struct extent_map **em_cached,
 		 * is a corner case so we prioritize correctness over
 		 * non-optimal behavior (submitting 2 bios for the same extent).
 		 */
-		if (compress_type != BTRFS_COMPRESS_NONE &&
-		    bio_ctrl->last_em_start != U64_MAX &&
-		    bio_ctrl->last_em_start != em->start)
-			force_bio_submit = true;
-
-		bio_ctrl->last_em_start = em->start;
-
-		em_gen = em->generation;
-
-		/* we've found a hole, just zero and go on */
-		if (block_start == EXTENT_MAP_HOLE) {
-			btrfs_free_extent_map(em);
-			folio_zero_range(folio, pg_offset, blocksize);
-			end_folio_read(vi, folio, true, cur, blocksize);
-			continue;
-		}
-		/* the get_extent function already copied into the folio */
-		if (block_start == EXTENT_MAP_INLINE) {
-			btrfs_free_extent_map(em);
-			end_folio_read(vi, folio, true, cur, blocksize);
-			continue;
-		}
-
-		if (bio_ctrl->compress_type != compress_type) {
-			submit_one_bio(bio_ctrl);
-			bio_ctrl->compress_type = compress_type;
-		}
-
-		if (force_bio_submit)
-			submit_one_bio(bio_ctrl);
-
-		/*
-		 * A compressed bio must read a single extent map. A map read
-		 * again after being dropped keeps its start, so compare the map.
-		 */
 		if (compress_type != BTRFS_COMPRESS_NONE &&
 		    bio_ctrl->compressed_em != em) {
 			submit_one_bio(bio_ctrl);
@@ -1211,8 +1176,10 @@ static int btrfs_do_readpage(struct folio *folio, struct extent_map **em_cached,
 			refcount_inc(&em->refs);
 			bio_ctrl->compressed_em = em;
 		}
+
+		em_gen = em->generation;
 		btrfs_free_extent_map(em);
-		em = NULL;
+
 		ret = submit_one_block(bio_ctrl, disk_bytenr, folio, pg_offset, em_gen);
 		/* Read submission should not fail. */
 		ASSERT(ret == 0);
@@ -1423,7 +1390,6 @@ int btrfs_read_folio(struct file *file, struct folio *folio)
 	struct extent_state *cached_state = NULL;
 	struct btrfs_bio_ctrl bio_ctrl = {
 		.opf = REQ_OP_READ,
-		.last_em_start = U64_MAX,
 	};
 	struct extent_map *em_cached = NULL;
 	struct fsverity_info *vi = NULL;
@@ -3010,7 +2976,6 @@ void btrfs_readahead(struct readahead_control *rac)
 	struct btrfs_bio_ctrl bio_ctrl = {
 		.opf = REQ_OP_READ | REQ_RAHEAD,
 		.ractl = rac,
-		.last_em_start = U64_MAX,
 	};
 	struct folio *folio;
 	struct inode *vfs_inode = rac->mapping->host;
-- 
2.53.0

