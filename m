Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832413;
	b=EirrULk6yLzt1TGzAhcYJEfsX8fWLKfEWJnS+2ZdplwBl5qUUc4XniL5YYn6GQG1pV1K
	 A0iWqI2WSUKY94dy4U6Uo4UFmWtC88fzNpYERSHzvUsmbJ1v1EYz4E5DPgrBbT9Z9n+aW
	 g1O28Yg1EQ1pZFltEAaWE5kZh9b6Ac0xxatnWVc4TRCYs5nyiNdokjOOAppnZUFXRdOxz
	 d2a7fFTskUeoXkryRLQ3ua2pnHegK3BQkGsy0YqCjVBTOQjC6HbpgdCBewo8EE8KgZf16
	 gC/gEkKAmCtNyhka2h1tqgNFH1WK+HwpUyOzHyqYddBI//xhiPy+Ofo0LfRDwkDYcvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832413;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=nBWEDTz/FpDUSkKVgni5Pj/aIvZlpObGpiM/8QCy+JE=;
	b=gzmVG6mvngLu2oxSTm6fC5q2vA/vGahMWWD2dOwazXRylsaZxmx9SGxOCVSw8B638OHG
	 uBj+kMQLVBgiJ5PjqJ7dp5BMtVQk1Rz2curlR/YZi+OZsi07IN7DNt/dENnsbJ1BOes20
	 sRFY811qDnPbM8lR4kTaz3djZ7tJ+7pVhv08iUyM/Y7lrs2L7JglnRLeLTRJ/8rOd8kga
	 GLH45aI4zRmHBfuI6nntBPJ03KLTkREJnCxnlSQ46ZUxDdwFH/NeU0Nghu5nbSFkj3CgZ
	 CBbTr5XIPvgIw51+SpYgK56Kio8RJH4uJZb6pe+JK1R0qfqURdkdhc6oiy/XL3XKoQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NwwBmlSl;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NwwBmlSl;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42339606A333
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42339606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NwwBmlSl;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NwwBmlSl
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2C1A6226DA
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797832406; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nBWEDTz/FpDUSkKVgni5Pj/aIvZlpObGpiM/8QCy+JE=;
	b=NwwBmlSlhQ5ymXhT3dKiIn9mmjHRNf5dcs1IGSt55n89F2caKKL5wiY0q6UGr5gJS/WPdn
	um5dyaTdJchRoTBmU2EdgyecyBrdAZBlXzzS3NSWU+yosGp9HPcVyqFVUybZx2Z72gJ/hw
	e7qngytKT5W+e/bqaKJLS35TBHSn/A4=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797832406; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nBWEDTz/FpDUSkKVgni5Pj/aIvZlpObGpiM/8QCy+JE=;
	b=NwwBmlSlhQ5ymXhT3dKiIn9mmjHRNf5dcs1IGSt55n89F2caKKL5wiY0q6UGr5gJS/WPdn
	um5dyaTdJchRoTBmU2EdgyecyBrdAZBlXzzS3NSWU+yosGp9HPcVyqFVUybZx2Z72gJ/hw
	e7qngytKT5W+e/bqaKJLS35TBHSn/A4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 02B9C1339F
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id DFs5G8++KGuqLgAAD6G6ig:T4
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:24 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 3/3] btrfs: dev-replace: commit the canceled state before wiping the target device
Date: Mon, 21 Dec 2026 16:22:57 +1030
Message-ID: <2aea43e5ab371e941bc4c489536a44399f73885a.1797832239.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797832239.git.wqu@suse.com>
References: <cover.1797832239.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

When a dev-replace fails (e.g. scrub error),
btrfs_dev_replace_finishing() sets the replace state to
CANCELED but wipes the target device without committing the replace
item.

If a power loss happens after the wipe, the on-disk replace item
still shows STARTED, while the target device is gone, so the next mount
fails unless '-o degraded' is used, and the user has to cancel the
replace manually.

Committing the CANCELED state first with the target still in the device
list is not good either: write_all_supers() would write a superblock to
the target, so a failing target can abort a healthy fs.

Fix it by:

- Unlinking the target from the device list first
  So the transaction commit no longer writes superblocks (nor dev
  stats) to the target. The target is not referenced by the chunk tree,
  and with the CANCELED state no new writes are mirrored to it.

- Committing the CANCELED state

- Only wiping the target if the commit succeeded
  The target device is closed and freed in both cases. If the commit
  failed, mark the fs as error; the on-disk replace item still shows
  STARTED with an intact target, so the next mount resumes the replace.
  If the new replace item reached disk but the target was not wiped,
  the stale target is removed at the next mount.

This requires the previous patch "btrfs: dev-replace: remove stale
replace target at mount time"

Fixes: e93c89c1aaaa ("Btrfs: add new sources for device replace code")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/dev-replace.c | 19 +++++++++++++++++--
 fs/btrfs/volumes.c     | 37 +++++++++++++++++++++++++++----------
 fs/btrfs/volumes.h     |  2 ++
 3 files changed, 46 insertions(+), 12 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 75341c21716e..d666862f3623 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -974,15 +974,30 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 error:
 		up_write(&dev_replace->rwsem);
 		mutex_unlock(&fs_info->chunk_mutex);
+		btrfs_unlink_replace_tgtdev(tgt_device);
 		mutex_unlock(&fs_devices->device_list_mutex);
+
+		trans = btrfs_start_transaction(fs_info->tree_root, 0);
+		if (IS_ERR(trans))
+			ret = PTR_ERR(trans);
+		else
+			ret = btrfs_commit_transaction(trans);
 		btrfs_rm_dev_replace_blocked(fs_info);
-		if (tgt_device)
-			btrfs_destroy_dev_replace_tgtdev(tgt_device, true);
+		/*
+		 * Only wipe the target if the canceled state is committed,
+		 * otherwise the next mount will fail due to the missing
+		 * target device.
+		 */
+		if (!ret)
+			btrfs_scratch_superblocks(fs_info, tgt_device);
+		btrfs_free_replace_tgtdev(tgt_device, true);
 		/* The source stays a member; re-allow freezing it. */
 		if (src_device->bdev)
 			bdev_allow_freeze(src_device->bdev);
 		btrfs_rm_dev_replace_unblocked(fs_info);
 		mutex_unlock(&dev_replace->lock_finishing_cancel_unmount);
+		if (ret)
+			goto fs_error;
 
 		return scrub_ret;
 	}
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 2848d25684f7..3611206fe0f8 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -2620,21 +2620,41 @@ static void unlink_replace_tgtdev(struct btrfs_device *tgtdev)
 	list_del_rcu(&tgtdev->dev_list);
 }
 
+/*
+ * Remove the replace target from the device list, so that later transaction
+ * commits no longer write superblocks to it.
+ */
+void btrfs_unlink_replace_tgtdev(struct btrfs_device *tgtdev)
+{
+	lockdep_assert_held(&tgtdev->fs_info->fs_devices->device_list_mutex);
+
+	btrfs_sysfs_remove_device(tgtdev);
+	unlink_replace_tgtdev(tgtdev);
+}
+
+/*
+ * Free a replace target already unlinked by btrfs_unlink_replace_tgtdev().
+ *
+ * @allow_freeze:	undo the freeze deny taken when the replace started or resumed
+ */
+void btrfs_free_replace_tgtdev(struct btrfs_device *tgtdev, bool allow_freeze)
+{
+	btrfs_close_bdev(tgtdev, allow_freeze);
+	synchronize_rcu();
+	btrfs_free_device(tgtdev);
+}
+
 void btrfs_destroy_dev_replace_tgtdev(struct btrfs_device *tgtdev,
 				      bool allow_freeze)
 {
 	struct btrfs_fs_devices *fs_devices = tgtdev->fs_info->fs_devices;
 
 	mutex_lock(&fs_devices->device_list_mutex);
-	btrfs_sysfs_remove_device(tgtdev);
-	unlink_replace_tgtdev(tgtdev);
+	btrfs_unlink_replace_tgtdev(tgtdev);
 	mutex_unlock(&fs_devices->device_list_mutex);
 
 	btrfs_scratch_superblocks(tgtdev->fs_info, tgtdev);
-
-	btrfs_close_bdev(tgtdev, allow_freeze);
-	synchronize_rcu();
-	btrfs_free_device(tgtdev);
+	btrfs_free_replace_tgtdev(tgtdev, allow_freeze);
 }
 
 /*
@@ -2656,10 +2676,7 @@ void btrfs_free_stale_replace_tgtdev(struct btrfs_device *tgtdev)
 
 	if (test_bit(BTRFS_DEV_STATE_WRITEABLE, &tgtdev->dev_state))
 		btrfs_scratch_superblocks(fs_info, tgtdev);
-
-	btrfs_close_bdev(tgtdev, false);
-	synchronize_rcu();
-	btrfs_free_device(tgtdev);
+	btrfs_free_replace_tgtdev(tgtdev, false);
 }
 
 /*
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 31725d1fa08f..1ea7d66a8479 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -797,6 +797,8 @@ int btrfs_init_writeback_bio_size(struct btrfs_fs_info *fs_info);
 int btrfs_run_dev_stats(struct btrfs_trans_handle *trans);
 void btrfs_rm_dev_replace_remove_srcdev(struct btrfs_device *srcdev);
 void btrfs_rm_dev_replace_free_srcdev(struct btrfs_device *srcdev);
+void btrfs_unlink_replace_tgtdev(struct btrfs_device *tgtdev);
+void btrfs_free_replace_tgtdev(struct btrfs_device *tgtdev, bool allow_freeze);
 void btrfs_destroy_dev_replace_tgtdev(struct btrfs_device *tgtdev,
 				      bool allow_freeze);
 void btrfs_free_stale_replace_tgtdev(struct btrfs_device *tgtdev);
-- 
2.56.1

