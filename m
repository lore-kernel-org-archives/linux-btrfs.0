Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899150;
	b=y5LtQknmPWhgmq3Q1WFtQ/JQ8FD0AFii0Zd83BT2ONT7q1iiN1vM8XJn9HEK32C/2eV6
	 oxj+w7gHRGgYteOqvzeoJwfxeUDEJzgUN0dNpBVK1TBTkbMuWLNJazpVzHD8IjpVUk2A1
	 wSZ3XM4yjcXwXePwR9xBKwtVyMTxTEEMUx9wV+IB574q3Idqq/B8zk/MIfOXhq1PPL46S
	 TTMh3ZjalHy5f6m5GdvDBi/CvD7S/AQR0nPqL5emuB+pJJvscKuryIjiRNs1VAiRje+hd
	 0Mwusbm8bvQ2m5n+XqhChtQkp/axQ33Vs2BSgK3DZ3J8hQ9uCow5SnHqKVOsuz1s7/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iSDDgFtv7TErP6Rm7RZrKoaDFZvHmH65Id3SFHhcwBk=;
	b=S7Da88q/agk5JJM30nmp5N/5iSBG62SO5UW8KOeU2bYUEYV4qWUO6i2HutRbi9T5BFGd
	 19Nh+POUa/3LT9OJmjLf7rDdD6tb09WtiOM1n1+45j/xOo1CF44PRyHnushZVDzsXssc2
	 mWxeFxf91LcJMdlAJcEmyGIV+aJlJDf4A27kv16YMFoGNT6ZKpZk2DQNF1ztmcBL5oAUy
	 Tu6DEyLAQIVYg2YuHi1TuAmlnbrzUCN3M6BgK3O51bjzoTeJr2qe+mBRIFeEW18p72JoW
	 nuj0Hv4eG+qkGdjffnnxPMQQ36ZXA2R94DWXs5y0Zx7dkYavyRKH81fn1bykwQKf+ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUXH4GU5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E915D606A685;
	Tue, 22 Dec 2026 00:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mUXH4GU5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899149;
	b=hHWOf1RQrp9KOtogycTmTJ4ACZ017ReHyPnjh64H+raENRtJEi1EoZlu+MdwPyHATjpL
	 /HRNxnTrxNH+7rkzlGZ6z3yDRIUXQpu0ziddOUAKXcm14CXEbU+rWdO2LjZhF9ga2+V1v
	 2RaMNZ8waldOqBmn80nNCsg24GPH83qTL/9xVRmyA/sf1lCixxYuz8v//mms3pDYd4o55
	 8qhASKI+3Ii9kxvawsv7dZbLTP5uKENZB1DNYYj0F5iSmGux362AHVt7zJ+kNx9Q149x2
	 BwS7zDZDbXOoEfJ67fJ5GblBPMOdVKhN/6mJQG+4y1l2tvR4XTIxg3hRDw+Q7C1I90g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iSDDgFtv7TErP6Rm7RZrKoaDFZvHmH65Id3SFHhcwBk=;
	b=JUXjLtVbSR49mhelrgEqB/BKZmJUEcdtjNcZEdxycvWgitql98SwzlokMnsP2VqeCEkm
	 CIi1LY4+yI7HVIiIpCpNSgQo0/XidqwClVfq/obW5RJt9gVlETTquLgTIa0fZ3P+iikOu
	 d+M4NcS3Tjl5q8UDIpR0+RS9OVAUKnSuLcJ5UzNWh4sT2t2d4ZcENLmNNdhuKUIlGDeff
	 KeGw/vIkmFz1U8dw+YguAfiMcwpLtMeo8GHUhCn9FMDS90aYNxnrTiCFZoTmrvFPB4mPE
	 ueLC8x3a5r4z9rw0jKxUXc0c6PDPGgaPBsNFAlc8xLnL1eKq9qxSkBBOuQOKQ1g7wjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9405A1F000DE;
	Tue, 22 Dec 2026 00:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899149;
	bh=iSDDgFtv7TErP6Rm7RZrKoaDFZvHmH65Id3SFHhcwBk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mUXH4GU5HRHYKs6r04bb3Tj/h8X4V4tGPcy9wzXdMOwu4wn0UarRF2g/Rr83lOFpx
	 9G9737mx1SlKbm4emfVRW4ovnJUkqtNZ4vKseLNL8fzO9Zz9TVoBP9aamEzSbf8shK
	 Gejvxoj+2pWw0n/nn/LDn2IwE7c1WKVY1nwNXh1dUi2TptjXR1ofKGsrfLbW+brpxO
	 Ms6rJ5UFF23dZj7Q/kT7vaHDqVizI2Z8DMcqwM25E8cWREWCeJPANyjvOHeIHvMABq
	 U3DZeahVTn/UhN4xiDBYnwFUF3jMErqUX6pfGqVZp/pXROZGgdlxfyZUpQQQBzz/JU
	 4ZruXld58Cdow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22D1A5654D;
	Tue, 22 Dec 2026 00:25:48 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:48 +0100
Subject: [PATCH v8 3/6] btrfs: do not enforce qgroup limits on truncate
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
Message-Id: <20261222-btrfs-truncate-qgroup-v8-3-a7a07963701b@proton.me>
References: <20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me>
In-Reply-To: <20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3147;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=nRMxE4qMADh8dFdf1NPDM1/BnL+iAaORKjbVSWpJlmE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw13TGoTq7UJXvVu+Icwl9PqcyNnrm39t8auTOXv49
 QeFJfKlHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZhI9zmG/0XCuWoNMm5zDKvt
 Xi+wWHf2x4EJ+n2f5+25Ls0jfPUc92JGhmP/nE62m7KZfU4VfNytm/FlV7vrnbeRfDPUmsTrVqY
 78wIA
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
index 81255269ceb..73aa9c266e7 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -8000,8 +8000,14 @@ static int btrfs_truncate(struct btrfs_inode *inode, u64 old_size,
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
@@ -8061,7 +8067,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, u64 old_size,
 		btrfs_end_transaction(trans);
 		btrfs_btree_balance_dirty(fs_info);
 
-		trans = btrfs_start_transaction(root, 2);
+		trans = btrfs_start_transaction_fallback_global_rsv(root, 2);
 		if (IS_ERR(trans)) {
 			ret = PTR_ERR(trans);
 			trans = NULL;
@@ -8096,7 +8102,7 @@ static int btrfs_truncate(struct btrfs_inode *inode, u64 old_size,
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


