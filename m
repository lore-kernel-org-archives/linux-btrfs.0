Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883231;
	b=vsxerCbv/7jLrHN8JvP50Hrt4qXCRBDg1Ig/EEhYbbnnlTPZkJRNwHUIm/cIXDycPW7d
	 7czzHQjl8E3UA63BRMQuDbNojY/EPsTWK5QuI2rlnn1f/EH4e7p+ytlQ1IRZx4+xs5iE5
	 CfGZrfB+6JxBVdMRoeSt9L+t4MvFB37+z+2I1yM0nn2dT0vRRxqQ6qMkWHDXMMaSeaMCx
	 0PBOYEM7jDelta58+jY4CThY8wUBJ7utaFnDV9EK/2ogi/ldxONVXVyKKXivJ3swFkB5K
	 8c8mUMqhgWTpW5URNfVoalQANHMoVJSisBGQAz9b2u0adSeGrqlGicdnXXLmQeHnjxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yZ1k3NJ+gtgxvgBDeMjyNNt4ETKooXKZ95rhDP3dZLE=;
	b=w/On0eMVp5j0qJMLCOBi1y6mTJhM4yhdlPaXx+Kf+gB+F+FC7Jdpaw++YypTwCacBEnP
	 X9zTtSVvGgLQwXq8wLtibiLJIdGDHi1Gpxw1jbKSFz44sbu/6+/h2TbS8pYYYOkrJ7e0g
	 1Jhe5O9OHRyn95OKqWsfMB2/UOR8TIsU7dubyzEw/UMmc/PpwVqLlqHnpulBMTSP7wyac
	 39OlVPMSvFSM8ImEzjN+OD0XkecNxCxAW9v3E+JTaCa/PMUv+gkjXKpXbw9iIQX9Udyb8
	 WM+OefS9WYadrA0i8pN1DDJbcbZsLHI0eF8aeyuqDdJCv4Ns+gH+7O635lyCcPKa31Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvZNuH1u;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E0D606A330
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 20:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E0D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvZNuH1u
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so45621a12.0
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 12:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797883229; x=1798488029; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZ1k3NJ+gtgxvgBDeMjyNNt4ETKooXKZ95rhDP3dZLE=;
        b=MvZNuH1uPxSS7vmnuw8Zcm/SXGPpwBIEspihs9AtiiLlekHUpr4bu6pzKyz+qNRnRO
         q5UmdxZgwXCtnwSGYeAm5r0CuE5RTqkyh+Tbdr1CU8X5kOB7VNxqmcSlh6Z3iU+ZjbVv
         3NxhHs3dsFIhMs9eTGTZ9Kq5PBwVm59vx1Q7Eoc7HQkvgGJ94HPdF55Vq9kU3Vprq+Cq
         jz6lAVNTH+eUJQxfEflfT6p1/HeNDr023UoGTo2z8HJE2EpW2QvndPUuui52osK8/NpM
         dgKg2NbXLRzg5MufxvcioZ07Rj+uhIytuysPOPHPj0od42Tl6R3+AenDE03mgTMOFibt
         K8iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883229; x=1798488029;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:sender:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZ1k3NJ+gtgxvgBDeMjyNNt4ETKooXKZ95rhDP3dZLE=;
        b=skrriric6qDns0yDBp0gXa7K9LMrczQ5sdTzl3t/yPF/trd2ROurdmriiwPlo4wKYN
         iVfRZwOAnHYh03U75UjiY6nJowPtAjweev47EeRl2tAqB/TiZsYyjN7x1pu7Fp2GLGT7
         GoEeM2fUpL8sZ71WlMlTN/6Y6bVG49ptMe2XyIl6301hPMhjuKfA3C6uGn7IW2066cG7
         +8fseH3aQZHRh2O0TqrTQQ9OTXc0M6J01IIFdVzS3QM+uSuC0jXzSP/xyiuhYIp0C9V0
         2XQYCWoytRAaS7PQZn2Exu6oyLByzxwqUUVunXc2DLR1Z+g1dzLVwZSYpwqMIfyJUhBQ
         5z7g==
X-Forwarded-Encrypted: i=1; AL+hErH6oA94rr2XXAutDQ8FpB2q/aRrNhZGNemp8/k/K7M4AhixrFsH8wXSqXoLxPdU6VwcJphv5aDlwKjGhQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFyMZroeyptROPdsIppIDakFyBfdKRb2vyx6voaMZeIYisl4Zdx
	klNdu9czN8pomF9X2i1+i96wqZ63RPOC1Gjijk4pt55REwG8qk4a+nf/
X-Gm-Gg: AZFdTZcsbKDdWZDDMbxOnXhJlBKNQ+n+PJdXmdvyJNxrQ6q0dhcz5zhmzdzw4ai/reb
	B4uMS7ob+n5y1AB9HNvep/NGCYV5buajfv9KTq8+N0C+Xc1IwoIiZnumDbmE9KWQG/yT2Zu+x31
	rwyPBsazr5nY8hD0Lck2I+6xMJH9yX6Ed7EyHQhNZlNp8lLJcaqOPUPx/xQfIyNPcBorkL2DmW5
	IX6ABkzAOp5kkWQYds3EyP3iqcgrPaJOKWBMsJ1Sbu3AUDYZxZb9hPIHySOivUxBw4Yrkqu95o3
	TTcq2uCQVFc56ak15P4464/lMRmCop4wC3xxYr2NXH1mObODeNaUZLxxnGTVWq0mufbzpmbrRUA
	1nXR+fzUaZ1xP/Am+bfF0RDoDw7SZyZHMHMFXBd4OL7S7bR9eA3GKdh62lD1TG+8nrzmvox8MjL
	n86iQMoMxs8U26m48ow/R+kPAsMgHkGYijLjsNNcTkgTkeE+kO/XkmTxAbqMUSVz8E4c3zpgPpn
	Y0EGd/FwzFf5H/hjmrvC3G5SbASZc4WS+Iw8DrAHK3R5cqKFCVTDl+nHlR6EZREupyXlkiQQScU
	bgtfZVMEsLbYh/KhFoAPwO4L9dQoPyvFfNGQ8ovvyS1Fh7/1l8bL+eB6Kq/Zoc7MmrJvzi04Bfm
	eS9Id
X-Received: by 2002:a05:6402:42c4:b0:6bb:a807:c915 with SMTP id 4fb4d7f45d1cf-6ce6458b91emr4129195a12.9.1797883229184;
        Mon, 21 Dec 2026 12:00:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:b6fc:cc6e:b452:22bf])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm50981a12.12.2026.12.21.12.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:00:27 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Mon, 21 Dec 2026 21:00:10 +0100
Subject: [PATCH] btrfs: scrub: copy free sectors of raid56 data stripes on
 dev-replace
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
Message-Id: <20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0Q6CMAyF4VchvbYRFiHEVzFedKODGh2knUZDe
 HeZXv4nJ98KxipscK5WUH6JyZz2aA4VhInSyCjD3uBq1zXONeizRkMlGdoOlZc7BcaFVPIH6xP
 73lNPbRthFxblKO+ffrn+257+xiEXsjw8GaNXSmEq06wySjo+yDIrbNsXY+x7TZ8AAAA=
X-Change-ID: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org, 
 Christoph Berliner <caberliner@gmail.com>, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797883226; l=7953;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=9vTKpMpAHRjZa12ju9d1FYrut3uSziSnGAlameKoQGE=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QPr6IL63Ygm7xnDJT2Y/6KFCosX3Pm07Y7Be0LKtxd1uKZwdeQqiITS/nHSMz4oEx05N6cma4rg
 L7vF1ohqE8AA=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Dev-replace copies only the sectors of a RAID56 data stripe that are
covered by an extent. A data stripe without any extent is not copied
at all. But P/Q on the other devices cover every sector of the full
stripe, the free ones too.

After the replace, the free sectors on the target do not hold what the
source held, and P/Q no longer match the data. When another device is
lost later, its rebuild uses the stale sectors of the target, and live
data in the same rows is rebuilt wrong.

For a dev-replace of a RAID56 chunk, copy the whole data stripe when
any data stripe of its full stripe has an extent. A sector without an
extent is written when it read without an IO error. A full stripe
without any extent is still skipped, as its P/Q protect no data.

The cost is the read and write of the free sectors of full stripes
that hold data. On a raid5 test that fills three devices, deletes three
of every four files and replaces devid 1, 8 of 213 full stripes with
extents had a wrong P before this change, and none after it. The writes
to the target grew from 12 MiB to 13 MiB.

Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
Reported-by: Christoph Berliner <caberliner@gmail.com>
Closes: https://lore.kernel.org/r/20261220181209.1017054-1-caberliner@gmail.com/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
Tested in a VM with raid5 on three devices and raid6 on four. The
sparse test (fill, delete three of every four files, replace devid 1,
then check P/Q of every row and read every file with other devices
missing) fails before this patch and passes after it.
---
 fs/btrfs/scrub.c | 123 +++++++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 106 insertions(+), 17 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index bbe74af3506c..1039e7202280 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1317,8 +1317,10 @@ static void scrub_write_sectors(struct scrub_ctx *sctx, struct scrub_stripe *str
 	int sector_nr;
 
 	for_each_set_bit(sector_nr, &write_bitmap, stripe->nr_sectors) {
-		/* We should only writeback sectors covered by an extent. */
-		ASSERT(scrub_bitmap_test_bit_has_extent(stripe, sector_nr));
+		/* Only RAID56 dev-replace writes sectors without an extent. */
+		ASSERT(scrub_bitmap_test_bit_has_extent(stripe, sector_nr) ||
+		       (dev_replace &&
+			(stripe->bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK)));
 
 		/* Cannot merge with previous sector, submit the current one. */
 		if (bbio && sector_nr && !test_bit(sector_nr - 1, &write_bitmap)) {
@@ -1972,6 +1974,21 @@ static int flush_scrub_stripes(struct scrub_ctx *sctx)
 			has_extent = scrub_bitmap_read_has_extent(stripe);
 			error = scrub_bitmap_read_error(stripe);
 			bitmap_andnot(&good, &has_extent, &error, stripe->nr_sectors);
+			/*
+			 * P/Q also cover the sectors without an extent, copy
+			 * those that read without an IO error.
+			 */
+			if (stripe->bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK) {
+				unsigned long no_extent;
+
+				error = scrub_bitmap_read_io_error(stripe);
+				bitmap_complement(&no_extent, &has_extent,
+						  stripe->nr_sectors);
+				bitmap_andnot(&no_extent, &no_extent, &error,
+					      stripe->nr_sectors);
+				bitmap_or(&good, &good, &no_extent,
+					  stripe->nr_sectors);
+			}
 			scrub_write_sectors(sctx, stripe, good, true);
 		}
 	}
@@ -1996,6 +2013,24 @@ static void raid56_scrub_wait_endio(struct bio *bio)
 	complete(bio->bi_private);
 }
 
+/* Add the filled stripe at @sctx->cur_stripe to the queue. */
+static int queue_filled_stripe(struct scrub_ctx *sctx)
+{
+	sctx->cur_stripe++;
+
+	/* We filled one group, submit it. */
+	if (sctx->cur_stripe % SCRUB_STRIPES_PER_GROUP == 0) {
+		const int first_slot = sctx->cur_stripe - SCRUB_STRIPES_PER_GROUP;
+
+		submit_initial_group_read(sctx, first_slot, SCRUB_STRIPES_PER_GROUP);
+	}
+
+	/* Last slot used, flush them all. */
+	if (sctx->cur_stripe == SCRUB_TOTAL_STRIPES)
+		return flush_scrub_stripes(sctx);
+	return 0;
+}
+
 static int queue_scrub_stripe(struct scrub_ctx *sctx, struct btrfs_block_group *bg,
 			      struct btrfs_device *dev, int mirror_num,
 			      u64 logical, u32 length, u64 physical,
@@ -2022,19 +2057,7 @@ static int queue_scrub_stripe(struct scrub_ctx *sctx, struct btrfs_block_group *
 	if (ret)
 		return ret;
 	*found_logical_ret = stripe->logical;
-	sctx->cur_stripe++;
-
-	/* We filled one group, submit it. */
-	if (sctx->cur_stripe % SCRUB_STRIPES_PER_GROUP == 0) {
-		const int first_slot = sctx->cur_stripe - SCRUB_STRIPES_PER_GROUP;
-
-		submit_initial_group_read(sctx, first_slot, SCRUB_STRIPES_PER_GROUP);
-	}
-
-	/* Last slot used, flush them all. */
-	if (sctx->cur_stripe == SCRUB_TOTAL_STRIPES)
-		return flush_scrub_stripes(sctx);
-	return 0;
+	return queue_filled_stripe(sctx);
 }
 
 /*
@@ -2261,6 +2284,65 @@ static int scrub_raid56_parity_stripe(struct scrub_ctx *sctx,
 					  &extent_bitmap);
 }
 
+/*
+ * Queue the data stripe at @logical of a RAID56 dev-replace.
+ *
+ * P/Q cover all sectors of the full stripe, also those without an extent.
+ * So copy the whole data stripe if any data stripe of the full stripe has an
+ * extent, else the target no longer matches P/Q.
+ */
+static int queue_raid56_replace_stripe(struct scrub_ctx *sctx,
+				       struct btrfs_block_group *bg,
+				       struct btrfs_device *dev,
+				       u64 logical, u64 physical,
+				       u64 full_stripe_start,
+				       u64 full_stripe_len)
+{
+	struct btrfs_fs_info *fs_info = sctx->fs_info;
+	struct scrub_stripe *stripe;
+	int ret;
+
+	ret = should_cancel_scrub(sctx);
+	if (ret < 0)
+		return ret;
+
+	if (atomic_read(&fs_info->scrub_pause_req))
+		scrub_blocked_if_needed(fs_info);
+
+	spin_lock(&bg->lock);
+	if (test_bit(BLOCK_GROUP_FLAG_REMOVED, &bg->runtime_flags)) {
+		spin_unlock(&bg->lock);
+		return 0;
+	}
+	spin_unlock(&bg->lock);
+
+	/* The caller filling the last slot flushed them all. */
+	ASSERT(sctx->cur_stripe < SCRUB_TOTAL_STRIPES);
+
+	stripe = &sctx->stripes[sctx->cur_stripe];
+	scrub_reset_stripe(stripe);
+	ret = scrub_find_fill_first_stripe(bg, &sctx->extent_path,
+					   &sctx->csum_path, dev, physical, 1,
+					   logical, BTRFS_STRIPE_LEN, stripe);
+	if (ret < 0)
+		return ret;
+	if (ret > 0) {
+		/* No extent in this data stripe, and the path is released. */
+		ret = find_first_extent_item(btrfs_extent_root(fs_info, bg->start),
+					     &sctx->extent_path, full_stripe_start,
+					     full_stripe_len);
+		if (ret)
+			return ret < 0 ? ret : 0;
+		stripe->logical = logical;
+		stripe->physical = physical;
+		stripe->dev = dev;
+		stripe->bg = bg;
+		stripe->mirror_num = 1;
+		set_bit(SCRUB_STRIPE_FLAG_INITIALIZED, &stripe->state);
+	}
+	return queue_filled_stripe(sctx);
+}
+
 /*
  * Scrub one range which can only has simple mirror based profile.
  * (Including all range in SINGLE/DUP/RAID1/RAID1C*, and each stripe in
@@ -2523,8 +2605,15 @@ static noinline_for_stack int scrub_stripe(struct scrub_ctx *sctx,
 		 * We can reuse scrub_simple_mirror() here, as the repair part
 		 * is still based on @mirror_num.
 		 */
-		ret = scrub_simple_mirror(sctx, bg, logical, BTRFS_STRIPE_LEN,
-					  scrub_dev, physical, 1);
+		if (sctx->is_dev_replace)
+			ret = queue_raid56_replace_stripe(sctx, bg, scrub_dev,
+							  logical, physical,
+							  stripe_logical + chunk_logical,
+							  increment);
+		else
+			ret = scrub_simple_mirror(sctx, bg, logical,
+						  BTRFS_STRIPE_LEN, scrub_dev,
+						  physical, 1);
 		if (ret < 0)
 			goto out;
 next:

---
base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
change-id: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f

Best regards,
--  
Torstein Eide <torsteine+linux@gmail.com>

