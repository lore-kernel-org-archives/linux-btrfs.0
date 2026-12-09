Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827223;
	b=jgelZRgzN6fL1CLCPg8OWM6TEabUXzLGiMtB7SfA7euio2bMUDoDInXDdeiAzEgHguOW
	 y51bKSfA3URbriO1JU0fsvZoRZMXC4RJrIIVq3SBTCvh16Qib5Bn/vmUh0M55luwPCyZB
	 XR/hdUroH5SxdyuX5albubBj4ZIpl9NPdD2iH2MjQfmVWgGytV2PYDvKIlPfTPQomWS7m
	 23XiDOgstuk1GdgfQiIlj+r4Hk14ivN3P1mYSGRAObTvUYE6G/aYGytG5GogPZgep7fnP
	 SY10Ska3GbyL3ijM9miyvElyb2Y7dnnGGAQNKnVO1difEL6eF+le9862KULnMDCkmVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
	b=I9cvvui/Enc/BMMjcdHZluedXEcOzIZboMBaiKwfKKtH+36dikKuJ42Quu+AmAxRCcMg
	 fq1hD3xMUYd3vEMYfITpK7iKhN1o8RI2o209Yh5Ds0DBSlsVwDYT6oz6tLaJ4tv9clBHB
	 8dbbp9fsm9r5aHFOKIDz+T5RefasjxhQKxSrA9RE40xUtLNJl8ctPDjcWngs9J9l96UK8
	 P9fM2WmYxXRUEHPF2EvNvW3JkqZffWGi32OGVsR48C5cCfFVTApWzoErXXCSNy3DkOLpw
	 xDQ2PZa5x2EiBnhiPUCObFUR+Kc9iXxhtEHfXX3V38t3ls6guFwDGJog1pWQEFyzJbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x08Hhopn;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF503606B406
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF503606B406
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x08Hhopn
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso705278f8f.2
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827221; x=1797432021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
        b=x08HhopnJcRrTINsAshcW2zEHTcq0ytK2avZR41fmWif+6HJx/lzAiCi49mjJvyoqn
         W21OysoIrvcE7kZVw7iX/5Htu6M4RilBmHzcQ3Tn5PRURfLMBsAMI2nFwIWgYhUYLk64
         WoAHtVCVULijCt3/y9Hl2iMQuA6vSMS3FEPix5Szt4U80UWY0P9ox01AA/WnOUqWLpd6
         IetpP3eXr1oGzII5UVXSOin+dc48f0/esuu2Zv356pfyBHR89JiYR6ffC3/e/D2yuqYe
         jIYmfKNR+lZA+djSt4U7t6oCoTMkggxU3FIrNn70uSXqni5To1fxfm3WF4epH8oO4O7o
         yTnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827221; x=1797432021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
        b=sYcLXAJ68jrI92gszdCLc2hhwjMxBUO00jGgDt35nJOMo4vtBvE2rXmf3lgDoPF2yO
         lb8szc19nwO/3sd6Rwz7L0GP98siFi465JJgOBYaasTQkJ/VptGfHLBoPXtA5NSsVPUw
         jqtcVXtfavAM8ZgAuE0/KXPwjw9yaHKjODqZUjZSxEl3QJ03JsxBHqDia2r74A7+Q9YS
         ihRdAz0mnkC7HqD1lhd7RX8GyCmw8DvtZ2WDJ4A3VQPiKdjoSA4L0p3Dbr4oZIqc4tKf
         1nu0VzHjH5WVxCrECzic2zLJ7rZBd5Y7C7CBj65UCH8AuFuXhUjGuRHUC8ORkR7DF+aC
         EYxQ==
X-Forwarded-Encrypted: i=1; AL+hErGfK3Tq1E79/zhVXvb912+A0k34qCC6LXBVZW+fo0JqV0cny1LIqJ/Az9sNbnl5avLHpyZcysH2iJLdoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFG06kgj8Eka1K4xOYiH5zvREpChIs7WIYXIWf98azce6M77KFd
	bPHC07V7EZTFrcyQ/Hio8wcqQLLqWF4aWroJBsp6JXpZxECXGAv6zn98
X-Gm-Gg: AZFdTZfZkwMnpmBZCZRdb3iyolJ2MMOU1n6T7dz6oRPs5pGIdSSdNQqvHnmGOb+DbzX
	FKV7zx3HHSiXpGTDj7oi3lutlqs3SC/2x7G77ty2QNNx1Or8fzoDS2I3HAZwHW+7cUwYcog8Lcu
	5n8dGD8d4ZTX7yK+N616s3jO/Wui01l6H483oFGTp0JZk3KghW5FeGJx2E9d3FTLZFG4p2efoYJ
	vhgf7AMcCXakwoyw80HlbF+H9IZTnGpiwx3JoQ2vrtQB32uq6QVTja8SAOBTVEls3e+BRWuXRb1
	hFyLI2/fvnM7LnnlM3HOa95xTp54U51612QkpHaGzGsef8D6UFQmP19QTFh1ibfvAoUprjrx4lG
	FPkTXDGdVq+aHy5xW4CqedevoA52KpL7a+RvqWFfbiF4ffuCPzUH2XJcAStCmXV57yWyVeaFdwH
	E1ELvsRDf2S68+nhKop5QsEtv3qly7tnERLxPPLrW/qEpKRtldCEB6xj0HDrI5rYt954LhvVVJ0
	oEyqoI9E6+uHnMsCm+cwmpRV4/k1oeBgxGQI7hgMJgYDqIWNzQt7qzTpSeYKbEY8k4m8fELp+xT
	fKMjlRyyHpzXTz5GPzzvgb737Oop2DTCr2dAYdjOFh39+g==
X-Received: by 2002:a05:6000:460b:b0:4bf:2f54:8389 with SMTP id ffacd0b85a97d-4e04b4a3653mr5155092f8f.9.1796827221201;
        Wed, 09 Dec 2026 06:40:21 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:20 -0800 (PST)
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
Subject: [PATCH v8 11/12] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
Date: Wed,  9 Dec 2026 15:39:50 +0100
Message-ID: <20261209143951.211723-12-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

Add support for the new fileattr API with masks in ntfs_fileattr_get()
and ntfs_fileattr_set().

To check for unsupported xflags in the masks, add fileattr_fsx_masks_ok()
helper and use it in place of the previous checks in ntfs_fileattr_set().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/ntfs/file.c           | 67 +++++++++++++++++++++-------------------
 include/linux/fileattr.h | 31 +++++++++++++++++++
 2 files changed, 67 insertions(+), 31 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 68e66e7912ca..f20fa46c0d61 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -185,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		xflags |= FS_XFLAG_CASEFOLD;
 
 	fileattr_fill_xflags(fa, xflags);
+	fa->fsx_xflags_ro_mask = NTFS_RO_XFLAGS;
+	fa->fsx_xflags_rw_mask = NTFS_RW_XFLAGS;
+	fa->has_masks = true;
 	return 0;
 }
 
@@ -212,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = NTFS_RW_XFLAGS;
-	u32 readonly = 0;
-	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
-	unsigned int new_fl = 0;
-	bool forced_immutable;
+	u32 linuxflags = ni->linuxflags;
+	u32 rw_user_mask = fa->fsx_xflags_rw_mask;
+	unsigned int new_fl = 0, mask_fl = 0;
+	unsigned int new_linuxflags = 0, mask_linuxflags = 0;
+	bool forced_immutable = false;
 	int err;
 
 	err = ntfs_emergency_state(ni->vol);
 	if (err)
 		return err;
 
-	if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
+	if (!fileattr_fsx_masks_ok(fa, NTFS_RW_XFLAGS, NTFS_RO_XFLAGS))
 		return -EOPNOTSUPP;
 
-	/* chattr passes the unchanged read-only flags back to us too. */
-	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_XFLAG_COMPR;
-	if (NInoEncrypted(ni))
-		readonly |= FS_XFLAG_ENCRYPT;
-	if (fa->flags_valid &&
-	    ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT)))
-		return -EOPNOTSUPP;
-	allowed |= readonly;
-
-	/* Case folding is a read-only, mount-wide property. */
-	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_XFLAG_CASEFOLD;
-	if (fa->fsx_xflags & ~allowed)
-		return -EOPNOTSUPP;
-
-	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
-		return -EPERM;
+	if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
+		forced_immutable = ntfs_is_forced_immutable(vi);
+		if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
+			return -EPERM;
 
+		mask_fl |= S_IMMUTABLE;
+		mask_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
-			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+			new_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
+
+	if (rw_user_mask & FS_XFLAG_APPEND) {
+		mask_fl |= S_APPEND;
+		mask_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
 	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
-		linuxflags |= NTFS_LINUXFLAGS_APPEND;
+		new_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
+
+	if (rw_user_mask & FS_XFLAG_NODUMP)
+		mask_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
 	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
-		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+		new_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+
+	if (rw_user_mask & FS_XFLAG_NOATIME) {
+		mask_fl |= S_NOATIME;
+		mask_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
-		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+		new_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
 
 	mutex_lock(&ni->mrec_lock);
-	err = ntfs_ea_set_linuxflags(vi, linuxflags);
+	new_linuxflags |= linuxflags & ~mask_linuxflags;
+	err = ntfs_ea_set_linuxflags(vi, new_linuxflags);
 	mutex_unlock(&ni->mrec_lock);
 	if (err)
 		return err;
 
-	inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
+	inode_set_flags(vi, new_fl, mask_fl);
 	inode_set_ctime_current(vi);
 	mark_inode_dirty(vi);
 	return 0;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index c57b0482fb07..c25ff99708ee 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -131,6 +131,37 @@ static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
 	return true;
 }
 
+/**
+ * fileattr_fsx_masks_ok - check if fileattr masks and values are valid and
+ * supported
+ * @fa:		pointer to the input request
+ * @allowed_rw:	bitmask of supported writable FS_XFLAG_* flags
+ * @allowed_ro:	bitmask of supported read-only FS_XFLAG_* flags
+ *
+ * Used in ->fileattr_set() by filesystems that support masks on set, instead
+ * of fileattr_fsx_ok().
+ * See Documentation/filesystems/fileattr.rst for the full filesystem contract.
+ *
+ * Return: true if @fa satisfies mask invariants, only requests modifying flags
+ * in @allowed_rw and only contains supported xflags/values, false otherwise.
+ */
+static inline bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
+					 const u32 allowed_rw,
+					 const u32 allowed_ro)
+{
+	if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
+		return false;
+
+	if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) &
+			 ~fa->fsx_xflags_rw_mask))
+		return false;
+
+	if (fa->fsx_xflags_rw_mask & ~allowed_rw)
+		return false;
+
+	return fileattr_fsx_ok(fa, allowed_rw | allowed_ro);
+}
+
 /**
  * fileattr_has_fsx - check for extended flags/attributes
  * @fa:		fileattr pointer
-- 
2.56.1.dirty

