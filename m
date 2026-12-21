Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836793;
	b=i6H577yjKc+j+zmmEcpl45e1JovlXyt6PO1CZ5KlmyBqQLsSKjagQ2DPWZC7hZMGHPPI
	 mpIDsr1NFic92bVw2eo99Cz1kd6zDhZSEniMisGjQ/kjGsmoyWtRG93LWS6b/lDCM5LkP
	 9PB+7gxnqHJOR8wOXAY0xvKpnN/3CnWrF8geaIYfYu9x3tz6csBlnOJNvZWO2JZeuwFQJ
	 s83/gpX5giSKBjlyLwRgSlAfaOiDWHfrj3pmoLHPKiZBZq7pBk+JIt+NeE/OZj8G7kuJT
	 LE/gEhYMBPZQNEuSlLfbRE8hH/L4N80o1EDSjviybxi81m7HmvnFOW24/0DiWIGw3Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836793;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=seIdgbEIwFn8Ns9Js/mOi4bkdRYiSP/KNP5QRUMmtzk=;
	b=jDYJ7L58lpTXj6ufYk6N5yw+rk9GHeowweVkL8o6NIGEfSygagSpP6aqHurJSFafwWmZ
	 fZr3MG0xQ8+nHwNXviGvJZ3oob3uxC/jfwf3bZldNFsmCh8u1CSzO50ezSPS13vTG2ycW
	 Z0Ir0nOkb2Yg+FNt/m+QYPXWvTEt/OY+X8vz8rym9ObaWBH+nYw2VkveSVBp43tz5jTKx
	 xdQ/TezVFOggDdZF3Fa/Ah6XK53W/PZ4pYxNhQsRMKVmro1+u3O1JxYIYUYhp3t/QWkb1
	 bbXBavbrFykso5InIRtjEYgqRQY1hj1sqCTM1A8AUo93QBL+kLhbdsaPzUm6sN/uRPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0deiQRB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2E5606A33C;
	Mon, 21 Dec 2026 07:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0deiQRB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836793;
	b=hX+CC1K0p6rHLWU0ENAXj2opa05X9CVZcG+PyFwCQecC0tOLOWI/GqtkTLvNQGFtdfEh
	 oANME1dbHYbuKK9i9q+HwY7N67mf8KrFZjLHnhjWHna0gI2/uLZ4162iAsG9f4biALtzu
	 vpOwIApogXZgY8XuAC6nTty6tLOqJAa5zqT4cru8YF3uxNWAm0OrT5MpFVwLF3sYbilbj
	 sPplwsPWBEfm1P+7PQraJOKVpG0PI/1avxh5Cd5FOtKZc92anQvs8ysJ5A+khUsfmvJGo
	 p+RF5IZ4BYenIWdKebp4b9YtN3fnZeq2Oqre7E9Jmn5MHqG1CTVy/syj6c8+OlP5Tfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=seIdgbEIwFn8Ns9Js/mOi4bkdRYiSP/KNP5QRUMmtzk=;
	b=DE4ioyCK5ACVf32K0oTGNX4+ADm1EKhv2+sLpX02WIVWyMGPQTqS+VgTreQiLH0diays
	 S9UTakApA+1i4YEEQFLOszz3wkzOsV5mxxNSXbL/QgIDnsDim7bNi+pIt7Bg/CMw6Dx02
	 qCWn6bw6nmU3nPbXEuI6E48eC2x3T1oHrZsFs+fzaKMVuyrsmuq/ONkPGbt99OJhlapb7
	 YYXP0tqVeEBaIoj83Q8lU8YdVgXq4WXUQsthOiSUoYmXkDak531z7cXWjodSd8BvnTgI8
	 tu9OR5p/vQ4bHRILkhUmaZmecEzKyWffsymFXK+nBlby6celaU1QS/8rb2v2+jEkvyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B5DE1F000DD;
	Mon, 21 Dec 2026 07:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836793;
	bh=seIdgbEIwFn8Ns9Js/mOi4bkdRYiSP/KNP5QRUMmtzk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X0deiQRBRqguiVgkZlxR1ytjT8Y+b7nOnt2Arpfy7I+dX4GSQhqYDg7nmGNrvw1rq
	 teLWvBZXHWaccSImmxvgfm9VPZ2smYakFhGJ4sJ9E2evRBsWZP+KLKjzOw+YE0BtzC
	 48UfidybDbZWJNFu7AJ7xemMeYyom+biXKsbDgnO0+nwQ8/3Bqdc0vdUNlHn0NqRro
	 zHToJGlK/psy/6KcTVNOiMHpZJ00okwTWEUS4Y8oSYgOXUdJ4T2HdyX2ALVlxi18Ck
	 b1DtLf+eysxOKuTRaknPQ746+eCYIS3b83vtTaiZDF7wha0JGsjZ1bGFfoiduQ4ieO
	 qsJGfgmzFV8MA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 907BB55FDF;
	Mon, 21 Dec 2026 07:06:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:06:33 +0100
Subject: [PATCH v6 3/3] btrfs: do not enforce qgroup limits on truncate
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
Message-Id: <20261221-btrfs-truncate-qgroup-v6-3-4b9d44211fbe@proton.me>
References: <20261221-btrfs-truncate-qgroup-v6-0-4b9d44211fbe@proton.me>
In-Reply-To: <20261221-btrfs-truncate-qgroup-v6-0-4b9d44211fbe@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3211;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=o+FFODFd6Fufv/syNUPcssfuUH9bJ0bouuo76V2CDi8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN89/jmgokzvKmFM+S2O73s3K318GkN7cVnjJ0qxnE1
 7JlPjrRUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIm4BTEyHDdoftG/OHrDwq0d
 L7I6xDwPet7m7WAIkI/wOrqTf1orDyPD5IXpaQt6xW/5vFg03e2GR9z+QOEZQt/mRwTEPHikd+Q
 0OwA=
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
index 07c331b747a..9205df2e4ab 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -7972,8 +7972,14 @@ static int btrfs_truncate(struct btrfs_inode *inode, u64 old_size)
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
@@ -8030,7 +8036,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, u64 old_size)
 		btrfs_end_transaction(trans);
 		btrfs_btree_balance_dirty(fs_info);
 
-		trans = btrfs_start_transaction(root, 2);
+		trans = btrfs_start_transaction_fallback_global_rsv(root, 2);
 		if (IS_ERR(trans)) {
 			ret = PTR_ERR(trans);
 			trans = NULL;
@@ -8067,7 +8073,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, u64 old_size)
 			goto out;
 		/* The rest of the block is zeroed now, so the old size is gone. */
 		btrfs_inode_safe_disk_i_size_write(inode, 0);
-		trans = btrfs_start_transaction(root, 1);
+		trans = btrfs_start_transaction_fallback_global_rsv(root, 1);
 		if (IS_ERR(trans)) {
 			ret = PTR_ERR(trans);
 			goto out;

-- 
2.56.1


