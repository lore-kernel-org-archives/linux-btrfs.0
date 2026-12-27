Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390155;
	b=tA4QJ+xBemZ73uq3iRmlBrCj+2Iv0hZ54TV6SnLmGEO1v3F43mLCv7/6XC88xDxyR+CW
	 Nepa3wLfu5n9kI2DS0Hppfmcvo4Q0mJT1tTglHPjtNGmX+E4ftyDCEMmr42VJPWGZBmuR
	 k3h8nedrJihG1ByUZABPLmf5FbsseUPPV8fl3RQiUc+WqkGfxETNupVIDLe1nmDYS2aow
	 hdgjXgbo85vcmHZYFz4h0OOSmFvhpF2Ucm6usa07luRSTaIoJfNQKM63Crp5IjIZFl57F
	 mET9IhQhbGPUFPxgPeY7ls9eb9zAEFfgy7GY8bHwNHkdAin9JKQYENWk3VnSU+nt4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+1BhzWwF6UjS0rNq5PROZy/8P8kJdtgW8YP5/DiH2as=;
	b=sMjhbputeY1zlXLaIIG+WCy8Ly6pX5MljU+B/5XjrcaNqsOizDfcn09Gz1Z0WsC+VB5z
	 phcZXv6wEjkIhp33DBtp7Ai4+pDNF5RIDoSUwVo4E/EzmWx4afryIcgyWabSdjZY2aDIG
	 5eBuahqZyKc814YmAi0NuDIb28d7tupqc5MasDWRnVgvYRTFtfQnhR6ErdM+H5hE59VNv
	 uO2NOttZ2i6pJJptxEcBLrAcIO/tLEywbJA33gegy/rVg1QDFiinyKJyE1o6kXlYW0+lR
	 2HucpIzohXk/M0KGeH9cs0bXa/1WVmwq4nw9l4xZK7c3FvyRiySWdRSGis6/bGcNOSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2iwCrRh;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465CB606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 16:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 465CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2iwCrRh
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so6054453a12.0
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390154; x=1798994954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+1BhzWwF6UjS0rNq5PROZy/8P8kJdtgW8YP5/DiH2as=;
        b=G2iwCrRhW//M6douH1bdEHQVuqCMrGQPA8+NIxMjbKBj9Qov1z3a6fjPnLw1+I8cCC
         epjifR8+eT+Xl6Gg1vr74N8y/uHJNjBOep07qM2GOzlnvvJtCVQTRtSWwB+Pod3yCRIm
         09FMcUBNo+s7nDqklSrzKm03kK3vTsxUJq+5TBHTWo2l+axvaU8J3/AJePwK77SvRePp
         /Ig5Ye356olq/ZTNgIKEEW82I3Hbhbth0yUS0UkKQTcboKxCHSoxMl1K9PJU5/CorZmf
         sclUGicWyQyD1pCFng8qPuWqYYDldzWWAjnG9XOArv8ZyM3TfFxG5T/Dtqwco3cdTmUW
         ewyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390154; x=1798994954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1BhzWwF6UjS0rNq5PROZy/8P8kJdtgW8YP5/DiH2as=;
        b=y1Sf8qjWM5aLjXmVJK/NJZBbLorxrEZdYgRpTN6qfdztUYghgkPIR2aHIU5i2yGwkZ
         q9JW6YVqFbKXv9daf6zTsQ00d9Vsvfg8fszhZR/GQ6Py1HGGwlrcNq8YwAssKpHue9ig
         mwVQjQD99GHk1eLvbqyTJobsKhJKzgI7cuDBtCpCE+O61fXhpUfmZ8D+eTSRxKxohxIH
         NzUeq22VYfyDeC2Ag9nIanivgfUE4Nh2uROEEewHA1cXUTWkJtq/EGuo8qCgCCP13FhB
         uD/GHWCSkscRuZBYi+6JOtElEFsOPW1ZrxKg9gBFDKa51Syg9kKdO+UqQGrFFkbeGsVt
         FfrA==
X-Forwarded-Encrypted: i=1; AL+hErHJgsxw6dU0zQNZ8V/x5fN5ZB5WAMVG/39UZhAqLtfSzwrbOtqVedaynBfY5M62eYyffyP5wS40TL7CKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEA+r3xxHSwxlRobw1zUb7T5B8Gj806j3wYIyhDaaPCKVFB0GP+
	7KmoLFtDJdahtpxR13//moym6PSGLFMLYy/hU+nTr5MyLnOS7c9gf2yT
X-Gm-Gg: AZFdTZeW2R8pqrqIcOFa6rgdb5iVTrDIP8OftSCq4Vt/RsEQuNaZnFqrpAcRCWWGQIw
	+W0afvwRK8sYCBPcYzwmnmWCqycN0cSU9jHToLNf4/qo92SMMgQh/vEPQMGL2XuBjlgssZ76ar4
	rVQbvpiM720fqtbdGJ8pj97GV57Po+BubSn+uQlJ4WaIBVswKNNtCOiYdmraeRvXZ7nbIIfOj9k
	RtqS/jC+P9CVcPy3FBOjgkuaR0d41mLVi3DZJWyAeE1Ollu58bjoILvvU124djsGnmBNVlxsHVO
	wDhphv/f+HG4QbyeSyAinefEo80asbTMZFAGXaojH3AA8OnhhCl6vDquPBlgqDy3srO+QOD57oC
	N4pXAc+Ry0ex1NdvBnYY1ouQbp3AlfFw82x9UzdEaNIpupxQ11vQOBldJA6rjqyoOwCUV3JWZxt
	kaWYXPCu9fNm3k9nI7W05fTduwBD2+TBVVSpBAwyvTFMaTjQScS5qXIdrR+BSRpz2JLEsII3kEs
	vyUjjm6nqgQgHD8nvKQND4BxRw3HhpBrLPkr1DxCuj8S9eaC7sGqtRITdCiVSz5adTycm0lUO9e
	Z9+lvwzNskmsMGqCbfY8GtUeE3361A7MDcWLgBC6okJ6z/RCl+sCnC7hyLU=
X-Received: by 2002:a17:907:86a1:b0:c59:a6fe:73f8 with SMTP id a640c23a62f3a-c59ea810dffmr1058314566b.19.1798390153479;
        Sun, 27 Dec 2026 08:49:13 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:ead0:13d8:8ba9:8075])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm708071366b.58.2026.12.27.08.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:49:11 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Sun, 27 Dec 2026 17:48:45 +0100
Subject: [PATCH v4 6/7] btrfs: scrub: copy free sectors of raid56 data
 stripes on dev-replace
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-btrfs-raid56-replace-parity-v4-6-223b14e5e1eb@gmail.com>
References: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
In-Reply-To: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798390134; l=6725;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=ptGGG+UBo4fl7Z9/hsBG5uWlqO2FwbmTjcEdyxm9aRU=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QGsf3FTBXgWEXZeEKFUnhwsCBpa/pbhdgxCWVfOVnEGb+5ydry5oAXPlop5sjWic7XCwgfxGIOo
 lqfzCHccH7QM=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

After a RAID56 dev-replace, P/Q can be wrong. If another device fails
later, live data is rebuilt wrong.

Dev-replace copies only the sectors that have an extent, but P/Q cover
all sectors of the full stripe. For example, data stripe 1 is on the
replaced device, and has 0xff from a deleted file:

                         before replace   after replace
  data stripe 0   devA   0x5d             0x5d   <- live file
  data stripe 1   devB   0xff             0x00   <- devT, not copied
  parity          devC   0xa2             0xa2   <- should be 0x5d

Then devA is missing, rebuild:

  data stripe 0   devA   0xa2             <- 0xa2 ^ 0x00, csum error

The last command of this script fails with EIO:

  #!/bin/bash
  # $1-$3: RAID5, $4: replace target, all blank
  wr() { xfs_io -f -c "pwrite -q -S $2 0 $3" -c fsync /mnt/$1; }

  mkfs.btrfs -q -f -d raid5 -m raid1 $1 $2 $3
  mount $1 /mnt
  wr keep 0x11 128k               # fill one full stripe
  wr file 0x5d 64k                # data stripe 0, on $1
  wr old 0xff 64k                 # data stripe 1, on $2
  sync
  rm /mnt/old
  sync
  btrfs replace start -B $2 $4 /mnt
  umount /mnt
  wipefs -q -a $1
  btrfs device scan --forget
  btrfs device scan > /dev/null
  mount -o degraded,ro $4 /mnt
  od -t x1 /mnt/file

Copy the whole data stripe if any data stripe of its full stripe has an
extent. Still skip a full stripe without extents, as its P/Q protect no
data. The last full stripe of an unaligned chunk can be incomplete, so stop
at the end of the block group.

Dev-replace looks for extents in the commit root, so the copy could
overwrite a new extent of the running transaction, which looks free:

  dev-replace                    write
                                 allocate an extent
  set block group read-only
  read the old content
                                 write the new data
  write the old content

To prevent this, wait for the writes and commit after the block group
became read-only, as zoned filesystems already do.

A free sector has no checksum, so handle it like data without a checksum:
repair a read error from P/Q, also on the source. If that fails, report the
error and continue. All live data is still copied, but P/Q can be wrong for
that sector. With "replace -r" the sector is always rebuilt, so wrong
content on another device also gets into it.

The cost is the read and write of these free sectors, and one commit for
each RAID56 block group. Replace also counts the free sectors as data.

Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
Reported-by: Christoph Berliner <caberliner@gmail.com>
Closes: https://lore.kernel.org/r/20261220181209.1017054-1-caberliner@gmail.com/
Co-developed-by: Christoph Berliner <caberliner@gmail.com>
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/scrub.c | 56 +++++++++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 51 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 1fe037ada60f..c9da35635270 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2075,6 +2075,33 @@ static void raid56_scrub_wait_endio(struct bio *bio)
 	complete(bio->bi_private);
 }
 
+/* Return 0 to copy the free stripe, >0 if its full stripe has no extent. */
+static int fill_free_raid56_stripe(struct scrub_ctx *sctx,
+				   struct btrfs_block_group *bg,
+				   struct btrfs_device *dev,
+				   u64 logical, u64 physical,
+				   struct scrub_stripe *stripe)
+{
+	u32 offset;
+	int ret;
+
+	div_u64_rem(logical - bg->start, bg->full_stripe_len, &offset);
+	ret = find_first_extent_item(btrfs_extent_root(sctx->fs_info, bg->start),
+				     &sctx->extent_path, logical - offset,
+				     min(bg->full_stripe_len,
+					 btrfs_block_group_end(bg) - (logical - offset)));
+	if (ret)
+		return ret;
+
+	stripe->logical = logical;
+	stripe->physical = physical;
+	stripe->dev = dev;
+	stripe->bg = bg;
+	stripe->mirror_num = 1;
+	set_bit(SCRUB_STRIPE_FLAG_INITIALIZED, &stripe->state);
+	return 0;
+}
+
 static int finish_queue_scrub_stripe(struct scrub_ctx *sctx)
 {
 	sctx->cur_stripe++;
@@ -2354,6 +2381,7 @@ static int scrub_raid56_data_stripe(struct scrub_ctx *sctx,
 				    u64 logical, u64 physical)
 {
 	struct btrfs_fs_info *fs_info = sctx->fs_info;
+	const u64 bg_end = btrfs_block_group_end(bg);
 	struct scrub_stripe *stripe;
 	int ret;
 
@@ -2373,17 +2401,30 @@ static int scrub_raid56_data_stripe(struct scrub_ctx *sctx,
 	}
 	spin_unlock(&bg->lock);
 
+	/* The last full stripe of an unaligned chunk can be incomplete. */
+	if (logical >= bg_end)
+		return 0;
+
 	ASSERT(sctx->cur_stripe < SCRUB_TOTAL_STRIPES);
 	stripe = &sctx->stripes[sctx->cur_stripe];
 	scrub_reset_stripe(stripe);
 	ret = scrub_find_fill_first_stripe(bg, &sctx->extent_path, &sctx->csum_path,
 					   scrub_dev, physical, 1, logical,
-					   map->stripe_len, stripe);
+					   min(map->stripe_len, bg_end - logical),
+					   stripe);
+	if (ret > 0 && sctx->is_dev_replace)
+		ret = fill_free_raid56_stripe(sctx, bg, scrub_dev, logical,
+					      physical, stripe);
 	if (ret < 0)
 		return ret;
 	if (ret > 0)
 		return 0;
 
+	/* P/Q cover all sectors, so copy the free ones like data without csum. */
+	if (sctx->is_dev_replace)
+		scrub_bitmap_set_has_extent(stripe, 0,
+					    stripe_length(stripe) >> fs_info->sectorsize_bits);
+
 	return finish_queue_scrub_stripe(sctx);
 }
 
@@ -2740,12 +2781,17 @@ static noinline_for_stack int scrub_chunk(struct scrub_ctx *sctx,
 	return ret;
 }
 
-static int finish_extent_writes_for_zoned(struct btrfs_root *root,
-					  struct btrfs_block_group *cache)
+/*
+ * RAID56 dev-replace also copies sectors without an extent in the commit root,
+ * so the running transaction must not have new data there.
+ */
+static int finish_extent_writes(struct btrfs_root *root,
+				struct btrfs_block_group *cache)
 {
 	struct btrfs_fs_info *fs_info = cache->fs_info;
 
-	if (!btrfs_is_zoned(fs_info))
+	if (!btrfs_is_zoned(fs_info) &&
+	    !(cache->flags & BTRFS_BLOCK_GROUP_RAID56_MASK))
 		return 0;
 
 	btrfs_wait_block_group_reservations(cache);
@@ -2933,7 +2979,7 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
 		 */
 		ret = btrfs_inc_block_group_ro(cache, sctx->is_dev_replace);
 		if (!ret && sctx->is_dev_replace) {
-			ret = finish_extent_writes_for_zoned(root, cache);
+			ret = finish_extent_writes(root, cache);
 			if (ret) {
 				btrfs_dec_block_group_ro(cache);
 				btrfs_unfreeze_block_group(cache);

-- 
2.53.0

