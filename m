Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714886;
	b=d/cx9lfAzy92F3HbPjIBiw2x975a0C9g4oX5/vgLgjQVrQpVSgayGS/HTqzo/Ao3gBEg
	 iNRake1trOzjOesjMgJsmR8E8w/RrkjERrwI3g3UyBvPYQIpueJRcUzuOwqfFj1SIZXyr
	 4mfzMaGznl48GJUkZecSegn3taqfbcASkz8x9WrWx7z+a8JewEbQYV5n5XWRZmp0xWAv1
	 KKFGM6KUdwzVHdaJ4qv9Ayl9IbFDA08hvOej/6SCBV7Oz2xpOc76GdEl3qOVsMP6M/Qm+
	 Ixu9feyY6q3ZZIbSMPvV8b3oJNgZGnV3jU5migtAX1O3PmIEHLR6SIZeD8j01IZ2Wlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714886;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=BRTvsIifnwyYWRv+Tu5gvCbbyGuPJZ1h0KA4M+1GXp0=;
	b=gXs58XdtZcZ0MhoBzTxjQAGMeUiB1llPSJCOAeVwVJBFuidjT77cQ/WtOWMDtbaxz4zf
	 XRBU63Bth2mxg6x6QcKGMpzgeXHi0oYLDurCxtkSysPS0ub4diSAXVYr24cgytmahQR24
	 uKdkETqkXZ9owUMfmXPBrmwVLStY9Q2oYkHuS90rfp69C8dUKof5nA6D/QOH4sdQz4Sak
	 aQu9M24zmv1m277NWlTeujDlpcsbxwDBmjtWUtfPtro+DxdtvOO9alowjsJquBYFlRU58
	 hbTnF3VGgoDuVIc7kQ6vI9rSGxfWf7erzdkkogbD/gRUC8F24BYTB+EJpZDYZ8tejow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=E2qm2YyQ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=E2qm2YyQ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB594606A336
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB594606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=E2qm2YyQ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=E2qm2YyQ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 146F222360
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797714884; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BRTvsIifnwyYWRv+Tu5gvCbbyGuPJZ1h0KA4M+1GXp0=;
	b=E2qm2YyQ/PqWGN2JuIhlL2Y0aXMkJ232geTRqXShpD+KemlOPBde9YUpQtslmvLwmvBNXZ
	r1WyXwKy7+HAuRaqSIjRo+TxfJhkZDQNUdIdHLcfuJ6zjuJ6dah6Ngps6gM1O7MEk4UJtn
	F2YP7x175mm19IC9cvgI7DUqvS8lxfw=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797714884; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BRTvsIifnwyYWRv+Tu5gvCbbyGuPJZ1h0KA4M+1GXp0=;
	b=E2qm2YyQ/PqWGN2JuIhlL2Y0aXMkJ232geTRqXShpD+KemlOPBde9YUpQtslmvLwmvBNXZ
	r1WyXwKy7+HAuRaqSIjRo+TxfJhkZDQNUdIdHLcfuJ6zjuJ6dah6Ngps6gM1O7MEk4UJtn
	F2YP7x175mm19IC9cvgI7DUqvS8lxfw=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D64F51363A
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lu9fEr3zJmuSKwAAD6G6ig:T4
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:42 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v6 3/3] btrfs: dev-replace: shorten the lifespan of replace_task
Date: Sun, 20 Dec 2026 07:44:15 +1030
Message-ID: <d5aa45a1204725a0fef1bb4ecf5c45c9b97b1b23.1797714618.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797714618.git.wqu@suse.com>
References: <cover.1797714618.git.wqu@suse.com>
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

Please note that, even with this fix, the RST deadlock skip introduced
in commit 8cca35cb29f8 ("btrfs: don't take dev_replace rwsem on task
already holding it") still has a lot of other problems:

- Possible deadlock with RST metadata read and a running scrub
- Possible races with replace suspending and canceling

Those are pre-existing bugs, and all will require complex fixes, so it's
not the target of the series.

This is reported by Sashiko, which found the existing bug during review
of another patch, and since the bug is an existing one, it's not shown in
the summary, but only in the detail page.

Link: https://sashiko.dev/#/patchset/tencent_853134544C3CE88A219EEB21346E2510D308%40qq.com
Fixes: 8cca35cb29f8 ("btrfs: don't take dev_replace rwsem on task already holding it")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/dev-replace.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index ed6aba8390c2..4d8b49111c3e 100644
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
@@ -1027,7 +1028,6 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 	list_add(&tgt_device->dev_alloc_list, &fs_devices->alloc_list);
 	fs_devices->rw_devices++;
 
-	dev_replace->replace_task = NULL;
 	up_write(&dev_replace->rwsem);
 	btrfs_rm_dev_replace_blocked(fs_info);
 
@@ -1346,10 +1346,13 @@ static int btrfs_dev_replace_kthread(void *data)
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
 
-- 
2.56.1

