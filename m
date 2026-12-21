Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842826;
	b=I5DV5E/Oi+yxHVabJpYg8TmVtZkFfSTIU4jqzbaqMxFJhWKg6LuWgxsGWDcGCHS6IUjp
	 uFv8fChwcT4rjJNDgBaDcFRLuZtFO+1AOA1MxCdpJ29Hu+gNEPXHR5b9nL9GKmbkUmi3Z
	 TYIcPZEiE8vOOmPpY3+p5az7SooQefsMpE+VnSYckZQwoJI7Zj0btbfle2PMvgwUR1J77
	 V+HPrXkBRFvV+rgsb/ZqtJV1ti7Ad161RE3472gLglX39NnAYB1G7RRxIg1M2zqZ5q2KR
	 m9OmwyeExmQIbqe3j5/K1cOa5PYJOhow6esWQtdBLjY8xhcQmtINHmbs/FTLmW7AImw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842826;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hCLeImxEqH0qV0VmEy4Ri9a7SsN5kPE3mQqQgVE8Bbw=;
	b=LVjDNz1WtNc0aEcMPAxyxHP6AkpsXX+laE9o8KAErvm2+kHhuqRJjSjTpdiVPDvcpaFs
	 UkUFx6k38cjzB6+E9QD3XWJLTRZW5GtkSO4KCBQlSTAibggNI/+D44dkw8E4TiHoi9wDg
	 m1rM/MsvB+nZ0TezBNHPGTR7PlQrNwooNlWf+8YrgrXZJ6hIAgiyuyaRlekFsB7X0ITcT
	 kMtadc0GAtq24w4mt7Xs72dBCa0XBLWOwk2bFQMi2hS8YrdU2EjBYuf0oM6UdjJZe/Ac7
	 pX4M9ieH8WE3ieaVQTw49EVyfYOkKE8/g3UnzQAYbSSmr6tg63pNkWz8MneNARVyiOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4616tPM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96A2606A68E;
	Mon, 21 Dec 2026 08:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4616tPM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842825;
	b=FTbvlEVHCVsCTAu1+B0iJ2pPo7WqfE6vg5VluZesorn5E8AgnasAVqTaYCAqsqHckO6D
	 pq8irDIXuEckYF05urG57ern4hJg8IW6JfeBXuk3GnBi/08qwiZWaOhVBTBOUdJzMi+am
	 GiDBjDxCONDkFrZeIFp+z043Rscl9B+dWL+SFS31MipuGph7VL1kBONdNkWgyOkA8kI92
	 T8OYaVcGm02Yw8HtSW0iXewLCc1t07U67YTgeD9pPDxZX3z38hII9MD5dFjtfSaRj3CfC
	 dSmrlS45GkshsvhzmvTZIPJ+6xHGELZ30JZ95zbUMl4nKFecl331nSLBq4H6ow5iB2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842825;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hCLeImxEqH0qV0VmEy4Ri9a7SsN5kPE3mQqQgVE8Bbw=;
	b=u8oLQ4SSMehsIFQoV10zzG1Ds7moaQUPztjRUOwBQEc6dw41ICZaw1q1C2aIyf4ccKb3
	 kg9rq7qd4I0ZdKt9TRKsSnmv58RNQejVFpAiIBjjEiPp6T2RZ+DfQWFjXDKXwUxJupYtP
	 JqRuXyT61rwzVa2HkXs4Gdsf6wpLhNPtYRqq6xAQKK+mxrmcEwbEImP7R+AQaxoeBT4Ba
	 VX7ICW41i6/nSeQXTkyyHSjoK5Dex/afrWRtlJRr1fkRKqpWAGzWxtUF+pxj6rnumB+Wk
	 0B3QlqRPXps6Tr6HWTkC6Sw2q0niZ2WCPeCaqBTn9Hd9D13YvBJef7NoFb4Z6I/8xYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CEE71F000E4;
	Mon, 21 Dec 2026 08:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842825;
	bh=hCLeImxEqH0qV0VmEy4Ri9a7SsN5kPE3mQqQgVE8Bbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K4616tPMZCfRwyFbQzdLuQcBr038nO30R16dqNvRDliFA8ttYAiW9vR4u1Z+TWsNb
	 QygqyImHj82c2XN7RAtkljleR3hMcP5XTAKXROX7lA4KDt6P0DLmLSBEpvz/P4fWY1
	 JoROOBkwi3gTwgoJRgvuiswHN8No5FkXKMApTJmadQVd3kDhw6wXOCKDm9rfefFALi
	 GpuBeltOwpFWciV00hwnNH405VwQqB+4KjpayGHebtAUgfooiUFHFV55ZrO2NJ2Htb
	 fNel69UnhSHNR6KgQTFjVBtwZ/0SACAgRUOn78NNzwki0L8omPpybL89xReZcX3lD8
	 VkGyRnqyWnLNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEAC456115;
	Mon, 21 Dec 2026 08:47:04 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:47:05 +0100
Subject: [PATCH v7 3/4] btrfs: do not enforce qgroup limits on truncate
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
Message-Id: <20261221-btrfs-truncate-qgroup-v7-3-5e1459bbf026@proton.me>
References: <20261221-btrfs-truncate-qgroup-v7-0-5e1459bbf026@proton.me>
In-Reply-To: <20261221-btrfs-truncate-qgroup-v7-0-5e1459bbf026@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3147;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=/8PoPmE7IWWa34M2+3eURhs4Y5Ehy11nuzTzgSa75s0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN5+1T3OZalRrNtgppvBPft/jnM+WXt16GbNlz4uiJT
 yybyqVfdJSyMIhxMciKKbJ0/L8R4hPy7dOyOK0+mDmsTCBDGLg4BWAiy1QZGWZPkRZ+75y92Wze
 E6HMH03LJQNa2/j+BRnGlAdKpa56fInhv7fAwlzPnc2/ZLctP84xxf1Z9FeXmVMjFTnYdNev0wi
 vYgEA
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
index b42d86f20f2..799b8fe876e 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -7971,8 +7971,14 @@ static int btrfs_truncate(struct btrfs_inode *inode, u64 old_size)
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
@@ -8029,7 +8035,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, u64 old_size)
 		btrfs_end_transaction(trans);
 		btrfs_btree_balance_dirty(fs_info);
 
-		trans = btrfs_start_transaction(root, 2);
+		trans = btrfs_start_transaction_fallback_global_rsv(root, 2);
 		if (IS_ERR(trans)) {
 			ret = PTR_ERR(trans);
 			trans = NULL;
@@ -8064,7 +8070,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, u64 old_size)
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


