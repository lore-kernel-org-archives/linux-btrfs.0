Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176492;
	b=PRBlmkJhiHRt49CZY3RWT3R0GDpQ5Xd/4BPYyTEgJWSL6dJlvDV3jUnitWV1oik0H0AK
	 xMgAfE9U+9QePRM7Ppo3MXcIUvH/u7FOTg8bUCnd1+TQ3+CSgVe0z+IlVfqIHq56MnaWe
	 LVzCYXCRizrYsEozZWsejcWFNioZ8Rg2belsdFE6YudahKqWRvkQ/KatzR9m1wLHbX/HN
	 fIC88S7Zmcw/QbhSVkbbyy8pq+EMaB9to+1xQ8zW1eBT7tqBaOVSJoXmyie0fPF5Bgdtj
	 0BYeDpRr/d6PHqOY4KMxw4GJ/H7iS0W40lDLQNRuFOSfrfhseXaHq9WGsa5p7JlAtBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176492;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=MXpR/wQBblKBeVB+fPZpjgRKa4DMlbmG40mkT+pzOy0=;
	b=mNc5gPB720PpRVwzPeM5SUOd63M+o2wvB+u6/oTFz3ON2CJPPtCL7O/hWNvqtnd5FLC0
	 bGRjFfNsiyA2yb6eLeFpcPg6sMRYgGbAkcVRlOfEEp2vf+tmu7j8QvG8T/kgGHjvKadWz
	 qrARgsy6x7MfF5ZnHzq2RAyFiH5WRY1edzaYsU68e+N7TX7+8VY+twqfU8VSDNE/OTOB2
	 XhxVbT2lAZiQmOYZR9V20zeiIm4nA6zHVglcgSYf0b+uJUteD2wyWhq7ClFdwgNPLleH7
	 UxPBYd+uXOZOUEYuvDSbUJzYSXUWBsGM6Aly8HT3qlnWqtWAvUxKPeGo/R1cmvtr98A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EMOAzRoJ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EMOAzRoJ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2BF606A31F
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EMOAzRoJ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EMOAzRoJ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1B758222C3
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798176489; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MXpR/wQBblKBeVB+fPZpjgRKa4DMlbmG40mkT+pzOy0=;
	b=EMOAzRoJ7IsYvH6GFiXY3DU7MqGdTsEGQSrxZlxeoF0318LVZBR6rXr5J7ORrZY1gP/W4F
	xuRCCixW9oApTukpu6Mi8/BUvkHjQ19V1FO2N+trtZGm3X2usNxbiQyojiC9SFOu6NNJuF
	/gj67tzf+lrOE4qcBtndYGq99WgAVdg=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=EMOAzRoJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798176489; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MXpR/wQBblKBeVB+fPZpjgRKa4DMlbmG40mkT+pzOy0=;
	b=EMOAzRoJ7IsYvH6GFiXY3DU7MqGdTsEGQSrxZlxeoF0318LVZBR6rXr5J7ORrZY1gP/W4F
	xuRCCixW9oApTukpu6Mi8/BUvkHjQ19V1FO2N+trtZGm3X2usNxbiQyojiC9SFOu6NNJuF
	/gj67tzf+lrOE4qcBtndYGq99WgAVdg=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DCC3B1342D
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xrdcM+P+LWsCPwAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:07 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 2/2] btrfs: reject the mount if multiple replace target devices are scanned
Date: Fri, 25 Dec 2026 15:57:45 +1030
Message-ID: <31a4963fcf600ce577a0414fde182b82033fdc4a.1798176362.git.wqu@suse.com>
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
	FROM_HAS_DN(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 1B758222C3
X-Spam-Flag: NO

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

When such error happened, one has to forget all unmounted devices (aka,
"btrfs device scan -u" without any device path), and only scan the
correct devices to continue.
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
index 559f67b0808b..2c6a95c9d51f 100644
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
+	"fsid %pU failed device assembly, forget all unmounted devices and rescan",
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

