Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390153;
	b=mJytuAvDjcxHbTH8r82BmFo0soYWQ8rjH8WhVjDOw+YtoShEOwY3hbzlSBexC/KacUlm
	 k/HcOL8L7pYvAVhrRlvHTMfEdSp9d8oCnmHcb5X0QuasLOOBM4D7YD1JFegbw8xa6N2/2
	 t+0ZJzOre/Nu+FEIo69Z+qRtbmJCtb022o3+Ujee1J7zPG9jZtosmrjEOgGYwG8Wpy8dO
	 r1FXUX/IzZiAkIWsU+y/x0qIgfBIj7l8Bib9j6vj/VZfXsABUkL9P1zefM8sTW3cghkSt
	 GJwcGXES6DTwz86OKFSHipzdm1TI1PzUqdyru+F/XTz/LyiOexA0GkiAnbUxSLt3ZSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5VZoDTNAtgumNP2SkPN6NPjt17iPqCZHIPykJ8McYmY=;
	b=KNGkzDv8AboHeWzFK84Umkq/2vYv9RU9aZA0O94b8jFwU0EXEunjKMYM7qeWzJZInGxF
	 ESFm6//JP4Fj/NXv46ltmq+2a4i1KcpaKe9I8kegmx44CWKlFfN87TSDuJcf3saRGaQxy
	 OBKRL6A4YwSzy2mXh+6IRn8LjhDyw11ifKQQcbyHhhu/tAJ1G+4eEUUAz0bu0MSKg1Gzu
	 TKU02ZkZ8E1mFw/oItdV6qaZIuUGgRNgGDsjzKCe//H/lAADfa3NNGzhBmi4l/6K6Wcbw
	 1GrzQ6mxxYjkxn0P0n2nBlpgKt6FSSZPzzG95qSTTFJkie+6bQX7mZirDF7dyUbtGdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZBwnIeD;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06D0606A31F
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 16:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C06D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZBwnIeD
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55ca0025c1so729190966b.0
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390151; x=1798994951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5VZoDTNAtgumNP2SkPN6NPjt17iPqCZHIPykJ8McYmY=;
        b=tZBwnIeDndn8oy3VEkMDMLCK8ETQHl2xTYe9o95FQCT+lGXu0yfW7YL4lANBU4VILy
         UDeidRNvgDtipJ3rNlwavyHZ3savVyhk4Y+WQOcBj7+NjPH9rcWEaBXVRoF/W4sCHP0V
         Hihk+SVf48Iw03Yhcm9/rtOIfQCgB8XUhAtq0OezKajUoiudysvJPQ4b3TNJZkBHtuq8
         e1dZonh0r7lbep4i7ZInnxfttHufBPufe3onR0YM35fxKVD7baq+82T/140WA6cFRSaa
         CCdLp+x4OiCwQJbniYfJVhVxEHbbG5lOOaaKFl8CZmdyviXJQqA1auM82wCVgCJ9qiuX
         OZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390151; x=1798994951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VZoDTNAtgumNP2SkPN6NPjt17iPqCZHIPykJ8McYmY=;
        b=Bvi3KBvnF6dy90a2Kg3B0hpKAN8lE9fZlHDkqzwShmst3J52FtIB5vgpL2nWgJiwDm
         5MxhVwhvOnQ7ziWEsfYAsJX8nq1YGfosQka+kf4WHCnmXTTjc520RvbSzaqwkcYjZZLd
         E9w+Bar5sW80ZJAJ6F3b0hxjFp4M60Cn0YSIkSpI02FsjragfLGu4JJC8hAaI0J2/NXR
         gDna09ckWfzY6jMIQgt247CpU1PnHfTaBkbyHk6FN2PwHBgialypozRCRaUigBY1TZNL
         7ZuCh3uRDmXbb0aZ3L4O5sqZU8Ic3/j1fmanFALqOz7FTgnXP3sdoE/tn0egfQTj+9xr
         6nPQ==
X-Forwarded-Encrypted: i=1; AL+hErGMohuRujFjBubleEb/TxTMTuzsvSIOBwQXbTg7oFS0JtLfVLyFywjpsw8rhE7JiulmH0RZaqCY/mADPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKC/c1BI7UkHPCMi/MBkZEO8yf4p/RwYZIwUX4L/EjiFCmwaks
	Hc/zX7NaTAAriaXBjQqu8u82veyuWGfwDq9KcqbgiDm2T4/eWmaBy9r7
X-Gm-Gg: AZFdTZcHfD0/kimaGZRxB2eFbzzniYppJiySsQtWVLp6qeM+blGLO0mxZk7aCr3MSpi
	y+rVmlxh9OVRavMpD3YSbZK6Mmonx55ro0neFHL0BcHuzCJjL28VsK8SsnH56E+1qwiqlEGPYWw
	cIyre0qELTFpnu2A4AvVrFELF2B7pt1WSpQfhfSlgs53HLk7foFQa7NRpLQ0yueWUS2DzpzxS+g
	ujwSP3xoPrZ6/DyWHq24riho/pd4zjZXP9PjM4pnAZkjOJw/Nhn0iVC0KIqgNrTXF/kHLSRZJJd
	fgtxVI4nZHBQRn1lBUdo3zKavgD/xixn4xYVOyhyqdE4FxM9ytSAnrbrKd9ta37G0ClUmhC2uZ6
	TSKZt3BFrOejz7P6izyQN/xsZhbfgGRfowhhExVmxRXPFJJvvj5Nux9qhE1r2xciKhMveWfuYgc
	WL7kWUZHVAjyiraUYCoJBIDoa4mX3lntkh27sm/PWeJgp5TMfaUrjIAW/6xZaGuuNm9JM3cp62v
	iWHCCnTUjBCZ2yoPkqQdQGphx0B8IW2I0AFKRsiWJkPfRcDU14Q1iBwszV9RuAOwYrylVTRnqb8
	udnYsnAnnyMnnp4APl1t2aUaueBHwZ/wTG3Vk/8AkMq4n2rUOi7DgeQEJf9vzLBp/TQUBV4vvXq
	AshMW
X-Received: by 2002:a17:906:7305:b0:c59:9aac:5a01 with SMTP id a640c23a62f3a-c59ea5e325cmr1196729766b.6.1798390150973;
        Sun, 27 Dec 2026 08:49:10 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:ead0:13d8:8ba9:8075])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm708071366b.58.2026.12.27.08.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:49:09 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Sun, 27 Dec 2026 17:48:44 +0100
Subject: [PATCH v4 5/7] btrfs: scrub: split raid56 data stripes from the
 simple mirror path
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
Message-Id: <20261227-btrfs-raid56-replace-parity-v4-5-223b14e5e1eb@gmail.com>
References: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
In-Reply-To: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798390134; l=4327;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=+r6j/VLwGBdzxOxc+euM/8sfCPmlLdBdZITn4/D5WSA=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QPGQPDPQv1Uw/n+Wg00Zxf//R9++4a4joDT5JCWKUUMP57o9TFOP7FAEKulInAEG+zU3e2E+NkV
 CEnHLk8QzfgI=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Refactor the scrub of RAID56 data stripes, to split it from the path of the
mirror and stripe profiles. Dev-replace needs to handle them differently:
P/Q cover all data stripes of a full stripe, so it also has to copy data
stripes without an extent. The other profiles do not need that.

Add scrub_raid56_data_stripe() for this, in place of scrub_simple_mirror().
Both paths need the end of queue_scrub_stripe(), so move it to a helper.

This prepares for the copy of these stripes. No functional change.

Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/scrub.c | 83 ++++++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 60 insertions(+), 23 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 2ac999274c80..1fe037ada60f 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2075,6 +2075,23 @@ static void raid56_scrub_wait_endio(struct bio *bio)
 	complete(bio->bi_private);
 }
 
+static int finish_queue_scrub_stripe(struct scrub_ctx *sctx)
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
@@ -2101,19 +2118,7 @@ static int queue_scrub_stripe(struct scrub_ctx *sctx, struct btrfs_block_group *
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
+	return finish_queue_scrub_stripe(sctx);
 }
 
 /*
@@ -2342,6 +2347,46 @@ static int scrub_raid56_parity_stripe(struct scrub_ctx *sctx,
 					  &extent_bitmap);
 }
 
+static int scrub_raid56_data_stripe(struct scrub_ctx *sctx,
+				    struct btrfs_device *scrub_dev,
+				    struct btrfs_block_group *bg,
+				    struct btrfs_chunk_map *map,
+				    u64 logical, u64 physical)
+{
+	struct btrfs_fs_info *fs_info = sctx->fs_info;
+	struct scrub_stripe *stripe;
+	int ret;
+
+	cond_resched();
+
+	ret = should_cancel_scrub(sctx);
+	if (ret < 0)
+		return ret;
+
+	if (atomic_read(&fs_info->scrub_pause_req))
+		scrub_blocked_if_needed(sctx);
+
+	spin_lock(&bg->lock);
+	if (test_bit(BLOCK_GROUP_FLAG_REMOVED, &bg->runtime_flags)) {
+		spin_unlock(&bg->lock);
+		return 0;
+	}
+	spin_unlock(&bg->lock);
+
+	ASSERT(sctx->cur_stripe < SCRUB_TOTAL_STRIPES);
+	stripe = &sctx->stripes[sctx->cur_stripe];
+	scrub_reset_stripe(stripe);
+	ret = scrub_find_fill_first_stripe(bg, &sctx->extent_path, &sctx->csum_path,
+					   scrub_dev, physical, 1, logical,
+					   map->stripe_len, stripe);
+	if (ret < 0)
+		return ret;
+	if (ret > 0)
+		return 0;
+
+	return finish_queue_scrub_stripe(sctx);
+}
+
 /*
  * Scrub one range which can only has simple mirror based profile.
  * (Including all range in SINGLE/DUP/RAID1/RAID1C*, and each stripe in
@@ -2612,16 +2657,8 @@ static noinline_for_stack int scrub_stripe(struct scrub_ctx *sctx,
 			goto next;
 		}
 
-		/*
-		 * Now we're at a data stripe, scrub each extents in the range.
-		 *
-		 * At this stage, if we ignore the repair part, inside each data
-		 * stripe it is no different than SINGLE profile.
-		 * We can reuse scrub_simple_mirror() here, as the repair part
-		 * is still based on @mirror_num.
-		 */
-		ret = scrub_simple_mirror(sctx, bg, logical, stripe_len,
-					  stripe_len, scrub_dev, physical, 1);
+		ret = scrub_raid56_data_stripe(sctx, scrub_dev, bg, map, logical,
+					       physical);
 		if (ret < 0)
 			goto out;
 next:

-- 
2.53.0

