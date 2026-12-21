Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842826;
	b=5GOb9EcxxCGf0vqVmuqZWRncFK4Mw3IvP7bUkjPK/eswFEr8+NQk9cg5M/V/7cP0kylD
	 q+b6U9YeLpWLC3jk151sFx6BJTMX9J0AyusL8Ii5Q1TK0hTcUQPW5/PBo/b903ffwA3Cu
	 RNLaQSQm3nZ3bh44NWQMdhmg5hKOO3EiRiu3Nyqg4AAszmhx2Ou7W9v0z236LrDGSgbut
	 fTOAG4IYVFPemHJQ7couqqCLqARfe2CzXTwTA+/HiHD7PVYzhJ7JcaGoEhuMT6OqwgcAc
	 7+WWTVDakweAeKeMzDSyOzpxSkjwfLeyKKi1tQku4Fs1sSNJs0b26Pp4POo1Ecz0Jmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842826;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8B1Fo9nNJOenXlEly0xC0ePpDURb6vjBM29b6Yu/xvg=;
	b=ffe0ZUiwoQbt34vOrjIVZML/LPWlkbayqfXtmFT6HypBCB3GDuv9CuVoizHf6rOS0FMp
	 4BPsmyWTrbIOxAPLyo4AQ7iD28P9FLynBXPNZQrVng4OMiFb6Qf7ACTN0bOWMQ+a1kpbX
	 jsCGhu45QZ9M5d1SaM5bbtjvWTXE86VqzBLpr0q6/Ooa4FeeWfjtJV6CosjahOSuMJexq
	 E3R6cKNL9iT9ElIstsHepCX7b9kn9yXKBQQOXOsXa6jkM1jQsGiqo4HTNq+0fXHE1sEwg
	 eC817o1GnQL/c+6fVRKr3fMpTF1m0ufQCvJgMgNFkJJ6kwgvcOkAYt33peAoUl2qtCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLg8RW+S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7141A606A690
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 08:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLg8RW+S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842826;
	b=P5KV4MCUqnLOolZDU1oVLbSacCdRUndB0f16Li7ppHko8OgKGNXaGmKhisCjhD7BPtoG
	 VA/xuSDYFngbUoAnf/jcViccFb3453uqzd1HibzxrSYdO2dCwjkJcoC9CAzSOcQs6hElr
	 6g0U2qYybqUh14q5UmgshOYLeTbDFcnuE+nhoYXvJY7HjHNBLYzrhhBy+HfbaC2JGoWDA
	 t5x6WGlJbEvGqbUxyKJb2mHfHbj1AwiKWagHvfTH0+JsnvL42QzBEGvnWX10pPr33r6Qc
	 qLQJ2VvcvGHKYx+ETMOh6d/VJmeCzknpdw+RXM9Aupm7NM/mQ0rwwesxirw42rHT1jw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842826;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8B1Fo9nNJOenXlEly0xC0ePpDURb6vjBM29b6Yu/xvg=;
	b=wKDN97878jdyxTHQBQ1sDA5mmD1WX00h48e02GzSUds0LFVkx1c9cd5kWiNr0Ww+u4h3
	 EViVzOV7Ld/UKiCOiXBHNZio/kMKEyloq+OoPiGJkqyYMNmGv4ES2s8jyp/TZB9Nmnuw1
	 PehEUFEdbig1zTuA9zXcErFYfcpXbsN1AoH60mbv3OFkqtjaKV7ZOR2e7231/K0RLBcbA
	 t+Ez6HnuHg5gwuTepM+NjlfA1GCVRBtmNMx30yxIeWCiag5SgxIy7QB8e+eStq6WRFDr6
	 LA5mmOJGbxDZ3kmrBC8vgWvZ+D6MsKFS/X2zdr4SNUlUK6ShlZIMHUJD0LaSmWqGt3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E85A01F000DC;
	Mon, 21 Dec 2026 08:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842826;
	bh=8B1Fo9nNJOenXlEly0xC0ePpDURb6vjBM29b6Yu/xvg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QLg8RW+SN0q/Lu3C9uOsWFr7qQU3JSv2ZEMOdApLxIlAbhFp70bPMU49JMr8IjwrM
	 tsyv4ge02INds7Tay15uLD4AaxL/Bj/AEzVbJs4XF0keEoH6/S/QkrXqyYBeb2szCg
	 2y1EACcnbuggCfEt8Iig3BCWBM5WS7UPsodliir4waueYURVde+DcHiMwiu11676ET
	 jHJpf1caufAPeHtc//DEXUJLIXo3yN7UbFPpQcGsVqPOk+v4WvWCJxpqaUH8amG/sh
	 J3G43Ds6hG5UWrSSF/DXR/lwqbH/XyYGND0CDEM/fX5e/b9wtGzmcyUNNbEHGwSDar
	 4GezN//LpW5Jg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 749D256111;
	Mon, 21 Dec 2026 08:47:04 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:47:04 +0100
Subject: [PATCH v7 2/4] btrfs: do not fail setattr at the qgroup limit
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
Message-Id: <20261221-btrfs-truncate-qgroup-v7-2-5e1459bbf026@proton.me>
References: <20261221-btrfs-truncate-qgroup-v7-0-5e1459bbf026@proton.me>
In-Reply-To: <20261221-btrfs-truncate-qgroup-v7-0-5e1459bbf026@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5609;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=T5VkGuSiI/Bz2U5+5ulmLKg4oVkTzKVEIADCBUfCGbU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN521bdxhEsBd/Uz77i8Pvf5f0yrzi+2pikmGNZ2/+1
 jdOmZjcUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIlMcGH4n7VmVZLS9/W5fx6w
 q7rqZ2/jNT7mv2vqnrtrcq6r1K23CGL4K/PtXvf9fRt3b3HwmxLal2yiuF8jfGfVwY231y63cDi
 +nAcA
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
index d39a7c47b23..b42d86f20f2 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -401,7 +401,7 @@ static inline void btrfs_cleanup_ordered_extents(struct btrfs_inode *inode,
 	return btrfs_mark_ordered_io_finished(inode, offset, bytes, false);
 }
 
-static int btrfs_dirty_inode(struct btrfs_inode *inode);
+static int btrfs_dirty_inode(struct btrfs_inode *inode, bool global_rsv);
 
 static int btrfs_init_inode_security(struct btrfs_trans_handle *trans,
 				     struct btrfs_new_inode_args *args)
@@ -5506,6 +5506,9 @@ static int btrfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *inode = d_inode(dentry);
 	struct btrfs_root *root = BTRFS_I(inode)->root;
+	umode_t old_mode = inode->i_mode;
+	bool update_acl = attr->ia_valid & ATTR_MODE;
+	bool truncated = false;
 	int ret;
 
 	if (btrfs_root_readonly(root))
@@ -5519,14 +5522,30 @@ static int btrfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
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
 
@@ -6463,7 +6482,7 @@ static int btrfs_real_readdir(struct file *file, struct dir_context *ctx)
  * FIXME, needs more benchmarking...there are no reasons other than performance
  * to keep or drop this code.
  */
-static int btrfs_dirty_inode(struct btrfs_inode *inode)
+static int btrfs_dirty_inode(struct btrfs_inode *inode, bool global_rsv)
 {
 	struct btrfs_root *root = inode->root;
 	struct btrfs_fs_info *fs_info = root->fs_info;
@@ -6479,9 +6498,16 @@ static int btrfs_dirty_inode(struct btrfs_inode *inode)
 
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
 
@@ -6512,7 +6538,7 @@ static int btrfs_update_time(struct inode *inode, enum fs_update_time type,
 	dirty = inode_update_time(inode, type, flags);
 	if (dirty <= 0)
 		return dirty;
-	return btrfs_dirty_inode(BTRFS_I(inode));
+	return btrfs_dirty_inode(BTRFS_I(inode), false);
 }
 
 /*

-- 
2.56.1


