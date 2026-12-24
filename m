Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106859;
	b=sU0mZxk5DL9BfLF1RyBj4eaAzWf0tF1CqtGtWAxFmgs6caFydP3y7IGtsXHd+RMJOVO9
	 obtbB+0h+BlO5cFHYtDYB8qcgrtmvBjcoDRnNkLvFioxScDw/tGb6yQ2YZ1m/F9OZrQdT
	 kEwxsXYkCX6JON3Zs2UR63aJ7l/sAzsKc//0fYDVovQNlHSM5WthyPmz6ATKQaCA1/xB+
	 ewUld8x8fAHstaU+7ax9FhJiyhQrW0CgJBP6J5GT3+koKzeMRxLesz/rNrn6RqbkNPElB
	 U54nnfXhF1lcGNjTwLWO99lpyjEBF55HRwCfQv92PGk7pTQ8k8PPnqHdT47hRVbS7ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QIvNJopQOlGEt8W7bvlGaYHVhRZgPa/cBfkolvDN4DA=;
	b=Lm/wt4xUe3uZFYyMsnqjQmyso+VWnT62KgwI15FL8pwbmTt7XjMICVNxoug5FyQwHYWf
	 DoaYBG7BT8h+CNLpq2GAjOfE+5O/Z4v/1dbKV78OWMb9lanxrELmBV6hzr0oVhZ9o6q3W
	 RK+qRKp1maXmkZMWXW2NyA3icjVRMWdUPA4yhK1Xr6u6aYKH0YCOXt3BICJjTTffS2ilw
	 wvQAW+aDAjH3Un74Q+d1sCWnEJUJW6CbghihNhbM4vA4eSEF1pFHKhejQKjEvhJDZB/Aw
	 9iTBkv7wP11pHQhDmOWzgb470mdaH7Xtc84WIMyTzyIGiXgBsklXHpZLZUGxADyVp+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emHPpm4Q;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A923606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 10:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A923606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emHPpm4Q
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so18730785e9.3
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 02:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106858; x=1798711658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIvNJopQOlGEt8W7bvlGaYHVhRZgPa/cBfkolvDN4DA=;
        b=emHPpm4Q3kA2dkCqih0ik7E4fqPWOiVh0EXhbOLV4VJHOufJ5FGSMx2aPPsbY1wsSH
         7liVe3xSnktNh2fAwiHSi+4NgXrreM1lsppvmUb0TDqhNDlZEMV5Br5R1sbYy3IARiPn
         Fy5/POOwZrq6Zv2i3UkkDBAusjaTJme97NGtzIgD6oxaQEi4Fq+3FqHBZC0VJPWbQWce
         NuSzqILrCwmcyrNMTjhoEPKGxQtX7fAKZFvXldMBSwwG3aexrX7U1guhH1vzHyYpOwvl
         mL4InSM1sb57VzN1pu+tQx9KZfyTv2DKspm5YwRWz+/99GmIkZPeUkK/WNCE0MHn0+4L
         Wjyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106858; x=1798711658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QIvNJopQOlGEt8W7bvlGaYHVhRZgPa/cBfkolvDN4DA=;
        b=sMDAtxhI2Dq1rIoCqhFTOg7MUoLWK4YW4MVo8477SC03cgO8XTT6hpY//ilELVDBaD
         mczwwBdxlSwxyz9vU78emYKVL8RRMtLYEZp+y5B/7Irndivs5UUa0+yfujUzQ1Gbir6D
         WAsxcmgokw6b/dO8hKIqUAG7v9KJM9YxYTJNDWX8bhiHYAcqG5NYkfoLhOCkojuqt813
         L3xrMAOkZ335NmtxuXZeYaudSEhqFLOz71PklIbomzPHl3c7c7rIZf4HwQgGiZbo9yzD
         Pz/xE6oDD5afKWvqvL2v18tjnzuoFdDHWkFYSl6nwGKJbiIe7sAuqIhWhTJ+C0OdDRqv
         9A1Q==
X-Gm-Message-State: AB4q+uGKYaVVwCG+gvY582mCBIZ138ZgnVLO520Lq01QI9gUz8QrbScN
	GSwfyVTGu62YgUW/Ps2QkX0Ddz+kVGDLn94vXpjAOFzqsfot4y6qMclNf3jHxU4W
X-Gm-Gg: AZFdTZf7qgFy94RGx8FPQgbZA3y/mR+kA/VI8Km09PVOEf4Uxph/dyFg2MOyloHzaC+
	b7BukTMxpDQ9Lm3nf5qunCyHi63P09kMA6pEiL+My3htKM+LOFTqwBUlvyyh5n5flk7dfS94XZ6
	Awb4dtgGoxRaySW8fgI7Z3jR5f/tHj6+47OZCNOuQqvXrF7ZHJ+mVEQEp9th22YuVQV2rjp70ve
	KOCNgs0JjT+9jaI6qbAe3OSmKq72Yi78j+471iNP/ipjjllpg6MJuBZwIOQNCx/iXVr3Ljn5Qjl
	S4rd82V0te9+aFiDvWqt57oVnGyDPmWHTcPKMxTekDn8tB1L+d+VsewB+K/dP8fYBgwyNe/jF1S
	vr1d8VufHI4gzwHcUUAXR7GA6DVp2l9F0ICvI0dURGhGdLXW+/PmKZ032LdcHCgnanGsKWZ4qiS
	sJWZpwU5B2WzfAqYTYGEclCwA78LQqhVKCJniG598UOzqBVOl+hjOIGJG4vFV85l79QDvLtiGqd
	Zb8pooOPGa48kw3q/7gxHJ9FHwJ5L2pvuBL2O/0/mRDvYPuOGD3qMuJzyv7HwQxaj5MFKyP5C0R
	rk6kd2CREBxd6Z0p5Sb1hTueCZU3eEDcc9DjJT6CqvTGJczmg/NG+w4JSzSUYB0MdOrCie0nGcS
	gQYi/z2PlFPkXvQGGQEHU0i8NTMOIr5tqSVPaKsAU0g==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr124691025e9.3.1798106857858;
        Thu, 24 Dec 2026 02:07:37 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm459496055e9.3.2026.12.24.02.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:07:37 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v3 1/4] btrfs: raid56: do not repair data reads in rmw_workers
Date: Thu, 24 Dec 2026 11:07:32 +0100
Message-ID: <20261224100735.564359-2-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224100735.564359-1-caberliner@gmail.com>
References: <20261224100735.564359-1-caberliner@gmail.com>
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

btrfs_raid56_end_io() runs in a worker of rmw_workers and calls
btrfs_check_read_bio() there. If the rebuilt data is bad, the repair code
submits a read of the next mirror, and btrfs_lookup_bio_sums() may have to
read a csum tree block for it.

If that tree block needs a rebuild too, the rebuild is queued to
rmw_workers. When all of these workers are waiting for such a tree block,
it never runs and the reads hang.

This can happen with raid6 data and raid5/6 metadata, as mirror 3 is tried
after the first rebuild. I can reproduce it with one device missing, bad
data on another one and the page cache dropped in a loop.

With raid5 data there is no other mirror left, but the last patch of this
series starts with a rebuild and would add that case.

Fix it by handing over the finished read to endio_workers, like
btrfs_simple_end_io() does for all other profiles.

Fixes: 7609afac6775 ("btrfs: handle checksum validation and repair at the storage layer")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/bio.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index c715c452ab9..456ece68ef7 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -396,18 +396,27 @@ static void btrfs_raid56_end_io(struct bio *bio)
 {
 	struct btrfs_io_context *bioc = bio->bi_private;
 	struct btrfs_bio *bbio = btrfs_bio(bio);
+	struct btrfs_fs_info *fs_info = bioc->fs_info;
 
 	/* RAID56 endio is always handled in workqueue. */
 	ASSERT(in_task());
 
-	btrfs_bio_counter_dec(bioc->fs_info);
+	btrfs_bio_counter_dec(fs_info);
 	bbio->mirror_num = bioc->mirror_num;
-	if (bio_op(bio) == REQ_OP_READ && is_data_inode(bbio->inode))
-		btrfs_check_read_bio(bbio, NULL);
-	else
-		btrfs_bio_end_io(bbio, bbio->bio.bi_status);
-
 	btrfs_put_bioc(bioc);
+
+	if (bio_op(bio) == REQ_OP_READ && is_data_inode(bbio->inode)) {
+		/*
+		 * We are in a worker of rmw_workers. A repair may have to read
+		 * metadata for the checksum lookup, and that may need a rebuild
+		 * by another of these workers. Do not wait for that here.
+		 */
+		bio->bi_private = NULL;
+		INIT_WORK(&bbio->end_io_work, simple_end_io_work);
+		queue_work(btrfs_end_io_wq(fs_info, bio), &bbio->end_io_work);
+		return;
+	}
+	btrfs_bio_end_io(bbio, bbio->bio.bi_status);
 }
 
 static void orig_write_end_io_work(struct work_struct *work)
-- 
2.98.0

