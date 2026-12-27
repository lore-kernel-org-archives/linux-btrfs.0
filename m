Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356059;
	b=YHQ2jfcuyyK+Eo820CN3FUXBaYpG20+nXJoDusCSBPsBZ2y19XdEqcnUYt8SqFCdu8pg
	 2/kjmuxIuFfir70b2XuY8ErxoJ7s18klgHtlbXS9zGDWQtTdKhQb8douPMaj/dqQvWaOy
	 YkfSaUOuf34bacmnt0DHjBQe8/1CtMGElRX8fzjCcIkyauHrCyM6TAa11qy6ZvWwJUOiX
	 gEPLXhtpYjdq4DxxRbaqRjA0Hr4l8lJ4kF0eTOd+lTj06moQ1g7xPMckXl8fbeuq1aTK4
	 lJiV8aW+GQb07LixY8uTqqXyJRZFbieJKPdVD/QwYYJfg2w2bSV5b5haQdiHJYYBKzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S6h1bWWkXYCSk72cPaoNyh3ZZaB7nWUib9Thns3Gg74=;
	b=wLiUCJiQtHHVq0YdhENaS32S8UnLPfXi3d/t6/zx7h8pAAaIMKzZSxSuMmIcE0CakPsv
	 39SoyMrL9IZvlsXxlnAGOqesHNtDvUR2ISB4/e9LZLM1gjuMVr1w/XfNvmvP+V+ctBVWp
	 zzF7M49EhHGAPxxyKJPTtxzwb6+8u1g3Iof0tLNMGCfDJONvKkrIwAw05Yutow4NGLFsr
	 Dv1T46xxoNQdhjhXaQAk0FOV89dwkDWFUX6AA8zMhgxg2cFl7k9VUvTKD5zAADa8jOtJY
	 7QVOazAlZRZUtsEJUkv3zdTgHHe4b5O6AkeUWm44qpiyvSKv5VjubjpYpTEHfwoW4Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7ih9GmJ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F8E606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 07:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7ih9GmJ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so40889315e9.2
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 23:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798356058; x=1798960858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6h1bWWkXYCSk72cPaoNyh3ZZaB7nWUib9Thns3Gg74=;
        b=a7ih9GmJl5V3a+jPXROkcpn81mc7wdYEQ/jsu5ek7XJFuL76YEgMCJJZNyBlY+4KyV
         oCFiQGYdLLZCFxu9KtdaoaqS+XMvC6IPNekhUegCpZdDsetPEYCwN9obWh0NOvC6Kp9Q
         mtvTtnVFtcSTRySi5OuAsGbOC6yeqfPeatjAlcjxxL5wd6zoyQ/1a+TnBjgu+3GbN06C
         vzoY5pzzNL9TvNj6dRDVPzXzGYUdwgDDtaKWxqYaetoLUWX4VNM/lsA3Ks8SYscOdGQ4
         6Fl9ZmoPErCm5g9GChTe8zQcMQ0UYw2V+bZeDyY+ibDMAYMlq4+O+HEsKyE16ULOf4Eg
         n3ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798356058; x=1798960858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S6h1bWWkXYCSk72cPaoNyh3ZZaB7nWUib9Thns3Gg74=;
        b=0CM1XqZQxIFCjA3rxo7E4IRjZMGlcow8ahgje1iEUBtSSNQgdBp9AuxQN/hRnW2jMi
         xokgPSMvRihAySYTbPr8k4Fuhmjp3+PRM082Z6dplnmyWUqstKKsNFEXPso2pmR7l7Fy
         ck/FJ28XEfYim3TcLgMF0yUY5dfL0SIUOm6WdbkC+RBz03D/eyaHkfIIYkFUGT9FGeOh
         bhFfX/2FoFzMlo/VCmMzW8iFQCn072i6BgUglzHud3WlhZ9EvtuujCCKao55WLSjbLDn
         am+YzE8ZG3LTsjPSbJjNjcvAAvz8VP51l4HPbK3xynnB3hT3H7VQNHdvHYEDry6VG+xU
         8YYQ==
X-Gm-Message-State: AB4q+uHJju9iwNruAZ+06EJ/FcFPpjQQyMoOheTfbn1OO8M1tUpWCEeD
	LvVKjT3BRHkwCJco9h0XmYWIOsxiTyDGHjzNtSRf0H6FdJ/vuUE2eHjh/Sg7vQ==
X-Gm-Gg: AZFdTZcEaZ1OAuVn4OPnXJ9Vku7jmPcr2u0V1AFssx3l5Hvsws5NNic20LRzC+yJggU
	et31EC05XWff50s2nHOw7x+NHSwjMf4gLIt6Fh3HpZxsKSpVS72JzLMZ5u1dIqm8NIWQVT1FYda
	hMH45KPrpRIRS+cGPuXvDzoLLmrBTA611CpA1kNn8Sb4d27oZ75Za3WSwxnAzGH5fLWi0PcyI0k
	QfQ+z6+W3hg1PUENzBnRX6tTYtzbVqGPGxvC//MrO62U3o5nU/GQopxDHdzAVQXSq/WU+dWNyZj
	hit9NnkTH+RZAag3KlTf4fjRpyXtB7AMiizLDPjW9ucP8RrK40LO3Hsa44WJVjMlt8tS3X2cpeN
	wX1zU3h4BGIWl68ugDm/xrdJChB0Exg10GfKDPprtdLQnugqBm+tavaOTiNTIEDopWkv0hgLpoU
	BkDE0hRSC2yO/M0+KEV6WpKYcnAZmiDOaM42tU986v/u6kXznB0QsEYX9AE0uKkWYWrkxukjAWw
	U/zyn3jcx1d7PkAECOGn71YHZu/+KhFklN+T0s1NApYASoZL7WARBdD9dp94V9Mt3S/kWfrofOb
	czl5fpHH2aDrka1ifxHzVH9g/TzdNj7CM90/4vSarKFDZFqlDwVGAHtFXb3RjfyXlfgM2weVlNC
	pyGPTLjv0fgGIh2YYpD5C/cO7s5o+fmhCF7L+0GjiPA==
X-Received: by 2002:a05:600c:3ba3:b0:4bd:af3c:990e with SMTP id 5b1f17b1804b1-4bdcf85ebc3mr265414685e9.4.1798356057432;
        Sat, 26 Dec 2026 23:20:57 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm55703224f8f.53.2026.12.26.23.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:20:56 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH v2 2/3] btrfs: scrub: avoid the source device for replace -r with the stripe tree
Date: Sun, 27 Dec 2026 08:20:51 +0100
Message-ID: <20261227072052.170154-3-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227072052.170154-1-caberliner@gmail.com>
References: <20261227072052.170154-1-caberliner@gmail.com>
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

"btrfs replace start -r" should only read from the source device if there
is no other good copy. scrub_submit_initial_read() does this by starting
with the next mirror, but block groups using the raid stripe tree return
before that. scrub_submit_extent_sector_read() then always reads from the
source device.

For data without a checksum nobody notices if the source device returns
garbage. It is copied to the target device, although the other mirror is
good. Data with a checksum is read again from the other mirror.

Fix it by choosing the mirror before checking for the stripe tree, and
passing it to scrub_submit_extent_sector_read(). If the source device is
missing, this also avoids a failed read for each stripe.

As without the stripe tree, errors on the other mirror are now counted for
the source device, and that mirror is not repaired. If the other mirror is
missing, the source device is read sector by sector, which is slower.

Fixes: 9acaa64187f9 ("btrfs: scrub: implement raid stripe tree support")
Reported-by: Umer Saleem <umer.saleem.lke@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/53e2c2dedb3db2a8dd4f4e2d05cd5976@gmail.com/
Tested-by: Umer Saleem <umer.saleem.lke@gmail.com>
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/scrub.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 653054860cf..d79cec700f9 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1828,14 +1828,13 @@ static u32 stripe_length(const struct scrub_stripe *stripe)
 		   stripe->bg->start + stripe->bg->length - stripe->logical);
 }
 
-static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe)
+static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe, int mirror)
 {
 	struct btrfs_fs_info *fs_info = stripe->bg->fs_info;
 	struct btrfs_bio *bbio = NULL;
 	unsigned int nr_sectors = stripe_length(stripe) >> fs_info->sectorsize_bits;
 	const unsigned long has_extent = scrub_bitmap_read_has_extent(stripe);
 	u64 stripe_len = stripe->stripe_len;
-	int mirror = stripe->mirror_num;
 	int i;
 
 	/* The extra ref is dropped after all bios are submitted. */
@@ -1940,8 +1939,15 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 	ASSERT(stripe->mirror_num > 0);
 	ASSERT(test_bit(SCRUB_STRIPE_FLAG_INITIALIZED, &stripe->state));
 
+	if (scrub_should_avoid_dev(sctx, stripe->dev)) {
+		int num_copies = btrfs_num_copies(fs_info, stripe->bg->start,
+						  stripe->bg->length);
+
+		mirror = calc_next_mirror(mirror, num_copies);
+	}
+
 	if (btrfs_need_stripe_tree_update(fs_info, stripe->bg->flags)) {
-		scrub_submit_extent_sector_read(stripe);
+		scrub_submit_extent_sector_read(stripe, mirror);
 		return;
 	}
 
@@ -1951,13 +1957,6 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 	for (unsigned int cur = 0; cur < nr_sectors; cur++)
 		scrub_bio_add_sector(bbio, stripe, cur);
 	scrub_stripe_get_io(stripe);
-
-	if (scrub_should_avoid_dev(sctx, stripe->dev)) {
-		int num_copies = btrfs_num_copies(fs_info, stripe->bg->start,
-						  stripe->bg->length);
-
-		mirror = calc_next_mirror(mirror, num_copies);
-	}
 	btrfs_submit_bbio(bbio, mirror);
 }
 
-- 
2.98.0

