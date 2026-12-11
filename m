Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998974;
	b=lglJglOYo1DztT55OnevflPrZKeL/QetvfZOfxCGyLAqrt1MKT+55BLeSVPudfmArcI2
	 lPQIWRBXshuV/sSrUOKkRgM/Vb618y2i1uDpbM0soyJ6lXX4JHeTliDh6y/NNQ5DPgMIm
	 fWospzfayUqzFZZ5I6lysZSTMKhsaFE5SPGE6wa232UTJl6uTcakPA6WYMv23danvkD1x
	 tzFoG+usV2+g5PCLSD0+RgVY79SOuOC1SnJvX3P5b4SEeTMRFeeapCQHr7mBaLXADzU+Y
	 JhnG67qNKBIwptuclPgBSFnzahe3PjKYHddAqRjEuHxGC5thvvtsvybbDBnBpJklGnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998974;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Rec01QEaS8EXyx9VVaPf5r16bShwmcPHdr29iyNbJUA=;
	b=uwEm0dTEmkpXGHznQv66wh6LPjy7mwt94NozAo6e5zQ89ykM4WwAjEoFPHbt0RjBrfpB
	 7GSWeohJdo8gtNkAGxzKB08lvS62iyucPD7WXos9JDdch7Iu3jsCfCOtlqedUhV3fe4Kx
	 VyIdhBeD6lX2o1dmAYLQnM6ug0wefznxQdRl9lEXbPIefY65Nc597beZgh97sjne2HDaa
	 rJeLsPkUM1ZFok+VyC9D24/dd9h4ZRegvAcShHyIv21938gbjBsyb0TJsz4pV4rUCbUN3
	 0hts/gZY21yKwMCSV3T8yE+kyBtTcurtAJ2Sd/u7mooxSppzUdFG63AgTqDvCDE6pDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+nIshfb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC91606A31A;
	Fri, 11 Dec 2026 14:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+nIshfb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F411F00A04;
	Fri, 11 Dec 2026 14:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998974;
	bh=Rec01QEaS8EXyx9VVaPf5r16bShwmcPHdr29iyNbJUA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N+nIshfbTxZ0P3PUxYxPHVhpl1PDjjUpc/Jv1B8N9emx7fN+ayqLgWV3bL3Ps/bh9
	 7s6JTISgqyJFYMFZmVVJLdWakg28jd9kHzkF5ewx2X8UQy2RTzNjlw2ca2K9UWisUP
	 ylZ0ON15Tp+U9Ju0eoFMa7GGZuEBAXs16H5b2Vgq+43nk0vwp3PF/kj/7yZYVzMHaF
	 zkzuA2PurPCTkx/TVmA0on/kJuON5jHuuplEB5xdiZYgKn6P73G/lMkgm2bUnaFodn
	 4Dh/wqq7rHb3263I6jJyCWn1FTuszca8PZHwPz+0Lu0jEpjlydwaxhqt2iZ3/HQiup
	 j8/p9zu47Jo9Q==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 11 Dec 2026 15:22:17 +0100
Subject: [PATCH 1/5] btrfs: refuse lookups in a deleted subvolume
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-work-mount-trap-invalidate-v1-1-09daaefa03f1@kernel.org>
References: <20261211-work-mount-trap-invalidate-v1-0-09daaefa03f1@kernel.org>
In-Reply-To: <20261211-work-mount-trap-invalidate-v1-0-09daaefa03f1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2575; i=brauner@kernel.org;
 h=from:subject:message-id; bh=hISdr3wtFf8Ulr5rCjsPZmKl3j0h6fPTmbsKobrcjPo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrHAcwrXdzV3y/Kb07AC/0tJJd5QCsjbKWNSYuX
 EIAerhpJW2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxwHMAAKCRCOsFbVPuyx
 LXTUD/42Bv6gCGqSMZNcSKqpKb6p+zQb7VJaCHAGdLFdcs67dHcry0oeLUThYaSkNTBeTeh+qS6
 QhgtM2/3EcMmvNa7DxiOvyrM/7MZ7xN7hnzAtyiEum9Nf0AYIWrc9pjXHu0gASPoYh+I+1XGNzr
 fR+SdLMuM2uP4Ahb72NfLMCbmjniyG8LRCF/7of49Jvf5CDrpOISE1bwYx41+TR+LRhUb+wjKgI
 CVApgpIugrOj3epJY8XoBkVXJkqVo8verqm3Pj2Yg2kPsaAHvUk7jZrHMZM2AZLvJi+uK+MQ6kk
 5N6XwL7hWoZQoIYv5YrJbYXQS2qUnFv+r6SL39Xt0eVcCm4GWWT+Xhu7pgM8Pzqr8LeC97dkJH+
 gPR2j3/zsOLoLCNV/XLbmnMATW4QHCMuMgfI+n93sb2m/fGBL6GlsZ2iFThu4n5NTQAN5FRkkfU
 HvMBi+P6JzOaRlFyThdQIKKasaoi2R0OfptGoqeS53gFda/VzDBEcEYQoE8A6Oa66FxY5rApb86
 /a4+0JAkPqqyovexVavipe8Fq7fx6o6nV/ITkLoF6AMfeLX95Hz04xGy6MFkjOu3NbHwn3fWgPY
 mVp4LvMnBp5DSiGQMuP+OHlKu9xycR2mN4aqJpR3MUX7avqEmm+YKPZrDRA00MhjaI4ZwYZBmup
 fqDSFDlqwFSanQA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

btrfs_delete_subvolume() sets the reference count of the root to zero,
marks the root directory of the subvolume S_DEAD and calls
d_invalidate() on it. That gets rid of everything that is mounted on or
below it in every mount namespace. But the subvolume isn't gone. It is
only dropped once the last inode goes away and a task that has its
current working directory or an open file below the root keeps it
around. Such a task can simply look up a name that had something
mounted on top of it again and btrfs_lookup_dentry() hands out what the
mount covered.

Deleting a subvolume requires CAP_SYS_ADMIN in the initial user
namespace or user_subvol_rm_allowed. So this is mostly an administrator
deleting the snapshot of a container that is still running. Chris
reproduced it both from the host and with user_subvol_rm_allowed from
the container itself.

So refuse lookups in a root whose reference count is zero.
We already do the same for file handles in btrfs_get_dentry(). Do it in
btrfs_lookup() and fail with ENOENT without a negative dentry, just like
a lookup in the S_DEAD root of the subvolume does. The names are still
on disk and a negative dentry would make them look free: rename() over
such a name triggers the WARN_ON() in btrfs_rename() and link() leaves a
second index entry behind.

Fixes: 76dda93c6ae2 ("Btrfs: add snapshot/subvolume destroy ioctl")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/btrfs/inode.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index abaa33471456..677554b7b03b 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -6095,8 +6095,18 @@ static int btrfs_dentry_delete(const struct dentry *dentry)
 static struct dentry *btrfs_lookup(struct inode *dir, struct dentry *dentry,
 				   unsigned int flags)
 {
-	struct inode *inode = btrfs_lookup_dentry(dir, dentry);
+	struct inode *inode;
+
+	/*
+	 * The subvolume is deleted and d_invalidate() has detached the mounts
+	 * on the names below it. Don't hand out what those mounts covered, and
+	 * don't make a name that is still on disk look free with a negative
+	 * dentry either. Fail like a lookup in the dead root of the subvolume.
+	 */
+	if (btrfs_root_refs(&BTRFS_I(dir)->root->root_item) == 0)
+		return ERR_PTR(-ENOENT);
 
+	inode = btrfs_lookup_dentry(dir, dentry);
 	if (inode == ERR_PTR(-ENOENT))
 		inode = NULL;
 	return d_splice_alias(inode, dentry);

-- 
2.53.0

