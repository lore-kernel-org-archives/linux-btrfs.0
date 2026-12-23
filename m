Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056726;
	b=QzWwqj0YcCcaRMXAtsp6GQwjMbPCZ1+nlngbj6rt2mnMg5TJkYqS2n6XlBEkh8qyIkxN
	 gmTp4t9FLd9op9o6bGtOHfns1w4XxSlBZrd8UuTDPBHf8a8/dPCpXtnAHikd0QSHj/XKq
	 EotNgMr5ETvHiysTbM2DxkVqTptZbGo8u430VJitAViJUkZgOaXIlvITBwXrORlOcLI/M
	 aSyzNdzQ4yYGaiE+SGHiC2jP0rpUOqxzSNIcEMfNfC46+IJW/XEYfyyFUgZ7NXKcsY9Nr
	 CYNycarIdjp3g3X442z3SbTMSn6QJUPdFclATuEXg3AGX1iSLz2Yx28q9S4GDpvw4jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7+Bi9j6NaZN9ZcvOT7D0JEKTUxXLBwRIzj383pzy/xg=;
	b=0uJiwUYpOtCmzpJmyiI/JB1xkb31TLHW6ktrYvi6Ml4eGPFqtTsB3UmmqMQbklX5uZz7
	 gZ7NkkPz0dWBx3gg/SO2l0xqBZao7CKlWOjQ/tu1qufMNw7v1PjVRAuGbuf/fmbW2ybKw
	 NRpSwaIS3b77DDRy4cA4kHEvbi9ap73tcp9AOKCvSbBTNWwBC6E6VzUEHcce5g3UxB+cL
	 buYkRyQR/FwEt2LZUy1Ixnc5Z4Yhpvlr1AsR6PPYa6APIuLCHTR5sGnRuERQ0eg3Mju1M
	 rTDTdlGCj9thptfg2exbY1ZuH93o+AEuq1rRSVbCQcbOmm6o/RE/XbODyfE+l6lyWHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zrf5AJNi;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F237606A33C
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 20:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F237606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zrf5AJNi
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efb90d8790so1472341f8f.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056724; x=1798661524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+Bi9j6NaZN9ZcvOT7D0JEKTUxXLBwRIzj383pzy/xg=;
        b=Zrf5AJNiq1alHTR7aSTbgaPnob07T3eK24dnj1o/MPamHhdLZaGHIAduJyelW85Kkv
         D+26rhW1/yfi9VxFnkp+Qd8nsoPBoitaTTepq6auC/oD7Ad01v6qUPMGvLoRC/Op6B78
         XWju27E8zC6JfGtVnsrfozu5jExcPhKXLBUgbPtnOmFOWjeOzM8FYd/kbJxpo1TBB3TR
         xKK/VWdjFm5HKXLDvyUpoC4m3rssnQ6ZXPjGtzFhqH+kCOFsu6KQBVCRPuWfikQZCvmG
         JT7NW3mY31CAdpRWO8Ylq8Ev58Uyy4va2Yh3uW0lm7c7KzX6SyyMjvKDw8AvYLhr8nAQ
         z8hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056724; x=1798661524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+Bi9j6NaZN9ZcvOT7D0JEKTUxXLBwRIzj383pzy/xg=;
        b=eKlhXnWBEC+n1ZngKr/uuI2xw0DJm98pwzGw/rSzEnbyCgW0s2UEwQQ2xsh81bkGej
         A1sEGUMV8hn9xAUmJP/ntllpPGTuf/XLVt9RpS9u9oI5wVX6GfbkfPiKRzq3kJP+b7ls
         aWt7a3899NdrtG8+4Xhgiigdk8Kvf6PwMHzzH1WpKjC4XIojSGkRt+a9W/n9AbyK0iNM
         kUq/8AfajYvv8AswaWXpWQn/qIMiER9rwnX0QAFjcOIP8aJNK271hdCflStVRq3Yb2jZ
         ardYbdPuM/ZEsViNES46OT4rPOXc9QMCYwyv/INDaEimN/PAC2Z9A2fwMk9T4vyvLYuo
         VIGA==
X-Gm-Message-State: AB4q+uHD0P+jub8bNgQ+aS7pEbH6ORpIRWmewKcflI8qKmKiZFI+8ZZQ
	nh2DFpHfL6W2SjylmMY+jR20k+62tb0lGEWa2hZMpTI6WShQxasrAdUosDDrgkQL
X-Gm-Gg: AZFdTZdtG5Z0qbZV4jzIMaohcwOtaE3URu+Q14h+9sdyTh5K0HhDBBppE1EuuLhODo0
	Ih7VQlwZIbYczvHTqHsrL1K0OrZEEWLj72XQchBqiaOSjoeJFmBKQuNsrJ3pAlKQWXKVigls6aF
	YDoBg2vQJArsLsYfwEiplJf5ATn1xi74pdnT94pak2zaZdNCZOPIRB+rdaAQb4i/gWyVljcA/BY
	daXGSuD6qe+F8WqEHBf6Q+OJGjhyVMpq0l3bAN/Z8hXzUR7D6YddMAc6Xf2yd1BwWJ6wq5tLShY
	Si4+Ue1A/OFcC8VlxpYhqK6Lps0lBJlaSt4kk9bP9dH7Tr+z91I3epOsk/3Cqr38KF+uv6FSXH0
	lMFXLBvVo19N7Z/+2mLJc7C7zBRF5bUm5awGTwVJjgOOZtcZ6SY7AY8SHPBPiZX5EqySnZbIXHv
	KlSWUc3FyRdbxs1EmArI/IYh7JE1J32D51yA5SFLWE2NcETWumSF9CaypFQorN5nN0M3VPMB8CX
	B5ndBlcDFNoJi00so3968/md9QB4aB8/xrWpzLEB+qoPd8W/GjDUK7pAimZIUIqyLEc8Z7rBFvw
	itXj3kjTuubvsJEHQPbjB5lKcRWFz7PBRScUDe30Qcro7nXGcqTZvqBFg6lxr4bdRPkLkRg1/tB
	slwprToQbjNtLxNpuO313e72NyDWoL8k++2tpTahYKQ==
X-Received: by 2002:a5d:4851:0:b0:4ef:e4e8:3243 with SMTP id ffacd0b85a97d-4f00def1008mr8830048f8f.35.1798056724344;
        Wed, 23 Dec 2026 12:12:04 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm14926520f8f.33.2026.12.23.12.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:12:04 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v2 2/3] btrfs: raid56: only rebuild the vertical stripes covered by the read
Date: Wed, 23 Dec 2026 21:12:00 +0100
Message-ID: <20261223201201.1496716-3-caberliner@gmail.com>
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

If a raid5/6 data read fails, btrfs_check_read_bio() calls
repair_one_sector() for each block. Each of these single block reads runs
recover_rbio(), which always reads the full stripe from all remaining
devices, although only one vertical stripe is needed.

For one 64K data stripe with 4K blocks on a 3 device raid5 this means:

  before: 16 * (2 * 64K) = 2M
  after:  16 * (2 * 4K)  = 128K

So for a 400M file with one third of it on a missing device:

  before: 267M + 133M * 32 = 4533M
  after:  267M + 133M * 2  =  533M

The 64K are also read by one bio per device. If that bio fails because of
a single unreadable sector, rbio_update_error_bitmap() marks all vertical
stripes of that device as bad. So on raid5 with a missing device one
unreadable sector makes up to 64K unreadable, not just the block that can
not be rebuilt.

Fix it by only reading and rebuilding the vertical stripes set in
rbio->dbitmap, which rbio_add_bio() already sets for the range of the bio.

RMW does not change, it still recovers all vertical stripes.

Data without checksum can not be verified after the rebuild, just like
before. But if P/Q is stale, a read that so far got -EIO only because of
an unreadable sector in another vertical stripe now returns the wrongly
rebuilt block, the same as without that unreadable sector.

Suggested-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/raid56.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
index 60f270c3a33..bc7315ce13e 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -1987,10 +1987,11 @@ static int recover_vertical(struct btrfs_raid_bio *rbio, int sector_nr,
 	int ret = 0;
 
 	/*
-	 * Now we just use bitmap to mark the horizontal stripes in
-	 * which we have data when doing parity scrub.
+	 * For parity scrub the bitmap marks the vertical stripes in which we
+	 * have data.  For rebuilding a read it marks the ones covered by the
+	 * bio, the others were not read from disk.
 	 */
-	if (rbio->operation == BTRFS_RBIO_PARITY_SCRUB &&
+	if (rbio->operation != BTRFS_RBIO_WRITE &&
 	    !test_bit(sector_nr, &rbio->dbitmap))
 		return 0;
 
@@ -2088,12 +2089,12 @@ static void recover_rbio(struct btrfs_raid_bio *rbio)
 	index_rbio_pages(rbio);
 
 	/*
-	 * Read everything that hasn't failed. However this time we will
-	 * not trust any cached sector.
+	 * Read everything that hasn't failed in the vertical stripes covered
+	 * by the bio.  However this time we will not trust any cached sector.
 	 * As we may read out some stale data but higher layer is not reading
 	 * that stale part.
 	 *
-	 * So here we always re-read everything in recovery path.
+	 * So here we always re-read these vertical stripes in recovery path.
 	 */
 	for (total_sector_nr = 0; total_sector_nr < rbio->nr_sectors;
 	     total_sector_nr++) {
@@ -2101,6 +2102,10 @@ static void recover_rbio(struct btrfs_raid_bio *rbio)
 		int sectornr = total_sector_nr % rbio->stripe_nsectors;
 		phys_addr_t *paddrs;
 
+		/* Nobody is interested in this vertical stripe. */
+		if (!test_bit(sectornr, &rbio->dbitmap))
+			continue;
+
 		/*
 		 * Skip the range which has error.  It can be a range which is
 		 * marked error (for csum mismatch), or it can be a missing
-- 
2.98.0

