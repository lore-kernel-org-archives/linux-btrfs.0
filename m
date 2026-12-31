Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697562;
	b=ZLX0xySRuvTB+JOmoLJBLMWQvBBA5eSqH4eM5WEIv8BFPkWByziYVUqqXI4COZ1x/nON
	 nWXfXro4bs8JU0VKPaZF26KqPioqPui6LTXHmkr8yBkAMW2V/md2+pwzn+ZDjfrQBGSc9
	 YDy76d1yMHJcZEyfqQ3gK1PImG2dyNk679ptiYwvo9DvbDZZieBQq5/vn2MUBmJJW7cGt
	 mIloO1tbUBta4ivov1EdtkA3S1loPCoXKoXTSHNTNKEgkZWfKrB5BC0Zwi+yaciUjZtdz
	 QD31XP4/DfeqAe+EDd5COq+vGHyDBhDVfZfpf/ks/mtlOa0GYe6hgeytabXc7njR6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qMnNVhebKbwYtGYQa1yL9amWT/5QqZ3aPY+upNYTSi4=;
	b=dP+t5Lk3EibVf0XZqv4itjZV3lVsw14203sH+kX2e34T4OVJFSvRR7uiTE+9SNMrxdIx
	 0rhUS8n9XJOVUKdvDXKbUEQEqnaJr9V5RsyxACJWTIKTPi5iIW87AwbS2qaXgn8Z4nrb/
	 H3F9GaUha42cfRHp1jAYBBxvjrFim/FhkKPAV3kT2hfC1BdIPy5ISP0cEtcvuLUsxgZtN
	 xnoQYxx2cD3cTdwPV7PI1/YvKbAekljH3AsO/NT4pSoyCEG+lDHJJk7urtHaeujKAe4VZ
	 nLHQBl9TnttLAVGqm3BnoZv7SBoVHNJiT5e9AdrfoKJ6hut/OpnfoTicQ+1B5OCAC2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYiMPjSa;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C96606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 06:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C96606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYiMPjSa
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so14664307eec.0
        for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 22:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798697561; x=1799302361; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qMnNVhebKbwYtGYQa1yL9amWT/5QqZ3aPY+upNYTSi4=;
        b=fYiMPjSazt/vk8bWcTjAu8ixbcTEFqjBcCgFHvYmj17JSn0SBp98ak5IUrDunU51uD
         tgwocUkU76wWzeHbiL6AnXp3c5x5QBGxDkE1Fqzw8Xr/RWfYh3cHGgD3Rt98+nMo7IG2
         sjEl0/HcYTuKprecK9/yfaDxtCHEiJXBlQd5m9RI6FC2jeDh5uj1ERLRk5Tcs55yRZKL
         a0OVCVsMGCEHhHG7N4dAbrkal7ldUC170ogXIRnz5Wpx0egW10OFzWtj26/Z7xBG2QNq
         doi/P6+rsoyKq7lsY+utKX2CNmLG7OX0bBDXB9LdHyLiFGOAFuH1xngbXzld6q8clAVj
         TrGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697561; x=1799302361;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMnNVhebKbwYtGYQa1yL9amWT/5QqZ3aPY+upNYTSi4=;
        b=nNfWK0T2T7aREulhBLzRfFhE+h6gcKXiEuhyKAtvUiHzy3VCnOhNNp9pMwmok6ohbG
         lje4REQCWbEzzULxQIYLNWT9K6eL/H4eARnYUzAXETwyK3QF+atnFACv9jUmAO8/cFwy
         +fqINIEqn/gIOpKZ0b3KeRXf7WVoU4fB74sWlUjj3nllf+FA8neWUn1DiPFjc1Gzk+db
         J2L05Uuxp7izYHB1Wgos+pX9wOBD4ZUVLK8uqOrnHG3Xkslv5q3zUHP5iGI7ibQYcjk5
         Ryb1ryWXdUnqTZXqduYZjcvlFyXze4AsbbKUWNMb+4VVorOVevjmPfJD7gWShh+5RksK
         HK+g==
X-Gm-Message-State: AB4q+uE1lZ5rF/wN904ZABQStZjTliS2Ff9sEvxE47MpsL7Py7UW3C6O
	jy/ySD4tP1ME/nVJTGap1PnJvNxmQDftAieAQdgz9jOqxl7p6E+JWIHx
X-Gm-Gg: AZFdTZddGwGInA3hH6r/oCsXoNmAtqgD5Qd1SDno5g9u8yRPnoPP6KsfsopPB5tUrO1
	J2EZ3jbnwc0i0kcMGx1QVoT9p+0xjfqeIFDHfZhugylnbULeE/1Qv8dm6o0YXWW2563QeG59F94
	fp00vkznGqZuXCICLGU2qhdWm5NKlVMA9M1m3Jw7/TRnT/fNfqaZbmSWHg4deBSx/Ld/ViKwpsr
	WgmM/sG4F0KOYMKjUhf4USMEEwvLPCyKoCVorNyJtncqeSI5OzHXnbVJJ4xf0WJBHZmcIQeQ8mO
	JtFAzg3q7m+v4lunviliC/wqBgFM3OWJiMmJFmgiqdJbbtZYWX/jyKiSEoBJ9KcW52SNVtfJRCb
	uyOG9vqM26T/OLx/kavuwANtCSkvueeanLXihETmOu2gPaRP3Zdt6qivcBbuaa/Zmv8B7g3wtyi
	/e7XYbJxa0OrPXcqOVSubl2b/M+x/sYHF1StAoK9s8V2ysUWIfuFnh0NIepCVCvlkbQz8Lyz1x9
	4Qux1L+RiwQ0NxyEvyfCu1sPyraKFiYOJMOnS4xGvy+s3G5qldOZ2vWJIIjBQDEiKevrfwZ6bRy
	JxB5jJYnT3/Iicr2KqwOdeLekpt38vhgKPApE9b5dXM+iCOsdXhXWFNg8gOz2FruKbmgxFaeyYm
	fAuzHFwPggMv6FBgavQ==
X-Received: by 2002:a05:7300:6ca8:b0:38a:5954:46c0 with SMTP id 5a478bee46e88-38b2787c109mr40804852eec.8.1798697561298;
        Wed, 30 Dec 2026 22:12:41 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm93618948eec.15.2026.12.30.22.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:12:40 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Mark Harmstone <mark@harmstone.com>, Li Chen <me@linux.beauty>, Dhruva Gole <goledhruva@gmail.com>, Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH 6/8] btrfs: scrub: do not read free space of remapped block groups
Date: Thu, 31 Dec 2026 03:12:06 -0300
Message-ID: <20261231031202.6-ciro.iriarte+software@gmail.com>
In-Reply-To: <20261231031202.0-ciro.iriarte+software@gmail.com>
References: <20261231031202.0-ciro.iriarte+software@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The first read of scrub covers up to 64K, including free space. In a
remapped block group, only extents have an item in the remap tree. If the
range has free space in it, btrfs_translate_remap() can return -ENOENT and
the whole read fails. Scrub then counts read errors on healthy devices and
"repairs" good blocks, or reports them as uncorrectable if there is only
one copy.

So far, a read that starts in an extent and goes on into free space does
not fail, because all of it is mapped to one place. A later patch makes
btrfs_map_block() stop at the end of a remap item, which would make this
more frequent.

Submit reads for the extents only, as is already done with the raid stripe
tree. A block group can get remapped while it is scrubbed, but scrub is
paused during a relocation, so it is enough to check that for each initial
read.

Scrub finds the extents in the commit root, but the remap tree is searched
in its current state. If an extent has been deleted in the running
transaction, its remap item is gone and the read fails too. Skip such
blocks. If the item goes away later, between this check and the lookup in
btrfs_submit_chunk(), there still is a false read error.

The parity check of RAID56 does not work for remapped block groups. It
looks up the stripe with btrfs_map_block(), which returns a stripe of
another block group if the first block was moved, and fails if it is free.
The first case hits an assertion in raid56_parity_alloc_scrub_rbio(). It
also uses the blocks scrub has read as a cache, which are not what is in
the stripe if they were moved or not read at all, so that good parity can
be overwritten. This has been seen after a balance that ran out of space.
Do not check the parity of remapped block groups, and log that. The scrub
summary does not show it. The data blocks are still checked.

Moved blocks are only checked as long as their old block group has stripes.
Scrub walks the device extents, and there is none left for them after that.
The parity check of a block group that extents were moved to does not know
about them either, and takes their blocks as they are. And scrub does not
report an extent that has no remap item due to corruption.

A block can also be skipped if its remap item is being changed at that
moment, for example because a neighbour is freed.

Fixes: 18ba64992871 ("btrfs: redirect I/O for remapped block groups")
Assisted-by: Claude
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 fs/btrfs/scrub.c | 42 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index e19e2b3..3d9193a 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1871,6 +1871,16 @@ static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe, int mir
 			ret = btrfs_map_block(fs_info, BTRFS_MAP_READ, logical,
 					      &stripe_len, &bioc, &io_stripe, &mirror);
 			btrfs_put_bioc(bioc);
+			if (ret == -ENOENT &&
+			    (stripe->bg->flags & BTRFS_BLOCK_GROUP_REMAPPED)) {
+				/*
+				 * We found the extent in the commit root, but
+				 * its remap item is gone. Usually the extent
+				 * has been deleted in the running transaction.
+				 */
+				scrub_bitmap_clear_bit_has_extent(stripe, i);
+				continue;
+			}
 			if (ret < 0) {
 				if (ret != -ENODATA) {
 					/*
@@ -1927,6 +1937,15 @@ static bool scrub_should_avoid_dev(const struct scrub_ctx *sctx,
 	       BTRFS_DEV_REPLACE_ITEM_CONT_READING_FROM_SRCDEV_MODE_AVOID;
 }
 
+/*
+ * Free space in a remapped block group is not mapped, reading it fails. No block
+ * group gets remapped during the initial read, as a relocation pauses scrub.
+ */
+static bool scrub_skip_free_space(const struct scrub_stripe *stripe)
+{
+	return stripe->bg->flags & BTRFS_BLOCK_GROUP_REMAPPED;
+}
+
 static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 				      struct scrub_stripe *stripe)
 {
@@ -1946,7 +1965,8 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 		mirror = calc_next_mirror(mirror, num_copies);
 	}
 
-	if (btrfs_need_stripe_tree_update(fs_info, stripe->bg->flags)) {
+	if (btrfs_need_stripe_tree_update(fs_info, stripe->bg->flags) ||
+	    scrub_skip_free_space(stripe)) {
 		scrub_submit_extent_sector_read(stripe, mirror);
 		return;
 	}
@@ -2155,6 +2175,22 @@ static int should_cancel_scrub(const struct scrub_ctx *sctx)
 	return 0;
 }
 
+/*
+ * The parity of a remapped block group covers what is at the old location of
+ * its blocks, but reads and btrfs_map_block() go to the new one. Once all blocks
+ * have been moved, the stripes are gone.
+ */
+static bool scrub_skip_remapped_parity(const struct btrfs_block_group *bg)
+{
+	if (likely(!(bg->flags & BTRFS_BLOCK_GROUP_REMAPPED)))
+		return false;
+
+	btrfs_warn_rl(bg->fs_info,
+		      "scrub: not checking the parity of remapped block group %llu",
+		      bg->start);
+	return true;
+}
+
 static int scrub_raid56_cached_parity(struct scrub_ctx *sctx,
 				      struct btrfs_device *scrub_dev,
 				      struct btrfs_chunk_map *map,
@@ -2238,6 +2274,10 @@ static int scrub_raid56_parity_stripe(struct scrub_ctx *sctx,
 	}
 	spin_unlock(&bg->lock);
 
+	/* This cannot change below, as scrub is paused during a relocation. */
+	if (scrub_skip_remapped_parity(bg))
+		return 0;
+
 	/*
 	 * For data stripe search, we cannot reuse the same extent/csum paths,
 	 * as the data stripe bytenr may be smaller than previous extent.  Thus
-- 
2.55.0

