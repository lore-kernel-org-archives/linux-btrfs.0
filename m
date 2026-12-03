Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796287681;
	b=z3f5gvfjZveYn/Z15z6KgfUz47mYdP6jyf0OtnTMnqLMzRyzYQ4tDwh7kT3Sl0unMDVd
	 l37WqrI6B/4CYp6r6nCdDj+ymYrnm0xuw9uDBKdP6Stokjz/U51frQ18SoK4moCXO+imn
	 uxfNXcR4FZw8Vd/6gJ4H4OusRJNgjC+nQuaG8nDia0WUIAxJ4zw2HmX531xGhBbKZP2L4
	 KY8PZGxdelU5QaFfQazRkOGz54cQzHsYxRh5lqSkX3xzZCPRtQ0/2LySEMtFSQ5vkhjiS
	 8R74Hk5dvlBB/IHbfFTRL1y45GvcgCA/SOToTqogBkcX3buSSciPtNF9hGsBxQian1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287681;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XzBBnVfkWlwlo553ZEV1KqBz7ysrJlFs9KcP4LGgmcQ=;
	b=O/R5Z3V+GxVIOXx7GTDpH0qfCuS8LTceclN3B5yRpUNBcf2WDdwRzsxHsuX4uLO3QNX2
	 LjDk7P3Gnrsw63oB9TRpKY8utVRmJK+FVKP7lEwilkYx5JTX9loBiXzSbZb9ELpj7KCE+
	 yx3Q31WrvfZBpNrKfxaDV3LuWNeVV63xkp3JVV0cl1pgtlyzTeCy3upNyOAIC5iIYosgk
	 xoW0ZEkiY7ebNym5sz7CTfpbJsf5ZN+xtLyIvMIOGRhrq/uvD1x7CkRhEWsV9LvjyvHd3
	 SctyGTdOYutqJ8txrOV2dRafmiQpHXOlpg1hJilClotXuccwgowbST+knbKlRMgKcfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3L+cHH5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC1A606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 08:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3L+cHH5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796287681;
	b=GU3DkFduBJnvRo6FELuIMho6vxQ798HtLDveRXZ7TbfNoJBXbXIqDEqFfENRo12CAypt
	 SVQdVXJD08HHdyQTN8/fRYxSo+Ye46ELBZugGLWh8HDZw3HYBG3JYVn0Y+NOpjwnxmv0X
	 4VDLBQKNqu+4UCnsPqoEMb0Df2GxG3vGIT7vokZDfEmGkW+tktyD7fJpx+uf+PP0bxDjq
	 CcKGGxwcYhB/l0YFOyANo/9PFaJucZNbvOCCPVyAyKiPpJjqqQlKsopfQ9i8wMBYuTskS
	 /63IeYLVRW7m/z5d3SPh78Q8N4OkEOdDr+QmVkrF+65YP9LC2L4Qkk5UdCBuM7xswUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796287681;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XzBBnVfkWlwlo553ZEV1KqBz7ysrJlFs9KcP4LGgmcQ=;
	b=Q+pX8FQ7PGhBqfpnaiYdFrfDbW3i8/saSP9kMp2oYx+KvZGySSJRQ7X8YLeZCI9HoOoC
	 iqu9q26uc9md3LVxZ3YPH52ZqHZPyrXWGhDIQ2jSRD8WuK7XTsQPAsGxVsTB25nxx0CLT
	 RELRzROuOztuYZLO6gKVaF9dgpEp4qKRimTB/QfHQiP1gsf5MsJAn9iJHzyL158fk4R38
	 Wugt1roF/kW8FYfbQ3pAYnWnZg7R09poVR8pLaWNrDcvgNjVX/nnq3RXtrUN0GCvumnsr
	 0CH85hteYBmyC0qICi+Y2CAD39jyMmlVcegV4Pff9qIZJN9vCQdAH3f64qYk670tTIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B73B71F000C1;
	Thu,  3 Dec 2026 08:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287681;
	bh=XzBBnVfkWlwlo553ZEV1KqBz7ysrJlFs9KcP4LGgmcQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Z3L+cHH5CVycneR5Ek/mDNKdoMM2lntXzN4zUYjrpIRfK2iNZ4rZEN3ei34zrwOV7
	 RMYE+GFhaowzcTGa1d8FpGc8+TICwvsu4RSV0HxZ+XjVOvbBa8+lZuGaYzPS52Jdj0
	 YShu8TC42QvRZcy9WkqVKtTAYdvSdcgLW7doTLmAv/IZ0BzcnJVkJbLuQ9UE/rzuQC
	 qH2gdhFuX1gk55esFWkAyJGaQmPEORIxgwzNCokZpiadMEAI/d2rT6N+jHmCBPuCt5
	 sPZPZ1kLZKZVOYQROHCsvt27Yj/5f2wUK84MbmoX3BHVatTJAo9Mhnvgfjn1kY63Rr
	 5WYtKckwLCTwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 16F1C4F885;
	Thu,  3 Dec 2026 08:48:00 +0000 (UTC)
From: Karthick Kumaran via B4 Relay <devnull+karthickkumaran.asv.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 00:47:54 -0800
Subject: [PATCH v2] btrfs: skip the subvol_sem write lock for a no-op
 subvolume flags change
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-btrfs-setflags-noop-read-lock-v2-1-f7465e59b04b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBBFr0Jm7Ringgor72FY1DKFiUBJhxAN4
 e5WTuDmJ+8v3ltBOQorVNkKkRdRCWMCc8jAdXZsGaVJDOZkLpQGn3P0isqz722rOIYwYWTbYB/
 cC9kx3bjM8+ZcQHJMkb28d/+jTtyJziF+9txCv/df80JIWLKhwlh/NVTe28FKf3RhgHrbti8il
 XGaygAAAA==
X-Change-ID: 20261202-btrfs-setflags-noop-read-lock-ece18e944d35
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, Boris Burkov <boris@bur.io>, 
 Leo Matrins <loemra.dev@gmail.com>, 
 Karthick Kumaran <karthickkumaran.asv@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796287682; l=4623;
 i=karthickkumaran.asv@gmail.com; s=20261201; h=from:subject:message-id;
 bh=v2Loa1p0DmnrjL/iIx7w8iXsEd8TqtVs7rS0zXDyA3A=;
 b=nu8XhcBfERiyemQAc34YgAtUsFplixWpI62RngZ6vjyoxhAtEPBoxIhcKrvof8kMY3Uy9Qr+I
 XZLh06WLDYqCj3ir+qwYC++44F3zFxP02TUJF6wLlRDpSYvNvqmPrOy
X-Developer-Key: i=karthickkumaran.asv@gmail.com; a=ed25519;
 pk=HwK16Nrj8POCgNqn86RsHS7oXoo+y5CTJNTtHf95UBQ=
X-Endpoint-Received: by B4 Relay for karthickkumaran.asv@gmail.com/20261201
 with auth_id=1715
X-Original-From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
Reply-To: karthickkumaran.asv@gmail.com
Content-Transfer-Encoding: 7bit

From: Karthick Kumaran <karthickkumaran.asv@gmail.com>

BTRFS_IOC_SUBVOL_SETFLAGS takes fs_info->subvol_sem for write and only then
checks whether the request changes anything.  Subvolume and snapshot
creation hold subvol_sem for read for the whole operation, which includes
flushing delalloc of the snapshot source and committing a transaction.  So
a request that changes nothing, such as clearing the read-only flag of a
subvolume that is already writable, has to wait for every snapshot
creation in progress.  While it waits, new readers queue behind it, so new
subvolume and snapshot creations are blocked too.

Do the no-op check with subvol_sem held for read instead, and take it for
write only if there is something to change.  The flags may change between
the two, in which case the request is applied as if it came after the
concurrent change, at worst writing the flags the subvolume already has, so
there is no need to check again under the write lock.

Compare the whole requested flags against the current ones, obtained by a
new helper that BTRFS_IOC_SUBVOL_GETFLAGS uses as well, so that a flag
supported in the future is taken into account by the no-op check without
having to update it.

The check comes after all the existing permission and argument checks, so
no-op requests fail with the same errors as before.

Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
---
Changes in v2:
- Do the no-op check only once, under the read lock, and drop the
  duplicated check under the write lock (review feedback).
- Compare the whole flags value through a new helper shared with
  BTRFS_IOC_SUBVOL_GETFLAGS, so that new flags are covered automatically
- Link to v1: https://lore.kernel.org/r/20261202-btrfs-setflags-noop-read-lock-v1-1-9e2152af7219@gmail.com
---
 fs/btrfs/ioctl.c | 42 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 35 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 3de41987b5f5..005789739ae6 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -1321,20 +1321,35 @@ static noinline int btrfs_ioctl_snap_create_v2(struct file *file,
 					 readonly, inherit);
 }
 
+/*
+ * Return the BTRFS_SUBVOL_* flags of a subvolume, as reported by
+ * BTRFS_IOC_SUBVOL_GETFLAGS.  Must be called with subvol_sem held.
+ */
+static u64 btrfs_root_subvol_flags(const struct btrfs_root *root)
+{
+	u64 flags = 0;
+
+	lockdep_assert_held(&root->fs_info->subvol_sem);
+
+	if (btrfs_root_readonly(root))
+		flags |= BTRFS_SUBVOL_RDONLY;
+
+	return flags;
+}
+
 static noinline int btrfs_ioctl_subvol_getflags(struct btrfs_inode *inode,
 						void __user *arg)
 {
 	struct btrfs_root *root = inode->root;
 	struct btrfs_fs_info *fs_info = root->fs_info;
 	int ret = 0;
-	u64 flags = 0;
+	u64 flags;
 
 	if (btrfs_ino(inode) != BTRFS_FIRST_FREE_OBJECTID)
 		return -EINVAL;
 
 	down_read(&fs_info->subvol_sem);
-	if (btrfs_root_readonly(root))
-		flags |= BTRFS_SUBVOL_RDONLY;
+	flags = btrfs_root_subvol_flags(root);
 	up_read(&fs_info->subvol_sem);
 
 	if (copy_to_user(arg, &flags, sizeof(flags)))
@@ -1352,6 +1367,7 @@ static noinline int btrfs_ioctl_subvol_setflags(struct file *file,
 	struct btrfs_trans_handle *trans;
 	u64 root_flags;
 	u64 flags;
+	bool noop;
 	int ret;
 
 	if (!inode_owner_or_capable(file_mnt_idmap(file), inode))
@@ -1376,11 +1392,23 @@ static noinline int btrfs_ioctl_subvol_setflags(struct file *file,
 		goto out_drop_write;
 	}
 
-	down_write(&fs_info->subvol_sem);
+	/*
+	 * Subvolume and snapshot creation hold subvol_sem for read for the
+	 * whole operation, including a transaction commit.  Check for a no-op
+	 * under the read lock, so that such a request neither waits for them
+	 * nor blocks new ones behind a queued writer.
+	 *
+	 * The flags may change before subvol_sem is taken for write.  That is
+	 * fine, the request is then applied as if it came after the concurrent
+	 * change, at worst writing the flags the subvolume already has.
+	 */
+	down_read(&fs_info->subvol_sem);
+	noop = (flags == btrfs_root_subvol_flags(root));
+	up_read(&fs_info->subvol_sem);
+	if (noop)
+		goto out_drop_write;
 
-	/* nothing to do */
-	if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root))
-		goto out_drop_sem;
+	down_write(&fs_info->subvol_sem);
 
 	root_flags = btrfs_root_flags(&root->root_item);
 	if (flags & BTRFS_SUBVOL_RDONLY) {

---
base-commit: 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f
change-id: 20261202-btrfs-setflags-noop-read-lock-ece18e944d35

Best regards,
-- 
Karthick Kumaran <karthickkumaran.asv@gmail.com>


