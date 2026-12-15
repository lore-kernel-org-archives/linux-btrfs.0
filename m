Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297254;
	b=xcSlFGNv/T9Z5eIU5/3IPdPW4oJICb+SjCtsi3BtMt+jjGxa+65G+QYf39LvtY9m8JOt
	 8HFgaTiByUNBbzOzhIrjp4pL9ya5Zmda/OlfJQkMa5meucVKGVqUXWgFG3GQfBT2lQmES
	 rqXf/+bY+f1EBhZlzW38xtMYVRx1JI38Rwfiksj8MqNsjSnyTox/SK1aEcZ0aThDnK3M/
	 7U2tdGDE9OXgKzuKXZ24JScuWwl8t0xadr7/h/sjtmLZ4nB38a8B0c6hafCrWphxMX/r2
	 6ReAWO1VT126s7CoxRU1lSt/Snm6Pool57EP0XDEs9NZnbNsNXVNEgKnCX5GNLAPvoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297254;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JqcMKGe8H9yUOmURiDaYkElNe0oUL5RzAr6YcepfhAY=;
	b=qmv06JyocOqeu87IfT5QbZJ5LrDZQXdrB9yG5jiGdZNCj+31/FfhV2cv36bzr6ONGT5u
	 CC3fDISEGB06OgVVwEjFOcIX62g418xozduTlqYpVUltzUYLWsSVxH8vTF52RsqFxbQ2A
	 dAjGwVH8GVhuyqDUfw//fe9Irntj9F9WePnUz/SvUTzafb0ErNcnB1n83/CAa8xzJU/yz
	 Eklwa/FaLhSdgWupNEvUmcUJGBoFtf56X8AFVoXpeq/gS7VegVWmEkmf7ESg4AZKni0up
	 +49kd30yOgjfWsSIRwF9rDz58jLfmPBa7bPlDwSffxcgbwMhR+G40IaDmz8ZwcpU3PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOK9wNPp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE20606A688;
	Tue, 15 Dec 2026 01:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOK9wNPp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297254;
	b=rqcPET/5W+V+5kvgm9WOmUM4bP5cWL9AeXav3ZF0JGraLK3CuTkI3DsiQV+2P8YdtzpP
	 OjjQaby6TkQwApWfNNB/SF8hFvEdMSJS4wtluApWBliqLTq/jtuUUU6Peu/rCY6XBiPw4
	 0E9azNUrYiG5f5W0Y7ZqAJPzqhyqPpolU2QohzewG10PG/uCHfe4yvsmYUoeUHE3e8+zt
	 CYpViU/aT3L27aToMe4zi3oIQXI/ZyEJ3l5ycDAZUhfiViYyQSznxhAVSPCQcXf9+xNos
	 VnFoM5UaiNr3C6iIbl3CU0TjuhlVzXHKIXv4Ma4xWavBrafkhXtKfk65JVBfJaVIRZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297254;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JqcMKGe8H9yUOmURiDaYkElNe0oUL5RzAr6YcepfhAY=;
	b=d/Ksw/RiVu6Dkt4HJoriDpBxUO9eNkawPeTEuNaUfyPDlvMhUmZ3YUandIFovQoOAkG8
	 fY2XBa5rglk8QRaYQJ4FJfHRFtmv6qqxUvWlin5UuPrM0K6X7wFZTwiljPG+wGydGojlv
	 4jZwrKGgcokkMlU1u0A2hMiRs+peuq1xRxNyBJgodCppLmsIYoEHXXPzWwsjMZCX/jM3Q
	 4UYAaiTPQh6M/4H23Mjl714iQ21J/dEV+7s5GL5Iss1CFtN4mjyAOrok1qPr747xcmLRh
	 BuoTJGCjX2oyQ8RpJnyxa6fk9aWHKT6Ej+INpN6gUCZDimVsHkGDJyzq3kAR+EElviA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 60A9C1F01567;
	Tue, 15 Dec 2026 01:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297254;
	bh=JqcMKGe8H9yUOmURiDaYkElNe0oUL5RzAr6YcepfhAY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aOK9wNPpGhP1TPh3v2yGuGjTp6n1eWMIH7hChfMbA9dqtEZZ7f/ylsSNJ0PwralUU
	 2Qo+7g3zgIPI+aSNg/H23BEGJUna63j88GhB1SaetS57BwNo4gwoyVjfZeeh5WZFLJ
	 vXcNd0WI84ps1OP3CtvmUnByW5jTNs131Me8WGtB7ygqzNrw97epzgKhFspoDYAcQS
	 fujI5a4h9wwFtze/4lpbn4osdzajMhtUX+eNg+OGVNaLYhjJWPpG65R13w6yMeTAJ9
	 reVtSJks1jpyCwadYRdyjuhFcUYxkwOxW0ZPfd8eqVkJHREMfs6HJWnga4SqNR02fP
	 C1/gmhOpOeiFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5AC353ECD;
	Tue, 15 Dec 2026 01:14:12 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:14:13 +0100
Subject: [PATCH v5 3/3] btrfs: do not enforce qgroup limits on truncate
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
Message-Id: <20261215-btrfs-truncate-qgroup-v5-3-902ae52bca92@proton.me>
References: <20261215-btrfs-truncate-qgroup-v5-0-902ae52bca92@proton.me>
In-Reply-To: <20261215-btrfs-truncate-qgroup-v5-0-902ae52bca92@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3168;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=tKkNgnQMFKdGsp+djqbkU7svW1aqTS5K/yS8BP2cUP8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKcnFNZefbPbeyi2k7f7GfmbV+oKpfUkSG7zn+n7Jy
 E3dtnZnRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACZSbsPw39VarXzHKXbegJNm
 U8X/Nr251xyc7vCb/bCFX/fZ2X5zzzH8L5jTwBb8l2vCdz79xonS0VaiS89sPM+neT/7xUSG7Mt
 X+AE=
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
index 977d442311d..5ad4589e569 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -7942,8 +7942,14 @@ static int btrfs_truncate(struct btrfs_inode *inode, bool skip_writeback)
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
@@ -7993,7 +7999,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, bool skip_writeback)
 		btrfs_end_transaction(trans);
 		btrfs_btree_balance_dirty(fs_info);
 
-		trans = btrfs_start_transaction(root, 2);
+		trans = btrfs_start_transaction_fallback_global_rsv(root, 2);
 		if (IS_ERR(trans)) {
 			ret = PTR_ERR(trans);
 			trans = NULL;
@@ -8028,7 +8034,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, bool skip_writeback)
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


