Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251115;
	b=iQL9PStykQhZqUKghOL4WJo/UWAw8eCLY5shmiFU6vxjOa7Slv9dip9cB0jRn6uZ+JsF
	 VirrlWX48wxp/13xIh3oVG34Y5JDzLUK8cAGv0v8hfssbwU95VPIbxHYUIeW7SeVr0SeR
	 YHfBkkO+u1jQCe+vVzO3+nRHkzrmhr6C5WdCOShI3lLCvmiKqEEVgWB/LHDdvvKGTETul
	 EkiCxbUzRsNEo56eNJRX8VIfIbDAimJEjUn9Ln0siWk16cOD9Mmi7f7tz/+Q0Pw9OzkfG
	 0XZ9oeVbYsHXm83daSu/+QgfXArrVYcBelwfQCehX1XpBIr/iKgP4pjklWBQymTCkBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251115;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eU04FBF4d1+JrWj8B4z1y7Qw7RSvXylvDBRXBPOe32M=;
	b=3OJH/RwoJT4jQWvNzA27JRuYEtLGZlkypPODlaPAyxxUDonVs2s9YuqmPdowRifoxUoq
	 +T5BmKf/YnQfZ/Tt9Jazro4zSd/OSmu8m2/liU3ItWWA6n+1PNkfBjqKI/FS7HFbO3BR8
	 eGiuDuORhqXcvaxbWX90BdyPGSiGnyIKTdNLkO2jxVXZbBpU4gsf0v355UmrLDciO7jtO
	 co1lZJYMvAGm1a65HjHL0vNpYldruTHo9mOfk7qwT7oY+QFffn6IySEm+FQekgmtHBd/+
	 giIUBDHIPW3HLZ8fE2yzKtQR/cGQ8qA46itzXsKT6vmM5qrFpeVEWrZ7lANqBXyeWlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiVgWIzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E97D3606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 12:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiVgWIzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359731F00936
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 12:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251114;
	bh=eU04FBF4d1+JrWj8B4z1y7Qw7RSvXylvDBRXBPOe32M=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=kiVgWIzd/XFbOJTi5/ZOYn+vmjdkhyEWA5cKVZKrbafoAw3YsRLGKnVzWJ0KuEyyZ
	 ZZzatk2OGeFY/6zxbgIDRFomFaKj5f5KTU8vVmxeNgJWVrj8MN2rTMYW2E56LWrRhy
	 lK9XGPP14CX8sfp1oKdIdlwBgg2XacL9u2WtdHspX/0/J0qfIi437AZaiApuTLI9s9
	 4nvBhMNJ8hZ4pQxNdYpNsTIdBa9TSNsN4ZhCYsICwEwhWJ3Gw1ms7RFgpYPECY2Cuj
	 5TPBZgDZeBemCpCfS+T8ZTx9a+lw+H0EpEyrej8P+LxLdadNOOL8HKagryuLnc4R8L
	 1s0KqrmmdOBpQ==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: handle disabled qgroup mode in in qgroup_mode_show()
Date: Mon, 14 Dec 2026 12:25:11 +0000
Message-ID: <5b21ae3704e45446c7edfd43d4ae00177bae0371.1797251017.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <5a23ece9a24afebc3f1bd4daa65811f59a7665f1.1797250058.git.fdmanana@suse.com>
References: <5a23ece9a24afebc3f1bd4daa65811f59a7665f1.1797250058.git.fdmanana@suse.com>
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
Fixes: 0182764a21b2 ("btrfs: sysfs: expose quota mode via sysfs")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---

V2: Correct the Fixes tag with the right commit.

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

