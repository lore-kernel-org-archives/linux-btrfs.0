Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687562;
	b=gm+D9eo89rXSCDyMTsh9Y7RmF30dpkEwBNmwTNm8FDKJVfP3frhkhLa+8B6GLo0ftrW8
	 lLDNrhFj/gAQkcICTNOZvhj20y94o4n5Q2dPyasqEzu2fsXPH1GKrbgXFHx8r58w+QeWC
	 IUVY/Dd8cYHX985LX5zV81BM0/HiX8egjQNVnk4Wlq7VaMFEtV3inb/EftUOXwCm37FXa
	 EBT6CSjzGPjR2fYgQxxnjufMy6bKCbVZDoQlW8TntuzI+kPFAU5LyvdTalgwatrJzJb15
	 Ekau/cBIyRX/yeRA8WHXVdku5OE0sXoJZEU4e6MrANg6ZetsuPeA5pbySiUzvNnLEgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
	b=mqKhgL/RcdHOwuOjzz1VO3MXDhIftcs0J64DP2cKGwb6g898pXyZwi0zfli9a/XQPG3g
	 9s8e4X2V58JXmUG5+xBBbD8yQF4snWZj89irVS05wVNqLJolruDZB0gQfxXvgX87l0WuX
	 nHqPS99OMQpxWxhu9cxHdzEkwHQObPWrElM2CcRY+NWBDOcJCJqupiyBDDv4LKV+qZ3Il
	 sBcacc9xYkKLUfG1ht/HzMypyJkFSzuwryu1YpCC2nl5GDo3Wrmbk4t2Qo889xk1UrF0v
	 Nk/q61HeoHKUOt1D+5hIq9S/xAuDM9CQWd7iEH3Mt05hedSjLa2pa0AexDabT0nOB6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdtCPuAg;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6249B606B69E
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6249B606B69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdtCPuAg
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dee593f18so4041684f8f.3
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687560; x=1797292360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
        b=NdtCPuAgFWDRM0nfdkGL5pw1LAOd7r1IshQx+GbdxnRReu9KHuXWDaUv5Ilkj2CvmC
         +e2toZeIX8Q08XOWd2jLPYR9wtaJbHO+sTreu6QdQNuoszPr7GV8X7h6Yd0Mp3aVmsx2
         GLs7VTDZ5Xw9+KlHMXyBidPhCe8xee0tTC84SKWu+ZB2r4HVeVyPhTfJ9GkEGAz6Z3Cu
         T8r6DQOw9cwN/x+a3InuVDDJ/p/VcPKCZf4j8YGgMZir92ejXFK3QX8GNmLxJMwlUiHz
         mOkRvQqsktk8XcAUTCsQ7C0WI3/x81lIbhX/WdphVG8fszYV4NUavvE13OdD+IK5ThJh
         H8Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687560; x=1797292360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
        b=HTqaEYGiyh2qZsBWM43T8vuJNk0Ncx4G0sU7XbAc9Mn2NHuQEwTSjpauviEgOSb/Zd
         dsA4LAIazJ95O1Mh9SyO1qFZp297mTcdYX8oBvhiOjL3BbthWc1CIE0UGc1yKpYA4Ong
         JotO3GE9bX58hCpk3SFmXFhCqTic2CWTUF7dpkmW3ofsuW5l8XY6wknhUVchbp2gGhB7
         fzkfQ7lSRbE93tqLeAKurEoukFP/mu8tboQnxIip+xcZZoh11ZcSHhj1ydswp3PKqPmT
         PriCWa+T66y4R1fC/NaOT2cqDeUS8yRhuy7IIgDzVh8CY+0n91z8OEzJadRj/GIaJoe9
         UnMA==
X-Forwarded-Encrypted: i=1; AL+hErGhJai3TKHDjXQ1w07hF+yfmKiaxt3u+tu35gwPvbnkr/k5nwXptgM3UK84LwRCeZ/FU6H3asc9Ka4k/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGs/DPrnDwfB/2CqbFQfmigAIShfTYWmvuRImjW5bCVAiRhv+8K
	r8f1se7jl/FXtZP6pm+Pr+DWmFHjijC0I4lriW3quki8cwedskp2FL2D
X-Gm-Gg: AZFdTZfsJ0NrEfc7Y09V8QiBSRlNGWKIFiZu9iAzy4PJIR1X0rJEIzDfntCiiPuiriO
	qrPb4/pqNRKfPRD6nO26wwR/7XBIrHyIoBKjgQtRMlU807QJ6zra5KJp38kUPVCLV9L0itbrPQH
	rBNl6MMScOhfWatM7z6gZ4eJiwtC/4YW8Qvs1lrqLaCgQ7TIr8twoETxcwwAd1K/RSyIpn3Kofq
	U15YNxbcKQXpIZkt5S8utMcHuS5bLrzB4NyugdiE+eKPZ9BFb8vEUpTm/xiwmCHKl6yvskYLlBF
	nJ4dea7RlmGWw9xvhsxOquAB4tHgl0jUTOHH6KlgufrT/CW2d3Q1ZR2ojLUzxdyvW82bN+cvLPM
	0NLIHs3+7FD657oXc+DAuwCWfy+qqUCm1gyoQAe+hNrKFZaF+PwJ5zT09twvuYlWvnFENG67Ukf
	iEdvQg9YgryWpsurigjCRTSIxD57XOSOd/bMYa4zdodtrxWiKYsznXCMjUQSVjoCE0fSAFjHm4C
	xym+vXd2wp3iN1MokSJ0yyn59uyJ8jcnzRb4R4VS62oRBJMQmM69hV/omTcWdvIGjKuArnNGjf7
	LvoBKPoLKx0zYzZ+A40KIUyHIqN53Z0k3qGUdwnc0FpKdg==
X-Received: by 2002:adf:e183:0:b0:4a7:9630:7b5a with SMTP id ffacd0b85a97d-4d1ec6343admr23508429f8f.47.1796687559763;
        Mon, 07 Dec 2026 15:52:39 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:39 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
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
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 11/12] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
Date: Tue,  8 Dec 2026 00:52:04 +0100
Message-ID: <20261207235205.2180813-12-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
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

