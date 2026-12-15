Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297254;
	b=K9yOjni6dPZCmJyGcvuMHSSOCVT62M6ilKtSfyzKujhDDKOlxrUzVbBRtTTRkPnePzFf
	 HMMF4hsP/u+shZSdPIFeI/+F8ltRAhfYk0NpXZm5byA/pbo4zg//WdoIaqi3nKyMCPgTW
	 gCEXUY2wmDUz3HP1vYMBS4vaC1DvnjjtmBKIKtdk2CVPWnQn/tgd5s3llcIf1QgdxVnse
	 3OAXmsmYWR2i82CoIgv+fwFuYuyybqQnyM40TxIYuJ/1OErCh1thV4r6ddNBm2fMQ/mMf
	 QcMj/Gjf4X8r/Iuebor981fPlxDuNcjVxRVKhnGUZ/LnK7ivUqo/Wc0WH0WgQDiWiwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297254;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n8s5rk+aAZZ2feXyrmDSo3c/7TzzcV7mjrIGRkS9zU4=;
	b=Br75MRgvNCJoJGk8fkJUKFJtg+bXwteEaZSgBrj3ubvt6rdWQt998NEm2lMiYMmtb9av
	 SxYkdwWnvQgANndJTWbF6bWaeX+T+SOv32mHPRIDKM/sYnQQ82OW28uf2h2pp07MZ598t
	 OXsLopScntchGgDsjOeFW3zHo9Iyj8OzSunPVbHmQovekE77U0wUFID7QEJambSh/eQvo
	 HL969yKxqgAgy3PHO6rmidFJYnlYuidF1rPhKecWNjl7XpwjNrh3El+4pMcVbEgKG4u8g
	 /WWS/skaOQlQ6OezUUax5FeqzBEDmBJQfH2CU7ZhPIy2D3OaAkx+wyeaIkx0WiOOzCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CziS9mkL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8EC606A680
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 01:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CziS9mkL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297254;
	b=YkVLII8yZqQZAau9P6oSgqXV+WpTsiVTlrnO+KVP62JjUUgG4XJ4ouY3lpkmLKJ737iT
	 UfNJz7ZU0SXvL7ez7ipuEM2U1i/qdeCReKNadnYmOzRve+bSeDAo8EkTq7B28lqLCoKRF
	 vGv8uSowGCBLwj9DAOtQRw6eSVOkVwHii+HUbn0+pyZh8WS+pyTbiDL7nHk5IOjeK6Kdw
	 6IHoYTs3LI39XHssiGaR5uGNVri0DX7tbf1L2wL6dJV+Z1xYPkfk3xWdNHWbdGbMDvXMs
	 MAe1POBeefRwJl/JkAbH7AcHmvKlkEpgSE6dUl3ZE8zt/OiToEkcdLHzfxav1hwwJKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297254;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n8s5rk+aAZZ2feXyrmDSo3c/7TzzcV7mjrIGRkS9zU4=;
	b=m3g3NTpK3z2yd+2xn4x+SX8xgEaeYFtReperMtgM/iKdQNlPZ71EO5ERdkYxZCQivMZH
	 G29mHPQLBL//rCD2D4bXtJ/mLarsv/RcOIms+fUiTjqIJVMTzm00fOiFxlYq0SDqRtXxr
	 CAANnvFGZ9TGsn0OJ0PKeewF4ibZevckocnFFICi0e6w7T6g/geGjrdTfVJZWBO9rkLHY
	 gf/6Dir62bmW4R7AlYn1EeLk1HZA7AyZO2fi9X03LeljS4aGchaPmAPjTOhMY2LfLoHYV
	 cBfJuRYu6NXAxI6YP/HocvrK6KkOKp5J1YRvWN+tcaVH8OEKZ5BUs5hX5vyhgWMHQQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2DCD71F01565;
	Tue, 15 Dec 2026 01:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297254;
	bh=n8s5rk+aAZZ2feXyrmDSo3c/7TzzcV7mjrIGRkS9zU4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CziS9mkLhamc5ptFK/BB6Sx7wM2p0s+PZ6utwRX9fytO0nnwQjDfdOr4g9Uil3BV7
	 Ap9xTq+jZTBKfm5uA8HHGCNVti57dQ7zpyJYiANYOaGQBTISIMMrRx79PQcdBpa7qY
	 ir99e1Lz0vgEe1/150ssGYJppB9G8EmT9E0hf612o5kpkNRpWrTOPijBmRXGSfWDPZ
	 wVFiVmoODu0u0t8nMNTaqCSB78H++V+zM4UlhwuPZttuDlJ2C5wjCoMVyFc5OvbPmy
	 9D1Jp+Zkn3OfLAXr7BoDj2D9iTwtC3iLMLNlYILdGJkz1XoaWsd6QJxFfxm9BxDdHi
	 b1WEtuhQPOIaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B044153EBF;
	Tue, 15 Dec 2026 01:14:12 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:14:12 +0100
Subject: [PATCH v5 2/3] btrfs: do not fail setattr at the qgroup limit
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
Message-Id: <20261215-btrfs-truncate-qgroup-v5-2-902ae52bca92@proton.me>
References: <20261215-btrfs-truncate-qgroup-v5-0-902ae52bca92@proton.me>
In-Reply-To: <20261215-btrfs-truncate-qgroup-v5-0-902ae52bca92@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5609;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=+8UiQrvYcm87tNXOrxv79a6HkCGL1JBTfdED2q07PcE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKclyBpvVfZlmVa8T9/FaOL/34tsMJ4vKh8f7njbvz
 bf8vetURykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACaScJ3hN4ucQpXogydVm6Tu
 Haviq6n3uLuo5eL19+1n1BnFKrdK+TL8FW+8dT5skaoXw1Gd+unHLqQWfFsXKKY+YXbQ5gblF5U
 RfAA=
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
index 9f75a0bef4e..977d442311d 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -401,7 +401,7 @@ static inline void btrfs_cleanup_ordered_extents(struct btrfs_inode *inode,
 	return btrfs_mark_ordered_io_finished(inode, offset, bytes, false);
 }
 
-static int btrfs_dirty_inode(struct btrfs_inode *inode);
+static int btrfs_dirty_inode(struct btrfs_inode *inode, bool global_rsv);
 
 static int btrfs_init_inode_security(struct btrfs_trans_handle *trans,
 				     struct btrfs_new_inode_args *args)
@@ -5477,6 +5477,9 @@ static int btrfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *inode = d_inode(dentry);
 	struct btrfs_root *root = BTRFS_I(inode)->root;
+	umode_t old_mode = inode->i_mode;
+	bool update_acl = attr->ia_valid & ATTR_MODE;
+	bool truncated = false;
 	int ret;
 
 	if (btrfs_root_readonly(root))
@@ -5490,14 +5493,30 @@ static int btrfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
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
 
@@ -6434,7 +6453,7 @@ static int btrfs_real_readdir(struct file *file, struct dir_context *ctx)
  * FIXME, needs more benchmarking...there are no reasons other than performance
  * to keep or drop this code.
  */
-static int btrfs_dirty_inode(struct btrfs_inode *inode)
+static int btrfs_dirty_inode(struct btrfs_inode *inode, bool global_rsv)
 {
 	struct btrfs_root *root = inode->root;
 	struct btrfs_fs_info *fs_info = root->fs_info;
@@ -6450,9 +6469,16 @@ static int btrfs_dirty_inode(struct btrfs_inode *inode)
 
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
 
@@ -6483,7 +6509,7 @@ static int btrfs_update_time(struct inode *inode, enum fs_update_time type,
 	dirty = inode_update_time(inode, type, flags);
 	if (dirty <= 0)
 		return dirty;
-	return btrfs_dirty_inode(BTRFS_I(inode));
+	return btrfs_dirty_inode(BTRFS_I(inode), false);
 }
 
 /*

-- 
2.56.1


