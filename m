Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669473;
	b=ol7BgROS8lQTtgTAztJs5up/zcDdPQ6z2eK6K38XWYJT3G+drIrewhTGkjpuAePMKWWE
	 gpvWsm0iAlwHHtnYu+OsdlDTMwB9+vVEqqTQoOPoVhx2DgUPlfmlpctxJ0sKlknlRhiZM
	 FKNnbdEonBkZEGMzukxNIIlx6EDUUj2xkBNNW7ARAdS0grdptcNQ7JTJrl9IgT1NWblcz
	 +YreSveNUfqf8RioDS7gvOhDvnZp3viBP8OgjAYMxsyQG6NaWp/esSC+/+RaGcAaviF5B
	 piblXUSlSM2SiQAlr+V0eDJu0ddozu9kSy5R9FoSsvm8AbojUxIiIjFOJk2q9w61M6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669473;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=I6opPGV53XyILNA8eNsauhVNuAgW9RKS+bCDcO3z6TY=;
	b=D/RmoAWnEXSSe65/Tav8cTR1ng7sG/UWtyhhOn/4voIqr6BCXyUySNSBenr0xYI8ct0i
	 /NNJzl2pF/iY9AygEVL0s7S3PyIxwlQ2aVUds1yUrX5bNm4TllqN/GBJB5ks2CYeQBA5e
	 feXGX9lMEIr23gWkKorR1TKOhkF0iUhw2XVt64CsEinaUGhWP/pr6oIoVCcXbxyMAhA4H
	 qm/rECVf3KZ3riBVHdgGTbZPUpzHwhSqtH5lzCMcZK/heLXphoOCc7D3rKRDdlfXSLEuB
	 5dRHMAhJPliHNrrS8J2AoCHQFG8GOaCqOnCdkMhEL9PfFUf+jfbp5JQZajOab/UHxdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=f61NgXfo;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=f61NgXfo;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69001606A338
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69001606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=f61NgXfo;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=f61NgXfo
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id BADCD223C9
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797669470; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I6opPGV53XyILNA8eNsauhVNuAgW9RKS+bCDcO3z6TY=;
	b=f61NgXfo+lVk7NgQjj/tVdzx3AqDShZFkLRAIlMu91FVTNI84UAyq9nEVR2O7GDRu8iIp6
	bXMOPWjuNn3C0EKwadC+WQKHVav/0RI8Bblq3svMTNrN0dc+T6qVEUkWIKWZLMHw0wj2DR
	3Bjp7fwPQpygeEnn15DtZxvf+lbGDhE=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797669470; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I6opPGV53XyILNA8eNsauhVNuAgW9RKS+bCDcO3z6TY=;
	b=f61NgXfo+lVk7NgQjj/tVdzx3AqDShZFkLRAIlMu91FVTNI84UAyq9nEVR2O7GDRu8iIp6
	bXMOPWjuNn3C0EKwadC+WQKHVav/0RI8Bblq3svMTNrN0dc+T6qVEUkWIKWZLMHw0wj2DR
	3Bjp7fwPQpygeEnn15DtZxvf+lbGDhE=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 831841363A
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id qII6O1dCJmusdAAAD6G6ig:T4
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:49 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v4 3/3] btrfs: dev-replace: shorten the lifespan of replace_task
Date: Sat, 19 Dec 2026 19:07:11 +1030
Message-ID: <a7601737da06f8ef597d353adb48c02730ca6bbe.1797668939.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797668939.git.wqu@suse.com>
References: <cover.1797668939.git.wqu@suse.com>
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email,sashiko.dev:url];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

There are several involved error paths, that we can error out without
resetting replace_task back to NULL:

- A running dev-replace in btrfs_dev_replace_start()
  This is impossible to hit, as dev-replace is an exclusive operation,
  meaning new dev-replace request will fail immediately without reaching
  btrfs_dev_replace_by_ioctl().

- The btrfs_start_transaction() call failed in btrfs_dev_replace_start()
  Possible but not common

- The dev-replace is suspended in btrfs_dev_replace_finishing()
  This happens when remounting a btrfs read-only with a running replace,
  or during unmount.

  btrfs_dev_replace_suspend_for_unmount() is the only call site changing
  replace_state for a running replace, other than
  btrfs_dev_replace_finishing().

  btrfs_dev_replace_suspend_for_unmount() only changed replace_state to
  SUSPENDED, but the running replace is still running.
  It's the later btrfs_scrub_cancel() that really waits for the running
  replace to finish and handle the suspended case.

  But for this suspended case, we do not reset replace_task.

- A new error hit inside btrfs_dev_replace_finishing()
  We can hit errors inside btrfs_dev_replace_finishing() itself, like
  failed to run delalloc roots or start a new transaction.

  In that case, replace_task is only cleared when the replace finished
  without any error.

- Resume dev-replace never set replace_task
  Thus a resumed dev-replace on a RST filesystem can still hit the
  recursive dev_replace->rwsem locking.

This can result in the replace_task check inside btrfs_map_block() to be
incorrectly triggered, not taking dev_replace->rwsem, thus not properly
protected against the running dev-replace state changes.

Fix all those problems by only setting replace_task just before
btrfs_scrub_dev() and resetting it just after, so that no extra cleanup
is needed for any error path.

Since we're here, also use a single bool inside btrfs_map_block() to
determine if we need to skip the rwsem, other than open-code 3 times.

This is reported by Sashiko, which found the existing bug during review
of another patch, and since the bug is an existing one, it's not shown in
the summary, but only in the detail page.

Link: https://sashiko.dev/#/patchset/tencent_853134544C3CE88A219EEB21346E2510D308%40qq.com
Fixes: 8cca35cb29f8 ("btrfs: don't take dev_replace rwsem on task already holding it")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/dev-replace.c | 7 +++++--
 fs/btrfs/volumes.c     | 7 ++++---
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index fee6d7c9f8cd..d3e02dd96076 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -643,7 +643,6 @@ static int btrfs_dev_replace_start(struct btrfs_fs_info *fs_info,
 		goto leave;
 
 	down_write(&dev_replace->rwsem);
-	dev_replace->replace_task = current;
 	switch (dev_replace->replace_state) {
 	case BTRFS_IOCTL_DEV_REPLACE_STATE_NEVER_STARTED:
 	case BTRFS_IOCTL_DEV_REPLACE_STATE_FINISHED:
@@ -710,10 +709,12 @@ static int btrfs_dev_replace_start(struct btrfs_fs_info *fs_info,
 	ret = btrfs_commit_transaction(trans);
 	WARN_ON(ret);
 
+	WRITE_ONCE(dev_replace->replace_task, current);
 	/* the disk copy procedure reuses the scrub code */
 	ret = btrfs_scrub_dev(fs_info, src_device->devid, 0,
 			      btrfs_device_get_total_bytes(src_device),
 			      &dev_replace->scrub_progress, false, true);
+	WRITE_ONCE(dev_replace->replace_task, NULL);
 
 	ret = btrfs_dev_replace_finishing(fs_info, ret);
 	if (ret == -EINPROGRESS)
@@ -1009,7 +1010,6 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 	list_add(&tgt_device->dev_alloc_list, &fs_devices->alloc_list);
 	fs_devices->rw_devices++;
 
-	dev_replace->replace_task = NULL;
 	up_write(&dev_replace->rwsem);
 	btrfs_rm_dev_replace_blocked(fs_info);
 
@@ -1328,10 +1328,13 @@ static int btrfs_dev_replace_kthread(void *data)
 		btrfs_dev_name(dev_replace->tgtdev),
 		(unsigned int)progress);
 
+	WRITE_ONCE(dev_replace->replace_task, current);
 	ret = btrfs_scrub_dev(fs_info, dev_replace->srcdev->devid,
 			      dev_replace->committed_cursor_left,
 			      btrfs_device_get_total_bytes(dev_replace->srcdev),
 			      &dev_replace->scrub_progress, false, true);
+	WRITE_ONCE(dev_replace->replace_task, NULL);
+
 	ret = btrfs_dev_replace_finishing(fs_info, ret);
 	WARN_ON(ret && ret != -ECANCELED);
 
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index b93fba0000c3..6197af99242f 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -7324,6 +7324,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 	struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
 	bool dev_replace_is_ongoing = false;
 	bool commit_root_locked = false;
+	bool skip_rwsem = READ_ONCE(dev_replace->replace_task) == current;
 	u16 num_alloc_stripes;
 	u64 max_len;
 
@@ -7380,7 +7381,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 		commit_root_locked = true;
 	}
 
-	if (dev_replace->replace_task != current)
+	if (!skip_rwsem)
 		down_read(&dev_replace->rwsem);
 
 	dev_replace_is_ongoing = btrfs_dev_replace_is_ongoing(dev_replace);
@@ -7388,7 +7389,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 	 * Hold the semaphore for read during the whole operation, write is
 	 * requested at commit time but must wait.
 	 */
-	if (!dev_replace_is_ongoing && dev_replace->replace_task != current)
+	if (!dev_replace_is_ongoing && !skip_rwsem)
 		up_read(&dev_replace->rwsem);
 
 	switch (map->type & BTRFS_BLOCK_GROUP_PROFILE_MASK) {
@@ -7531,7 +7532,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 	bioc->mirror_num = io_geom.mirror_num;
 
 out:
-	if (dev_replace_is_ongoing && dev_replace->replace_task != current) {
+	if (dev_replace_is_ongoing && !skip_rwsem) {
 		lockdep_assert_held(&dev_replace->rwsem);
 		/* Unlock and let waiting writers proceed */
 		up_read(&dev_replace->rwsem);
-- 
2.56.1

