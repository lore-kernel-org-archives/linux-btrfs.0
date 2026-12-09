Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827215;
	b=qnWZeECsDSFu1QPepA/7VCQsYDqjjNYmjdM5PBzsyqMYjiqpj8MtK7gkpP1liL9Nnirr
	 Xz3tuxPC8LBvfuq0eD0YmUqLT6n09bs2glg2Mq1/9UsW4maqFkXP00x/lVS4MK2I+KDdy
	 O5jsW9F9oAXE0pjC8lM4spQrNZ/jyrAIkkpvCpqs1s6A+xjU81syrtbR6QS10JmNDOLDu
	 GAlM0jy4zvEnAhaJdWpSmzNJEYgSu0+Rpa9OqEME2mtEb8PXo5eCcr4z/WL0lzrCpWm6N
	 +lvlUUd5xcn1q5Vhax3lWGIbFfMoRVQRFAGflZV/gRc+YBSXFkQrVz1YsnO24PCAFqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9z4C1bH0MCZfY1H6+quzRqH0UCZNGR7PIrSrYR/JmWc=;
	b=nhkBnMtY3sCY9k2P4dAnG6eaf2xuA7uVFilYVAdYfL5qYkP8NUEBofjY4/zDpHW2WdAI
	 8w0AikTWVQRqgrdnM9v0Nz0nzpFHnrj1lh8toCBCtCHWdsJHgv6L+P6nFvtm+2IUprz8g
	 pr70c016ZySyjcPjfBdJEGCZLZbuPvpLC4sbFboRmxaWUdZSuxTuL6wNzg0utewVpRCbl
	 s73zG1tsOqEz9ftxFYmI//4aLxL4xI+WMiTD6CrVZX5rSUDOy+aubosbnrWgZrev4jyQ6
	 MDgik1dgmQc73KD0T1xZqYdROlQN+E+LEqRB7UHz9mq1rfaPtZsG0PIq+rRIIQ4zkcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZthHbkj;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F33D60A5BE7
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F33D60A5BE7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZthHbkj
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso12454575e9.1
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827213; x=1797432013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9z4C1bH0MCZfY1H6+quzRqH0UCZNGR7PIrSrYR/JmWc=;
        b=UZthHbkjAfE8+9yGWc/W/is7uhojJD45FmhENEqiJX2pBHauhQHiPOiHY/f3ZywgN1
         C4Ae+WyM42W8/zlKFes9C1cHOfu/gzrKEDatESOO2jxD0fzJInFNWyit5TK04yblNE9x
         iv5V08SKru5cm7WaIxBZ6tMGIbUhWvHFe59YSuSNvDnZjD8D1alzNpj+EYTQA6x44u3G
         jZ56Hh3mM5AlOPRyGkFsiXEQjYC3uAbtv0K738cGPG4QWGlWQDSFuCxUFIQFAz9K2cUk
         mJGmbs8huNseiu3fqyneMUD+7pTNbiLb1lb4RMpw1OYB/HbQ2+YnMtnrek6JRm0XyNM2
         +jew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827213; x=1797432013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9z4C1bH0MCZfY1H6+quzRqH0UCZNGR7PIrSrYR/JmWc=;
        b=wPj9mFCDipFv33w5ir1HuTsqur1rjgQIOYqD5VxF8kFcJW1y4dc2QLdadN+ixHxzj1
         mIBoI5QKHJ0BFEfaBBnPD6sjcBbt5HnuwOUUZgJv5MCxu8D3EtaU7OhuunvBwZggynv5
         KoQZSynQNmT4EPTJtuiOU1HhJQxFLD2SnyMt5fG4yvGK+16/q+Gb8QmA/5WE5MWUt97y
         prmyerDJaMqAZfryMpgwXEZs5EKWW9VQQx/Auy9RnjbPare05lm5VI/TLCEczKxE+pNT
         C0Z+Ah8flQCXakZlKJFYNqTi6AhzsQz8NeJMKvlP0jeVMK6fOoWAY/94q9mLQcqqA/u8
         yW7A==
X-Forwarded-Encrypted: i=1; AL+hErEVk165h/vbjNjlbNuUbvUkWm1pg4Hc3RrQgXZ5G7WIo/ggJws7ISVQeKvB5IJ24tcdOVXRT20oGJjyOQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+D5jtx+pHKgddSoKMGQXooVhGyKMoxikj2xXLdJl7qBTMs4Al7
	ankxUrNsInclRHnHG9tgHBe5BDd90ZxphyeJEF2txdhL8sLXJ3fCNhkA
X-Gm-Gg: AZFdTZeO08jA6Lerp9O+3Co/QvUoXW33aSm453XbEWBVbCrzk829hBgAaLnSEatyGhR
	4fASymtWG8ntx7Z+zl0WdZOQJoieLP/rw0XU7WVn0jyyTmXp0nTWhliTx6Fxthj1bELymREQnse
	Yn6A5Wz7MdoI0UQ3FCS29sZSff3XiEKL9nxaYNR+mE6ChLsbLbcbTwjBqkDuxqtJSiZlFaWNEia
	3Zwo2Qpc+OLUM+tciXRA6H8GuSDw0s19zN+TTRjR8jipTmzl5fqBIQ0hF+0KpTDUJADBcgRfblT
	7HivSZXwGaMdHyuONL8xdamFqAdNxOPl7G+Qtt9uFcWs4nTIT8N8YiqgXdydZlKbLDgtSzI5Ko0
	ZFL3nHBR9IkIcZgzcYOmEohy0bfCCJWwZwb8KjAci1iPukXyJ92P9UpFUM6n5PJGHbaHDBJzDhV
	6JG7I3Xr0Lo8OEw/gU3OVeQH/xLzAT9NZkHyKVRQj38zlQHRd34RqBKqrqfOeF67qGf9JL3UvyS
	lGExmeo2Y7mLNx1hzeHRVcduDM037AD9Jv5njHPUnk1Y0ASynJ21ZKWduRZGTDiR5XSzUPC6IKg
	PXnmz3U2lbg97WZa//SQ8TCk
X-Received: by 2002:a05:600c:3ba6:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bc0ed40f27mr57800635e9.22.1796827212665;
        Wed, 09 Dec 2026 06:40:12 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:12 -0800 (PST)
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
Subject: [PATCH v8 06/12] fs: add UAPI implementation of xflags masks to fileattr API
Date: Wed,  9 Dec 2026 15:39:45 +0100
Message-ID: <20261209143951.211723-7-koray.fra@gmail.com>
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

Add fa_xflags_rw_mask and fa_xflags_ro_mask to struct file_attr, both
__u64 to match fa_xflags' size, bump FILE_ATTR_SIZE_LATEST to
FILE_ATTR_SIZE_VER1 and move FILE_ATTR_SIZE_* constants from the
user-facing include/uapi/linux/fs.h to the internal
include/linux/fileattr.h.

Add FSX_FILEATTR_MASK macro to define VER1+ xflags, even though we have
none yet, since it makes the code clearer.

Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
(with usize >= FILE_ATTR_SIZE_VER1) in order to be able to use masks,
otherwise normal FS_IOC_FSSETXATTR semantics are used.

Without AT_FILEATTR_MASKS:
- on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip new
  xflags added in or after VER1, so older programs doing RMW don't pass
  them back on SET;
- on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
  fa_xflags_ro_mask is non-zero; if they're zero, convert the input as
  necessary for masks filesystems or do normal RMW for non-masks
  filesystems.

With AT_FILEATTR_MASKS:
- on GET: if the filesystem supports masks, they will be filled,
  otherwise they will be zero, either way return the full struct;
- on SET: convert the input as necessary for non-masks filesystems or
  pass the input directly to the filesystem if it supports masks; if the
  rw_mask is 0, reject it with -EINVAL; also reject with -EINVAL if a
  value xflag is in fa_xflags_rw_mask and it's cleared in fa_xflags, but
  the value field is non-zero.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v8 changes:
- use ~mask instead of ~FSX_FILEATTR_MASK in file_attr_to_fileattr() to
  so it's masked against 64 bits intead of 32.

v7 changes:
- allow VER0 < VER1 usizes, to match older behaviour that allowed VER0 <
  PAGE_SIZE usizes (and VER1 < PAGE_SIZE);
- fail on 0 rw_mask from userspace in file_attr_to_fileattr() instead of
  later to avoid taking useless locks.

v6 changes:
- move size macros move here;
- move file_attr_to_fileattr() call back before path lookup in
  file_setattr();
- remove unnecessary line break in file_attr_to_fileattr().

 fs/file_attr.c             | 93 ++++++++++++++++++++++++++++++++------
 include/linux/fileattr.h   | 11 ++++-
 include/uapi/linux/fcntl.h |  6 +++
 include/uapi/linux/fs.h    | 34 ++++++++++++--
 4 files changed, 124 insertions(+), 20 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index c6eab118db4e..4bbba686ca3d 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -116,10 +116,10 @@ int vfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		return error;
 
 	if (fa->has_masks) {
-		fa->fsx_xflags_rw_mask &= FSX_FSXATTR_MASK;
-		fa->fsx_xflags_ro_mask &= FSX_FSXATTR_MASK;
+		fa->fsx_xflags_rw_mask &= FSX_FILEATTR_MASK;
+		fa->fsx_xflags_ro_mask &= FSX_FILEATTR_MASK;
 	}
-	fa->fsx_xflags &= FSX_FSXATTR_MASK;
+	fa->fsx_xflags &= FSX_FILEATTR_MASK;
 
 	return 0;
 }
@@ -128,10 +128,13 @@ EXPORT_SYMBOL(vfs_fileattr_get);
 static void fileattr_to_file_attr(const struct file_kattr *fa,
 				  struct file_attr *fattr)
 {
-	__u32 mask = FSX_FSXATTR_MASK;
-
 	memset(fattr, 0, sizeof(struct file_attr));
-	fattr->fa_xflags = fa->fsx_xflags & mask;
+	/* Pass the masks to userspace if underlying fs uses them. */
+	if (fa->has_masks) {
+		fattr->fa_xflags_rw_mask = fa->fsx_xflags_rw_mask;
+		fattr->fa_xflags_ro_mask = fa->fsx_xflags_ro_mask;
+	}
+	fattr->fa_xflags = fa->fsx_xflags;
 	fattr->fa_extsize = fa->fsx_extsize;
 	fattr->fa_nextents = fa->fsx_nextents;
 	fattr->fa_projid = fa->fsx_projid;
@@ -167,15 +170,49 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
 static int file_attr_to_fileattr(const struct file_attr *fattr,
 				 struct file_kattr *fa)
 {
-	__u64 mask = FSX_FSXATTR_MASK;
+	bool use_masks = fa->use_masks && fa->has_masks;
+	u64 mask = use_masks ? FSX_FILEATTR_MASK : FSX_FSXATTR_MASK;
+	u64 rw_user_mask = fattr->fa_xflags_rw_mask;
 
 	if (fattr->fa_xflags & ~mask)
 		return -EINVAL;
 
-	fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
-	fa->fsx_extsize = fattr->fa_extsize;
-	fa->fsx_projid = fattr->fa_projid;
-	fa->fsx_cowextsize = fattr->fa_cowextsize;
+	if (!use_masks) {
+		fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
+		fa->fsx_extsize = fattr->fa_extsize;
+		fa->fsx_projid = fattr->fa_projid;
+		fa->fsx_cowextsize = fattr->fa_cowextsize;
+		return 0;
+	}
+
+	if (!rw_user_mask || rw_user_mask & ~mask)
+		return -EINVAL;
+
+	/*
+	 * Pass xflags clamped to the rw_mask, so the rest of the code can
+	 * assume that if a flag is not in fsx_xflags, it isn't being changed.
+	 */
+	fileattr_fill_xflags(fa, fattr->fa_xflags & rw_user_mask);
+	fa->fsx_xflags_rw_mask = rw_user_mask;
+
+	/*
+	 * For value attributes, clearing the xflag bit in fa_xflags while
+	 * selecting it in rw_mask requires the field value to be 0, to prevent
+	 * accidental resets.
+	 */
+	if (fa->fsx_xflags & FSX_EXTSIZE_MASK)
+		fa->fsx_extsize = fattr->fa_extsize;
+	else if ((rw_user_mask & FSX_EXTSIZE_MASK) && fattr->fa_extsize)
+		return -EINVAL;
+	else
+		fa->fsx_extsize = 0;
+
+	if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
+		fa->fsx_cowextsize = fattr->fa_cowextsize;
+	else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowextsize)
+		return -EINVAL;
+	else
+		fa->fsx_cowextsize = 0;
 
 	return 0;
 }
@@ -381,7 +418,7 @@ static int fileattr_set_prepare(struct inode *inode,
 			      struct file_kattr *fa)
 {
 	u32 rw_user_mask = fa->has_masks ?
-			   fa->fsx_xflags_rw_mask : FSX_FSXATTR_MASK;
+			   fa->fsx_xflags_rw_mask : FSX_FILEATTR_MASK;
 	u32 changed = 0;
 	int err;
 
@@ -596,7 +633,8 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __user *, filename,
 	BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
 	BUILD_BUG_ON(sizeof(struct file_attr) != FILE_ATTR_SIZE_LATEST);
 
-	if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) != 0)
+	if ((at_flags &
+	     ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) != 0)
 		return -EINVAL;
 
 	if (!(at_flags & AT_SYMLINK_NOFOLLOW))
@@ -608,6 +646,9 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __user *, filename,
 	if (usize < FILE_ATTR_SIZE_VER0)
 		return -EINVAL;
 
+	if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1)
+		return -EINVAL;
+
 	CLASS(filename_maybe_null, name)(filename, at_flags);
 	if (!name && dfd >= 0) {
 		CLASS(fd, f)(dfd);
@@ -630,6 +671,17 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __user *, filename,
 		return error;
 
 	fileattr_to_file_attr(&fa, &fattr);
+	/*
+	 * Caller doesn't know about masks, so it also doesn't know about
+	 * xflags added in or after VER1.
+	 * Zero out the masks and strip VER1+ xflags.
+	 */
+	if (!(at_flags & AT_FILEATTR_MASKS)) {
+		fattr.fa_xflags &= FSX_FSXATTR_MASK;
+		fattr.fa_xflags_rw_mask = 0;
+		fattr.fa_xflags_ro_mask = 0;
+	}
+
 	error = copy_struct_to_user(ufattr, usize, &fattr,
 				    sizeof(struct file_attr), NULL);
 
@@ -649,7 +701,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __user *, filename,
 	BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
 	BUILD_BUG_ON(sizeof(struct file_attr) != FILE_ATTR_SIZE_LATEST);
 
-	if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) != 0)
+	if ((at_flags &
+	     ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) != 0)
 		return -EINVAL;
 
 	if (!(at_flags & AT_SYMLINK_NOFOLLOW))
@@ -661,11 +714,23 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __user *, filename,
 	if (usize < FILE_ATTR_SIZE_VER0)
 		return -EINVAL;
 
+	if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1)
+		return -EINVAL;
+
 	error = copy_struct_from_user(&fattr, sizeof(struct file_attr), ufattr,
 				      usize);
 	if (error)
 		return error;
 
+	if (!(at_flags & AT_FILEATTR_MASKS) &&
+	    (fattr.fa_xflags_rw_mask || fattr.fa_xflags_ro_mask))
+		return -EINVAL;
+
+	if (at_flags & AT_FILEATTR_MASKS) {
+		fa.has_masks = true;
+		fa.use_masks = true;
+	}
+
 	error = file_attr_to_fileattr(&fattr, &fa);
 	if (error)
 		return error;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 896c03e5bab4..164d8273d5a5 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -3,6 +3,11 @@
 #ifndef _LINUX_FILEATTR_H
 #define _LINUX_FILEATTR_H
 
+/* Version UAPI's struct file_attr based on size */
+#define FILE_ATTR_SIZE_VER0 24
+#define FILE_ATTR_SIZE_VER1 40
+#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
+
 /*
  * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
  * flavor. They must NOT include flags that are read-write via one API flavor
@@ -42,7 +47,7 @@
 #define FSX_EXTSIZE_MASK \
 	(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)
 
-/* Flags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
+/* Flags supported by FS_IOC_FS[GS]ETXATTR and VER0 file_[gs]etattr() */
 #define FSX_FSXATTR_MASK \
 	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
 	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
@@ -51,6 +56,10 @@
 #define FSX_FSXATTR_SET_MASK \
 	(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
 
+/* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASKS */
+#define FSX_FILEATTR_MASK \
+	(FSX_FSXATTR_MASK)
+
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
  * ext* and 'fsx_flags' from xfs.  There's some overlap between the two, which
diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index faa63d0b60d2..7347efb3df3c 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -191,4 +191,10 @@ struct delegation {
 #define AT_EXECVE_CHECK		0x10000	/* Only perform a check if execution
 					   would be allowed. */
 
+/* Flags for file_getattr(2) / file_setattr(2). */
+#define AT_FILEATTR_MASKS	0x001	/* Advertise knowing and being able to
+					   handle the struct file_attr fields
+					   fa_xflags_rw_mask and
+					   fa_xflags_ro_mask */
+
 #endif /* _UAPI_LINUX_FCNTL_H */
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index a13c7b32a1bd..d402db1a2254 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -225,9 +225,34 @@ struct fsxattr {
 	unsigned char	fsx_pad[8];
 };
 
-/*
- * Variable size structure for file_[sg]et_attr().
+/**
+ * struct file_attr - Variable size structure for file_getattr() / file_setattr().
+ *
+ * @fa_xflags: Bit mask of zero or more FS_XFLAG_* file attribute flags to be
+ *             set/unset (in) or currently enabled (out) on the inode. See
+ *             :ref:`Flag Reference <fileattr_flags>` for a list of flags.
+ * @fa_extsize: Extent size allocator hint in bytes, value of the
+ *              FS_XFLAG_EXTSIZE/FS_XFLAG_EXTSZINHERIT xflag. This value
+ *              suggests a preferred extent size for new allocations. (in/out)
+ * @fa_nextents: Number of data extents in the file, read-only. Filled in by
+ *               file_getattr(2) and ignored by file_setattr(2). (out)
+ * @fa_projid: Project identifier. Used by quota systems quotactl(2) to group
+ *             related files. (in/out)
+ * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value of
+ *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred extent
+ *                 size for CoW operations. (in/out)
+ * @fa_xflags_rw_mask: Bit mask of writable xflags supported by the filesystem
+ *                     (out). Bit mask of xflags that need to be set to their
+ *                     corresponding on/off state in @fa_xflags and, if present,
+ *                     to their @fa_* value (in) ("flags that userspace wants
+ *                     to change"). See :ref:`Masks <masks>` for details.
+ * @fa_xflags_ro_mask: Bit mask of read-only xflags supported by the filesystem
+ *                     (out). See :ref:`Masks <masks>` for details.
  *
+ * Note: @fa_xflags_rw_mask and @fa_xflags_ro_mask need the
+ * ``AT_FILEATTR_MASKS`` at_flag to be used.
+ */
+/*
  * Note. This is alternative to the structure 'struct file_kattr'/'struct fsxattr'.
  * As this structure is passed to/from userspace with its size, this can
  * be versioned based on the size.
@@ -238,11 +263,10 @@ struct file_attr {
 	__u32 fa_nextents;	/* nextents field value (get)   */
 	__u32 fa_projid;	/* project identifier (get/set) */
 	__u32 fa_cowextsize;	/* CoW extsize field value (get/set) */
+	__u64 fa_xflags_rw_mask;/* supported writable xflags (get) / flags to set (set) */
+	__u64 fa_xflags_ro_mask;/* supported read-only xflags (get) */
 };
 
-#define FILE_ATTR_SIZE_VER0 24
-#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
-
 /*
  * Flags for the fsx_xflags field
  */
-- 
2.56.1.dirty

