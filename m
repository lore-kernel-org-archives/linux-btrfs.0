Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654317;
	b=jxxZBzE31xSZzuu6xDj4BbKMAiAXqUgh+6OrnT+2O3GyXIwroewDpr2P0ZqEIGp7XUtA
	 ANok6aatuP5WFGEw8ZE8nv6lemBhi6gFeFLLHguY5g0YJUuazgEV2IQAqEjQivEBddk84
	 A/y4WAnSH/cS6fVenKVMHXMsuh+xifnD62xZ9H6xETxxFwKJs3QuKScNaR0t+u2aOtM4M
	 seCgyDlQCxkTgvt6vp0JZXvlKuDw/N7HyMrFlouvOhsja5cnGrh/QcA0ipvZYPLyYXk4e
	 14KgP/7+fJsLFKH2hHp0F5UVgdIFHduSrFWJQY65wswSD7olCGrcKj9ACAkchQBmuRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654317;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=rsQLd3RTTKYkJpcCLXbWpSXciLdU6VW+eFasUt6je4c=;
	b=1GC8eWrLlzZXTn2vnZ6ExKLqEuV2iHvEAn/5xFDBelBSckmPZBHTHagoIxYJ3pXhS2DM
	 YGaIMZYMdAiwxAQkUAt7Wl2vGGLsv94niUsqWf8idvNo4VhIoIFVGxW31dvAHUWTIFZDh
	 g4U+YOIBZtAVzuPkbbZGG+//lFCzc7ZS/QIyJYYdD/1k7teGMr5hUevaH4OuCfR4qJLdj
	 7iX5FyAxvJCOrVMi39bgRs/FtOHC2HV9q6izvgSLdib6daLlShfcGW3/n+VOcuK3b8jpH
	 SD9wfPzybNG1a7YfaFpvxQUNBsuKezI3/EOkNNS0uGK7D9nLuL59SaR38/DbctSPhmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=Nf3z+fqj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ABC606A32D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5ABC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=Nf3z+fqj
ARC-Seal: i=1; a=rsa-sha256; t=1796654302; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=TjmjfvjvRiU4XJvjCJa+0AzQqUS4kDUWptp3Q2n7maGh1Ng2CMG+T2HuqeY8iYStqXad53Cp7Ebpk7XRBhzoWJpGd2gLkKw1TY0aMHut5tWD9u0EhCRkcdgSWTXLGzuSA+JA+vxsP9J0emOYFkNKwl2S01rnnjShAJUb3QvCJ1E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796654302; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=rsQLd3RTTKYkJpcCLXbWpSXciLdU6VW+eFasUt6je4c=; 
	b=eYxcAwQh1ZSWuVAg1mK25x8mlnqkaf2+CwJKDCzjw9TNG6zYibP5AhvNHxyc6BL+zfP3j/GbGcQOvEumbtdK6T2rtiQwF20QwK/pLb+kr2j38gJDpmYWsrzbTNllF1DZKikxdOCN2aj4WOMg7k361DgR2lIGuq9Xx7WoxOySJjc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=Nf3z+fqj2cMhyzZI9r6QMhLCxBtwwsbIx9bS3HKjlxjQo5czHQJNX/BweK1xnx4Zh8xNsJJD3wCMt1Z9P4v6an02OhVfRXVQ+wsPSYbZKgtUnjoEkhLTw2Of+eoeTmOxEnYsdD+7vvyDEPd1hm8Yiwh/hX6sNPa1Oxcg7Mix/AA=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=rsQLd3RTTKYkJpcCLXbWpSXciLdU6VW+eFasUt6je4c=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796654299547487.83558259085055;
	Mon, 7 Dec 2026 06:38:19 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [RFC PATCH 5/6] btrfs: use the mapped profile and run length for remapped I/O
Date: Mon,  7 Dec 2026 22:38:02 +0800
Message-ID: <296095dc7a4466624f742a47febffffd73512f4b.1796633338.git.me@linux.beauty>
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

On a filesystem using the remap tree, a balance can place an extent in
a block group with a different number of copies. The file's logical
address stays in the original chunk. Data and metadata read retry used
the mirror count at the original address even though map_block uses the
new layout for each I/O.

Share remap lookup between read retry, discard and bio mapping. Keep
scrub's queries about the physical block group on their original path.
Limit the returned bio length to the current remap entry as well as the
destination's chunk and stripe boundaries. Use the mapped address when
selecting a RAID56 repair stripe. Calculate the bytes remaining in a
remap entry by subtraction, including for callers asking for a long run.

Signed-off-by: Li Chen <me@linux.beauty>
---
 fs/btrfs/bio.c        |  2 +-
 fs/btrfs/disk-io.c    |  2 +-
 fs/btrfs/relocation.c |  5 ++--
 fs/btrfs/scrub.c      |  4 +--
 fs/btrfs/volumes.c    | 63 +++++++++++++++++++++----------------------
 fs/btrfs/volumes.h    |  2 +-
 6 files changed, 37 insertions(+), 41 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index afff5811c8fc5..4a3f911ebfc29 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -230,7 +230,7 @@ static struct btrfs_failed_bio *repair_one_sector(struct btrfs_bio *failed_bbio,
 	btrfs_debug(fs_info, "repair read error: read error at %llu",
 		    failed_bbio->file_offset + bio_offset);
 
-	num_copies = btrfs_num_copies(fs_info, logical, sectorsize);
+	num_copies = btrfs_num_copies(fs_info, logical, sectorsize, true);
 	if (num_copies == 1) {
 		btrfs_debug(fs_info, "no copy to repair from");
 		failed_bbio->bio.bi_status = BLK_STS_IOERR;
diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 377fc4b46f6cf..6ce828fada4ee 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -238,7 +238,7 @@ int btrfs_read_extent_buffer(struct extent_buffer *eb,
 			break;
 
 		num_copies = btrfs_num_copies(fs_info,
-					      eb->start, eb->len);
+					      eb->start, eb->len, true);
 		if (num_copies == 1)
 			break;
 
diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 4f8deaeab321b..2ef276776199c 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -5300,12 +5300,11 @@ int btrfs_translate_remap(struct btrfs_fs_info *fs_info, u64 *logical, u64 *leng
 	}
 
 	if (found_key.objectid > *logical ||
-	    found_key.objectid + found_key.offset <= *logical) {
+	    *logical - found_key.objectid >= found_key.offset) {
 		return -ENOENT;
 	}
 
-	if (*logical + *length > found_key.objectid + found_key.offset)
-		*length = found_key.objectid + found_key.offset - *logical;
+	*length = min(*length, found_key.offset - (*logical - found_key.objectid));
 
 	if (found_key.type == BTRFS_IDENTITY_REMAP_KEY)
 		return 0;
diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 17e7dad4a6248..b93ce4b2bed80 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1212,7 +1212,7 @@ static void scrub_stripe_read_repair_worker(struct work_struct *work)
 	struct btrfs_fs_info *fs_info = sctx->fs_info;
 	struct scrub_error_records errors = { 0 };
 	int num_copies = btrfs_num_copies(fs_info, stripe->bg->start,
-					  stripe->bg->length);
+					  stripe->bg->length, false);
 	unsigned long repaired;
 	unsigned long error;
 	int mirror;
@@ -1927,7 +1927,7 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 	     BTRFS_DEV_REPLACE_ITEM_CONT_READING_FROM_SRCDEV_MODE_AVOID ||
 	     !stripe->dev->bdev)) {
 		int num_copies = btrfs_num_copies(fs_info, stripe->bg->start,
-						  stripe->bg->length);
+						  stripe->bg->length, false);
 
 		mirror = calc_next_mirror(mirror, num_copies);
 	}
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 22c3f1280c4c7..576d6f119aa31 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -6759,12 +6759,31 @@ static int btrfs_chunk_map_num_copies(const struct btrfs_chunk_map *map)
 	return btrfs_bg_type_to_factor(map->type);
 }
 
-int btrfs_num_copies(struct btrfs_fs_info *fs_info, u64 logical, u64 len)
+/* Consume the source map reference and return the map covering this remap entry. */
+static struct btrfs_chunk_map *get_remapped_chunk_map(struct btrfs_fs_info *fs_info,
+						      struct btrfs_chunk_map *map,
+						      u64 *logical, u64 *length)
+{
+	u64 old_logical = *logical;
+	int ret;
+
+	ret = btrfs_translate_remap(fs_info, logical, length);
+	if (!ret && *logical == old_logical)
+		return map;
+	btrfs_free_chunk_map(map);
+	if (ret)
+		return ERR_PTR(ret);
+	return btrfs_get_chunk_map(fs_info, *logical, *length);
+}
+
+int btrfs_num_copies(struct btrfs_fs_info *fs_info, u64 logical, u64 len, bool do_remap)
 {
 	struct btrfs_chunk_map *map;
 	int ret;
 
 	map = btrfs_get_chunk_map(fs_info, logical, len);
+	if (!IS_ERR(map) && do_remap && (map->type & BTRFS_BLOCK_GROUP_REMAPPED))
+		map = get_remapped_chunk_map(fs_info, map, &logical, &len);
 	if (IS_ERR(map))
 		/*
 		 * We could return errors for these cases, but that could get
@@ -7004,21 +7023,9 @@ struct btrfs_discard_stripe *btrfs_map_discard(struct btrfs_fs_info *fs_info,
 		return ERR_CAST(map);
 
 	if (do_remap && (map->type & BTRFS_BLOCK_GROUP_REMAPPED)) {
-		u64 new_logical = logical;
-
-		ret = btrfs_translate_remap(fs_info, &new_logical, &length);
-		if (ret)
-			goto out_free_map;
-
-		if (new_logical != logical) {
-			btrfs_free_chunk_map(map);
-
-			map = btrfs_get_chunk_map(fs_info, new_logical, length);
-			if (IS_ERR(map))
-				return ERR_CAST(map);
-
-			logical = new_logical;
-		}
+		map = get_remapped_chunk_map(fs_info, map, &logical, &length);
+		if (IS_ERR(map))
+			return ERR_CAST(map);
 	}
 
 	/* we don't discard raid56 yet */
@@ -7486,6 +7493,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 	bool commit_root_locked = false;
 	u16 num_alloc_stripes;
 	u64 max_len;
+	u64 remap_len = U64_MAX;
 
 	ASSERT(bioc_ret);
 
@@ -7499,21 +7507,10 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 		return PTR_ERR(map);
 
 	if (map->type & BTRFS_BLOCK_GROUP_REMAPPED) {
-		u64 new_logical = logical;
-
-		ret = btrfs_translate_remap(fs_info, &new_logical, length);
-		if (ret)
-			goto out;
-
-		if (new_logical != logical) {
-			btrfs_free_chunk_map(map);
-
-			map = btrfs_get_chunk_map(fs_info, new_logical, *length);
-			if (IS_ERR(map))
-				return PTR_ERR(map);
-
-			logical = new_logical;
-		}
+		remap_len = *length;
+		map = get_remapped_chunk_map(fs_info, map, &logical, &remap_len);
+		if (IS_ERR(map))
+			return PTR_ERR(map);
 	}
 
 	num_copies = btrfs_chunk_map_num_copies(map);
@@ -7525,7 +7522,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 	map_offset = logical - map->start;
 	io_geom.raid56_full_stripe_start = (u64)-1;
 	max_len = btrfs_max_io_len(map, map_offset, &io_geom);
-	*length = min_t(u64, map->chunk_len - map_offset, max_len);
+	*length = min3(map->chunk_len - map_offset, max_len, remap_len);
 	io_geom.use_rst = btrfs_need_stripe_tree_update(fs_info, map->type);
 
 	/*
@@ -9390,7 +9387,7 @@ int btrfs_map_repair_block(struct btrfs_fs_info *fs_info,
 
 	/* Map the RAID56 multi-stripe writes to a single one. */
 	if (bioc->map_type & BTRFS_BLOCK_GROUP_RAID56_MASK) {
-		map_raid56_repair_block(bioc, smap, logical);
+		map_raid56_repair_block(bioc, smap, bioc->logical);
 		goto out;
 	}
 
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index b995d7791b4d7..0df1bf0680fca 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -769,7 +769,7 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 		    struct btrfs_dev_lookup_args *args,
 		    struct file **bdev_file);
 void __exit btrfs_cleanup_fs_uuids(void);
-int btrfs_num_copies(struct btrfs_fs_info *fs_info, u64 logical, u64 len);
+int btrfs_num_copies(struct btrfs_fs_info *fs_info, u64 logical, u64 len, bool do_remap);
 int btrfs_grow_device(struct btrfs_trans_handle *trans,
 		      struct btrfs_device *device, u64 new_size);
 struct btrfs_device *btrfs_find_device(const struct btrfs_fs_devices *fs_devices,
