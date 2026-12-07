Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654305;
	b=yY/gfzEwoQxiVvidB1BR+LwPM7+6Gd8fPWfbQnalwly4ak7J0ZW+09+f4t+0YbAJSIo8
	 4Oiej+t8sqX0rRIpcQVRRlj54E1LuTv3FPx7P1gI3/5q7XIhPyotDfHtrHpjGnf7t/Icj
	 NBkjlGlOciNtneBVviZE0FnIVX45SGD6y87Fq6qEG8TLYoRksCUk70/vrdcGiFsQvoqfp
	 eNvs0NW46nEJfXO4b7qLg0IK0FnH4/k4n36ZIAI0zJm/WNqGduX2Oc8uDE000AIYhHvi3
	 9p8bHJ6smYSZLo5E2tYqrdjnwI5OJvi020Va0AgLXkGpkLipfllnaEjScX+X+4Zukug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654305;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=oCKLLpA4BTy7/qH+uTrPyToO1QnOFHRRKfa/KnHcgFo=;
	b=TgwvvPSIjJfFKVxrF1BLleZRdCK3jDid4OszsCNXcpp8AB1MCjQmDk1AVeJc6cpKq/YB
	 P3glkuRMZBoQpPQPx72JO43owkZDssmE9rqHEBfEUNqSgXUvHWB7SZa5XzyaScsUc1YJE
	 BbIBS97fJMdcUq7CCWpfd8bDiElATkRAtypvpT54lzddb+UhYOQnwlL953Zyc+jvHiBQc
	 GzN7sR4rc2irJpBoy0EGcXVW3u8iZiK3wCaxOLGs3H8k/98p/rEXJ2tmePWyQD/Yku5+z
	 KG0N1N4EkUo0zny2+sa9mUDVvpwpLaJgZYMwiNoSMhNNeOlTnRmtuFKOYGiQy3lKD8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=NiBrGfg+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE102606A335
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE102606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=NiBrGfg+
ARC-Seal: i=1; a=rsa-sha256; t=1796654296; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=DoDQ7V0l/Myowyn9x9J2c6lugsltmQAsB/ZUlKKzFk6Bsq8lXINN3d4DcohDDKKP+zZEFGs5ak/8EWpqdMFTckSAuiC/bq0XCn+PCw1raf+vkgRNwRRKMAXvVda9vqAl/Mg8aOBoLl9b9tlPSNgu3gRb6LixQXcRsr4jLLwFOlY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796654296; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=oCKLLpA4BTy7/qH+uTrPyToO1QnOFHRRKfa/KnHcgFo=; 
	b=bmk5pmnTuswqd6ZpyKsdwd4H1WdQm1hRFwsMK0RJzkLyVJ1EymGfOM8NVE1Xhi42Id7AQ2j2ngw9GiiEcdlmYiOl0HEKXKgwXjvgRG+6+mpR76ajqJQbO2lC46zcBBRd6jO55liZs2KgpkiNSxAwqNTf1M0M2jI9OZ6ySPmUMz8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=NiBrGfg+jlzNyPP18wrPpe+qMmm1xjPErQ7wEmN43JQfZuL0GO1QBzOGvsZRasIedqeuAv6PpHPn8OgPn3WIw7/xxeqStElFD/z0d6iI+zbWTXcn1DWT8BLxdeVC50jM013tMSgNxRrtGCKYq62s8gQh0S2N6dz/6L4DxhZk8F4=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=oCKLLpA4BTy7/qH+uTrPyToO1QnOFHRRKfa/KnHcgFo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796654293293823.6447668779974;
	Mon, 7 Dec 2026 06:38:13 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [RFC PATCH 2/6] btrfs: support experimental three-copy DUP on one device
Date: Mon,  7 Dec 2026 22:37:59 +0800
Message-ID: <0445fdd62aaf38a253e0490010eac3128ac1f332.1796633338.git.me@linux.beauty>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <linux-cover.1796633338.git.me@linux.beauty>
References: <linux-cover.1796633338.git.me@linux.beauty>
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
X-ZohoMailClient: External

Two localized failures can exhaust both copies of a DUP block. Allow a
third full-length stripe on the same member device. Validate its device
identity, physical alignment and separation from the other two stripes.
A single surviving checksummed copy suffices for normal read repair.

Use a fixed RAID attribute entry for allocation, available space and
reporting. Its block groups share the existing DUP mapping geometry but
have their own space-info list. Represent the profile on disk with the
DUP bit and two modifier bits. Both bits are needed to read the existing
three-copy experimental images. Other unassigned chunk bits stay free.
Reject unsupported layouts and balance targets before allocation.

Only experimental kernels can create or mount the format. A paused
balance keeps the incompat bit until it and the final group are gone.

Signed-off-by: Li Chen <me@linux.beauty>
---
 fs/btrfs/Kconfig                |   2 +
 fs/btrfs/block-group.c          |  64 +++++++++++----
 fs/btrfs/block-group.h          |   2 +-
 fs/btrfs/extent-tree.c          |  11 ++-
 fs/btrfs/fs.h                   |   1 +
 fs/btrfs/space-info.c           |   2 +-
 fs/btrfs/super.c                |   5 +-
 fs/btrfs/sysfs.c                |   2 +
 fs/btrfs/transaction.c          |   2 +-
 fs/btrfs/tree-checker.c         |  87 +++++++++++++++++++-
 fs/btrfs/tree-checker.h         |   2 +-
 fs/btrfs/volumes.c              | 140 +++++++++++++++++++++++++++-----
 fs/btrfs/volumes.h              |   3 +-
 fs/btrfs/zoned.c                |   2 +-
 include/uapi/linux/btrfs.h      |   1 +
 include/uapi/linux/btrfs_tree.h |  19 +++++
 16 files changed, 298 insertions(+), 47 deletions(-)

diff --git a/fs/btrfs/Kconfig b/fs/btrfs/Kconfig
index 47faa08d90597..ac8c51c363db9 100644
--- a/fs/btrfs/Kconfig
+++ b/fs/btrfs/Kconfig
@@ -93,6 +93,8 @@ config BTRFS_EXPERIMENTAL
 
 	  Current list:
 
+	  - dup=3 - three copies on one device
+
 	  - RAID mirror read policy - additional read policies for balancing
 				      reading from redundant block group
 				      profiles (currently: pid, round-robin,
diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index dd13856c4b0da..5e5adff3fd462 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -149,12 +149,14 @@ static u64 btrfs_reduce_alloc_profile(struct btrfs_fs_info *fs_info, u64 flags)
 		allowed = BTRFS_BLOCK_GROUP_RAID10;
 	else if (allowed & BTRFS_BLOCK_GROUP_RAID1)
 		allowed = BTRFS_BLOCK_GROUP_RAID1;
+	else if (allowed & BTRFS_BLOCK_GROUP_DUP3_MODIFIER)
+		allowed = BTRFS_BLOCK_GROUP_DUP3;
 	else if (allowed & BTRFS_BLOCK_GROUP_DUP)
 		allowed = BTRFS_BLOCK_GROUP_DUP;
 	else if (allowed & BTRFS_BLOCK_GROUP_RAID0)
 		allowed = BTRFS_BLOCK_GROUP_RAID0;
 
-	flags &= ~BTRFS_BLOCK_GROUP_PROFILE_MASK;
+	flags &= ~(BTRFS_BLOCK_GROUP_PROFILE_MASK | BTRFS_BLOCK_GROUP_DUP3_MODIFIER);
 
 	return extended_to_chunk(flags | allowed);
 }
@@ -1008,10 +1010,17 @@ int btrfs_cache_block_group(struct btrfs_block_group *cache, bool wait)
 	return ret;
 }
 
+/* Keep DUP and DUP3 independent in the set of available profiles. */
+static u64 avail_alloc_bits(u64 flags)
+{
+	if (flags & BTRFS_BLOCK_GROUP_DUP3_MODIFIER)
+		return BTRFS_BLOCK_GROUP_DUP3_MODIFIER;
+	return chunk_to_extended(flags) & BTRFS_EXTENDED_PROFILE_MASK;
+}
+
 static void clear_avail_alloc_bits(struct btrfs_fs_info *fs_info, u64 flags)
 {
-	u64 extra_flags = chunk_to_extended(flags) &
-				BTRFS_EXTENDED_PROFILE_MASK;
+	u64 extra_flags = avail_alloc_bits(flags);
 
 	write_seqlock(&fs_info->profiles_lock);
 	if (flags & BTRFS_BLOCK_GROUP_DATA)
@@ -1348,6 +1357,11 @@ int btrfs_remove_block_group(struct btrfs_trans_handle *trans,
 	return ret;
 }
 
+static unsigned int block_group_removal_items(unsigned int stripes)
+{
+	return 4 + stripes;
+}
+
 struct btrfs_trans_handle *btrfs_start_trans_remove_block_group(
 		struct btrfs_fs_info *fs_info, const u64 chunk_offset)
 {
@@ -1385,7 +1399,7 @@ struct btrfs_trans_handle *btrfs_start_trans_remove_block_group(
 	 * more device items and remove one chunk item), but this is done at
 	 * btrfs_remove_chunk() through a call to check_system_chunk().
 	 */
-	num_items = 4 + map->num_stripes;
+	num_items = block_group_removal_items(map->num_stripes);
 	btrfs_free_chunk_map(map);
 
 	return btrfs_start_transaction_fallback_global_rsv(root, num_items);
@@ -1696,6 +1710,17 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 		 * needing to allocate extents from the block group.
 		 */
 		used = btrfs_space_info_used(space_info, true);
+		/*
+		 * Removing a small DUP group can reserve more metadata than the
+		 * group itself holds. Keep enough room in the remaining groups
+		 * to avoid allocating a replacement solely to free this one.
+		 */
+		if ((block_group->flags & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) &&
+		    (block_group->flags & BTRFS_BLOCK_GROUP_METADATA)) {
+			unsigned int items = block_group_removal_items(BTRFS_DUP3_STRIPES);
+
+			used += btrfs_calc_insert_metadata_size(fs_info, items);
+		}
 		if (((space_info->total_bytes - block_group->length < used &&
 		      block_group->zone_unusable < block_group->length) ||
 		     has_unwritten_metadata(block_group)) &&
@@ -2265,8 +2290,7 @@ static int find_first_block_group(struct btrfs_fs_info *fs_info,
 
 static void set_avail_alloc_bits(struct btrfs_fs_info *fs_info, u64 flags)
 {
-	u64 extra_flags = chunk_to_extended(flags) &
-				BTRFS_EXTENDED_PROFILE_MASK;
+	u64 extra_flags = avail_alloc_bits(flags);
 
 	write_seqlock(&fs_info->profiles_lock);
 	if (flags & BTRFS_BLOCK_GROUP_DATA)
@@ -3190,8 +3214,17 @@ int btrfs_inc_block_group_ro(struct btrfs_block_group *cache,
 		 */
 		alloc_flags = btrfs_get_alloc_profile(fs_info, cache->flags);
 		if (alloc_flags != cache->flags) {
+			u64 extent_size = 0;
+
+			/* The largest source extent cannot exceed the bytes used. */
+			if ((alloc_flags & BTRFS_BLOCK_GROUP_DATA) &&
+			    (alloc_flags & BTRFS_BLOCK_GROUP_DUP3_MODIFIER)) {
+				spin_lock(&cache->lock);
+				extent_size = min_t(u64, cache->used, BTRFS_MAX_EXTENT_SIZE);
+				spin_unlock(&cache->lock);
+			}
 			ret = btrfs_chunk_alloc(trans, space_info, alloc_flags,
-						CHUNK_ALLOC_FORCE);
+						CHUNK_ALLOC_FORCE, extent_size);
 			/*
 			 * ENOSPC is allowed here, we may have enough space
 			 * already allocated at the new raid level to carry on
@@ -3219,7 +3252,7 @@ int btrfs_inc_block_group_ro(struct btrfs_block_group *cache,
 		goto unlock_out;
 
 	alloc_flags = btrfs_get_alloc_profile(fs_info, space_info->flags);
-	ret = btrfs_chunk_alloc(trans, space_info, alloc_flags, CHUNK_ALLOC_FORCE);
+	ret = btrfs_chunk_alloc(trans, space_info, alloc_flags, CHUNK_ALLOC_FORCE, 0);
 	if (ret < 0)
 		goto out;
 	/*
@@ -3794,12 +3827,12 @@ int btrfs_force_chunk_alloc(struct btrfs_trans_handle *trans, u64 type)
 		return -EINVAL;
 	}
 
-	return btrfs_chunk_alloc(trans, space_info, alloc_flags, CHUNK_ALLOC_FORCE);
+	return btrfs_chunk_alloc(trans, space_info, alloc_flags, CHUNK_ALLOC_FORCE, 0);
 }
 
 static struct btrfs_block_group *do_chunk_alloc(struct btrfs_trans_handle *trans,
 						struct btrfs_space_info *space_info,
-						u64 flags)
+						u64 flags, u64 extent_size)
 {
 	struct btrfs_block_group *bg;
 	int ret;
@@ -3812,7 +3845,7 @@ static struct btrfs_block_group *do_chunk_alloc(struct btrfs_trans_handle *trans
 	 */
 	check_system_chunk(trans, flags);
 
-	bg = btrfs_create_chunk(trans, space_info, flags);
+	bg = btrfs_create_chunk(trans, space_info, flags, extent_size);
 	if (IS_ERR(bg)) {
 		ret = PTR_ERR(bg);
 		goto out;
@@ -3869,7 +3902,7 @@ static struct btrfs_block_group *do_chunk_alloc(struct btrfs_trans_handle *trans
 			goto out;
 		}
 
-		sys_bg = btrfs_create_chunk(trans, sys_space_info, sys_flags);
+		sys_bg = btrfs_create_chunk(trans, sys_space_info, sys_flags, 0);
 		if (IS_ERR(sys_bg)) {
 			ret = PTR_ERR(sys_bg);
 			btrfs_abort_transaction(trans, ret);
@@ -4001,6 +4034,7 @@ static struct btrfs_block_group *do_chunk_alloc(struct btrfs_trans_handle *trans
  * This function, btrfs_chunk_alloc(), belongs to phase 1.
  *
  * @space_info: specify which space_info the new chunk should belong to.
+ * @extent_size: data extent size to accommodate, or 0 for speculative allocation.
  *
  * If @force is CHUNK_ALLOC_FORCE:
  *    - return 1 if it successfully allocates a chunk,
@@ -4012,7 +4046,7 @@ static struct btrfs_block_group *do_chunk_alloc(struct btrfs_trans_handle *trans
  */
 int btrfs_chunk_alloc(struct btrfs_trans_handle *trans,
 		      struct btrfs_space_info *space_info, u64 flags,
-		      enum btrfs_chunk_alloc_enum force)
+		      enum btrfs_chunk_alloc_enum force, u64 extent_size)
 {
 	struct btrfs_fs_info *fs_info = trans->fs_info;
 	struct btrfs_block_group *ret_bg;
@@ -4113,7 +4147,7 @@ int btrfs_chunk_alloc(struct btrfs_trans_handle *trans,
 			force_metadata_allocation(fs_info);
 	}
 
-	ret_bg = do_chunk_alloc(trans, space_info, flags);
+	ret_bg = do_chunk_alloc(trans, space_info, flags, extent_size);
 	trans->allocating_chunk = false;
 
 	if (IS_ERR(ret_bg)) {
@@ -4203,7 +4237,7 @@ static void reserve_chunk_space(struct btrfs_trans_handle *trans,
 		 * the paths we visit in the chunk tree (they were already COWed
 		 * or created in the current transaction for example).
 		 */
-		bg = btrfs_create_chunk(trans, space_info, flags);
+		bg = btrfs_create_chunk(trans, space_info, flags, 0);
 		if (IS_ERR(bg)) {
 			ret = PTR_ERR(bg);
 		} else {
diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
index 7acc82edc1f5e..a22ce87bf207b 100644
--- a/fs/btrfs/block-group.h
+++ b/fs/btrfs/block-group.h
@@ -366,7 +366,7 @@ void btrfs_free_reserved_bytes(struct btrfs_block_group *cache, u64 num_bytes,
 			       bool is_delalloc);
 int btrfs_chunk_alloc(struct btrfs_trans_handle *trans,
 		      struct btrfs_space_info *space_info, u64 flags,
-		      enum btrfs_chunk_alloc_enum force);
+		      enum btrfs_chunk_alloc_enum force, u64 extent_size);
 int btrfs_force_chunk_alloc(struct btrfs_trans_handle *trans, u64 type);
 void check_system_chunk(struct btrfs_trans_handle *trans, const u64 type);
 void btrfs_reserve_chunk_metadata(struct btrfs_trans_handle *trans,
diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index 517078a89a292..7ef42a08ff808 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -65,6 +65,11 @@ static int find_next_key(const struct btrfs_path *path, int level,
 
 static int block_group_bits(const struct btrfs_block_group *cache, u64 bits)
 {
+	/* Metadata may use three-copy groups while converting back to DUP. */
+	if ((bits & BTRFS_BLOCK_GROUP_DUP) && (bits & BTRFS_BLOCK_GROUP_DATA) &&
+	    !(bits & BTRFS_BLOCK_GROUP_METADATA) &&
+	    ((cache->flags ^ bits) & BTRFS_BLOCK_GROUP_DUP3_MODIFIER))
+		return false;
 	return (cache->flags & bits) == bits;
 }
 
@@ -4395,7 +4400,7 @@ static int find_free_extent_update_loop(struct btrfs_fs_info *fs_info,
 			return PTR_ERR(trans);
 
 		ret = btrfs_chunk_alloc(trans, space_info, ffe_ctl->flags,
-					CHUNK_ALLOC_FORCE_FOR_EXTENT);
+					CHUNK_ALLOC_FORCE_FOR_EXTENT, ffe_ctl->num_bytes);
 
 		/* Do not bail out on ENOSPC since we can do more. */
 		if (ret == -ENOSPC) {
@@ -4404,6 +4409,10 @@ static int find_free_extent_update_loop(struct btrfs_fs_info *fs_info,
 		} else if (unlikely(ret < 0)) {
 			btrfs_abort_transaction(trans, ret);
 		} else {
+			/* A concurrent allocator may have created a smaller DUP group. */
+			if (ret == 0 && (ffe_ctl->flags & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) &&
+			    ffe_ctl->min_alloc_size > fs_info->sectorsize)
+				ffe_ctl->loop = LOOP_UNSET_SIZE_CLASS;
 			ret = 0;
 		}
 
diff --git a/fs/btrfs/fs.h b/fs/btrfs/fs.h
index de6ddb4745846..8a243b7dbfc64 100644
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@ -325,6 +325,7 @@ enum {
 	 */
 #define BTRFS_FEATURE_INCOMPAT_SUPP		\
 	(BTRFS_FEATURE_INCOMPAT_SUPP_STABLE |	\
+	 BTRFS_FEATURE_INCOMPAT_DUP3		|	\
 	 BTRFS_FEATURE_INCOMPAT_RAID_STRIPE_TREE | \
 	 BTRFS_FEATURE_INCOMPAT_EXTENT_TREE_V2 | \
 	 BTRFS_FEATURE_INCOMPAT_REMAP_TREE)
diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
index 325908da0c65d..f49fc7fb6c908 100644
--- a/fs/btrfs/space-info.c
+++ b/fs/btrfs/space-info.c
@@ -905,7 +905,7 @@ static void flush_space(struct btrfs_space_info *space_info, u64 num_bytes,
 		ret = btrfs_chunk_alloc(trans, space_info,
 				btrfs_get_alloc_profile(fs_info, space_info->flags),
 				(state == ALLOC_CHUNK) ? CHUNK_ALLOC_NO_FORCE :
-					CHUNK_ALLOC_FORCE);
+					CHUNK_ALLOC_FORCE, 0);
 		btrfs_end_transaction(trans);
 
 		if (ret > 0 || ret == -ENOSPC)
diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index 691b5d36e6182..ff3f699a4407f 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -1730,10 +1730,11 @@ static int btrfs_statfs(struct dentry *dentry, struct kstatfs *buf)
 			total_free_data -=
 				btrfs_account_ro_block_groups_free_space(found);
 
+			/* Profile indices do not order replication factors. */
 			for (i = 0; i < BTRFS_NR_RAID_TYPES; i++) {
 				if (!list_empty(&found->block_groups[i]))
-					factor = btrfs_bg_type_to_factor(
-						btrfs_raid_array[i].bg_flag);
+					factor = max_t(unsigned int, factor,
+						       btrfs_raid_array[i].ncopies);
 			}
 		}
 
diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
index 51ad792200578..2f98fe6cb28af 100644
--- a/fs/btrfs/sysfs.c
+++ b/fs/btrfs/sysfs.c
@@ -182,6 +182,7 @@ BTRFS_FEAT_ATTR_INCOMPAT(simple_quota, SIMPLE_QUOTA);
 BTRFS_FEAT_ATTR_INCOMPAT(zoned, ZONED);
 #endif
 #ifdef CONFIG_BTRFS_EXPERIMENTAL
+BTRFS_FEAT_ATTR_INCOMPAT(dup3, DUP3);
 /* Remove once support for extent tree v2 is feature complete */
 BTRFS_FEAT_ATTR_INCOMPAT(extent_tree_v2, EXTENT_TREE_V2);
 /* Remove once support for raid stripe tree is feature complete. */
@@ -218,6 +219,7 @@ static struct attribute *btrfs_supported_feature_attrs[] = {
 	BTRFS_FEAT_ATTR_PTR(zoned),
 #endif
 #ifdef CONFIG_BTRFS_EXPERIMENTAL
+	BTRFS_FEAT_ATTR_PTR(dup3),
 	BTRFS_FEAT_ATTR_PTR(extent_tree_v2),
 	BTRFS_FEAT_ATTR_PTR(raid_stripe_tree),
 	BTRFS_FEAT_ATTR_PTR(remap_tree),
diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
index df3a3c78e6810..1fd79730bb563 100644
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -816,7 +816,7 @@ start_transaction(struct btrfs_root *root, unsigned int num_items,
 		u64 flags = space_info->flags;
 
 		btrfs_chunk_alloc(h, space_info, btrfs_get_alloc_profile(fs_info, flags),
-				  CHUNK_ALLOC_NO_FORCE);
+				  CHUNK_ALLOC_NO_FORCE, 0);
 	}
 
 	/*
diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 89eaf7e724a50..2cc5dc8745b05 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -813,6 +813,12 @@ static int check_block_group_item(struct extent_buffer *leaf,
 	}
 
 	flags = btrfs_stack_block_group_flags(&bgi);
+	if (!btrfs_valid_dup3_flags(flags) ||
+	    ((flags & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) &&
+	     !btrfs_fs_incompat(fs_info, DUP3))) {
+		block_group_err(leaf, slot, "invalid DUP flags 0x%llx", flags);
+		return -EUCLEAN;
+	}
 	if (unlikely(hweight64(flags & BTRFS_BLOCK_GROUP_PROFILE_MASK) > 1)) {
 		block_group_err(leaf, slot,
 "invalid profile flags, have 0x%llx (%lu bits set) expect no more than 1 bit set",
@@ -956,6 +962,36 @@ static bool valid_stripe_count(u64 profile, u16 num_stripes, u16 sub_stripes)
 	}
 }
 
+/* Three-copy DUP orders its stripes by address, so overlap checking is linear. */
+static bool valid_dup_stripes(const struct extent_buffer *leaf, const struct btrfs_chunk *chunk,
+			      u64 length, u32 sectorsize)
+{
+	struct btrfs_stripe first;
+	u64 end = 0;
+
+	for (unsigned int i = 0; i < BTRFS_DUP3_STRIPES; i++) {
+		unsigned long ptr = (unsigned long)chunk + offsetof(struct btrfs_chunk, stripe) +
+				    i * sizeof(struct btrfs_stripe);
+		struct btrfs_stripe stripe;
+		u64 start;
+
+		if (leaf)
+			read_extent_buffer(leaf, &stripe, ptr, sizeof(stripe));
+		else
+			memcpy(&stripe, (const void *)ptr, sizeof(stripe));
+		if (i == 0)
+			first = stripe;
+		else if (stripe.devid != first.devid ||
+			 memcmp(stripe.dev_uuid, first.dev_uuid, BTRFS_UUID_SIZE))
+			return false;
+		start = btrfs_stack_stripe_offset(&stripe);
+		if (!IS_ALIGNED(start, sectorsize) || start < end ||
+		    check_add_overflow(start, length, &end))
+			return false;
+	}
+	return true;
+}
+
 /*
  * The common chunk check which could also work on super block sys chunk array.
  *
@@ -1108,6 +1144,20 @@ int btrfs_check_chunk_valid(const struct btrfs_fs_info *fs_info,
 	}
 
 	features = btrfs_super_incompat_flags(fs_info->super_copy);
+	if (type & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) {
+		unsigned int copies = btrfs_dup_stripes(type);
+
+		if ((type & BTRFS_BLOCK_GROUP_PROFILE_MASK) != BTRFS_BLOCK_GROUP_DUP ||
+		    !(features & BTRFS_FEATURE_INCOMPAT_DUP3) ||
+		    (features & BTRFS_FEATURE_INCOMPAT_ZONED) || !btrfs_valid_dup3_flags(type) ||
+		    (num_stripes && (num_stripes != copies ||
+			!valid_dup_stripes(leaf, chunk, length, sectorsize)))) {
+			chunk_err(fs_info, leaf, chunk, logical,
+				  "invalid DUP copy count or stripe layout, copies %u stripes %u",
+				  copies, num_stripes);
+			return -EUCLEAN;
+		}
+	}
 	if (features & BTRFS_FEATURE_INCOMPAT_MIXED_GROUPS)
 		mixed = true;
 
@@ -1134,7 +1184,7 @@ int btrfs_check_chunk_valid(const struct btrfs_fs_info *fs_info,
 		return -EUCLEAN;
 	}
 
-	if (unlikely(!remapped &&
+	if (unlikely(!remapped && !(type & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) &&
 		     !valid_stripe_count(type & BTRFS_BLOCK_GROUP_PROFILE_MASK,
 					 num_stripes, sub_stripes))) {
 		chunk_err(fs_info, leaf, chunk, logical,
@@ -2438,6 +2488,37 @@ static int check_free_space_bitmap(struct extent_buffer *leaf,
 	return 0;
 }
 
+static bool valid_balance_dup3_flags(const struct btrfs_fs_info *fs_info,
+				     const struct btrfs_disk_balance_args *args)
+{
+	u64 flags = le64_to_cpu(args->flags);
+	u64 target = (flags & BTRFS_BALANCE_ARGS_CONVERT) ? le64_to_cpu(args->target) : 0;
+	u64 profiles = (flags & BTRFS_BALANCE_ARGS_PROFILES) ? le64_to_cpu(args->profiles) : 0;
+
+	if (!btrfs_valid_dup3_flags(target) || !btrfs_valid_dup3_flags(profiles))
+		return false;
+	return !((target | profiles) & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) ||
+	       btrfs_fs_incompat(fs_info, DUP3);
+}
+
+static int check_balance_item(struct extent_buffer *leaf, int slot)
+{
+	struct btrfs_balance_item item;
+
+	if (btrfs_item_size(leaf, slot) < sizeof(item)) {
+		generic_err(leaf, slot, "truncated balance item");
+		return -EUCLEAN;
+	}
+	read_extent_buffer(leaf, &item, btrfs_item_ptr_offset(leaf, slot), sizeof(item));
+	if (!valid_balance_dup3_flags(leaf->fs_info, &item.data) ||
+	    !valid_balance_dup3_flags(leaf->fs_info, &item.meta) ||
+	    !valid_balance_dup3_flags(leaf->fs_info, &item.sys)) {
+		generic_err(leaf, slot, "invalid DUP copy count in balance item");
+		return -EUCLEAN;
+	}
+	return 0;
+}
+
 /*
  * Common point to switch the item-specific validation.
  */
@@ -2468,6 +2549,10 @@ static enum btrfs_tree_block_status check_leaf_item(struct extent_buffer *leaf,
 	case BTRFS_INODE_EXTREF_KEY:
 		ret = check_inode_extref(leaf, key, prev_key, slot);
 		break;
+	case BTRFS_TEMPORARY_ITEM_KEY:
+		if (key->objectid == BTRFS_BALANCE_OBJECTID && key->offset == 0)
+			ret = check_balance_item(leaf, slot);
+		break;
 	case BTRFS_BLOCK_GROUP_ITEM_KEY:
 		ret = check_block_group_item(leaf, key, slot);
 		break;
diff --git a/fs/btrfs/tree-checker.h b/fs/btrfs/tree-checker.h
index 833e2fd989ebb..d89048208227c 100644
--- a/fs/btrfs/tree-checker.h
+++ b/fs/btrfs/tree-checker.h
@@ -60,7 +60,7 @@ enum btrfs_tree_block_status {
 
 #define BTRFS_BLOCK_GROUP_VALID	(BTRFS_BLOCK_GROUP_TYPE_MASK | \
 				 BTRFS_BLOCK_GROUP_PROFILE_MASK | \
-				 BTRFS_BLOCK_GROUP_REMAPPED)
+				 BTRFS_BLOCK_GROUP_DUP3_MODIFIER | BTRFS_BLOCK_GROUP_REMAPPED)
 
 /*
  * Exported simply for btrfs-progs which wants to have the
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 29e3cdb8421d1..ce4052e64d402 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -117,6 +117,19 @@ const struct btrfs_raid_attr btrfs_raid_array[BTRFS_NR_RAID_TYPES] = {
 		.bg_flag	= BTRFS_BLOCK_GROUP_DUP,
 		.mindev_error	= 0,
 	},
+	[BTRFS_RAID_DUP3] = {
+		.sub_stripes	= 1,
+		.dev_stripes	= BTRFS_DUP3_STRIPES,
+		.devs_max	= 1,
+		.devs_min	= 1,
+		.tolerated_failures = 0,
+		.devs_increment	= 1,
+		.ncopies	= BTRFS_DUP3_STRIPES,
+		.nparity        = 0,
+		.raid_name	= "dup3",
+		.bg_flag	= BTRFS_BLOCK_GROUP_DUP3,
+		.mindev_error	= 0,
+	},
 	[BTRFS_RAID_RAID0] = {
 		.sub_stripes	= 1,
 		.dev_stripes	= 1,
@@ -179,6 +192,9 @@ enum btrfs_raid_types __attribute_const__ btrfs_bg_flags_to_raid_index(u64 flags
 {
 	const u64 profile = (flags & BTRFS_BLOCK_GROUP_PROFILE_MASK);
 
+	if ((flags & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) == BTRFS_BLOCK_GROUP_DUP3_MODIFIER &&
+	    !(profile & ~BTRFS_BLOCK_GROUP_DUP))
+		return BTRFS_RAID_DUP3;
 	if (!profile)
 		return BTRFS_RAID_SINGLE;
 
@@ -237,6 +253,8 @@ void btrfs_describe_block_groups(u64 bg_flags, char *buf, u32 size_buf)
 	/* Block group that has been remapped. */
 	DESCRIBE_FLAG(BTRFS_BLOCK_GROUP_REMAPPED, "remapped");
 
+	if ((flags & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) == BTRFS_BLOCK_GROUP_DUP3_MODIFIER)
+		DESCRIBE_FLAG(BTRFS_BLOCK_GROUP_DUP3, "dup=3");
 	DESCRIBE_FLAG(BTRFS_AVAIL_ALLOC_BIT_SINGLE, "single");
 	for (i = 0; i < BTRFS_NR_RAID_TYPES; i++)
 		DESCRIBE_FLAG(btrfs_raid_array[i].bg_flag,
@@ -3663,7 +3681,7 @@ int btrfs_remove_chunk(struct btrfs_trans_handle *trans, u64 chunk_offset)
 			goto out;
 		}
 
-		sys_bg = btrfs_create_chunk(trans, space_info, sys_flags);
+		sys_bg = btrfs_create_chunk(trans, space_info, sys_flags, 0);
 		if (IS_ERR(sys_bg)) {
 			ret = PTR_ERR(sys_bg);
 			btrfs_abort_transaction(trans, ret);
@@ -3982,6 +4000,14 @@ static void btrfs_cpu_balance_args_to_disk(struct btrfs_disk_balance_args *disk,
 	disk->stripes_max = cpu_to_le32(cpu->stripes_max);
 }
 
+static bool balance_uses_dup3(const struct btrfs_balance_args *args)
+{
+	return ((args->flags & BTRFS_BALANCE_ARGS_CONVERT) &&
+		(args->target & BTRFS_BLOCK_GROUP_DUP3_MODIFIER)) ||
+	       ((args->flags & BTRFS_BALANCE_ARGS_PROFILES) &&
+		(args->profiles & BTRFS_BLOCK_GROUP_DUP3_MODIFIER));
+}
+
 static int insert_balance_item(struct btrfs_fs_info *fs_info,
 			       struct btrfs_balance_control *bctl)
 {
@@ -4025,6 +4051,10 @@ static int insert_balance_item(struct btrfs_fs_info *fs_info,
 	btrfs_cpu_balance_args_to_disk(&disk_bargs, &bctl->sys);
 	btrfs_set_balance_sys(leaf, item, &disk_bargs);
 	btrfs_set_balance_flags(leaf, item, bctl->flags);
+	/* A paused conversion can survive a remount before its first chunk. */
+	if (balance_uses_dup3(&bctl->data) || balance_uses_dup3(&bctl->meta) ||
+	    balance_uses_dup3(&bctl->sys))
+		btrfs_set_fs_incompat(fs_info, DUP3);
 out:
 	btrfs_free_path(path);
 	if (ret == 0)
@@ -4035,6 +4065,30 @@ static int insert_balance_item(struct btrfs_fs_info *fs_info,
 	return ret;
 }
 
+/* The balance item and the last three-copy DUP chunk must both be gone. */
+static void try_clear_dup3_incompat(struct btrfs_fs_info *fs_info)
+{
+	struct btrfs_space_info *sinfo;
+
+	lockdep_assert_held(&fs_info->balance_mutex);
+	if (!btrfs_fs_incompat(fs_info, DUP3))
+		return;
+
+	mutex_lock(&fs_info->chunk_mutex);
+	list_for_each_entry(sinfo, &fs_info->space_info, list) {
+		bool in_use;
+
+		down_read(&sinfo->groups_sem);
+		in_use = !list_empty(&sinfo->block_groups[BTRFS_RAID_DUP3]);
+		up_read(&sinfo->groups_sem);
+		if (in_use)
+			goto out;
+	}
+	btrfs_clear_fs_incompat(fs_info, DUP3);
+out:
+	mutex_unlock(&fs_info->chunk_mutex);
+}
+
 static int del_balance_item(struct btrfs_fs_info *fs_info)
 {
 	struct btrfs_root *root = fs_info->tree_root;
@@ -4068,10 +4122,12 @@ static int del_balance_item(struct btrfs_fs_info *fs_info)
 	ret = btrfs_del_item(trans, root, path);
 out:
 	btrfs_free_path(path);
-	if (ret == 0)
+	if (ret == 0) {
+		try_clear_dup3_incompat(fs_info);
 		ret = btrfs_commit_transaction(trans);
-	else
+	} else {
 		btrfs_end_transaction(trans);
+	}
 
 	return ret;
 }
@@ -4145,8 +4201,10 @@ static void reset_balance_state(struct btrfs_fs_info *fs_info)
  */
 static bool chunk_profiles_filter(u64 chunk_type, struct btrfs_balance_args *bargs)
 {
-	chunk_type = chunk_to_extended(chunk_type) &
-				BTRFS_EXTENDED_PROFILE_MASK;
+	if ((chunk_type & bargs->profiles & BTRFS_BLOCK_GROUP_DUP) &&
+	    btrfs_dup_stripes(chunk_type) != btrfs_dup_stripes(bargs->profiles))
+		return true;
+	chunk_type = chunk_to_extended(chunk_type) & BTRFS_EXTENDED_PROFILE_MASK;
 
 	if (bargs->profiles & chunk_type)
 		return false;
@@ -4310,7 +4368,7 @@ static bool chunk_soft_convert_filter(u64 chunk_type, struct btrfs_balance_args
 		return false;
 
 	chunk_type = chunk_to_extended(chunk_type) &
-				BTRFS_EXTENDED_PROFILE_MASK;
+				(BTRFS_EXTENDED_PROFILE_MASK | BTRFS_BLOCK_GROUP_DUP3_MODIFIER);
 
 	if (bargs->target == chunk_type)
 		return true;
@@ -4789,6 +4847,11 @@ static int alloc_profile_is_valid(u64 flags, bool extended)
 	u64 mask = (extended ? BTRFS_EXTENDED_PROFILE_MASK :
 			       BTRFS_BLOCK_GROUP_PROFILE_MASK);
 
+	if (flags & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) {
+		if (!btrfs_valid_dup3_flags(flags))
+			return false;
+		flags &= ~BTRFS_BLOCK_GROUP_DUP3_MODIFIER;
+	}
 	flags &= ~BTRFS_BLOCK_GROUP_TYPE_MASK;
 
 	/* 1) check that all other bits are zeroed */
@@ -4810,9 +4873,22 @@ static inline int validate_convert_profile(struct btrfs_fs_info *fs_info,
 		const struct btrfs_balance_args *bargs,
 		u64 allowed, const char *type)
 {
+	if (!IS_ENABLED(CONFIG_BTRFS_EXPERIMENTAL) && balance_uses_dup3(bargs)) {
+		btrfs_err(fs_info, "balance: three-copy DUP requires experimental support");
+		return false;
+	}
+	if ((bargs->flags & BTRFS_BALANCE_ARGS_PROFILES) &&
+	    !btrfs_valid_dup3_flags(bargs->profiles))
+		return false;
 	if (!(bargs->flags & BTRFS_BALANCE_ARGS_CONVERT))
 		return true;
 
+	if (bargs->target & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) {
+		if (btrfs_is_zoned(fs_info)) {
+			btrfs_err(fs_info, "balance: three-copy DUP requires conventional devices");
+			return false;
+		}
+	}
 	/* Profile is valid and does not have bits outside of the allowed set */
 	if (alloc_profile_is_valid(bargs->target, 1) &&
 	    (bargs->target & ~allowed) == 0)
@@ -4867,9 +4943,12 @@ static void describe_balance_args(struct btrfs_balance_args *bargs, char *buf,
 		bp += ret;						\
 	} while (0)
 
-	if (flags & BTRFS_BALANCE_ARGS_CONVERT)
-		CHECK_APPEND_1ARG("convert=%s,",
-				  btrfs_bg_type_to_raid_name(bargs->target));
+	if (flags & BTRFS_BALANCE_ARGS_CONVERT) {
+		if (bargs->target & BTRFS_BLOCK_GROUP_DUP3_MODIFIER)
+			CHECK_APPEND_1ARG("convert=%s,", "dup=3");
+		else
+			CHECK_APPEND_1ARG("convert=%s,", btrfs_bg_type_to_raid_name(bargs->target));
+	}
 
 	if (flags & BTRFS_BALANCE_ARGS_SOFT)
 		CHECK_APPEND_NOARG("soft,");
@@ -5673,7 +5752,7 @@ static int alloc_virtual_chunk(struct btrfs_fs_info *fs_info,
 		 * Not enough to support a single stripe, this device
 		 * can not be utilized for chunk allocation.
 		 */
-		if (avail < BTRFS_STRIPE_LEN)
+		if (avail < raid_attr->dev_stripes * BTRFS_STRIPE_LEN)
 			continue;
 
 		/*
@@ -5763,6 +5842,10 @@ void btrfs_update_per_profile_avail(struct btrfs_fs_info *fs_info)
 		goto error;
 
 	for (int i = 0; i < BTRFS_NR_RAID_TYPES; i++) {
+		if (i == BTRFS_RAID_DUP3 && !btrfs_fs_incompat(fs_info, DUP3)) {
+			results[i] = U64_MAX;
+			continue;
+		}
 		ret = calc_one_profile_avail(fs_info, i, &results[i]);
 		if (ret < 0)
 			goto error;
@@ -5831,7 +5914,7 @@ struct alloc_chunk_ctl {
 
 static void init_alloc_chunk_ctl_policy_regular(
 				struct btrfs_fs_devices *fs_devices,
-				struct alloc_chunk_ctl *ctl)
+				struct alloc_chunk_ctl *ctl, u64 extent_size)
 {
 	struct btrfs_space_info *space_info;
 
@@ -5847,6 +5930,19 @@ static void init_alloc_chunk_ctl_policy_regular(
 	/* We don't want a chunk larger than 10% of writable space */
 	ctl->max_chunk_size = min(mult_perc(fs_devices->total_rw_bytes, 10),
 				  ctl->max_chunk_size);
+	/* Budget physical space for all three stripes. */
+	if (ctl->type & BTRFS_BLOCK_GROUP_DUP3_MODIFIER) {
+		u64 logical_limit = max_t(u64, BTRFS_STRIPE_LEN,
+					   div_u64(ctl->max_chunk_size, ctl->dev_stripes));
+
+		/* A file extent, including one being relocated, must fit in one chunk. */
+		if (ctl->type & BTRFS_BLOCK_GROUP_DATA) {
+			extent_size = min(extent_size, ctl->dev_extent_max);
+			logical_limit = max(logical_limit, round_up(extent_size, BTRFS_STRIPE_LEN));
+		}
+		ctl->max_chunk_size = logical_limit;
+		ctl->dev_extent_max = min(ctl->dev_extent_max, ctl->max_chunk_size);
+	}
 	ctl->dev_extent_min = btrfs_stripe_nr_to_offset(ctl->dev_stripes,
 							BTRFS_STRIPE_LEN);
 }
@@ -5885,7 +5981,7 @@ static void init_alloc_chunk_ctl_policy_zoned(
 }
 
 static void init_alloc_chunk_ctl(struct btrfs_fs_devices *fs_devices,
-				 struct alloc_chunk_ctl *ctl)
+				 struct alloc_chunk_ctl *ctl, u64 extent_size)
 {
 	int index = btrfs_bg_flags_to_raid_index(ctl->type);
 
@@ -5905,7 +6001,7 @@ static void init_alloc_chunk_ctl(struct btrfs_fs_devices *fs_devices,
 		btrfs_warn_unknown_chunk_allocation(fs_devices->chunk_alloc_policy);
 		fallthrough;
 	case BTRFS_CHUNK_ALLOC_REGULAR:
-		init_alloc_chunk_ctl_policy_regular(fs_devices, ctl);
+		init_alloc_chunk_ctl_policy_regular(fs_devices, ctl, extent_size);
 		break;
 	case BTRFS_CHUNK_ALLOC_ZONED:
 		init_alloc_chunk_ctl_policy_zoned(fs_devices, ctl);
@@ -6000,7 +6096,7 @@ static int decide_dev_extent_size_regular(struct alloc_chunk_ctl *ctl,
 	 * The primary goal is to maximize the number of stripes, so use as
 	 * many devices as possible, even if the stripes are not maximum sized.
 	 *
-	 * The DUP profile stores more than one stripe per device, the
+	 * DUP profiles store more than one stripe per device, the
 	 * max_avail is the total size so we have to adjust.
 	 */
 	ctl->dev_extent_size = div_u64(devices_info[ctl->ndevs - 1].max_avail,
@@ -6275,6 +6371,8 @@ static struct btrfs_block_group *create_chunk(struct btrfs_trans_handle *trans,
 
 	check_raid56_incompat_flag(info, type);
 	check_raid1c34_incompat_flag(info, type);
+	if (type & BTRFS_BLOCK_GROUP_DUP3_MODIFIER)
+		btrfs_set_fs_incompat(info, DUP3);
 
 	btrfs_update_per_profile_avail(info);
 
@@ -6283,7 +6381,7 @@ static struct btrfs_block_group *create_chunk(struct btrfs_trans_handle *trans,
 
 struct btrfs_block_group *btrfs_create_chunk(struct btrfs_trans_handle *trans,
 					     struct btrfs_space_info *space_info,
-					     u64 type)
+					     u64 type, u64 extent_size)
 {
 	struct btrfs_fs_info *info = trans->fs_info;
 	struct btrfs_fs_devices *fs_devices = info->fs_devices;
@@ -6313,7 +6411,7 @@ struct btrfs_block_group *btrfs_create_chunk(struct btrfs_trans_handle *trans,
 	ctl.start = find_next_chunk(info);
 	ctl.type = type;
 	ctl.space_info = space_info;
-	init_alloc_chunk_ctl(fs_devices, &ctl);
+	init_alloc_chunk_ctl(fs_devices, &ctl, extent_size);
 
 	devices_info = kzalloc_objs(*devices_info, fs_devices->rw_devices, GFP_NOFS);
 	if (!devices_info)
@@ -6478,7 +6576,7 @@ static noinline int init_first_rw_device(struct btrfs_trans_handle *trans)
 		DEBUG_WARN();
 		return -EINVAL;
 	}
-	meta_bg = btrfs_create_chunk(trans, meta_space_info, alloc_profile);
+	meta_bg = btrfs_create_chunk(trans, meta_space_info, alloc_profile, 0);
 	if (IS_ERR(meta_bg))
 		return PTR_ERR(meta_bg);
 
@@ -6488,7 +6586,7 @@ static noinline int init_first_rw_device(struct btrfs_trans_handle *trans)
 		DEBUG_WARN();
 		return -EINVAL;
 	}
-	sys_bg = btrfs_create_chunk(trans, sys_space_info, alloc_profile);
+	sys_bg = btrfs_create_chunk(trans, sys_space_info, alloc_profile, 0);
 	if (IS_ERR(sys_bg))
 		return PTR_ERR(sys_bg);
 
@@ -6558,8 +6656,6 @@ void btrfs_mapping_tree_free(struct btrfs_fs_info *fs_info)
 
 static int btrfs_chunk_map_num_copies(const struct btrfs_chunk_map *map)
 {
-	enum btrfs_raid_types index = btrfs_bg_flags_to_raid_index(map->type);
-
 	if (map->type & BTRFS_BLOCK_GROUP_RAID5)
 		return 2;
 
@@ -6573,8 +6669,8 @@ static int btrfs_chunk_map_num_copies(const struct btrfs_chunk_map *map)
 	if (map->type & BTRFS_BLOCK_GROUP_RAID6)
 		return map->num_stripes;
 
-	/* Non-RAID56, use their ncopies from btrfs_raid_array. */
-	return btrfs_raid_array[index].ncopies;
+	/* Other profiles carry a complete copy at each mirror. */
+	return btrfs_bg_type_to_factor(map->type);
 }
 
 int btrfs_num_copies(struct btrfs_fs_info *fs_info, u64 logical, u64 len)
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 03ebcbb7191f8..b995d7791b4d7 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -75,6 +75,7 @@ enum btrfs_raid_types {
 	BTRFS_RAID_RAID1C3 = BTRFS_BG_FLAG_TO_INDEX(BTRFS_BLOCK_GROUP_RAID1C3),
 	BTRFS_RAID_RAID1C4 = BTRFS_BG_FLAG_TO_INDEX(BTRFS_BLOCK_GROUP_RAID1C4),
 
+	BTRFS_RAID_DUP3,
 	BTRFS_NR_RAID_TYPES
 };
 
@@ -743,7 +744,7 @@ int btrfs_read_sys_array(struct btrfs_fs_info *fs_info);
 int btrfs_read_chunk_tree(struct btrfs_fs_info *fs_info);
 struct btrfs_block_group *btrfs_create_chunk(struct btrfs_trans_handle *trans,
 					     struct btrfs_space_info *space_info,
-					     u64 type);
+					     u64 type, u64 extent_size);
 void btrfs_mapping_tree_free(struct btrfs_fs_info *fs_info);
 int btrfs_open_devices(struct btrfs_fs_devices *fs_devices,
 		       blk_mode_t flags, void *holder);
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 23c79191a7d81..a64d4f6421d7f 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3020,7 +3020,7 @@ void btrfs_zoned_reserve_data_reloc_bg(struct btrfs_fs_info *fs_info)
 	space_info = data_sinfo->sub_group[0];
 	ASSERT(space_info->subgroup_id == BTRFS_SUB_GROUP_DATA_RELOC,
 	       "space_info->subgroup_id=%d", space_info->subgroup_id);
-	ret = btrfs_chunk_alloc(trans, space_info, alloc_flags, CHUNK_ALLOC_FORCE);
+	ret = btrfs_chunk_alloc(trans, space_info, alloc_flags, CHUNK_ALLOC_FORCE, 0);
 	btrfs_end_transaction(trans);
 	if (ret == 1) {
 		/*
diff --git a/include/uapi/linux/btrfs.h b/include/uapi/linux/btrfs.h
index b6f196bfa600a..88dbd71f9a7d1 100644
--- a/include/uapi/linux/btrfs.h
+++ b/include/uapi/linux/btrfs.h
@@ -337,6 +337,7 @@ struct btrfs_ioctl_fs_info_args {
 #define BTRFS_FEATURE_INCOMPAT_RAID_STRIPE_TREE	(1ULL << 14)
 #define BTRFS_FEATURE_INCOMPAT_SIMPLE_QUOTA	(1ULL << 16)
 #define BTRFS_FEATURE_INCOMPAT_REMAP_TREE	(1ULL << 17)
+#define BTRFS_FEATURE_INCOMPAT_DUP3		(1ULL << 19)
 
 struct btrfs_ioctl_feature_flags {
 	__u64 compat_flags;
diff --git a/include/uapi/linux/btrfs_tree.h b/include/uapi/linux/btrfs_tree.h
index 47ee52859b458..e8424fda4e564 100644
--- a/include/uapi/linux/btrfs_tree.h
+++ b/include/uapi/linux/btrfs_tree.h
@@ -1173,6 +1173,10 @@ struct btrfs_dev_replace_item {
 #define BTRFS_BLOCK_GROUP_RAID1C4       (1ULL << 10)
 #define BTRFS_BLOCK_GROUP_REMAPPED      (1ULL << 11)
 #define BTRFS_BLOCK_GROUP_METADATA_REMAP (1ULL << 12)
+/* Both modifier bits together identify a three-stripe DUP chunk. */
+#define BTRFS_BLOCK_GROUP_DUP3_MODIFIER	(3ULL << 16)
+#define BTRFS_BLOCK_GROUP_DUP3		(BTRFS_BLOCK_GROUP_DUP | BTRFS_BLOCK_GROUP_DUP3_MODIFIER)
+#define BTRFS_DUP3_STRIPES		3
 #define BTRFS_BLOCK_GROUP_RESERVED	(BTRFS_AVAIL_ALLOC_BIT_SINGLE | \
 					 BTRFS_SPACE_INFO_GLOBAL_RSV)
 
@@ -1214,6 +1218,21 @@ struct btrfs_dev_replace_item {
 #define BTRFS_EXTENDED_PROFILE_MASK	(BTRFS_BLOCK_GROUP_PROFILE_MASK | \
 					 BTRFS_AVAIL_ALLOC_BIT_SINGLE)
 
+/* Ignore ordinary chunk/SPACE_INFO fields when checking the profile encoding. */
+static inline int btrfs_valid_dup3_flags(__u64 flags)
+{
+	__u64 extra = flags & ~(BTRFS_EXTENDED_PROFILE_MASK | BTRFS_BLOCK_GROUP_TYPE_MASK |
+				BTRFS_BLOCK_GROUP_REMAPPED);
+
+	return !extra || (extra == BTRFS_BLOCK_GROUP_DUP3_MODIFIER &&
+			  (flags & BTRFS_BLOCK_GROUP_DUP));
+}
+
+static inline unsigned int btrfs_dup_stripes(__u64 flags)
+{
+	return flags & BTRFS_BLOCK_GROUP_DUP3_MODIFIER ? BTRFS_DUP3_STRIPES : 2;
+}
+
 static inline __u64 chunk_to_extended(__u64 flags)
 {
 	if ((flags & BTRFS_BLOCK_GROUP_PROFILE_MASK) == 0)
