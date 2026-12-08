Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751972;
	b=ZuYOF4OhlvJ6NfVwHN8wnoFkZ1GhiwfmFLy1Im1RdLhUbHLJy8x9OV8/S/EoGXUXo3Hb
	 JWtH54YUUguX+ilXHQKyDthLPfx9u4E2cLihjzxbhAYxLKuFw+NE3K1JNnPR+EDTnj8l2
	 TpNvpnsPgBtUXg8DeB40mgO1QMYkuOKO1SsDYaYTjJJM/ovdgpibsp5ATr40OnfxvN6Zz
	 4NNBDo5J/rB+RAfC9lgqCWi+6bn8D1HJg39Ea6xthHj0iJQZFQcLiSx9aipajU4Yr6LLr
	 ylUpa9KRte+0okv8nXiR+RNc2UdHqLAVyM9pc931NuH5n48lPvWwul084eh2is7AjqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=MmFIkp1bsT7h+cYh0mqNtIVeA2MyQZBkilCmsiSBOcEWzZ3hKdPAg3szdCTShhvZppzZ
	 tnzlux3RW7imDXdSfR+urGZ7klVt8QmIVA/RA67+fPlIw3XcP1XPNAmlWdFmmoXx6JqGg
	 J5Gge8YSzIkl4/21wQx1e+d/9LFVTb3hFP5y7GmrCwCjvVbYoCGci9GokyWEaJdC7Yw4F
	 fBlMYd4CVnO6KBS9TaSIs64kLZIyfq8MY1Iebq4f/xtAr14p5zP/OgSpNgW0PmND4ahY/
	 MtVQKZmNBDyj35AyNSUnHKpLyZKFC/x4sG1GDM4hGuTkMJsOXexvd79H2YRTueB9UzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DDA606A697
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2DDA606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49412eb1474so62523f8f.3
        for <linux-btrfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751970; x=1797356770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=yO+KkTvFKhSm86vap6UgVGnn9orOSO6btrddtaF/ACZfNE5PXAGrrPhOkmlMstae5d
         XYt/Dj5iWl/AmoNO9AtH4paUnG4g1v1dN3OJUa599AQA9m9Pm+2yB2vdSnICfpTmykZF
         HZqS5DqQ+BB299Tgs3XDvBxT9I7cFeE6Gq+0KFJizUl4M4YPpZl0ovP1nL6ccYtciDUp
         GbnHGbnhCiu0xhefJlMSjOisCIlNwfIuhazUdmsjSUZkbxgEAcPlKUJ6/wLH9N93ziQl
         6iM0+oZIvW5C8+HbdgU366HKqjLyxybfV/498rGrfkbhNqUTHmzv27pMZglUdMa5iYTE
         0Zeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751970; x=1797356770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=lGDErBlYXn+n+hhIb1+BqOwZsnBbPm27IgPJwGQFah0Ci8Yub2fijWq7D9UBWIrMma
         yqnmBTLLqJBVDJx0m9NvkGD9psEdoIDPtr/oS+05QUEKOCMuglMEhsNihwqTKoM5ypTD
         MdAifZXE7V8OyblH/aBZ8BnKMeg4MIKzWp9/nI3CqHUtBZ0dBLoGCngmRXDHv8JKIQbe
         bIwREGTq1PEHVZESBZlgUg5tZB2v6YF4X75wmtcW7W92HavK3ZMrcFsR5oUtkPCTZRSL
         TNarvEPXB6jDHaX6IfjhG2Aahtt0OAzFOA4ccovDzu+M61KDMDbSO1zA4gWTI9gN6MlJ
         nLXA==
X-Forwarded-Encrypted: i=1; AL+hErHUdVCEcT3xEVMqN2khKLekrxo3Y+HJzkHiVd6e2JGAe5Z8TGXoLpk1U7D2RXRz2GXvBT9XEkh7nOr+HQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHSRwV8GVip+BFkTWajbp4DFZxoCIArLqioAjABx5m9ZFP2AwPy
	W81PATi/EonR9kbbcfpdzd4hdlgL8Aj+LuwDLoEl+Q4asm3tJZeHX5eu
X-Gm-Gg: AZFdTZcu0aEwCXNs0sdeYXO882RkVi+taklAyLMlZijpta2W+3EdUT66GeJMJByXujj
	M82sO0067ASU9GejR9i5GkGBMGJUQahg1paCvi8OQrR2Of4mtmdpHfiSP5C11rXN4wDgdDQVqlf
	Czc8Lu01ry3BOr5IKnoa+/DX23p5RhDzzzqqpR/WaRurPnjBPziQ2iCK5v0Y5IcFEAsmViF97yO
	yjYM55bUUnIKqOJzaJFbWWHs3dHrox6Braff98jWsxSJ76tLUevmKQv7yXyoB5BsobjfEoMJObA
	ck0iT90gIJbO/FegPqCy9ny92xSpeWdDK+yMDr+E9vbcWHL95iLU1Oq+Ko3P0//eLSg8YJV3cMV
	4sRrjChE2eYsFyAYgQFTx/dY60U0W1Rhq5T2w0xgTNSbCYYWoBeAp4AQGErQNw7KRXH5zp0+Ttc
	l4m0o1xpo2GhvAujrtpwlvUpg9TidlBDIoChlxJHoBOFbyPEaW/CUksIldaJqHYPk8jplroAhj8
	dakce7MUSB9jksqYysA4c4MFDMkvIGrIHWJ8wtfEnKDhxj8VcDCJlKzPNLg5fgMfgPCC/JgXy8I
	CusBIm87hMF/MIkxBWt4kfMB
X-Received: by 2002:a05:6000:2997:20b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4e04c020eddmr83806f8f.26.1796751969981;
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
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
Subject: [PATCH v7 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 18:45:46 +0100
Message-ID: <20261208174557.468649-2-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

