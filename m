Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174308;
	b=AmDj1tUoCfi0SRC4EbQgI9xK8MSEguYtPku1LucxQz6sQ84iZnXJGRru+Ahv3XD+vPxx
	 +aWc+JPXDJc0exe01oI4WLXiT7CZHmc2524mawe61Zo5+ZAAJPAEzuawJp+wJ86MIbpho
	 oxCouz4vLem+5mS+xCLLazgyo+KzHAZQlz4ALSooWdziyu+NZgKGgmhuxjPt2y/oNEFtL
	 S/3IZP+w/t7y2nPiUOPyAy+TR3OoJfHKzL114jJLectUq9brI7WQzgLAmIc+3cdRGrBxo
	 8gO/aFOhfBX+wWhZGmdsdC7g+0tF2YQe/afu/kJ4FkOUvds8aZCKF9+wUhVl0EfIlQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174308;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=I4ic8C+ZEHiqEpIECbO9ZY1PT5sFrKJoh3C9+MDlvLM=;
	b=3xhWtBAIBc8UPLECl5ELLWOWQCCJ4UzgQGat+88qSdHARuJsWyoGfrftRCNQoS5trklr
	 QC7Kg8fprFTIt5jfmWbc0GnZv06iMGa65W554bAKLgSxczRySAS0w8deW1k2Gj67cm4JY
	 OH8OqUW75yJx1EsZEJwjhw1yigrYUG62UaR2xCokRPM5yK0KFqBt9OG6ArFhkTeK9RY4b
	 QSU7ct8Rh9ZXsxb6rf8XEv2fqrPBo7TU0eWXAMrb0caBlFus0HIQfXAFkTmuRWFFscaox
	 kzsvwsZVudUMgRXS9lnB3dJFNi2cSILD7vgtdHICEM+jt00A43PPD+OCQlUMbWjRaIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Jml2ko9E;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Jml2ko9E;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93845606A324
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93845606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Jml2ko9E;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Jml2ko9E
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D183E1FCF1
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798174305; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I4ic8C+ZEHiqEpIECbO9ZY1PT5sFrKJoh3C9+MDlvLM=;
	b=Jml2ko9EdTY5KH4lx5JvTYLt97Y2r3cfKCSNREYtIAzBpfoowp1Vp4540ffLQ1q0JfTFjE
	Fr0YVZwIqvK6UTzQhRwbfmr7xpdYMX+JYNmlZRH8w8FXB9VoBox7B1LQ0YP4AOqIPvw0Vq
	3CTJNWGf8gfHO0uurk5EK/VwTsV9f34=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Jml2ko9E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798174305; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I4ic8C+ZEHiqEpIECbO9ZY1PT5sFrKJoh3C9+MDlvLM=;
	b=Jml2ko9EdTY5KH4lx5JvTYLt97Y2r3cfKCSNREYtIAzBpfoowp1Vp4540ffLQ1q0JfTFjE
	Fr0YVZwIqvK6UTzQhRwbfmr7xpdYMX+JYNmlZRH8w8FXB9VoBox7B1LQ0YP4AOqIPvw0Vq
	3CTJNWGf8gfHO0uurk5EK/VwTsV9f34=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D10E31342D
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EUjwIV72LWssHgAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:44 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 1/2] btrfs: pass the scanned device's devt into device_list_add()
Date: Fri, 25 Dec 2026 15:21:19 +1030
Message-ID: <4b854c3829d9c149ead351f316ea917761b88d87.1798174260.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798174260.git.wqu@suse.com>
References: <cover.1798174260.git.wqu@suse.com>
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
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: D183E1FCF1
X-Spam-Flag: NO

btrfs_scan_one_device() opens the block device by path, reads the super
block from it and gets the devt from the opened bdev.

But device_list_add() resolves the path again through lookup_bdev().
If the path is changed to point to a different block device between the
two, the super block and the devt used by device_list_add() come from
different devices, and the devt checks inside device_list_add() are
done against the wrong device.

device_list_add() has only one caller, so just pass the devt of the
opened bdev into it, and remove the lookup_bdev() call.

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

