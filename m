Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933793;
	b=dvDc3MVjv5oK+qdqHaA+8kpceHqEipZaEU12dAS/SdP+ajKYDH/z8WSXEnKB/Y96zwvH
	 lYaK77cpht8EDEr/oRIwOmXHQ6sJTbm6viLmfxh0xgWXqsupCKpC31XxeGNGBUHEBfx5t
	 q6JnhpfIBniVkJIfdc5yZd1o47biW7XzQgSfDhAR1i0EP7xaUAZES8tiqJ/JqKpw2b684
	 0YtHZGDC+q8zCWSxLRjjt7Vol7yOrRf8Zd64lkZclpJ1yD6LKlDrza6rsE+PCe9fc5sid
	 E3C2nyLP1HXd/tCCqqcxJlWYwXn7Jchjao6GiFkj9ukdCw2Sm2X02VxTrtp2G867Qjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933793;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a7cvcMldR87aCx8LJt47q3cw7cmshfYHcLfIKAA6JMo=;
	b=Nb/zgVW5dyF3oLacoiK5Ej41aiNv2XDHwx3POdC7xnGo2TP/V1GsfIf/9RH+wkVZVViv
	 qr0EcvbKtjLgTYHDE7t4tiqQR3vf72XWozPhEIMxJbP40hKjpte0tJgEke0Fu5wHbrazq
	 lcxCJcbL9lQ7LFkw3wanwRrIoCb4I5maDbdo0YiWnavYRrh90lHzfRtb+uf54wC7+yUfa
	 QZID5OV8oi4gaf4kbOzjSSljemaQCAjJHavmQ/Z7u056VTToi4cNBaCC7Hep/3bDP6rE/
	 3QjVUDen3cVTOrcwmoGjw5/COSDo1rgR5cXkwuwoGNL3N+CJPmUUttNaAZujGqKgBAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZMSX5og;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92DB606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 20:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZMSX5og
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A381F0092B
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 20:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933792;
	bh=a7cvcMldR87aCx8LJt47q3cw7cmshfYHcLfIKAA6JMo=;
	h=From:To:Subject:Date;
	b=hZMSX5ogPMwt+Ihn2wPifi4MN7ZQvelnODZuOBYvEa6mUhD3klyRrOWHKYtqWuuRa
	 +ZEKS75RrAzkx3HYqluFB9/z0nFkIiktG3FI2SAKNhkBNZP1XBoRgMx4Yz3tfGVqev
	 yxKEjSGoM4rDzQraxPKgWcSjVxuQnJ1edw1WpiRmRN0gOeklUwlQOyNT84xdmqI/Nd
	 u4SnS8Latei1JsmSGBA170xw1X7Ffs8sTgyWS6Uw4AgWtfTHc1jMnEaqb6EN3JXsjh
	 eMUd6LnQfbJBE47fEQ73Xai3+ugvihf4BAaLaQXKBFdpJOHlSMy8CcZeIY58gURLVJ
	 MdfQ0i28opbaA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: remove obsolete tree_root check from btrfs_remove_ordered_extent()
Date: Thu, 10 Dec 2026 20:16:28 +0000
Message-ID: <94a9fd3ab28432d8cfa788472eff2ffe4530e8e8.1796933734.git.fdmanana@suse.com>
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

In btrfs_remove_ordered_extent(), we skip calling
btrfs_delalloc_release_metadata() when the inode belongs to the tree root.
This check was historically needed for free space cache inodes, which live
in the tree root and did not follow the normal delalloc metadata
reservation path.

Write support for free space cache inodes has been removed recently, so
they no longer reach the delalloc or ordered extent paths, and no other
inode in fs_info->tree_root (such as the btree inode) uses ordered
extents. Therefore the check:

   if (root != fs_info->tree_root) {
       ...
   }

always evaluates to true.

Remove the obsolete check and release delalloc metadata unconditionally,
matching btrfs_clear_delalloc_extent(). This was forgotten in commit
86ba02e70d84 ("btrfs: stop special-casing free space inodes in the
delalloc accounting").

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/ordered-data.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/fs/btrfs/ordered-data.c b/fs/btrfs/ordered-data.c
index ec8ca1ee7967..ff031320aa14 100644
--- a/fs/btrfs/ordered-data.c
+++ b/fs/btrfs/ordered-data.c
@@ -644,6 +644,7 @@ void btrfs_remove_ordered_extent(struct btrfs_ordered_extent *entry)
 	struct btrfs_root *root = btrfs_inode->root;
 	struct btrfs_fs_info *fs_info = root->fs_info;
 	struct rb_node *node;
+	u64 release;
 	bool pending;
 
 	btrfs_lockdep_acquire(fs_info, btrfs_trans_pending_ordered);
@@ -651,17 +652,13 @@ void btrfs_remove_ordered_extent(struct btrfs_ordered_extent *entry)
 	spin_lock(&btrfs_inode->lock);
 	btrfs_mod_outstanding_extents(btrfs_inode, -1);
 	spin_unlock(&btrfs_inode->lock);
-	if (root != fs_info->tree_root) {
-		u64 release;
 
-		if (test_bit(BTRFS_ORDERED_ENCODED, &entry->flags))
-			release = entry->disk_num_bytes;
-		else
-			release = entry->num_bytes;
-		btrfs_delalloc_release_metadata(btrfs_inode, release,
-						test_bit(BTRFS_ORDERED_IOERR,
-							 &entry->flags));
-	}
+	if (test_bit(BTRFS_ORDERED_ENCODED, &entry->flags))
+		release = entry->disk_num_bytes;
+	else
+		release = entry->num_bytes;
+	btrfs_delalloc_release_metadata(btrfs_inode, release,
+					test_bit(BTRFS_ORDERED_IOERR, &entry->flags));
 
 	percpu_counter_add_batch(&fs_info->ordered_bytes, -entry->num_bytes,
 				 fs_info->delalloc_batch);
-- 
2.53.0

