Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174309;
	b=TbuYS/8Psv5grI/J2iQsVc8F1bPDznLIRBHNJ2IamfPqK+WsI6ekk0I9Y4bt5Vp3PV7N
	 hhHB/DQW4ZfeDhY34YOjyTM5kj4+yjSzhHnKzctsnr0Ey1MC7modfxi77U6gfNz/E16cs
	 mYlsDeKM8Mwq4jFa1muHzQ2yq1xy5EWN3WR0gseC2MRYdD6MTkxm9CAh4Wg9LVwlNTKYb
	 ohZsrusFu80CVT0BU3ym4avH0ex5Zf3Oe0pNzagpr6NSdGKcbnKmUcM0maXgO7/9IdgVG
	 9ORnIC1F3gaJYx8bDm/UBLlPWoHrQ6q8//OeTBKLsgt0WTvqLGDb0NBY0abuZTCheZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174309;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=avWgYPOgJ92py7Jd5TGdXsdKcvnJ9FbxZo6XO2rVwdE=;
	b=vNBEN+uQ0w1S9vfUnbEr9+l1mY5AqYM8FiuWCRWYiC6pQ6IYvvDEoz+K06SQRes5TUal
	 6sHj/VPJeV9fH0AnZwJHn7Ah33d3pgeWnpXnqCy1uGjI+tAh8dKjxJ4xG+/6or2FTVD72
	 ugQdFduhyDHxI1dYOnBoWjJu9znAi8So6TzfzRDLDk9yw3HuQRmomCLDN8AQXxuBNASJt
	 T3iBmx3LMpYCN4bFyMwrlftqKM44WcV2DBRHEywAnrh7nYxArMx7KOzlZppiooHK00BrI
	 /uEagHK/8zemJkSv9R69S1bID5oesXN0uy3WzEkDgZgI4Rc5UlyxcFCvcsqJpF9CTtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lxtOyXcD;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lxtOyXcD;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E59F606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E59F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lxtOyXcD;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lxtOyXcD
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 7761C1FCF2
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798174307; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=avWgYPOgJ92py7Jd5TGdXsdKcvnJ9FbxZo6XO2rVwdE=;
	b=lxtOyXcDGLkp0n0MeXiHQFSD2yJP0EVemD/DsvUtW7qbM1yj/N3utInRMQqNeTdOCufYjA
	OWZ+9LImWn2leaJ5RBmNq376QpnmCRIzR5SSeSqWgLPHw+6a4xEhY0PAZdr3QJUsPUmX20
	zAj5ilZKwDk1da5eGGI4b8SfgAtifRg=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=lxtOyXcD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798174307; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=avWgYPOgJ92py7Jd5TGdXsdKcvnJ9FbxZo6XO2rVwdE=;
	b=lxtOyXcDGLkp0n0MeXiHQFSD2yJP0EVemD/DsvUtW7qbM1yj/N3utInRMQqNeTdOCufYjA
	OWZ+9LImWn2leaJ5RBmNq376QpnmCRIzR5SSeSqWgLPHw+6a4xEhY0PAZdr3QJUsPUmX20
	zAj5ilZKwDk1da5eGGI4b8SfgAtifRg=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7829B1342D
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EUjwIV72LWssHgAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:46 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 2/2] btrfs: reject the mount if multiple replace target devices are scanned
Date: Fri, 25 Dec 2026 15:21:20 +1030
Message-ID: <8372e1269c3af0df864e16c495c041514709266d.1798174260.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 7761C1FCF2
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_NONE(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+];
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

When such error happened, one has to forget all devices of the fs, and
only scan the correct devices to continue.
This is intentional, I don't want to waste time and extra code to handle
such rare case.

Please note that, this only rejects devices with different dev uuid. For
completely binary clones, it's out of the reach of this patch (aka,
pre-existing problems).

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/super.c   |  7 +++++--
 fs/btrfs/volumes.c | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 fs/btrfs/volumes.h |  2 ++
 3 files changed, 53 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index a32a8a603c52..ded480732784 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -2305,8 +2305,11 @@ static long btrfs_control_ioctl(struct file *file, unsigned int cmd,
 			ret = PTR_ERR_OR_ZERO(device);
 			break;
 		}
-		ret = !(device->fs_devices->num_devices ==
-			device->fs_devices->total_devices);
+		if (device->fs_devices->assembly_failed)
+			ret = -EUCLEAN;
+		else
+			ret = !(device->fs_devices->num_devices ==
+				device->fs_devices->total_devices);
 		mutex_unlock(&uuid_mutex);
 		break;
 	case BTRFS_IOC_GET_SUPPORTED_FEATURES:
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 559f67b0808b..8f11f3583960 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -779,6 +779,36 @@ static bool should_rename_device(const struct btrfs_device *dev)
 	return ret;
 }
 
+/*
+ * Return true if another replace target device is already registered.
+ *
+ * If it is on the same block device, the old one is stale and will be
+ * removed by btrfs_free_stale_devices(), unless a mount is holding the
+ * fs_devices, which prevents the removal.
+ */
+static bool is_dup_replace_tgtdev(struct btrfs_fs_devices *fs_devices,
+				  const char *path, dev_t path_devt)
+{
+	struct btrfs_device *device;
+
+	lockdep_assert_held(&fs_devices->device_list_mutex);
+
+	list_for_each_entry(device, &fs_devices->devices, dev_list) {
+		if (device->devid != BTRFS_DEV_REPLACE_DEVID)
+			continue;
+		if (device->devt == path_devt && !fs_devices->holding)
+			return false;
+		btrfs_err(NULL,
+"duplicate replace target device %s (%d:%d), already registered %s (%d:%d), scanned by %s (%d)",
+			  path, MAJOR(path_devt), MINOR(path_devt),
+			  btrfs_dev_name(device),
+			  MAJOR(device->devt), MINOR(device->devt),
+			  current->comm, task_pid_nr(current));
+		return true;
+	}
+	return false;
+}
+
 /*
  * Add new device to list of registered devices
  *
@@ -838,6 +868,14 @@ static noinline struct btrfs_device *device_list_add(const char *path,
 		mutex_lock(&fs_devices->device_list_mutex);
 		device = btrfs_find_device(fs_devices, &args);
 
+		if (!device && devid == BTRFS_DEV_REPLACE_DEVID &&
+		    !fs_devices->opened &&
+		    is_dup_replace_tgtdev(fs_devices, path, path_devt)) {
+			fs_devices->assembly_failed = true;
+			mutex_unlock(&fs_devices->device_list_mutex);
+			return ERR_PTR(-EEXIST);
+		}
+
 		if (found_transid > fs_devices->latest_generation) {
 			memcpy(fs_devices->fsid, disk_super->fsid,
 					BTRFS_FSID_SIZE);
@@ -1016,6 +1054,7 @@ static struct btrfs_fs_devices *clone_fs_devices(struct btrfs_fs_devices *orig)
 		return fs_devices;
 
 	fs_devices->total_devices = orig->total_devices;
+	fs_devices->assembly_failed = orig->assembly_failed;
 
 	list_for_each_entry(orig_dev, &orig->devices, dev_list) {
 		const char *dev_path = NULL;
@@ -1259,6 +1298,13 @@ static int open_fs_devices(struct btrfs_fs_devices *fs_devices,
 	s64 __maybe_unused value = 0;
 	int ret = 0;
 
+	if (fs_devices->assembly_failed) {
+		btrfs_err(NULL,
+	"fsid %pU failed device assembly, forget all its devices and rescan",
+			  fs_devices->fsid);
+		return -EUCLEAN;
+	}
+
 	list_for_each_entry_safe(device, tmp_device, &fs_devices->devices,
 				 dev_list) {
 		int ret2;
diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
index 95edf3bc6905..706cd01c4321 100644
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

