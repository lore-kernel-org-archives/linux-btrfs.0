Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827211;
	b=LXyjRKivScxViL1sohNDCE7idNA7QPyITP37gPxoK15bJslTVha0agaOGAgKC7j4oC4F
	 Ipu3ghKEj89575dOeG9S7H63Pdo5QUVhAiW+SKXyHQhSTwStBDq4NZmWX0Pj1O6RE5utI
	 m8ZIIraFR9qKTQ5DJL9I3fqaTvlTUR5nQJyCOMwBVjJGp0+bN6m0C/PKAIaznEU9VGOQ9
	 dpDDcqDNU6aeUvFIZBV74jO8xkdFHl2gGpoM3vKHhLnsaB7rj5XrDsXhp86a3X6lmaUrl
	 D/7fbJM3SbqV5/uM9lWe8Fxw+d4tUfwV7O3R02OtPKrrhCKEXeV3IfFgzHETquU24ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=VM6eOm7zAT/XfzmB/gm5eSecKg9t7FzFqmgfx3+hctNl7S6V0842sr9KiyJQ6TViA7Et
	 0/wwZJUuM4o6AyE3SkQVQCREYvaHcFeT6My3pJ6AQvyvcIhh5i36RxbowCT2qNeVOmNS2
	 Ym+x1dIkfOmlVTd1Dc7jtT4Exl3vI7renfyWeGQqbKl2Ri/bdjOApYezbaygdiPVuslFO
	 PSTMVKXneACkL8y5/Hn/bvYIZ7l82+w1F0RI1uglEuM8lhbvsskGiSH9QtBTx6aylBboG
	 sOIZuCmEacJjxGr4Iq91XQqnKm1v7ztw6hX1bqwh5ZSe0fkvbrhdlfAFRq5eQvwes4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVkUKHxK;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFE8606A6B2
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFE8606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVkUKHxK
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491971ac844so866048f8f.2
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827209; x=1797432009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=dVkUKHxKaLwjQLIaxAzLiGXvTZxXwCumsgEKi9+iyI5a8nSncwBvFOHe6SR04Rsam5
         jiGBR/kqSwNfa5Zd6IqzjAgUYPrzwLZG1be0uyU0fOk3sgxA9D51RzZuu4vOAyLqOMzl
         GaW5iPZLrOVEq52hcprjyLgqFfsuRTq2kgyR4wKkyONf7s5krZ6ioGBqKH0ofSM3Hu4f
         yhar/uaa6JOgXN0pRwUeK7zU3Z8Kc8Q/RJpIdO82fd0Mvw71BuIdAJ7+Ymtq3Bn6UQfz
         O55SOvcT1vw9jQfUkfqjyCsT+ImAhHJ61+jbGLHgHauixJFjOHOkq5muXRHKwB8ghf0J
         odkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827209; x=1797432009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=yzYfOrolEJT8J+EB93UA5oIEjOW3dDEk3u/z/Z5n1q2KmCWHpivsjhSbvxctG/aO2y
         Wkmy/hzUc9bKvzPFOqf+seGM62iFk6/gFxDoKAfDno0qZDKghbfx0GHS/uIk9/iYwH03
         EF8K4/aivv24DU/aEZveWpDavx2OJkxKooJjoN6LkDQab6j0NwdFB006DnNqnaFUGnPQ
         jQzX6QWKVC7c86ADaMrb15jYolb9S7kGkVIu1Pwi8TS6nhNqnmxUScGrxILOZm9kkNI0
         acHqbDPCmgDLT+hK9CSwlntpmS/ovUd9GVvq54U/ae3Dk0IMs32xBmmf8ysMbkN8KQ43
         Ei2A==
X-Forwarded-Encrypted: i=1; AL+hErGrOrYUi8IOzyr4tWmuyV3G9z8HMYuz6DYfdaQU87yltD8J+O0ERsjjSxGpU5DF8htQO4X8wLYBtxulZg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6D1dVEWAEPxZonb5JFo8mAOj7DP1q7URo1EAmVLmYqoR135xL
	kAsQxdl+bIQJ6mRohCSVJVXW6/ZsquzZzbRHMrX0GeZfsOYfIYmEZA1B
X-Gm-Gg: AZFdTZcxvbGlLyIlpwt/2PfLpRdE1dM46+L1zmljen9dH0neY4gotYlHSSz6PdSABsf
	ye/cpwBom3MSSV4pY8qexlqmTXc/lhpW+qmiO/A53fH6fyN8YU7fhQqS1RVCway6s8nWUAM18sZ
	4OWGhskRsanaXQsD9Is51LYOccSHBnU26hxziMI54wlaM0/MsNvlQmim5wp/eABs3umcV0DvYcA
	q0q8J4f9gibHccHjZlH4P6ZAQuUQfuCDLHl/LQ4HK4WWuhP4ks27Q8H7q3sPe4oAY+nR1K/ySXJ
	X6ztdhfcwKloZ+YdQ3m45/VJ1rB2tvYpSWYzivtzL6fLxzTH1aHT3VJpeeo3ZgO6a0IreMZCYpT
	BLL1PuqZXWi5ZtUsnrbNmziLpmusE7fe/ZqPuiCELwVn93Dzh+6Q0trD9zJKe2MhxLJaeDLCJh+
	aw8+ssH/yjDAsn14FFEjT9NWPHcr0pzr8dYto7imcV0dLlWuyXKNKupBuB+CwIgM/NFoRfDGHj8
	wrqDSplEPTj5cmt1Bn0JYc0Ig2kzTmXDMIHPIkoa4i27v27VcHZcQoSqcKecX6Y14Y0bwup2glT
	0ZAfRrlnfiI0jlWRDRRnOsgV
X-Received: by 2002:a5d:5d0f:0:b0:48f:db47:6ebf with SMTP id ffacd0b85a97d-4e04940beb8mr5213310f8f.38.1796827209213;
        Wed, 09 Dec 2026 06:40:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:08 -0800 (PST)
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
Subject: [PATCH v8 04/12] fs: factor out fileattr_set_preserve()
Date: Wed,  9 Dec 2026 15:39:43 +0100
Message-ID: <20261209143951.211723-5-koray.fra@gmail.com>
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

