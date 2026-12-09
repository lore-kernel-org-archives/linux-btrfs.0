Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859610;
	b=DAq0YKa2ZWYzaS11gnAJt+9mtM1ijqtF+YRchRWrBxMDJfrFPCQJKx9CA/wvL7kUtVgs
	 aFmqrHrF7dIUVUWIxCNdXd45vnPXAq1QZq+USWs9xKpdxDlqHAu3l+a3I68nN6oEs+z5L
	 tMnuLvwXB74xSsuYcsZyOxk2R49E94+2ZRbEwiO2z3N1AJETFr7ANlCiQBMPrbWsG2L7d
	 Ry+U0KxIyCNEWbzq+M8ewodtXTpAlNSPTzXUGhVFYMaHPo+F2ytukTXwqVWe5rrgWSJC/
	 BUM2VHsKhS0705soP9rWpL7h5a1VH9oFgN0UGkgx9A6ojI+pkF3UvcKCa9oej6/bwdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859610;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=jq0Zsi7/4Wmco4k9IkpEC7GIbgro1z4zEsIsqcKIbIc=;
	b=dcpUdoW+xwPiiyC6HyJ+IZGoC3H6BpHEDJfC45CLezjHrpMAx40OrXFj0YvOmoGOcOY9
	 Ve7TSZVzxzE54pNIku58uNbe3dwlS3c25Kf9zE0PS61PiRn/2Gx8WHEStp6zASFLHbYIk
	 c2X15MsF0bUq+6wRe+VrcnUUZxTDf3hpwx8JIv97Upo8Css9gV1QFs2msuonNXYi3g6p4
	 +uBxZtb/43F1UAuEX/jCtwIx1zOoBz1z07QsbvfLR7EMSqRpCJggv/wvnrquiP4/obyco
	 LDypIFTCvpfn5n2Ct5Aatq9mJ/m4GsqvBCRAd92satAiSZkdBA8zyKCdzAMpj/RVB5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="RxiWxja/";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=czsWd0P2;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFE7606A32D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 23:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFE7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=RxiWxja/;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=czsWd0P2
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DC1EA2223F
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 23:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796859608; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jq0Zsi7/4Wmco4k9IkpEC7GIbgro1z4zEsIsqcKIbIc=;
	b=RxiWxja/JAzM0dIZ2QV+v1S6KPWvYn8zG/C6Z0i30Q80k4GlQVguDdPhNQ1IKGxgLJNTZy
	6vBl8kiCt21Nrn82GsjqDn99TaVNdG0X5sxBevkShxxx13+6MlD+mbC35rijZXOYTYQKif
	nEIiLICzbQQkQ1AWrz4legiDE+EgsG4=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=czsWd0P2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796859607; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jq0Zsi7/4Wmco4k9IkpEC7GIbgro1z4zEsIsqcKIbIc=;
	b=czsWd0P2aXivkiMLWUmJUYwhR+SqRGqs/jppp6NkquTW/Qo1g488b98GgaIUzU6i8EYJ1m
	0o3xSMLnf3/RQQ45YTipvW+pK3EucpEU/b9egCfgvkRzF8IlvuR8Uc0NQVjE+Ixi5/12cS
	V2qfbH50ZXHt7gtKU3253KjM57kIOSg=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BAEE7134AB
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 23:40:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2EP/J9LmGWuxJgAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 23:40:06 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 2/2] btrfs: remove device in a single transaction
Date: Thu, 10 Dec 2026 10:09:44 +1030
Message-ID: <45ea706b400738320f11400d9649a172570d1ad7.1796859314.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796859314.git.wqu@suse.com>
References: <cover.1796859314.git.wqu@suse.com>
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
	FROM_HAS_DN(0.00)[];
	URIBL_BLOCKED(0.00)[suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email,suse.com:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: DC1EA2223F

Currently btrfs_rm_device() shrinks the device to 0 first, which commits
a transaction with the device item's total_bytes being 0, then starts
another transaction to remove the device item:

btrfs_rm_device()
|-btrfs_shrink_device(new_size = 0)
| |-btrfs_start_transaction()
| |-btrfs_update_device()
| | Now the total bytes is set to 0
| |
| \-btrfs_commit_transaction()
|
|-btrfs_start_transaction()
|-btrfs_rm_dev_item()
\-btrfs_commit_transaction()

If a power loss happened before the second transaction committed, the
device item will have 0 total_bytes on disk. The user needs to remove
such empty device again.

And this is the only reason why tree-checker has to accept 0 sized
device item.

To fix the window, let btrfs_shrink_device() skip the final device update
transaction, which is what writes the 0 total_bytes.  And let the caller,
btrfs_rm_device() to do the device update and dev item removal in one
transaction.

There are some extra changes to support it:

- Add two undo_* parameters to btrfs_shrink_device()
  The new parameters, @undo_old_size and @undo_free_chunk_space_diff are
  utilized for the caller to revert the shrink if something went wrong.

  And only btrfs_rm_device() will pass those two parameters.

- Do extra revert inside btrfs_rm_device()
  If the shrink to zero succeeded but later we failed to start a
  transaction, we need to revert the device to the old size.

- Still commit the transaction at the end of btrfs_shrink_device()
  The commit flushes the pending changes, following the chunk relocation
  behavior, so that nothing in the next transaction refers to the device.

  The device item and the super block total_bytes are not changed by
  that commit, so the 0 sized device item is never committed.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/ioctl.c   |  2 +-
 fs/btrfs/volumes.c | 74 ++++++++++++++++++++++++++++++++++++++--------
 fs/btrfs/volumes.h |  3 +-
 3 files changed, 64 insertions(+), 15 deletions(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index c85f874bfe06..2ff3f169f984 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -1177,7 +1177,7 @@ static noinline int btrfs_ioctl_resize(struct file *file,
 		ret = btrfs_grow_device(trans, device, new_size);
 		btrfs_commit_transaction(trans);
 	} else if (new_size < old_size) {
-		ret = btrfs_shrink_device(device, new_size);
+		ret = btrfs_shrink_device(device, new_size, NULL, NULL);
 	} /* equal, nothing need to do */
 
 	if (ret == 0 && new_size != old_size)
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index e7d3f7dd18a6..92de6a45336d 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -2348,6 +2348,25 @@ int btrfs_remove_dev_stat_item(struct btrfs_trans_handle *trans, u64 devid)
 	return 0;
 }
 
+static void undo_shrink_device(struct btrfs_device *device, u64 old_size,
+			       u64 free_chunk_space_diff)
+{
+	struct btrfs_fs_info *fs_info = device->fs_info;
+	u64 diff;
+
+	mutex_lock(&fs_info->chunk_mutex);
+	diff = round_down(old_size - btrfs_device_get_total_bytes(device),
+			  fs_info->sectorsize);
+	btrfs_device_set_total_bytes(device, old_size);
+	if (test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state)) {
+		device->fs_devices->total_rw_bytes += diff;
+		atomic64_add(free_chunk_space_diff, &fs_info->free_chunk_space);
+	}
+	btrfs_clear_space_info_full(fs_info);
+	btrfs_update_per_profile_avail(fs_info);
+	mutex_unlock(&fs_info->chunk_mutex);
+}
+
 int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 		    struct btrfs_dev_lookup_args *args,
 		    struct file **bdev_file)
@@ -2357,6 +2376,10 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 	struct btrfs_fs_devices *cur_devices;
 	struct btrfs_fs_devices *fs_devices = fs_info->fs_devices;
 	u64 num_devices;
+	u64 old_total;
+	u64 old_size;
+	u64 free_chunk_space_diff;
+	u64 diff;
 	int ret = 0;
 	bool free_cur_devices = false;
 
@@ -2414,16 +2437,30 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 		mutex_unlock(&fs_info->chunk_mutex);
 	}
 
-	ret = btrfs_shrink_device(device, 0);
+	ret = btrfs_shrink_device(device, 0, &old_size,
+				  &free_chunk_space_diff);
 	if (ret)
 		goto error_undo;
 
 	trans = btrfs_start_transaction(fs_info->chunk_root, 0);
 	if (IS_ERR(trans)) {
 		ret = PTR_ERR(trans);
+		undo_shrink_device(device, old_size, free_chunk_space_diff);
 		goto error_undo;
 	}
 
+	/*
+	 * btrfs_shrink_device() didn't touch the super block total_bytes, do it
+	 * in the same transaction removing the device item.
+	 */
+	mutex_lock(&fs_info->chunk_mutex);
+	old_total = btrfs_super_total_bytes(fs_info->super_copy);
+	diff = round_down(old_size, fs_info->sectorsize);
+	WARN_ON(diff > old_total);
+	btrfs_set_super_total_bytes(fs_info->super_copy,
+			round_down(old_total - diff, fs_info->sectorsize));
+	mutex_unlock(&fs_info->chunk_mutex);
+
 	ret = btrfs_rm_dev_item(trans, device);
 	if (unlikely(ret)) {
 		/* Any error in dev item removal is critical */
@@ -5366,8 +5403,15 @@ int btrfs_cancel_balance(struct btrfs_fs_info *fs_info)
  * shrinking a device means finding all of the device extents past
  * the new size, and then following the back refs to the chunks.
  * The chunk relocation code actually frees the device extent
+ *
+ * If @undo_old_size and @undo_free_chunk_space_diff are not NULL, the caller is
+ * going to remove the device and must have @new_size as 0.  In that case the
+ * on-disk device item and the super block total_bytes are not updated, the
+ * caller is responsible to do that in the same transaction that removes the
+ * device item.
  */
-int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
+int btrfs_shrink_device(struct btrfs_device *device, u64 new_size,
+			u64 *undo_old_size, u64 *undo_free_chunk_space_diff)
 {
 	struct btrfs_fs_info *fs_info = device->fs_info;
 	struct btrfs_root *root = fs_info->dev_root;
@@ -5526,6 +5570,19 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
 	}
 
 	/* Shrinking succeeded, else we would be at "done". */
+	if (undo_old_size) {
+		ASSERT(new_size == 0);
+		ASSERT(undo_free_chunk_space_diff);
+		*undo_old_size = old_size;
+		*undo_free_chunk_space_diff = free_diff;
+		/*
+		 * Flush all pending changes, like the chunk relocation, so that
+		 * nothing in the transaction refers to the device anymore.
+		 */
+		ret = btrfs_commit_current_transaction(root);
+		goto done;
+	}
+
 	trans = btrfs_start_transaction(root, 0);
 	if (IS_ERR(trans)) {
 		ret = PTR_ERR(trans);
@@ -5560,17 +5617,8 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
 	}
 done:
 	btrfs_free_path(path);
-	if (ret) {
-		mutex_lock(&fs_info->chunk_mutex);
-		btrfs_device_set_total_bytes(device, old_size);
-		if (test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state)) {
-			device->fs_devices->total_rw_bytes += diff;
-			atomic64_add(free_diff, &fs_info->free_chunk_space);
-		}
-		btrfs_clear_space_info_full(fs_info);
-		btrfs_update_per_profile_avail(fs_info);
-		mutex_unlock(&fs_info->chunk_mutex);
-	}
+	if (ret)
+		undo_shrink_device(device, old_size, free_diff);
 	return ret;
 }
 
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 3ccb0e0a271e..231f3ca37d67 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -773,7 +773,8 @@ int btrfs_grow_device(struct btrfs_trans_handle *trans,
 		      struct btrfs_device *device, u64 new_size);
 struct btrfs_device *btrfs_find_device(const struct btrfs_fs_devices *fs_devices,
 				       const struct btrfs_dev_lookup_args *args);
-int btrfs_shrink_device(struct btrfs_device *device, u64 new_size);
+int btrfs_shrink_device(struct btrfs_device *device, u64 new_size,
+			u64 *undo_old_size, u64 *undo_free_chunk_space_diff);
 int btrfs_init_new_device(struct btrfs_fs_info *fs_info, const char *path);
 struct file *btrfs_open_device_deny_freeze(struct btrfs_fs_info *fs_info,
 					   const char *path);
-- 
2.56.1

