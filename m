Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218120;
	b=3quz9saiHVS1xq5/j1hPb+SKtMA7bpgdflhQ9xQGKwty2WRWXoa3noqfZiDLOg5ct2/L
	 36Sc5vQERFtuxXZhCsFgpOJSMw+5BfYtspxafDmKIqk8GHaeX/8vCGt9Bzv8YJ8L1T/IY
	 hbD9lVksWVEA6nx6BB08M/nKmOdHNO0GjFgc0jRCkX4iyJVHQoIYdV+sSoWeCueT8hvkq
	 nSpq3VKJKVGrHNDk/oj3Jo9fA08mDx3u6u09IgerlsccvumQc74L+N1Tmrvg/dggnRRC2
	 namU/0CWqMbRe+HOekVlQgef/XVSYHnTQPx9LW7+pgSN5z/mN0lcdpUj7jRsr4QuAdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+rsFmRCFJy23iENLe8aK1sUQhaff45LLNgOkMbAq3Q0=;
	b=wz7CIZJMxE6L7FIbpWE63+/P/dxML65Wn+rcXSGaYOUGj9ZvYT5RhZzXwTRF4b1/zzxx
	 Dry1r7bgb5AhXNc5/J7gaQhja5Ui7q2UZIcrDF0qhWFKZfFSFuZB6K53uu9+LOujl8wnQ
	 XSIAG5Cv1LVUSBmOeTjd4JGxdKZXZwpXsKF/A3NKK8Z7lT8H5MLkJWRzlk8ntNKFUGamZ
	 p2c1b0KtmOy2HSG0yTFAfHuhLVDf7X6sRRJS2lhG84POFHMK12DX2ZjiXF1imw0q1nPmB
	 mBHI4ajKtOgkjcWhNI1L/FXDigUq7e37vij1y2z9Cz97lpM9isXUWg8e5tuTXNho8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nJBk/yMn";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE30F606A333
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 17:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE30F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJBk/yMn
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so2844811f8f.3
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 09:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218118; x=1798822918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rsFmRCFJy23iENLe8aK1sUQhaff45LLNgOkMbAq3Q0=;
        b=nJBk/yMn++X6ANfE1bDu17LVDU1cHrtmPX5K//6SXnJ2f1B3lw5MRnqLq6xng67ptx
         i4UXkIgf13CrAP7SwMkmkMP4oMOuitBdEYni3XrT4e88UkS+GC9XNH0bPOoypuiJCDwM
         IMBfH4mYymn8dXvbJX8iq7fdhQNAepgEOgTrXfNkl+LmwOaLj5aYEt7KUjh/vhj1mC6M
         xuVR7TKcdrotzVhr0LglDwez3yhCdn386MWtP0ok2gJ3WT3PC1nYMxDswtfemLxWlmMm
         3NjNVcn3P1JoS+tbLZ7fosE6nWH7arQ9kN0xPow2QKULR0b6Y9LH+4af+pLSQVMPVCKP
         uOzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218118; x=1798822918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rsFmRCFJy23iENLe8aK1sUQhaff45LLNgOkMbAq3Q0=;
        b=2vRyk0WVJNpsdlESMT83p53RBlq6OJ2GyCmLbQD6P6i1Av9gEZCkuc2SNRubgKgk51
         szEUhMO8Rf/tnUTB/LfWFHQkbpx4xM5eqOCWUOtda/V0XPSVgd2LS13EghAvfoCORBkT
         XXnrzwyhqQfHG8NOr6/qB3zSjEl+Jr1OUNzKuFaL+3SCPyKXh1dVol5a9Yne/gKlKkQQ
         dA/8A70dbDrspktTTGdFFeYsVqDGMXtMaGAAbW47IM5ZvAYbQEXsn3t12hQVwQiT8Nv1
         KqmjllXSoFJ/JMYczajrDL63jdo4+PP65JwStIciqybU1DZ2l491OD00mKD+c6X7LCbB
         HTrw==
X-Gm-Message-State: AB4q+uFw2meYmi4VkFXXDbgL54wcNMtJhrVY2ca6Y1VqopXjWHvC/bQD
	tv0myrs6Hh1rBrrKmvfGdU5/xOVDdVcljhXmZkgUqA743dxpU1+NdbmFivPdSA==
X-Gm-Gg: AZFdTZfxtdg7QdorPbHbO6x38pYdEH3aMiSGOGe0UKZweW2nTQP6agSBKiSNhnsbq3g
	UUhMfIyfkiPSylSMDrLfFTmLNtfhJRPvWHPWAFBuEki2uBDW6YyPSbEEoE8jQIMVeqpP8rwNVz9
	gMInEUlbvJDMdyl3ThPkMr2mNsxnnblDCADlu2XIHA26axMaaDYWBf+g44zmJfQv5Vl4zQRFElA
	VxycDxpvFHfGsgghLeWt6i6gZwtDGa/1TZhDLza6md8TerTMmqBQBuHjOu+TqBjRnREQn7ROV0K
	fLhX3WJCbn93RwVTlslxJgQshks72AixivNroV7TZqoCmnnaO16Jjl4Jj7gnAaxpfNCuo70kZOX
	jpC/DORulogrKnhCEw5XLIXnzmxwZnsqjj9RrPsudmBpqn4aqpjrZeBfZBuEAy0uWX+/IHBG9fB
	WIF+cfcrO6D6si1eHnYmjkcdhcvpQDyihHMbVnR1kqlz3g9tHIsDkhWmdJFCsCOqXoAixUDZcqy
	FNxiHX5uR3srMwrz6/PAUd3/sBZ4r22p928QfgdffvC9dUc4InISbFMOsRM8adhlizz9N/nOzdi
	/f5gldMgZjtPYupdlUmeYFl3i3/l/ameuaxVOUbN2zNYlMRPoKZNkonHJ1p9RZB5Q10NCZ6uCZA
	/oe875cJ2YgiA4clGKjAV2QGKstcBavb+dnwVNGNCJw==
X-Received: by 2002:a05:6000:2409:b0:4f1:51d6:938f with SMTP id ffacd0b85a97d-4f151d6964amr7727881f8f.12.1798218117993;
        Fri, 25 Dec 2026 09:01:57 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db27:1200:9ca3:21a8:6f8d:2bec])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm44148695f8f.17.2026.12.25.09.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:01:57 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>
Subject: [PATCH 3/3] btrfs: scrub: do not write P/Q in a read-only scrub
Date: Fri, 25 Dec 2026 18:01:54 +0100
Message-ID: <20261225170154.784839-4-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225170154.784839-1-caberliner@gmail.com>
References: <20261225170154.784839-1-caberliner@gmail.com>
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
index 60f270c3a33..6b255e25737 100644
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
@@ -2517,7 +2520,8 @@ static void rmw_rbio_work_locked(struct work_struct *work)
 struct btrfs_raid_bio *raid56_parity_alloc_scrub_rbio(struct bio *bio,
 				struct btrfs_io_context *bioc,
 				struct btrfs_device *scrub_dev,
-				unsigned long *dbitmap, int stripe_nsectors)
+				unsigned long *dbitmap, int stripe_nsectors,
+				bool readonly)
 {
 	struct btrfs_fs_info *fs_info = bioc->fs_info;
 	struct btrfs_raid_bio *rbio;
@@ -2533,6 +2537,8 @@ struct btrfs_raid_bio *raid56_parity_alloc_scrub_rbio(struct bio *bio,
 	 */
 	ASSERT(!bio->bi_iter.bi_size);
 	rbio->operation = BTRFS_RBIO_PARITY_SCRUB;
+	if (readonly)
+		set_bit(RBIO_READONLY_BIT, &rbio->flags);
 
 	/*
 	 * After mapping bioc with BTRFS_MAP_WRITE, parities have been sorted
@@ -2723,6 +2729,9 @@ static int finish_parity_scrub(struct btrfs_raid_bio *rbio)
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
index e1b26b16fa1..ac4338d5251 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2235,7 +2235,8 @@ static int scrub_raid56_cached_parity(struct scrub_ctx *sctx,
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

