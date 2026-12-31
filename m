Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697574;
	b=lREhuutARKgR57taWEh+IylO/n6degTPa2OOYrqBMjXxjaI0KKgvi1X1byI7+u3cBlkg
	 sYlPBmbYSoa+mkFqkSLV9i7JWi/GYr/9eASayONeQt3IMRAXQYDpZ1akX9uwE2tqmmNp0
	 pOmIVCbPI/heKd3s8SS4tOU4sCww9O2do7b/G6d6Rvx97tnEJyN2SdtezO+Txcaj07H4F
	 iGWP7xVBNbcFEm8pNNGMyBYZSdMQIPnolsczUKRd1TlLA9tpXIQ7Nay3DNbjKoOzCodO7
	 YRWWJ4yVyowmhUTMhK0NyqXxGkChfZzF30CynHPYRrdJKw+UFM2bW+ZPPOPfKkUZ/Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=h3hPbYALwx8dLdcZcIR9B3Tg6RWmZdkwxJhCNCD20QE=;
	b=hUNdw3g4XUBeEViHUm5OUCzdoMmRf996200qgHeRonjF6OjYwTsc0WVU5agL3r4bAxH4
	 XaHanCXmkzEV5APo5YZ8OM6zGWzwHYAUj6uZpRHC09um9xb946KZQOtdg3ay6FFgKhzfK
	 X3a2vRxwMidoQTFu+S715r8etHvI/2gcdzuBxAWOg/wiTgcHtzNsnVHNuZ3relwrhblRV
	 sK7Mcte83nKcfuDWDnbhn0Ar2KF4XCG27+CDUyPryXtLwfdmSh4a3/KFq6naTiGrsYrZr
	 5NM+CQ4UsMZ8UjRhFJlTq9HbUMdntea/x6CxRTYSetHipT46ZZF29GtLgSxiD4hz8xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLDreR+y;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F98606A683
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 06:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F98606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLDreR+y
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13289159eec.1
        for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 22:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798697573; x=1799302373; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h3hPbYALwx8dLdcZcIR9B3Tg6RWmZdkwxJhCNCD20QE=;
        b=sLDreR+yJgK7h4fVL6s3e2hF2Ws+jsE17Hdbuyhoz8MR4fyNvtGI072BU8HQ4ANzM7
         LWg3XkaeraSEaKnt4Ades4Srr75ZZGba2dzJ6UvWRCillN73ZlxyBuQVdS35gPOMVPOf
         Aiq8rBYztJY5EwePfSMOkaS1KDBTEPpFSTUu1PCv4ohW4DOveessIPClF6BGnDakvhy0
         IpGZn1o8DkU+6omRmWWmUyKKmUlGb666MkD2DtH0KXNrSOYnWe6LFoGhIdrAHRM08GKP
         5HQi1lt5Og3y4vqv+R5dN7rsIxDD9LpFxwFEAUEw6nJSkLn5bmia5T/MfNys/ZKH/Kk2
         Ea4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697573; x=1799302373;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h3hPbYALwx8dLdcZcIR9B3Tg6RWmZdkwxJhCNCD20QE=;
        b=JPHZP0D08O3f0onB5bmgNzXH5x/k7zGFDTHUuTlxfv2XdnkuzZxRvTVjikEcu5rkCi
         78IBVOIH29RDePXeALxk+KYAMpV94Qr641+zPNgX7bpJscshgBxSmAjchu506hmji71f
         jQzsxJ39/RAtuBFStol4Qf7R6wnI7oiOUhicpUSscoaYNhyZ6v6GbmRMKLS5iPvBesWR
         v7sPWPNqFl0g6BUtACJTmRU3Dhv+Ej5RGzeDtaBE90F0aoEIPfXvoah4WLlJQNJHoY6e
         OgW5PuSMwiHkdXvle7fFuzmopKGQkDbmIyBWgrnV7aIqZ2C4Iag2+bMuHF+HwD7G9Eeh
         2nHw==
X-Gm-Message-State: AB4q+uFvBfAgPvN/HQh5hMgNRfk/lrfiMm0ZJWnJ0xOFDLfTHAfdMv29
	DFsf7mxK7Yjni7l/MUtvUHf+W5n6XBSiDbwBc9ZvSWYjwubpunlu8Iwv
X-Gm-Gg: AZFdTZcwcG3IMuKG/JPgay6ZZS1b9UkZdJ4nrpi7HByRjaHB3GraUmGaanpWhGYk2Z8
	bW8exqBDWugy18WWEvF+ClPI5ApJWzv5lbI74ICH5srng3iwjoEtlL98zjX008ylnpDcmUUSEPx
	QnpU8dyuDQbAwQR8riRWGsJaIIZUqjXOfRdkWncSKcmKfBGZztQOFwid79s8gICfUsFaUzZx74s
	DlIyJo0OmbS6/xmNo5RxL0KJrNO4dhP0UeIp76Qw5Q6Sk3GBLyaXgqsTlELGv7e7KHGlx9j2n9F
	2FCLALnlSGdobx+KwUOnInvspVPDhlqO7kEcdE6zbN2ojq7ePKHspJuMTdkwM5wO7AomqwKAV1V
	glXKNzYjC7Atd7slBxoaJingr5vQVLc7Jdolm8mqXYWQX2DfsQUss43CVMa+y+ChKWRU8KsARRm
	A5KPAG+wXjk4UKtOxy87hcIVW6FK1rNhMDVDBl2BZsTJg7sAqN2lETMrj4lfvbxfuvLQd+WdQCB
	j0E6qHEwxKYiP1qd/6UNFPjOa+S+NHeXOosm6uFFHO5/RayxDrpAB0cF0GSbwSA/4WWs6CYAQoj
	7S+GrRxZCyDuB02ykVa9Rz5Kb3k3JsiZepK51+779KCGkJ+77M8PPeZVvs9d/3IGF5S/Hqdm5D0
	9RUnePug4QhfVwAQ1gg==
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38b278826acmr39118356eec.13.1798697573287;
        Wed, 30 Dec 2026 22:12:53 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm79368180eec.28.2026.12.30.22.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:12:52 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Mark Harmstone <mark@harmstone.com>, Li Chen <me@linux.beauty>, Dhruva Gole <goledhruva@gmail.com>, Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH 8/8] btrfs: do not map past the end of a remap item
Date: Thu, 31 Dec 2026 03:12:08 -0300
Message-ID: <20261231031202.8-ciro.iriarte+software@gmail.com>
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

btrfs_translate_remap() shortens the length to the end of the remap item
it has found, because what follows may be somewhere else. But
btrfs_map_block() then overwrites the length with what is left of the
chunk or stripe at the new address, so an I/O that goes past the end of
the item can be sent to the first place as a whole.

A read that covers two pieces of an extent which were moved to different
places gets unrelated data for the second one. With checksums, a buffered
read is repeated block by block and succeeds, and the log has "csum failed"
messages for blocks that are fine on disk. A direct read can fail if there
is only one copy. Files without checksums return the wrong data without an
error.

This happened to a nodatasum file after a balance that ran out of space
was started again: 1 of 187 files read back wrong. Without the remap tree,
all files were right.

Limit the length to the remap item. Scrub has to cope with that:

- It writes repaired blocks in runs of up to 64K, and sends all of a run
  to the place its start is mapped to. This is already a problem without
  the new limit: a run lies within one stripe, but the place it was moved
  to need not be aligned to a stripe. Then

    assertion failed: map_length >= length, in fs/btrfs/volumes.c:9290 (map_length=4096 length=24576)

  is hit in btrfs_map_repair_block(), for example with btrfs/060, 061, 062
  and 195 on a filesystem with the remap tree. Without CONFIG_BTRFS_ASSERT,
  the rest of the run would be written past the end of the stripe, over
  other data. Return the mapped length from btrfs_map_repair_block() and
  split the bio there, as btrfs_submit_chunk() does.

- btrfs_split_bio() moves the file_offset of the original bio forward, but
  the end_io handlers of scrub use it to find the first block of the bio,
  and would then mark the wrong blocks. Leave it alone for scrub. This also
  matters for scrub reads, which are split by btrfs_submit_chunk(), also
  with the raid stripe tree.

- scrub_stripe_report_errors() looks up the device by the mirror number in
  the old block group, but a conversion can have moved the block to a
  profile with fewer copies. KASAN reports a slab-out-of-bounds read with
  btrfs/195. Report the mirror number instead of a device then. Scrub still
  counts the missing copy as a read error, and an attempt to repair it as
  a write error.

Moved blocks on raid5 and raid6 are still a problem, as rbio_add_bio() and
map_raid56_repair_block() get the old address. Writing a moved tree block,
or reading a moved block that is damaged or on a missing device, hits an
assertion in rbio_add_bio(). Without CONFIG_BTRFS_ASSERT it can write past
the end of an array.

Dhruva Gole sent the same fix for btrfs_map_block() before [1], and it is
also part of an RFC patch by Li Chen [2]. The scrub changes are new.

[1] https://lore.kernel.org/linux-btrfs/20261103-btrfs-remap-tree-read-boundary-v1-1-3617ae3406d1@gmail.com/
[2] https://lore.kernel.org/linux-btrfs/296095dc7a4466624f742a47febffffd73512f4b.1796633338.git.me@linux.beauty/

Fixes: 18ba64992871 ("btrfs: redirect I/O for remapped block groups")
Assisted-by: Claude
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 fs/btrfs/bio.c     | 55 ++++++++++++++++++++++++++++++++++------------
 fs/btrfs/scrub.c   |  7 ++++--
 fs/btrfs/volumes.c | 19 +++++++++-------
 fs/btrfs/volumes.h |  2 +-
 4 files changed, 58 insertions(+), 25 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index c2416d8..0ff4a87 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -101,7 +101,9 @@ static struct btrfs_bio *btrfs_split_bio(struct btrfs_fs_info *fs_info,
 
 	bbio = btrfs_bio(bio);
 	btrfs_bio_init(bbio, orig_bbio->inode, orig_bbio->file_offset, NULL, orig_bbio);
-	orig_bbio->file_offset += map_length;
+	/* The end_io handlers of scrub need the start of the whole bio. */
+	if (!orig_bbio->is_scrub)
+		orig_bbio->file_offset += map_length;
 	if (bbio_has_ordered_extent(bbio)) {
 		refcount_inc(&orig_bbio->ordered->refs);
 		bbio->ordered = orig_bbio->ordered;
@@ -828,6 +830,7 @@ int btrfs_repair_bbio_failure(struct btrfs_bio *bbio, const struct bvec_iter *or
 	const u64 logical = iter.bi_sector << SECTOR_SHIFT;
 	const u64 fileoff = bbio->file_offset +
 			    ((iter.bi_sector - bbio->saved_iter.bi_sector) << SECTOR_SHIFT);
+	u64 map_length = length;
 	u32 cur = 0;
 	int ret = 0;
 
@@ -859,10 +862,13 @@ int btrfs_repair_bbio_failure(struct btrfs_bio *bbio, const struct bvec_iter *or
 	 * read repair operation.
 	 */
 	btrfs_bio_counter_inc_blocked(fs_info);
-	ret = btrfs_map_repair_block(fs_info, &smap, logical, length, mirror_num);
+	ret = btrfs_map_repair_block(fs_info, &smap, logical, &map_length, mirror_num);
 	if (ret < 0)
 		goto out_counter_dec;
 
+	/* A single block never crosses a stripe or remap item boundary. */
+	ASSERT(map_length >= length, "map_length=%llu length=%u", map_length, length);
+
 	if (unlikely(!smap.dev->bdev ||
 		     !test_bit(BTRFS_DEV_STATE_WRITEABLE, &smap.dev->dev_state))) {
 		ret = -EIO;
@@ -912,9 +918,7 @@ out_counter_dec:
 void btrfs_submit_repair_write(struct btrfs_bio *bbio, int mirror_num, bool dev_replace)
 {
 	struct btrfs_fs_info *fs_info = bbio->inode->root->fs_info;
-	u64 logical = bbio->bio.bi_iter.bi_sector << SECTOR_SHIFT;
-	u64 length = bbio->bio.bi_iter.bi_size;
-	struct btrfs_io_stripe smap = { 0 };
+	bool done;
 	int ret;
 
 	ASSERT(mirror_num > 0);
@@ -922,16 +926,39 @@ void btrfs_submit_repair_write(struct btrfs_bio *bbio, int mirror_num, bool dev_
 	ASSERT(!is_data_inode(bbio->inode));
 	ASSERT(bbio->is_scrub);
 
-	btrfs_bio_counter_inc_blocked(fs_info);
-	ret = btrfs_map_repair_block(fs_info, &smap, logical, length, mirror_num);
-	if (ret < 0)
-		goto fail;
+	/*
+	 * The range is contiguous on disk when scrub starts, but a relocation
+	 * with the remap tree can move parts of it to different places before
+	 * we get here. Submit one bio per place.
+	 */
+	do {
+		const u64 logical = bbio->bio.bi_iter.bi_sector << SECTOR_SHIFT;
+		const u64 length = bbio->bio.bi_iter.bi_size;
+		struct btrfs_io_stripe smap = { 0 };
+		struct btrfs_bio *cur = bbio;
+		u64 map_length = length;
+
+		btrfs_bio_counter_inc_blocked(fs_info);
+		ret = btrfs_map_repair_block(fs_info, &smap, logical, &map_length,
+					     mirror_num);
+		if (ret < 0)
+			goto fail;
 
-	if (dev_replace) {
-		ASSERT(smap.dev == fs_info->dev_replace.srcdev);
-		smap.dev = fs_info->dev_replace.tgtdev;
-	}
-	btrfs_submit_bio(&bbio->bio, NULL, &smap, mirror_num);
+		done = (map_length >= length);
+		if (!done) {
+			cur = btrfs_split_bio(fs_info, bbio, map_length);
+			if (IS_ERR(cur)) {
+				ret = PTR_ERR(cur);
+				goto fail;
+			}
+		}
+
+		if (dev_replace) {
+			ASSERT(smap.dev == fs_info->dev_replace.srcdev);
+			smap.dev = fs_info->dev_replace.tgtdev;
+		}
+		btrfs_submit_bio(&cur->bio, NULL, &smap, mirror_num);
+	} while (!done);
 	return;
 
 fail:
diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 3d9193a..b4d2269 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1068,8 +1068,11 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 		 */
 		if (ret < 0)
 			goto skip;
-		physical = bioc->stripes[stripe_index].physical;
-		dev = bioc->stripes[stripe_index].dev;
+		/* The range may have been moved to a profile with fewer copies. */
+		if (stripe_index < bioc->num_stripes) {
+			physical = bioc->stripes[stripe_index].physical;
+			dev = bioc->stripes[stripe_index].dev;
+		}
 		btrfs_put_bioc(bioc);
 	}
 
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 8918143..2384ec0 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -7374,6 +7374,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 	bool remapped = false;
 	u16 num_alloc_stripes;
 	u64 max_len;
+	u64 remap_len = U64_MAX;
 
 	ASSERT(bioc_ret);
 
@@ -7393,6 +7394,9 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 		if (ret)
 			goto out;
 
+		/* What follows the remap item may be anywhere. */
+		remap_len = *length;
+
 		if (new_logical != logical) {
 			btrfs_free_chunk_map(map);
 
@@ -7414,7 +7418,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 	map_offset = logical - map->start;
 	io_geom.raid56_full_stripe_start = (u64)-1;
 	max_len = btrfs_max_io_len(map, map_offset, &io_geom);
-	*length = min_t(u64, map->chunk_len - map_offset, max_len);
+	*length = min3(map->chunk_len - map_offset, max_len, remap_len);
 	io_geom.use_rst = btrfs_need_stripe_tree_update(fs_info, map->type);
 
 	/*
@@ -9267,28 +9271,27 @@ static void map_raid56_repair_block(struct btrfs_io_context *bioc,
  * Callers should ensure:
  *
  * - Call btrfs_bio_counter_inc_blocked() first
- * - The range does not cross stripe boundary
  * - Has a valid @mirror_num passed in.
+ * - The range does not cross stripe boundary on RAID56, the returned @length does
+ *   not take that into account
+ * - Only write up to the returned @length, and map the rest separately. It can be
+ *   shorter than what was passed in if the range has been moved by the remap tree.
  */
 int btrfs_map_repair_block(struct btrfs_fs_info *fs_info,
 			   struct btrfs_io_stripe *smap, u64 logical,
-			   u32 length, int mirror_num)
+			   u64 *length, int mirror_num)
 {
 	struct btrfs_io_context *bioc = NULL;
-	u64 map_length = length;
 	int mirror_ret = mirror_num;
 	int ret;
 
 	ASSERT(mirror_num > 0, "mirror_num=%d", mirror_num);
 
-	ret = btrfs_map_block(fs_info, BTRFS_MAP_WRITE, logical, &map_length,
+	ret = btrfs_map_block(fs_info, BTRFS_MAP_WRITE, logical, length,
 			      &bioc, smap, &mirror_ret);
 	if (ret < 0)
 		return ret;
 
-	/* The map range should not cross stripe boundary. */
-	ASSERT(map_length >= length, "map_length=%llu length=%u", map_length, length);
-
 	/* Already mapped to single stripe. */
 	if (!bioc)
 		goto out;
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 95edf3b..beb7011 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -737,7 +737,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 		    struct btrfs_io_stripe *smap, int *mirror_num_ret);
 int btrfs_map_repair_block(struct btrfs_fs_info *fs_info,
 			   struct btrfs_io_stripe *smap, u64 logical,
-			   u32 length, int mirror_num);
+			   u64 *length, int mirror_num);
 struct btrfs_discard_stripe *btrfs_map_discard(struct btrfs_fs_info *fs_info,
 					       u64 logical, u64 *length_ret,
 					       u32 *num_stripes, bool do_remap);
-- 
2.55.0

