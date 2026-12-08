Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751982;
	b=AdWYqbo7YNpIsGWkLy4JDBk7h26yggG274vqEtRqu9xiiDPed6GeL5grDrjZHeL1SIE7
	 jkdQjCbeOWq/BdtYlkF3gJGgVcBNxyJEij4br+9jxlJbHLBmxOFjChlHrBgogVJa9NZhS
	 Zb0DaDruekTxdZ7Fj5+1Bmf8wO0CG5dhT0+zrjQ1PJryVscjrr58LFAgsXIRos8kPEBu3
	 8Dta/8DDRum9+fe8OGrLRPG0o/bR/hXskh2h+XLcPQ74ryjK2UPQGnU7e1r9niB8UL5LR
	 4mbdClJuoo0/lMPYxWYRCm2DeH7eieRjTAg+eaAVYaKWqx0gT4sOu1pOO+bS9xz3oUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gYLaHEV1MIjzf4n/FO9HQti4qyN4Xon5i4M34cf5nb8=;
	b=0QsurIh2/IgO0mhmy1XOs6BK2SEYsGCd42NftAiw0t703igEqTcbRpd6fwxEv6fnUoHv
	 Jb8F4xbqIYUHWDgi30EZAh/FcJvfQXOUIjh1o+7iKQ1mdVb3CMsVzndeCm2CIFzoqaZhI
	 0QSLyHyiOpIDpFkxx3w+Z+v3tBL719KSDyUl4WdCzCBEXuR8eMxJqVUKKzBWh3wm1tm8e
	 qnb4aA+cx7kbA54uAJQTxDHqVrbCxBjCSwuVu6a2xxkgAEtFphNKLYKSZ5mZGyk3lKwuo
	 l0YhkncH3LhBcdEVv0tS7NtvaZ+LCRA1eZpREIs1BOT2Y4P4zBejeoe8LqLkjfXE1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZC+zrFgm;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B5A60A5BE3
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B5A60A5BE3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZC+zrFgm
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so73399f8f.2
        for <linux-btrfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751980; x=1797356780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYLaHEV1MIjzf4n/FO9HQti4qyN4Xon5i4M34cf5nb8=;
        b=ZC+zrFgmjgtFuHkKiemIHqeO16/WLKcdMYzi9HrrCaBuBgj/hhoECJofFOstbc06Oo
         QqdLKKp/Z79Y/DFu278mP0veU6bFZmNWgs15oz4sg9FCkEEYQaz8rj5ymIfQ6yyh5+le
         QHGIyKHtM2n+YpsMvbRiSvFbrHKV/a4kxgi/0d+xJULUl1f5Mn4s4naZSHItCawCHqNm
         E0ml3tqHa0iuxSTPmCOYKHS2/BykhafoGQadzrzF/jQ+FOvgJfpKR8lDcNYU+5ebDDme
         XkQVL27gexvdVyfROqmmKyQ5rq+J+YvTZ30tLuAKS3l/RlK8lyn354qOqFYY01ZG4Yvr
         9bTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751980; x=1797356780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gYLaHEV1MIjzf4n/FO9HQti4qyN4Xon5i4M34cf5nb8=;
        b=rc2yrtfy69foLuxuAE87GLvwfF13LGtBO1UHdBbVn5NJ8D3z4TZUT+Y+cHc3KhpYjz
         66eK83+h6ilOmesd7KVyp5R7hnVO3jJMBDxpJKEoSuZNXMl4+iDoo1tnDnJp79/HcveG
         PIFNiT/6oc7T3OkPMMZOPCvDSBVhuEqheriN7zDjXuuQNbqH5aYdue/reg5PRzHdcGYY
         /tXE5ZE7JUPUvC+Bp4+XY9MfHSPbh58aGNA39O/Be5AC68apEOmTKbNvUasqrwumUwsE
         C37etUMIlV+4/41/IPuu7k/BfNbn/r5zXKFzDEjrsR5g8y9QOY6kkhXRqTJ7IGUUeHHB
         6H0A==
X-Forwarded-Encrypted: i=1; AL+hErEV5FSOfqK8oiK4meH+9zq3DmR+GApuZ/bWjE8HFP5bqjvJyofb92Kgdnm8cFUv3Ry8fMyCxE/dzKCNeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfZJuLS2GRGtixSNDGeTFh/gbwBwzZzCe7QheG6JoD0mLFFISE
	hacYVjvA016zvfSoDWqOKakHZMpW2c3aj8HUKORXtVg/bsqq7yyTsgX1
X-Gm-Gg: AZFdTZcQBOAc7/2/HYd0pwO5HFEx92Q4zJ6ppygoC1TSwscmIZtR3x6jdfb4JRsrcL6
	+VwEj7G7YIRr1ihIkMwvW78S2rxsAFLXawpS3CNk8lyEPDa4sD0NAtYG1tO+s2F4fFBIirlctCg
	/GWrwuvAlQgcOuieFngC7IqOFwX2q2flaSBJ/TKAM+eK2hDCWCsGSD+bvpNL9AbowsbpGgOXkia
	qmk56VeK9msyPYFkvZqBK+PQtGKju0Sp0GnHeexeim+253/WdT0wyPSEuryOFNrgbEc7bj1oQ9q
	xl9BBQsWR9/7wJRIZzim9ipb/H7LmIfacX1ohT87iUPhqEE3AsH5+NHihgMUTfOsmrkIX7huHlS
	BkF1SVwaYAogIqfXqmuu6CJKpqLPZ60z3tHdHVQtMHBosMZJIeoAu/0t3o7UUprxewPb4CR+NDs
	uLnCWQXiMmt9dQc8uXmvF65Fc7oDBGp/h6kQ/YqoLujAu2BCYniBzanEaxV+c8QqWaAwc7BWYPz
	RIATZwWBwQHapJ+TuXJtIL8eFmLHnm+598qo6ypYnUI2Kz/vjp0CO6TXlGI6CdnVvPptoSdgoPl
	HMHDPuK7Dvkv0zfSgSRwR09g
X-Received: by 2002:a05:6000:4512:b0:491:8286:5f0e with SMTP id ffacd0b85a97d-4e04a82d0f8mr79272f8f.55.1796751980426;
        Tue, 08 Dec 2026 09:46:20 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:20 -0800 (PST)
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
Subject: [PATCH v7 07/12] fs: add missing FS_XFLAG_PROJID xflag
Date: Tue,  8 Dec 2026 18:45:52 +0100
Message-ID: <20261208174557.468649-8-koray.fra@gmail.com>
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

Add FS_XFLAG_PROJID to the UAPI header and include it in
FSX_FILEATTR_MASK and FSX_FSXATTR_SET_MASK so file_[gs]etattr() with
AT_FILEATTR_MASKS can advertise, set and clear the project ID using
masks, while keeping it out of FS_IOC_FS[GS]ETXATTR and
non-AT_FILEATTR_MASKS callers.

In fileattr_set_to_masks(), change FSX_FSXATTR_SET_MASK to
FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK since FSX_FSXATTR_SET_MASK now
includes FS_XFLAG_PROJID and unmasked requests don't have it.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v7 changes:
- fix regression from v5 that would make masks filesystems clear PROJID
  on converted RMW operations.
- (drop RVB because of this change)

v6 changes:
- move FSX_FSXATTR_SET_MASK initial definition to the VFS masks patch;
- change `fa->fsx_projid > 0` to `fa->fsx_projid`.

 fs/file_attr.c           | 30 +++++++++++++++++++++++++-----
 include/linux/fileattr.h | 12 +++++++++---
 include/uapi/linux/fs.h  |  6 ++++--
 3 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 68416bb900d5..1f335dec37c5 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -138,6 +138,8 @@ static void fileattr_to_file_attr(const struct file_kattr *fa,
 	fattr->fa_extsize = fa->fsx_extsize;
 	fattr->fa_nextents = fa->fsx_nextents;
 	fattr->fa_projid = fa->fsx_projid;
+	if (fa->fsx_projid)
+		fattr->fa_xflags |= FS_XFLAG_PROJID;
 	fattr->fa_cowextsize = fa->fsx_cowextsize;
 }
 
@@ -207,6 +209,13 @@ static int file_attr_to_fileattr(const struct file_attr *fattr,
 	else
 		fa->fsx_extsize = 0;
 
+	if (fa->fsx_xflags & FS_XFLAG_PROJID)
+		fa->fsx_projid = fattr->fa_projid;
+	else if ((rw_user_mask & FS_XFLAG_PROJID) && fattr->fa_projid)
+		return -EINVAL;
+	else
+		fa->fsx_projid = 0;
+
 	if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
 		fa->fsx_cowextsize = fattr->fa_cowextsize;
 	else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowextsize)
@@ -283,7 +292,7 @@ static int fileattr_set_to_masks(struct file_kattr *fa,
 		changed = flags_to_xflags(changed);
 	} else { /* if (fa->fsx_valid) */
 		changed = fa->fsx_xflags ^ old_ma->fsx_xflags;
-		changed &= FSX_FSXATTR_SET_MASK;
+		changed &= FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
 	}
 
 	new_xflags = fa->fsx_xflags;
@@ -294,8 +303,11 @@ static int fileattr_set_to_masks(struct file_kattr *fa,
 		if (fa->fsx_extsize != old_ma->fsx_extsize)
 			new_rw_mask |= new_xflags & FSX_EXTSIZE_MASK;
 
-		if (fa->fsx_projid != old_ma->fsx_projid)
-			return -EOPNOTSUPP;
+		if (fa->fsx_projid != old_ma->fsx_projid) {
+			new_rw_mask |= FS_XFLAG_PROJID;
+			if (fa->fsx_projid)
+				new_xflags |= FS_XFLAG_PROJID;
+		}
 
 		if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
 		    fa->fsx_cowextsize != old_ma->fsx_cowextsize)
@@ -361,7 +373,12 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 		}
 	}
 
-	fa->fsx_projid = old_ma->fsx_projid;
+	if (!(rw_user_mask & FS_XFLAG_PROJID))
+		fa->fsx_projid = old_ma->fsx_projid;
+	else if (!(fa->fsx_xflags & FS_XFLAG_PROJID))
+		fa->fsx_projid = 0;
+	/* Strip PROJID now that we've used it, old format doesn't have it. */
+	new_xflags &= ~FS_XFLAG_PROJID;
 
 	if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
 		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
@@ -445,7 +462,8 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (!fa->has_masks && old_ma->fsx_projid != fa->fsx_projid) {
+	if ((rw_user_mask & FS_XFLAG_PROJID) &&
+	    old_ma->fsx_projid != fa->fsx_projid) {
 		/* Caller is not allowed to change the project ID. */
 		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
@@ -490,6 +508,8 @@ static int fileattr_set_prepare(struct inode *inode,
 		fa->fsx_xflags &= ~FSX_EXTSIZE_MASK;
 	if (fa->fsx_cowextsize == 0)
 		fa->fsx_xflags &= ~FS_XFLAG_COWEXTSIZE;
+	if (fa->fsx_projid == 0)
+		fa->fsx_xflags &= ~FS_XFLAG_PROJID;
 
 	return 0;
 }
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 164d8273d5a5..8dcabbb294fa 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -52,13 +52,19 @@
 	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
 	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
-/* Writable xflags for filesystems that don't support masks. */
+/*
+ * Writable xflags for filesystems that don't support masks.
+ * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which lacks
+ * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
+ * Include FS_XFLAG_PROJID here so masked callers can use it to select project
+ * ID changes on unmasked filesystems.
+ */
 #define FSX_FSXATTR_SET_MASK \
-	(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
+	((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
 
 /* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASKS */
 #define FSX_FILEATTR_MASK \
-	(FSX_FSXATTR_MASK)
+	(FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
 
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index d402db1a2254..337bb00b0e64 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -236,8 +236,8 @@ struct fsxattr {
  *              suggests a preferred extent size for new allocations. (in/out)
  * @fa_nextents: Number of data extents in the file, read-only. Filled in by
  *               file_getattr(2) and ignored by file_setattr(2). (out)
- * @fa_projid: Project identifier. Used by quota systems quotactl(2) to group
- *             related files. (in/out)
+ * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by quota
+ *             systems quotactl(2) to group related files. (in/out)
  * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value of
  *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred extent
  *                 size for CoW operations. (in/out)
@@ -294,6 +294,8 @@ struct file_attr {
  */
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
+#define FS_XFLAG_PROJID		0x00100000	/* project ID */
+
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
 /* the read-only stuff doesn't really belong here, but any other place is
-- 
2.56.1.dirty

