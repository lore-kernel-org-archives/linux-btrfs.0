Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056725;
	b=RjN1ic4cOxFK7evm+Y53YsV8DlZXKmD43NytHjWcA/duPrHUbqr1miIWcqcsX/OLfGhw
	 7kqcPJCs+rN7wPaD3L17dt2c0HSnjmxhlFPkJHd2o46yH94AEQxkGQEDErZxV2Yc+T6SI
	 Y/1V87IWbyWhDpvOngxRQzIzvFrraEo25DYkyx2UjaBbSrAe+orRVHLU7+jhDW0pl3Od8
	 ZHRzecLsh72q2gocCmlXt7O4zTs5/OTgTOIjUMhQ/tj+USIeVtZbMnlPwq/HZUrOL39ik
	 TwmjfgFVOEj4lffENW7JXe0z5mzTie8ZSrDx9BL8rneqH9s5rlOFDJKHghKLTzL6j1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lburpvl2msfM1/3MI+czfiv5kxqGbl7MlRv5vqIX7RU=;
	b=D3Nci5JRMELoMj/RDC1X8fdB8cURbsxaACQ1Lg46JBAT1MWSjDTT9W4PXuItj5v9XXOd
	 Mk2/xVRlJ94PCgk4yyU8ThggpXVyOdcC/EbllWJrjtDrAQZ1jByDsKePTcioJ3PqIVp3t
	 lYpjg4qx4ooZOEhWhmYkDIKh/Y3cq+pM1vtphsHxuM9jjt9tMAkv2Cird/+aypVG8hE8Q
	 ZTvv37TbuCm8bblXtZ/Zn0G4mhWSBhpkbUuLg0qvbnEt3A9Zgep3l9SjSEmrK7HTQqdLc
	 A+MQxbKmjwMv/SHBGMSG2X9tlrobszJCLv6iKea7rbEpPiPrlIQQqZZBxHKj8y9L+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFPKWDUo;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E046606A334
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 20:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E046606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFPKWDUo
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso18152565e9.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056724; x=1798661524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lburpvl2msfM1/3MI+czfiv5kxqGbl7MlRv5vqIX7RU=;
        b=IFPKWDUocc92mAblk/pOGbaxSfOlxV4TFexVHaK490JFK6N9FaKcScpC5HmM08oGCf
         lfwLJScXkd1/983CI1optdAyiWCSP6vGWv9B+eEZRt8lgz9bVzOQc/BUKG/ltgOgWkXz
         /ND+zrv9+ZNkPZ60o31f3CJ7Ru96Mh7jwVtQ7hiZtEImA5aN5Tu58mcK3eJ7RHjQTJIm
         C/XRfL8XLuoCEIOz7t86Xo+8/OlvlxiujIoNgk3NePvcFyKVs8EGWUfDjjYRdQnHCvxM
         97Hy1k/ycrmvqjsoehipV4L9els4+BNWlYqUW73bEZfcewilmB0kZTaER4VEig8Uocx9
         M9GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056724; x=1798661524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lburpvl2msfM1/3MI+czfiv5kxqGbl7MlRv5vqIX7RU=;
        b=ruhF0hV42VFAJea8c3LgHsre3WDEqGkJYlmXDGzuzj6mO78HbIBXH8wRrQBy34/f4k
         IV9U1LYWkO9Sbc/l5dFANcnd4qXY706Fxlpb+ikpisL7TKTbbM0VnhyndeMultgEhf8J
         fF/8xiJVbk53vKBA5uSo0pqSRYVsB7l6dAqroLPG5U+dWGgLTpw3q6x6QU4gWB+ibC3J
         2jACoVNWwZ0Eh6yeqZr2E42ec+DHp4RdjkbZ0Anty11svy0vwRxsm2gQz4ciXLe7nkUZ
         au4RehpiGsREN8f6FeH5Z1oxZN/4fca6vWvPdoXWHuPBdFODwMLsIIpw8ICqPqZdnF7X
         LwWQ==
X-Gm-Message-State: AB4q+uEqSEBaHEngEZxstRXwIPNbGQyJV4pbjSkzE0Y1IbaUO+SBnzat
	Cwz7V/nDmOqJxIrna2q0CNCQ9LLfq05lbBR33WprR+pPQafzLA1Y8I/xodHSJMqv
X-Gm-Gg: AZFdTZedzZAeCFf+uk24WIqMcWBLcT7tV/789yJB+b7Y6jx13bQNPMlCjTrKcXj1h/e
	vYrKwpWVCd0HmREXuNPUuBgZbIxtRB+DOQ/EYHk59pdkLdWU6RrBgDBfh2tLcivMdGgyoRx2qig
	C9+XNdcxqMM/1y5kbssiqI53qBmpMgh1fEbiHGrKujvAyaAlKMIONAgPYoEMDnstBCdhUhm2k4U
	piAf/WGlkK8wiGaQx5RtOEUNgFtJoLSqDYjQ/sXwFCmNf3QD2167jlSOw0BgG3r8E3fUhs1/kOZ
	+OYeZQkz6FHupivc08F06XluIXw6Jl4b805PUiQydjDP6/EyiS1ybpFCp2MCmbnx7k8RNeIcSiM
	TPY8CcCyPbREUiQElcfjPmAT/ylEArsCCmW7U6n+tiAKe7YRl1A5JZSSBu0x80+m7w/vVfn7l6G
	s6mORxeTgX19tnhblmXvHP/OfJAr4UZV/38ezc12ISfPSB/9F/d9vUboEF1i7z/dK/cZE06fW3p
	j3Umqn3WqjxDMOWpD7qSAuiOv2voFvwZoMh4Xs0prP37Qb1GCWBiNkjYJjODqnlX+Ggrr2Q6cMY
	a/fvKNoH4q6L4B6nxDpq85JjerJ18i8UmJ12OJaxgQdYeIEnrCZbz6AwLDrUrbFryTAz7UIlUZe
	Ou0u9onex6LNzfmjPrUTIYCmd5Fv6uZbPZkuaKAl13YdR0GIZBATpt/bsvGxzZeI=
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr117614575e9.4.1798056723734;
        Wed, 23 Dec 2026 12:12:03 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm14926520f8f.33.2026.12.23.12.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:12:03 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v2 1/3] btrfs: raid56: do not repair data reads in rmw_workers
Date: Wed, 23 Dec 2026 21:11:59 +0100
Message-ID: <20261223201201.1496716-2-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223201201.1496716-1-caberliner@gmail.com>
References: <20261223201201.1496716-1-caberliner@gmail.com>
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

