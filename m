Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751977;
	b=UDkBSMG8V3gp03VeK9UoBJdIRVal4Muo71uXlcSXSEXLlm+q4LNpVrRDgiuJYQSj+Bx5
	 d4+qYL2U+yQszTiIM95dCm9Evj1f1JxXgZFJRgcnmBJx8EQW/sp5o9JQ/NgvWpDbZR1zl
	 Uy//BLCCGpsMUQyYjfds965AGr2jBhgxlYIdMjODr12dW9TYnYp2Eo552oGgPA321hr2v
	 nS3tTrf7GE1GAjs81ppJICi6Kpqfy+ev1N9rlhkndTe/R7kBpeRrQxoyQW649HIMBCMQf
	 2w2CizvskuDOBzhpH1Ws7c9Mat/QmFOrXFJ6+6PF+3TS3M8XVf360Kq0GUIeX/yB0sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=ViEMV1E5//OK3SLBW3E2hKWfr9ZETXwK7I/PWhByP/MgLG2PJeKqddcwIBv6Fw5fFKaq
	 Zyz4OMq9+03nnBJWFRLPWq2Vn/MAEm99z7pRmOOpBCwsAx3HiT3kFMAvgj8MshGe6ZfbN
	 f3wK2bj7wzchl9ySiHttUH12jkYF9uwbi+N4qnHIxuYCKFyepPrU6+cLBFK9+L51cH2HH
	 DVTg/uH6IcyptngtMYEAO3Q8QCGcHpvPrIJ74XMmzODbbzwqnVBvpfP7a0NYhFaG9I07F
	 8C6L14wmDeD1EWiPjqkRH/IZgjccLOY93QVOfb+xd3rbbnGmmh/jT0ytsSpai/CeW9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9ED60A2633
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9ED60A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so52644f8f.2
        for <linux-btrfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751975; x=1797356775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=K8haDZj9PJVEwm/0YYNzGCqjfW9ChAznuDICbmx4lymZWCqQ7j1jAM/K8dCw6eWvuT
         vnmZIAOdBxCjv6s0ELcgTGZvk85r7iFD51SyrCYdDpUua9wxyfRCgUeDkrW9yLaFIVFA
         JQm5B8LwkLpwmSvfGdb2U5E6+L4IVLo4pFDj/STdt2aQxQebL+unmgUO6sP0cCEirGUU
         K3SoonkDhDHw8ImDKnJjDWEtxdqjTBb1tvSIyNTq39OcAciaMrW7qVQUa0SZVHv5NWi4
         0/0f3eNd6mwPu5/cbW3P1NCoiEUTyPwdsP7sz+M7OR0bCihrdA6oXW42KxT5SolNb5ue
         u4Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751975; x=1797356775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=aim46XqfGVG14xqQ1dhQPkyFkqeCpkZT2FxpSt1Ac08ag5YD0L7Y9zlU36p9q7L3zp
         gsFlKcU3FVzRIaVtQkHhgaFgZbglmz21ufojXuaObxX5XnJ39KntnbnsHczX6E+Ow8q5
         NIB9nsLkbV2WCaamvvPmW/u/8iza18IjA97xB35MVKIbOwX5lHmhwR/hoHZtauGR9qwT
         ljHcQKsst3ye44qD/XwyqPKhgFYfPryq2oWwr9RBnSkHdMuHEG27rjq6AHVDXjqjrpsd
         kgG5JqGZqlJ931e4kTS/2JtgIgrs9ktyH6fCEuP7oQJ0u3EkaK5jBZYhGz+TB7mdS/+a
         gZGA==
X-Forwarded-Encrypted: i=1; AL+hErGOkiNCPTmsdKehTVYy8iGV6FwavkCiVWNyLXixImwvMb1Nf5tgjnCIeL38yFlORjn43sIb9vbmk88uoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFLjpTfKaWGEePG7E7i6HZ2TC7PVbbzBmyoLeAdtcsYT9RuxHR9
	DqwOxMH5GQ0VTPTonMyexpjinvJkp4y7DVLQLGOPc3U72gmtYLU6Gfku
X-Gm-Gg: AZFdTZe1KoLfPd08GAr9CaYn28jD6Na0sOm30tzk/z/NpOESTNg55D681uFnYLGRfi8
	QqbaoN7ngFCTfRNRthHEdLNtZeDvl0fd0tKF3uX+lR2AZem0ST7I3+8TSYzqAVq1syU/r8VUrCn
	KMVfW4goRUYNJcEYuh/vUnqoVxz6WzZG0ayALq43Ab6XFeiqNwHS2YtaPeVlTin8oVvmxkgZBew
	6Crshg+Af97OfYwFACFAy1U4gR4vWJrL1PfrYi4XSg6Y1kD1p2VV+khBihOiwMnFo5hHRLyvuK4
	CxHKfCJUHbzei2R+ubE28di8UeYC9dhZU+ogG02w3ACsPND8pScQkk6nqWIP8ZiVGe+gpJx9bg0
	1DP2RNIJujrdOANQpACxqHkFfTd97TqovmfTeOH9Kw6Klfepz0GZ+Nqj9Z5BovzQ6pp59kUcyJN
	T8hS3D7T7kU2/lY89pUSgeSvhYeJPfFsSjB9w+VsWY0zAXf7FDmoe1V/OUnLMIuyu6Kt7sdCmXk
	CTFvNMlJaV+pnsiYkW5JYgXctVGfds7skq0+h46Jt0B2aXeoTmr5iN7wtyncpUFnwpqFxXx3Efj
	F0Ai9MKQfHW32lAUw/BLj+o5
X-Received: by 2002:a5d:5f41:0:b0:4a7:1fca:e52d with SMTP id ffacd0b85a97d-4e04879836fmr128017f8f.9.1796751975059;
        Tue, 08 Dec 2026 09:46:15 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:14 -0800 (PST)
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
Subject: [PATCH v7 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 18:45:49 +0100
Message-ID: <20261208174557.468649-5-koray.fra@gmail.com>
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

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move to the UAPI masks patch and update subject;
- add explanatory comment above fileattr_set_preserve().

 fs/file_attr.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a9a9b1c0f1de..f814aed6668b 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,27 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+/*
+ * Preserve flag bits/xflags values already present on the inode that can't be
+ * set by each ioctl, thus they wouldn't be preserved during each ioctl's RMW
+ * cycle.
+ */
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -290,15 +311,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
-- 
2.56.1.dirty

