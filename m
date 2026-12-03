Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337889;
	b=xAiACHvoX8wA+r8ZNpkRlIZ8wIZavRUnC72fxxsSIqpbtnzBsHPG6tV9WnByBlqocID/
	 FO7qJ7mhquC4ICgyS702ukwWkGmEPfTltlpU3RVl11pcf3qkXexufmsxTxT6B/BvxC/h1
	 nreH3I87MWsBDNiiYtvdu4HbJEfme/oQ+zWojDdfpywPBd/Gdf690dn/EDj2ngAfKjpud
	 p7YHUoPNJGHkfGJMG1tOX+PvPFEoPzf/ss/4m3HjT0aQ4p3E0INJR7ZfPzAmAxPmZ1fTD
	 PZYAqhbx9TvplGUEiuddAYotB8E61iVjXTfqyrt2JFPd/C3zOohJDwp9WORZbfpd2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337889;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=7t3KMr8CmXDMheDvleMQ0XQ/46w+zFAQ/jnMU4+gr4M=;
	b=gVNg+J7MPsg2pD8wn8higKsAmq1++SYKPH4nHqr3G5nphesPiQM7CSueAHRdkcz6mDNZ
	 lSR6wfKvWjr08SR8eF03vl5qVuSbRkwVf2JVA2TOJtO7y/T+LBwAhb5T/kbvWWiI+7RTA
	 d+1vQr8G4jra25ncf+7E33zfjo79nB6bJR7rZ6W0TiD1t+yxco2gfQ5ZAGTpdRtkg6mz5
	 bVVRLl4Wi6jnFzd0qu9PI62IFvBb3Y0pq5MWul2ObKdQ73SX7F6+mxism+sQkNwDzitNq
	 2o9jOMS0uOVJgYSsclxC/y+skWINHi5b4FHyFLEzUGs4SdfiyfQe//7d+624F6lM3/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rlluR2mx;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rlluR2mx;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1043606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1043606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rlluR2mx;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rlluR2mx
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 9AD781F7FD
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796337886; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=7t3KMr8CmXDMheDvleMQ0XQ/46w+zFAQ/jnMU4+gr4M=;
	b=rlluR2mxwNQ1IHGVwQ+bBYrV4FfvJGr31rRNbAQ0StyRITWVWXiZ6uNplm1wSxItBCmErt
	XGLyBGqtAhkq9mTM6U5xzIsbOr82YlR9wsAYaZNCcIJpG+5hZ/1GtvvmYhMsu1yk365w/U
	kmHN4SIcfW5lyubvO5pWPbyAGzn1Tbc=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796337886; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=7t3KMr8CmXDMheDvleMQ0XQ/46w+zFAQ/jnMU4+gr4M=;
	b=rlluR2mxwNQ1IHGVwQ+bBYrV4FfvJGr31rRNbAQ0StyRITWVWXiZ6uNplm1wSxItBCmErt
	XGLyBGqtAhkq9mTM6U5xzIsbOr82YlR9wsAYaZNCcIJpG+5hZ/1GtvvmYhMsu1yk365w/U
	kmHN4SIcfW5lyubvO5pWPbyAGzn1Tbc=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 53A501348F
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:44:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id C9fwJtzwEWu+FQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 22:44:44 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: add extra device size check
Date: Fri,  4 Dec 2026 09:14:26 +1030
Message-ID: <cd4956dbc0d6ccccb675de3b1370ca1d16221b5a.1796337851.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

Btrfs already has several runtime limits on device size:

- Device add requires at least 1MiB sized device
- Device resize won't reduce the size below 256MiB

Under most cases we should reject a device that is too small, but there
is a special case for device removal, which intentionally sets the
device total bytes to 0, and commit the transaction.

So we still need to accept zero sized total bytes in tree-checker.

Otherwise we can reject device that are smaller than 1MiB safely.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
Changelog:
v2:
- Drop the divided-by-zero bug
- Drop the reported-by/link tags
  This is now only an enhancement to the tree-checker to catch incorrect
  device size. It can not fully fix the divided-by-zero bug.
---
 fs/btrfs/tree-checker.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 89eaf7e724a5..fccce615fde0 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -1216,6 +1216,7 @@ static int check_dev_item(struct extent_buffer *leaf,
 {
 	struct btrfs_dev_item *ditem;
 	const u32 item_size = btrfs_item_size(leaf, slot);
+	u64 total_bytes;
 
 	if (unlikely(key->objectid != BTRFS_DEV_ITEMS_OBJECTID)) {
 		dev_item_err(leaf, slot,
@@ -1238,17 +1239,24 @@ static int check_dev_item(struct extent_buffer *leaf,
 		return -EUCLEAN;
 	}
 
+	total_bytes = btrfs_device_total_bytes(leaf, ditem);
 	/*
-	 * For device total_bytes, we don't have reliable way to check it, as
-	 * it can be 0 for device removal. Device size check can only be done
-	 * by dev extents check.
+	 * Total bytes can be zero for device removal.
+	 * But other than that case, the device should be able to hold
+	 * at least the 1M reserved range.
 	 */
-	if (unlikely(btrfs_device_bytes_used(leaf, ditem) >
-		     btrfs_device_total_bytes(leaf, ditem))) {
+	if (unlikely(total_bytes && total_bytes < BTRFS_DEVICE_RANGE_RESERVED)) {
+		dev_item_err(leaf, slot,
+			     "invalid total bytes: have %llu too small",
+			     total_bytes);
+		return -EUCLEAN;
+	}
+
+	if (unlikely(btrfs_device_bytes_used(leaf, ditem) > total_bytes)) {
 		dev_item_err(leaf, slot,
 			     "invalid bytes used: have %llu expect [0, %llu]",
 			     btrfs_device_bytes_used(leaf, ditem),
-			     btrfs_device_total_bytes(leaf, ditem));
+			     total_bytes);
 		return -EUCLEAN;
 	}
 	/*
-- 
2.56.1

