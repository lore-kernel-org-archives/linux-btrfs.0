Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899149;
	b=GW9Uynq0ECF7EXxJ/bJ+mmi9KXiqLFY+H5b1yG9kPmhIcUG0WBBqyfTzWLmsNVk9DJJX
	 hpsgsZdyD7kf/wK7nM0x+Cl84ug/hCjYNdfVSifl4ALBTKDFm+fJElB+nFKI706+nSgTj
	 G7sbXTs3YqyNxPTqMf7d3rl7oLrXxDW/L8za7cXXPUA/qmnp1zTORI/qsYcteSrzZMwDo
	 E3PLbYzL8q9H9EXXF3+I07Uno46RXzawv5fm/kbVgP5PjAdHWA7rPkoHSsMju8woL/YsW
	 kMFyqucFJkB2Ngjes2bivePJD3KHlzskzbn5MADBdY1sDnrxvPf/MjiBCZmjbT2u7TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qREANYQrbgaEse7taQ3ejbsaL/a+LdDIcGqM2SVldV8=;
	b=4i10MFL5yWLiiscbAoFuymsilo2XOtasC4qqXplvpRuwwtjMF2NNerurzh2sYI96OkUU
	 7X8TI7pytVr3qrc2ZQ3naL6itAeHZ2vTxIhCvFcCfmEJAnFSd1YJy8K+E8wQMxCLMmoRH
	 456w6AivQ3gZL/f+Fl5h1R8I3pLJzVZkG+JhyJTkODl8Qbh9eGEBwdtiHQJqVgdgzWlo7
	 yb51jUPRcLu2frvuXghCcjwMSGVgPk78bPJ8RovpjLKfgcfnbcU/YRg6wtsiHPvLvAAeU
	 yZQAt/iNgltl5fg7c25U3ZnXfMQepAwJPE45zrarKfTKdNpt8peWfr2Lh2OvojkMsLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIpUgLWI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38143606A33B
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 00:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIpUgLWI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899149;
	b=QMUQuBdA2N4n84xUlf7zYRwnda/jBGFJUzvin06nKi9WaOOg2F+0ioJtxQzl9V8DQwjZ
	 vJDG3tJQWAO23RZn0f04ABA5rjz9jX6gH88oDre+n0Y8GKVJtSB4cqBzyYfAhZzHXZC9u
	 lOcW8RvNqnJlczbBtd/TTWoI86yyDt27rDR8Yh8V+O5FwjQSqK+a89fQnCmSWbLiBB8Pm
	 GHYGtM/S1FR3B/5h38ZEp1l3xVUzV7SqEBx0UL0bz6pGjabuSrKQYrIFSvP5IlYUGgjLf
	 FkDgykxthGPhzGy+Nb9FEh6yx2HBmo2/2B/PrOCbI6AlhAGfGW4NvZB+0CxwCNkDFfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qREANYQrbgaEse7taQ3ejbsaL/a+LdDIcGqM2SVldV8=;
	b=oKfJ5w/xQZH+K7gAdaKldFs2rIE/Ut/O9Y+JSrnFQi5yIf6UsCFUsxBOVIj1NqziH/a2
	 ufCVnzozq8XwgBst6OQqske0TR+hNFruRi8v0kW+K+82Ryh2uxHjxSKbxkEyBBMZbXhwN
	 HYfG0W15zHo65up6QkH00TqzY48QGcDkKi0uUc/EjInRKjgqLCefQ9TFmXzI58HabQ83Q
	 A7b46bfDGeG8Yt5X5sCukgytwhlqhosTB8N7oq4p9T+JQLKLsssLH30KwIhpOh3ABLD3H
	 MreZDDkonNIiJnkf/gHoezBxX5TT+3wPEiqCExGwpmCpp9fSFPH/xoZAmT6Y/bKjJXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 58FF71F000DB;
	Tue, 22 Dec 2026 00:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899149;
	bh=qREANYQrbgaEse7taQ3ejbsaL/a+LdDIcGqM2SVldV8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VIpUgLWIsXmaGdaI9vToMGEApc5/mQSj/vUMpnAM8X+XlZl8KuZ6We2cPQeps9AKV
	 pfcRp0pauQ2BpQU84iViVxzSgVS5QzdffYlijNjtwcLOMRo2++GWMCQfxCwzzQP8Io
	 DWQyDqRC1tQMkDMd8AuYYsUVPkbnb79rlxc0mea8ZvEIzE6/Oo/x4FvwIga94eG6sb
	 J7MwbKApCOBW2jTVhUwjHMOpsAa7YFGmBGIBCPOnElsCQWN5xSpOyGLIBp9DG4PkJ6
	 LdIzckQ/CfWhHCfUNN+37fJVBZNDIVmt4Dg0pRMY6OC2hb+X15o4GzMNejSB/IfzAu
	 ExQrdtb7KVFxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD4A656545;
	Tue, 22 Dec 2026 00:25:47 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:47 +0100
Subject: [PATCH v8 2/6] btrfs: do not fail setattr at the qgroup limit
 after a size change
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
Message-Id: <20261222-btrfs-truncate-qgroup-v8-2-a7a07963701b@proton.me>
References: <20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me>
In-Reply-To: <20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5609;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=J8hxwdQ3wtq0OOgTBFdmqar6xUrzyyrjVRepRjnEcXc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw10XM/QKgmrX1OrH7w5bejujUkjlY91NwQ65oHpfj
 YLt2h86SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCMJGtmYwMv89yL14RwGU3y2l/
 3ez9d3nXL7wSyWSasoQ9Z+FlqTbGLYwMU54kKMytveVcdMnO95niD/b09C+/on448mhtWzBTcS4
 nPwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

btrfs_setattr() changes the size with btrfs_setsize() first, then calls
setattr_copy() and btrfs_dirty_inode() to record the new times and
the new mode. When the truncate was done by a caller without CAP_FSETID,
the new mode has the setuid and setgid bits cleared. btrfs_dirty_inode()
joins a transaction and updates the delayed inode. If the delayed inode
was flushed after the size change, that update reserves metadata and
enforces the qgroup limit, and so does the retry with
btrfs_start_transaction(). Near the limit, the truncate then returns
-EDQUOT although the size change was done, and the new times and
the cleared setuid and setgid bits stay only in memory until the next
inode update. If the inode is evicted before that, the bits come back.

After a truncate, let the retry use
btrfs_start_transaction_fallback_global_rsv(), which does not enforce
qgroup limits and falls back to the global reserve, as unlink does.
Updating one inode item after a truncate has a bounded cost, and failing
it leaves the inode in a worse state than going over the limit by one
inode update. Do the same for a truncate to the size the file already
has, because it drops the blocks preallocated past EOF and clears
the setuid and setgid bits too.

For a file with an access ACL, btrfs_setattr() then calls
posix_acl_chmod(). That calls btrfs_set_acl(), which starts
a transaction of its own and can fail on the limit in the same way.
The ACL holds only the read, write and execute bits of the mode, and
a truncate changes the mode only to clear the setuid and setgid bits.
So after a truncate, skip posix_acl_chmod() when the read, write and
execute bits did not change. nfsd sends the size in a setattr call
of its own, and ksmbd and the truncate system calls go through
do_truncate(), so none of them combines a size change with a change
of those bits.

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/inode.c | 40 +++++++++++++++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index b7a1ee95567..81255269ceb 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -402,7 +402,7 @@ static inline void btrfs_cleanup_ordered_extents(struct btrfs_inode *inode,
 	return btrfs_mark_ordered_io_finished(inode, offset, bytes, false);
 }
 
-static int btrfs_dirty_inode(struct btrfs_inode *inode);
+static int btrfs_dirty_inode(struct btrfs_inode *inode, bool global_rsv);
 
 static int btrfs_init_inode_security(struct btrfs_trans_handle *trans,
 				     struct btrfs_new_inode_args *args)
@@ -5534,6 +5534,9 @@ static int btrfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *inode = d_inode(dentry);
 	struct btrfs_root *root = BTRFS_I(inode)->root;
+	umode_t old_mode = inode->i_mode;
+	bool update_acl = attr->ia_valid & ATTR_MODE;
+	bool truncated = false;
 	int ret;
 
 	if (btrfs_root_readonly(root))
@@ -5547,14 +5550,30 @@ static int btrfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		ret = btrfs_setsize(inode, attr);
 		if (ret)
 			return ret;
+		truncated = true;
 	}
 
 	if (attr->ia_valid) {
 		setattr_copy(idmap, inode, attr);
 		inode_inc_iversion(inode);
-		ret = btrfs_dirty_inode(BTRFS_I(inode));
+		/*
+		 * The truncate is already done, so failing now would return an
+		 * error for a truncate that happened, and lose the new times
+		 * and the cleared setuid and setgid bits on disk. One to the
+		 * same size counts too, it drops the extents past EOF.
+		 */
+		ret = btrfs_dirty_inode(BTRFS_I(inode), truncated);
+
+		/*
+		 * A truncate changes the mode only to clear the setuid and
+		 * setgid bits, and the ACL does not hold those.  Updating it
+		 * anyway would start a transaction that can fail on the qgroup
+		 * limit after the truncate is done.
+		 */
+		if (truncated && !((inode->i_mode ^ old_mode) & S_IRWXUGO))
+			update_acl = false;
 
-		if (!ret && attr->ia_valid & ATTR_MODE)
+		if (!ret && update_acl)
 			ret = posix_acl_chmod(idmap, dentry, inode->i_mode);
 	}
 
@@ -6491,7 +6510,7 @@ static int btrfs_real_readdir(struct file *file, struct dir_context *ctx)
  * FIXME, needs more benchmarking...there are no reasons other than performance
  * to keep or drop this code.
  */
-static int btrfs_dirty_inode(struct btrfs_inode *inode)
+static int btrfs_dirty_inode(struct btrfs_inode *inode, bool global_rsv)
 {
 	struct btrfs_root *root = inode->root;
 	struct btrfs_fs_info *fs_info = root->fs_info;
@@ -6507,9 +6526,16 @@ static int btrfs_dirty_inode(struct btrfs_inode *inode)
 
 	ret = btrfs_update_inode(trans, inode);
 	if (ret == -ENOSPC || ret == -EDQUOT) {
-		/* whoops, lets try again with the full transaction */
+		/*
+		 * Whoops, let's try again with the full transaction.  With
+		 * @global_rsv, do not enforce qgroup limits and fall back to the
+		 * global reserve, as for an unlink.
+		 */
 		btrfs_end_transaction(trans);
-		trans = btrfs_start_transaction(root, 1);
+		if (global_rsv)
+			trans = btrfs_start_transaction_fallback_global_rsv(root, 1);
+		else
+			trans = btrfs_start_transaction(root, 1);
 		if (IS_ERR(trans))
 			return PTR_ERR(trans);
 
@@ -6540,7 +6566,7 @@ static int btrfs_update_time(struct inode *inode, enum fs_update_time type,
 	dirty = inode_update_time(inode, type, flags);
 	if (dirty <= 0)
 		return dirty;
-	return btrfs_dirty_inode(BTRFS_I(inode));
+	return btrfs_dirty_inode(BTRFS_I(inode), false);
 }
 
 /*

-- 
2.56.1


