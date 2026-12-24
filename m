Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106860;
	b=bezOVLcH9qHntBrYJ+xT1X8cWyutCoJUZMKLDleG10o4cqeO17Cpfiw3NCKz8Rja/AJ4
	 34P9+R/RWhu1d1wi6yjcH7ONfn0Xyl6QRNYR3dGbMzBdwWeivME6uhR/hbdh2FwSFNoxb
	 PMKEcm9kjUIpOTrxMQvYuiRib6/ZqkmhF24PqLKRonFev8GVtF/tSFO3Wa513+FPNa6EV
	 ZniQ/46DMG31KKAydUVYmvAGAi5SA/zVlXVf9zoRsP9Hd+K74kxf//yVpnYxYJA22975o
	 n1hWy2BepR4agHvYYmRBFpcny1hGlxJ42/8pK4Xtr0K5dsymOK6zcCXc3CWnT61ijAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hrG8ANtvHCGxt1iEjG8aUX7y9QSxotiTvmG3bhatk9U=;
	b=h9JqziIiYp+b2X+ti+chJnvuvzpEkBWhUF/SfaZcVbyHIrEVzpalVRauVKjSd5MNR73u
	 kmDCGfSf4OGt6tQL25l6GakFrg+n7qDlU2kMPUHtARPbbz3QLQSuAaflpa51/3LjDiES3
	 jTJDSuv3kF+7C2U5aZhYRF7nmKzzYwtKoscYqu9Y64a3tbWmnrj4hry6+LvLYS4n2cweh
	 6FXuLMKSuKjZwjqbIfSqsJQdzFGZmRrSC9pSR5cp9KabvF+PHEGmtH0jxAAdl2HPiTxrE
	 Ja2nvmVIkg/zP90IbxFGiBBLqYWLC4fzdhljHUM17+vi1a7ll9UwYIMu1P36y6AyUoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0KZg6Zd;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9B5606A333
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 10:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9B5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0KZg6Zd
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso22296965e9.1
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 02:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106859; x=1798711659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hrG8ANtvHCGxt1iEjG8aUX7y9QSxotiTvmG3bhatk9U=;
        b=Z0KZg6ZdcoC4Ap5Hb9o+Z6cYXtXEli0EbFvP6SQafFX8qi/y2B7j3uKxt0VO/4ycFw
         7tdJH5Uerybj6f2BkB+PuMdC1XZl0rnLkzrbxe647yifPDR/q9Jxtx8PucTLcs5hF8iX
         cXT4Hx9V3gv7H/bCWTBcMecqZtwBg4asvymHNuPyy+XGZBjw/arbBXacZoMMLt4AY6oK
         kTboNV55i3CvISoA1omkIMq2XgVYRCee1xz5GW0RrjyygmKUmU/+VBiF2CVFC83jdxFK
         d0zWZ1/PYgIukkMVnwoFjJtV28CzGjzBQVjVMZpIMhwhlCm871ZPWXK0YnGQF4TLUmNw
         vc8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106859; x=1798711659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hrG8ANtvHCGxt1iEjG8aUX7y9QSxotiTvmG3bhatk9U=;
        b=RGFsCPxBjTQGToOJZcER5sHeTgijNgKq5dZFP3V4+GoyfKfkGJMtMvnJqk0VZg6W7a
         TJwkOupcoRlBiajizh/e2rs6hL7UW1PyosFMXPvY867H+zKrF8ckZf+I05swuEkcdGET
         QJgAkYUY4kddV8/E3F/zw6wv1KDahKqaUdnmRzGIBdcpqbn7PWk4jKoac4s8Gbos9C82
         /3RgMeH7GQ2rM3gs9rRbLvUCW3RpyOwL5oDrwQDEvJnDtXrEzLrJabbP3K4///s3CkiB
         a+J74ye4iEwiIy00qOZRZrMI1bOua7/Iv/c+YxkOMrRj98Mi3GNzbTBG5tB5OfoXl9BH
         s8wA==
X-Gm-Message-State: AB4q+uFYras/0Jh5dxgOTeVMO7rY6pxAWQPCpq9qOkgFVf5uu1FrW4+S
	3hVfbNI7ODxQRrMJRMY2B6E7r1/KZMZ0HP44yqQnmoZ6W8uXxHeGqp1/rUPykdQW
X-Gm-Gg: AZFdTZeV6btLuKUoHFTkYOMwf/BHrFnvlJwWLB/gF7DnDzU2LwsPLBJJEOhY2XSGidm
	ghEwODWer52z7NhlFVzkgBl63FlxhzxncaCZ44QBUfJ2j7INUGmU1wjJtofs7LIH2W6ym/U9LC8
	3v6k1akwYXMch5naFy4WPnLq+3qWqwJ6SHihNttWuaPIySLCe9MMyb2gK1vhCX7z2H9WE88ZYD4
	x7GPgw2wFuCTGV2Um7qklaFhiDK6iFMs9y6CtEYR8HqdTsI/lVpdMSICNuzrcW655kYhNLYWseW
	hRZFnVZoH2PaJfkbmfqlse+PYaOePwWetIXd5gkeb67od9WyGH39ykLEbSyyAlaayRITCLydKEZ
	nC+5EbzCAnmRIVoGZABbZHq77QnCn8JgtPry4A4gubLPYnI2rCuw0bOiZ5LuSMCc0lGVUo70rJC
	ef3z6inCxuRYsZ6MHdC5lMJYNh2MyTaj0NVwikRZUTaFi2A4Fxxvnzd16HfS3dKdovEKDPOqNte
	XkFbCMFBdldM6ZT4aPh3IvBHb5dH5y+aShcUwFcSLjvFU5j5kcYHDva4X6z8vuL5A8xJWr1V6Rv
	2U3eUYGuYiyYcOLKhrhg0p7lPIO0lwUwm9gKUO9YDvXSluY5zvnSJpAeY3jx2EsLCwspBIuPcMY
	JD6nAYupxnOr5YZ5JP/zWr2YOTkhQh67XUAlM6p4ZpSpvGy9r0NpBukgH+lGz/Bk=
X-Received: by 2002:a05:600c:34cd:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdcf8e348amr156215275e9.27.1798106858601;
        Thu, 24 Dec 2026 02:07:38 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm459496055e9.3.2026.12.24.02.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:07:38 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v3 2/4] btrfs: raid56: only rebuild the vertical stripes covered by the read
Date: Thu, 24 Dec 2026 11:07:33 +0100
Message-ID: <20261224100735.564359-3-caberliner@gmail.com>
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
Reviewed-by: Qu Wenruo <wqu@suse.com>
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

