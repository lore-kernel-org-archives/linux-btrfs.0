Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672107;
	b=sFgPWFz5XX0M4WL2dT5s5RBfzIKFbYlvS8DHRucf0E5VggsnUsEIXLLT0RV+KwLPihci
	 TiNcOrGO1LmnGTiMHxrI3lufomBeHwoQgjpJMzkv9BG1gyoErL0Lhv6mBBxs6AtJiFfDf
	 0A1196s27jwIZJ/0XCnZ8Fa7hWglTYZT2JyeefuN5doPQrWVKG8baWM6Bgw1bDJ7kjCie
	 EQfJ2w3gKqtt8a6hP5670W5fSvzdmWdzl5SzyfXwns2J67q1rqnRAVRmvoYKCGUHsPC2v
	 TTGHcAFgGHTL4kFo6LD10dDqFumhMsYyay6W1GcycM/D3gXlqkaD8sp6h0s3CJrT0fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672107;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=+gKzqqzJ/mDgr/V/Z/s8UhEO7zy7vBOpAAkdZEhwvq0=;
	b=xqTs+n0oBvUo5Gwp7QB41u1kc/8n7bZ3DyWbkSn7/cGh8LfUORWPAVGPNQoUZNi8kE5/
	 JGTwaFopKSEH+1ctX/KTRYkqOl1VpEJi8mqd9/Gs3UXQYB/Dl5u6EfaQ80y1zzd8qP2aA
	 n02BsfiaGatzAv/anxQNMc0ClS0RvNwQ4PuVPkLdFX5sbgBs0QbR8Sl61w7cMmUewThl6
	 AEAv8OUG0TCv87yKF1awDfRq+1OMzn21Yc/bbkme8tuggRFBiJMExyRtO7yKqwIX/C/X+
	 YFsMdY6ouZOuOB8KhiOX0RC0qkpuMCQG6t8vJM2ns11+RNvGYCzDrdVM8eH7g8gihuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=aO9MsjH4;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=aO9MsjH4;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BAE606A331
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BAE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=aO9MsjH4;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=aO9MsjH4
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 29D851FB36
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797672105; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+gKzqqzJ/mDgr/V/Z/s8UhEO7zy7vBOpAAkdZEhwvq0=;
	b=aO9MsjH4NEgnRENPzNjj8Gf+R7Ubkri4K3nJlq0xhoJ32J2lSyV9eCHW79jkkv27RyIMgs
	EJ9+/tuFGTOXv02EUTt0G9nNhrXwPlKw1wgGnPIbae0SXxVygwf0Qs+UwNafgjujEY69c/
	aqKuMOm12Zs/QmeCYJZkElYnn6X+pxU=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797672105; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+gKzqqzJ/mDgr/V/Z/s8UhEO7zy7vBOpAAkdZEhwvq0=;
	b=aO9MsjH4NEgnRENPzNjj8Gf+R7Ubkri4K3nJlq0xhoJ32J2lSyV9eCHW79jkkv27RyIMgs
	EJ9+/tuFGTOXv02EUTt0G9nNhrXwPlKw1wgGnPIbae0SXxVygwf0Qs+UwNafgjujEY69c/
	aqKuMOm12Zs/QmeCYJZkElYnn6X+pxU=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2AFE2134F4
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id eXr5EKRMJmsXHQAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:43 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v5 2/3] btrfs: dev-replace: fix the error handling in btrfs_dev_replace_finishing()
Date: Sat, 19 Dec 2026 19:51:21 +1030
Message-ID: <7875aaea9b4bf3b6f93168668bc1d00a17d065d0.1797671812.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797671812.git.wqu@suse.com>
References: <cover.1797671812.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email];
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

Furthermore, on the error path, we must commit the canceled item, as we
will scratch the target device after that.
Or the next mount will see a running replace item, but without the target
device.

And the commit of canceled item can still fail, but we have no better
solution. In that case, one has to do a degraded mount and cancel the
replace instead.

Fixes: e93c89c1aaaa ("Btrfs: add new sources for device replace code")
Fixes: 3edb2a68cb23 ("Btrfs: check the return value of btrfs_start_delalloc_inodes()")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/dev-replace.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 5d20a98f2446..06eef10f8c2d 100644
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
@@ -970,6 +975,16 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 		up_write(&dev_replace->rwsem);
 		mutex_unlock(&fs_info->chunk_mutex);
 		mutex_unlock(&fs_devices->device_list_mutex);
+
+		/*
+		 * We're going to wipe the target device. So commit the canceled
+		 * state first, or the next mount will still try to find the
+		 * target device and fail.
+		 */
+		trans = btrfs_start_transaction(root, 0);
+		if (!IS_ERR(trans))
+			btrfs_commit_transaction(trans);
+
 		btrfs_rm_dev_replace_blocked(fs_info);
 		if (tgt_device)
 			btrfs_destroy_dev_replace_tgtdev(tgt_device, true);
-- 
2.56.1

