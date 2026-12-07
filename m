Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660884;
	b=YzbahO8IsoDJoz80ff6LMJkZsDvWV2kvteNgys9hRr7IPtZ+f3NUy192cO6HAbVs5rD5
	 +yOImWqr+0n3P6kdpVdIurgFI3ev+62mjbswsLNNAu3/4Cp4vzqskzIXl11bs/ne24f/Z
	 /kfUkW/02aoWbQb82LXT+5cn8l0FwDmwPeX1aFnlppaYWc0H+ETvmk52D3EQbOBQ4nrIQ
	 YVElCZgVNf5Uq9BGVj36YYVTRlauw1xrvaj53JXj8giYdv+UvvTXsOgdEo7FZ/NqW0G4s
	 LEpzLnfL1x/ucKAEdVKDrb9GxDi4MWD/M+oFfDWb1R5Urmavixd2WcH+n39XAkopvDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N+m7eBzVO6i00EAsKIL9j7P3opGVxwMPGSaNbym22vo=;
	b=vu5O9otWOX4sklTe0qmnsuEs/ZMU3YaCTNITOvBjTQGyzuzJ8G84ekJg6sT8JlEKpco+
	 LXb1xNgNAJCRMBPOXkLMvlerVfs6/rVJPJd/44wH6Elpz1i4cc4GaNe8kpSvg/aWoaXz3
	 KFug79XS/jwU3HULaezdgTg5WxcN3zNsIlU1Z35sEvge6l8SI7UVusFxDmWv6DJmT1+r9
	 S5BPWA1HXDlj7bg3p522sa4Qb+crZmxO1DjGP+dLgRFB11+8VXQnUgiFPvLdz4KHsDfVy
	 Qvm+Df7LJOTu4aZdJV322ixr8aX6h3IkpjlGqX9dMMyDwJqbTbNdo1vCeXsLHK1kQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7l39QNz;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341F2606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 341F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7l39QNz
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5255770bf8so2197666b.0
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 08:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660882; x=1797265682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N+m7eBzVO6i00EAsKIL9j7P3opGVxwMPGSaNbym22vo=;
        b=s7l39QNz9sw2o21n080VnIfePMbsA2WiZyST8t/CycsKW0r+vXsMM/XfsbLCJV1GLR
         9QmhfBiUDWfda2/7aYiTuO5rsK+iIWs6IRkiC+PImVYAfPKk2gCkg1QAppYKKq6cvXir
         iSIE+QX3jKK3Zs1D60o/KDomBI9qls5zoRnTZAgRrShCyvs2/ThKvNlfrFBGBtxQuZcB
         HzL3DCoe9+94b9Am+/vxYoiwCXHbTBVcGHzyYGI6om37CE4elhuF8N+ZflAXW32p9Oah
         E/f4KNkMRTgmAj4j+kYKe6ppihtcXP87UjswPVS6CgUXhFBXkIyNMYVL0DwYVnGnlvkK
         f2sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660882; x=1797265682;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N+m7eBzVO6i00EAsKIL9j7P3opGVxwMPGSaNbym22vo=;
        b=iXNf0ZG+kRKwvWMhpgHqM1Tb1dOn78fovPWTRhTZzrKoRN/x7SLkOXUHXHA/q59g+9
         eOX73N8ydaXgGxxADtjdAfXNhGp9EL2l831DsA+aeppV1vEYehoAdJxKDnm1f3L1d/IP
         6+pudXP9Ejjo191XICuzCCm0iz3whD/8DIyMBoSinuwVy8nalgbuYYqQKeIjqjSlDFDB
         GscfDV3zsunnvIm1yKexYeMg/AGVRGudUDnDzNvd1QchsA8pyS1tYzoXcGuGIoLoX8C5
         XdmdqVyKCXaq4DUngkwQre0ykt0FRAY1sRY5BsI4xrEN9MNK1MLxGM8yMEQU0h5Ee17z
         /zvw==
X-Gm-Message-State: APuU4Z+P85iEsECkxtx4eFqZfTe5e4yrYa9cT9XHOUTSFAaZC7AzG9EF
	RdIuI0qob/YP27t8vbmn6+1UDVGOy/hFJNnfMFKKfMoZroujXtDBrA5J9I3V4Zro
X-Gm-Gg: AZFdTZeVe1yTVzBJk40nwS5tRP/ezUWO2MDU7GvNir57glEVFakpkYgzHIAGz9VCRXY
	/oTRWCHp3UjTN7xqMnomdvRuopzlL7BCo9q/Wqnz2SuXtOWSgtt155ortGqf/RW9dbCH1SCV6hX
	PCJJECyrQY3kMUwwDWGFmN4KiIxkWiMER2FC7gNHI/Cbz94RXzPq3ws19yygrvmXuo0P0dUX81A
	g5qEcPvTGDIUv0bDOc6vg8c2Vqu90ndeQ2uHYaGSkIuj52Ekb+J76irHyG2RXGPy5sDa5Q3HMS5
	ZUHArtXMw5zieqhXXV5d0h9IT4V7BXSerE1tXN0LvicXtX59oV2djG233In5Z9ZmFmgKcFdblro
	R4c09ZPDnatxK6oYqwqWa88Vk2XT0VlfmEtmtpbeXyirmxTxG8wcTczvwyjcrHVtaByJ0DNfRO7
	qwzQfWQ6C4FWpAu0WVhv9Q3Fg5nIstrnyMUYNVPevyAeaU3J9YZ68EGySu8eGi3Dz70t8KEM5vQ
	iFwZJ1xPCWWMdN9FfCQJu3rZ0oO3McV6R2LmW7c3HC0Mhxh3/Qc9rMJa3q2DR8b3aTqhjovHYjL
	PP4Q8BPgw3VfUzIe3NCKJqdZWzgfhTJc14ywm3SleNiQ
X-Received: by 2002:a17:907:1ca4:b0:c55:5428:e6f3 with SMTP id a640c23a62f3a-c555428ea62mr315233766b.31.1796660882365;
        Mon, 07 Dec 2026 08:28:02 -0800 (PST)
Received: from localhost ([2a03:2880:32ff:4d::])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b38049esm442750166b.19.2026.12.07.08.28.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:28:01 -0800 (PST)
From: Vlad Poenaru <vlad.wing@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Filipe Manana <fdmanana@suse.com>,
	kernel-team@meta.com
Subject: [PATCH] btrfs: pass the extent map to btrfs_submit_compressed_read()
Date: Mon,  7 Dec 2026 08:27:56 -0800
Message-ID: <20261207162756.2533351-1-vlad.wing@gmail.com>
X-Mailer: git-send-email 2.53.1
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

btrfs_submit_compressed_read() looks up the extent map of the bio's
file offset again to find the start of the compressed extent, and ends
the bio with an I/O error, without a message, when it finds none.
Nothing keeps the map in the inode's extent map tree after
btrfs_do_readpage() added the blocks to the bio, and the extent map
shrinker or the release of a clean folio can drop it before the bio is
submitted.

Readahead failures are retried and go unnoticed, but a failed
btrfs_read_folio() returns -EIO to read(), and to write() or
copy_file_range() when the write needs to read a partial block first.
With compress-force on a 64K page system under memory pressure,
stress-ng's hdd, seek and copy-file stressors hit this.

Keep a reference to the compressed extent map in struct btrfs_bio_ctrl
and pass it to btrfs_submit_compressed_read() instead of looking it up
again. Submit the bio whenever that map changes, since a map dropped
and read again keeps its start and the last_em_start check misses it.

Fixes: ac325fc2aad5 ("btrfs: do not hold the extent lock for entire read")
Fixes: 956a17d9d050 ("btrfs: add a shrinker for extent maps")
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Vlad Poenaru <vlad.wing@gmail.com>
---
Tested on arm64 (64K pages) in a VM with a loop btrfs mounted
compress-force=zstd and the stress-ng hdd, seek, revio, copy-file and
readahead stressors: most 20-minute runs failed without the fix, and
every run passed with the same change applied to a 7.1 kernel.
---
 fs/btrfs/compression.c | 17 +++++------------
 fs/btrfs/compression.h |  3 ++-
 fs/btrfs/extent_io.c   | 27 ++++++++++++++++++++++-----
 3 files changed, 29 insertions(+), 18 deletions(-)

diff --git a/fs/btrfs/compression.c b/fs/btrfs/compression.c
index b12b7f1b31fdfa..fceb553de3690a 100644
--- a/fs/btrfs/compression.c
+++ b/fs/btrfs/compression.c
@@ -518,12 +518,14 @@ static noinline int add_ra_bio_folios(struct inode *inode, u64 compressed_end,
  *
  * After the compressed pages are read, we copy the bytes into the
  * bio we were passed and then call the bio end_io calls
+ *
+ * @em is the extent map of the compressed extent that @bbio reads. The caller
+ * holds a reference to it until this returns.
  */
-void btrfs_submit_compressed_read(struct btrfs_bio *bbio)
+void btrfs_submit_compressed_read(struct btrfs_bio *bbio, struct extent_map *em)
 {
 	struct btrfs_inode *inode = bbio->inode;
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
-	struct extent_map_tree *em_tree = &inode->extent_tree;
 	struct compressed_bio *cb;
 	unsigned int compressed_len;
 	const u32 min_folio_size = btrfs_min_folio_size(fs_info);
@@ -531,7 +533,6 @@ void btrfs_submit_compressed_read(struct btrfs_bio *bbio)
 	gfp_t gfp;
 	u64 em_len;
 	u64 em_start;
-	struct extent_map *em;
 	unsigned long pflags;
 	int memstall = 0;
 	int ret;
@@ -547,16 +548,10 @@ void btrfs_submit_compressed_read(struct btrfs_bio *bbio)
 	else
 		gfp = GFP_NOFS;
 
-	/* we need the actual starting offset of this extent in the file */
-	read_lock(&em_tree->lock);
-	em = btrfs_lookup_extent_mapping(em_tree, file_offset, fs_info->sectorsize);
-	read_unlock(&em_tree->lock);
-	if (!em) {
+	if (WARN_ON_ONCE(!em || !btrfs_extent_map_is_compressed(em))) {
 		ret = -EIO;
 		goto out;
 	}
-
-	ASSERT(btrfs_extent_map_is_compressed(em));
 	compressed_len = em->disk_num_bytes;
 
 	cb = alloc_compressed_bio(inode, file_offset, REQ_OP_READ,
@@ -571,8 +566,6 @@ void btrfs_submit_compressed_read(struct btrfs_bio *bbio)
 	cb->orig_bbio = bbio;
 	cb->bbio.csum_search_commit_root = bbio->csum_search_commit_root;
 
-	btrfs_free_extent_map(em);
-
 	for (int i = 0; i * min_folio_size < compressed_len; i++) {
 		struct folio *folio;
 		u32 cur_len = min(compressed_len - i * min_folio_size, min_folio_size);
diff --git a/fs/btrfs/compression.h b/fs/btrfs/compression.h
index 1022dc53ec51ea..6ccbcfaf3280e9 100644
--- a/fs/btrfs/compression.h
+++ b/fs/btrfs/compression.h
@@ -20,6 +20,7 @@ struct address_space;
 struct inode;
 struct btrfs_inode;
 struct btrfs_ordered_extent;
+struct extent_map;
 
 /*
  * We want to make sure that amount of RAM required to uncompress an extent is
@@ -94,7 +95,7 @@ struct compressed_bio *btrfs_alloc_compressed_write(struct btrfs_inode *inode,
 						    u64 start, u64 len);
 void btrfs_submit_compressed_write(struct btrfs_ordered_extent *ordered,
 				   struct compressed_bio *cb);
-void btrfs_submit_compressed_read(struct btrfs_bio *bbio);
+void btrfs_submit_compressed_read(struct btrfs_bio *bbio, struct extent_map *em);
 
 int btrfs_compress_str2level(unsigned int type, const char *str, int *level_ret);
 
diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index d92dee95b290f5..b369216675fa60 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -148,10 +148,11 @@ struct btrfs_bio_ctrl {
 	 *
 	 * So here we need to do extra checks to only merge reads that are
 	 * covered by the same extent map.
-	 * Just extent_map::start will be enough, as they are unique
-	 * inside the same inode.
 	 */
 	u64 last_em_start;
+
+	/* Referenced extent map of the last compressed range added to a bio. */
+	struct extent_map *compressed_em;
 };
 
 /*
@@ -188,7 +189,7 @@ static void submit_one_bio(struct btrfs_bio_ctrl *bio_ctrl)
 
 	if (btrfs_op(&bbio->bio) == BTRFS_MAP_READ &&
 	    bio_ctrl->compress_type != BTRFS_COMPRESS_NONE)
-		btrfs_submit_compressed_read(bbio);
+		btrfs_submit_compressed_read(bbio, bio_ctrl->compressed_em);
 	else
 		btrfs_submit_bbio(bbio, 0);
 
@@ -1160,17 +1161,17 @@ static int btrfs_do_readpage(struct folio *folio, struct extent_map **em_cached,
 		bio_ctrl->last_em_start = em->start;
 
 		em_gen = em->generation;
-		btrfs_free_extent_map(em);
-		em = NULL;
 
 		/* we've found a hole, just zero and go on */
 		if (block_start == EXTENT_MAP_HOLE) {
+			btrfs_free_extent_map(em);
 			folio_zero_range(folio, pg_offset, blocksize);
 			end_folio_read(vi, folio, true, cur, blocksize);
 			continue;
 		}
 		/* the get_extent function already copied into the folio */
 		if (block_start == EXTENT_MAP_INLINE) {
+			btrfs_free_extent_map(em);
 			end_folio_read(vi, folio, true, cur, blocksize);
 			continue;
 		}
@@ -1182,6 +1183,20 @@ static int btrfs_do_readpage(struct folio *folio, struct extent_map **em_cached,
 
 		if (force_bio_submit)
 			submit_one_bio(bio_ctrl);
+
+		/*
+		 * A compressed bio must read a single extent map. A map read
+		 * again after being dropped keeps its start, so compare the map.
+		 */
+		if (compress_type != BTRFS_COMPRESS_NONE &&
+		    bio_ctrl->compressed_em != em) {
+			submit_one_bio(bio_ctrl);
+			btrfs_free_extent_map(bio_ctrl->compressed_em);
+			refcount_inc(&em->refs);
+			bio_ctrl->compressed_em = em;
+		}
+		btrfs_free_extent_map(em);
+		em = NULL;
 		ret = submit_one_block(bio_ctrl, disk_bytenr, folio, pg_offset, em_gen);
 		/* Read submission should not fail. */
 		ASSERT(ret == 0);
@@ -1412,6 +1427,7 @@ int btrfs_read_folio(struct file *file, struct folio *folio)
 	 * bio to do the cleanup.
 	 */
 	submit_one_bio(&bio_ctrl);
+	btrfs_free_extent_map(bio_ctrl.compressed_em);
 	return ret;
 }
 
@@ -3012,6 +3028,7 @@ void btrfs_readahead(struct readahead_control *rac)
 	if (em_cached)
 		btrfs_free_extent_map(em_cached);
 	submit_one_bio(&bio_ctrl);
+	btrfs_free_extent_map(bio_ctrl.compressed_em);
 }
 
 /*
-- 
2.53.1-Meta

