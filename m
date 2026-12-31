Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798753768;
	b=JDQ29VwuAllPb4lzF+JGKljEC9Mp/1AbX0qN5oUPXPA+s95+obp/zCxrLYjSRo2/I6ku
	 xHNtdiCTT8Ro0noHoZ8MjbuRWMEBl912XmQoilOWa1U23wBDdftmUi0s51JA8mM/4gdwE
	 PuL7ZC84MemijHtHH7bS2N/V+3zVjdhTY9ElWpw5Gs4I87gXEfDAbabQIZ0wMAbivQgg/
	 1CJ/lAedV5iJwFkvbzb3gXoVHTilcJr31GrU0UqBGQWtPk5K9Sts++pB9ip3mKTpwKo/r
	 X5h6xhnDrhDH+EzkZtjuOgZJExidJV1f0hvm7ojVR7I2i+jCu8mO0BNMC/WGbzP4O3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753768;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CqXVRAFvB10S92CWigzai+IuHiBd5wYxBdbStLCrB/c=;
	b=pmZ0l/EgHmXU2QCqEnHBuXxW8sI7qTD7dsDAN0u2t7PjDJOe9/rkE/6Qc8Bqmz58AGmI
	 ptc4WHhGmlevq5bedxsTGwAC5fCqYGeswz/7aMWKlwxjqe0rcvhFRFAtT+gO5ojKEKZUU
	 7WGJ60r/fZY6IU/wLLOdXcJLcCxXkXHnWol4o3sUV38aYzRbxcdAd2uP+b2nGXvsMl+dP
	 VG4JC0iNpqHs1lc6iCc39hNNonqGvITaUcf9upGe48uGarqE/Lp8hXfbKqQYYtKOWjJaG
	 HglC3k9seYOirajYI9+PVH3FKeUzPhF1cSnbfUhNU/LTy0o5Bf+nMhBu+XG0B3X6YUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTjQuO8C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBA5606A31F;
	Thu, 31 Dec 2026 21:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTjQuO8C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798753768;
	b=dvz51i/jkvou9QCxGt3w2ONX+fBK8GtVCWInfG8HiUziBSHhfYLPWCnkR9S6xoBXJ2dX
	 XkganSpoeW3vGfW9N5xowkkmTCCK52eEjJ5I7XBHEFb5MzjeCn27JcGisqxN1IOQctQxz
	 B3T/rx+gKSdQR/2tHDBt0QXulyW5ijXv/9Avj0i/Emv9zMSCgYm1gSWfJxKGZX9dXo84V
	 eiveeTYtcThJHjuKxKEk+qyh2ALE7UjjegXsuWFCBQgh4XAYhJoVmzXRY94cDfVYIWDpv
	 RLrCEnTgJcnK6wTAAp293OT73YC+/BXuPUeVzCKCK5vJgtcXzlU3ihZwTeuKOyXveqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798753768;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CqXVRAFvB10S92CWigzai+IuHiBd5wYxBdbStLCrB/c=;
	b=CN0yVzLsjNZnuUn9q/k3keYDU/CYQsJer5w1aMJR7Eg2NRI06f2iBsnICd+3dsUG6t2f
	 lCq1SgYRWs5KDpR1/fyE5j8HrpCvuGBa5WCN+dWKW4GPfL4y5WL4tYMDvznDjXjj27UM8
	 KgD1N/7bUnKQYqCyiJM2DW0q6YCiE6qKsy0tAc/+HHy6BfGIrDHgSLt9ic2K04dbb9s/A
	 +EGUbJJvLZNsyPKXJyBVtka3VCoeyZE47q6hmYcws/7wYWIMqmbnSH6FF+hg1Quq3uimw
	 GnbH3tiP/zfHCt7II3PJdmeQ/UMCbHggUvoTfu1k4Sv9xr0cD1hW7uiVvc/MyTEqEuQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 09B691F000D2;
	Thu, 31 Dec 2026 21:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798753768;
	bh=CqXVRAFvB10S92CWigzai+IuHiBd5wYxBdbStLCrB/c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kTjQuO8C5vT2rSeKOgI8+Q4toOkD2Gea80nvtQ2Vru0tQMKiWznlKV9j/nKmUPRa/
	 G98TYUBHiDiADJJ5fHnX+bzbE2ACxDHg0yDAtSGA4GSBpklHXHEqqZRBRVdUSJZLfU
	 Fg+6Yl1ja6MZ5X4KUsgWD7ScWJG/WTlOxARsVBJtO5wvkTngHFrFJM850sfg5t8SJ7
	 B3fAfjX6YZiy4x3zWUgupwRTnAEr5kh+KABNlzYLmknRTOxZXoxyeb/kvg/2bOp1YN
	 KOir2omy7dS6tX62e86Z+mGToqB5ZonfsKHjn0j7sDxfqO3bWrzUXa12UAtSzLprtz
	 KEbnZbx5u+YcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DD2654EFD;
	Thu, 31 Dec 2026 21:49:27 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 22:49:26 +0100
Subject: [PATCH v9 3/5] btrfs: do not enforce qgroup limits on truncate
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
Message-Id: <20261231-btrfs-truncate-qgroup-v9-3-24654387af75@proton.me>
References: <20261231-btrfs-truncate-qgroup-v9-0-24654387af75@proton.me>
In-Reply-To: <20261231-btrfs-truncate-qgroup-v9-0-24654387af75@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2556;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=B4QjB5+wkSA37RgwGGdhPVKEnWj+M/x9nOlH9Cw6evU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyzs4/N8motija02fLt3DQ5MSzFPOLI5c+F/1rbWA1eT
 0tU33Slo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABMJV2T4H/1SyUDxmUXH5frr
 t0XUTH+9vXZoZuj9QL1LaXuWPHhQUsrwVyLydJ3rIi+eG3c/bbqlq7L7skmV2kaOL7Hr73af3fz
 6IwcA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

btrfs_setsize() calls truncate_setsize() before btrfs_truncate().
btrfs_truncate() then writes back and waits for the ordered extents
at and past the new EOF, whose completion calls
btrfs_inode_safe_disk_i_size_write(inode, 0) and lowers disk_i_size
to the new i_size. If btrfs_start_transaction() then fails with -EDQUOT
near a qgroup limit, no extent items are dropped, yet btrfs_setsize()
resets i_size to the lowered disk_i_size. The inode is left with extent
items past EOF and no BTRFS_INODE_PREALLOC flag.

btrfs_set_extent_delalloc() and btrfs_dirty_folio() assume such an inode
has no extents past EOF and mark writes past EOF with
EXTENT_DELALLOC_NEW without searching the tree. Since
commit 2766ff61762c ("btrfs: update the number of bytes used by an inode
atomically"), buffered COW completion adds EXTENT_DELALLOC_NEW bytes
to nbytes without subtracting the extents it drops, so "btrfs check"
reports "nbytes wrong" (seen in 11 of 360 btrfs/232 runs).

Like unlink, truncate frees space and should not fail on qgroup limits.
Start the truncate transactions with
btrfs_start_transaction_fallback_global_rsv(), which skips qgroup
enforcement and falls back to the global reserve. A later patch deals
with rarer failures, such as an ordered extent I/O error.

Fixes: 2766ff61762c ("btrfs: update the number of bytes used by an inode atomically")
Cc: stable@vger.kernel.org # 5.11+
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/inode.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 71ec6f832b2..24d58c27f4b 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -7959,8 +7959,11 @@ static int btrfs_truncate(struct btrfs_inode *inode, bool skip_writeback)
 	/*
 	 * 1 for the truncate slack space
 	 * 1 for updating the inode.
+	 *
+	 * Like unlink, a truncate frees space, so do not enforce qgroup limits
+	 * and use the global reserve if needed.
 	 */
-	trans = btrfs_start_transaction(root, 2);
+	trans = btrfs_start_transaction_fallback_global_rsv(root, 2);
 	if (IS_ERR(trans)) {
 		ret = PTR_ERR(trans);
 		goto out;
@@ -8010,7 +8013,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, bool skip_writeback)
 		btrfs_end_transaction(trans);
 		btrfs_btree_balance_dirty(fs_info);
 
-		trans = btrfs_start_transaction(root, 2);
+		trans = btrfs_start_transaction_fallback_global_rsv(root, 2);
 		if (IS_ERR(trans)) {
 			ret = PTR_ERR(trans);
 			trans = NULL;

-- 
2.98.0


