Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827206;
	b=OhCacKWZ2dkymKERUP2fZzl9khzPBkZkJNrvyi2QAdMmkDwJRBHaZqCnlByec+L870j/
	 eWyTzlx3smr6M/7I8GrWDNZ46Tq1izUkQdAXi9c0IC5oKhQIdaqH55X2rGHbwMYgRp118
	 RJ9VkOw7BEO4lFfdeemWqFwdndtcveFSRIxLgoCKRZO+I7hXxSfavH0OYobif87ANzzDW
	 K4RownEXLYouw6563fuhS5x2NMVTunBytcxgwvIb7qAs/19BeCkPcIjfOuDNGGoIE3Gjb
	 kPGXXNUBOoVbECASBU0BX+oNHKPNctBtChhuhUXda2EMA/yV9RdbWoXQYNOE63UwVXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=DkpqJo8BWuZ1J2SXdss1/CYtWP00QARsrBhKI3Q2WvlJb0RHAtlPMsdeD4AR6KlHl6Af
	 2ptzdk6TWzMK4ECmS/7A4cDiNfQsa7EE53pjje4CJLtCYj442ZwoMrG8ypHZ3zrCUyUnB
	 ULkeP39jX8LU6Z+s17WW/PbwiiJ0noLD53FUxzsXLY46RXEZdOqfIkBrQk/sF8/jrn6+j
	 RN02RVvAXjfAdBmO82Z81+Kp8hR2Op+6UMtu77ORXSwSvvWpXGfMSBw21jwoHvAfuRyRf
	 3KsIh9CQ2kr0G2Ghsiz9/lKmj/pnaLohgi/HsFel1WS7HTYZ0zpVHyshrgEPrFIycpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005AC606A6A6
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 005AC606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo830141f8f.0
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827204; x=1797432004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=qgveiqCC9y8wloi7sZCkLN7wmIgVt5O4TilhdUei4+ujMzMVygtrQLs149HXEIMdza
         tJEFfPDc56WC6t9OXAZp4IMBNj6M48nrA7fFv1us/cHU5I7OSydQoCHE24DUxnYglg2p
         /tRzLWUJpYZgGno5/9yt90KuIa5pbnE3PUzChy7+hpw8qOd7oZpeEUEkNqt8R/MEP2qW
         L13VSfqNKVWpasEVd1mdLM+Qjn74XmeO9TFtheTUaScYclXfEeHCWL5uX/B7PLn1RwhB
         /xlH8JgonH2hyIiB6Zt3t+74ttowg0ybH5EHs4c0zGKgSC3gkv4t4e74/CEHjtUOmJVH
         brIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827204; x=1797432004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=Cg3zHrjTWCRUqEMU9QHSC7V8+jiRwldOreW4y6TaTZAmeZMWNsRxX0d0jPzptUebpA
         wLsbDfSJFqwZWWvVxprmZnSh9xAVm4XRNVQwGIMrZ2vaMvJP+5GD/7ygOLn97o62FuP9
         wZ0nK6A3p6M1zGl03wP4CSDJGE+t45BaRJkXXWrBiYuSFCtDb9MDXTx3i1UlRXPCnLSg
         fBx37RwMLMvxNxkGcyusktJZWTMkQR9eFTTxd4+JFkqTHAJTzNHOehCOL9/VQ98EjF12
         toI7v2EvPLdpJRKAx0XukuXzWxChT/4NMul5G3RhlCG20HKaV3UR35u7nnonEtgKe4D6
         otgQ==
X-Forwarded-Encrypted: i=1; AL+hErF2cO9LL5a5uA9OUm0VOHtxQO/SyD8hoHF6d9Ed6yvThO5sfHuR9fdZWDHiGablgXPj4UywRDgXRxDOjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFT6kkAr0NiMRc9LygNfxB9ymFStq6bJMXPvC3cixB3KoYsPspc
	0RPClctR692L9oSIuEebsZMyl3b+wCDLxlfexSg84xw5qrQUu8pxMbon
X-Gm-Gg: AZFdTZcnf3UTOXESzNvyK9zjdKMvzyrwXfC5DJmXVu/cQpQ8uJKuT/IIEJxsQYRlkDh
	cF5YZqqVMFnWXRWX3oNpelKto+tTjr+eWPROb8a3dI6U1JBloQXlCaySYDymv/2SMdVMmiVt3mC
	KEyV7dnaTtHjC8KhlI1tEsQHIyIg8tCdOkP3iMAh8m8S123xcVT+knYtgpa7asLKvEHlT0QRXzB
	QhRrgwtezIW7FKlqhpBSvVoclPhR8JPdRQ8JM4Y8dHUvBFTT2FOQ2YbAlJnMC9WRWjtRAj7uuTX
	vzmk0H/I7UYUdT7+Kez3zGhd2YVq6e4Gi1xANuF8zpPwgPHLhtb2gbYKajJpLl4SMcCW/HWphjF
	C8LJFUHKpHQZPTNTd53Mq6P2dH8bpreEcagOYf5XOTRjE0yDWlHFOBc2dQ7KhmA0GkJn76f/3Kw
	aGrqxoF1mBbIq6PNG91bz/40+FF2r397O2hLWcYFcAEOrXBempwsY7scmSxgrtbNSWXJDvIN8Yt
	DfG43+f5SqFlvodfyyY/jsOz2jp23FoGyWtz29qhg85mXOtSoRLi0a3JsUw+4epSevgN6+awd1X
	E7zfC2WsvFKc6x2+LZX9kIPz
X-Received: by 2002:a05:6000:2601:b0:4e1:7594:a89a with SMTP id ffacd0b85a97d-4e17594a8eamr883866f8f.2.1796827204242;
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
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
Subject: [PATCH v8 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  9 Dec 2026 15:39:40 +0100
Message-ID: <20261209143951.211723-2-koray.fra@gmail.com>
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

