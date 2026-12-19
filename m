Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714885;
	b=Qk145rftzNjIORD8A8eaMjTnpfhyZr8mlB9368kjgtxlaRNgpEErKU7Mhyhf6zwsGhUo
	 2FqIhIraac5Sqa2NR222hCy8QBPduaMmRzKfkdaTzWZ2+xaf37njCPKJaTZegpV+eLq5p
	 MH3nnyO2x/5wwuzA5WoJQMkQX0HtOzzOVuoVmtCW9TLJcnTmS45fngKH7UfCR2bZH7y12
	 MGWKfIJPlWJ3mPNZOS61/TuAlX2CEvO0/mtzHJ1qEeZtsyu584A4dPImBlGqEKz5VLRr9
	 Q4wgbSYTWqM8OAq2vH4nDAZc+/xY+ZVugeqmy2DPUUpj/tF5CWf64PxC0PS1pDzBi+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714885;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=DGQ1rsFlKrML3QaaSakBlN3BF9WTNaMr3hUODN587hQ=;
	b=WbCVmszic2wKBL9KbxC5VpK1jP5UeEoM3P41zkRBOHGpmCsh1qEmL5LZHUvMF1rl4LMI
	 J5y4/c78mkKyI6JsNrr/uyo4mEvcwGqKaKdqxSf4uSogc+lYGXOPXF1vjNayJEYDAPFe8
	 fhRqEtqZns2oGiFJQA+XJL7rPiQGGiHGYggblQ2K3kXM3wswe2l5jZ+mJR0CDTD5UdQP+
	 uUZG5/OtvYdeFk+6bdSOp6uJpcpybcNJYnet+AKdLiP+erdNO/LmHUpmCmnPbyOlqddid
	 gYx4YEMY6VkquH1+bR6C0yuax6LDkKa0tYCufxIAcmljBRLRgPqnCLfx1OCua8ofEKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jLp6IXTo;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jLp6IXTo;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791CF606A33B
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791CF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jLp6IXTo;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jLp6IXTo
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 67AA122361
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797714882; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DGQ1rsFlKrML3QaaSakBlN3BF9WTNaMr3hUODN587hQ=;
	b=jLp6IXToibzGzjLlRostKwd7tTu0qtSKh85caul8ZeMB1U+TeXz0jjJPFe1Hdkh+80mNf/
	IFfyvZeTd1Gu2XwNHCNEABI2Afnoid9TbL7nB7BOGXktxQogmTVfpkpjOc5kuXXJxAogdv
	r4iQkVG5YssI4nOZSYz38ZQjvW8TTUo=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797714882; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DGQ1rsFlKrML3QaaSakBlN3BF9WTNaMr3hUODN587hQ=;
	b=jLp6IXToibzGzjLlRostKwd7tTu0qtSKh85caul8ZeMB1U+TeXz0jjJPFe1Hdkh+80mNf/
	IFfyvZeTd1Gu2XwNHCNEABI2Afnoid9TbL7nB7BOGXktxQogmTVfpkpjOc5kuXXJxAogdv
	r4iQkVG5YssI4nOZSYz38ZQjvW8TTUo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3AE8E1363A
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lu9fEr3zJmuSKwAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:40 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v6 2/3] btrfs: dev-replace: fix the error handling in btrfs_dev_replace_finishing()
Date: Sun, 20 Dec 2026 07:44:14 +1030
Message-ID: <967f1ee7c3382e32d1329d6181c68125ee41d26c.1797714618.git.wqu@suse.com>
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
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
X-Spam-Level: 

In btrfs_dev_replace_finishing(), we have the following error paths that
do not do any cleanup:

- btrfs_start_delalloc_roots() error
- btrfs_start_transaction() error

Both will error out directly, leaving the existing dev_replace
untouched, meaning the dev-replace will still be treated as running,
blocking future dev_replace.

Fix the problem by letting the above errors go through the existing
scrub failure path, which marks the dev-replace as cancelled, cleans up
the target device and outputs an error message showing that dev-replace
has failed.

Furthermore, try to commit the transaction and only if the transaction
is committed, we can wipe out the target device.
This is to avoid situations where the replace item still shows a running
replace but no more target device.

Fixes: e93c89c1aaaa ("Btrfs: add new sources for device replace code")
Fixes: 3edb2a68cb23 ("Btrfs: check the return value of btrfs_start_delalloc_inodes()")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/dev-replace.c | 37 ++++++++++++++++++++++++++++++-------
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 5d20a98f2446..ed6aba8390c2 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -905,9 +905,11 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 	 */
 	ret = btrfs_start_delalloc_roots(fs_info, LONG_MAX, false);
 	if (ret) {
-		/* Stays started/resumable; keep both denied. */
-		mutex_unlock(&dev_replace->lock_finishing_cancel_unmount);
-		return ret;
+		if (!scrub_ret)
+			scrub_ret = ret;
+		mutex_lock(&fs_devices->device_list_mutex);
+		mutex_lock(&fs_info->chunk_mutex);
+		goto update_state;
 	}
 	btrfs_wait_ordered_roots(fs_info, U64_MAX, NULL);
 
@@ -919,9 +921,11 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 	while (1) {
 		trans = btrfs_start_transaction(root, 0);
 		if (IS_ERR(trans)) {
-			/* Stays started/resumable; keep both denied. */
-			mutex_unlock(&dev_replace->lock_finishing_cancel_unmount);
-			return PTR_ERR(trans);
+			if (!scrub_ret)
+				scrub_ret = PTR_ERR(trans);
+			mutex_lock(&fs_devices->device_list_mutex);
+			mutex_lock(&fs_info->chunk_mutex);
+			goto update_state;
 		}
 		ret = btrfs_commit_transaction(trans);
 		WARN_ON(ret);
@@ -939,6 +943,7 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 		}
 	}
 
+update_state:
 	down_write(&dev_replace->rwsem);
 	dev_replace->replace_state =
 		scrub_ret ? BTRFS_IOCTL_DEV_REPLACE_STATE_CANCELED
@@ -960,6 +965,8 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 								src_device,
 								tgt_device);
 	} else {
+		bool committed = false;
+
 		if (scrub_ret != -ECANCELED)
 			btrfs_err(fs_info,
 				 "dev_replace from %s (devid %llu) to %s failed %d",
@@ -970,9 +977,25 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 		up_write(&dev_replace->rwsem);
 		mutex_unlock(&fs_info->chunk_mutex);
 		mutex_unlock(&fs_devices->device_list_mutex);
+
+		trans = btrfs_start_transaction(root, 0);
+		if (!IS_ERR(trans)) {
+			ret = btrfs_commit_transaction(trans);
+			if (!ret)
+				committed = true;
+		}
+
 		btrfs_rm_dev_replace_blocked(fs_info);
-		if (tgt_device)
+
+		/*
+		 * Only wipe the target device if we have successfully committed
+		 * the canceled state to disk.
+		 * Otherwise the next mount will still see a running replace
+		 * but can not find the target.
+		 */
+		if (tgt_device && committed)
 			btrfs_destroy_dev_replace_tgtdev(tgt_device, true);
+
 		/* The source stays a member; re-allow freezing it. */
 		if (src_device->bdev)
 			bdev_allow_freeze(src_device->bdev);
-- 
2.56.1

