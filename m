Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235615;
	b=iJFsmKVzoOTtFvV81YakX8ABDR8L0hT0DqrdA1DCekZMvHF+EgFekILKITCt7KAxpSJO
	 ZbC0JpDDiH5aIujgk7dbS6TVMNE8L5/ojWhddE+AeajkoWhN+o0/Rzl8UMSA+xImsJSBZ
	 xtzncc7aywIQPzX48lEO/pOYtU2KjBitWT0EvSGlIeGQlLN4LpFVjfmBTx3r0dV8br1IF
	 7DxtrKf1LlhbD/YAyL4R+wv5GZHGg078+QAazZNXvgKhl730c1Z70trGXTbM1tc53Kavp
	 8r736EMeJT5hUpJVAvJdSOwAfi/MpqQbKvmUL3HA4aQ7xHDvuj9ipbeQDwjGtN8G1qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235615;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=4iUyKBXtFnAbGncl7EMgwh4tqNAI7nsxi628FXpvhEM=;
	b=tNstAjN/1Jg47IAbvCJ45ykPKDe7YcrBgOwhPA3ZqKAus31but6YBCeQi1D8lW3EWNdm
	 CByo++pZAZ1UxtJXJvk2DmpWN83cMF7Pvb9Q4NYJc/tFQoOFBxqrFq1YaBVQJw95sxZ+X
	 oOujPWlpeIdCO6R5kyZYqMsbBWQfTSeSfeIflTw6xPmo2rhlXxsjsZ4OZ6rlPLeLk8Y4r
	 KAGOmhxi6MhGViftxPEQIkrJtMce5iWRcxS1c799qksEMUpVOrmwDbEWyo946BUUUAqBT
	 Mi2/2Ug31fe2llUhdp88LVyy2nKJl5/c5N2kykJggrXbePCTGIbQJCSL76kDgmTSy3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=WkKV+rCo;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=WkKV+rCo;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EB2606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 08:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49EB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=WkKV+rCo;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=WkKV+rCo
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1E5B51FB0D;
	Mon, 14 Dec 2026 08:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797235613; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4iUyKBXtFnAbGncl7EMgwh4tqNAI7nsxi628FXpvhEM=;
	b=WkKV+rCoqOse9YhtAJdprBnFUF2iQnFjQiudwLLb792R43mLSAXUzOZ1SNj9vGOO58e/QQ
	fbI+jWlBsRJeKBazbiZ5iiIvEVg/rfbAq2TbfJaR8IC6/RGC/UM3JKvA/xICebPN/oJRVo
	Uq2nVJfTfRNZZ2Bvs9N3fDv1GR56W/s=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=WkKV+rCo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797235613; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4iUyKBXtFnAbGncl7EMgwh4tqNAI7nsxi628FXpvhEM=;
	b=WkKV+rCoqOse9YhtAJdprBnFUF2iQnFjQiudwLLb792R43mLSAXUzOZ1SNj9vGOO58e/QQ
	fbI+jWlBsRJeKBazbiZ5iiIvEVg/rfbAq2TbfJaR8IC6/RGC/UM3JKvA/xICebPN/oJRVo
	Uq2nVJfTfRNZZ2Bvs9N3fDv1GR56W/s=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A3B3D1344F;
	Mon, 14 Dec 2026 08:06:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id G4C5AJujH2v3BQAAD6G6ig
	(envelope-from <wqu@suse.com>); Mon, 14 Dec 2026 08:06:51 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH v2] btrfs: cleanup the transaction if btrfs_commit_super() failed
Date: Mon, 14 Dec 2026 18:36:32 +1030
Message-ID: <bc76a4dd3d1f6333a0bcdcaf46c1d78a1e8d455f.1797235558.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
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
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim,suse.com:email];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.com:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 1E5B51FB0D
X-Spam-Flag: NO

In btrfs_commit_super() we call btrfs_commit_current_transaction() to
current the running transaction.

But we can hit the following case, where we fail before trying to commit
the transaction:

  btrfs_commit_super()
  \-btrfs_commit_current_transaction()
    \-btrfs_attach_transaction_barrier()
      \-start_transaction()
        \-kmem_cache_zalloc()
	  Failed, very unlikely, mostly error injected.

Then we return ENOMEM, leaving the fs with a possibly running
transaction.

Then later warn_about_uncommitted_trans() will be triggered for the
running transaction. This is not a big deal, but the ASSERT() will not
make a lot of test bots happy.

Do cleanup the transaction and mark the fs error inside
btrfs_commit_super(), and also update btrfs_cleanup_one_transaction() to
update @cur_trans->aborted to the fs error code, so that a running
btrfs_ioctl_wait_sync() can properly get the error.

This will affect 3 call sites:

- remount RO
  Now the fs will be immediately marked as error at remount time.

- unmount
- log replay
  No behavior change, just a proper error message instead of triggering
  warn_about_uncommitted_trans().

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261213092517.3942363-1-cucdylandeng@gmail.com/
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
Changelog
v2:
- Check BTRFS_FS_ERROR() before calling btrfs_handle_fs_error() to avoid
  overwriting the existing error code

- Update btrfs_cleanup_one_transaction() to handle race between RO
  remount and btrfs_ioctl_wait_sync()
---
 fs/btrfs/disk-io.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 833fb43a2962..2d551de00a78 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4324,6 +4324,8 @@ void btrfs_drop_and_free_fs_root(struct btrfs_fs_info *fs_info,
 
 int btrfs_commit_super(struct btrfs_fs_info *fs_info)
 {
+	int ret;
+
 	mutex_lock(&fs_info->cleaner_mutex);
 	btrfs_run_delayed_iputs(fs_info);
 	mutex_unlock(&fs_info->cleaner_mutex);
@@ -4333,7 +4335,20 @@ int btrfs_commit_super(struct btrfs_fs_info *fs_info)
 	down_write(&fs_info->cleanup_work_sem);
 	up_write(&fs_info->cleanup_work_sem);
 
-	return btrfs_commit_current_transaction(fs_info->tree_root);
+	ret = btrfs_commit_current_transaction(fs_info->tree_root);
+	/*
+	 * We may failed before calling btrfs_commit_transaction().
+	 * In that case we need to mark the fs as error and cleanup the
+	 * transaction.
+	 */
+	if (unlikely(ret < 0)) {
+		if (!BTRFS_FS_ERROR(fs_info))
+			btrfs_handle_fs_error(fs_info, ret,
+				"failed to commit the current transaction: %d",
+					      ret);
+		btrfs_cleanup_transaction(fs_info);
+	}
+	return ret;
 }
 
 static void warn_about_uncommitted_trans(struct btrfs_fs_info *fs_info)
@@ -4961,7 +4976,9 @@ void btrfs_cleanup_one_transaction(struct btrfs_transaction *cur_trans)
 {
 	struct btrfs_fs_info *fs_info = cur_trans->fs_info;
 	struct btrfs_device *dev, *tmp;
+	int error = BTRFS_FS_ERROR(fs_info);
 
+	WRITE_ONCE(cur_trans->aborted, error);
 	btrfs_cleanup_dirty_bgs(cur_trans, fs_info);
 	ASSERT(list_empty(&cur_trans->dirty_bgs));
 
-- 
2.56.1

