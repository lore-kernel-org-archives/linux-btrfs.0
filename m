Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798753769;
	b=i5peWO4hqrY7ZlDaAS49EN13WklJIHCJn81IT8Oeq6YYOEIRMiyC/vSR0OXLB/IeAigL
	 vNipCxB6Lda7p6NYrxMHgeLzHU5FEy9MZTREEyDU/Barfm1txU8L2+KEZuR5Y9Ol5EPzd
	 OBpIZabmvGfw2tOE+7LOqtSeTfsJHPAqR2B48/O3tXZb4k+rJLUeizIo2us/2Q0ti8Gaz
	 2hLt/LSs0dHmKyq4jdXQC3XuTlmilGnxM9aF3aUomjkPRFPk80kZNQ+S3MYRtja9UH+x7
	 rMCSrTwRUMTQkQv03LTsf4amjKms03nTeP8DuKP3tkZiYMC5INQpGo05mZ8IlKekWQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+yOJQ6o85ZWme5hiEV/gB5GQ6rbHcC/PtwwPmzPgClU=;
	b=LrwSZJ0j0Zlm15PFcZw6gqtggz7yM/7rm0qNRBrSyOOdbt3x7WQpi08xGPTMSRtJNvoE
	 BKjgGloBLp8R8UkWJS13KAloaQYYc1yLtWlDyXvZ6aTGZBH+Ex6zko1JFwyCVDpFXNgB7
	 WBWRwE0LIZCeWftqG+VhwyMHitSMXf7ObYN3cdyC7GqfnAcLVKPQ8nnQP+YeIOGZuXFCV
	 j6QMCNbZMlGt/XIAIcM83id+97XAgrdjA3C0iwgBZsTTrcQaQOd+2WVb47mRgseG019k3
	 dEuSXgXta+Ew9NsnJYfhjzk7ODdPcwo3BTmJyfT8Yu4IVCg30CzKEstRSUTagptOBCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uq++nIuU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBC4606A68C;
	Thu, 31 Dec 2026 21:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uq++nIuU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798753768;
	b=AaCDELxcgpxf8GeLhHO2poYKFayzcrY4vA24p4KraeqyOK9BS4vGK2saO8matrAFcuwe
	 DVep/DcgHu9TBtkek1Q9u+mbXFavbnRDQ9uck0BaV9toykN+4qLljiVaufoi1dXmZrZ7n
	 desTR+rQ+zsOb3P1P81eVTCZ+x3Ycd4Z4Mt5ZJJhXdkoY16ZaNVMLYIcC6KTrGMuC/Akm
	 xtjBfb9Mx4DhRMUr0hM+pSvfCaWFVjpdRWd1KY0C7X1X1hSJnpzYg+fMsF017ucllwhm2
	 Kv1DrF5mGP83AmVPSwLa5TLs2/ZKfEL1s3G/rRLJNiJrq8NDG+R82Jvincmitn7kDCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798753768;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+yOJQ6o85ZWme5hiEV/gB5GQ6rbHcC/PtwwPmzPgClU=;
	b=S77zs0y1gle6TMGugOT4dSiBX+01zykLsPvRvsl5nl5awGHUwgfwFL0e6ZiyYtSduz2h
	 FFiiPg6mPmEKc5SF2vAi2/7J116/aJwYPAa1Mlv3j775+50RkqoczPlUYLL/yTwbUCYtD
	 oBEj8Xtpvpe96P9AeoIiz7TVJRH1uJzY5KvKQbDVrNsRnpU9B0UcppsFcuKYo+wEAeJRy
	 PHFOPFsI8mZrQbiOYTUTeRcu+pfNubblCQDEczBOLdJrrPunhxnWhHqnZXnvM7YrSaKUZ
	 eOyDAtlwpyHivOvtowZH0MtJ+ZtCmNKt1hVsB74NpfK0XjAyfCln9j/Ddj2zJ466qfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B9E6B1F000CA;
	Thu, 31 Dec 2026 21:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798753768;
	bh=+yOJQ6o85ZWme5hiEV/gB5GQ6rbHcC/PtwwPmzPgClU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Uq++nIuU+5jTPmFNUbYK1NiU1IFsNlulnF1zcQno5Ea7VvjVYZ4BwMd7l3JjfnfCT
	 aFT1oufXrjq5JBybBHZTdZG2E2F7lK/epS+F/4vlKbGvt8hCoilSqNYk/2tGQbPJEg
	 +g9UIr8Pqtlf6tdb1/XrNIix5oLSLTRTc4S9in5L9yb2xvx0ZhkkLaLwZf4rTmyFPT
	 +8EvtsnFbOB7s4EMlLx+KjMiqNrZUlTeiNzfb3L4sKg80g98Suq0tewIc6a2HiNBH/
	 60Cyngq67M98xIFqOz1rZtFNwBfFre1kAuCrI5QF+Nz7AluV/IyzgZF+3QnvbiYld2
	 +Ty0lzL4SpiJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4AAA154EF9;
	Thu, 31 Dec 2026 21:49:27 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 22:49:25 +0100
Subject: [PATCH v9 2/5] btrfs: do not fail setattr at the qgroup limit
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
Message-Id: <20261231-btrfs-truncate-qgroup-v9-2-24654387af75@proton.me>
References: <20261231-btrfs-truncate-qgroup-v9-0-24654387af75@proton.me>
In-Reply-To: <20261231-btrfs-truncate-qgroup-v9-0-24654387af75@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5645;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=om6kYfn0mWSbAFL3JzTl/NFnpaZpaA5uDYNlzn66mjU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyzs49jn63hqT2w6mV2wQyrOWY+nz1vMK+L23Z96sFn5
 rq+X/d+6yhlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEWjcz/E+8+2d7lcqjmPdX
 HxhmvJ1dbHRHxYJ/wuajN0KEY+4qztZlZJg3q/O8yANjNvXY/kViXK7diRdt1ghbOAku1ooOfbZ
 DmgEA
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

Cc: stable@vger.kernel.org # 5.11+
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/inode.c | 40 +++++++++++++++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 3fca15284b3..71ec6f832b2 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -401,7 +401,7 @@ static inline void btrfs_cleanup_ordered_extents(struct btrfs_inode *inode,
 	return btrfs_mark_ordered_io_finished(inode, offset, bytes, false);
 }
 
-static int btrfs_dirty_inode(struct btrfs_inode *inode);
+static int btrfs_dirty_inode(struct btrfs_inode *inode, bool global_rsv);
 
 static int btrfs_init_inode_security(struct btrfs_trans_handle *trans,
 				     struct btrfs_new_inode_args *args)
@@ -5485,6 +5485,9 @@ static int btrfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *inode = d_inode(dentry);
 	struct btrfs_root *root = BTRFS_I(inode)->root;
+	umode_t old_mode = inode->i_mode;
+	bool update_acl = attr->ia_valid & ATTR_MODE;
+	bool truncated = false;
 	int ret;
 
 	if (btrfs_root_readonly(root))
@@ -5498,14 +5501,30 @@ static int btrfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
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
 
@@ -6442,7 +6461,7 @@ static int btrfs_real_readdir(struct file *file, struct dir_context *ctx)
  * FIXME, needs more benchmarking...there are no reasons other than performance
  * to keep or drop this code.
  */
-static int btrfs_dirty_inode(struct btrfs_inode *inode)
+static int btrfs_dirty_inode(struct btrfs_inode *inode, bool global_rsv)
 {
 	struct btrfs_root *root = inode->root;
 	struct btrfs_fs_info *fs_info = root->fs_info;
@@ -6458,9 +6477,16 @@ static int btrfs_dirty_inode(struct btrfs_inode *inode)
 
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
 
@@ -6491,7 +6517,7 @@ static int btrfs_update_time(struct inode *inode, enum fs_update_time type,
 	dirty = inode_update_time(inode, type, flags);
 	if (dirty <= 0)
 		return dirty;
-	return btrfs_dirty_inode(BTRFS_I(inode));
+	return btrfs_dirty_inode(BTRFS_I(inode), false);
 }
 
 /*

-- 
2.98.0


