Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669471;
	b=zjzgp52j0Al/pDqDXJeorvXslzGrF+GUe39uZa4DPi8Smu7d09WSyQvjADR/TUkx9cCr
	 w9nJriSkb/Bti2qnmMWUwwq3lv3YhCjv1AGtAlTzm9c57FTqrz7Q+35Kc/lB/O7XfPc/L
	 x/FZolKB2rC5ZEtiX1lkGD2xHJV//r0M79V3yOBDut3u4aP33itFmgxd/poKfnXgXXkg+
	 kaXZESVkGKy4R4z+Spu8oujITwLKVF694YNGTpzHCXHoa1qz+z7EsJdb7DUQmzyr87b5u
	 wXOTmGwFTwmsER7FLmVax1c2PRgbFjGSUCjyeCpUFl9FLpTTFzgmpmKqz31dsUh6XhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669471;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=0zdTnG/4pJVKwt14pvagUvkMc1dgM/FQSKuKsozM768=;
	b=aWAWK07nBOV2ztDFEjK+H8Xi7LvEtmx6Qb4lyyCfMLP/eeBfryJe+RLT06C1wbrZnBGI
	 Ab2gF8aaYJFDtpXXQq2fjqhUdiRD9H0oKKg8YLuWnXN71W0ObN4EQ9i/5UTVNGuSqQMs+
	 dERq4Djz3yLg0XlhxFwviM21BJeh5TWQZ+lzfswcVHjWAtS5Qe/5PyVlCtGKvEJGtIape
	 S9I9wypDPORDkoOjNcl+9hQ2IBxdkxImEniDcdugNA3sBzBJvIDx/1vaufTEiiLoPck2g
	 AxnFoa2+k84qJ8nMoif+AwQrb+DBl6+Lww03ybCzE8g3yLF2h0EvMWS3w3V2KmwJu7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="B/sd8o2o";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="B/sd8o2o";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4D5606A334
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4D5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=B/sd8o2o;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=B/sd8o2o
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0FC6A2232C
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797669469; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0zdTnG/4pJVKwt14pvagUvkMc1dgM/FQSKuKsozM768=;
	b=B/sd8o2oiQLVGKudG/pxxIRU12l/Ag9zKRxLcskdaAEXWWvGm3+bEv3Ap94boc/Nz/Qi/Z
	6gWnU/eMTMEw+DbZ7pi3Ynm9r5Z2PxoWwFZpdqisjMkmLoCrr8W1M5J2E4IwBeQbm+M13u
	0vfsEgAwYB6Cg7bZpAWD2cnAH4zOlhE=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b="B/sd8o2o"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797669469; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0zdTnG/4pJVKwt14pvagUvkMc1dgM/FQSKuKsozM768=;
	b=B/sd8o2oiQLVGKudG/pxxIRU12l/Ag9zKRxLcskdaAEXWWvGm3+bEv3Ap94boc/Nz/Qi/Z
	6gWnU/eMTMEw+DbZ7pi3Ynm9r5Z2PxoWwFZpdqisjMkmLoCrr8W1M5J2E4IwBeQbm+M13u
	0vfsEgAwYB6Cg7bZpAWD2cnAH4zOlhE=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DE2DE1363A
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id qII6O1dCJmusdAAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:47 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v4 2/3] btrfs: dev-replace: fix the error handling in btrfs_dev_replace_finishing()
Date: Sat, 19 Dec 2026 19:07:10 +1030
Message-ID: <b8eaa05599d28a3e698cc2e24a70af87cda33e25.1797668939.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 0FC6A2232C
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
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.com:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim]
X-Spam-Level: 
X-Spam-Score: -12.01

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

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/dev-replace.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 5d20a98f2446..fee6d7c9f8cd 100644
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
-- 
2.56.1

