Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576801;
	b=WnlyNFlVgkrRU8woxdHqJswuueF6C/3QL4c2g85eRVllhoyMjAxqjb+yy9t8gWRtrgVK
	 KmC4QtmWtaqrt0wa9H5vz0JvJpIzpXIB2JYoqN8Hw2fhuIYrw7GfZNS28U8Nrz6xDf4LA
	 t96zB94dmnRum0oQdxMkqmgaP1KZueH6w1qKZ7QY0/5hVZGWDSU5QH5SQuTJTmW26o1wS
	 NmwErf3KbQAFJC/KBYLO5f/Y1YyPMF9F/SmfaobsonIs+f8tWiF2aIH9Dk8wt9XQPz4lC
	 mGaJMr1bYma/dsrmtVXKtJ3r8z/70urWi9GD+eABwsXTp3Cd+88nMz0qZaktR73z4sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8rflSc7UJy18jxzdRwru9wddQjZunNBUEPnop/FsxPg=;
	b=Xr/bDIhs90NLjHLomcVsiDbxTR5O3z9oh9SHuKMgrQBngwiFCMhI19rLhNly22IjjxsC
	 fqrAsePcxJrGmh1TC9SlPuqSPvAMKsCF99nLkt7wh0bP6QM6hzbO1bZpeVcUszyBLscjL
	 GmR3S/rgjtVooTdHwmt0GaP1AwktsYpoLXAv0bLQhCVJCcaKgy38sqtbeVZhLjPJ6bG6V
	 kP4zPBbGSI+/6rqx7V4SSUnetBYc/86IrutXjyOQh5d4GNPXdQXC8hDF4Ny/3eD1ejMxi
	 pWBIAsU7dEGT420tLs7xqgZkPXDHgAa0wTuF+3F37ixK/QBeCgF4nO5SaAvmXIfiqLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ea978SgY;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815F3606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 06:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ea978SgY
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so2707895eec.1
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576800; x=1798181600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8rflSc7UJy18jxzdRwru9wddQjZunNBUEPnop/FsxPg=;
        b=ea978SgYwSMWWMlrXlUrqCcs70aHxaPu7wNOeVo+czDRh+chA6wjl9wjHKDM6SKm2d
         t+VkeQ9PNa3Eex9inVClOCZep0QbMMXUAPeC8vdVsEYY7siM1aK4RYdb4QEjDTHr2TyM
         vnkZTHRNzDCVbSsDgMFv45CYrOiTtH1x4gY2glP0pEEFJw0X7vlQHP2x0KF/N8jNUGgW
         qhdsiYiahlSwzm6Z4h25Di/+C9e4rJYNg0EIMtba/nze/6ncWH2rqVfBX3HR2y4+aqew
         0dLSSC7KiafwWi18HL9Y6jG2dTvIp9rlRR6kgc7xDkUMCRZKxSzli/jqLDjaPOgd5ohA
         kB1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576800; x=1798181600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8rflSc7UJy18jxzdRwru9wddQjZunNBUEPnop/FsxPg=;
        b=2lmAeH548h8uISgmA1oLpfIfFa4gmYWRN1E6tN5ma/q3qqPbON1s2GQMfObuyFYwfc
         YzC/UmpByVsYKaIm/vwNDet89I3oWZeRSLCQ4cVx8CogannK/7hTxTJRxkPzaERdyx0+
         6Zuc/UAj4FAZcQoIWmxHueXoyPDf0QlhT82TAFs+R5tV+U7Cwx7SreGuGd+wN181m3iT
         baYOocUwkby3MuuC2Jvrb5BWfdcb5iREe2cAdDPNCmb2DJVuSROjQfuz4BFjh45waVd0
         0X4GE/6lZO2n+srD+dTNri5yKUEAN9uflRkZYY/vr56KVOoqjjQZTjhPjIGMp83Xm+H+
         f7jg==
X-Gm-Message-State: AB4q+uFK3MISbjYO24oVxkUQjlK5ZJjCdOAYT6xAHOi2eD/yCVS/nptu
	oKfme2H8lXKJgz+QM9sSRBzk69SLdm/3XZgxZ0Qt7j2QUjnM4RRKOHuMy/Eew09T
X-Gm-Gg: AZFdTZffE6RhiYxdhdyqGj5kcc+UB2vhPb+m3C0aIyA70UGvnJ723HXXh9E0BGLkoGl
	h7B6dW3AW6P7VzSDQeCQCAyJTy5d7eIHITMxqf0N0FpcyVvsRn/fMfn/gzhAaZMBBYnVKCKHlNl
	T5jRdNsxE5DewbGtWOpwhJxllwZ550szp7xO9m9GQCfZEwqj29gU46G1zZAz4wwlle28NHupqi9
	bGKRgGY5y8lTREcIqYhyhH58QXt5QoV2TKvLafMTHPH9h3ofygxixOO4dEqWphTMom4418QQAsI
	FINj/OkB8J1TihPCYhVyDHMf+lIh1b96bem7rLWr3sl4m7EgMD85K122M7iJVhkIiZ6BkxdCKZ4
	ktpuMJCVso03RXYsYMViNryMFoR8hFlHygPa3ObD8NnepMPUKPW/N5MASoOwvEjD9oUHfaSOTxd
	m1L37aJS5ZdYu159qYzt1R01LP7O4w9IURTHwaLi1o5L2xTdsTob8T4+CDZYrl5Pr8CMZAOHEaS
	vi90y1ZlPB644os5gKPfsPbVMonySqHUSVJzQhMXhXQ/iUHPyfTLS7uM+dRhxs/o2acaOKw9c+q
	P/3aQb0rSmZt7P+1XmcXDlsOQs55vCiXkbryF7ugNnhdwExAMPEeISfFYIA=
X-Received: by 2002:a05:7300:1483:b0:38a:5954:46c0 with SMTP id 5a478bee46e88-38a725f4eb6mr6059455eec.8.1797576800140;
        Thu, 17 Dec 2026 22:53:20 -0800 (PST)
Received: from localhost ([154.192.224.17])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a419f7f6csm27886111eec.10.2026.12.17.22.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:53:19 -0800 (PST)
From: Umer Saleem <umer.saleem.lke@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 1/5] btrfs: keep unused block groups when async discard cannot run
Date: Fri, 18 Dec 2026 11:53:02 +0500
Message-ID: <20261218065306.947057-2-umer.saleem.lke@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218065306.947057-1-umer.saleem.lke@gmail.com>
References: <20261218065306.947057-1-umer.saleem.lke@gmail.com>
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

btrfs_discard_queue_work() does nothing when discard cannot run
(SB_RDONLY or the running bit is clear) or for non-empty non-data-only
block groups. Callers then drop the unused_bgs reference after queueing,
so the block group ends up on neither list.

This happens on read-only remounts: btrfs_discard_resume() can punt
while SB_RDONLY is set, and btrfs_delete_unused_bgs() can requeue
untrimmed groups and drop the reference at the next label. The
flip_async tail has the same issue.

Make btrfs_discard_queue_work() report whether it queued the group.
Keep the group on unused_bgs or the retry list when queueing fails,
skip btrfs_discard_resume() while read-only, and fix up the
flip_async tail (clear the block group's read-only state and keep the
group on the retry list).

Fixes: 6e80d4f8c422d ("btrfs: handle empty block_group removal for async discard")
Cc: stable@vger.kernel.org # 7.4+
Signed-off-by: Umer Saleem <umer.saleem.lke@gmail.com>
---
 fs/btrfs/block-group.c | 14 ++++++++---
 fs/btrfs/discard.c     | 54 ++++++++++++++++++++++++++++++++++--------
 fs/btrfs/discard.h     |  2 +-
 3 files changed, 56 insertions(+), 14 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 3c8230e629f0..7c587fddbae4 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -1619,9 +1619,15 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 		    !btrfs_is_free_space_trimmed(block_group)) {
 			trace_btrfs_skip_unused_block_group(block_group);
 			up_write(&space_info->groups_sem);
-			/* Requeue if we failed because of async discard */
-			btrfs_discard_queue_work(&fs_info->discard_ctl,
-						 block_group);
+			/*
+			 * Requeue if we failed because of async discard. If discard
+			 * cannot run right now (e.g. while remounting read-only),
+			 * keep the block group on the retry list so it stays on
+			 * unused_bgs with its reference.
+			 */
+			if (!btrfs_discard_queue_work(&fs_info->discard_ctl,
+						      block_group))
+				btrfs_link_bg_list(block_group, &retry_list);
 			goto next;
 		}
 
@@ -1866,6 +1872,8 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 
 flip_async:
 	btrfs_end_transaction(trans);
+	btrfs_dec_block_group_ro(block_group);
+	btrfs_link_bg_list(block_group, &retry_list);
 	spin_lock(&fs_info->unused_bgs_lock);
 	list_splice_tail(&retry_list, &fs_info->unused_bgs);
 	spin_unlock(&fs_info->unused_bgs_lock);
diff --git a/fs/btrfs/discard.c b/fs/btrfs/discard.c
index c2f798683887..167573ca4f71 100644
--- a/fs/btrfs/discard.c
+++ b/fs/btrfs/discard.c
@@ -110,21 +110,23 @@ static void __add_to_discard_list(struct btrfs_discard_ctl *discard_ctl,
 		       get_discard_list(discard_ctl, block_group));
 }
 
-static void add_to_discard_list(struct btrfs_discard_ctl *discard_ctl,
+static bool add_to_discard_list(struct btrfs_discard_ctl *discard_ctl,
 				struct btrfs_block_group *block_group)
 {
 	if (!btrfs_is_block_group_data_only(block_group))
-		return;
+		return false;
 
 	if (!btrfs_run_discard_work(discard_ctl))
-		return;
+		return false;
 
 	spin_lock(&discard_ctl->lock);
 	__add_to_discard_list(discard_ctl, block_group);
 	spin_unlock(&discard_ctl->lock);
+
+	return true;
 }
 
-static void add_to_discard_unused_list(struct btrfs_discard_ctl *discard_ctl,
+static bool add_to_discard_unused_list(struct btrfs_discard_ctl *discard_ctl,
 				       struct btrfs_block_group *block_group)
 {
 	bool queued;
@@ -135,7 +137,7 @@ static void add_to_discard_unused_list(struct btrfs_discard_ctl *discard_ctl,
 
 	if (!btrfs_run_discard_work(discard_ctl)) {
 		spin_unlock(&discard_ctl->lock);
-		return;
+		return false;
 	}
 
 	list_del_init(&block_group->discard_list);
@@ -150,6 +152,8 @@ static void add_to_discard_unused_list(struct btrfs_discard_ctl *discard_ctl,
 		      &discard_ctl->discard_list[BTRFS_DISCARD_INDEX_UNUSED]);
 
 	spin_unlock(&discard_ctl->lock);
+
+	return true;
 }
 
 static bool remove_from_discard_list(struct btrfs_discard_ctl *discard_ctl,
@@ -392,20 +396,29 @@ void btrfs_discard_cancel_work(struct btrfs_discard_ctl *discard_ctl,
  * @block_group: block_group of interest
  *
  * Maintain the LRU order of the discard lists.
+ *
+ * Return: true if this call successfully queued or kept the block group on a
+ * discard list with the discard-list reference; false if it could not queue
+ * it. A false return does not guarantee the block group is off the discard
+ * lists, as it may still be on one from an earlier queueing.
  */
-void btrfs_discard_queue_work(struct btrfs_discard_ctl *discard_ctl,
+bool btrfs_discard_queue_work(struct btrfs_discard_ctl *discard_ctl,
 			      struct btrfs_block_group *block_group)
 {
+	bool queued;
+
 	if (!block_group || !btrfs_test_opt(block_group->fs_info, DISCARD_ASYNC))
-		return;
+		return false;
 
 	if (block_group_is_empty(block_group))
-		add_to_discard_unused_list(discard_ctl, block_group);
+		queued = add_to_discard_unused_list(discard_ctl, block_group);
 	else
-		add_to_discard_list(discard_ctl, block_group);
+		queued = add_to_discard_list(discard_ctl, block_group);
 
 	if (!delayed_work_pending(&discard_ctl->work))
 		btrfs_discard_schedule_work(discard_ctl, false);
+
+	return queued;
 }
 
 static void __btrfs_discard_schedule_work(struct btrfs_discard_ctl *discard_ctl,
@@ -731,19 +744,32 @@ void btrfs_discard_update_discardable(struct btrfs_block_group *block_group)
 void btrfs_discard_punt_unused_bgs_list(struct btrfs_fs_info *fs_info)
 {
 	struct btrfs_block_group *block_group, *next;
+	LIST_HEAD(keep_list);
 
 	spin_lock(&fs_info->unused_bgs_lock);
 	/* We enabled async discard, so punt all to the queue */
 	list_for_each_entry_safe(block_group, next, &fs_info->unused_bgs,
 				 bg_list) {
 		list_del_init(&block_group->bg_list);
-		btrfs_discard_queue_work(&fs_info->discard_ctl, block_group);
+		/*
+		 * If discard cannot be queued right now (e.g. the filesystem is
+		 * read-only, or the block group is non-empty and not data-only;
+		 * empty block groups are queued via the unused discard list),
+		 * keep the block group on unused_bgs with its reference instead
+		 * of dropping it.
+		 */
+		if (!btrfs_discard_queue_work(&fs_info->discard_ctl,
+					      block_group)) {
+			list_add_tail(&block_group->bg_list, &keep_list);
+			continue;
+		}
 		/*
 		 * This put is for the get done by btrfs_mark_bg_unused.
 		 * Queueing discard incremented it for discard's reference.
 		 */
 		btrfs_put_block_group(block_group);
 	}
+	list_splice_tail(&keep_list, &fs_info->unused_bgs);
 	spin_unlock(&fs_info->unused_bgs_lock);
 }
 
@@ -786,6 +812,14 @@ void btrfs_discard_resume(struct btrfs_fs_info *fs_info)
 		return;
 	}
 
+	/*
+	 * Discard cannot run while the filesystem is read-only. Leave the
+	 * unused block groups on their list so that a later read-write remount
+	 * can punt them.
+	 */
+	if (sb_rdonly(fs_info->sb))
+		return;
+
 	set_bit(BTRFS_FS_DISCARD_RUNNING, &fs_info->flags);
 
 	btrfs_discard_punt_unused_bgs_list(fs_info);
diff --git a/fs/btrfs/discard.h b/fs/btrfs/discard.h
index 2c5e85394092..5b5337a3664d 100644
--- a/fs/btrfs/discard.h
+++ b/fs/btrfs/discard.h
@@ -21,7 +21,7 @@ void btrfs_discard_check_filter(struct btrfs_block_group *block_group, u64 bytes
 /* Work operations */
 void btrfs_discard_cancel_work(struct btrfs_discard_ctl *discard_ctl,
 			       struct btrfs_block_group *block_group);
-void btrfs_discard_queue_work(struct btrfs_discard_ctl *discard_ctl,
+bool btrfs_discard_queue_work(struct btrfs_discard_ctl *discard_ctl,
 			      struct btrfs_block_group *block_group);
 void btrfs_discard_schedule_work(struct btrfs_discard_ctl *discard_ctl,
 				 bool override);
-- 
2.47.3

