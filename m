Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832413;
	b=TRxbZN8sHa+GPwqjSiCp35Zcgc/Uv9g8/d/ORDdBTbqeOA417GDsMUkijztTKjqqs+kZ
	 cEE5EoAHe+2in7vETWa2VDNdNGy739PqppA2CYMkaaPoaCxbXV3azPs9Hn/f+0FKkTnxn
	 LNKLWvBHRK8n3SwgoBVW12BZB9hcIH/mR3qAyzMF7v7gXNS3bH08zEB9ANvUL5FYyheeV
	 hrwTVeO5Ao4kJwieJartzGjb23lts0jJ52q0JstOi4d2hJydeM7ADLgw4VAJGl2r2rG/D
	 JIRbVUUIKKUfxw2P8xutxgAeG/jFgDQfv0Z2tJfFjz79i1ttnfk6z8ZwCDilgUKsOOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832413;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=TaxF2VboIkVk67wbQ3kPMtZyBX5bP6IIpxUvf6NvMOE=;
	b=ZSfp3WsaW3/WCFoLZNjaUUl6Fj8cFTpFKUPkPhXE3moHudVazI5LxTYDV37+jjI8+SZr
	 tRvvWsVR66s+CJ6oKkbHYi7zNCCzaVGTvfJDyod+occ00bD2yg1rnOBU6bft5cIwTyoCa
	 k4oHG0Bt0/+ioPMpTov6CxC25h0s00A8WlZKs40bLZgVvvTYoB5NCb4FV0sHTEnec1Bpy
	 q5AcV3ObEbcoxsbDiOqx0IrTjNF7H8kdXDupvvZyGUrF2e/Pq7yIyRpdSxS6PgEp1yynm
	 V2xMdWiKKsWxyiWd+qy3/QnGNDfvRVP1ftygZPIynW4G3swwp/VCf/VVhDAWAnwlGAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="U8eaA/uf";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="U8eaA/uf";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE4A606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=U8eaA/uf;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=U8eaA/uf
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5D4EC1F74C
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797832404; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TaxF2VboIkVk67wbQ3kPMtZyBX5bP6IIpxUvf6NvMOE=;
	b=U8eaA/ufPV80itiLNkiVua1cAKKhxTtxB/O1s+vLCpWu2c1ZDCt4yfxGE8Gxl0a/umCGfe
	NHp6K3XG8Ks1TeXuLYZhqX8nXqF+53AOUmgrtsIvFPT2DOCZAfDNFFB+CLLeuPcdbax0sl
	kCyK89T2Lp6JOxZWPkCtD6wFjh+WTTc=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b="U8eaA/uf"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797832404; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TaxF2VboIkVk67wbQ3kPMtZyBX5bP6IIpxUvf6NvMOE=;
	b=U8eaA/ufPV80itiLNkiVua1cAKKhxTtxB/O1s+vLCpWu2c1ZDCt4yfxGE8Gxl0a/umCGfe
	NHp6K3XG8Ks1TeXuLYZhqX8nXqF+53AOUmgrtsIvFPT2DOCZAfDNFFB+CLLeuPcdbax0sl
	kCyK89T2Lp6JOxZWPkCtD6wFjh+WTTc=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5DC351339F
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id DFs5G8++KGuqLgAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:23 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 2/3] btrfs: dev-replace: remove stale replace target at mount time
Date: Mon, 21 Dec 2026 16:22:56 +1030
Message-ID: <03c52188d0fa6393c37c1f5fb66ed4750026704c.1797832239.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 5D4EC1F74C
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DKIM_TRACE(0.00)[suse.com:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,suse.com:dkim]
X-Spam-Level: 
X-Spam-Score: -12.01

If there is a replace target device (devid 0) but the replace item shows
no running replace (NEVER_STARTED/FINISHED/CANCELED), btrfs_init_dev_replace()
fails the mount with -EUCLEAN, and the user has to run
'btrfs device scan --forget' and wipe the device manually.

This is a little overkilled, as if there is no running replace, the fs
should never refer to devid 0.
There is no device item in chunk tree, and no duplication to devid 0
during writeback either, as there is no running replace.

Instead of rejecting such fs, unlink the stale device and wipe the super
block if it's a RW mount.

There is a special case, if the seed fs has a replace target device, we
must reject the mount.
Such case should be rejected at btrfstune time, but we still need to
reject it to avoid screwing up the open_devices/num_devices accounting.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/dev-replace.c | 25 +++++++++--------
 fs/btrfs/volumes.c     | 62 +++++++++++++++++++++++++++++++++---------
 fs/btrfs/volumes.h     |  1 +
 3 files changed, 64 insertions(+), 24 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 42a2df9b1556..75341c21716e 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -79,6 +79,7 @@ int btrfs_init_dev_replace(struct btrfs_fs_info *fs_info)
 	BTRFS_PATH_AUTO_FREE(path);
 	int item_size;
 	struct btrfs_dev_replace_item *ptr;
+	struct btrfs_device *tgtdev;
 	u64 src_devid;
 
 	if (!dev_root)
@@ -154,18 +155,20 @@ int btrfs_init_dev_replace(struct btrfs_fs_info *fs_info)
 	case BTRFS_IOCTL_DEV_REPLACE_STATE_NEVER_STARTED:
 	case BTRFS_IOCTL_DEV_REPLACE_STATE_FINISHED:
 	case BTRFS_IOCTL_DEV_REPLACE_STATE_CANCELED:
-		/*
-		 * We don't have an active replace item but if there is a
-		 * replace target, fail the mount.
-		 */
-		if (unlikely(btrfs_find_device(fs_info->fs_devices, &args))) {
-			btrfs_err(fs_info,
-"replace without active item, run 'device scan --forget' on the target device");
-			ret = -EUCLEAN;
-		} else {
-			dev_replace->srcdev = NULL;
-			dev_replace->tgtdev = NULL;
+		/* A leftover replace target, we can safely unlink it. */
+		tgtdev = btrfs_find_device(fs_info->fs_devices, &args);
+		if (tgtdev) {
+			if (unlikely(tgtdev->fs_devices->seeding)) {
+				btrfs_err(fs_info,
+				"invalid seed fs with replace target device");
+				return -EUCLEAN;
+			}
+			btrfs_warn(fs_info, "removing stale replace target device %s",
+				   btrfs_dev_name(tgtdev));
+			btrfs_free_stale_replace_tgtdev(tgtdev);
 		}
+		dev_replace->srcdev = NULL;
+		dev_replace->tgtdev = NULL;
 		break;
 	case BTRFS_IOCTL_DEV_REPLACE_STATE_STARTED:
 	case BTRFS_IOCTL_DEV_REPLACE_STATE_SUSPENDED:
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index b93fba0000c3..2848d25684f7 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -1085,8 +1085,8 @@ static void __btrfs_free_extra_devids(struct btrfs_fs_devices *fs_devices,
 		}
 
 		/*
-		 * We have already validated the presence of BTRFS_DEV_REPLACE_DEVID,
-		 * in btrfs_init_dev_replace() so just continue.
+		 * BTRFS_DEV_REPLACE_DEVID is handled later in
+		 * btrfs_init_dev_replace(), once the replace item is read.
 		 */
 		if (device->devid == BTRFS_DEV_REPLACE_DEVID)
 			continue;
@@ -2599,24 +2599,35 @@ void btrfs_rm_dev_replace_free_srcdev(struct btrfs_device *srcdev)
 	mutex_unlock(&uuid_mutex);
 }
 
+static void unlink_replace_tgtdev(struct btrfs_device *tgtdev)
+{
+	struct btrfs_fs_devices *fs_devices = tgtdev->fs_info->fs_devices;
+
+	lockdep_assert_held(&fs_devices->device_list_mutex);
+
+	ASSERT(tgtdev->devid == BTRFS_DEV_REPLACE_DEVID);
+
+	/*
+	 * Replace target is never accounted in rw_devices nor added to
+	 * alloc_list. So only reduce open_devices and num_devices.
+	 */
+	if (tgtdev->bdev)
+		fs_devices->open_devices--;
+	fs_devices->num_devices--;
+
+	btrfs_assign_next_active_device(tgtdev, NULL);
+
+	list_del_rcu(&tgtdev->dev_list);
+}
+
 void btrfs_destroy_dev_replace_tgtdev(struct btrfs_device *tgtdev,
 				      bool allow_freeze)
 {
 	struct btrfs_fs_devices *fs_devices = tgtdev->fs_info->fs_devices;
 
 	mutex_lock(&fs_devices->device_list_mutex);
-
 	btrfs_sysfs_remove_device(tgtdev);
-
-	if (tgtdev->bdev)
-		fs_devices->open_devices--;
-
-	fs_devices->num_devices--;
-
-	btrfs_assign_next_active_device(tgtdev, NULL);
-
-	list_del_rcu(&tgtdev->dev_list);
-
+	unlink_replace_tgtdev(tgtdev);
 	mutex_unlock(&fs_devices->device_list_mutex);
 
 	btrfs_scratch_superblocks(tgtdev->fs_info, tgtdev);
@@ -2626,6 +2637,31 @@ void btrfs_destroy_dev_replace_tgtdev(struct btrfs_device *tgtdev,
 	btrfs_free_device(tgtdev);
 }
 
+/*
+ * Remove a replace target device found at mount time without a running
+ * replace.
+ *
+ * Called before sysfs is set up, and the device never had its freeze denied.
+ */
+void btrfs_free_stale_replace_tgtdev(struct btrfs_device *tgtdev)
+{
+	struct btrfs_fs_info *fs_info = tgtdev->fs_info;
+	struct btrfs_fs_devices *fs_devices = fs_info->fs_devices;
+
+	mutex_lock(&uuid_mutex);
+	mutex_lock(&fs_devices->device_list_mutex);
+	unlink_replace_tgtdev(tgtdev);
+	mutex_unlock(&fs_devices->device_list_mutex);
+	mutex_unlock(&uuid_mutex);
+
+	if (test_bit(BTRFS_DEV_STATE_WRITEABLE, &tgtdev->dev_state))
+		btrfs_scratch_superblocks(fs_info, tgtdev);
+
+	btrfs_close_bdev(tgtdev, false);
+	synchronize_rcu();
+	btrfs_free_device(tgtdev);
+}
+
 /*
  * Populate args from device at path.
  *
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 3ccb0e0a271e..31725d1fa08f 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -799,6 +799,7 @@ void btrfs_rm_dev_replace_remove_srcdev(struct btrfs_device *srcdev);
 void btrfs_rm_dev_replace_free_srcdev(struct btrfs_device *srcdev);
 void btrfs_destroy_dev_replace_tgtdev(struct btrfs_device *tgtdev,
 				      bool allow_freeze);
+void btrfs_free_stale_replace_tgtdev(struct btrfs_device *tgtdev);
 void btrfs_free_device(struct btrfs_device *device);
 unsigned long btrfs_full_stripe_len(struct btrfs_fs_info *fs_info,
 				    u64 logical);
-- 
2.56.1

