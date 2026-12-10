Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884014;
	b=JFuscSyPrEOOJeE0y00Pw8WwFc6EWJz9sD8hIf5BGGbEzoCE1pm/cnDEXFKfWi9KaxQj
	 iOoFTUSn+NqYJFUrGIUvE40V9s6gwBd2oiAFH7FPrIT+z8afjvzOJwnzo2yvKIA2AQaev
	 MvH1M5rtcuzCIhpp9PJ15jdbgXYPPzJ80CKmdpPRoWfEpFv/doDxiuGG+XP/ug3755rPO
	 gTaVSrYcZtcEKXkcYHl4o9/L4eINfXerATN9jbjJtzxP5W5M8/H/Ii2idfQfXgxtEGcte
	 B0Tu7caJ7Jzv2tM5jOsbPctBwLwUx5+/O0rY5AjCnVrmieWZyNof75mEyjBEzqKm7rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884014;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=7hasRwoJ32Lkcq8xx+GGCb9JB9wpVV8QYgowrSCWG5Q=;
	b=AtVCyjtkLzWqDF5pMtgafvQqdhOcJGjiU87Geg9X7yryq1QR1r+p+6p8O2A3J2UTZ8U/
	 K24O0MmkID/zt4sRcJZIpvO9n5bJ3EkCV3VcOj7FN7ss8uK0H2t8GbG653AFNJRWUMEYP
	 pcyQSwJkM0U9m3+oi9744dx2GeX7lh++YtwFi8rDtBNL80wn7UMzoRM5KUTyQ/8pt9VYV
	 Zpvk2jda8YaofdkdX9JxppAfDCMQSf+/gIyQ8a/Sm0uPUVbnbrYs0HMvEIrL2OqyH6XYh
	 iO53nBn25oQoClQDK3+qW/wqnoLsY4it87zwwQJuHP5VcT5uY5hNe/uLw9Li8UXhwxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DNYB8BhQ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DNYB8BhQ;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F180606A339
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 06:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F180606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DNYB8BhQ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DNYB8BhQ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3BA7F1F808
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 06:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796884012; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7hasRwoJ32Lkcq8xx+GGCb9JB9wpVV8QYgowrSCWG5Q=;
	b=DNYB8BhQCTNUjKi0Vm9TwOc3/cQbLJsRsVhgHnLzpwr9Q+DXVDbWvZ85NIe0JRXjFFhEwe
	rxl96cmik+DjO3ClTZHlEaXkM1/1GnDxr+YbUXQZQW6+a76iZv2lgVuZN5NZ9L+/O6NH7e
	WOj8yH4noQU6WgV/PP/H8xKQKEdhrAQ=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=DNYB8BhQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796884012; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7hasRwoJ32Lkcq8xx+GGCb9JB9wpVV8QYgowrSCWG5Q=;
	b=DNYB8BhQCTNUjKi0Vm9TwOc3/cQbLJsRsVhgHnLzpwr9Q+DXVDbWvZ85NIe0JRXjFFhEwe
	rxl96cmik+DjO3ClTZHlEaXkM1/1GnDxr+YbUXQZQW6+a76iZv2lgVuZN5NZ9L+/O6NH7e
	WOj8yH4noQU6WgV/PP/H8xKQKEdhrAQ=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 244E913527
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 06:26:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wf+wDSdGGmtdZwAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 06:26:50 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v6 2/2] btrfs: remove device in a single transaction
Date: Thu, 10 Dec 2026 16:56:29 +1030
Message-ID: <ccdcfc3919e6fbd56a0ab78601539a9b05a55872.1796883795.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796883795.git.wqu@suse.com>
References: <cover.1796883795.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 3BA7F1F808
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim,suse.com:email]
X-Spam-Score: -12.01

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
  behavior, so that nothing in the transaction refers to the device.

  The device item and the super block total_bytes are not changed by
  that commit, so the 0 sized device item is never committed.

- Avoid race with fsync() -> write_all_supers()
  There are two possible races:

  * Changing BTRFS_DEV_STATE_IN_FS_METADATA without protection
    This can make write_all_supers() to skip wait of a submitted write.

  * For failed super block writes, submitted writes are not properly
    waited

  Both cases can lead to the super block write endio to be executed
  after the device is freed.

  To avoid race:

  * Set clear BTRFS_DEV_STATE_IN_FS_METADATA bit with device_list_mutex
    held

  * Always wait all super devices before unlock device_list_mutex in
    write_all_supers()

  This ensures the deleted device won't have its super block submitted,
  and any submitted super writes will end before unlocking
  device_list_mutex, close the race with btrfs_rm_device().

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/disk-io.c | 39 ++++++++++++++-------
 fs/btrfs/ioctl.c   |  2 +-
 fs/btrfs/volumes.c | 87 +++++++++++++++++++++++++++++++++++++++-------
 fs/btrfs/volumes.h |  3 +-
 4 files changed, 104 insertions(+), 27 deletions(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index a7d81d04c773..077d796faa13 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4047,6 +4047,26 @@ static int wait_dev_supers(struct btrfs_device *device, int max_mirrors)
 	return errors < i ? 0 : -1;
 }
 
+static int wait_all_dev_supers(struct btrfs_fs_info *fs_info, int max_mirrors)
+{
+	struct btrfs_device *dev;
+	int total_errors = 0;
+
+	lockdep_assert_held(&fs_info->fs_devices->device_list_mutex);
+
+	list_for_each_entry(dev, &fs_info->fs_devices->devices, dev_list) {
+		if (unlikely(!dev->bdev))
+			continue;
+		if (!test_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &dev->dev_state) ||
+		    !test_bit(BTRFS_DEV_STATE_WRITEABLE, &dev->dev_state))
+			continue;
+
+		if (unlikely(wait_dev_supers(dev, max_mirrors)))
+			total_errors++;
+	}
+	return total_errors;
+}
+
 /*
  * endio for the write_dev_flush, this will wake anyone waiting
  * for the barrier when it is done
@@ -4261,6 +4281,12 @@ int write_all_supers(struct btrfs_trans_handle *trans)
 			total_errors++;
 	}
 	if (unlikely(total_errors > max_errors)) {
+		/*
+		 * A failed write_dev_supers() may still have a bio in flight,
+		 * which references the device. Wait for it before the device
+		 * can be removed and freed once the mutex is dropped.
+		 */
+		wait_all_dev_supers(fs_info, max_mirrors);
 		mutex_unlock(&fs_info->fs_devices->device_list_mutex);
 
 		/* FUA is masked off if unsupported and can't be the reason */
@@ -4269,18 +4295,7 @@ int write_all_supers(struct btrfs_trans_handle *trans)
 		return -EIO;
 	}
 
-	total_errors = 0;
-	list_for_each_entry(dev, head, dev_list) {
-		if (unlikely(!dev->bdev))
-			continue;
-		if (!test_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &dev->dev_state) ||
-		    !test_bit(BTRFS_DEV_STATE_WRITEABLE, &dev->dev_state))
-			continue;
-
-		ret = wait_dev_supers(dev, max_mirrors);
-		if (unlikely(ret))
-			total_errors++;
-	}
+	total_errors = wait_all_dev_supers(fs_info, max_mirrors);
 	mutex_unlock(&fs_info->fs_devices->device_list_mutex);
 	if (unlikely(total_errors > max_errors)) {
 		btrfs_abort_transaction(trans, -EIO);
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
index e7d3f7dd18a6..f2a1e4f51678 100644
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
@@ -2445,7 +2482,18 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 			bdev_allow_freeze(device->bdev);
 		return ret;
 	}
+	/*
+	 * Clear the bit under device_list_mutex, so that a concurrent
+	 * write_all_supers() from fsync sees the same state in both its submit
+	 * and wait loops.
+	 *
+	 * This must be done before btrfs_scrub_cancel_dev(): scrub refuses
+	 * to start on a device without IN_FS_METADATA, otherwise a new scrub
+	 * could start between the cancel and the bit clearing.
+	 */
+	mutex_lock(&fs_devices->device_list_mutex);
 	clear_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &device->dev_state);
+	mutex_unlock(&fs_devices->device_list_mutex);
 	btrfs_scrub_cancel_dev(device);
 
 	/*
@@ -2538,6 +2586,8 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 		list_add(&device->dev_alloc_list,
 			 &fs_devices->alloc_list);
 		device->fs_devices->rw_devices++;
+		/* The dev is added back for allocation, clear full flag. */
+		btrfs_clear_space_info_full(fs_info);
 		btrfs_update_per_profile_avail(fs_info);
 		mutex_unlock(&fs_info->chunk_mutex);
 	}
@@ -5366,8 +5416,15 @@ int btrfs_cancel_balance(struct btrfs_fs_info *fs_info)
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
@@ -5526,6 +5583,19 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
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
@@ -5560,17 +5630,8 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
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

