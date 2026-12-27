Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356060;
	b=EByhiOVa/yfagz1LKF3GEIRZqcyqojg71u9mDnvykEKhtXJz99hougFmMOQeGx7dtCyl
	 JZNctNfnk5ZsUWOH8iqfCjA32T6cEVXO3ZpZWjMUsuDmFgt9iiBLY9Ir9kejBnVjF73eC
	 nq0U+Jo+wtw58xbVJZWKOw6CLWl2H+GPclq/sSnmi3HHKyx0wp+xcF+nJquLPIFUZw9dz
	 SHlfG3gyfXIuH8PZU8YwWLVhqV2EaKkj7JOjIDJwdlyW3G6DvCwiLE/S4/jiRfjR0Hntz
	 vgBY0ExMuU0UWcyEmfnH4GEyafMHYLbBkelOzPX8vNERcE7TTnZxNOAbNyFcnW929YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lxjimKuRHwaaXJyh7720SbpqFR0VwsJuFun/IL0A8Gc=;
	b=dP+xH7frhIjMJLVBmAOkHV75rA/eWJu6OLD3vOAULUVS+HIvOFpSY6oNnik7AmJeSqd+
	 1LIS8yixVEs/we6SSVV9zp/akPysMrcbSdY3nh35ZLeregRnnf/5KM9fw9cd2xEW4/Cca
	 ur+jlLcJYKFJnIGZTxxpEOoZG0FtAAX9vgYftv3hNts/X7+BW2e+U9OaCYV8hU86Rm10j
	 c1H79taV5R6/hIGi/boAyxx8z2SI7oqXya2Q4zeFZ/zFaWa5GvOugF16+6uDWENZUrfu4
	 hMMUYQbWmfwMnWHEcMskFY1bZvRyADfPjTiGqlcVq59Jvs6bkoBGHnXfQh+abbEkihw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/wewIoL";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3320D606A323
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 07:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3320D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/wewIoL
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so30587115e9.0
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 23:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798356058; x=1798960858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxjimKuRHwaaXJyh7720SbpqFR0VwsJuFun/IL0A8Gc=;
        b=u/wewIoLVTfBpdZkvjEiOIIb1/FZOwelgQQTtvsNR1aLG4EmvPypVjfPdN6WPbGJPg
         evSVGeWgTVltjN7bpYiQDjFsn5GGnvXHT7WDA7bdAYT3qvGcpsUtkBVXaEoSP3ULcjar
         1R7S6CeqUdL/NsS6mGaW4tAHfNr+dEY6qciwAcoRdC+hRsIqDaJymu2fcOTXh/keQhEN
         eFbQEEnlybAqXLTrNOgjGt9R4DoSZHyyWdhXKSr+dufHboIMaZpLGFMTpwRmL94aQ7Cb
         wQifEsgYIRfFC7iUC3iKTFPTfQmavg2FwTO4O+iVmoKy71Edcq0VAjGVVKDd/QHbYRBb
         sXcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798356058; x=1798960858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxjimKuRHwaaXJyh7720SbpqFR0VwsJuFun/IL0A8Gc=;
        b=g0t7YWxV1zfGiMqiWVW/8R50sMXKFJE3AeaBrKR7h9DjcYxSI4TCw+EVin9skILeQb
         HAZd7MWYA3cgRDfRuaUFNHQd9xRnmj0T0BUS2GhIN3aa/mXQIqc6L5aMs0Bq0P1pOBB0
         xycauN9mgmqpk1qCHQuExGgp2M6OAPWCupMY/RMma4OCsdFAs1Jd5JR84ntvVG6uyOoq
         XELyt2raHfuUXjb+krbgHLkMv+iZsXpwe6K2epoS6M0Q1Nl+WkrOizeCB9nXGDACwvYH
         4QMb1DJyLfExu/vk8GkjFs2RL/j4CW6UXjpvkq8GtAnGWI0D8TRfK3aLahFUZ0DlzwBs
         FNfg==
X-Gm-Message-State: AB4q+uHi/MRw1cbAhPBAxGtA290X3cxaYw+y4ZZAa/PBpS8iycykOzsA
	YFDK/76ZTj91f7RX2goJ+7+bOqPdSCtEHet2mMOJqMACpVmGsUFBHRKkMCwnAg==
X-Gm-Gg: AZFdTZeuZPrJ/Mo+NmwxgowC/iwZDAut2pAYLjmjljR8LCk5T+bnOkHkvX0fPoUGU2T
	tv5R+eDsIwCxGtGdZWv5h//adrUxWAR5PkUSCoFAim9zHO2xGvvWumxFeVhdZGN8GWJA/BgLOaG
	Qp2spMN3OcO3d3oR9CVNZJkXIOCQN7IvzYAueTO/iK+zLhHy2F+eWIG25tXdWWyNFRvqglawoyv
	aPu1FnuRdT/xPQReuCad6fsefCUQFQmimlR7Wns8/NLqNbq8g85ZkU21lJ7X8AJF9Tw+f6MZ1R0
	kkhCE3GRg8h4dvl6+IanppC4Gbf6CgtPknU5mOkI6gcqF15Mnnnb5t6GEv4oxe90g/Ajn5NOp4N
	Kh5xkpYZTt2/Jfqp3XonxVl0GGKsGAf2k5lJ7I+UOOkilxzDG7DfkuVgMnse1xoUzITVgpjAJ1k
	RzX0QSu7p0fYF8zxZsPBCYz+r0g7gRyygjNykLTKkhhpiTGqW4BtQOk6Z+klGJnUHbjRPbyDJri
	MRKTQ2q9DzlaDwo2PEjpwP4imEKVblHdMRlqt9CjfMleCv5Pd0uRdoye7qoJl27Kl1yr5V5AIVl
	CRkt/3eA/W4uSmtH6+i/UwhiCjNjqFMLzqVUsfyXihrvxC0cym/PlfuYNteYbWuOQAtMN9FnFKz
	zF7s988z8xOaKjhVXLjMdeHDQEsQ+hVeilluX+CJ3Aw==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr265376545e9.33.1798356058448;
        Sat, 26 Dec 2026 23:20:58 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm55703224f8f.53.2026.12.26.23.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:20:57 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH v2 3/3] btrfs: scrub: do not write P/Q in a read-only scrub
Date: Sun, 27 Dec 2026 08:20:52 +0100
Message-ID: <20261227072052.170154-4-caberliner@gmail.com>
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

finish_parity_scrub() writes the calculated P/Q whenever it does not match
the one on disk. It does not know if the scrub is read-only, so "btrfs
scrub start -r" writes to RAID56 devices, even if the filesystem is
mounted read-only.

This can be reproduced with a corrupted P stripe ($pdev is the device with
the P stripe of the file, $phys is the physical offset there):

  mkfs.btrfs -f -m raid1 -d raid5 $dev1 $dev2 $dev3
  mount $dev1 $mnt
  xfs_io -f -c "pwrite -S 0xaa 0 128K" $mnt/file
  umount $mnt
  xfs_io -c "pwrite -S 0xff $phys 64K" $pdev
  md5sum $pdev
  mount -o ro $dev1 $mnt
  btrfs scrub start -Br $mnt
  umount $mnt
  md5sum $pdev			# must be the same, but it is not

Fix it by passing the read-only flag to the parity scrub rbio. P/Q is still
read and compared, but no write is submitted. A mismatch is still not
reported, as before.

Dev-replace never uses a read-only scrub, so P/Q is still written to the
target device.

Fixes: 5a6ac9eacb49 ("Btrfs, raid56: support parity scrub on raid56")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/raid56.c | 11 ++++++++++-
 fs/btrfs/raid56.h |  3 ++-
 fs/btrfs/scrub.c  |  3 ++-
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
index eea490a38e0..d32731d2e43 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -36,6 +36,9 @@
  */
 #define RBIO_CACHE_READY_BIT	3
 
+/* Set for a read-only parity scrub, P/Q is checked but never written. */
+#define RBIO_READONLY_BIT	4
+
 #define RBIO_CACHE_SIZE 1024
 
 #define BTRFS_STRIPE_HASH_TABLE_BITS				11
@@ -2524,7 +2527,8 @@ static void rmw_rbio_work_locked(struct work_struct *work)
 struct btrfs_raid_bio *raid56_parity_alloc_scrub_rbio(struct bio *bio,
 				struct btrfs_io_context *bioc,
 				struct btrfs_device *scrub_dev,
-				unsigned long *dbitmap, int stripe_nsectors)
+				unsigned long *dbitmap, int stripe_nsectors,
+				bool readonly)
 {
 	struct btrfs_fs_info *fs_info = bioc->fs_info;
 	struct btrfs_raid_bio *rbio;
@@ -2540,6 +2544,8 @@ struct btrfs_raid_bio *raid56_parity_alloc_scrub_rbio(struct bio *bio,
 	 */
 	ASSERT(!bio->bi_iter.bi_size);
 	rbio->operation = BTRFS_RBIO_PARITY_SCRUB;
+	if (readonly)
+		set_bit(RBIO_READONLY_BIT, &rbio->flags);
 
 	/*
 	 * After mapping bioc with BTRFS_MAP_WRITE, parities have been sorted
@@ -2730,6 +2736,9 @@ static int finish_parity_scrub(struct btrfs_raid_bio *rbio)
 		q_paddr = INVALID_PADDR;
 	}
 
+	if (test_bit(RBIO_READONLY_BIT, &rbio->flags))
+		goto submit_write;
+
 	/*
 	 * time to start writing.  Make bios for everything from the
 	 * higher layers (the bio_list in our rbio) and our p/q.  Ignore
diff --git a/fs/btrfs/raid56.h b/fs/btrfs/raid56.h
index c86ffd65536..54dd3458187 100644
--- a/fs/btrfs/raid56.h
+++ b/fs/btrfs/raid56.h
@@ -275,7 +275,8 @@ void raid56_parity_write(struct bio *bio, struct btrfs_io_context *bioc);
 struct btrfs_raid_bio *raid56_parity_alloc_scrub_rbio(struct bio *bio,
 				struct btrfs_io_context *bioc,
 				struct btrfs_device *scrub_dev,
-				unsigned long *dbitmap, int stripe_nsectors);
+				unsigned long *dbitmap, int stripe_nsectors,
+				bool readonly);
 void raid56_parity_submit_scrub_rbio(struct btrfs_raid_bio *rbio);
 
 void raid56_parity_cache_data_folios(struct btrfs_raid_bio *rbio,
diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index d79cec700f9..e19e2b30780 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2183,7 +2183,8 @@ static int scrub_raid56_cached_parity(struct scrub_ctx *sctx,
 	/* For RAID56 write there must be an @bioc allocated. */
 	ASSERT(bioc);
 	rbio = raid56_parity_alloc_scrub_rbio(&bio, bioc, scrub_dev, extent_bitmap,
-				map->stripe_len >> fs_info->sectorsize_bits);
+				map->stripe_len >> fs_info->sectorsize_bits,
+				sctx->readonly);
 	btrfs_put_bioc(bioc);
 	if (!rbio) {
 		ret = -ENOMEM;
-- 
2.98.0

