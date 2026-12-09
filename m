Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792523;
	b=iCyc7Jn1DCd+YzmPOkiUWJ1qYhoxwaHf+X4jKCEVdh3d8uAvSDpGsMCIW4aecSCe6HWP
	 KPmWSJC1VV5i1/EsepLZSEcUtVsyLp+zanfJscLaa58BWdRuhHEhGYCBqX2zgYjodVIuC
	 9EcClgzjyFeISo3On17dm2961NktWsDcr3U8wB/0LmYwC20U4TOD8PVaF9gOBdKCBijNe
	 3LycA0t5Pa8NUIk4Y53usubr3zG6IfIZ++OwohGyqApVL1xeJzxzNY2mt0UV2spY0tmyP
	 Fq7T2QsmsXY3gqYk66pQQAdZ7BRkJUz98NOHkkN2gTBVmXrf4luDvifNHEI6qBho4vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792523;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=arhYbXY1w9NhbimMiibwYZRJkvUktA80lFgKPLbtQbU=;
	b=Eo0Znig+PFE7G/CvE3ZjMeoYNecMZG50hc5Pi6w7NkwShNGu0MO9EUgrQQfFax9Clk6p
	 CS8lS04RLqRs6phi4JKUDZvD9ojjSIb8vL/+W6kRZ34aNP1zS7g7/oSTX+t3LvAprtzS2
	 GRROy8PzBWpwWcA7PBXy+U4jO0mmfbiGnWV9zVPUt7RbCOUKdo8UzFf81+yJZpiPlanDx
	 oql5Fal4ZSVKrpHOXnvem9ceBektAdxxKOG02ImQds141V7q8gWc7LCLCaSaLVKYR4Kjt
	 E95nijlkmyxmIb1Z566m2anb4Dft+P1ins21rps3beQ+QpcUg60oXJDSNmjJQ3w6akQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=hhjP5gxL;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=hhjP5gxL;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74298606A31D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 05:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74298606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=hhjP5gxL;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=hhjP5gxL
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A4DC9228EF
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 05:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796792520; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=arhYbXY1w9NhbimMiibwYZRJkvUktA80lFgKPLbtQbU=;
	b=hhjP5gxLM/yfjd3HaOyCoIMUrlGmay4B3v/R65SFwPfWOTkaRPtOxY7LqT4aGpW0SzG9Jg
	LgU0VjDoEK2U0awC8Lrb8FonSmg8E2n5vNbFhCIzbSVWnXzRb3xA/fR4ilZREeunmKX83s
	AfyGFntqJchCY9XlhCLE7Jo3VBnm4c4=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796792520; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=arhYbXY1w9NhbimMiibwYZRJkvUktA80lFgKPLbtQbU=;
	b=hhjP5gxLM/yfjd3HaOyCoIMUrlGmay4B3v/R65SFwPfWOTkaRPtOxY7LqT4aGpW0SzG9Jg
	LgU0VjDoEK2U0awC8Lrb8FonSmg8E2n5vNbFhCIzbSVWnXzRb3xA/fR4ilZREeunmKX83s
	AfyGFntqJchCY9XlhCLE7Jo3VBnm4c4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 890FA134C6
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 05:01:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4UEkHcPgGGvuSAAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 05:01:59 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 2/2] btrfs: remove device in a single transaction
Date: Wed,  9 Dec 2026 15:31:33 +1030
Message-ID: <37c48f09e815952f2259a5f2b8e35cea9fc8a28b.1796789882.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796789882.git.wqu@suse.com>
References: <cover.1796789882.git.wqu@suse.com>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.998];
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

To fix the window:

- Add two undo_* parameters to btrfs_shrink_device()
  The new parameters, @undo_old_size and @undo_free_chunk_space_diff are
  utilized for the caller to revert the shrink if something went wrong.

  And only btrfs_rm_device() will pass those two parameters.

- Skip the device item update transaction in btrfs_shrink_device() if
  it's called from btrfs_rm_device()
  So that btrfs_rm_device() can remove the device item in one go,
  without leaving a window with 0 sized device item.

- Do extra revert inside btrfs_rm_device()
  If the shrink to zero succeeded but later we failed to start a
  transaction, we need to revert the device to the old size.

- Free the device after the final transaction is committed
  Since the shrink no longer commits, the running transaction can still
  refer to the device, e.g. dev_update_list, or the chunk maps of unused
  block groups pending discard with -o discard=sync.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/ioctl.c   |  2 +-
 fs/btrfs/volumes.c | 76 ++++++++++++++++++++++++++++++++++++++--------
 fs/btrfs/volumes.h |  3 +-
 3 files changed, 66 insertions(+), 15 deletions(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index fb9e18d4bdec..d11c13772381 100644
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
index 5cf870e95aac..ecdfc25f28f0 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -2348,6 +2348,24 @@ int btrfs_remove_dev_stat_item(struct btrfs_trans_handle *trans, u64 devid)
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
+	btrfs_update_per_profile_avail(fs_info);
+	mutex_unlock(&fs_info->chunk_mutex);
+}
+
 int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 		    struct btrfs_dev_lookup_args *args,
 		    struct file **bdev_file)
@@ -2357,6 +2375,10 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 	struct btrfs_fs_devices *cur_devices;
 	struct btrfs_fs_devices *fs_devices = fs_info->fs_devices;
 	u64 num_devices;
+	u64 old_total;
+	u64 old_size;
+	u64 free_chunk_space_diff;
+	u64 diff;
 	int ret = 0;
 	bool free_cur_devices = false;
 
@@ -2414,16 +2436,30 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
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
@@ -2523,12 +2559,21 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
 		}
 	}
 
+	/*
+	 * The current transaction can still refer to the device, e.g. through
+	 * dev_update_list, or the chunk maps of unused block groups waiting for
+	 * discard.  Only free the device after the transaction is committed.
+	 */
+	ret = btrfs_commit_transaction(trans);
+	if (ret < 0)
+		return ret;
+
 	synchronize_rcu();
 	btrfs_free_device(device);
 	if (free_cur_devices)
 		free_fs_devices(cur_devices);
 
-	return btrfs_commit_transaction(trans);
+	return ret;
 
 error_undo:
 	if (device->bdev)
@@ -5366,8 +5411,12 @@ int btrfs_cancel_balance(struct btrfs_fs_info *fs_info)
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
@@ -5526,6 +5575,15 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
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
@@ -5560,16 +5618,8 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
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

