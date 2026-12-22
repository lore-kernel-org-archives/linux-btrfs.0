Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899150;
	b=dkKUGl1j1QK79vqdkq0Zi3H/rjXH8ylKKOYkkhVvo9BlNcVLB9jwBj71pGmX2lpY10rp
	 1KeenNohgJHQ+hjbs0yRa3dA1ACKJ6A3H/rO5EuqDdkhK+kgANFxjeIOFgb0hIm6Y6WSz
	 9C9NzT90F5i3McOdvuczurax5Vbx7ccmY907bVFzq82wbBh4/C/zRVHnd+AXCyGG6zdz7
	 eoxjGM8LI4JtEhEHMj2tTrL8rFEm1Z5nWGYuXJCiKLZLHkwnM6QZpK7nN+gXsCKsRyp85
	 nUtKIqHhvkXT7gJJpDZx2gFz+a47/cEzu09CAGSrFxrMVg8ZPuZSZPPvXkHr5Kt06rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6lwQm5nnfyTSsI6fe46RPy7zLyCSpL8wW0MC/M6Y/qU=;
	b=lcTTK3vVpqMDAq7SR8AUABli8SiDP3mqu3xZGMM9r5mQ//7Y9DFndJ7DE31+biAixkK/
	 QM9NhXf8jA7Is+aCKUp/gW+8dIZlRlKs2j66P2j4nTAPeHAlSFzOlaVUFs5OGEzgwKyUB
	 EThczrSj56a0aBFxNUwlGNeur5gcJwNm63iAGZzJVv72O5++8Q26sh/rkSSxgi+yd4DoI
	 K9cc+F11gmj07hsrJRQPyjF/99h+qCSYXUplqfF9ZepGnW0ARbTRvKYfCTUEokCChe9KY
	 ybBTvHOpK0CpUxbQBrWoMlSEo5MRwIqHpCkAhlfefsUEde9imiMNJZej7avqJE8nFrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X2W//eT+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23317606A33A;
	Tue, 22 Dec 2026 00:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2W//eT+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899150;
	b=N25rrXSuSdxqFwK2MiEoVP79UfxoNfGuol9afBiqEjwlsNHgO2h72qZmL8iScKJ2F6EW
	 4l9jZMIEFCvMqoOntFpZ4/+YnnA5YwuViB3q6URVsX8eiq0u8+ziMMiScDM/mlKoc43Mr
	 gofaz1gmOCOq0bEpghclxKzzAiHM+xkyldxMXO4jiGXA3W8QB2uuCWw4jMvwqq+bAgTi1
	 W1je1i2K9ZL59jafIPpwJ7YjDpwyynQwlfKCviTuTQd/5DyUT1w+GLcJufbxI3eLmnhh7
	 mMNwUTwNklNZNULVJZn2P+kdgKZNPQVnngCDG6LmwBOtIwq9k3v4vNgOPk+gtoFQ0iA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6lwQm5nnfyTSsI6fe46RPy7zLyCSpL8wW0MC/M6Y/qU=;
	b=ZmzPwRlarfGrCKJjExIBeyXz2PFop8FKxsiO3GGWjg3bfJdAjgLkSybLPSLTzghkoOFI
	 a8FJjnWwOT+VqFSz91L6MUPCFp6nTPFsBSE9S8RUaQPX5xeNU4jI2Ar8UwehJr1Tr0Xec
	 DeleW1CQahW2M/brvcrMR3B1oSmbq1OJLgnONIcFO5wvqZSDYsUtlk9zKUvFnXC4rleYI
	 Lb8rrNNMH+TaQcGhD3KWPTlaSLL2NA1XWRHggk0greKQnaV/qeUiIpapeSnxb8vanF9od
	 XDLIG+RzjoIOTbkR1taV9jza2WTTB7sIfK7CXMpF/BzkbYNtNjbq2B6pnRS4IbJzz7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE81D1F000D9;
	Tue, 22 Dec 2026 00:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899149;
	bh=6lwQm5nnfyTSsI6fe46RPy7zLyCSpL8wW0MC/M6Y/qU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X2W//eT+lKzymsRFdpuMaxYYy1CwwfA3dRJEnoGSDRdVIP7H0W0zFZ//dv0ItWEBW
	 lcyrejpqQsDvjVh65spgZcoYjY0z3n5kj3i4HLLD/rMLFJWGD2gs0eJjAEngs5JAsX
	 IccPNFABszD/80fSsD5hB88Wkz4KFJMErjg7yed/QQC3QJkIVFfNaxYlvejKScGUAh
	 VrCbSNI1kSwUXS+oCoZ9AJYDcgj3YlMoQOjffU+F1PxBdVQAf8aKwHAARpG7P0U2BF
	 WRLPQu6PleSngNcNoLk8jymo1OTnrc9UK3TyPu0bYfj/EXaC3+tcJ6L967PEkS4qwo
	 5Iz53VCr7TIxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E66A56551;
	Tue, 22 Dec 2026 00:25:48 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:49 +0100
Subject: [PATCH v8 4/6] btrfs: drop extents left past EOF when a NO_HOLES
 file grows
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
Message-Id: <20261222-btrfs-truncate-qgroup-v8-4-a7a07963701b@proton.me>
References: <20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me>
In-Reply-To: <20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5037;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=/11yUhAIkSsBN04ZiPaNAydDBMITLiiGDBTK5sr0VrI=;
 b=kA0DAAoWcwdpo3piFP8ByyZiAGspw4qig+y7xoHLOGZbBkGKQn0tel2pU/zfhZWzEO98/Fbli
 Ih1BAAWCgAdFiEEiP/YVExU9vKmXiqOcwdpo3piFP8FAmspw4oACgkQcwdpo3piFP96qAEA1+hz
 kYkc7eaH5r7v4Gw5P2MH/VB0HJS87E1udv9U1T0BAJFAToNm1viHdFQvnBhtTYatA//4t91nmCj
 pb2Be86MP
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When a shrinking truncate fails, ordered extents that completed
in the meantime can already have set disk_i_size to the new size.
The file then keeps the new size, with file extent items still past it.

When the file grows again, maybe_insert_hole() drops these extents and
inserts a hole, but with NO_HOLES, the default, it returns early. Once
the inode is evicted, the old data shows up in a range that must read
as zeroes. After a write to that range, "btrfs check" reports "nbytes
wrong".

Drop the extents with NO_HOLES too, and only skip the insertion
of the hole. With NO_HOLES, still return early when there is no extent
to drop. Check if the inode update fails, since extents are deleted now.

fallocate() can also grow the file over such an extent. It replaces
extents that start past EOF, but not one that starts below EOF
and reaches past it. Replace the part past EOF of such an extent too.

Found with fault injection. A 64 KiB file, truncated to 20000 bytes with
a failed allocation and extended to 64 KiB, showed old data after
a remount.

Fixes: 16e7549f045d ("Btrfs: incompatible format change to remove hole extents")
CC: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/file.c  |  9 +++++++++
 fs/btrfs/inode.c | 31 ++++++++++++++++++++-----------
 2 files changed, 29 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 7166f2e4a3c..bb5351ac633 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -3261,6 +3261,15 @@ static long btrfs_fallocate(struct file *file, int mode,
 		last_byte = min(btrfs_extent_map_end(em), alloc_end);
 		actual_end = min_t(u64, btrfs_extent_map_end(em), offset + len);
 		last_byte = ALIGN(last_byte, blocksize);
+		/*
+		 * A truncate that failed can have left a regular extent across
+		 * EOF. Stop at EOF, so that the next iteration replaces the rest.
+		 */
+		if (em->disk_bytenr != EXTENT_MAP_HOLE &&
+		    cur_offset < inode->i_size &&
+		    !(em->flags & EXTENT_FLAG_PREALLOC))
+			last_byte = min_t(u64, last_byte,
+					  ALIGN(inode->i_size, blocksize));
 		if (em->disk_bytenr == EXTENT_MAP_HOLE ||
 		    (cur_offset >= inode->i_size &&
 		     !(em->flags & EXTENT_FLAG_PREALLOC))) {
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 73aa9c266e7..976a41b87b4 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -5245,12 +5245,14 @@ int btrfs_truncate_block(struct btrfs_inode *inode, u64 offset, u64 start, u64 e
 	return ret;
 }
 
-static int maybe_insert_hole(struct btrfs_inode *inode, u64 offset, u64 len)
+static int maybe_insert_hole(struct btrfs_inode *inode,
+			     const struct extent_map *em, u64 offset, u64 len)
 {
 	struct btrfs_root *root = inode->root;
 	struct btrfs_fs_info *fs_info = root->fs_info;
 	struct btrfs_trans_handle *trans;
 	struct btrfs_drop_extents_args drop_args = { 0 };
+	const bool no_holes = btrfs_fs_incompat(fs_info, NO_HOLES);
 	int ret;
 
 	/*
@@ -5258,16 +5260,19 @@ static int maybe_insert_hole(struct btrfs_inode *inode, u64 offset, u64 len)
 	 * Later, up in the call chain, either btrfs_set_inode_last_sub_trans()
 	 * or btrfs_update_inode() will be called, which guarantee that the next
 	 * fsync will know this inode was changed and needs to be logged.
+	 *
+	 * But if a truncate failed and left an extent past i_size, drop it, or
+	 * its data shows up again.
 	 */
-	if (btrfs_fs_incompat(fs_info, NO_HOLES))
+	if (no_holes && em->disk_bytenr == EXTENT_MAP_HOLE)
 		return 0;
 
 	/*
 	 * 1 - for the one we're dropping
-	 * 1 - for the one we're adding
+	 * 1 - for the one we're adding, without NO_HOLES
 	 * 1 - for updating the inode.
 	 */
-	trans = btrfs_start_transaction(root, 3);
+	trans = btrfs_start_transaction(root, no_holes ? 2 : 3);
 	if (IS_ERR(trans))
 		return PTR_ERR(trans);
 
@@ -5282,15 +5287,19 @@ static int maybe_insert_hole(struct btrfs_inode *inode, u64 offset, u64 len)
 		return ret;
 	}
 
-	ret = btrfs_insert_hole_extent(trans, root, btrfs_ino(inode), offset, len);
+	if (!no_holes)
+		ret = btrfs_insert_hole_extent(trans, root, btrfs_ino(inode),
+					       offset, len);
+	if (!ret) {
+		btrfs_update_inode_bytes(inode, 0, drop_args.bytes_found);
+		ret = btrfs_update_inode(trans, inode);
+	}
 	if (unlikely(ret)) {
 		btrfs_abort_transaction(trans, ret);
-	} else {
-		btrfs_update_inode_bytes(inode, 0, drop_args.bytes_found);
-		btrfs_update_inode(trans, inode);
+		btrfs_end_transaction(trans);
+		return ret;
 	}
-	btrfs_end_transaction(trans);
-	return ret;
+	return btrfs_end_transaction(trans);
 }
 
 /*
@@ -5342,7 +5351,7 @@ int btrfs_cont_expand(struct btrfs_inode *inode, loff_t oldsize, loff_t size)
 		if (!(em->flags & EXTENT_FLAG_PREALLOC)) {
 			struct extent_map *hole_em;
 
-			ret = maybe_insert_hole(inode, cur_offset, hole_size);
+			ret = maybe_insert_hole(inode, em, cur_offset, hole_size);
 			if (ret)
 				break;
 

-- 
2.56.1


