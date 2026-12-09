Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854740;
	b=4t7xT1dJyJZ0cj7qvCMbnYYAGpLRk3QNnbRLPHUnV7E6aVz+AWS5M2HEDegxWwuM2mXj
	 v+l3GvOGQDRHp6ilElzwnFnAykgxgUqnYQpKYyQezvqEI0xLqhxlraR0/5qV6QVwWnGmf
	 frlo+8Cv1cWyE+J9aFQhNcN0nV/aWNpnzD8G2NjGWQvCpWIyFmASrgxfsJBXkmZ6oQVBp
	 rsj553wjGwWZXwr9qjwZRp4C7yHIKDct4IFVmHxoOVSpgpP+B1Ikcv3/KK7XkgLZzB7oq
	 mYqbfO/EiUIz3yM4GVA2fmtSAxIXjdXZpk3lWo4IsBl2NgMNjn1WqiYZ4MNL/6kT1XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854740;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=xMwdcgOcCSl9wCoIdVgCyazEWBbnLUfj37jsOiyx9Ec=;
	b=BPSFeQIrbG1xVQ89i8wYLR2+b5Yfk6h7LP2hHvd8dHd9qBf3w+LPo38NNS5vlq4MuUl/
	 cK9p16tJWVT1ojqFmbFX67yVQMUmoaCBkQNL9WAEuW0WNw6RlhbcmEW8f5HM5T87AeEQO
	 9UB03hOGqc7VpjvVStxsdr3Sjw2whK13lrnZXDpKHwlStW9I3986drhgpiqpIWKf8B6Fk
	 XGudSkeXDqvgPvYdyMJqjB3tbBHiE3uZdl6Q2kPJKDwBzQpc7AlGzkoP60v76K0EIe4S5
	 r2P7xK8pt9ZqqCZLXt3uHIq9zdlThH+ADbITfNf8isCHyuqNAqjvmzJYNSUKtdot9wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=BxE4Q4VM;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=UEyyX14o;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978D2606A339
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 22:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978D2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=BxE4Q4VM;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=UEyyX14o
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C64102208D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 22:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796854738; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xMwdcgOcCSl9wCoIdVgCyazEWBbnLUfj37jsOiyx9Ec=;
	b=BxE4Q4VMqxI3e8ff0b5OUEv8z/Q7A2Xg4gnjrIo4wmZrc7zaAaI+ns6E3H10iR/7lZA7sb
	3mPmiWzDPCW/D1yNgcJMdZUDNc6bhvvwzOvxsaTLLJUDuKwOjTYn8TwVXMWJIYd5iuqcHK
	yjHlMjgx0VKcom3OBvckwdTGAkoaMY8=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=UEyyX14o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796854737; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xMwdcgOcCSl9wCoIdVgCyazEWBbnLUfj37jsOiyx9Ec=;
	b=UEyyX14oIbdwiRrGUMy2LmUNZsbu2tHeQvpFLY9pw290ep/q/qS74coQbQcJYYyuweC79l
	3UJRtqwd+Q6Z3dOSXl2oPn1hCaDMQ35Wl2uZRaiikbI+w3oq7tZuuvuZjMVSIURH4pj1ct
	ffH3tzaC//BP/w7ybwmk3tzfjlBBDL8=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id ADC38134C6
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 22:18:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Rbx9L8zTGWv5VAAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 22:18:56 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 2/2] btrfs: remove device in a single transaction
Date: Thu, 10 Dec 2026 08:48:30 +1030
Message-ID: <b793f8338187f91a9c47b2c4568f70b9c9ef87a7.1796854438.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796854438.git.wqu@suse.com>
References: <cover.1796854438.git.wqu@suse.com>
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
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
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
X-Rspamd-Queue-Id: C64102208D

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

To fix the window, let btrfs_shrink_device() to skip the final device
update transaction. And let the caller, btrfs_rm_device() to do the
device update and dev item removal in one transaction.

There are some extra changes to support it:

- Add two undo_* parameters to btrfs_shrink_device()
  The new parameters, @undo_old_size and @undo_free_chunk_space_diff are
  utilized for the caller to revert the shrink if something went wrong.

  And only btrfs_rm_device() will pass those two parameters.

- Do extra revert inside btrfs_rm_device()
  If the shrink to zero succeeded but later we failed to start a
  transaction, we need to revert the device to the old size.

- Free the device after the final transaction is committed
  The running transaction can still refer to the device, e.g. through
  dev_update_list, or the chunk maps of unused block groups pending
  discard.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/ioctl.c   |  2 +-
 fs/btrfs/volumes.c | 89 ++++++++++++++++++++++++++++++++++++++--------
 fs/btrfs/volumes.h |  3 +-
 3 files changed, 77 insertions(+), 17 deletions(-)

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
index e7d3f7dd18a6..d904f0a32dc5 100644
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
@@ -2505,6 +2542,16 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 
 	*bdev_file = device->bdev_file;
 
+	ret = btrfs_commit_transaction(trans);
+	/*
+	 * The commit may have failed without waiting for the previous
+	 * transaction, which can still be discarding extents of the
+	 * device through the chunk maps of its unused block groups.
+	 * Wait for it as the device is going to be released.
+	 */
+	if (ret < 0)
+		btrfs_wait_for_commit(fs_info, 0);
+
 	/*
 	 * At this point, the device is zero sized and detached from the
 	 * devices list.  All that's left is to zero out the old supers and
@@ -2515,7 +2562,7 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 	 * ->open_mutex on the block device and it's dependencies.  Instead
 	 *  just flush the device and let the caller do the final bdev_release.
 	 */
-	if (test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state)) {
+	if (!ret && test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state)) {
 		btrfs_scratch_superblocks(fs_info, device);
 		if (device->bdev) {
 			sync_blockdev(device->bdev);
@@ -2523,12 +2570,20 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 		}
 	}
 
+	/*
+	 * If the commit failed, the device can still be queued in the
+	 * transaction's dev_update_list, which will be cleaned up later.
+	 */
+	mutex_lock(&fs_info->chunk_mutex);
+	list_del_init(&device->post_commit_list);
+	mutex_unlock(&fs_info->chunk_mutex);
+
 	synchronize_rcu();
 	btrfs_free_device(device);
 	if (free_cur_devices)
 		free_fs_devices(cur_devices);
 
-	return btrfs_commit_transaction(trans);
+	return ret;
 
 error_undo:
 	if (device->bdev)
@@ -5366,8 +5421,12 @@ int btrfs_cancel_balance(struct btrfs_fs_info *fs_info)
  * shrinking a device means finding all of the device extents past
  * the new size, and then following the back refs to the chunks.
  * The chunk relocation code actually frees the device extent
+ *
+ * If @undo_old_size and @undo_free_chunk_space_diff are not NULL, the caller is
+ * going to remove the device and must have @new_size as 0.
  */
-int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
+int btrfs_shrink_device(struct btrfs_device *device, u64 new_size,
+			u64 *undo_old_size, u64 *undo_free_chunk_space_diff)
 {
 	struct btrfs_fs_info *fs_info = device->fs_info;
 	struct btrfs_root *root = fs_info->dev_root;
@@ -5526,6 +5585,15 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
 	}
 
 	/* Shrinking succeeded, else we would be at "done". */
+	if (undo_old_size) {
+		ASSERT(new_size == 0);
+		ASSERT(undo_free_chunk_space_diff);
+		*undo_old_size = old_size;
+		*undo_free_chunk_space_diff = free_diff;
+		ret = 0;
+		goto done;
+	}
+
 	trans = btrfs_start_transaction(root, 0);
 	if (IS_ERR(trans)) {
 		ret = PTR_ERR(trans);
@@ -5560,17 +5628,8 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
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

