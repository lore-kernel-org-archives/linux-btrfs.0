Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693271;
	b=mpvAZbks9aQfOXEnL1HkYVyB+APJ7O1x9N02ovsaPGGdICtDRaagO6tKAOh/uxgi5et4
	 lrg3LSrFwnOgJRJIipCmqpgH3jQkDgMsdMUtP91GauwcpObQDwp9ONfVO+hqh4JIu1a+a
	 WXZasNuZ1Xpmk6pYjHEOI2fTarR9K7oRu61aDh1SVBgpAU9hkkiEKyzEbI9hzEh8aO4KF
	 g5FGbu1IP9VzCrzjKTCfruhRQxzPl4uK7kISdf6bhwplwbXYCveDQdtN3nU149eVvuhhV
	 h4yI9bNuobXf+y6wDb/niKTwR3Yt0S2pE8PE401TATfqnGQZnQbIvRx96GmGmAExC+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693271;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nuRmFszE6iJyWWKQKxkzXPvRQpYK2hizn5gYFsZIUqs=;
	b=aB4YXOhoRVQKoA9gbjk4U2XMHEIPnBL5dyzRTKEnABlNCgKNLW68wJCUe0KUYd31BBbr
	 zGaY3JTykBRP/dzhpZLAiqO+1zQaQQHBl4pxkHYA0lf2bVKecxEWKDzczMF6kMSG4WBQ4
	 4cCsqoKIjozluOhEhqlGLv+A+2UgherRXvI2SRq6um2ZtFhyxGmMaqi5z3rqyQ+92JtYU
	 r6qzc8cIt++E7YA9GFjY0LWbWt4pPPxtv2tcWgoK2B6N2pFKM3nO28OpLwXfzQZ28YhCb
	 LCQSLkf2J2Jr1NnofkZz4+JyTum2UioqKYiKiyYbctCqYLAOqVSWAj4ui8X+bsGkkOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CH+VeePG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CD8606A686;
	Tue,  8 Dec 2026 01:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CH+VeePG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796693271;
	b=cJ7QqGC+evrJT1ugJ/12IK5tmYFSzlGVAHd0mA9yQNq6wG4RHvtMyImruh4pTcLVdbHO
	 vzzkVbB4aqR2ONGh9JhJ3RuzPctaEZutK1pUt/JxW3bFSdyvnEM0C//MLA6oDBiueXxtp
	 r/OGm1n1ceBj1XYuWvdUDBkbAq1DudH3MaAC6rtY/kQwChsgeXvx17+wkeYL0ytJ+liBA
	 ATRQy0UNYcX+NrbecAsPWEek5pFnQ7aHtWMh3oNecu/hft7Dz0oRhGPYDZCS+zCdHIGQ9
	 ReoZGUFnIiE+uDme2r4YBBMrV2QPv/4WFE3WEtpkqaOFsLep1YOo0gzIxMOFf6sHisw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693271;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nuRmFszE6iJyWWKQKxkzXPvRQpYK2hizn5gYFsZIUqs=;
	b=zYhAoZGZ63PuNeArebPJAE1Gpq1q05sLYILzf3mUq0BTbRQ45wYZZ0lcS/yss7tP0pOZ
	 WVnUaz8A23KuikRbqWKnDiXXITAQXKKSY8lrHI/HnN7dkoSFlXXwu8zA7W/pYkjpH647Y
	 jpQOt1utt3yuCefl96CILk5fwxTGr1nlnl5AqZ6eHqWnK8pvwo8XZiXChXFbUpxlRTnh8
	 eLNX2fWNjkRV5qiahnRjKnqANvJmI4mOSTP4OFgk8kWZofVoEbxCW7sK3mKJ04Iuxz6FB
	 0LaAzG/e6J2/evsbB8qFk1M1cCp0CbEP+3C9nclBCMDdHJc7o6ft6PiPtnO+tmypyGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6A0BC1F00A10;
	Tue,  8 Dec 2026 01:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693271;
	bh=nuRmFszE6iJyWWKQKxkzXPvRQpYK2hizn5gYFsZIUqs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CH+VeePGqyuzIFqklNcxjZ0fqoWn4sho8DI+4/ndbh84VGFuM8Q8Or7oe+K5Pc7YP
	 cEf8WUCHWCV/nC36TH+fpLa3Pmr4CixqTNXHkPruteI408Q5uSvEN7ZAK8usd6pM9K
	 cR+ONxIedCg8Ta2lk66iGnuuOi/BN2uK7nmEK4Rh8FbMdf8+qTK5BE52ohWOCBbED/
	 ZAJdyuceNwiI0mCMq1MWBfthIu9t4hp9tI7140KgP9K6Bbe4uSbjCIR1bI/RgxZYCM
	 qbkJ2wTxwXP+xEn5M0rg/VsmaXGS0lpzzn4kLJitgL4bCZC/IRdaQPJYqXAelziZIG
	 jOfKXb5F+D8sA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E94F251052;
	Tue,  8 Dec 2026 01:27:49 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:27:50 +0100
Subject: [PATCH v4 3/3] btrfs: do not enforce qgroup limits on truncate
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
Message-Id: <20261208-btrfs-truncate-qgroup-v4-3-e9d91abe72b8@proton.me>
References: <20261208-btrfs-truncate-qgroup-v4-0-e9d91abe72b8@proton.me>
In-Reply-To: <20261208-btrfs-truncate-qgroup-v4-0-e9d91abe72b8@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3168;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=giwaCtcdU9TFQ6D4USJQrp+CendKm0kQaImMREzGz40=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzxWBFO7ysfr+e/uvlTk1VkI6/Dkgk23b4ZypfXNdgI6
 nZV31zXUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIls3cbwVzhW3KHBZ5V6SdQh
 px9WsTeNM7eX/4s7z8kue9DMumj/c4a/Isd0mRolv/+ftkJ+OZ9ohsU8OXWxF+cPXmdvnOz4TvY
 6IwA=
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
index 643afe608bf..9ac36641b01 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -7943,8 +7943,14 @@ static int btrfs_truncate(struct btrfs_inode *inode, bool skip_writeback)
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
@@ -7994,7 +8000,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, bool skip_writeback)
 		btrfs_end_transaction(trans);
 		btrfs_btree_balance_dirty(fs_info);
 
-		trans = btrfs_start_transaction(root, 2);
+		trans = btrfs_start_transaction_fallback_global_rsv(root, 2);
 		if (IS_ERR(trans)) {
 			ret = PTR_ERR(trans);
 			trans = NULL;
@@ -8029,7 +8035,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, bool skip_writeback)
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


