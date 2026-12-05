Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480693;
	b=h5jWZyRDfXsXDFwKIrI9gC3UO0lBU+XTd1rmc8YIG4FOAXYOy9hkiBQDBlpD1zmkhAhl
	 zLsnO9RqHdv+7SAyi4JwXrudU7ocjNuoizRplBqMFWcYQ7Dg8tJG+qKeai0WfHBp0sanh
	 sMsZfNe7fUoNox0OTgiMeUGsOj2Ud+3b+FRTpqdRlZUeAoqZQ13GbQSlsxHjNAnWtoVOz
	 Hhg0MqD3q5FVgkZ9HOO812JGkCNDEhnSZ7Cp2oBSwvC5ub7R7TWqOq773fmSSYTXD+461
	 DrQLRqZ07zVB1b/bYo0JB9HtSc2+HdlNWWOea2aXg1YR0h1Sa+F7109nfMiGg1NfDnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=vpGU8YdHdeYtjFo6i3gzuR9D3HqNkmeqESu3caTLvQ/pTGLqRx+KKSSMjonR5cQtkIRt
	 J+zY4+OHIZvKEGkRbawSArhUYshFpUJVivjbpc6hG9EZdmPUQgPwQo1RnONzx/gDrrYvc
	 9bPfwRJJ+L+rtjb0mhy2nSt+LMhK1esKYfSND6897kbOlrCEzLNuzLanJUvvtChytE+sO
	 2nXoWlIY8b+Q1nhBPxvXGq+RSNHZ9/Oi9zGQ8Tw1CMnXWgGIrUz5zxGSk4KMNC4Dj8JBm
	 3eirmM0S1wTfry/Zrle0qy8B/g+1RVArFzpwYWylq3Y45wWDB1qkkr8xg+kfHRG21zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y//Px3HH";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5435606A336
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 14:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5435606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y//Px3HH
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso746326f8f.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 06:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480691; x=1797085491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=y//Px3HHdFWz3y7tZIO4/Oj/6ovrqwoOz+qO6XargpWcsRaai5WWsnU2aRohONFUB9
         4Y/5sWR3ztaYxxNl8gT/kHdqobWjWD17hdq6aIvQeTF3aEcVJhhaiPGAlkNUaNjCTrt1
         rLmkE+UHwzMSHQkav/SILivZAyMXtReUPBC+G2wvNhloud/dGiAjmtlSNA7z+zNhvPGI
         JKu+TEiDuo244Iz+ltwHD7XsESeX0O4H027JdoGCcNZlQ5s/5vnXA+7P4jePg5fcvt4Q
         vw2Q3AWbCgDF9phliB+9ked38smzPlk68DT1e3s+D3e6ACEgp11AXcNDEekgz6iO8UYM
         /l8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480691; x=1797085491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=VmCL3pWFiGzQswXRJOvYjvmDy6NKehjmbk5cgqUlKzKEiOfPP3/0lcmH04nra800ii
         lgbQY4Ws7/7EYPMdQi73y+fMTr8ZTS/fHIrMwfI4tavYOeKGBksLN5nE+djCLWnqCJ23
         dYKbLhvZFagVpGy7ZdZ9nB7oj1FobZwxOEDagZ2patbQ1JCxrQcsd8G88CFZrHE87wpz
         JYTE28i4JiOiWdhwQyWe21SxwnKGD4hP9YuyyPfA/cS3G1gqsPg/sDLYCucenEbJRdMh
         yAp1tKo1nuRhElJK6s6dKm5frjQIzvoW2qxSfULyVRAF6oURgWW3rukJ62hK5PB5VMKH
         EHkA==
X-Forwarded-Encrypted: i=1; AL+hErGeI07sLbm3+0/V67i/Xe+K7BZAW2VE36w5JATxlTkmVQUO9qZbZ4lLGyRWrzWzwRAg0IvDfhK5NUMKVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5XJtWicAguIDTbrFyBf9Wfr9osrCqKy8dN5zjLYpQ7UKwOjhM
	8See+IzbaQj/EiUWt352aBH6pPT/RB0n7RjYz0JxXvJ2s6dUSKPRj6eZ
X-Gm-Gg: AZFdTZf9Vks/Rl8aUAojp5ZdIdDMcvQw1hz3BB4ZbtBrKMioVVtwANbr3Dy1KxGh/mg
	w8vfSxxmqFmB3V/o06onPNkpJE9VfNf09MAPmgI8Z0eATxYZ7dSX5XNyOcIIkmY2ktzKn43dTdY
	DCkW0VWOOfSSic3hcj1feNOLXZQtskODRMJmOP8GwhJM5eFqL36K+/SBLXtfc5LT1hmPKHzb6Sg
	c3hilN1t76ZKytJw4ouFLLExhJ2th3JHzI4SuZNwPHV9kAWh9oXuhtxfHGIFLSeCKy5fWkHDeyy
	3I3j7dw10FpF06+9/PBWlUS/X7AGR61v1CyMK6Fa0cGmOodtk2ktXiPeboxDls2V7OzQbjb73Tv
	8TfloCbuZUTsHRg2/jr383WeRWvVSmGoe82aH/IxV9pneiLa2xetP+8pxGSWXYPS1UAj3QgNUs/
	Eb5RT7HOjIlR30j2JG6eE5k84z1BzbAMO7HcbFetlo3DHiXKnf0PCCb/5BpnqddYb8Af6vKTQ5O
	O7aBDOz7Gb4qevZSPMFyu+eAUlrAbXvW+6Gn8yQ8NPxQTb2dXl6NfxDOCC680XL79EEIuyVUdb/
	TlvVsk3TI+RtSOK49CX0O6sp
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4d1eb7d825dmr7656366f8f.40.1796480691154;
        Sat, 05 Dec 2026 06:24:51 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:50 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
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
Subject: [PATCH v5 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Sat,  5 Dec 2026 15:24:00 +0100
Message-ID: <20261205142411.164484-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
References: <20261205142411.164484-1-koray.fra@gmail.com>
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

