Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336947;
	b=S1VBMq6d8tBIYmWvuckzpSvWT2gmcyMCikxIo7VAxQ6W56aTVWYzQcXNIGPCYJdm+tv/
	 tnbSVKX/Am6aspp0DiPzy64/L1n1TstGe+4LxzDN7hI9Kx+xJu3c4maRtWYUCZvo0tc9o
	 HpE7IytaWu0/0ThYYoSRcFGZAT+NCFzaV4a+Bk3/1fOuL5vL19TFA7xxbxgxGtTWJbazr
	 KOM5ER1dvmoc3gbGhPAX0gbw9ZyAQjrxGte10bfcL/d1t7Tbik2KKmk4XALJW4g9TkUqT
	 fqL5bRMLvNPrWUcC57nY/qrah7ufJ3l+rqpvWUqC300umJYSs5kJd98lZPjG0iV/fNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336947;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Iph9b3BaVI4q/yvBiGD1zZQpPVVfn/XoWsXEHIH6wxE=;
	b=0bshKMC1tL0LYGleE+RzsOny8SzaOS9eUocEaVpyYQhxVAS6iPRe8zQFeib+2RsMMCza
	 T9HMKctXERg/fizhLhaZMp6ADYBnhBiDATImQfsSQJzckeLaQNbK6g+bTkKm3URyJNpd4
	 8D42QyL4kJrf1bB2/ZNQ6JQbuCvw73ZR0TwekkAKYZ6rKqjiqtNZ2j7hiKol9noEvoUay
	 rhtkLAkwKwiWJLbWSYXhw5jJq+EMpGnwBX2IqYAEIKq5+vrPNHFIarZuqXo8zyqHwbFlU
	 /MGm/4XLqDmpp+29ivKO/l3J2xCiaES+TDSYIGJzh7BA8R9FB2XCcBnw6QUHagS7+gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fjo7pFmX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A167606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fjo7pFmX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04B591F000C2
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336947;
	bh=Iph9b3BaVI4q/yvBiGD1zZQpPVVfn/XoWsXEHIH6wxE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Fjo7pFmXS3niWNcNTfgRQpik1V0BbO6sl1RMZfDj4bHATmFwpLr5gL9XsBw/AQ92Y
	 ion3inpzndR055idGIlimAQo1U+OnGaHz5be6edm/AMILArcvoVMSR2rJK+V+fL18v
	 zs/S541gGYfyLgFTOr+m0RJyfOh/P4q7+xpjpUK/0wKga4Bey/kl32KYnZblaEOiwf
	 2idsf1mK/nlxS7i/t8e4gxPtB8DP0F/X+P6U3UXIe+Soy5Tz+Utt7DHunbTmoT/WNO
	 toApDGTdjldOox4ZuCH1ze5g8BaJATvR/ARRGqi+R5/eRgdvyyAE+XM6WU4Y0/Fn7q
	 xOI4YtIsqHLJg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3] btrfs: detect and warn if we don't log all csum items for an extent
Date: Thu,  3 Dec 2026 22:28:51 +0000
Message-ID: <3a6d8884bdf54fd6928297bbb9292313ba86f0e5.1796335078.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <be79da3d9b33a421f84a8d23c19612d8318588af.1796319861.git.fdmanana@suse.com>
References: <be79da3d9b33a421f84a8d23c19612d8318588af.1796319861.git.fdmanana@suse.com>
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

Currently we don't check if we logged all the csums for an extent, and
it's bad if we replay a log with missing csum items, as reads will fail
with -EIO. We recently found a few races that could result in logging
extents while the ordered extents had their IO still in progress, which
means their csums were often not yet available, neither in the ordered
extent nor in the csum root. So detect how many bytes of csums we log for
an extent and trigger a warning if we log less than expected, falling
back to a transaction commit as well.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---

V3: Also check if an in flight ordered extent has all expected csums
    attached to it. Refactor code to avoid duplication.

V2: Addressed Sashiko's review points.

 fs/btrfs/tree-log.c | 207 +++++++++++++++++++++++---------------------
 1 file changed, 108 insertions(+), 99 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 4c7cd9059ee8..00941a3e88ab 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -4777,6 +4777,52 @@ static bool log_extent_needs_stripe_tree(struct btrfs_fs_info *fs_info,
 	return btrfs_need_stripe_tree_update(fs_info, map->type);
 }
 
+static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
+				    struct btrfs_inode *inode,
+				    u64 start, u64 len)
+{
+	struct btrfs_root *csum_root;
+	LIST_HEAD(ordered_sums);
+	u64 logged_len = 0;
+	int ret;
+
+	csum_root = btrfs_csum_root(trans->fs_info, start);
+	if (unlikely(!csum_root)) {
+		btrfs_err(trans->fs_info,
+			  "missing csum root for extent at bytenr %llu",
+			  start);
+		return -EUCLEAN;
+	}
+
+	ret = btrfs_lookup_csums_list(csum_root, start, start + len - 1,
+				      &ordered_sums, false);
+	if (ret < 0)
+		return ret;
+	ret = 0;
+
+	while (!list_empty(&ordered_sums)) {
+		struct btrfs_ordered_sum *sums;
+
+		sums = list_first_entry(&ordered_sums, struct btrfs_ordered_sum, list);
+		if (!ret) {
+			logged_len += sums->len;
+			ret = log_csums(trans, inode, inode->root->log_root, sums);
+		}
+		list_del(&sums->list);
+		kfree(sums);
+	}
+
+	if (!ret && WARN_ON(logged_len < len)) {
+		btrfs_warn(trans->fs_info,
+"did not find all csums for inode %llu (root %llu), wanted %llu bytes found %llu bytes, falling back to transaction commit",
+			   btrfs_ino(inode), btrfs_root_id(inode->root),
+			   len, logged_len);
+		return BTRFS_LOG_FORCE_COMMIT;
+	}
+
+	return ret;
+}
+
 static noinline int copy_items(struct btrfs_trans_handle *trans,
 			       struct btrfs_inode *inode,
 			       struct btrfs_path *dst_path,
@@ -4844,10 +4890,6 @@ static noinline int copy_items(struct btrfs_trans_handle *trans,
 	dst_index = 0;
 	for (int i = 0; i < nr; i++) {
 		const int src_slot = start_slot + i;
-		struct btrfs_root *csum_root;
-		struct btrfs_ordered_sum *sums;
-		struct btrfs_ordered_sum *sums_next;
-		LIST_HEAD(ordered_sums);
 		u64 disk_bytenr;
 		u64 disk_num_bytes;
 		u64 extent_offset;
@@ -4921,28 +4963,9 @@ static noinline int copy_items(struct btrfs_trans_handle *trans,
 			extent_num_bytes = btrfs_file_extent_num_bytes(src, extent);
 		}
 
-		csum_root = btrfs_csum_root(trans->fs_info, disk_bytenr);
-		if (unlikely(!csum_root)) {
-			btrfs_err(trans->fs_info,
-				  "missing csum root for extent at bytenr %llu",
-				  disk_bytenr);
-			return -EUCLEAN;
-		}
-
 		disk_bytenr += extent_offset;
-		ret = btrfs_lookup_csums_list(csum_root, disk_bytenr,
-					      disk_bytenr + extent_num_bytes - 1,
-					      &ordered_sums, false);
-		if (ret < 0)
-			return ret;
-		ret = 0;
-
-		list_for_each_entry_safe(sums, sums_next, &ordered_sums, list) {
-			if (!ret)
-				ret = log_csums(trans, inode, log, sums);
-			list_del(&sums->list);
-			kfree(sums);
-		}
+		ret = log_csums_from_csum_root(trans, inode, disk_bytenr,
+					       extent_num_bytes);
 		if (ret)
 			return ret;
 
@@ -5033,6 +5056,35 @@ static int extent_cmp(void *priv, const struct list_head *a,
 	return 0;
 }
 
+static int log_ordered_extent_csums(struct btrfs_trans_handle *trans,
+				    struct btrfs_inode *inode,
+				    struct btrfs_root *log_root,
+				    struct btrfs_ordered_extent *ordered)
+{
+	struct btrfs_ordered_sum *sums;
+	u64 logged_len = 0;
+
+	list_for_each_entry(sums, &ordered->csum_list, list) {
+		int ret;
+
+		ret = log_csums(trans, inode, log_root, sums);
+		if (ret)
+			return ret;
+		logged_len += sums->len;
+	}
+
+
+	if (WARN_ON(logged_len < ordered->disk_num_bytes)) {
+		btrfs_warn(trans->fs_info,
+"did not find all csums for inode %llu (root %llu), wanted %llu bytes found %llu bytes, falling back to transaction commit",
+			   btrfs_ino(inode), btrfs_root_id(inode->root),
+			   ordered->disk_num_bytes, logged_len);
+		return BTRFS_LOG_FORCE_COMMIT;
+	}
+
+	return 0;
+}
+
 static int log_extent_csums(struct btrfs_trans_handle *trans,
 			    struct btrfs_inode *inode,
 			    struct btrfs_root *log_root,
@@ -5040,115 +5092,72 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 			    struct btrfs_log_ctx *ctx)
 {
 	struct btrfs_ordered_extent *ordered;
-	struct btrfs_root *csum_root;
+	const u64 em_end = btrfs_extent_map_end(em);
 	u64 block_start;
 	u64 csum_offset;
 	u64 csum_len;
 	u64 mod_start = em->start;
-	u64 mod_len = em->len;
-	LIST_HEAD(ordered_sums);
-	int ret = 0;
 
 	if (inode->flags & BTRFS_INODE_NODATASUM ||
 	    (em->flags & EXTENT_FLAG_PREALLOC) ||
 	    em->disk_bytenr == EXTENT_MAP_HOLE)
 		return 0;
 
+	/* block_start is already adjusted for the file extent offset. */
+	block_start = btrfs_extent_map_block_start(em);
+
 	list_for_each_entry(ordered, &ctx->ordered_extents, log_list) {
 		const u64 ordered_end = ordered->file_offset + ordered->num_bytes;
-		const u64 mod_end = mod_start + mod_len;
-		struct btrfs_ordered_sum *sums;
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
-		}
+			const u64 gap_len = ordered->file_offset - mod_start;
 
-		/*
-		 * To keep us from looping for the above case of an ordered
-		 * extent that falls inside of the logged extent.
-		 */
-		if (test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered->flags))
-			continue;
+			csum_offset = mod_start - em->start;
+			ASSERT(!btrfs_extent_map_is_compressed(em));
+			ret = log_csums_from_csum_root(trans, inode,
+						       block_start + csum_offset,
+						       gap_len);
+			if (ret)
+				return ret;
+		}
 
-		list_for_each_entry(sums, &ordered->csum_list, list) {
-			ret = log_csums(trans, inode, log_root, sums);
+		if (!test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered->flags)) {
+			ret = log_ordered_extent_csums(trans, inode, log_root,
+						       ordered);
 			if (ret)
 				return ret;
 		}
-	}
 
-	/* We're done, found all csums in the ordered extents. */
-	if (mod_len == 0)
-		return 0;
+		if (ordered_end >= em_end)
+			return 0;
+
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
-	}
-
-	/* block start is already adjusted for the file extent offset. */
-	block_start = btrfs_extent_map_block_start(em);
-	csum_root = btrfs_csum_root(trans->fs_info, block_start);
-	if (unlikely(!csum_root)) {
-		btrfs_err(trans->fs_info,
-			  "missing csum root for extent at bytenr %llu",
-			  block_start);
-		return -EUCLEAN;
+		csum_len = em_end - mod_start;
 	}
 
-	ret = btrfs_lookup_csums_list(csum_root, block_start + csum_offset,
-				      block_start + csum_offset + csum_len - 1,
-				      &ordered_sums, false);
-	if (ret < 0)
-		return ret;
-	ret = 0;
-
-	while (!list_empty(&ordered_sums)) {
-		struct btrfs_ordered_sum *sums = list_first_entry(&ordered_sums,
-								  struct btrfs_ordered_sum,
-								  list);
-		if (!ret)
-			ret = log_csums(trans, inode, log_root, sums);
-		list_del(&sums->list);
-		kfree(sums);
-	}
-
-	return ret;
+	return log_csums_from_csum_root(trans, inode, block_start + csum_offset,
+					csum_len);
 }
 
 static int log_one_extent(struct btrfs_trans_handle *trans,
-- 
2.53.0

