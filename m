Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697539;
	b=1ol1vUyhVmQOgqCR7ClLf4FH8qKLdbnDBn8LBWRx2XdJLoIJwvbRBS9SuQupzS2K81KC
	 3507ELWd6g0oFJcL5Zdyy7ImblR1fdAUOeHgrdkiru53cSpGSseOed6RrC0YSxwYiUMc7
	 Rvbq4+/xW2LJ7JpO+H+SoGxA1qP5C2YDhc896PRQxiayFomSlhBNVARzAVeIgxl5j2oUT
	 X6QpAaDhautXo7Xagnr081whP+xLLkovR8Oho42+q8bwuvFY/QYPvyXvXkWldEizyHfes
	 n1v7+jZo23FNd+rqAw8nq8rUX5vx4V1u1r/hoB1JP9MihWHju9c+0e/6lG3h2rVJ2aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pn9PIRgIqiQEUjBbgGtX7T4Bth91it4qmrwNpLkkFRc=;
	b=diI9LoAT8w7lN3W8y2AKnxexivXzk9fO/Oxxs2VFeGp4FU9lBfG5hZc/tzx2BN1NTpXL
	 mQWtCfGeijkxeLul3wVFzW74lZX8+tURotqyJ1ylO2qkjJOuycgSra38QyjIY03R9IBlP
	 n6mDwKiLG9REC+Thnc11ah7MI0kPT+SZ+l0ww3MXWMDpXmIimuiipuiBYKSV5CoVJ1J1K
	 cCgn8xEbLLhBh1lT3M4cGo3b6i9u3BVYdtxfHuRGyNCyf2Q3Qfaz2PrXJXakCWmzfDXYS
	 R4Hm2ZB1kp/cap+CMbTbERk/Ty1hrYhDyVQ/OaNf5RnxMdZbVIR+znqoWxABiZTu2OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWUWnIEK;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5090B606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 06:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5090B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWUWnIEK
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so4877368c88.0
        for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 22:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798697538; x=1799302338; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pn9PIRgIqiQEUjBbgGtX7T4Bth91it4qmrwNpLkkFRc=;
        b=yWUWnIEK3HfmZOHLPQGZRgkHmllc51REAJlh9eK4udhhV6D3N/0FmbL9ELc+EjRp52
         BWg8BufeM4yOjVn74sRhVQkZFR/EY4fYdYl9ldfLdp0T5gWDzQpbTYTnBMiZNNIiVi9w
         LANnsJDBDOTL9CdmuuRC5FeS5jbBzEqQzEiXsZooNtKlJog4tDRow0Q7kEIl6t47wpvp
         g7gqTprLSDaWPI3YJi8/S6imlSVYtbGrMKFtaos1mjQv0UkTAB9/OuwSrYw1ykm5Fos3
         9/cQsKBCFZFRBLhK6hyispIew29/y1k7VXzaPcnfa9kD5wIEO5RSV0hse76NONmN+Dyj
         eXIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697538; x=1799302338;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pn9PIRgIqiQEUjBbgGtX7T4Bth91it4qmrwNpLkkFRc=;
        b=Jd/Lr3bTgy2+/OUQD/zch/IEjlf71CWYq45D2bHovbIj0FfkunWLsyzvdgXD8R2epV
         0xkcRn5eFU1zXNjw7/xpqx/TyDXrCOHHGh7P0WEvythLDBjtcfeAanlcqUyD9wioppLJ
         DHHd5gGomuwGMCrbnQvDkvimesrr1PH2YPitX3D8aYuAfQzNkcKnev1fBjXrbfo642pr
         KBoNwz0xQ6vj5LEgnjida50Nz1IkWL706GX6TWLQ4EMAC+KavotRiPOxegbBYrPYo45z
         LnxzSqg034/Eic/Ef5QKAE0gjN2BTiM6TwdmWJIa+Q/r/wb6gAFl70WXG8zqJA23EYV4
         RAQQ==
X-Gm-Message-State: AB4q+uH/0QNnGT66Fh0PakQMcAMzCirPd1MMrElYPUd7LOu5aCJWEXk4
	I3kbt/Ysf2ru9iXBAqT1mpatIcXldRc4Y0v50HIQZCLL+SPR/Tws3w7p
X-Gm-Gg: AZFdTZfP0s9/rviZWs6zwz3rIxudzjMBzN0H1GbtcJ5qzKJXspnDltQu6DmR20yEa9w
	5SUmTUwvBIc3iYyJxLmpKC/cdiydrW5D954dSpinrnAc/qDAnAHL7EjC9gch/O/AiVcKFFWjccs
	bCFsimijKpTHap0DOLbGge7Q2Yapf4IW636yWuUCf4t4M5IGUbOcnT2Zr4OuuaT5YUKD8/ETHzW
	nbIX7gXYGpUeGO71jphVW/hh1W+hbGjdhufDXDM2w5gWdfR0FK5VXZgeGt/+sE3OSgEQ+ajMMRc
	PMIEwcKTvrp5nJtJ4FVE2Q4m3VHBs7UxDyShlEsTR0slPhMFBTw1BXCG97LUf6q7LXZV0LuomqH
	IT0fC6YluUbnXuEN2hY7BbQBTwNwrd9x8oEx8ZxIXJO1rR2xRF6LGHwgVHGT4git9Qkr5wwrZQK
	QHSi5Fi1Hf8jyFxVGQOg5wdV9HG3iF6pyWw7adNiX4X0mvkUCOd1nVdMWCFDno1cUcrBXoairkx
	ZeuRoKE/awQLcI1edr3SRaoYy9zA2DiXFJzIOQ1U4t52+bSxwqCZ7Hi8Lv2cUVYEnYTNv8SohPV
	MmmoN6PyTWwaFdgmNFvd3we8KA1Cy15snV0LqLuW/btOStpprD2dFOM8FEncMsRNlK3cYvxcUUj
	xxqkAYU/r0fmA5Wyw9Q==
X-Received: by 2002:a05:7300:238c:b0:38d:67e7:29a4 with SMTP id 5a478bee46e88-38d67e72a67mr12114707eec.22.1798697538171;
        Wed, 30 Dec 2026 22:12:18 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm87965696eec.16.2026.12.30.22.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:12:17 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Mark Harmstone <mark@harmstone.com>, Li Chen <me@linux.beauty>, Dhruva Gole <goledhruva@gmail.com>, Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH 2/8] btrfs: free the new location of moved extents at run time
Date: Thu, 31 Dec 2026 03:12:02 -0300
Message-ID: <20261231031202.2-ciro.iriarte+software@gmail.com>
In-Reply-To: <20261231031202.0-ciro.iriarte+software@gmail.com>
References: <20261231031202.0-ciro.iriarte+software@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When an extent that was moved by a balance with the remap tree is freed,
its space is added to the free space tree, but not to the free space cache
of the block group it is in. So it cannot be allocated again before the
next mount.

Instead the old location is pinned. Unpinning it adds its size to
bytes_readonly, as the old block group is read-only, and nothing ever
takes that back. After a balance of 160M of data, deleting 120M of it does
not make any space available, but after a remount all of it is.

If the balance has failed half way, the size of a moved extent is already
in bytes_readonly when it is freed, so it is counted twice.

Pin the new location instead of the old one. The commit then returns it to
the free space cache and to the space info, and with -o discard=sync also
discards the right blocks. It must not be reused before the commit, as the
last committed trees still refer to it. Extents, or parts of them, that
have not been moved are pinned where they are, like before.

If the block group with the new location is read-only, its unused space is
already in bytes_readonly, including the space of the moved extents. Take
the pinned part out until it gets unpinned, so that it is not counted
twice.

Load the free space of the block group before the new location is added to
the free space tree, or it could be found there and allocated too early.

Fixes: 979e1dc3d69e ("btrfs: handle deletions from remapped block group")
Assisted-by: Claude
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 fs/btrfs/block-group.c | 21 +++++++++++-----
 fs/btrfs/block-group.h |  2 +-
 fs/btrfs/extent-tree.c | 54 +++++++++++++++++++++++++++++++++++++++---
 fs/btrfs/extent-tree.h |  3 +++
 fs/btrfs/relocation.c  | 22 +++++++++++++----
 5 files changed, 87 insertions(+), 15 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 05ce774..bdf4871 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -3627,8 +3627,14 @@ static void btrfs_maybe_reset_size_class(struct btrfs_block_group *bg)
 		bg->size_class = BTRFS_BG_SZ_NONE;
 }
 
+/*
+ * Update the used bytes of a block group after allocating or freeing an extent.
+ *
+ * @pin:	Pin the extent, only for @alloc == false. Not set if the caller has
+ *		pinned the space already, see btrfs_remove_extent_from_remap_tree().
+ */
 int btrfs_update_block_group(struct btrfs_trans_handle *trans,
-			     u64 bytenr, u64 num_bytes, bool alloc)
+			     u64 bytenr, u64 num_bytes, bool alloc, bool pin)
 {
 	struct btrfs_fs_info *info = trans->fs_info;
 	struct btrfs_space_info *space_info;
@@ -3664,7 +3670,7 @@ int btrfs_update_block_group(struct btrfs_trans_handle *trans,
 	 * actually add the space back to the block group, otherwise we will
 	 * leak space.
 	 */
-	if (!alloc && !btrfs_block_group_done(cache))
+	if (!alloc && pin && !btrfs_block_group_done(cache))
 		btrfs_cache_block_group(cache, true);
 
 	spin_lock(&space_info->lock);
@@ -3684,9 +3690,11 @@ int btrfs_update_block_group(struct btrfs_trans_handle *trans,
 	} else {
 		old_val -= num_bytes;
 		cache->used = old_val;
-		cache->pinned += num_bytes;
+		if (pin) {
+			cache->pinned += num_bytes;
+			btrfs_space_info_update_bytes_pinned(space_info, num_bytes);
+		}
 		btrfs_maybe_reset_size_class(cache);
-		btrfs_space_info_update_bytes_pinned(space_info, num_bytes);
 		space_info->bytes_used -= num_bytes;
 		space_info->disk_used -= num_bytes * factor;
 		if (!READ_ONCE(space_info->periodic_reclaim))
@@ -3697,8 +3705,9 @@ int btrfs_update_block_group(struct btrfs_trans_handle *trans,
 		spin_unlock(&cache->lock);
 		spin_unlock(&space_info->lock);
 
-		btrfs_set_extent_bit(&trans->transaction->pinned_extents, bytenr,
-				     bytenr + num_bytes - 1, EXTENT_DIRTY, NULL);
+		if (pin)
+			btrfs_set_extent_bit(&trans->transaction->pinned_extents, bytenr,
+					     bytenr + num_bytes - 1, EXTENT_DIRTY, NULL);
 	}
 
 	spin_lock(&trans->transaction->dirty_bgs_lock);
diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
index c3c67b6..47e1af6 100644
--- a/fs/btrfs/block-group.h
+++ b/fs/btrfs/block-group.h
@@ -359,7 +359,7 @@ void btrfs_dec_block_group_ro(struct btrfs_block_group *cache);
 int btrfs_start_dirty_block_groups(struct btrfs_trans_handle *trans);
 int btrfs_write_dirty_block_groups(struct btrfs_trans_handle *trans);
 int btrfs_update_block_group(struct btrfs_trans_handle *trans,
-			     u64 bytenr, u64 num_bytes, bool alloc);
+			     u64 bytenr, u64 num_bytes, bool alloc, bool pin);
 int btrfs_add_reserved_bytes(struct btrfs_block_group *cache,
 			     u64 ram_bytes, u64 num_bytes, bool delalloc,
 			     bool force_wrong_size_class);
diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index f251a12..4b6da1e 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -1608,7 +1608,7 @@ static int drop_remap_tree_ref(struct btrfs_trans_handle *trans,
 		return ret;
 	}
 
-	ret = btrfs_update_block_group(trans, bytenr, num_bytes, false);
+	ret = btrfs_update_block_group(trans, bytenr, num_bytes, false, true);
 	if (unlikely(ret)) {
 		btrfs_abort_transaction(trans, ret);
 		return ret;
@@ -2704,6 +2704,54 @@ static int pin_down_extent(struct btrfs_trans_handle *trans,
 	return 0;
 }
 
+/*
+ * Pin a range that is freed and has an item in the remap tree.
+ *
+ * @bg:		Block group the range is in: the new one if it has been moved.
+ * @moved:	The range has been moved, so @bg does not count it as used.
+ */
+int btrfs_pin_remap_range(struct btrfs_trans_handle *trans,
+			  struct btrfs_block_group *bg,
+			  u64 bytenr, u64 num_bytes, bool moved)
+{
+	if (moved) {
+		struct btrfs_space_info *space_info = bg->space_info;
+
+		/*
+		 * The caller is going to add the range to the free space tree.
+		 * Load the free space from the last commit root before that.
+		 * If it was loaded after the next commit root is visible, but
+		 * before the range is unpinned, the range could be allocated too
+		 * early. An error while loading is remembered in the block group,
+		 * but without memory the loading is not even started.
+		 */
+		if (!btrfs_block_group_done(bg) &&
+		    btrfs_cache_block_group(bg, true) == -ENOMEM)
+			return -ENOMEM;
+
+		/*
+		 * bytes_readonly has the space of a read-only block group that
+		 * is not used or pinned. This range is part of it until now, and
+		 * is added again when it gets unpinned.
+		 */
+		spin_lock(&space_info->lock);
+		spin_lock(&bg->lock);
+		bg->pinned += num_bytes;
+		btrfs_space_info_update_bytes_pinned(space_info, num_bytes);
+		if (bg->ro)
+			space_info->bytes_readonly -= num_bytes;
+		spin_unlock(&bg->lock);
+		spin_unlock(&space_info->lock);
+
+		btrfs_set_extent_bit(&trans->transaction->pinned_extents, bytenr,
+				     bytenr + num_bytes - 1, EXTENT_DIRTY, NULL);
+	} else {
+		pin_down_extent(trans, bg, bytenr, num_bytes, false);
+	}
+
+	return 0;
+}
+
 int btrfs_pin_extent(struct btrfs_trans_handle *trans, u64 bytenr, u64 num_bytes)
 {
 	struct btrfs_block_group *cache;
@@ -3190,7 +3238,7 @@ static int do_free_extent_accounting(struct btrfs_trans_handle *trans,
 		}
 	}
 
-	ret = btrfs_update_block_group(trans, bytenr, num_bytes, false);
+	ret = btrfs_update_block_group(trans, bytenr, num_bytes, false, !remapped);
 	if (unlikely(ret))
 		btrfs_abort_transaction(trans, ret);
 
@@ -5040,7 +5088,7 @@ static int alloc_reserved_extent(struct btrfs_trans_handle *trans, u64 bytenr,
 	if (ret)
 		return ret;
 
-	ret = btrfs_update_block_group(trans, bytenr, num_bytes, true);
+	ret = btrfs_update_block_group(trans, bytenr, num_bytes, true, false);
 	if (ret) {
 		ASSERT(!ret);
 		btrfs_err(fs_info, "update block group failed for %llu %llu",
diff --git a/fs/btrfs/extent-tree.h b/fs/btrfs/extent-tree.h
index 037a301..ec768eb 100644
--- a/fs/btrfs/extent-tree.h
+++ b/fs/btrfs/extent-tree.h
@@ -119,6 +119,9 @@ int btrfs_lookup_extent_info(struct btrfs_trans_handle *trans,
 			     u64 offset, int metadata, u64 *refs, u64 *flags,
 			     u64 *owner_root);
 int btrfs_pin_extent(struct btrfs_trans_handle *trans, u64 bytenr, u64 num);
+int btrfs_pin_remap_range(struct btrfs_trans_handle *trans,
+			  struct btrfs_block_group *bg,
+			  u64 bytenr, u64 num_bytes, bool moved);
 int btrfs_pin_extent_for_log_replay(struct btrfs_trans_handle *trans,
 				    const struct extent_buffer *eb);
 int btrfs_exclude_logged_extents(struct extent_buffer *eb);
diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 719d590..4e02f00 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -6230,13 +6230,24 @@ static int remove_range_from_remap_tree(struct btrfs_trans_handle *trans,
 		if (unlikely(!dest_bg))
 			return -EUCLEAN;
 
+		/* Pin it first, dest_bg may be removed once it is empty. */
+		new_addr += hole_start - remap_start;
+		ret = btrfs_pin_remap_range(trans, dest_bg, new_addr,
+					    overlap_length, true);
+		if (unlikely(ret)) {
+			btrfs_put_block_group(dest_bg);
+			return ret;
+		}
 		adjust_block_group_remap_bytes(trans, dest_bg, -overlap_length);
 		btrfs_put_block_group(dest_bg);
-		ret = btrfs_add_to_free_space_tree(trans,
-						   hole_start - remap_start + new_addr,
-						   overlap_length);
+		ret = btrfs_add_to_free_space_tree(trans, new_addr, overlap_length);
 		if (ret)
 			return ret;
+	} else {
+		ret = btrfs_pin_remap_range(trans, bg, hole_start,
+					    overlap_length, false);
+		if (unlikely(ret))
+			return ret;
 	}
 
 	ret = overlap_length;
@@ -6245,8 +6256,9 @@ static int remove_range_from_remap_tree(struct btrfs_trans_handle *trans,
 }
 
 /*
- * Return 1 if remove_range_from_remap_tree() has been called successfully,
- * 0 if block group wasn't remapped, and a negative number on error.
+ * Return 1 if remove_range_from_remap_tree() has been called successfully, 0 if
+ * block group wasn't remapped, and a negative number on error. If 1 is returned,
+ * the space has been pinned.
  */
 int btrfs_remove_extent_from_remap_tree(struct btrfs_trans_handle *trans,
 					struct btrfs_path *path,
-- 
2.55.0

