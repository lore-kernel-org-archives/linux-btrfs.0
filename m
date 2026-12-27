Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390156;
	b=bbAmL/TTR0AW2DDG2vQwnUCtkgKAx01XeBvU3MxiTANqmF5vgB6dt6Tal3fKwrJVzu4s
	 WlOlyqB842oVQfgDEbKUHuK1kvRhBtMVNaip5QivKlgwN7+l1ISify6T+E5uwkI9zIVHa
	 OT1naZv0OtUt0YlUP3sUm8hqLLySf91lbP5x6rHUEBAOarV7OkX0tpefjLAuCmza89Xmd
	 UpDntMUveLQPpbvSayDbi0Hkw7hNV1jOfRro/nn8VCRwTEg/jCkrEd0/3DzGnjhb11DPx
	 I7BC9sa4pkpRULbcVtOi7dn+PWWhlI/8cIwcG36iRFO3U/dmlWW71N2Cniu0tzzKGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e73n4/JDLDWHtZ15oSG9A+OaQLd4ZGag/oOkbIKnPaI=;
	b=xHMn5j/Z7A/dTkPSpz6kWedzVk/Y06znJ10n0tIGijIKjwMoaqThMkVdvCUMScI3a0Qx
	 Lv42A3pcezIpmG5J6Gpz8ibWILpt1HinSP3DwE2QQ4BeYZxYz3iorWfI9Bjbvwg/FqGtR
	 0EQNI/pVJj7SySRPrZz4EesEiRHr3S9wIlGpJ/fDAOuGT0UrMi7r/wmB/g8n4xA1bui+/
	 3MLzP0z2/dlFDyD5Bs7FKFnkrJr2ySorfoXKl4FlZr3M0/GT9cMmsNpl7eb4QhxazktU/
	 VZJTE4/oNQ27RM0Ujrb14MFL8NPOJks6P6UaLbW1CtQsQHcrmLO/DlB+qy7mfBgUoHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fop0+lHp;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537C2606A321
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 16:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537C2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fop0+lHp
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso768602866b.1
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390155; x=1798994955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e73n4/JDLDWHtZ15oSG9A+OaQLd4ZGag/oOkbIKnPaI=;
        b=fop0+lHpvYIZRtZZIK3KkeWogva4zXPwMx7WHXGXk7bieLM3fQQfLAiQBHUzW1cG+o
         OveyyFqlXsCVSPVa8WD7RR8YVPwBgD+gMv7bb23OXKkbm9qRhmV6BfDqVcuAvDtKkBKH
         1wbbY4By1Ie8O++RfG8dGX9rJda7d3aU0Ze8hCTtMAUx+pj4nHombovK9tJdOCWx5ZKf
         KIcdFdvpqR+6WZCxTjfuWLjTqI4jPLDVCMhyIG6wEGYzlhPHWWkELeWHENY52FEwngon
         S5i0QBxfiCFCQzMvlCcnECOTpYpKEw0zTJXZkyITv+9FanQUqNtapZ6utPwSZVNx9ndx
         kpIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390155; x=1798994955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e73n4/JDLDWHtZ15oSG9A+OaQLd4ZGag/oOkbIKnPaI=;
        b=OcmoIGVsN6MFLgQ8TtzKdXbEJ9O9lMH+MBSCjB5CMTsSjIdNDI67S5WD4NasWGcaO7
         obQqCDHCHsQw6yD1Drw43mZyEYWY7QjblPmsSuO5Zz2aOvk+mCn2WMt4rITLy4/5fmH2
         xg5kuoAExncorenDzkKlIehP1iT7iB6++jOZR5Zii1kDJ2YyCiDfirdF/+j5OkyB55yc
         kD75eLZbS8Og4LBdqUrwaY01c1EuyxC27gsoUPXom5VmDIi835mrhC7vopFrfDQeNzUJ
         x+pb6ugU6TTaWbrU/kf9OIQ6fcAkz9dqljRCt2MZNQOni//KmpCPtrXwQNRZ/xp+ZiXL
         ApdQ==
X-Forwarded-Encrypted: i=1; AL+hErH8EVi1ZwHri3UZbsgQGqQcOoZhpE9UVqIBIao8Y3rpxYxbBKHjnX04rlrCluwuKbhgkZZnZWqq+7F5Bg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyEsYIiiGlaZF6u3BJabYBjTFo+mlBAoQYQ81FxOBQZirETHhh
	w0EVCT/uq5ETUmMYm428X4LjkUZVAU5TZh/TL8IfqywFIffITy5zwfqh
X-Gm-Gg: AZFdTZfOchqMvwSEOZUBG7jgF/EjbbBU6lmggyHsF8jsy7ntHSeXaLcAiS/TDuFLBjo
	hXkwGVTIJp3pfz92tyi+7EDLoD6gfukDH0kfNImBkDyez+dlUjdMpN9ZfQdsSjrwc0fopv9uumU
	LZeK8lpNAPLCr6Iku1Xr1cIV/E9B3nIBzJbFgFtAna+BGWyOnO8ylyRA9DLSkeuCZvpa03LkPWi
	9DWKOTQlI01bO4Ht7eZoebYXBv3kxlhA9h9rm6WaMMhE9DPX/4HjtfHFrE32ZunF+p+A5jZzGd+
	AJhRTFxIFcrDnkdp5bSTQKNseev32OFXcAPMmIgDMW/XAOalHbq7uOPqeVE8TAIaZqMi5NtYEVw
	BN3+E95jASKBXqViV/VyReup5oGAVkBoF3IKkx3lSFVzYUbAiH9ZVN9hGYSOj3SbeQBIQPfia4T
	Xnnn9n/MCGYDFFN4SqFQYowCHfRdVXhmIXKfKkwdBSosCxOqbb2mPqRA7Mv82RBNmuZf+14PKEg
	ys+CJjgLIIjCVH9zHfUpTqF13N+O81sl1XSIp5krtxCWVCCSUvNZqlt8HlO3NmVhFLL9BHzZcW5
	3ruYXDVwSKBid7AnZnAqKRx2Y+PIhXcqEeDwaPlWTTo9EgZJ18kNfWEUW3E=
X-Received: by 2002:a17:907:2d1f:b0:c56:6eb3:e06b with SMTP id a640c23a62f3a-c59ea7be77amr1075395866b.13.1798390154563;
        Sun, 27 Dec 2026 08:49:14 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:ead0:13d8:8ba9:8075])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm708071366b.58.2026.12.27.08.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:49:14 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Sun, 27 Dec 2026 17:48:46 +0100
Subject: [PATCH v4 7/7] btrfs: dev-replace: block data bios first when
 switching the devices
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
Message-Id: <20261227-btrfs-raid56-replace-parity-v4-7-223b14e5e1eb@gmail.com>
References: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
In-Reply-To: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798390134; l=15394;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=ixcrDqcm4wp88SZyF2ru+at6SGeRuBmSmgRXpJZ8IO0=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QOp/ycW5Wc6u6UjfXObAAlVnTAX+0tz9FS95TyuN08G6scey8bvKPfxQVn+hIgEEatsIXtUCyd0
 NEEP4fubkaAA=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

From: Christoph Berliner <caberliner@gmail.com>

At the end of a device replace, btrfs_dev_replace_finishing() blocks new
bios and waits until bio_counter is 0. This can hang forever, as a
counted data bio may need to read metadata before it is finished:

  replace                             read
                                      btrfs_submit_chunk()
                                        btrfs_bio_counter_inc_blocked()
  set DEV_REPLACING
  wait for bio_counter == 0
                                        btrfs_lookup_bio_sums()
                                          read a csum tree leaf
                                            btrfs_bio_counter_inc_blocked()
                                              wait for !DEV_REPLACING

The same applies to the csum lookup of a RAID56 sub-stripe write and to
the lookup in the raid stripe tree.

The reader can also wait for the lock of a csum tree block. The owner of
that lock may need a new metadata chunk and wait for chunk_mutex, which
the replace holds while it waits for the bios.

Count the data bios separately, and block the bios in two steps:

- Block the data bios and wait for them, before taking device_list_mutex
  and chunk_mutex. Metadata bios are still allowed.

- With both mutexes held, block the metadata bios and wait for them.

Scrub calls btrfs_map_block() for its reads without the counter. With the
raid stripe tree this can read metadata with dev_replace->rwsem held, so
count that call too.

With the remap tree, a metadata bio can need a lookup in that tree. That
case can still hang.

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/bio.c         | 31 ++++++++++++++++++++-----------
 fs/btrfs/dev-replace.c | 38 ++++++++++++++++++++++++--------------
 fs/btrfs/dev-replace.h |  9 ++-------
 fs/btrfs/disk-io.c     |  6 +++---
 fs/btrfs/extent-tree.c |  4 ++--
 fs/btrfs/fs.h          |  5 ++++-
 fs/btrfs/messages.c    |  1 +
 fs/btrfs/scrub.c       |  6 ++++--
 8 files changed, 60 insertions(+), 40 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index c2416d867f9c..99bcdda27054 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -388,13 +388,22 @@ static void simple_end_io_work(struct work_struct *work)
 	btrfs_bio_end_io(bbio, bbio->bio.bi_status);
 }
 
+/*
+ * Data bios can need the csum tree or the raid stripe tree before they are
+ * finished.  Scrub uses the btree inode, but reads the raid stripe tree too.
+ */
+static bool bbio_is_data(const struct btrfs_bio *bbio)
+{
+	return bbio->is_scrub || is_data_inode(bbio->inode);
+}
+
 static void btrfs_simple_end_io(struct bio *bio)
 {
 	struct btrfs_bio *bbio = btrfs_bio(bio);
 	struct btrfs_device *dev = bio->bi_private;
 	struct btrfs_fs_info *fs_info = bbio->inode->root->fs_info;
 
-	btrfs_bio_counter_dec(fs_info);
+	btrfs_bio_counter_dec(fs_info, bbio_is_data(bbio));
 
 	if (bio->bi_status)
 		btrfs_log_dev_io_error(bio, dev);
@@ -412,7 +421,7 @@ static void btrfs_raid56_end_io(struct bio *bio)
 	/* RAID56 endio is always handled in workqueue. */
 	ASSERT(in_task());
 
-	btrfs_bio_counter_dec(fs_info);
+	btrfs_bio_counter_dec(fs_info, bbio_is_data(bbio));
 	bbio->mirror_num = bioc->mirror_num;
 	btrfs_put_bioc(bioc);
 
@@ -437,7 +446,7 @@ static void orig_write_end_io_work(struct work_struct *work)
 	struct btrfs_io_stripe *stripe = bio->bi_private;
 	struct btrfs_io_context *bioc = stripe->bioc;
 
-	btrfs_bio_counter_dec(bioc->fs_info);
+	btrfs_bio_counter_dec(bioc->fs_info, bbio_is_data(bbio));
 
 	if (bio->bi_status) {
 		atomic_inc(&bioc->error);
@@ -646,12 +655,12 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 	/* A copy for the remap tree has neither checksums nor read repair. */
 	smap.can_rebuild = !bbio->is_remap;
 
-	btrfs_bio_counter_inc_blocked(fs_info);
+	btrfs_bio_counter_inc_blocked(fs_info, bbio_is_data(bbio));
 	ret = btrfs_map_block(fs_info, btrfs_op(bio), logical, &map_length,
 			      &bioc, &smap, &mirror_num);
 	if (ret) {
 		status = errno_to_blk_status(ret);
-		btrfs_bio_counter_dec(fs_info);
+		btrfs_bio_counter_dec(fs_info, bbio_is_data(bbio));
 		goto end_bbio;
 	}
 
@@ -676,7 +685,7 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 		if (IS_ERR(split)) {
 			status = errno_to_blk_status(PTR_ERR(split));
 			btrfs_put_bioc(bioc);
-			btrfs_bio_counter_dec(fs_info);
+			btrfs_bio_counter_dec(fs_info, bbio_is_data(bbio));
 			goto end_bbio;
 		}
 		bbio = split;
@@ -732,7 +741,7 @@ static bool btrfs_submit_chunk(struct btrfs_bio *bbio, int mirror_num)
 
 fail:
 	btrfs_put_bioc(bioc);
-	btrfs_bio_counter_dec(fs_info);
+	btrfs_bio_counter_dec(fs_info, bbio_is_data(bbio));
 	/*
 	 * We have split the original bbio, now we have to end both the current
 	 * @bbio and remaining one, as the remaining one will never be submitted.
@@ -858,7 +867,7 @@ int btrfs_repair_bbio_failure(struct btrfs_bio *bbio, const struct bvec_iter *or
 	 * associated to its stripes that don't go away while we are doing the
 	 * read repair operation.
 	 */
-	btrfs_bio_counter_inc_blocked(fs_info);
+	btrfs_bio_counter_inc_blocked(fs_info, bbio_is_data(bbio));
 	ret = btrfs_map_repair_block(fs_info, &smap, logical, length, mirror_num);
 	if (ret < 0)
 		goto out_counter_dec;
@@ -900,7 +909,7 @@ int btrfs_repair_bbio_failure(struct btrfs_bio *bbio, const struct bvec_iter *or
 	ret = 0;
 
 out_counter_dec:
-	btrfs_bio_counter_dec(fs_info);
+	btrfs_bio_counter_dec(fs_info, bbio_is_data(bbio));
 	return ret;
 }
 
@@ -922,7 +931,7 @@ void btrfs_submit_repair_write(struct btrfs_bio *bbio, int mirror_num, bool dev_
 	ASSERT(!is_data_inode(bbio->inode));
 	ASSERT(bbio->is_scrub);
 
-	btrfs_bio_counter_inc_blocked(fs_info);
+	btrfs_bio_counter_inc_blocked(fs_info, bbio_is_data(bbio));
 	ret = btrfs_map_repair_block(fs_info, &smap, logical, length, mirror_num);
 	if (ret < 0)
 		goto fail;
@@ -935,7 +944,7 @@ void btrfs_submit_repair_write(struct btrfs_bio *bbio, int mirror_num, bool dev_
 	return;
 
 fail:
-	btrfs_bio_counter_dec(fs_info);
+	btrfs_bio_counter_dec(fs_info, bbio_is_data(bbio));
 	btrfs_bio_end_io(bbio, errno_to_blk_status(ret));
 }
 
diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 500a27b5de87..c0cd85c894db 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -751,13 +751,17 @@ int btrfs_dev_replace_by_ioctl(struct btrfs_fs_info *fs_info,
 }
 
 /*
- * blocked until all in-flight bios operations are finished.
+ * Block new data or metadata bios and wait for the in-flight ones.
+ *
+ * Data bios can need to read metadata, so block them first, and without
+ * chunk_mutex, as the owner of a tree lock can wait for it.
  */
-static void btrfs_rm_dev_replace_blocked(struct btrfs_fs_info *fs_info)
+static void btrfs_dev_replace_block(struct btrfs_fs_info *fs_info, bool data)
 {
-	set_bit(BTRFS_FS_STATE_DEV_REPLACING, &fs_info->fs_state);
+	set_bit(data ? BTRFS_FS_STATE_DEV_REPLACING_DATA : BTRFS_FS_STATE_DEV_REPLACING,
+		&fs_info->fs_state);
 	wait_event(fs_info->dev_replace.replace_wait, !percpu_counter_sum(
-		   &fs_info->dev_replace.bio_counter));
+		   &fs_info->dev_replace.bio_counter[data]));
 }
 
 /*
@@ -766,6 +770,7 @@ static void btrfs_rm_dev_replace_blocked(struct btrfs_fs_info *fs_info)
 static void btrfs_rm_dev_replace_unblocked(struct btrfs_fs_info *fs_info)
 {
 	clear_bit(BTRFS_FS_STATE_DEV_REPLACING, &fs_info->fs_state);
+	clear_bit(BTRFS_FS_STATE_DEV_REPLACING_DATA, &fs_info->fs_state);
 	wake_up(&fs_info->dev_replace.replace_wait);
 }
 
@@ -902,6 +907,8 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 		ret = btrfs_commit_transaction(trans);
 		WARN_ON(ret);
 
+		btrfs_dev_replace_block(fs_info, true);
+
 		/* Prevent write_all_supers() during the finishing procedure */
 		mutex_lock(&fs_devices->device_list_mutex);
 		/* Prevent new chunks being allocated on the source device */
@@ -910,6 +917,7 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 		if (!list_empty(&src_device->post_commit_list)) {
 			mutex_unlock(&fs_devices->device_list_mutex);
 			mutex_unlock(&fs_info->chunk_mutex);
+			btrfs_rm_dev_replace_unblocked(fs_info);
 		} else {
 			break;
 		}
@@ -921,7 +929,7 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 	 * after it, read old data from the source device, and write that data
 	 * to the target device.
 	 */
-	btrfs_rm_dev_replace_blocked(fs_info);
+	btrfs_dev_replace_block(fs_info, false);
 
 	down_write(&dev_replace->rwsem);
 	dev_replace->replace_state =
@@ -1349,23 +1357,25 @@ bool __pure btrfs_dev_replace_is_ongoing(struct btrfs_dev_replace *dev_replace)
 	return true;
 }
 
-void btrfs_bio_counter_sub(struct btrfs_fs_info *fs_info, s64 amount)
+void btrfs_bio_counter_dec(struct btrfs_fs_info *fs_info, bool data)
 {
-	percpu_counter_sub(&fs_info->dev_replace.bio_counter, amount);
+	percpu_counter_dec(&fs_info->dev_replace.bio_counter[data]);
 	cond_wake_up_nomb(&fs_info->dev_replace.replace_wait);
 }
 
-void btrfs_bio_counter_inc_blocked(struct btrfs_fs_info *fs_info)
+/* @data: a metadata read can be needed before btrfs_bio_counter_dec(). */
+void btrfs_bio_counter_inc_blocked(struct btrfs_fs_info *fs_info, bool data)
 {
+	const int bit = data ? BTRFS_FS_STATE_DEV_REPLACING_DATA :
+				   BTRFS_FS_STATE_DEV_REPLACING;
+
 	while (1) {
-		percpu_counter_inc(&fs_info->dev_replace.bio_counter);
-		if (likely(!test_bit(BTRFS_FS_STATE_DEV_REPLACING,
-				     &fs_info->fs_state)))
+		percpu_counter_inc(&fs_info->dev_replace.bio_counter[data]);
+		if (likely(!test_bit(bit, &fs_info->fs_state)))
 			break;
 
-		btrfs_bio_counter_dec(fs_info);
+		btrfs_bio_counter_dec(fs_info, data);
 		wait_event(fs_info->dev_replace.replace_wait,
-			   !test_bit(BTRFS_FS_STATE_DEV_REPLACING,
-				     &fs_info->fs_state));
+			   !test_bit(bit, &fs_info->fs_state));
 	}
 }
diff --git a/fs/btrfs/dev-replace.h b/fs/btrfs/dev-replace.h
index b35cecf388f2..e74de0a191e2 100644
--- a/fs/btrfs/dev-replace.h
+++ b/fs/btrfs/dev-replace.h
@@ -29,13 +29,8 @@ bool __pure btrfs_dev_replace_is_ongoing(struct btrfs_dev_replace *dev_replace);
 bool btrfs_finish_block_group_to_copy(struct btrfs_device *srcdev,
 				      struct btrfs_block_group *cache,
 				      u64 physical);
-void btrfs_bio_counter_inc_blocked(struct btrfs_fs_info *fs_info);
-void btrfs_bio_counter_sub(struct btrfs_fs_info *fs_info, s64 amount);
-
-static inline void btrfs_bio_counter_dec(struct btrfs_fs_info *fs_info)
-{
-	btrfs_bio_counter_sub(fs_info, 1);
-}
+void btrfs_bio_counter_inc_blocked(struct btrfs_fs_info *fs_info, bool data);
+void btrfs_bio_counter_dec(struct btrfs_fs_info *fs_info, bool data);
 
 
 #endif
diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 20302219fa4e..ba3877d602d5 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -1259,7 +1259,7 @@ void btrfs_free_fs_info(struct btrfs_fs_info *fs_info)
 	if (percpu_counter_initialized(em_counter))
 		ASSERT(percpu_counter_sum_positive(em_counter) == 0);
 	percpu_counter_destroy(em_counter);
-	percpu_counter_destroy(&fs_info->dev_replace.bio_counter);
+	percpu_counter_destroy_many(fs_info->dev_replace.bio_counter, 2);
 	btrfs_free_stripe_hash_table(fs_info);
 	btrfs_free_ref_cache(fs_info);
 	kfree(fs_info->balance_ctl);
@@ -3014,8 +3014,8 @@ static int init_mount_fs_info(struct btrfs_fs_info *fs_info, struct super_block
 	if (ret)
 		return ret;
 
-	ret = percpu_counter_init(&fs_info->dev_replace.bio_counter, 0,
-			GFP_KERNEL);
+	ret = percpu_counter_init_many(fs_info->dev_replace.bio_counter, 0,
+			GFP_KERNEL, 2);
 	if (ret)
 		return ret;
 
diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index 517078a89a29..8b0c9d261fe3 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -1433,7 +1433,7 @@ int btrfs_discard_extent(struct btrfs_fs_info *fs_info, u64 bytenr,
 	 * Avoid races with device replace and make sure the devices in the
 	 * stripes don't go away while we are discarding.
 	 */
-	btrfs_bio_counter_inc_blocked(fs_info);
+	btrfs_bio_counter_inc_blocked(fs_info, do_remap);
 	while (cur < end) {
 		struct btrfs_discard_stripe *stripes;
 		unsigned int num_stripes;
@@ -1480,7 +1480,7 @@ int btrfs_discard_extent(struct btrfs_fs_info *fs_info, u64 bytenr,
 			break;
 		cur += num_bytes;
 	}
-	btrfs_bio_counter_dec(fs_info);
+	btrfs_bio_counter_dec(fs_info, do_remap);
 	if (actual_bytes)
 		*actual_bytes = discarded_bytes;
 	return ret;
diff --git a/fs/btrfs/fs.h b/fs/btrfs/fs.h
index de6ddb474584..a8727404e89a 100644
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@ -137,6 +137,8 @@ enum {
 	 * or target device is being destroyed as part of a device replace
 	 */
 	BTRFS_FS_STATE_DEV_REPLACING,
+	/* Same as above, but only for bios which may read metadata. */
+	BTRFS_FS_STATE_DEV_REPLACING_DATA,
 	/* The btrfs_fs_info created for self-tests */
 	BTRFS_FS_STATE_DUMMY_FS_INFO,
 
@@ -382,7 +384,8 @@ struct btrfs_dev_replace {
 
 	struct btrfs_scrub_progress scrub_progress;
 
-	struct percpu_counter bio_counter;
+	/* In-flight bios, [1] for those which may read metadata. */
+	struct percpu_counter bio_counter[2];
 	wait_queue_head_t replace_wait;
 
 	struct task_struct *replace_task;
diff --git a/fs/btrfs/messages.c b/fs/btrfs/messages.c
index 2722751401b0..5a06d05e8edf 100644
--- a/fs/btrfs/messages.c
+++ b/fs/btrfs/messages.c
@@ -22,6 +22,7 @@ static const char fs_state_chars[] = {
 	[BTRFS_FS_STATE_TRANS_ABORTED]		= 'A',
 	[BTRFS_FS_STATE_LOG_REPLAY_ABORTED]	= 'O',
 	[BTRFS_FS_STATE_DEV_REPLACING]		= 'R',
+	[BTRFS_FS_STATE_DEV_REPLACING_DATA]	= 0,
 	[BTRFS_FS_STATE_DUMMY_FS_INFO]		= 0,
 	[BTRFS_FS_STATE_NO_DATA_CSUMS]		= 'C',
 	[BTRFS_FS_STATE_SKIP_META_CSUMS]	= 'S',
diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index c9da35635270..27ef7e59980a 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1868,8 +1868,10 @@ static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe, int mir
 			 * For RST cases, we need to manually split the bbio to
 			 * follow the RST boundary.
 			 */
+			btrfs_bio_counter_inc_blocked(fs_info, true);
 			ret = btrfs_map_block(fs_info, BTRFS_MAP_READ, logical,
 					      &stripe_len, &bioc, &io_stripe, &mirror);
+			btrfs_bio_counter_dec(fs_info, true);
 			btrfs_put_bioc(bioc);
 			if (ret < 0) {
 				if (ret != -ENODATA) {
@@ -2207,7 +2209,7 @@ static int scrub_raid56_cached_parity(struct scrub_ctx *sctx,
 	bio.bi_private = &io_done;
 	bio.bi_end_io = raid56_scrub_wait_endio;
 
-	btrfs_bio_counter_inc_blocked(fs_info);
+	btrfs_bio_counter_inc_blocked(fs_info, true);
 	ret = btrfs_map_block(fs_info, BTRFS_MAP_WRITE, full_stripe_start,
 			      &length, &bioc, NULL, NULL);
 	if (ret < 0)
@@ -2233,7 +2235,7 @@ static int scrub_raid56_cached_parity(struct scrub_ctx *sctx,
 	wait_for_completion_io(&io_done);
 	ret = blk_status_to_errno(bio.bi_status);
 out:
-	btrfs_bio_counter_dec(fs_info);
+	btrfs_bio_counter_dec(fs_info, true);
 	bio_uninit(&bio);
 	return ret;
 }

-- 
2.53.0

