Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301857;
	b=ngwolGE6EkS113XxH94trOIrtdaEMZiqWkk6zvGeXPstFcDteG+d3Tgbaz5Qf60nwwGJ
	 afOnTtULwoomCp2xJIYRVdx1b3YLlEn8dKY5SsP3E9W96L8B27QbdgbpEq4WBv77BIBRS
	 K1j2FPecdxOs5TUBM2qSRJJERTTF7Hrh3CtH+MDQxtdqmaHctL0G89NeOo8IFZsWYvkko
	 qIvif7NYXHL8QXFqEFuVwbU1Fk1EXdfgscm5ZdV/sn1E15O7B9EFS9m356oZeQp47aY6c
	 Mxpfqx1ErMJu3+BUTsPtFcMDdbDPzCbrpRNAnXUt72LmfMuOyWBIs7QucyZzCcf5xQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0nKQxzI5XCwIKV8EOdSpYatReP0as7tn13uvN6GAsDo=;
	b=DKLlR/LxCw9BR7DBFHgj3erXv38c65YSeQoPlyJoYUYBuKvzMTZV2DslSOPQBDRr/g4t
	 3Q7g8e2eNhIUDc6LOER2l7T9UNKoqn8bH3/CAVkDwY0nQ7k9oP0i2o7Y5HqrczSR11a6A
	 QLiO0WZ94s0wJQVI8rnDj8W/ytHEzUFfMnyiPGuf+wZxWGcRuBpa1SVkMYz9xI00sIAhr
	 ZCbIUJK8xpW9vl+/sAZZ447p3gaMJF+rNgkRVA/QGYUsuhunypSEQK1L7kuBEoSUzDsN2
	 iSPCSDbNMXNfe76ZB8bAV1scW7/hi3CQL3/PX1mZGw9YC2yqArN1N7I24Z6rKd0ccZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQYTgdLH;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62813606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 16:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62813606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQYTgdLH
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f151f8c807so1618550f8f.3
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 08:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301856; x=1798906656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0nKQxzI5XCwIKV8EOdSpYatReP0as7tn13uvN6GAsDo=;
        b=jQYTgdLHKR5NG2L8bijdlgq7kp7LhDGKbNczRZYQ0PdloiVav6xaLyIB4pAYN9jPt9
         fxL69wRRw0t+3JJBq8Rl7PXxLK++R5hVJCo2CKbnpWFr0I0wXtBCFUq80LI+A9NXtZzX
         T7IBCtC/Xp1w5e2RJ8W3kzRleQAxw0WOhtmv+gKwmT7s6hXLIfAO6JW5k+pJlV+L2s3t
         2FXoEvdcs4NKJEhzyhMzph+7/zpwpnsFjOBcmUw6WHhbKNuk7JHORVFelzj5vjgyBnZ7
         Z8j8FZPR5fmNPYYgNUcc+sjTruIYL+Z6XCTGk+eymjVs5hZljZJTmQ/7UMUK8O0sW3j8
         3ftQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301856; x=1798906656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0nKQxzI5XCwIKV8EOdSpYatReP0as7tn13uvN6GAsDo=;
        b=cG1wZz826+ohWLOpMht4XwWSEdn8o16CMr94KdkUbnzzD/xqMN1HPHZlCKYtCY3zrM
         pkn/SFjB+9BmXTrOVEHdiZKUxIDqfYJdtbiHAcGba6W5Ic+CDPKumE+Wn/uaNb/6clxV
         OVto4I+Mz33JsKFtLrGgyvMCAubQ0M+2fDmnXwm2gX7p5uMj4JDeNlZyPxoaWGUqPYy2
         +pSKsxFCzoTRisJT66esRS6GuvU66ciolYolb+asQ64RvYi+4+y/TmOD+G5v1WO204mq
         g8mpHDruCg6YDkL522aRWk3CUorTh0zTILJm8dAMSvzT6x1dLCpoxE8+N/B56LvnwVz3
         fung==
X-Gm-Message-State: AB4q+uFDXhLjGEXF+TuY8P/b9IfAMXusIoeJth3ABxcda8KVXViDSs05
	Ho4eOEz2BtlJ58RbGEqd7SKgHYHlms5x37PgMJHNZUG1hQePHaIeThNr1qQg6Q==
X-Gm-Gg: AZFdTZegLTLJlol3Lmz0DrxLmwjgcqQoKrOP/rwcEasD77OUqIAEtPb7hW/z2KyfCbf
	hjqxTEmFcgGnicFaSEB6DpodLWqrE3kAsd8GReBCpomCqjzwaiDVb3aB4whwVPQ6OpJGPRr1dBz
	Ow6MzTnJualTDNyM8tmKjxKoFe6Hduqj0WY8DKQlKM+JSz6+XzO9Fp6QuNW3mRz6+tlm00tP1Gr
	pQUQhoQ/s9xGP29eBh5fkl50eiEBEcgzRX1bSLEHkNVQyKYQmgG0P5jXGeRML2EN9rFiR+1v+gj
	MvNuu1pO6yc7gnYn1BLTPKVvjc1l5A889ouwwg8jkAfPVZxDrg/89ng4OefpNOdKEwY4JcnnyiD
	0QeBjPmcLH7kFMj4VcCrFvtvQk2AHVEwd1n54mteSDeLnSEXxtQJljcBbNtqSNV/agmThTmz7BY
	3HEiis6lr7UnnlP/ewI3fDC9y9pDS9oaEXA4NF5yRjJMl7tZbOmQapLJIKjPz7100yBpLPx9n1v
	QPMo3LbdJJ/qYGqzZ7vGJU0PK8MHSNE0DW9NjGG79EGZqTzcgIzIGFQF6T/6IiivhLXTl+BCl/z
	hhjVO5Xs2YX8aFeHz1OTscF8nmj8ToHq34J0xio4A1btCAzZm0GhZje25s5WzNqjyALMb8Jh4XV
	6Q/4aDhgmOYxzQQkgEquuYTclW6lRcx7M3gVZikbVVg==
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id 5b1f17b1804b1-4bdcf8bea62mr234378095e9.32.1798301855510;
        Sat, 26 Dec 2026 08:17:35 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db35:e900:eab3:9fca:8314:a338])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm405258245e9.4.2026.12.26.08.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:17:35 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>
Subject: [PATCH 2/2] btrfs: scrub: keep checking P/Q after an unrepairable raid56 data sector
Date: Sat, 26 Dec 2026 17:17:32 +0100
Message-ID: <20261226161732.40677-3-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226161732.40677-1-caberliner@gmail.com>
References: <20261226161732.40677-1-caberliner@gmail.com>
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

If a data sector of a full stripe cannot be repaired, scrubbing P/Q of
this full stripe fails with -EIO. This also ends the scrub of the whole
device, so all P/Q stripes and data stripes behind it are not checked.
Bad P/Q sectors there are not repaired, and data is lost if another
device fails later.

Not touching P/Q is correct for the vertical stripe of the unrepairable
sector. It may still be needed to repair the data, e.g. after a missing
device is back. But the other vertical stripes are not affected.

Skip only the affected vertical stripes, like the scrub code did before
v6.4, and go on with the scrub. In such a full stripe this includes all
sectors which had an error in the initial read, even if repaired, as a
rebuild of data without a checksum cannot be verified. Data without a
checksum which can be read is still trusted, like in any other full stripe.

Still return -EIO at the end, so the scrub is not reported as finished. For
dev-replace abort as before, as the target device would miss P/Q sectors.

As the scrub now runs to the end, "btrfs scrub resume" does not check the
skipped sectors again and can report success. This needs a new scrub after
the data is repaired.

The message is now printed for every such data stripe, so rate limit it.

Fixes: 1009254bf22a ("btrfs: scrub: use scrub_stripe to implement RAID56 P/Q scrub")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/scrub.c | 41 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 54f2135b616..594311d6cda 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -166,6 +166,9 @@ struct scrub_stripe {
 	unsigned long bitmaps[BITS_TO_LONGS(scrub_bitmap_nr_last *
 					    (BTRFS_STRIPE_LEN / BTRFS_MIN_BLOCKSIZE))];
 
+	/* Sectors which failed the initial read, even if repaired later. */
+	unsigned long init_error_bitmap;
+
 	/*
 	 * For writeback (repair or replace) error reporting.
 	 * This one is protected by a spinlock, thus can not be packed into
@@ -200,6 +203,8 @@ struct scrub_ctx {
 	u64			throttle_sent;
 
 	bool			is_dev_replace;
+	/* Some P/Q sectors cannot be checked, see scrub_raid56_parity_stripe(). */
+	bool			parity_skipped;
 	u64			write_pointer;
 
 	struct mutex            wr_lock;
@@ -1205,6 +1210,7 @@ static void scrub_stripe_read_repair_worker(struct work_struct *work)
 	scrub_verify_one_stripe(stripe, scrub_bitmap_read_has_extent(stripe));
 	/* Save the initial failed bitmap for later repair and report usage. */
 	errors.init_error_bitmap = scrub_bitmap_read_error(stripe);
+	stripe->init_error_bitmap = errors.init_error_bitmap;
 	errors.nr_io_errors = scrub_bitmap_weight_io_error(stripe);
 	errors.nr_csum_errors = scrub_bitmap_weight_csum_error(stripe);
 	errors.nr_meta_errors = scrub_bitmap_weight_meta_error(stripe);
@@ -1809,6 +1815,7 @@ static void scrub_reset_stripe(struct scrub_stripe *stripe)
 	stripe->nr_meta_extents = 0;
 	stripe->nr_data_extents = 0;
 	stripe->state = 0;
+	stripe->init_error_bitmap = 0;
 	reinit_completion(&stripe->repair_done);
 
 	for (int i = 0; i < stripe->nr_sectors; i++) {
@@ -2203,6 +2210,8 @@ static int scrub_raid56_parity_stripe(struct scrub_ctx *sctx,
 	const u32 stripe_len = map->stripe_len;
 	const int data_stripes = nr_data_stripes(map);
 	unsigned long extent_bitmap = 0;
+	unsigned long skip_bitmap = 0;
+	bool unrepaired = false;
 	int ret;
 
 	ASSERT(sctx->raid56_data_stripes);
@@ -2290,10 +2299,11 @@ static int scrub_raid56_parity_stripe(struct scrub_ctx *sctx,
 
 	/*
 	 * Now all data stripes are properly verified. Check if we have any
-	 * unrepaired, if so abort immediately or we could further corrupt the
-	 * P/Q stripes.
+	 * unrepaired sectors.  P/Q of their vertical stripes must not be
+	 * touched, as it may still be needed to repair them, e.g. after a
+	 * missing device is back.  Other vertical stripes are not affected.
 	 *
-	 * During the loop, also populate extent_bitmap.
+	 * During the loop, also populate extent_bitmap and skip_bitmap.
 	 */
 	for (int i = 0; i < data_stripes; i++) {
 		unsigned long error;
@@ -2310,14 +2320,28 @@ static int scrub_raid56_parity_stripe(struct scrub_ctx *sctx,
 		 */
 		bitmap_and(&error, &error, &has_extent, stripe->nr_sectors);
 		if (unlikely(!bitmap_empty(&error, stripe->nr_sectors))) {
-			btrfs_err(fs_info,
+			btrfs_err_rl(fs_info,
 "scrub: unrepaired sectors detected, full stripe %llu data stripe %u errors %*pbl",
-				  full_stripe_start, i, stripe->nr_sectors,
-				  &error);
-			return -EIO;
+				     full_stripe_start, i, stripe->nr_sectors,
+				     &error);
+			/* The target device must get all P/Q sectors. */
+			if (sctx->is_dev_replace)
+				return -EIO;
+			unrepaired = true;
 		}
 		bitmap_or(&extent_bitmap, &extent_bitmap, &has_extent,
 			  stripe->nr_sectors);
+		/*
+		 * Also skip repaired sectors.  Without a checksum, nobody
+		 * knows if the rebuild was correct.
+		 */
+		skip_bitmap |= stripe->init_error_bitmap;
+	}
+	if (unlikely(unrepaired)) {
+		sctx->parity_skipped = true;
+		if (!bitmap_andnot(&extent_bitmap, &extent_bitmap, &skip_bitmap,
+				   stripe->nr_sectors))
+			return 0;
 	}
 
 	/* Now we can check and regenerate the P/Q stripe. */
@@ -3251,6 +3275,9 @@ int btrfs_scrub_dev(struct btrfs_fs_info *fs_info, u64 devid, u64 start,
 
 	if (!ret)
 		ret = scrub_enumerate_chunks(sctx, dev, start, end);
+	/* Everything else is done, but do not report a complete scrub. */
+	if (!ret && sctx->parity_skipped)
+		ret = -EIO;
 	memalloc_nofs_restore(nofs_flag);
 
 	atomic_dec(&fs_info->scrubs_running);
-- 
2.98.0

