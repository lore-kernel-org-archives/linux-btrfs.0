Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029879;
	b=W7MseT072U40q3BUuuvFR/cIxiJ+jNmPhf7ZHrg8NMrj2RMF03dne94T0gKFr/R5evXR
	 s0lxSBVu5A0OPe/iWjNMeiyB6vIT23sJ4Zao3dfsdclpdbwh7rW16mnY7LZCwsaonz7js
	 k8snBEmQwkP0Apb16CvwIHDz7rl8Lx2/ph/CfBhBZQoU0aVjB4wfiVGcDH7dIk5K4Xf11
	 QDM3qQ7t7jIycuv7uRJVhixlTeYofLensaJDJHS6Ih5FJngQPnrWnvAOhycJpTIMzADRZ
	 oouVgsJQSXJpNX673X+Zat0bCy8GvfhvlKaYihmHv1HkZgUwed9Cx3a7SDetiRFB8Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VZB6wtwqAmRK9k54OCubOa19BcqibvoN3eOE2vbrlQ0=;
	b=XdlWPVPWvBhguEbDgJpxJaMm658puz5T3rNGHrk3pxRrKm793A5x/pfNPK3zaHWDGC8Y
	 FCA5cFHg9mQpNkAvt2M0FniSOtnap+FDjYoYq14gXB8VB6GKKwVfhgDZppn9NKelh/omm
	 KmCS6SIgZm5oEHO7htZKMRHucukguwcFm1oEeyBl+9FF9QpQecRAjt1VjiLB9aeG3xa1h
	 y+8K/JFsN3wOVt/DeD3PNw0TFjilUeD0GdXiaN2WQhnDDOuaFTT6oT01DSs4Ze5/Pq7EL
	 zVAKZ3ahK3WCcxKgutznU+UKr7YOuklulD/F3px1HDF8RQ6iTjmXTIiLDntlReBqhSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2OxVEXC;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33406606A31F
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33406606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2OxVEXC
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2205431a12.2
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 04:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029877; x=1798634677; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VZB6wtwqAmRK9k54OCubOa19BcqibvoN3eOE2vbrlQ0=;
        b=j2OxVEXCYCFppiZHqoBO+9klvaEC1HxNe6KHqizJItrNHVTNmQsE7UVHLfsU8bPrLC
         HXpOrUaVDJsKZSCVEcmLr+GlvRnEj1VL5/5zhSU9ynFmmp4XZX7r/g6N/cIP6gtAti9B
         oFahvWXAKnGyMZ0gMcRIUpyFEEtDJtrjeHiae66SdJbv61WeRcVgxR+03sWSuzq4wWtN
         UIhbyhE4GxPBTH279akLeOVrmxUX09y/VNg1XtKAiwpzj/kgHOnc2geZyNF93AIjrFos
         7taoHmGRqHLHy/ZZGotT7q2v9joUjwoZkpqIrazugJ7wfpM2D4EK0SVzTAtzUusLcvqz
         3o6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029877; x=1798634677;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZB6wtwqAmRK9k54OCubOa19BcqibvoN3eOE2vbrlQ0=;
        b=ymIMidJtXjq8one1T4qSuzAp0JM5vIte2ryhDjgX9jt21KYNIPPWBqqDefeu1Fg/dA
         xvwckhvPuNrGCSjA5OdTN/Bc1LFEwn5f+k8VKaY7rzBOSCXOF9DPVoMptcV6Ktmw3OkE
         uZBoVGQhWQfUZVviuVnLB6VPT6eMu3FU0tfpt5qDVSJMxZJbov2G0n4cMy/Q2u/KzIdf
         6eacxpfY8CrMJiExMszkVN6rsPzHLYTeME8rLI45S/eibob2NMibcg5VRF9iubK9dXNz
         6tFPRnQqeieSWf26P+lp0YQcNozyqVO1FwJpxeuUCvp1aR8a3E+lwbRAnLGxMKv434z5
         VvdQ==
X-Forwarded-Encrypted: i=1; AL+hErEMKmdWl/D78ascbzrq2Mpgm8udz1uS1fPJF7+YYeLeEb/vFZgcfi4zGZjtlArs1elV44yMx/VUTEpGow==@vger.kernel.org
X-Gm-Message-State: AB4q+uHor2QBIri77iyHGqZ+tbv2OATgO54NSE/FBLjOatA6LG3/J1pI
	Tvh7IxbqR+p3yI8AJIwFQoXzlN54fDLWS34Ok6zabzSA6A5BLkMit2NPr7CwOvTK
X-Gm-Gg: AZFdTZd3vxy8Tcu1ZW1wsJKyN2u3LsZUS5e5IWUWzwMzkTz6Je1dnVE1GDQwT+JcBuQ
	Rku/4J5ZGWO/+43Um7ElQc7EycgiwqghF/sS6/TQx5SaHOuTP2lwYkXnvFVjQwwMjsYp6aBMPbJ
	wPWqlN/174QFHEEazFoaiYFKPpKJyX2BueZeUhCkw+EO76tJkDQwAlTrmFkzHOZJedI22pzAhdV
	UaOoy3TuO4lB/Krf5a83xXrXG+p30xceGCcQm0joJ32x8DE/M1oplDbgk4CdoJLjPLHe5RUYTd5
	RfBbZygfrNW4kLbnkPnndlakEsmhRt/fuqh3iHgfzlgCQAnq/60Ml8QttMvy8BgpGriV/JeE72W
	+eHJ0Ab5PX+bQyYPR6U6qiz0Yb/znkhJLBkDcoMXWg4SWtWHzQhD3x9AX2xktLYO1avh/ctYuVC
	rsM8vkOdjMRf5oOgqx0MrhNId4yqG7tjfNEAtlxyf/VE9C/eZMo5mskrRKfQ8dHk8Klihy/tM0j
	TDkm/uMgpytL2tci6s2Pjc9YxGdfeI8lgk+HQj6klp7u/xBE+//w2tDKjmryH0Qb3YEfx6usdaR
	XWgJMZoIZWH+awluT1QVMGZAzkP3x1IoNCVLsihNHf/zmXM8duqae4p3Bw==
X-Received: by 2002:a05:6402:190b:b0:6d3:7e3a:36d with SMTP id 4fb4d7f45d1cf-6d37e3a0f36mr2851000a12.27.1798029877427;
        Wed, 23 Dec 2026 04:44:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:808:8e5a:c793:918f])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44824a0csm3570750a12.20.2026.12.23.04.44.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:44:36 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Wed, 23 Dec 2026 13:44:23 +0100
Subject: [PATCH v2 4/4] btrfs: scrub: copy free sectors of raid56 data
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
Message-Id: <20261223-btrfs-raid56-replace-parity-v2-4-d994f401eff9@gmail.com>
References: <20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com>
In-Reply-To: <20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798029868; l=6024;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=u9hIa/AHp0dkcBBqY6PTGTukOBGmy7d6IqdCw0wlAEc=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QHNFSkudtGUcHhzX70xhLr8/k+0TOUcsWBec2rnzleR9IYpIA/XNa7VCwqP1/kyBietjevzO/yz
 rqmeZ9+YMxgQ=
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

The cost is the extra read and write of these free sectors.

Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
Reported-by: Christoph Berliner <caberliner@gmail.com>
Closes: https://lore.kernel.org/r/20261220181209.1017054-1-caberliner@gmail.com/
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/scrub.c | 65 ++++++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 58 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index daa4b3a6bf8e..7cc53c081143 100644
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
@@ -2034,7 +2042,12 @@ static int flush_scrub_stripes(struct scrub_ctx *sctx)
 
 			has_extent = scrub_bitmap_read_has_extent(stripe);
 			error = scrub_bitmap_read_error(stripe);
-			bitmap_andnot(&good, &has_extent, &error, stripe->nr_sectors);
+			good = has_extent;
+			/* P/Q also cover the sectors without an extent. */
+			if (stripe->bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK)
+				bitmap_set(&good, 0, stripe_length(stripe) >>
+						     fs_info->sectorsize_bits);
+			bitmap_andnot(&good, &good, &error, stripe->nr_sectors);
 			scrub_write_sectors(sctx, stripe, good, true);
 		}
 	}
@@ -2059,6 +2072,40 @@ static void raid56_scrub_wait_endio(struct bio *bio)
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
@@ -2081,6 +2128,10 @@ static int queue_scrub_stripe(struct scrub_ctx *sctx, struct btrfs_block_group *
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

