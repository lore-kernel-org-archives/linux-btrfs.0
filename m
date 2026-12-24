Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119212;
	b=CLzzUHT1reYr+pc6ar+CncSJWykE9HlCeurEbX+shR94RuWBMPPUzeQgn0xqhaiBroLK
	 NAt0MtUu5pwBehL7D22fdmf+VqXaqpe7ym21STHspKCZZ/0vOQgdqvzurJ4GQusN7mBO/
	 B+d1xED7O2okGx2uwTFpc0e9rx5L6DKSpULAkbBii8lieKimbVmhlzuptFFe/hHeV7Clr
	 KoJ44q5lXGQ+t9HhTi2XeRFMjHbz99cYHD+DZ3ZiLD7Lvj0qNMsM9vO7QSVK6bR8zOk1c
	 afb8Z5G9ijm1zMKLSgUxLvBSPcY/VVfyTtdiwQKGTypMmx3L/4PZhAQkS3NmCcG4gRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wX39rNNY8AGOC9Trl4G/v6hqP+Rp38EAiI6ZaAsxtko=;
	b=yPBBach0M1k1Nnmq4UNqdRct7VKouzjdr4fnWS7H8GIWqsUInBzXhzWV8xsgTvAu6J2z
	 +7reh/sKfGNb729hmO59uJiUtkFBUqTYtAnsMjkdESgGsZvAOfVxZiqUYpSJKhf9wqlbn
	 pSkLUjve457W8eeSDzO/QlPlWrM0P+d/kiBCg884vv0vB/r1MWIDX2ikZgChX3Aw7pYQA
	 /fIIXo43VRnciOLewyD5pg693NarPFe3enN8uMtsq41IuCon50N3J2dRiviVNGrpBYYau
	 wgVJr/WYVDF7nIASF4vHlriSF6/kNFfmI6eDivLQ380bsnkSfqEIePO0hGppcIje0Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ilwjc9k0;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7AA606A324
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA7AA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ilwjc9k0
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525b413cceso473776966b.1
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 05:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119210; x=1798724010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wX39rNNY8AGOC9Trl4G/v6hqP+Rp38EAiI6ZaAsxtko=;
        b=Ilwjc9k0fGNOAWbvCBWzO0TVB0exj9GhXnKb+neijHP28x79coatTsQUjtPZ/6lzec
         O2ZERKImemtJcFplvA+ajwHuUPbml5L3FmpL637dzzYwL4iBLIS07PXYh3ghpCd5exkm
         SAHkNbgZadoWD3xZOV2vKgxv3U5CHYljogAYwv8OIVL/rr/c+p62x5FcvkWfYAcmm6VX
         OjI0UVortvsQYP36M9+DEgf+WQouqDKM27YmB7hY7m5wPpCJbnpQYypkfGwL+8RYVRhT
         TDHVl5zgFgt20cWfPv7EIzpmnarsBKd2AsXXRHYvi0x9UI1JJOpDX5cZm9cqovJzrd8d
         hrhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119210; x=1798724010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wX39rNNY8AGOC9Trl4G/v6hqP+Rp38EAiI6ZaAsxtko=;
        b=X+dsJywl3zxOfXsMFiXtAY+FQYtmwa1RqPxh6cHn94/GiyvlumrYFYQWGfhS94VRia
         DxPDC00csZCKnQrZ9fRqFXqFfDeDvJbw71E7t2e31H9+4Erx1kbUr6FfCQ+Ba5PcMmsQ
         8hczjtqlsKqV8cTZvnYVsxSp8vdrlxCvCh2AN5ifxAOxxQ+NIqh5S4Bymh8BbODBIRSy
         HWl2ElbIkS4MgHKHi9kBebsO77Icqaj5d6kR/W93pCUvHpZ8KmdrMIl+K9BpX1W5EzyW
         nqQslpQSFkrymfpMCBH7iEFP9yH54RoXHhEyO6SNsVh6+PC5OBd/DenpzNnzbcaWBKHZ
         oPJQ==
X-Forwarded-Encrypted: i=1; AL+hErFduhaBHB4yYu0700lN5lhuoashzAv1V7fjCGAC0XLqtp4/iFtl2njNi/Ao9QC1sbIL+cAM3PqLTAVS6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFsgiZ4XlPZ2at9y1v/1vbH/tSS8qsP+oSCt1z332BgmjiY0zS6
	qVZpGMqFJ27CiiHzSOI8NjeZVo4KlH//spiowmzE6ELyZOtoqgXd0W6zqRgFTvJDtik=
X-Gm-Gg: AZFdTZfxTJOZ835ZZuWxOMuQQkCtxlEXxudD+cVFiiA4usT9Ta0wWp1dhtysCE3bLye
	IYxYeUiUCV58wawUjtBiNCMwQkOw98ET2ffPx9wuU1/99dzAr9TNLHjO4MSUNysXsGY5/gK6pi1
	zYp8nra4aryMkZx545LhsqCbi4eH0p6T2EunPTHL7ng1FMO/LSNVLm4FxYe4MsogYePIQNubUpj
	mIoszued4mMKrkD/pOLgPe06EyJ3QugcjetJgMiSsesknDPdsd6j2eTN0QXtPfuGjFNPGyocA4+
	I9GCQrvKv6qokz1PV2WCGdVL3l/PTCIpwXaOST/2L1996mvagS790z/H5SKDRx+00PwZ6LQiM75
	8Dl1qiPOJHDL1Rx62o2iCLznmQLmecIIMlpupDL9uxkpmBhYhaoDoZOESBQ+oemEsxwrmMFm0pN
	vLAyp3XKSlXdmbrTwRF+3OP0YjgGHkgNr7Wg7D2CThY21KWGbpnPxSjYTnC2CABFVXuzmWS7Y/0
	CjrbXMJ4KN11QAYvv90E/fDAyYsL4JNvWYjouHfxP93KMqCo7P9BA9mmbdeqyBG+w6mNeynuZ62
	DaUzY5lmMMPJlH0bPfqiiAT8Pckqyj0tQs8E4i9LWT0PpHeDW2isooaLvXM=
X-Received: by 2002:a17:906:c10b:b0:c34:e9fe:82ed with SMTP id a640c23a62f3a-c59ea80ccafmr571188466b.28.1798119210185;
        Thu, 24 Dec 2026 05:33:30 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm442500566b.31.2026.12.24.05.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:33:29 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:33:22 +0100
Subject: [PATCH v3 5/5] btrfs: scrub: copy free sectors of raid56 data
 stripes on dev-replace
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-btrfs-raid56-replace-parity-v3-5-0eb557702f85@gmail.com>
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119200; l=6995;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=O1AZsdrEUKPq3OS3/o56OxnslC1OwBFCKzqtWyuHuNg=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QFzC5YdFZfnALRmTsdPRosqObOFsZD2BMSIlgv49ho1qxH3uoX1PCFY2FAKrOC0Srcz0rX7YFP0
 VIHq+GlN2xwQ=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

[PROBLEM]
After a RAID56 dev-replace, P/Q can be wrong. If another device fails
later, live data is rebuilt wrong.

[CAUSE]
Dev-replace copies only the sectors that have an extent. P/Q cover all
sectors of the full stripe, the free ones too.

[FIX]
Copy the whole data stripe if any data stripe of its full stripe has an
extent. Still skip a full stripe without extents, as its P/Q protect no
data.

If the first read of a free sector fails, accept a rebuild without an IO
error, as there is no checksum to verify. Do not write such a sector back
to the source.

If a free sector cannot be read or rebuilt, warn and continue. All live
data is still copied, but P/Q can be wrong for that sector.

The cost is the extra read and write of these free sectors.

Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
Reported-by: Christoph Berliner <caberliner@gmail.com>
Closes: https://lore.kernel.org/r/20261220181209.1017054-1-caberliner@gmail.com/
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/scrub.c | 78 +++++++++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 71 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index daa4b3a6bf8e..d6448393f038 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -795,14 +795,16 @@ static void scrub_verify_one_sector(struct scrub_stripe *stripe, int sector_nr)
 
 	ASSERT(sector_nr >= 0 && sector_nr < stripe->nr_sectors);
 
-	/* Sector not utilized, skip it. */
-	if (!scrub_bitmap_test_bit_has_extent(stripe, sector_nr))
-		return;
-
 	/* IO error, no need to check. */
 	if (scrub_bitmap_test_bit_io_error(stripe, sector_nr))
 		return;
 
+	/* Sector not utilized, a read without IO error is all we can check. */
+	if (!scrub_bitmap_test_bit_has_extent(stripe, sector_nr)) {
+		scrub_bitmap_clear_bit_error(stripe, sector_nr);
+		return;
+	}
+
 	/* Metadata, verify the full tree block. */
 	if (scrub_bitmap_test_bit_is_metadata(stripe, sector_nr)) {
 		/*
@@ -1194,6 +1196,7 @@ static void scrub_stripe_read_repair_worker(struct work_struct *work)
 	struct scrub_error_records errors = { 0 };
 	int num_copies = btrfs_num_copies(fs_info, stripe->bg->start,
 					  stripe->bg->length);
+	unsigned long has_extent;
 	unsigned long repaired;
 	unsigned long error;
 	int mirror;
@@ -1263,6 +1266,9 @@ static void scrub_stripe_read_repair_worker(struct work_struct *work)
 	 */
 	bitmap_andnot(&repaired, &errors.init_error_bitmap, &error,
 		      stripe->nr_sectors);
+	/* Free sectors may be in use by the running transaction. */
+	has_extent = scrub_bitmap_read_has_extent(stripe);
+	bitmap_and(&repaired, &repaired, &has_extent, stripe->nr_sectors);
 	if (!sctx->readonly && !bitmap_empty(&repaired, stripe->nr_sectors)) {
 		if (btrfs_is_zoned(fs_info)) {
 			btrfs_repair_one_zone(fs_info, sctx->stripes[0].bg->start);
@@ -1370,8 +1376,10 @@ static void scrub_write_sectors(struct scrub_ctx *sctx, struct scrub_stripe *str
 		scrub_stripe_get_io(stripe);
 
 	for_each_set_bit(sector_nr, &write_bitmap, stripe->nr_sectors) {
-		/* We should only writeback sectors covered by an extent. */
-		ASSERT(scrub_bitmap_test_bit_has_extent(stripe, sector_nr));
+		/* Only RAID56 dev-replace writes sectors without an extent. */
+		ASSERT(scrub_bitmap_test_bit_has_extent(stripe, sector_nr) ||
+		       (dev_replace &&
+			(stripe->bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK)));
 
 		/* Cannot merge with previous sector, submit the current one. */
 		if (bbio && sector_nr && !test_bit(sector_nr - 1, &write_bitmap)) {
@@ -2025,6 +2033,7 @@ static int flush_scrub_stripes(struct scrub_ctx *sctx)
 		}
 		for (int i = 0; i < nr_stripes; i++) {
 			unsigned long good;
+			unsigned long skipped;
 			unsigned long has_extent;
 			unsigned long error;
 
@@ -2034,7 +2043,20 @@ static int flush_scrub_stripes(struct scrub_ctx *sctx)
 
 			has_extent = scrub_bitmap_read_has_extent(stripe);
 			error = scrub_bitmap_read_error(stripe);
-			bitmap_andnot(&good, &has_extent, &error, stripe->nr_sectors);
+			good = has_extent;
+			/* P/Q also cover the sectors without an extent. */
+			if (stripe->bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK)
+				bitmap_set(&good, 0, stripe_length(stripe) >>
+						     fs_info->sectorsize_bits);
+			/* Errors in extents are already reported. */
+			bitmap_andnot(&skipped, &good, &has_extent, stripe->nr_sectors);
+			bitmap_and(&skipped, &skipped, &error, stripe->nr_sectors);
+			if (unlikely(!bitmap_empty(&skipped, stripe->nr_sectors)))
+				btrfs_warn_rl(fs_info,
+					      "scrub: cannot read free sectors %*pbl of stripe %llu, P/Q may be wrong on the replace target",
+					      stripe->nr_sectors, &skipped,
+					      stripe->logical);
+			bitmap_andnot(&good, &good, &error, stripe->nr_sectors);
 			scrub_write_sectors(sctx, stripe, good, true);
 		}
 	}
@@ -2059,6 +2081,44 @@ static void raid56_scrub_wait_endio(struct bio *bio)
 	complete(bio->bi_private);
 }
 
+/*
+ * Prepare a RAID56 data stripe without any extent for dev-replace.
+ *
+ * P/Q cover all data stripes of the full stripe, so the target needs this one
+ * too if another data stripe has an extent.
+ *
+ * Return 0 if the stripe has to be copied, >0 if the full stripe has no extent
+ * and <0 for error.
+ */
+static int fill_free_raid56_stripe(struct scrub_ctx *sctx,
+				   struct btrfs_block_group *bg,
+				   struct btrfs_device *dev, int mirror_num,
+				   u64 logical, u64 physical,
+				   struct scrub_stripe *stripe)
+{
+	u32 offset;
+	int ret;
+
+	/* The last full stripe of an unaligned chunk can be incomplete. */
+	if (logical >= btrfs_block_group_end(bg))
+		return 1;
+
+	div_u64_rem(logical - bg->start, bg->full_stripe_len, &offset);
+	ret = find_first_extent_item(btrfs_extent_root(sctx->fs_info, bg->start),
+				     &sctx->extent_path, logical - offset,
+				     bg->full_stripe_len);
+	if (ret)
+		return ret;
+
+	stripe->logical = logical;
+	stripe->physical = physical;
+	stripe->dev = dev;
+	stripe->bg = bg;
+	stripe->mirror_num = mirror_num;
+	set_bit(SCRUB_STRIPE_FLAG_INITIALIZED, &stripe->state);
+	return 0;
+}
+
 static int queue_scrub_stripe(struct scrub_ctx *sctx, struct btrfs_block_group *bg,
 			      struct btrfs_device *dev, int mirror_num,
 			      u64 logical, u32 length, u64 physical,
@@ -2081,6 +2141,10 @@ static int queue_scrub_stripe(struct scrub_ctx *sctx, struct btrfs_block_group *
 	ret = scrub_find_fill_first_stripe(bg, &sctx->extent_path,
 					   &sctx->csum_path, dev, physical,
 					   mirror_num, logical, length, stripe);
+	if (ret > 0 && sctx->is_dev_replace &&
+	    (bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK))
+		ret = fill_free_raid56_stripe(sctx, bg, dev, mirror_num, logical,
+					      physical, stripe);
 	/* Either >0 as no more extents or <0 for error. */
 	if (ret)
 		return ret;

-- 
2.53.0

