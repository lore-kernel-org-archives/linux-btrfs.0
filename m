Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878461;
	b=0+W41kL7gF1RzASCfU14jFhRl/x4IMncy7MiE9ANrwcflmqcp003bCj9SXGEuhtVim4p
	 uuaX5055EEdqCpYvIpuJ0Bo455l2No2lxGDAim2b0lLSyQWoWIO7lKQ3zQRPVseajXO+x
	 rz2hRaJMLZTX3YcLcEHlFeq1+IcHtuftKbZAV0MjDaJbtkdILM6roOe8CV5bVwm0Bw5BG
	 uzc2XJ0XdXOfShUVdvQ41jDE7c90ODp9b0U6ZppeRlVWe48EnE3RBE17yDVR0Jpm24/PT
	 dBy3j5JH09SMsnas0knAoa8imtk39PW1SNHynsJxruVr3uoi6g5Rfm30oS6g12AWHJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878461;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=uCjHcrrdE/3qHtbckXRffULTZSbOSEVts5S9JR3NKrk=;
	b=xv46w4vVQ6h8Kv0eJ3a/Wnl4tvIjHJBzQDj2AyPVorNXQd3/I9M/WjfZV+TI2HKU1z0S
	 yWMyshXUivYjPfFlchEARimJ9xVHpbQKFfMUw+27QLyA6o3Ro7/2fH9q7LUlWH56770S0
	 RLz6zTd7iTHribtaGUmIVLO9yXQQZyriyzxisaVm8Iu9Hv+Mddeo6hJDApkQy/sqctd06
	 EM+8Xa8iUkVOM9Yvc+U7LhK6PSjEpY9tw1XuI+bxrM9SCgD4b9iBKII6IM19nsjN9WS0m
	 0ggFRoyikEV/G6yqesJM9FgEofZEsZiXVClu6xwB9gZD2ZsDfyi+jFSjIv+nwypNFNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iH2h+XBd;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iH2h+XBd;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6619B606A33A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 04:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6619B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iH2h+XBd;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iH2h+XBd
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6D762220B7;
	Thu, 10 Dec 2026 04:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796878455; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=uCjHcrrdE/3qHtbckXRffULTZSbOSEVts5S9JR3NKrk=;
	b=iH2h+XBd+AlCyCNRarAh56rAAcH/3B3FDfcnTs+LMd6XVER9PdsOudiWN1B9G8OqrNG38o
	GigJUTivtj52LLlU9wlxwdCOzLLRcpE8AN3I9OXMNG+Fm+QzCT1QBhRbSgPqixdPWVjowD
	90wjikQc3ysE0K8T2+g/420A2gF2epg=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=iH2h+XBd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796878455; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=uCjHcrrdE/3qHtbckXRffULTZSbOSEVts5S9JR3NKrk=;
	b=iH2h+XBd+AlCyCNRarAh56rAAcH/3B3FDfcnTs+LMd6XVER9PdsOudiWN1B9G8OqrNG38o
	GigJUTivtj52LLlU9wlxwdCOzLLRcpE8AN3I9OXMNG+Fm+QzCT1QBhRbSgPqixdPWVjowD
	90wjikQc3ysE0K8T2+g/420A2gF2epg=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id ED66313527;
	Thu, 10 Dec 2026 04:54:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o1nXEXUwGmtrCgAAD6G6ig
	(envelope-from <wqu@suse.com>); Thu, 10 Dec 2026 04:54:13 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH] btrfs: only create label sysfs file after everything is fine
Date: Thu, 10 Dec 2026 15:23:55 +1030
Message-ID: <2a65ecc0f4ddb94b8adf2df365eb94bef684b8a6.1796878431.git.wqu@suse.com>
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
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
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
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email,suse.com:dkim];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.com:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 6D762220B7

There is a bug report that at mount time, `/sys/fs/btrfs/<fsid>/label`
can be create when the transaction_kthread is not yet created.

Then modifying that `label` file during mount can lead to a NULL pointer
dereference.

The same can happen during unmount in the opposite direction too.

The label file is a special case, as all other writebale sysfs files are
only touching specific non-pointer members inside fs_info, only label is
touching the transactin_kthread pointer.

So treat label file differently, using dedicated
btrfs_sysfs_(add|remove)_label() helpers to create/delete the label
file.

The label file now appears when the mount completes instead of when the
fsid directory is created, so that no one can modify the label before
the transaction_kthread is created.

The teardown also happens early, before anything during umount.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261210034016.1491072-1-cucdylandeng@gmail.com/
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/disk-io.c |  9 +++++++++
 fs/btrfs/sysfs.c   | 21 ++++++++++++++++++++-
 fs/btrfs/sysfs.h   |  2 ++
 3 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index a7d81d04c773..833fb43a2962 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -3809,6 +3809,13 @@ int __cold open_ctree(struct super_block *sb, struct btrfs_fs_devices *fs_device
 		goto fail_qgroup;
 	}
 
+	ret = btrfs_sysfs_add_label(fs_info);
+	if (ret) {
+		btrfs_err(fs_info, "failed to init sysfs label interface: %pe",
+			  ERR_PTR(ret));
+		goto fail_qgroup;
+	}
+
 	if (sb_rdonly(sb))
 		return 0;
 
@@ -4368,6 +4375,8 @@ void __cold close_ctree(struct btrfs_fs_info *fs_info)
 {
 	int ret;
 
+	btrfs_sysfs_remove_label(fs_info);
+
 	set_bit(BTRFS_FS_CLOSING_START, &fs_info->flags);
 
 	/*
diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
index 51ad79220057..9f0ba03a1334 100644
--- a/fs/btrfs/sysfs.c
+++ b/fs/btrfs/sysfs.c
@@ -1434,7 +1434,10 @@ BTRFS_ATTR_RW(, bg_reclaim_threshold, btrfs_bg_reclaim_threshold_show,
  * Path: /sys/fs/btrfs/<uuid>/
  */
 static const struct attribute *btrfs_attrs[] = {
-	BTRFS_ATTR_PTR(, label),
+	/*
+	 * The label file is a special one, check
+	 * btrfs_sysfs_add_label() and btrfs_sysfs_remove_label().
+	 */
 	BTRFS_ATTR_PTR(, nodesize),
 	BTRFS_ATTR_PTR(, sectorsize),
 	BTRFS_ATTR_PTR(, clone_alignment),
@@ -2243,6 +2246,22 @@ int btrfs_sysfs_add_mounted(struct btrfs_fs_info *fs_info)
 	return ret;
 }
 
+/*
+ * The label store wakes up the transaction kthread, so the attribute must only
+ * exist while that kthread is running.
+ */
+int btrfs_sysfs_add_label(struct btrfs_fs_info *fs_info)
+{
+	return sysfs_create_file(&fs_info->fs_devices->fsid_kobj,
+				 BTRFS_ATTR_PTR(, label));
+}
+
+void btrfs_sysfs_remove_label(struct btrfs_fs_info *fs_info)
+{
+	sysfs_remove_file(&fs_info->fs_devices->fsid_kobj,
+			  BTRFS_ATTR_PTR(, label));
+}
+
 static ssize_t qgroup_enabled_show(struct kobject *qgroups_kobj,
 				   struct kobj_attribute *a,
 				   char *buf)
diff --git a/fs/btrfs/sysfs.h b/fs/btrfs/sysfs.h
index 05498e5346c3..76ccb2967d6d 100644
--- a/fs/btrfs/sysfs.h
+++ b/fs/btrfs/sysfs.h
@@ -36,6 +36,8 @@ int __init btrfs_init_sysfs(void);
 void __cold btrfs_exit_sysfs(void);
 int btrfs_sysfs_add_mounted(struct btrfs_fs_info *fs_info);
 void btrfs_sysfs_remove_mounted(struct btrfs_fs_info *fs_info);
+int btrfs_sysfs_add_label(struct btrfs_fs_info *fs_info);
+void btrfs_sysfs_remove_label(struct btrfs_fs_info *fs_info);
 void btrfs_sysfs_add_block_group_type(struct btrfs_block_group *cache);
 int btrfs_sysfs_add_space_info_type(struct btrfs_space_info *space_info);
 void btrfs_sysfs_remove_space_info(struct btrfs_space_info *space_info);
-- 
2.56.1

