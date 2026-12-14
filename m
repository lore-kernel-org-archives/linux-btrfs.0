Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250141;
	b=z9yDtR+WZI5iZ7kUpsInZ2BMw3dijKX+czguCi7MnMarTh+VvT7efuLD7IXlmOD13CtZ
	 AmUxYR98tAcrtQrMalND+RwV3/tXnQEm72kp3rjzR8VQi6hfmw/SDRDY+gZzfbc4vVVQV
	 dB9DvqRgLAMa9A8++fMop/1Cy3fiFuh03vr/9xrGOpYiPCJgYksEzHyovmU8cZ/Iz8bt1
	 9i/0Jk1fbLxlnJBG4jYgzZgUJCJLO/RC61JPG2Y/kOGrBbXks5QpLnQRRtKFGqXz6JAzB
	 vb4hAg10ckC3CYbJshiPkbVHVVyQRkidrq4/MlkZFQNR6r1L+WvgeloROEHV56wQE0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250141;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7kN3XDM7C74kGsLwRdd348c35HEIKZFfYOT/hq1P/OQ=;
	b=vWwuHmgkPMo8zpDH2kFAFA7yEZ6O0ZEKaWYWuQJinussDvf6m0LmAWjLp6xtBsiuD1kX
	 3jZUN1KjVPwLWobL//NqSAqERILl0bcT6prkUoI3v8dkF6qgqVbOR8p7JKZK65PYFcF7J
	 pSVoI0JCBd6vmsgdtOKS/bOJhegkKPDpa7sx8iRkYmasJG0N8SVk4TGtO1swz/FdE5ygZ
	 e6s5f9mL3rYLdru5wxQ/fmL2y9j9o1c47NeyZtkfqrHNmq+Tow0JW+DyeIAGV9QcVtfpe
	 icu8XxCmzrAElq9bp1p9nx8Fm5UgR0kfpdQMVrhefMT3KFyhWQtWu4np6cjCDarOr0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyAtPBxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CD4606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 12:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyAtPBxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6A01F00936
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 12:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250141;
	bh=7kN3XDM7C74kGsLwRdd348c35HEIKZFfYOT/hq1P/OQ=;
	h=From:To:Subject:Date;
	b=GyAtPBxW68SKB02ALFN/GlmF78YY4/U+V2hfR8hZlgJVgmoNAyKYL5FSrtX0jA0NY
	 40KmRroLlvhST6m28qwgHGdNcyORkmCPMM2HE1OVD/zDxCHxsJTkYbETHzso+0M5II
	 XcwPu718ammWcdlq6Sn2hbPIptj6qwAhFbWjz4XSYmiuRPUAwWgYuigcc78T4ROjZO
	 pyM+WKy32TpwlYs2rn5WcDWtAmxm7yqYSflUSkXrUnScpiEDC0arCgjXKljoNVinT4
	 CtW/9JOjz7/LRZSi1Etpq9pTLqoINDXf5Ww8Tu4HyPivZNWcL9jzFtY4mFdB6CfaiK
	 ohvdf+/2MdSfQ==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: handle disabled qgroup mode in in qgroup_mode_show()
Date: Mon, 14 Dec 2026 12:08:47 +0000
Message-ID: <5a23ece9a24afebc3f1bd4daa65811f59a7665f1.1797250058.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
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

From: Filipe Manana <fdmanana@suse.com>

In qgroup_mode_show(), triggered when reading the sysfs file
/sys/fs/btrfs/<uuid>/qgroups/mode, we take the fs_info->qgroup_lock
spinlock and then assert that qgroups are enabled (that fs_info->flags
has BTRFS_FS_QUOTA_ENABLED set). This assertion can be triggered during
a time window when qgroups are being enabled, as reported by Sashiko:

  CPU 0                               CPU 1
  -----                               -----
  btrfs_quota_enable()
    btrfs_sysfs_add_qgroups();
    mutex_unlock(qgroup_ioctl_lock);

                                      qgroup_mode_show()
                                        spin_lock(&fs_info->qgroup_lock);
                                        ASSERT(btrfs_qgroup_enabled(fs_info));
                                        // BUG: flag not yet set
                                        spin_unlock(&fs_info->qgroup_lock);

    spin_lock(&fs_info->qgroup_lock);
    set_bit(BTRFS_FS_QUOTA_ENABLED,
            &fs_info->flags);
    spin_unlock(&fs_info->qgroup_lock);

It can also be triggered while disabling quotas or while mounting a
filesystem:

1) During btrfs_quota_disable(), BTRFS_FS_QUOTA_ENABLED is cleared
   before waiting for rescan completion, flushing reservations, and
   starting a transaction, while btrfs_sysfs_del_qgroups() is only
   called later in btrfs_free_qgroup_config().

2) When mounting a filesystem we go to btrfs_read_qgroup_config(), which
   early on calls btrfs_sysfs_add_qgroups(), creating the qgroups/mode
   sysfs file and then much later, at the end of the function, we set
   BTRFS_FS_QUOTA_ENABLED in fs_info->flags.

So we have 3 similar time windows when the sysfs qgroups/mode file exists
but BTRFS_FS_QUOTA_ENABLED() is not set, triggered an assertion failure
if someone reads the sysfs file. An assertion is affectively a BUG_ON(),
triggering a crash, and assertions are enabled by default for some distros
like SUSE SLE (CONFIG_BTRFS_ASSERT=y).

Instead of reorganizing the creation and deletion of sysfs qgroup files,
fix this instead by handling not enabled qgroups in qgroup_mode_show(),
making it print the string "disabled" if BTRFS_FS_QUOTA_ENABLED is not
set.

Link: https://sashiko.dev/#/bug/linux-c2e4f31c-fb82-4b3f-b4c0-23323f4760f8
Fixes: 49e5fb46211d ("btrfs: qgroup: export qgroups in sysfs")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/sysfs.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
index 3e90e7858d3f..6903eb6b37a4 100644
--- a/fs/btrfs/sysfs.c
+++ b/fs/btrfs/sysfs.c
@@ -2280,23 +2280,27 @@ static ssize_t qgroup_mode_show(struct kobject *qgroups_kobj,
 				char *buf)
 {
 	struct btrfs_fs_info *fs_info = to_fs_info(qgroups_kobj->parent);
+	enum btrfs_qgroup_mode mode;
 	ssize_t ret = 0;
 
 	spin_lock(&fs_info->qgroup_lock);
-	ASSERT(btrfs_qgroup_enabled(fs_info));
-	switch (btrfs_qgroup_mode(fs_info)) {
+	mode = btrfs_qgroup_mode(fs_info);
+	spin_unlock(&fs_info->qgroup_lock);
+
+	switch (mode) {
 	case BTRFS_QGROUP_MODE_FULL:
 		ret = sysfs_emit(buf, "qgroup\n");
 		break;
 	case BTRFS_QGROUP_MODE_SIMPLE:
 		ret = sysfs_emit(buf, "squota\n");
 		break;
+	case BTRFS_QGROUP_MODE_DISABLED:
+		ret = sysfs_emit(buf, "disabled\n");
+		break;
 	default:
-		btrfs_warn(fs_info, "unexpected qgroup mode %d\n",
-			   btrfs_qgroup_mode(fs_info));
+		btrfs_warn(fs_info, "unexpected qgroup mode %d\n", mode);
 		break;
 	}
-	spin_unlock(&fs_info->qgroup_lock);
 
 	return ret;
 }
-- 
2.53.0

