Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997962;
	b=AjP0qWZGrEm6MhHtFmfpWmY7HNd/IydYiQ0CwJaIvnNW+RzwBusL+gpnCeuC02DLKoUK
	 V8wQBDqyiM+24ydqOCLNLhjRd91kyq1qJ/LQymfDEhg9Qg1zMps9TpViI2P56pFWVZh5O
	 iL21uHUe/upzGXMrgC4MJoePOQhPBGRWm4QD6xQ2hPcM3Fj9ZxmCQAQ8O0k+xJu4DfLph
	 OFb83rF+9CK5CVKoIvSPAqWejYc7SjQsl4zpVF71upDmLQl1ND91LZnqKBWay/OOBHVn7
	 H33oyLiP/jxHxDiyqINUhiPBZwRzoSftvdvsl9HKr0IY50Ylh5xKAmBbgnSfcXHRa1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997962;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=fNMEhacPc9GtQfDYsuo+Kvfy9vdpSd2VYJ09khn7AfY=;
	b=LLve2BqADxXbZ6ib/UJT7gion2DRQFYTbvCrgWAnHCIHMFJd7uBpIlf/bfVWYUIkQWhj
	 dPS5XkmpLtONgcE9m2nDtTwxPwspOMx4kHWpnZGplfE8Byt4/mXnJObEU/atm1+fot33Q
	 UkSHech4O04HUPju63ixYEvwa+GFADzF18bWjozd5BKp2sOukzyndquhXoqAFRXZnh1sT
	 vkGpItmCMoZiXJAMrhOwzgwfDsDVIyBbSRr3DR/BuRXPK36PB9e7PtqxYJ/q9zgCBhKHt
	 s1IWhrRz1edPFeEfXXruPbOB/JhHD+eqg+chWAM1j7He2QuYjmfTf9BTX+/G77yEgkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cDJIlRx9;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cDJIlRx9;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C916B606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C916B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cDJIlRx9;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cDJIlRx9
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C2874221CD
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797997959; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=fNMEhacPc9GtQfDYsuo+Kvfy9vdpSd2VYJ09khn7AfY=;
	b=cDJIlRx9Q4u+osLrES5PGtVI8UFIgQ40a/O4lcU40w58Y8Ehe/jXAzCJT5V2bHO33g2ZxJ
	V2XfAkKX9svpBsJizzUTD2vTghpydZn9Ck+suGk4xoPeucTzaNfkzZjpZlXy3+jK2++7V8
	wgV3BSL8wMlqdULNPp2IguTcu2K3XPg=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=cDJIlRx9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797997959; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=fNMEhacPc9GtQfDYsuo+Kvfy9vdpSd2VYJ09khn7AfY=;
	b=cDJIlRx9Q4u+osLrES5PGtVI8UFIgQ40a/O4lcU40w58Y8Ehe/jXAzCJT5V2bHO33g2ZxJ
	V2XfAkKX9svpBsJizzUTD2vTghpydZn9Ck+suGk4xoPeucTzaNfkzZjpZlXy3+jK2++7V8
	wgV3BSL8wMlqdULNPp2IguTcu2K3XPg=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9DD7213523
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:52:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id BF1BO4VFK2s2XgAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:52:38 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: reject the mount if multiple replace target devices are scanned
Date: Wed, 23 Dec 2026 14:22:16 +1030
Message-ID: <d038bf226ad8a14f1c44764c8b3e86d63bf0398d.1797997901.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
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
X-Rspamd-Queue-Id: C2874221CD
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,suse.com:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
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

Unlike regular devices, which has a device item in chunk tree recording
the device uuid, replace target device never shows up in chunk tree.

This means we never validate the device uuid, and allowing multiple
replace target devices to show up for the same fs_devices.
This is a very rare corruption case, currently btrfs allows to mount
such cursed fs.

But all other multi-device systems like LVM, will reject to enable LVs
if there are conflicting VGs or PVs.

Here introduce a similar btrfs concept, that if devices assembly failed
with duplicated devid 0 devices, then refuse to mount the fs completely.

When such error happened, one has to forget all involved devices, and
only scan the correct device to continue.

Please note that, this only rejects devices with different dev uuid. For
completely binary clones, it's out of the reach of this patch (aka,
pre-existing problems).

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/volumes.c | 36 ++++++++++++++++++++++++++++++++++++
 fs/btrfs/volumes.h |  2 ++
 2 files changed, 38 insertions(+)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 7d630760688a..6e6caf6de8d9 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -779,6 +779,18 @@ static bool should_rename_device(const struct btrfs_device *dev)
 	return ret;
 }
 
+static struct btrfs_device *find_replace_tgtdev(struct btrfs_fs_devices *fs_devices)
+{
+	struct btrfs_device *device;
+
+	lockdep_assert_held(&fs_devices->device_list_mutex);
+
+	list_for_each_entry(device, &fs_devices->devices, dev_list)
+		if (device->devid == BTRFS_DEV_REPLACE_DEVID)
+			return device;
+	return NULL;
+}
+
 /*
  * Add new device to list of registered devices
  *
@@ -868,6 +880,22 @@ static noinline struct btrfs_device *device_list_add(const char *path,
 			return ERR_PTR(-EBUSY);
 		}
 
+		if (devid == BTRFS_DEV_REPLACE_DEVID) {
+			struct btrfs_device *tgtdev = find_replace_tgtdev(fs_devices);
+
+			if (tgtdev && tgtdev->devt != path_devt) {
+				btrfs_err(NULL,
+"duplicate replace target device %s (%d:%d), already registered %s (%d:%d), scanned by %s (%d)",
+					  path, MAJOR(path_devt), MINOR(path_devt),
+					  btrfs_dev_name(tgtdev),
+					  MAJOR(tgtdev->devt), MINOR(tgtdev->devt),
+					  current->comm, task_pid_nr(current));
+				fs_devices->assembly_failed = true;
+				mutex_unlock(&fs_devices->device_list_mutex);
+				return ERR_PTR(-EEXIST);
+			}
+		}
+
 		nofs_flag = memalloc_nofs_save();
 		device = btrfs_alloc_device(NULL, &devid,
 					    disk_super->dev_item.uuid, path);
@@ -1025,6 +1053,7 @@ static struct btrfs_fs_devices *clone_fs_devices(struct btrfs_fs_devices *orig)
 		return fs_devices;
 
 	fs_devices->total_devices = orig->total_devices;
+	fs_devices->assembly_failed = orig->assembly_failed;
 
 	list_for_each_entry(orig_dev, &orig->devices, dev_list) {
 		const char *dev_path = NULL;
@@ -1268,6 +1297,13 @@ static int open_fs_devices(struct btrfs_fs_devices *fs_devices,
 	s64 __maybe_unused value = 0;
 	int ret = 0;
 
+	if (fs_devices->assembly_failed) {
+		btrfs_err(NULL,
+	"fsid %pU failed device assembly, forget its devices and rescan",
+			  fs_devices->fsid);
+		return -EUCLEAN;
+	}
+
 	list_for_each_entry_safe(device, tmp_device, &fs_devices->devices,
 				 dev_list) {
 		int ret2;
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 1ea7d66a8479..ca39476e2f90 100644
--- a/fs/btrfs/volumes.h
+++ b/fs/btrfs/volumes.h
@@ -437,6 +437,8 @@ struct btrfs_fs_devices {
 	bool seeding;
 	/* The mount needs to use a randomly generated fsid. */
 	bool temp_fsid;
+	/* Fatal errors hit during device assembly, mounting the fs must fail. */
+	bool assembly_failed;
 	/* Enable/disable the filesystem stats tracking. */
 	bool collect_fs_stats;
 
-- 
2.98.0

