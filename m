Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356057;
	b=tkeqRf0AY//ivvguF99e8SlbAzB9H8LDa96C8NbaAsF8ZmoDcmB/F/fAZmY/VigWHfaT
	 iHIOlNM2wKDOyTNH/6q8YY+XfOM5nHAuJNaj+Tx3ZIHSellTKSItpJlegzhOE010QxsLF
	 8jATF46o4zkus4F9j2vjWKHpsxCvrLULdgltPnnB6dY3EIxPbARUqOcrh/k47Zjcy+hyj
	 zegw0jieLTMp3Uf3giGUVWAvvt529CSd9efaaZBWoRggecRUOqb8Twd3YVE7zfKKIvqTE
	 1jA0kXWlivQznGcM5TkXZn8tHWoTiH/WMwY1PkQm+ssNMmwgehTddGu4g8U9tRvD+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wdya/HI26NaRi6JvRHQ8GVuAH0P3AuvRXwlKqRTAJ/w=;
	b=zNiV2TX7WRlJNf+6GmSaSEtu2NLn0Yr0Gyc0R3mibktQ/Y3+qWBAXrODCg470gmbfAs5
	 EUozsZlYPCJKT7BxC+vMFNF/1lEnBpct4PM/dwc7U1/GPQnJh3COFo5n5Dl0TNfCujg2q
	 JA4nNnClRqMiuucNA4ypfgcqA6eN9QuBeXrwGxtaSqX+tz8+S0EEnY3YWSzPFRTyVTMfn
	 n+lbV8GQPxTwhnxRF/mSTiZBWmskLzvaKWwQs32bMoQ/ph/eM19IO1q5xKIjNQFCOYmpz
	 tI+p0Ok8/4KmyU+7ww50/EWcIShRVPWGeSSt1EkErfMtR1vOhhRuN3o5M8JCa+ir7rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7frgAoI;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35252606A323
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 07:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35252606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7frgAoI
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f151f8c807so1889231f8f.3
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 23:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798356055; x=1798960855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wdya/HI26NaRi6JvRHQ8GVuAH0P3AuvRXwlKqRTAJ/w=;
        b=c7frgAoIapq2dO/Mxzg5RVbGB5jF3HZNHx+ENijogShx/Ttg4lxXd6CUd4s+CeXH4m
         5mtOn0c0k/45WwgREQLloydDkuonTKwCNG3HDmWz1V92dGnfU3hFchmvIERZC5KQPEZe
         VR8kcAIEn41DHCqWZwVkM5wECIVjUhNk1PbLe8MUOcGX897ntHqscTF1N9akpuAgDSaD
         Fou9BxOiBNRm4AjT8X4cYEB4b61B5bMgteb0z1/zu2IjTlUQwz+ak3+VA+aWz2lW9lov
         Fbtt5tYitcwvpezd5CpLE+i/V58yruQ23tSs1ZOIB5/46pjG1i7eEi9KXEpCRUJFImnO
         51TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798356055; x=1798960855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wdya/HI26NaRi6JvRHQ8GVuAH0P3AuvRXwlKqRTAJ/w=;
        b=MEq3epGNvtqv7kUi2boihsIyyqH841tJm2YBXLX/BxYHNm7J1yB/vRJJ9dslq6WyJc
         PdjquwC1Aii712SUxCdde7+ixyTc5pkiuuDgjkDjGwZpK5Bj16jwqQWRRcaBnn34xwhb
         3We9k5Hm9StolrGj6pP/t9QCoMkh6NZLrXWngo462kUWM8BcxVsGtAu+MfzwZhsfu21d
         DlNR6iEw1AVhWcKnokc0EzslTk76q7bndzqbhL/wV8AHvBOvCfks3IsfUVXQj3PxgrEd
         3oGqgMAaZQZz9EW+n6fWT3OATevSCsDpB6LHbme2IagTpl7o3w3aozm7zy21XdnRLbUF
         Mb/A==
X-Gm-Message-State: AB4q+uH8eqy3fVXGO4D+UVdFYE98jnboZ3M7ODf+ka6RR94F2CtIawVC
	Go9K2ykrieEXW9+M/5SwS0HTHedzE7vbQxMyZMw5PfvfOBCoJ7NT5Iwus3/DKw==
X-Gm-Gg: AZFdTZf2maHlvdoWJzJkf0Hfo78sLDZF0NYuO+wYsQZnu9T5B/DeMhxe94UFI/pToen
	l/E6KUhQ0Sn2KuvHiu/1/pXHPap8e5cIvnzcCLLQWfO2QUeRi4Tl4+4EVqHL6XRypZgf0EEo7Ke
	1y7cUWT/dIoG45v3upthstntcP+rZjTShTVa+QLqghH9azwnUyWZZlLYA7UMUhDDbLaRVrH7jZN
	uCtiycawKuZXMskSLzUAWheaqpCe2Gxe6ppl1FB7ss6V9pNfoY5ZEPx7ucfqtOEWi2/vQjuO7QI
	FYYyhf+GBbA2Hb9phhQcGgABxkkAK6bJtZunJha3FpinEp6/PQtYoLHUC7UUOUDSQxKvtX2oQLf
	S38VlSjxk5gg5/dPETAPDp2VsqY36GiPRe1oc2QHhL8O3QSs3VQ3c8aExWYtbISto56rbs9lg8/
	YPi5Hu4jlB3gGVM7Kbyde+wvTKILL4TqYKmlRjyxmiEJkw7V+y+kTdlOQNaGYmzQYIRE/5+COSJ
	EqXzBK/ugqWSiRAKrRd5ytoIw/LmlJkGS/nHf5zBh1E6+EyaexGKCmWG3oIJTZFNcNx30wGWOnz
	Hjz9KrB1dGZVQbahmdy/7p6HSqrpM0IaZ3mS3PnB89ZYITkEMSIiZqT3QmXpx5cs9zDpXBllDlf
	XEsJcu7ss1tIn97MHrqO/t6VumS+VHZYOcIu19rKhEQ==
X-Received: by 2002:a05:6000:3103:b0:4f1:5205:1b8a with SMTP id ffacd0b85a97d-4f152051d4fmr14863117f8f.51.1798356055484;
        Sat, 26 Dec 2026 23:20:55 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm55703224f8f.53.2026.12.26.23.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:20:55 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH v2 1/3] btrfs: scrub: do not rebuild healthy data stripes for replace -r
Date: Sun, 27 Dec 2026 08:20:50 +0100
Message-ID: <20261227072052.170154-2-caberliner@gmail.com>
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

With "btrfs replace start -r", scrub_submit_initial_read() starts with the
next mirror to avoid the source device. It does this for every stripe,
without checking which device the stripe is on.

When a P/Q stripe is replaced, scrub_raid56_parity_stripe() also calls it
for the data stripes. These are all on other devices, and for RAID56 the
next mirror is a rebuild from P. If P is on the source device, -r makes
btrfs read the source device instead of avoiding it.

If that P is wrong, the rebuilt data is wrong too. For metadata and for
data with a checksum this is noticed, and the sectors are read again from
their own device. But sectors without an extent or without a checksum are
used as they are to calculate the new P, which is then wrong as well.

So data with a checksum is also affected, if other sectors of the same
vertical stripe are free. After the replace such data cannot be rebuilt if
another device fails.

Fix it by only trying the next mirror first if the stripe is on the source
device. Stripes on missing devices are handled as before.

The old P/Q itself is still read, but only to compare it.

This can be reproduced with an old device that returns garbage, which is
what -r is for ($dev1 to $dev5 are 1G each, the last full stripe of the
file has a free data stripe, and its P is on $dev2):

  mkfs.btrfs -f -d raid5 -m raid1c3 $dev1 $dev2 $dev3 $dev4
  mount $dev1 $mnt
  head -c 160M /dev/urandom > $mnt/file
  umount $mnt
  dd if=/dev/urandom of=$dev2 bs=1M seek=65 count=900 conv=notrunc
  mount $dev1 $mnt
  btrfs replace start -B -f -r 2 $dev5 $mnt
  md5sum $mnt/file		# good
  umount $mnt
  btrfs device scan --forget
  wipefs -a $dev4
  btrfs device scan
  mount -o degraded,ro $dev3 $mnt
  md5sum $mnt/file		# -EIO without this patch

Fixes: 1009254bf22a ("btrfs: scrub: use scrub_stripe to implement RAID56 P/Q scrub")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/scrub.c | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index a7aa41cc6fd..653054860cf 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -204,6 +204,8 @@ struct scrub_ctx {
 
 	struct mutex            wr_lock;
 	struct btrfs_device     *wr_tgtdev;
+	/* The source device of dev-replace, only compared, never dereferenced. */
+	const struct btrfs_device *replace_srcdev;
 
 	/*
 	 * statistics
@@ -503,6 +505,7 @@ static noinline_for_stack struct scrub_ctx *scrub_setup_ctx(
 	if (is_dev_replace) {
 		WARN_ON(!fs_info->dev_replace.tgtdev);
 		sctx->wr_tgtdev = fs_info->dev_replace.tgtdev;
+		sctx->replace_srcdev = fs_info->dev_replace.srcdev;
 	}
 
 	return sctx;
@@ -1904,6 +1907,27 @@ static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe)
 	}
 }
 
+/*
+ * For dev-replace, try the next mirror first if the device is missing, or if
+ * it is the source device and the user asks to avoid it.
+ */
+static bool scrub_should_avoid_dev(const struct scrub_ctx *sctx,
+				   const struct btrfs_device *dev)
+{
+	if (!sctx->is_dev_replace)
+		return false;
+	if (!dev->bdev)
+		return true;
+	/*
+	 * When replacing a P/Q stripe, the data stripes are on other devices.
+	 * Their next mirror is a rebuild, which can read from the source device.
+	 */
+	if (dev != sctx->replace_srcdev)
+		return false;
+	return sctx->fs_info->dev_replace.cont_reading_from_srcdev_mode ==
+	       BTRFS_DEV_REPLACE_ITEM_CONT_READING_FROM_SRCDEV_MODE_AVOID;
+}
+
 static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 				      struct scrub_stripe *stripe)
 {
@@ -1928,14 +1952,7 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 		scrub_bio_add_sector(bbio, stripe, cur);
 	scrub_stripe_get_io(stripe);
 
-	/*
-	 * For dev-replace, either user asks to avoid the source dev, or
-	 * the device is missing, we try the next mirror instead.
-	 */
-	if (sctx->is_dev_replace &&
-	    (fs_info->dev_replace.cont_reading_from_srcdev_mode ==
-	     BTRFS_DEV_REPLACE_ITEM_CONT_READING_FROM_SRCDEV_MODE_AVOID ||
-	     !stripe->dev->bdev)) {
+	if (scrub_should_avoid_dev(sctx, stripe->dev)) {
 		int num_copies = btrfs_num_copies(fs_info, stripe->bg->start,
 						  stripe->bg->length);
 
-- 
2.98.0

