Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598820;
	b=4yb0fbM8ts1AirCSYDWv48pQo8NeHDq4QkRRkc+MS2UZSdzmSLbid7NKjacpH6YZ2iwW
	 Gx+Z2eaw26xwu2Y2L0w5m+OSdUsK0X0BX1TJVkLW1QAvgR1LDmU5Qs3mh65TbTI+sY7AK
	 LRm3Fh/pGLxCehWrv9XZFHl5/+2tLkp8aENgbKKvfPPkhF4hRPQQa8jyTmhp4nL8d6h8R
	 OkbD3ywMnjM3YuUrg2NBqRjJvrYRXJBu9Kz01nrgwnh/aJ2q8a5VwEMVsodH+0lpiBDav
	 dLELJ+jLhwW2+mQQarBscpU5JXhcooVTbBFio8QmVrQwAYian5/NapjDh3aqhSKV7oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598820;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3G6GeGwqsef0Zewyapd5jeyUS0qXhXGxQ60t1lRrWDo=;
	b=TSvGUlu3QTj28pY12jd+qS1Aafk6Y2VW7haMEl0HmGJPlEEYtHm2Exw1mY++Be9nb6Nt
	 D+Apl0lDI8mmpAd5elGSJ582PsNGZkEK5vkkkFPf6CBmT1nYo2OqJWvTefhWE9w1TpIB9
	 vaSkmiU4WGA4Jh/gEqAgLOc1tIltj81pp30U3QndAoqwDBnpomV7x6fS7jdkXMVR7zuBE
	 /3W8UJDbw3Skgp78FD7xTcD50LAByOyKlf+JU0HRVRvaO6ebVOKZSo9ZH9gk29ZSaxi4v
	 wmnna7P+EW2MpcuOUImm61YOKkAUeRoX3lYaeJ8EZ/UyDb+WbwathAr+TH5lonK3ALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgUJ6FxC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08723606A697;
	Fri, 18 Dec 2026 13:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgUJ6FxC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D0B81F000DB;
	Fri, 18 Dec 2026 13:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598819;
	bh=3G6GeGwqsef0Zewyapd5jeyUS0qXhXGxQ60t1lRrWDo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PgUJ6FxCZgZM/Vkgvcl3xucS4STLBVZJIhfuPHocHRr1E5loRttGBAZBrs1yxiVvF
	 FRmpri3i/E1k2xI+TcUjCTWqPQhDU0oJIc0RXBDO0XvH20RWoJtfUCa7o1QxTTGHIh
	 O8yxT5dlHnuNieN9COMB/Kys1/e+P9z8REosdnInKdBMceCZZnRq0cHr4Yel4xSJiU
	 6nZMSYSz/RZmyt3Z5XCBAT5ryoXxsPKu4wRbET9po2pOK1uEhwkopOuYS2Y1mwDl08
	 tGKIuIK/VdHFlRmB8SPuxNcS6n7EmCjsVDH/m2O0w3e69yFhS+fn67HdVc4HU2UDSH
	 VMYYFeukxbLcQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 13:59:52 +0100
Subject: [PATCH v2 1/5] btrfs: refuse lookups in a deleted subvolume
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
Message-Id: <20261218-work-mount-trap-invalidate-v2-1-39cc891d60eb@kernel.org>
References: <20261218-work-mount-trap-invalidate-v2-0-39cc891d60eb@kernel.org>
In-Reply-To: <20261218-work-mount-trap-invalidate-v2-0-39cc891d60eb@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2609; i=brauner@kernel.org;
 h=from:subject:message-id; bh=e78P8nxwC6GCK2z4VxnP5Hs55CZGaq6vJUUXLs01nb0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJS5V1e+seQ9pXLEdJtEDZQnQjvuvF8mK3EsTx
 qpjOvbAATyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayUuVQAKCRCOsFbVPuyx
 LWfXD/94QIG417pty9/baDefsddqVDwLJ6qBRiagbCefVtMT2Ru+e5jkcf8GMU2elK9ZQpVTIpB
 0ti2wa1rRijYyXeoOlvU+rl93YyR08DhauuTuLWUBvcWvKEpPvhkEB0ziIDjtWgR3YMDhXndmkN
 bkIIJCWXaOblL5sQfBBCrCkU2p3KNqNsh+Eae3ck2j0GFeEUOg8Yzu021K8MGfD/V/HPYIdkUY7
 2TuiWbF+epZ9p20qwAw/+9GfvMP/CEJNE8BS1HpYaBjYywNAkI56f8OzqeOnFkyf5fkHeGWGv+9
 PCyXTxzcyVLDLB1uEX0Fp2DYubpkfsGrZz6apOd8RFwteNFlKwafsN7DNWdVPJZR3D07MElus9/
 OMUI5626WPZyXg+68wlXdGuCMrFxlPJLqTN8qEdZZqnoYLt+G267G8q8UVlvlOq2cOYahRICkJa
 AiDarmdIaAqc2fnt8RXfpviaBe64BgTIjfAx77nSkzzFoyOMFXxAW4cjcCZka1fWcmh4jFJBEPN
 TW1RSEsrSeMBIM5FEE3E21bin8zwRFw5SvoyEc/lBpxo/4EKgpSSm0S28wD6rQZ8Gj5pmRIPjyt
 xLhtv+OmHyueigluMharIumG08BteZxzmESfSy9T4h94p6nkzOBZbYwUoYZHeECN3OyOwySMSev
 qw9UlsUHGTrHL+A==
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

Deleting a subvolume that isn't empty requires CAP_SYS_ADMIN in the
initial user namespace or user_subvol_rm_allowed. So this is mostly an
administrator deleting the snapshot of a container that is still
running. Chris reproduced it both from the host and with
user_subvol_rm_allowed from the container itself.

So refuse lookups in a root whose reference count is zero.
We already do the same for file handles in btrfs_get_dentry(). Do it in
btrfs_lookup() and fail with ENOENT without a negative dentry, just like
a lookup in the S_DEAD root of the subvolume does. The names are still
on disk and a negative dentry would make them look free: rename() over
such a name triggers the WARN_ON() in btrfs_rename() and link() leaves a
second index entry behind.

Fixes: 8ed936b5671b ("vfs: Lazily remove mounts on unlinked files and directories.")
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

