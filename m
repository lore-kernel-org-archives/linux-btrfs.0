Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751974;
	b=gdTdyYtXay4koLQE2cLUOzGY+Sud1TGzp+dk4Yepufi1zVHbXBMAIcTMIp0sJp51Sqz8
	 oQ6jIrqTGZ4gqjbHQ4CZcQt9xcoD/vaEXagNBOjC2Ib84k+JP+sBsg/nl0U96lYSqXH7W
	 f4rXOG2zbVkuS2KFeXM53ReOIJPUXL56WglZOTDK580163bQt/3Bd0kvHdEU1Y+uqSuw4
	 7qVYnyzeVUxdxPf6pS6X4UkvGso78gt6wwFUD3jmdSewElHZkUHEq/YFnR+9GeUdQgpW2
	 X2Sz1cpXKVunQQaxgjXwIxn+S0/gjAvBwmnUCVtxZXNeGREY1/XP1TE16BzZls8R2bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=98AOFFpHZyiH8PKTBtOdCmcYZY5/r6ekY+GrpdENE7o=;
	b=pVl9vlNN3gFtfv3w0yPGA0xzbh2pP4D3NlJzD3fUpJ1ncd+ex8mFsDMG5wHTfOrGW0zC
	 tr3CGc8RVoF4Xiov1hT4DFM7Wzn5hx5XPHnt7mhns56+/GTWKt7/WaBRsKweHoyHAYdd6
	 cvwNwZttLSi7Xs32QIyZFcfWcEOw3BHvAItV1AeIngS1OyeZxyp2GbZem6UD1UypzVKR8
	 ez/VF3cMVpLl1sZxx256h3/jr+bEj5AY1eixchakthu9GyLD0R+ma7AXBsBaiQwq7MSNv
	 jva/O8iohJYojVDOgFySEbj4YJpVueDMz1S+ZRxRZ+O0pWw1ZCSiZdDJEFlZRGh7hbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcmEZVS6;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66ECE60A2614
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66ECE60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcmEZVS6
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so794415e9.0
        for <linux-btrfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751972; x=1797356772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=98AOFFpHZyiH8PKTBtOdCmcYZY5/r6ekY+GrpdENE7o=;
        b=BcmEZVS6XBpJur5J2RMlD8UawRYkD1wh5ULYNQKCC7YMOGQEN/qk4yVgODs6P9QhQy
         gA+kJBHwfk6meyfjfv7U59pi+nrl+nLNZ+6sLCVKfD2sONqKws8+E7ZUgTWg22GTKZQ6
         jnSTyE8wtvKeJpkzpa8KtdoBem/fDTqnNAejKMk3O7boDRTuevYGw8nZG5XZfJ4iSni4
         pY9Wb+8iF3M1Ael5oakRgq/fZdeAAN3pTfwB9DrXkY1VTb3KmlWaCwLDg6VJmx/CGMfg
         lHZqurKSccFvRVIY2TeTtThVPdqJtudR0IFJQKtYHb7kveRaW0rRvjuC058A22LRJFWK
         R4vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751972; x=1797356772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=98AOFFpHZyiH8PKTBtOdCmcYZY5/r6ekY+GrpdENE7o=;
        b=WrU5XSEo9pHh7ExE2GjVaF+FTf3utanCP7r3i195upZk1HaE7RDPQf7b+axNoGjiet
         lVBvRUAKO2i/8Rc0tm8OEqgpBwty//b17HiR8uk5yXmeT9PoT19kZ4/QBypLbV+Th1Lu
         syb1Ft7zZYm+lBbbsTdPefGzZBurn21bOq0P8vFjUjx5DS48DrDc2pAOcZxXk9KaDkxP
         2ILyLH7uE94HMC5H4eNUbrYzhOIx4DkjkwmVP8LKn7KwVrEWDnvr1RHqAv4kdasYZTSN
         0FZYxPoo4tuLJxg5m0UC+GE1FNPAL/cnpVf2Z3GSezdk3KBAiS2ECqLAShCsUWjpDke6
         SR8Q==
X-Forwarded-Encrypted: i=1; AL+hErGQG+EqnvkTYBrFU9IjmsC6BKYUnSBMtEu2VPevH+Nz9bgCf/c/PMgskJXfPgtZIpTv2dTofzwhlPjblQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z979+yePNcbPAObm4uRNlr/0JBLMb8Kz5j2FzNdI7uHRYlOenAy
	StyoPz61S7ifYqZei8fz9/OUUILfC2oCWlEqHTQP5LKcfd/Y6HR2lD9veNNakSq9JEU=
X-Gm-Gg: AZFdTZdlBmQ8zf/UfrtI7sT/qXz+WjKw+ssYFhqhm0BJJkJkZCrNp/F/648I6sP5Qip
	Cxp+CY8rQP0Um0B5j55hANV5B8/u3lw1Mj+jDkbU+Z+kJC1HCfMj9dMN/jw7TWUCJZULVk87FJu
	KzPekC4lgqOm0X22Zv6aEjFUNJi7cDiDDmNu/H8m/2RqvwjLDp/dvyewFanyeHMbn6UEtGJWYZf
	oLYtBEneB96F/AAGxy+E2c6Y2fJ5R2I1u2Xn+EgaE9DBvEeZ6RyQKh0bCmX85ttGz03UA5j2q6w
	0xxf5JTAgBqxbtRxwl6uP0+Ss3JAcQmfc3ihuLrIpyjMvdqrNpjJ/dEgchK74gn/2W0fjLuV0bu
	t7Uk7ajl4YFy+HWRHTqsR2F4ljNVFrQGP6KD53r0zjAynwaejp/SsHjgCICz2K/9VTOvo9PxDkT
	e67KbwghqQ8wTolah4gYg/PIups0/yxP5FRV9k4VgTgFqlNh/gTO/PDgO1nmBDIyZBVQ+eoVVh3
	Dhuf5EymQfdOugoWlXAwlD5zw2JgqrSnmgeSQqm2AVfJ3LUR7NB6ju2jBpFwme/7v16T6PXq60P
	Nj1Jq+9BqTY+6glYYv7vRHXM
X-Received: by 2002:a05:600c:5253:b0:4bb:5e8a:7c9c with SMTP id 5b1f17b1804b1-4bc06c688d3mr80647185e9.7.1796751971712;
        Tue, 08 Dec 2026 09:46:11 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:11 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v7 02/12] fs: rename FS_XFLAGS_MASK and shorten other internal macro names
Date: Tue,  8 Dec 2026 18:45:47 +0100
Message-ID: <20261208174557.468649-3-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Rename FS_XFLAGS_MASK to FSX_FSXATTR_MASK and make the internal xflags
collection macros' names shorter so the code that uses them can be
cleaner and more readable.

Add an explanatory comment for FS_COMMON_FL/FSX_COMMON, FSX_RDONLY_MASK
and FSX_FSXATTR_MASK, so it's clearer which xflags they include.

Also add FSX_EXTSIZE_MASK to avoid long lines caused only by OR'ing
FS_XFLAG_EXTSIZE and FS_XFLAG_EXTSZINHERIT.

Don't touch the names of the actual xflags macros as those are exposed
to userspace so they can't be easily changed.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- remove ",overlayfs" from title.

 fs/file_attr.c           | 16 ++++++++--------
 fs/overlayfs/copy_up.c   |  2 +-
 fs/overlayfs/inode.c     |  2 +-
 include/linux/fileattr.h | 34 +++++++++++++++++++++++-----------
 4 files changed, 33 insertions(+), 21 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 0f2975c9b7bc..cc1621d3b710 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -102,7 +102,7 @@ EXPORT_SYMBOL(vfs_fileattr_get);
 static void fileattr_to_file_attr(const struct file_kattr *fa,
 				  struct file_attr *fattr)
 {
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	memset(fattr, 0, sizeof(struct file_attr));
 	fattr->fa_xflags = fa->fsx_xflags & mask;
@@ -122,7 +122,7 @@ static void fileattr_to_file_attr(const struct file_kattr *fa,
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa)
 {
 	struct fsxattr xfa;
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	memset(&xfa, 0, sizeof(xfa));
 	xfa.fsx_xflags = fa->fsx_xflags & mask;
@@ -141,12 +141,12 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
 static int file_attr_to_fileattr(const struct file_attr *fattr,
 				 struct file_kattr *fa)
 {
-	__u64 mask = FS_XFLAGS_MASK;
+	__u64 mask = FSX_FSXATTR_MASK;
 
 	if (fattr->fa_xflags & ~mask)
 		return -EINVAL;
 
-	fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MASK);
+	fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
 	fa->fsx_extsize = fattr->fa_extsize;
 	fa->fsx_projid = fattr->fa_projid;
 	fa->fsx_cowextsize = fattr->fa_cowextsize;
@@ -158,7 +158,7 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 				  struct fsxattr __user *ufa)
 {
 	struct fsxattr xfa;
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	if (copy_from_user(&xfa, ufa, sizeof(xfa)))
 		return -EFAULT;
@@ -166,7 +166,7 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	if (xfa.fsx_xflags & ~mask)
 		return -EOPNOTSUPP;
 
-	fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FS_XFLAG_RDONLY_MASK);
+	fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FSX_RDONLY_MASK);
 	fa->fsx_extsize = xfa.fsx_extsize;
 	fa->fsx_nextents = xfa.fsx_nextents;
 	fa->fsx_projid = xfa.fsx_projid;
@@ -247,7 +247,7 @@ static int fileattr_set_prepare(struct inode *inode,
 
 	/* Extent size hints of zero turn off the flags. */
 	if (fa->fsx_extsize == 0)
-		fa->fsx_xflags &= ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT);
+		fa->fsx_xflags &= ~FSX_EXTSIZE_MASK;
 	if (fa->fsx_cowextsize == 0)
 		fa->fsx_xflags &= ~FS_XFLAG_COWEXTSIZE;
 
@@ -290,7 +290,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	/* initialize missing bits from old_ma */
 	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
 		fa->fsx_extsize = old_ma.fsx_extsize;
 		fa->fsx_nextents = old_ma.fsx_nextents;
 		fa->fsx_projid = old_ma.fsx_projid;
diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index c147ad155b79..20f369863faf 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -220,7 +220,7 @@ static int ovl_copy_fileattr(struct inode *inode, const struct path *old,
 	newfa.flags &= ~OVL_COPY_FS_FLAGS_MASK;
 	newfa.flags |= (oldfa.flags & OVL_COPY_FS_FLAGS_MASK);
 
-	BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
+	BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FSX_COMMON);
 	newfa.fsx_xflags &= ~OVL_COPY_FSX_FLAGS_MASK;
 	newfa.fsx_xflags |= (oldfa.fsx_xflags & OVL_COPY_FSX_FLAGS_MASK);
 
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0ae..92df4f5c071e 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -709,7 +709,7 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
 static void ovl_fileattr_prot_flags(struct inode *inode, struct file_kattr *fa)
 {
 	BUILD_BUG_ON(OVL_PROT_FS_FLAGS_MASK & ~FS_COMMON_FL);
-	BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
+	BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FSX_COMMON);
 
 	if (inode->i_flags & S_APPEND) {
 		fa->flags |= FS_APPEND_FL;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 09e32b84e02a..79371aa93a61 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -3,37 +3,49 @@
 #ifndef _LINUX_FILEATTR_H
 #define _LINUX_FILEATTR_H
 
-/* Flags shared betwen flags/xflags */
+/*
+ * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
+ * flavor. They must NOT include flags that are read-write via one API flavor
+ * and read-only in another (e.g. CASEFOLD).
+ */
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
 	 FS_PROJINHERIT_FL | FS_VERITY_FL)
 
-#define FS_XFLAG_COMMON \
+#define FSX_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
 	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
 
-/* Read-only inode flags */
-#define FS_XFLAG_RDONLY_MASK \
+/*
+ * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
+ * The respective flags may still be read-write via FS_IOC_SETFLAGS.
+ */
+#define FSX_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
 	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
 
 /* Flags to indicate valid value of fsx_ fields */
-#define FS_XFLAG_VALUES_MASK \
+#define FSX_VALUES_MASK \
 	(FS_XFLAG_EXTSIZE | FS_XFLAG_COWEXTSIZE)
 
 /* Flags for directories */
-#define FS_XFLAG_DIRONLY_MASK \
+#define FSX_DIRONLY_MASK \
 	(FS_XFLAG_RTINHERIT | FS_XFLAG_NOSYMLINKS | FS_XFLAG_EXTSZINHERIT)
 
 /* Misc settable flags */
-#define FS_XFLAG_MISC_MASK \
+#define FSX_MISC_MASK \
 	(FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
 
-#define FS_XFLAGS_MASK \
-	(FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK | \
-	 FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
+/* Flags for fa/fsx_extsize value fields */
+#define FSX_EXTSIZE_MASK \
+	(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)
+
+/* Flags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
+#define FSX_FSXATTR_MASK \
+	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
+	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
@@ -69,7 +81,7 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
 static inline bool fileattr_has_fsx(const struct file_kattr *fa)
 {
 	return fa->fsx_valid &&
-		((fa->fsx_xflags & ~FS_XFLAG_COMMON) || fa->fsx_extsize != 0 ||
+		((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize != 0 ||
 		 fa->fsx_projid != 0 ||	fa->fsx_cowextsize != 0);
 }
 
-- 
2.56.1.dirty

