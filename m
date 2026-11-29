Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920212;
	b=Vemt6HE6g3qv82ILLXqOVTIBVnyPo0vjDYXV3mwPb1v4xUgGPQL38Ikcq3AjY+4f50n0
	 yUQWTUuKbTlkQ+VfaJrQErATr+8gRwRyQKIYSPv/6PlfVTyXNNypPCVbRmhKy+zT/RONa
	 S/xj+4H0We4It6MXYuhIGqYFt68ULBgzkBRWzN/wO/x8dbfrt7dF8PeM9ePYovwcHj8Ti
	 b6FFkyBSn4LKxDxcbsNU3kib0ijeumIEOu7PIwVT6JDeo54DUej8awBzfL/I1V+L5mv53
	 t+RIwgTqZHqVXh4C281Lh9NUqXxcSHJnbT7/FVoMP86EiXOIO8uV7gxUtbe9q+okXZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
	b=bsWvpNjWyngHeef5uvpQtO+PRegm8M8BURXCDod2AVFD1AD45CkD7MEim8AKjjmkIPvf
	 idnZleqFdhW14MDrsafquP8RHnISEgRH5W98dwdB2MUzHra8iJ2/AIvMoLnd/wyDX7pB2
	 1TOeqfXi/+Wt+BNKbFY5YaKMlMxblXEHx2Fh1S8vZ2Asl+k9qKwEQWqm7NKlMQJdR3y96
	 Jle+lQ84wL4OC4yvSBZtK2p/351ZbI1MIzrtZDP0hBXBEewqGjhPjaXzjIp1OUB+h7G5d
	 LRZn6QAf0SyaqKM6eo4vYFSxmjXftpYrg1gMnbUG5Yc9wosWUnBDwqU71i0AcHT2mdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B915D606A687
	for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 02:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B915D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so95159775e9.3
        for <linux-btrfs@vger.kernel.org>; Sat, 28 Nov 2026 18:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920210; x=1796525010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=0fSQRdE7qkwEoPatP0uwNSzPwAcK54OhJ7HG6Lsa6xE5WIHGK674gIWkcgdBYFh9Co
         uT825bCjE+f2QDnx45FLOQhL3QGAOWZv5m2epeyCxL58fVQZkeJ8Nt2OIJ7upmBopfgc
         bvVmpcCQGr1JyLejGGhxtT0Nf7DwRvmuJLDqI6EoVTsyxrI0ia6ZqlvHJHaAzF7qoy8e
         kF5KaoYQG44Gt3xvCDxl60rvQhico7bK/zbXfU3CH+DjGumhTJq8eLTJuCxNtkaWBoIT
         NSwWE70LcabHGd45eLsGL2DEUrpoFSRDwK0f4U/0g/QxGLXvoG8WNnLI809U5XNQZHxD
         Vsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920210; x=1796525010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=iQ59FHcNrvgX3XxZ5IIVMkFG4foSMpbHZXaRT09rRpL2SPZoNKfIBkJUzOdfahVucw
         IKpXl1Mt72XAsyDZ30JysgMWlXqTmqshuRrsENq7lUUfSFTS2057RK4EgdJmNQPedsIW
         CkmLcSL/o1vODx+tFq7S0ID9BMKSHCjy4BRIKc70YDSk7QY7oQ9pFY8PripadJdKEf0Z
         Q684dq1vNhhFdGJUcDUhfjoJVotocUfzd6Mb0vk0Js0Me5vYQI8TJep1sddaCNIEAMJa
         aGr/adfINrd+npzCJmiDO8IdGx9lVCYXPXEr94y69QzRaX2+lZL3KvkTsRO0OCyDreiD
         KFTA==
X-Forwarded-Encrypted: i=1; AL+hErGq2u2qa7oIlY1ClbhB7wnR0ymwh+ClqAmS7lFmK9UbuZyCD7K3n+vO3Gbi85d3PLSSUUBDwmViIdZbPQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+J+VA5nKzAKifFh9bqTp08dTUt2tRPF8y/q0wW+TCbO3vYOft+
	cDHGxGnQr+KQ+9gOhlvaF776WkBuDk4tTScjDheIuxGE8iDkUPwqWqiC
X-Gm-Gg: AZFdTZeeFCmryLs5aHMAGDR+Qz2q6awg1EwhaPJBMDYeuR15w4p2HY9qJWPp++5oF/Z
	xD1dW4PUEIZbPJjaycAh7mrBK6Uwq6SD5e3+8eLLwor11HZ8FT6d86Ny8jyl11KCUV2whLwRG1W
	JkCJwzdvxNTwQvrcfSWi9YAZjagtKXP0y2QTiS84Zr75RY/+w5hrOIJpIqd1Lkt+mSTV/1aynbU
	rBxSurryQQ6rAI3YTbxxqbwY8U1tuNQ4tY/+KhYEDWsrQPtq89KONmRgMP1+BvBagxhQOwgQ36A
	Bpp/Cj361Llpc3tTudKqiIIXCHGR6MhChOhboKWcly9Y3seZkdLik/jC9I9CX+aJnjsafmWT3gN
	nw49RsDShxl3ClAhkJQVsMkoK7miGrcC9kBzG5VZfdhxdZPs0OSG+1PZYhDfoRhob8MEtL8b8/F
	d7gCpbIUixddMJd7mn8x4qm3mJQxdTHKb9xPPFh+kdBRr1d+swd+mAJzULugtwQWUCkxORT3wG7
	Wc04JAXcsWB1qcE3AQ9/2iWMdWwGHtORVI54ckFVH8q2m2ZDUehwcpJLd9RxL5qrEXaugHGnCTQ
	22Yb7xVun3+ddVtXNHjtThsNpZXFxHyDEdVx7Im2g77nVg==
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr622456625e9.21.1795920210127;
        Sat, 28 Nov 2026 18:43:30 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:29 -0800 (PST)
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
Subject: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
Date: Sun, 29 Nov 2026 03:42:29 +0100
Message-ID: <20261129024233.2361718-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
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

Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 833e03810b24..40d6518f1d8e 100644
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
2.56.0

