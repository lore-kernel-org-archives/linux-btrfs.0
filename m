Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932878;
	b=tOhiQDU+BuEYT9w5j7vzz6OdTPBaG3gietYsPv8MQ1i3Uk37K9GXcOI7qQS8JoJLb3GL
	 QM4VQhBmBwC7oEINPgqfJchq3aK0ncIDxJeEKzBfriNdbK7ziUqpU4Dd/0Cx32af1ZSQv
	 ARopiPUNSInSvOQiYcxrQyBKQIYyLPq14lSEDoOJZ0KsM06ojapzy9fwmr6gcf3DVAcxL
	 hVNSanr+aWYaO/aETgQuFJnF8+6QBVvsG4Zve5QVY62Bdj7bKw5bz4o50NmHSXRnmOkVr
	 dFL8Y4CsYtPjScJqeeW51UO4yLLqOuCV8QQpCelJFx+G6dmYCRbxAwve1B0VfqLjoPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Kw1YWRX+0e/el7fY/2B5iNBGk0/nGyI9H9dUY40eji0=;
	b=4R7SAGGCxlWQGb+Ikr1V+Sr2KNHrejXNDzV4KEAEHA+7Z/LUMiB7FOTBVihScBkesGH4
	 lI4gO4gzW20457+j9wYjrlSrWiMf4ZPiDBF6Ha3PGw3v07PvW3Ze0h1FGJluWzeBqeRQa
	 qmDfMQdBksiMUBhZEnKomTvQsgX6odQg8Poiqy/Ad/fXw0sI3+qAgkkXrn4+36oMle4kF
	 NC2q2ne23TWcwYNTIgBQPKnZv7Sur701SP7kxUnwn/PWNjWPHHUXYmhxvKjRsk217YoYw
	 Gr/QAfrjnkY4EOtuCRC6+SfcVXUA3xmWW02wYu1CA98WIjjTY77fTYHFDJo6HjJryOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs7iT+AK;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E5D606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 09:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs7iT+AK
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so5484245e9.1
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 01:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932876; x=1798537676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kw1YWRX+0e/el7fY/2B5iNBGk0/nGyI9H9dUY40eji0=;
        b=Hs7iT+AKRlKOX1fkwb1EpTgUabBZnQ4TNfhSKAWn+/TgdUyPnguPeBwrd/4iOdMcjl
         sHgfJXblE9oUSarN0kNMLKKg4dOH0vpZf5wEPyZBJEoFHi+Re/5v/a06Q/+6Nmsd7Co1
         rkXxz9rcv+n4mW43WE0LFeE59Tx58Kb7Ds0H6MIXN0fR+pz1JxtxD2ZpDN3SUpoFcSNm
         K4I9lPEXcOcGhQaDZ7SZxQhKGO4v08uanDiaCVuS3RxzMwk74fx+4WusRPigksLgIaaU
         YkMeTI6WiTMe9D87eUjQK63Uzesck5xs3hae93QdVOiyCVW+DDsIrQNs/kwsKzuOGmR4
         lv3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932876; x=1798537676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kw1YWRX+0e/el7fY/2B5iNBGk0/nGyI9H9dUY40eji0=;
        b=QV8jCjRFEvqGuVq3QQ+vff/zz5IfMd+BZsiy+L3njDf4y2ApoAL8qDCWSke37Q/qXz
         oB8l4NBLAnmwFF5wRsf0l0HTg0kg0trOkJrBERslVev8Iq8kd8zkTS8u8iAIQ3nJx3x2
         Zag6SUS+Q+3hVQQYNJAnwOsWMSLoD69EKNuejMjRGv5JI1FSIxH13AICE8YQ9Q8mvHeG
         YWEIzeAkIQsMMqm3kB77KLmWDZyM5Pnvi8aOUUa9h11vmFAFTDbuh3yeE4S0KFvA1Urr
         k/Awnv8O0+urEoyhRXKXun48MdUsC1woFVslnDrBRAfoyk3kMhfmaMcz78Q+RX07czEf
         aWVg==
X-Gm-Message-State: AB4q+uHgViYndWVyCVCXaFeC5/HZbMgPsvw2OLH5IR3zmvKXv0ewk0h0
	sqX1GB1opMfVAi2/FXX31zVvlK7qtaFmCcvaYzTIvqHeiK0BjqtPl77wjbes9Q==
X-Gm-Gg: AZFdTZdJcvp0dfIGaw/IR5Ezt98Lr/II9Hw1nMe/3/f3XVj2vs9y8qYhUZGqDQ0QW5e
	aVwip7GMf16VyErKI6RVNxNBkK57f1FFpwwQruhMrrBMqCsj8PEBmq5yPl2yp04HO5jiY05vyJC
	Obe2As3QfzGa3AYbuHPHBOBLVp6pqHydZXIFpzjKeWg1MaG1vgd8G+v7cfSQu5mh86fGM/nTkR2
	YRrkAf9hpx1sJKv/74RtHV5VZA8jbQ1dX73aBQRUaDV+Nmgm0eqIw5iOaN/R1e5D9tAU80gn6rt
	fyi7gF8+e3nF+4SA76FpGW7N6RSQqytPSdvqT6JwXFb+xfuhEAedh4yOQv66lMCAR7IbQirv8uq
	N334V2aVVGYTic7PRU4rMv5yH7SE96d/I1LEzq1LvjS3/OqbMAoG+BdAq7wvMzFEBleQID0vqjY
	/RE06f1S2g+ifJx0mku1T08yb4n/at5cf2GN+HGSlU/G91Qly2FUXy58H4dNQrYFwwqobhrwY26
	/sUEN4wce1rQbh+14/WDXqtuiu79eCoFRw2wui3TBQmCDvMFwk+Uy3A703laadLMtqQ7/IdYsFt
	84cQVFxwmeMGb3AQ0S0MElZURIC4v2uMAAhiLlnY6CLQwUzuXc2m5OI9d4nkTCiT/dBO5nZQQR/
	Pc/zd6gSAg0MuUVpih9xZcQIGnxCyrxqVYTys9CpvIVhC0Yn9WD/UYHB6fPAQug==
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr27628345e9.21.1797932875882;
        Tue, 22 Dec 2026 01:47:55 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db3d:8a00:7e0d:6f9:5d52:b09c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm177099465e9.1.2026.12.22.01.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:47:55 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@kernel.org>
Subject: [PATCH] btrfs: dev-replace: only advance the cursor after a complete chunk
Date: Tue, 22 Dec 2026 10:47:54 +0100
Message-ID: <20261222094754.244112-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.56.1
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

[BUG]
If a running replace is interrupted by an unmount or by a remount to
read-only, the resumed replace can skip the rest of the chunk that was
being copied. It then finishes without any error, but data in the
skipped range is missing on the new device. This does not depend on the
profile, raid1 is affected too.

[CAUSE]
scrub_enumerate_chunks() sets cursor_left to cursor_right after every
call of scrub_chunk(), even if scrub_chunk() returned -ECANCELED in the
middle of the chunk. If a transaction is committed after that, it writes
this cursor to the replace item, and the resumed replace starts from
there. In the case I traced, this commit came from deleting an unused
block group during the remount.

This was fixed before, in commit 539f358a30d5 ("Btrfs: fix the
dev-replace suspend sequence"). Later, commit 1a1a8b732c7e ("Btrfs: fix
race setting block group back to RW mode during device replace") had to
move the update up, before the block group is set back to RW mode. As a
side effect the update now also comes before the check of the return
value.

[FIX]
Only move the cursor if scrub_chunk() returned 0. The update stays
before btrfs_dec_block_group_ro().

If the copy was interrupted, cursor_left stays at the start of the
chunk, and the resumed replace copies the whole chunk again. This does
not bring back the race fixed by commit 1a1a8b732c7e: whether a write is
duplicated to the target device does not depend on the cursor.

[TEST]
The test triggers the bug on purpose: mount with nodiscard, start a
replace, delete a large preallocated file, so that unused block groups
have to be deleted, remount read-only in the middle of a data chunk,
then unmount and mount again, or remount read-write. After the resumed
replace the data chunks of the old and the new device are compared. Runs
with missing data on the new device:

                   unpatched  patched
  raid0                 4/4      0/4
  raid1                 4/4      0/4
  raid1, nodatasum      4/4      0/4
  raid5                 4/4      0/4
  raid5, nodatasum      4/4      0/4
  raid6                 3/3      0/3
  raid6, nodatasum      3/3      0/3

Before the patch 68 to 276 MiB were missing on the new device, and the
replace finished with 0 errors. A scrub finds and reports this for data
with checksums, but with nodatasum it prints "no errors found". On raid1
with nodatasum, all files still looked fine in 3 of the 4 runs, until
the good device was removed: then 5 files had wrong content.

Fixes: 1a1a8b732c7e ("Btrfs: fix race setting block group back to RW mode during device replace")
Assisted-by: Claude
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
Patch and tests were made with the help of an AI assistant (Claude),
only in a VM (4K sectors, 64K stripes).

The numbers only show that the bug is real, not how often it happens in
daily use: without a transaction commit after the interruption nothing is
lost. Runs where the pool was too small for the test are not counted.

Not covered: stale parity after a raid5/6 replace (reported on 20
December) is a separate problem. On zoned devices a resumed replace
seems to skip block groups anyway, as TO_COPY is not set again.

 fs/btrfs/scrub.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 1a721623813..e70e5b4be2b 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2946,10 +2946,16 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
 						      cache, found_key.offset))
 			ro_set = 0;
 
-		down_write(&dev_replace->rwsem);
-		dev_replace->cursor_left = dev_replace->cursor_right;
-		dev_replace->item_needs_writeback = true;
-		up_write(&dev_replace->rwsem);
+		/*
+		 * If the copy got interrupted, keep the cursor at the start of
+		 * this chunk, so that a resumed replace copies all of it.
+		 */
+		if (!ret) {
+			down_write(&dev_replace->rwsem);
+			dev_replace->cursor_left = dev_replace->cursor_right;
+			dev_replace->item_needs_writeback = true;
+			up_write(&dev_replace->rwsem);
+		}
 
 		if (ro_set)
 			btrfs_dec_block_group_ro(cache);

base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f
-- 
2.56.1

