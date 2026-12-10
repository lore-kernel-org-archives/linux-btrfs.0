Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925977;
	b=iJZ8nM2GuCmG7eKE5xHJhv1hdLHqZBjSIW08UvNfJvwr9Qx43Vbcr+GqaLaD4F28b5ii
	 ZBG7Va8jxz9adNADaJubRxb/T7kIhFG3KLf/X7B42hbdvnr7+qzF41g9M+kwuaEcf+D1L
	 /i6PaP1+pAMohOcrdypG8T2Xal56K7KPoK1jou7tAyqDfChRIMBEEezXyiv3f0N/Z6AgY
	 i6paWXHsXGTxq366FKZjstiDeid/Y3BGKc/qxvR6uoZ4oXNPrNaYTFinNH7USYqTQmYCd
	 jHk+LomdBjP13e/neixGIax0CLuNC4GeZvgTGImm3JuGAlPNuMay7FAtMXVkoji5HaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925977;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2h9hc1+BBn/+Ygh1n3uA1z5+TBEo4G6NZoua6b5xQIo=;
	b=3JPwAhIOhoLhyFxzgvw/GJyKWwvfPRh4D6uVPLGqJoIWbTw8TyPQAu1cPOJgl0GQB8fl
	 vvTixW2HOMjF90KdusNJbiGNck5VpLXTS27I5A/OZXFkwPNHUlSDvDBkHb771XSwdUQqj
	 OJp3Fa1XliwvIUCQ1oE66UMmPWAxogq75hXmoHEMERjaAWo1YDXnqopkEnnESkYYvvaLk
	 VGnkv9EQGRx6VXVvjF0VQSN/tgZ+D1XXhKABXizxP5K5ispCSU8qDBEWsMhVWbXWuypxq
	 2Ns+AVMMMvrMZWTzzyBqOUOCxGUzdJryIPxP+rOXv1aFXcHcXfSJBJCK7uS/UkeNjiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hn1GYwlN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057AF606A325
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 18:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hn1GYwlN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E421F00A07
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 18:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925976;
	bh=2h9hc1+BBn/+Ygh1n3uA1z5+TBEo4G6NZoua6b5xQIo=;
	h=From:To:Subject:Date;
	b=Hn1GYwlNSlprQCZ2TdIsXExAWgCLlEhwA1kxXjehUhELz4pprXy3LgTlNB9Wb3xkc
	 k9BPbWp+l6kwDuB/1CkbO6X5bLi0/TiIox/1KUV8ULcB5xyobLlOrkoBcMuXFDOEDM
	 L424f9JEj/bfzlERRuH4CqSSPgypIZeCiuul+xeO9meUPO11y92ykB8MKyQThkEOve
	 YJEudDOYtJhQqgVpl4c80yeIfMWhAdKA9tnUEz7uLY4JWqH/5TITFyBUgcKtmu6DYy
	 jdFpdZU9jryG4RolZiTi44T5+wJi5jC7IinCOZE6fzm6KinJ5Y1mRdyAM9RTsr0EdL
	 eg62Q3g7P+JcA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: fix race between removing a qgroup and sysfs access
Date: Thu, 10 Dec 2026 18:06:12 +0000
Message-ID: <ffb49b107b0173961c3b217702a86170d27eb934.1796924502.git.fdmanana@suse.com>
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

Sashiko reported that we have a race between freeing a qgroup (which
happens when disabling qgroups, in an error path when enabling qgroups and
during unmount and when removing a qgroup) and accessing qgroup sysfs
files:

  CPU 0 (qgroup removal)              CPU 1 (sysfs access)
  ----------------------              --------------------
                                      [sysfs operation]
                                        kobject_get(&qgroup->kobj);
  btrfs_free_qgroup_config()
    btrfs_sysfs_del_one_qgroup()
      kobject_put(&qgroup->kobj);
    kfree(qgroup);
                                        kobject_put(&qgroup->kobj);
                                        qgroup_release()
                                          memset(&qgroup->kobj, 0, ...);

The problem is that we kfree the qgroup while someone else is still
holding a reference on its kobject.

Fix this by initializing the qgroup's kobject when inserting it into the
rbtree, having btrfs_sysfs_add_one_qgroup() and
btrfs_sysfs_del_one_qgroup() only add/remove the sysfs entry, and dropping
the kobject reference with kobject_put() instead of calling kfree()
directly. This way qgroup_release() frees the qgroup once its reference
count drops to 0 instead of zeroing the kobject with memset().

Link: https://sashiko.dev/#/bug/linux-53782f02-9e26-4c3d-b2de-467c4f019609
Fixes: 49e5fb46211d ("btrfs: qgroup: export qgroups in sysfs")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/qgroup.c |  5 +++--
 fs/btrfs/sysfs.c  | 24 ++++++++++++------------
 fs/btrfs/sysfs.h  |  1 +
 3 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index ab382f41957f..41553298f227 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -219,6 +219,7 @@ static struct btrfs_qgroup *add_qgroup_rb(struct btrfs_fs_info *fs_info,
 	INIT_LIST_HEAD(&prealloc->dirty);
 	INIT_LIST_HEAD(&prealloc->iterator);
 	INIT_LIST_HEAD(&prealloc->nested_iterator);
+	btrfs_sysfs_init_qgroup(prealloc);
 
 	return prealloc;
 }
@@ -683,7 +684,7 @@ void btrfs_free_qgroup_config(struct btrfs_fs_info *fs_info)
 		__del_qgroup_rb(qgroup);
 		spin_unlock(&fs_info->qgroup_lock);
 		btrfs_sysfs_del_one_qgroup(fs_info, qgroup);
-		kfree(qgroup);
+		kobject_put(&qgroup->kobj);
 		spin_lock(&fs_info->qgroup_lock);
 	}
 	spin_unlock(&fs_info->qgroup_lock);
@@ -1923,7 +1924,7 @@ int btrfs_remove_qgroup(struct btrfs_trans_handle *trans, u64 qgroupid)
 	 * the mutex kernfs_mutex through kernfs_remove_by_name_ns().
 	 */
 	btrfs_sysfs_del_one_qgroup(fs_info, qgroup);
-	kfree(qgroup);
+	kobject_put(&qgroup->kobj);
 out:
 	mutex_unlock(&fs_info->qgroup_ioctl_lock);
 	return ret;
diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
index 51ad79220057..71a823acf71e 100644
--- a/fs/btrfs/sysfs.c
+++ b/fs/btrfs/sysfs.c
@@ -2420,7 +2420,7 @@ static void qgroup_release(struct kobject *kobj)
 {
 	struct btrfs_qgroup *qgroup = container_of(kobj, struct btrfs_qgroup, kobj);
 
-	memset(&qgroup->kobj, 0, sizeof(*kobj));
+	kfree(qgroup);
 }
 
 static const struct kobj_type qgroup_ktype = {
@@ -2429,26 +2429,28 @@ static const struct kobj_type qgroup_ktype = {
 	.default_groups = qgroup_groups,
 };
 
+void btrfs_sysfs_init_qgroup(struct btrfs_qgroup *qgroup)
+{
+	kobject_init(&qgroup->kobj, &qgroup_ktype);
+}
+
 int btrfs_sysfs_add_one_qgroup(struct btrfs_fs_info *fs_info,
 				struct btrfs_qgroup *qgroup)
 {
 	struct kobject *qgroups_kobj = fs_info->qgroups_kobj;
-	int ret;
 
 	if (btrfs_is_testing(fs_info))
 		return 0;
-	if (qgroup->kobj.state_initialized)
+	if (qgroup->kobj.state_in_sysfs)
 		return 0;
 	if (!qgroups_kobj)
 		return -EINVAL;
 
-	ret = kobject_init_and_add(&qgroup->kobj, &qgroup_ktype, qgroups_kobj,
-			"%hu_%llu", btrfs_qgroup_level(qgroup->qgroupid),
-			btrfs_qgroup_subvolid(qgroup->qgroupid));
-	if (ret < 0)
-		kobject_put(&qgroup->kobj);
+	ASSERT(qgroup->kobj.state_initialized);
 
-	return ret;
+	return kobject_add(&qgroup->kobj, qgroups_kobj, "%hu_%llu",
+			   btrfs_qgroup_level(qgroup->qgroupid),
+			   btrfs_qgroup_subvolid(qgroup->qgroupid));
 }
 
 void btrfs_sysfs_del_qgroups(struct btrfs_fs_info *fs_info)
@@ -2512,10 +2514,8 @@ void btrfs_sysfs_del_one_qgroup(struct btrfs_fs_info *fs_info,
 	if (btrfs_is_testing(fs_info))
 		return;
 
-	if (qgroup->kobj.state_initialized) {
+	if (qgroup->kobj.state_in_sysfs)
 		kobject_del(&qgroup->kobj);
-		kobject_put(&qgroup->kobj);
-	}
 }
 
 /*
diff --git a/fs/btrfs/sysfs.h b/fs/btrfs/sysfs.h
index 05498e5346c3..06ce6e775ac8 100644
--- a/fs/btrfs/sysfs.h
+++ b/fs/btrfs/sysfs.h
@@ -41,6 +41,7 @@ int btrfs_sysfs_add_space_info_type(struct btrfs_space_info *space_info);
 void btrfs_sysfs_remove_space_info(struct btrfs_space_info *space_info);
 void btrfs_sysfs_update_devid(struct btrfs_device *device);
 
+void btrfs_sysfs_init_qgroup(struct btrfs_qgroup *qgroup);
 int btrfs_sysfs_add_one_qgroup(struct btrfs_fs_info *fs_info,
 				struct btrfs_qgroup *qgroup);
 void btrfs_sysfs_del_qgroups(struct btrfs_fs_info *fs_info);
-- 
2.53.0

