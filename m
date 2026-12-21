Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836793;
	b=y2mcqmwMxZ5s4TVdwlrqFYpgh6oEVZksGGnP0LQ+64bE23PP+9Ye+pPdd1R3kHDWKTe5
	 Vz8zrZe0q7wP81LrEWhXChJHGVBwfdPGEhJWf+acHsxnRFA5Bar16PhirmYcjvDw3Va+R
	 pdBv5W2UFNo1KjUsMcZamK+i8uL7W0ORaMvqv+rlF0V+I0rHMOrcwS76wEf9imL58RksK
	 eBBXPO8hVfupb48qXFMV8iDWNiAMEMuamyOLMIIn33IHjNEVK5xi4opGtMew58LZiHObq
	 sN1086iZPv5LylbHK4DNe/BNsiilzcucyYAiJea5mC4/vkUeukjyX+kli439pNXsvuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836793;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FkC1bKKLV5ma1v4rU+O07rdrOfmxDWGBlQXzAtB8g/c=;
	b=kSTljhLAjBputy5Hy0w3VfMhwFWKyLlB3ix3sPrS3+LmLH3chZG1D8FSWftx/mnieCr4
	 cjMNK01biqPthL43m9Bv1s7uf7D8DEPvu0hDvQFBDfpZHPHBHlQ9VGn2FEzQEely4v8sQ
	 oekvU5M0aPUAWyvTV6CJAUuaxvyvxgK34lSZw7E50plKdn5sF7CBs/fXGK+a4Z/UUdF0w
	 ARrGbkems4c/oneENz5PIkyatY4om++DWNT5+fTmPMgGcUXnnV4zLhxXgNWXRaPkoiCXB
	 0bTgVi5iwG5Fp/YA3qOcCcMSFJI5FVK0Ly1pJgZxN5UEk53pSt1tyNBZ9szCQpHd8/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FY2qPrDF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98988606A338
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 07:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FY2qPrDF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836793;
	b=0IBaH0z4qsnoHFAXzLET++oXre3GUZRefPZFWbEUHAeY7EpH7OW/VI6Sq8mwsjX1Z6oF
	 /u+htcaDcfB2F1LsD0WABFcFdnuGVMeuzkWaxZScBDProfNuLUxVsNFAnKuQf0f1nUjpu
	 wmYzSInmYqpbuWEUwXmWIhwhVIzbVMQGlwWndo0X379GE074ai6SIy56li6GPJgGQKOKr
	 mOxgqymNwkNFYozCfdyOpHf/OD1//1RPCfNNQn1ZzTJJTIxuZ9wBsJ8U46K1sb88ctMdK
	 xIbsCWh0elXknnNjWNGA6t2+3QuTT/UiSplyICb4Qb/pvaGORB02JFQSjFLmUNzhRbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FkC1bKKLV5ma1v4rU+O07rdrOfmxDWGBlQXzAtB8g/c=;
	b=z7nE66z5Lz8OzR0bYO93nxAq0RRGrdCn86no8R2oRTkPrE88euQa86ZwO7hAJc16w3PO
	 r3PYf7EDvsQN+HNPgmxlqF6iiDWCA9MNoTvaqlUva0cUkjE3Lcgeqm2mSZEnnIcje9taA
	 qt6BXsecdROYIAzpHPPcIqxlfXdHckbycrX1Cg62XYoCFDUQDjJx+VS+RCAWKOajF+EC1
	 xpd3UhV3Vq7zG578XetTAmSZbDG0mlaQZW+oxh/ATcQtoY0Aj7btiUzw0Xqf3wsIxLOK2
	 Ba0/KUv3ZKnTdrzmdLwq9cYYl3V7D6skdKaInXgFaHZHVXxv+euJ2HMjRBccLUsdVCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF0F41F000DB;
	Mon, 21 Dec 2026 07:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836793;
	bh=FkC1bKKLV5ma1v4rU+O07rdrOfmxDWGBlQXzAtB8g/c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FY2qPrDFbcoVkykb6Sv7riGGsEMLNWrGEbpV9NTnlZwZhZFo4TcIsM/6GsnvkLwEJ
	 3pKkUXprZYfkEU2jye42GJlImIp4XUcJpWkKHN24kSlW6cQbRtDz5UmZ4Ltlv9HhWp
	 qSoz+b91FfsXdfFZfAFvpbRNKU6phomFRfIElS7kTVrmLonumvR/dvP4B/rxjlA3sG
	 +Im/XUwXtdnGA+b5Hjkk4dGu/K7MGgi7aiHCQpj4uDy8BDxxOkNOjLt5mm28oe8Pbi
	 OXAv6nuH03kOUIKnKL7SfrjRFIWaCUPONGYRWHTlwVTmkMqe/RNB6D3k3fVPI1Z+0K
	 qWzz+jrBiwUcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4EE9055FD5;
	Mon, 21 Dec 2026 07:06:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:06:32 +0100
Subject: [PATCH v6 2/3] btrfs: do not fail setattr at the qgroup limit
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
Message-Id: <20261221-btrfs-truncate-qgroup-v6-2-4b9d44211fbe@proton.me>
References: <20261221-btrfs-truncate-qgroup-v6-0-4b9d44211fbe@proton.me>
In-Reply-To: <20261221-btrfs-truncate-qgroup-v6-0-4b9d44211fbe@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5609;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=MReCRySoOaGIQckLt7j4KYHsQFJjaZtCY0ywdRgfOz8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN89/UL00s8roSz1YozG/Gfd1JXCmJ1eHAwx2hBzYs0
 P/JunFHRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACay7CEjQ8N0fjataM7mlQp/
 xbtNDv3vW7lp223emZx8XDtCGVbqsjEyHLs2RZXtadk3kZddjQv4k3VzEtpCLL/M7VUSKYhb/1u
 FEQA=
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
index 36c2e404639..07c331b747a 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -401,7 +401,7 @@ static inline void btrfs_cleanup_ordered_extents(struct btrfs_inode *inode,
 	return btrfs_mark_ordered_io_finished(inode, offset, bytes, false);
 }
 
-static int btrfs_dirty_inode(struct btrfs_inode *inode);
+static int btrfs_dirty_inode(struct btrfs_inode *inode, bool global_rsv);
 
 static int btrfs_init_inode_security(struct btrfs_trans_handle *trans,
 				     struct btrfs_new_inode_args *args)
@@ -5507,6 +5507,9 @@ static int btrfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *inode = d_inode(dentry);
 	struct btrfs_root *root = BTRFS_I(inode)->root;
+	umode_t old_mode = inode->i_mode;
+	bool update_acl = attr->ia_valid & ATTR_MODE;
+	bool truncated = false;
 	int ret;
 
 	if (btrfs_root_readonly(root))
@@ -5520,14 +5523,30 @@ static int btrfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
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
 
@@ -6464,7 +6483,7 @@ static int btrfs_real_readdir(struct file *file, struct dir_context *ctx)
  * FIXME, needs more benchmarking...there are no reasons other than performance
  * to keep or drop this code.
  */
-static int btrfs_dirty_inode(struct btrfs_inode *inode)
+static int btrfs_dirty_inode(struct btrfs_inode *inode, bool global_rsv)
 {
 	struct btrfs_root *root = inode->root;
 	struct btrfs_fs_info *fs_info = root->fs_info;
@@ -6480,9 +6499,16 @@ static int btrfs_dirty_inode(struct btrfs_inode *inode)
 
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
 
@@ -6513,7 +6539,7 @@ static int btrfs_update_time(struct inode *inode, enum fs_update_time type,
 	dirty = inode_update_time(inode, type, flags);
 	if (dirty <= 0)
 		return dirty;
-	return btrfs_dirty_inode(BTRFS_I(inode));
+	return btrfs_dirty_inode(BTRFS_I(inode), false);
 }
 
 /*

-- 
2.56.1


