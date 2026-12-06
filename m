Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796580850;
	b=zpd7hwNR82jU1tSe6BBcI2BHu2rAEGKegE/jmJ4axY+54cHoYS+ZvMmOSZpueufnsza2
	 mBelLzeNL1QYx7hEVRggMcuwCa6lF+EfRjoXcPiuiH5P3tr3pgLy3zXBVmy14+SUczCTR
	 bQsINdOa/Oe8AO5c9HIJFpv3dUOC50eJHkL4+Gso+Cf2WMsKwnA2eZRoHWxpgPA20n0ME
	 n3D+Q5HTF/nW9uyyWbmxmd9mJUoRbIwbVgOBVmrFCa+l8Tmtorshmy0PrsnIUgBBEr7kD
	 2sR7EB2c8jQjSC6mO+/8ZblbsvBVl2ZGNnf6w+FRxYVcQNq8CkwipaG3K7aeAzZQlbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580850;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hhQA5vklcp0rgYmToACcjGyR8UOJmnZW7NRO+/p4y5M=;
	b=rVedVguG2EAFKIB7eKJfVPbqJg/OXq0cFnBotY7B/6ZFkY6offgMWzn+Skwa34ntGUNC
	 SZUkc/Q34CtQoLXs7X7u3icKqD3uJT1LiftIvNGMdakgB+O20I3cjvJ2IdUw9IzEnyLB1
	 9Hvo+i18RwAOiJ49oHGst6h0cf+SzxlJcnIlyblJQLoUad7Le7hkSyWhomMulrRqAZh7f
	 2lKyZS5a7fOddrB7gvZAkK2IiJ+tJkTsO+gU67gF182jqzdX/YrZTwAJ1l+f0IizYLTAx
	 klX6BusuEP6J0J3p9heOsB8j8UI/Wu3UxLtjjaWx8L/wxkObxY+ebRN/FfDixmbGnZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FJYR/VFt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2FD606A338;
	Sun,  6 Dec 2026 18:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJYR/VFt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796580850;
	b=q9Xz0hqRm6uIPqPrxwZarXU03mqILF8Eo2N0rZxZ0NE/21zHU00ENg0KaSsCOAuYjcjd
	 wjvpEEEAuFSUh/Ma5EewJYdnf5Y06JQBnjGg/LRumfmkkCJOfLjc63bE242KpShiTOZNh
	 fv7GfblxPTC92foVeNRR0g1vbZgpCMNed+LjzDFx0Z1PKdiB7QDwBeobI2rJCxiwk0hRx
	 BQwBkxea2UB45+Cx0RUU1aflB6nBGadsg994kb7pLGjm7J1j6CEXwLW8lvDLLXBQYoVvn
	 8tpD+Iceeq43WRIT0ioUCnjPsppc8KdAVnN1tjJqP6Ijz+GpEaD6XD3yqM+s+aiHdwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796580850;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hhQA5vklcp0rgYmToACcjGyR8UOJmnZW7NRO+/p4y5M=;
	b=eoSDbxzm2I9rxtThduM5IkGzMUXnsP/BPIWf5E87F8nT0fFixE2c/Az8tuBZ50wu1bST
	 Vt798XgfIHVM+CUEp/Pb2DFINTERBgvVt5DRcnWukUijEJUUCbpT3YbDSLV2VWd1wvcbQ
	 /5Q3QwVTCVni1ufUNXVAWRzuarRYa3WoG1/jg2mRoFF8aTe5w/FUElC1ZrC01V7WOPz/q
	 SvLLd3ZSmxm9PLDI2bUEQbsOJYhIuF8Mn8yjMsGk3LDlxeZyKJqXm4T1HSGqyxdQd18Hu
	 UJTcHqh+SrSNN2ddS5bT1JX7JtE2Z8Lg+S14wmyqAFdDhh2uI2Wb2bMJ7PnlBb9CPvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 637101F00A10;
	Sun,  6 Dec 2026 18:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580849;
	bh=hhQA5vklcp0rgYmToACcjGyR8UOJmnZW7NRO+/p4y5M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FJYR/VFtJ7jWgxGu5dEJ1/3ILouU3LIDooiOEbH0xALfJzyHf9SYLlpng16QOZPjf
	 jBem9nEZaLCzzbUMYvrKmh/eTEK/x7nSygsNkJgWqwBN0kZJoC3494gLMpsdxc1hQT
	 1gilOWbuxM1TULmx+z5YpT0dLC+sr8GsLgKgkFoN8Vi0mk13mBz4Yc6CSXj4HGisYw
	 /L1Vc+Mvu3ydcv5l8AzbcGZPyGk8Ld/cJ5jaupIQwA4usGguUX0fjV7sXCDuC8MbzN
	 MRo3xigfUBP/MLh5SJacapVimDZBTuzEkPRIQGGGwOOWcj68uXMSFkZpJ1Zk3Fgw8l
	 y3Xl0+EsPWgTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E721750845;
	Sun,  6 Dec 2026 18:14:08 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 19:14:08 +0100
Subject: [PATCH v3 2/3] btrfs: do not enforce qgroup limits on truncate
 transactions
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
Message-Id: <20261206-btrfs-cow-dio-extent-split-v3-2-cb9e447989c9@proton.me>
References: <20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me>
In-Reply-To: <20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3168;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=FkuwKfdtCSW1a3eOXhfKPJ+3ISwHyXlVW974t4ruCic=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzRpe//BFfZvLG29bzifOkmC+uWhDk3Yzj4d3nNvh/d9
 WXDp21aHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZgI0zmG/9EbWBwN4i/73Agt
 Y/V36w14uDONy3FxiFu43XbTC9lf+xn+iv/yvTGb3dGS906ejhvvLvOgpe/Va39cubl6M9/VO3u
 4mAE=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

btrfs_setsize() calls truncate_setsize() before btrfs_truncate().
btrfs_truncate() then writes back and waits for the ordered extents at
and past the new EOF, whose completion calls
btrfs_inode_safe_disk_i_size_write(inode, 0) and lowers disk_i_size to
the new i_size. If btrfs_start_transaction() then fails with -EDQUOT
near a qgroup limit, no extent items are dropped, yet btrfs_setsize()
resets i_size to the lowered disk_i_size. The inode is left with extent
items past EOF and no BTRFS_INODE_PREALLOC flag.

btrfs_set_extent_delalloc() and btrfs_dirty_folio() assume such an
inode has no extents past EOF and mark writes past EOF with
EXTENT_DELALLOC_NEW without searching the tree. Since commit
2766ff61762c ("btrfs: update the number of bytes used by an inode
atomically"), buffered COW completion adds EXTENT_DELALLOC_NEW bytes to
nbytes without subtracting the extents it drops, so "btrfs check"
reports "nbytes wrong" (seen in 11 of 360 btrfs/232 runs).

Like unlink, truncate frees space and should not fail on qgroup limits.
Start the truncate transactions with
btrfs_start_transaction_fallback_global_rsv(), which skips qgroup
enforcement and falls back to the global reserve. Rarer failures (an
ordered extent I/O error or an exhausted global reserve) can still
leave extent items past EOF.

Fixes: 2766ff61762c ("btrfs: update the number of bytes used by an inode atomically")
Cc: stable@vger.kernel.org # 5.11+
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/inode.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 906b1cf3860..42a6d3ce06b 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -7877,8 +7877,14 @@ static int btrfs_truncate(struct btrfs_inode *inode, bool skip_writeback)
 	/*
 	 * 1 for the truncate slack space
 	 * 1 for updating the inode.
+	 *
+	 * Like unlink, a truncate frees space, so do not enforce qgroup limits
+	 * and use the global reserve if needed. Failing here would leave the
+	 * file extent items past the new size in place, while btrfs_setsize()
+	 * resets i_size to a disk_i_size that the ordered extents we waited
+	 * for may have lowered to the new size.
 	 */
-	trans = btrfs_start_transaction(root, 2);
+	trans = btrfs_start_transaction_fallback_global_rsv(root, 2);
 	if (IS_ERR(trans)) {
 		ret = PTR_ERR(trans);
 		goto out;
@@ -7928,7 +7934,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, bool skip_writeback)
 		btrfs_end_transaction(trans);
 		btrfs_btree_balance_dirty(fs_info);
 
-		trans = btrfs_start_transaction(root, 2);
+		trans = btrfs_start_transaction_fallback_global_rsv(root, 2);
 		if (IS_ERR(trans)) {
 			ret = PTR_ERR(trans);
 			trans = NULL;
@@ -7963,7 +7969,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, bool skip_writeback)
 					   inode->vfs_inode.i_size, (u64)-1);
 		if (ret)
 			goto out;
-		trans = btrfs_start_transaction(root, 1);
+		trans = btrfs_start_transaction_fallback_global_rsv(root, 1);
 		if (IS_ERR(trans)) {
 			ret = PTR_ERR(trans);
 			goto out;

-- 
2.56.1


