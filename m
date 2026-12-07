Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687544;
	b=t69WMbQE0A2CmXdpmQgIJGwrR+R9ThUSI87BGoku8pks71mAJlLc3QQdHfmr+pX0EgP2
	 aT/S/Z+8iSUmzrK5jJ9jigUOYZp5y+fUvQa1bWk0Oxhcuzk07qkVKM8E6CMPG99imBowL
	 jFWHV1db12fGPR7hAxdidi2QjfPGaJL3InIHNHWdk53At5NTPL3lhVf2yN7/4USil1VJf
	 +XGigXA/XQwHi64idN9iMiOmUMVfQQZ9wTID/v1gd4OQHfo0tPKc6efq6NRirNVAlXCBT
	 pzSf/VlqWYD8yTVE+OZ11BKzX/4Hyh8CSItB/hddx7cOAcRUBCsAYBrfzJ7EnXcPa4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=GwI3jRYHXZuPEkFlPs5fRPmVJzTdVPxqmIFDSfCrZdz77Qiettghe7wPkXuvI8LuzHAJ
	 sQJGp8ubQT2M35xxScqneO7ol5p7fXCi4ALfWFLLOcfArx+OX3SnQBzElvJDiEATsRhvX
	 6LK0i3hMkLrYdFPFbV21I9AJzoovSbMxE6MrF6Fo1r1R6FTDhaask5fi+MVRMYX6psQvi
	 TtE2DV4OXG18i5BTwLZljODhqBzpNeOJA+wAI4A/zdSSmlJDSgZ1c2aeU4uNEdyB4E/OS
	 lisFdo6jQcpT3UmjMX/gsIL6SP74Ue1eEdUsRgXf8/HsfumxIcZY8ZuCTPGgqSALeWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642E6606A69F
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 642E6606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so30715695e9.3
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687543; x=1797292343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=sZ2LuH0cdc3eTX2n2l50+9Pr5nX7rbVDmP5CUkOxpOv/2s3aor4lkWbhSeSPYp7QxL
         EXKy6CGDZSvMf6ZuS681o+yYhe+2T7jqhAUv1IwKO6+OqvKu5e5pHZzGCivmO1OU/LYn
         Um9ogZBePhS/1/Mb79x+pVmmkKqsaWCAH2JJFXIl7tdFv64Y646ZOyXaK0pAspLWsVDC
         gG2R1bveRpVXJrNOq1H/E0euaAbDGK++qRUsJsmIJwt4x1dhP2oz8uI8LOVHykhLaPX0
         cNIhSlOSsW3S+3p+REyg4F7uQnXNnjiEC0e02dwTTBrcTsLmCy5yjcJZ3W+/k855r6KU
         3sog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687543; x=1797292343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=Zj1QBU5DQLvz90EXxmyeYok042rZ6JmeSev+PHbiGyEWvxLty47oTnURsUDZGUu0rn
         JLGG3WI7ewDSz/5iuRHGWOvU1HDlWYRT9PZFI8L7LSADw/mX1tpluSSoM1MofPkHuUx0
         7zSkf4wGyZu+M8o0PmF/I5Lu7DczfUKXcI0piaiaVQzzyv/pVhXGyEN8kS8f7cX/akPk
         mnPqddfk0SHXSWB8VB2F7lEyV5kNSNhni0e9vPx8oKmAa5HRtkluf2AGvpXCw7F9TmSZ
         WqgNAWO81ISLB9h7zQaGs1CycLoBAgysZFH6Hvzz2KNjnmiNoDD040qap2iFzxXRRwfI
         Ievw==
X-Forwarded-Encrypted: i=1; AL+hErG1DHDsXCo3OaXuJVyAijbYE1VOWao0R1EfKEWppMPCl7Idt0J42lDRTG2nXI7bayOEXi8rtA48EqXGBg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+a1qSDGJ48imxo5XMWj9aE8jzSUg/+f2RYyq5lwUPa+IMVyEUz
	r6JzKbaUIy+aP2pD/VnMgC0aqCxgXrWjDGow0YXXOo0lIfgHM2iM6KsE
X-Gm-Gg: AZFdTZfTczjICt+jl7a7vwq88BaQRadkg985xRmNKCbSSFb1vO2uoXbJGJ5fiAa6dbA
	GespdMR+3zCELeWJJeZwmUaxUz7l5cLhQhQ6TR6LixmEhfCE6Ixvn9VTb1mvb2l++y1gaqlXJmn
	68T0BS3o75uWHxls+pDNfkTM+EMaRz47syJFEjM/xb5afSReT+u3rt20ERPj+tM+x64hG9aooQr
	agwJBArIcIlv0l2gjs35hZjMK5XB9y+sWiqZu60svncoAZJj6oS+9KPxPUZtA3t6o37RaaKqlFF
	VsXCJlIBAb1OmE1Pm17zFJBs7e2JyV/DeO1xitlvO7/rOTf0B886i+XdZEpAL6YzWss5Rv/SA5z
	n5nvX3vhm22YQnficn+J4MPviOcgNKyjECOMvHi1mG5ch7EsO5e6FjK4aB7hX/zzi8JyxqVDpGh
	SqbMgP9Qez2OJuPAzQXpyEAi8YpDJqfxBiIpk8ZSH5VJtpZEyG2TEXoY6guuCpyfFCpyZHx+t1S
	q85AAJ3/N9Adj30RdpJ5d6BvTIQS9gy2S2ZCHwfkc/c1qHMmZTdal9Fn8GHmPWWj2t/dLigySp5
	1RZwEHcKMoJYVErddQ1rwE8G
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr217844065e9.25.1796687542579;
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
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
Subject: [PATCH v6 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 00:51:54 +0100
Message-ID: <20261207235205.2180813-2-koray.fra@gmail.com>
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

