Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176490;
	b=k1nVj9scI7o64//VNws3AyfhN4HKbfv8+oo9fOjyQH3aBc4Vz3sW17pbU3Hj4aORCIhs
	 vNiX7TM8+aWRQ97ZeTfuUV9e7ieLNkMR82UIcWBzqOPxf1l6zEc1MkZOFj/mZw9b0pCyt
	 0AXj49DMAkkTlGTDfomP/1YIg2muG6u2AaNB15nWIEgrbZcEHDAjHYClrtTw1I/Y6/9p+
	 8mzvTxWhaB4/uhrSsDzMfKzKZRI9W8dTLxJQBpVlcjYU1QK+qGeE4kGw4fuY8jsClxpwc
	 3SZ0JARp464BqT4KxX11YKe2LhvY2lkTqjh+ErzGC+xYzuvHfJj3x8iq6p9dBaloIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176490;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=ubHIneStLV28PQjaCun2bXP42E1wqu/Wbfhsdig1t+U=;
	b=cPHC9onjl48Gi2Iey1U5lCZGpYmAglRlS06rmVn565ko7Jw3pKdepZOOOlzXoa3Le2Hj
	 HWCANDE47lFGj7kKqXlP8cb6mFb9d1SHltMFM7YmpW9njIr9cUpiT1w2V123kEqHpI7ov
	 T2EkcA9hmIpRfbq3rgvTsxFqiFsVTWvbV/Ds1WT7vylzdkiv9lyjh9bi+xX9CxkYDv9on
	 3ZmgDWvZm6pJtRrIVeKq373E2Zjd8Op+IKZEAmRgljorl2c7N5/C9KdQLBuiFTNLo55i4
	 qLsU/gWnB6GYugV/1nYNdHDQwwYtkKTvUZmlwI1vtXR6J1RCZBEAboC0s2lgEumBNAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=md0Ef49g;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=md0Ef49g;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9389D606A31F
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9389D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=md0Ef49g;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=md0Ef49g
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 85EB0222B0
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798176487; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ubHIneStLV28PQjaCun2bXP42E1wqu/Wbfhsdig1t+U=;
	b=md0Ef49gvhfD/hLf8YAQ++zm48NZYacUqVIWrKzD4aC1Qh+M6xNFeJc2XoLV0gx1G8N4eb
	/XeR0ZbE7EJS75yqLe+ytsYC/SLkYP3HcGk0aW0L2Y/kNZOjcN3sgiVvbGQL4uJp0/vNAm
	tSBRZ+Tc3i9O1ZnP9VRFuyuifuGK51k=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=md0Ef49g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798176487; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ubHIneStLV28PQjaCun2bXP42E1wqu/Wbfhsdig1t+U=;
	b=md0Ef49gvhfD/hLf8YAQ++zm48NZYacUqVIWrKzD4aC1Qh+M6xNFeJc2XoLV0gx1G8N4eb
	/XeR0ZbE7EJS75yqLe+ytsYC/SLkYP3HcGk0aW0L2Y/kNZOjcN3sgiVvbGQL4uJp0/vNAm
	tSBRZ+Tc3i9O1ZnP9VRFuyuifuGK51k=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 38371134EB
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xrdcM+P+LWsCPwAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:05 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 1/2] btrfs: pass the scanned device's devt into device_list_add()
Date: Fri, 25 Dec 2026 15:57:44 +1030
Message-ID: <23e8d0a0488a55432c53cd0454f6451290f3fb58.1798176362.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798176362.git.wqu@suse.com>
References: <cover.1798176362.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 85EB0222B0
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
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,suse.com:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

btrfs_scan_one_device() opens the block device by path, reads the super
block from it and gets the devt from the opened bdev.

But device_list_add() resolves the path again through lookup_bdev().
If the path is changed to point to a different block device between the
two, the super block and the devt used by device_list_add() come from
different devices, and the devt checks inside device_list_add() are
done against the wrong device.

device_list_add() has only one caller, so just pass the devt of the
opened bdev into it, and remove the lookup_bdev() call.

Fixes: 4889bc05a96e ("btrfs: add device major-minor info in the struct btrfs_device")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/volumes.c | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 8918143f5800..559f67b0808b 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -788,15 +788,13 @@ static bool should_rename_device(const struct btrfs_device *dev)
  */
 static noinline struct btrfs_device *device_list_add(const char *path,
 			   struct btrfs_super_block *disk_super,
-			   bool *new_device_added)
+			   dev_t path_devt, bool *new_device_added)
 {
 	struct btrfs_device *device;
 	struct btrfs_fs_devices *fs_devices = NULL;
 	const char *name;
 	u64 found_transid = btrfs_super_generation(disk_super);
 	u64 devid = btrfs_stack_device_id(&disk_super->dev_item);
-	dev_t path_devt;
-	int ret;
 	bool same_fsid_diff_dev = false;
 	bool has_metadata_uuid = (btrfs_super_incompat_flags(disk_super) &
 		BTRFS_FEATURE_INCOMPAT_METADATA_UUID);
@@ -808,13 +806,6 @@ static noinline struct btrfs_device *device_list_add(const char *path,
 		return ERR_PTR(-EAGAIN);
 	}
 
-	ret = lookup_bdev(path, &path_devt);
-	if (ret) {
-		btrfs_err(NULL, "failed to lookup block device for path %s: %d",
-			  path, ret);
-		return ERR_PTR(ret);
-	}
-
 	fs_devices = find_fsid_by_device(disk_super, path_devt, &same_fsid_diff_dev);
 
 	if (!fs_devices) {
@@ -1518,7 +1509,7 @@ struct btrfs_device *btrfs_scan_one_device(const char *path,
 		goto free_disk_super;
 	}
 
-	device = device_list_add(path, disk_super, &new_device_added);
+	device = device_list_add(path, disk_super, devt, &new_device_added);
 	if (!IS_ERR(device) && new_device_added)
 		btrfs_free_stale_devices(device->devt, device);
 
-- 
2.98.0

