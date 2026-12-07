Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687549;
	b=vFa5UX+3JzeFSrSG39ReBF8XY/oHyUZG7RqTQAJtnM7dIiIjY8Nd8Le0bLHvHaIap0L+
	 Mq7WdlSWvi+ZxXXZ7kybyIRL4FKN+vgUuIPvSyHmPx2FYfv2CGcWg06XWLdIalgzeW3oy
	 SxY3huCnqpJtZxC8WHEVYztDKQJxBn9VxyKG0sZnSt7Z6tl4p+qaCBzbWh0Gev6e95UL5
	 v+3wz/1NAP4Ee0dbIR57aMbPb31oc18/9mhodXkWEpNmpww9+AcV+4kjAkNEBiPHzg9NE
	 cSgNS8zB0NKTAyA34zZYY8PpmotfuJvPtOib15SdjkwwQsomXN+W16ZJHSgFSWG4qdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=2a0h7ha1/O02BTmcFtXbvRJ5K8ZZncXLcXXi/+nBoLmc81NtH0Hqwqq6wHlLsfOMOQLa
	 3um8HbEsCoBQvNBLX9kT1KrRy1zjtTGX5Ci3K2nxD29FhcEH7oeAXcUIklctUgJ+Bi/6Q
	 GEIUGaPgeOc04KlQldJGQ/slEIR6f+6JO7YW/JCI77213dSzrJ1ZWkN2ScwiFPl677lhk
	 +eDQ4c1zx4cJCEJqc5e/K/qhwg8nIEY2WCmL7mFxjytzjJASNyQyY7OP9PVbvsobWksXA
	 IKa72cDTpawn3I6vhaXrCculrqxel03XbxXEHob+9ZD2WmUIohaSb/srvnNoNZykRzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CE260A2635
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CE260A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1774183f8f.1
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687548; x=1797292348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=nmnkAw0sc84TmUXzIB5F2oqaOe9by838raqOptigHswPstAinZHHSt/B9q2fdLHNsn
         x4HCMrYKS4WS4zdUzmI+I88CTV87B226TOWVXL1yqVN2tpO9HZ+VXfYECXPchXc2SZID
         Q5arCvyCGJKcqU1qRlnwl6Uk0vxsgx6MDujPc8tSGUL2WSSW2FR4hLVyzrUTiqRyLZRT
         HIfswyOFLn76Jb3YtunB5jGXREOFOmSk5i2jqj6fqST85L9Xii0K2QLFNwj6yYa4moZn
         lMhFg0WaZ8BjOZVuMhWZUzHV7NeeYKWiwjcoBou2cIctL5KyrGaA3mDp9Fo0aDzy4whm
         kQZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687548; x=1797292348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=nWvJ5kRk0y+AkRwzp7pAQKRu4JToSZ8H1zHR37mC9bNmGE2FQZt7Tgqh56/cqBRnEb
         EiLFdTAm3VehuSrvqWxylrey9jDkGld5cOFqKBTU/BMI1/k4jltJzbzbWUvHxE/vdy+z
         PIay5SI7oQiumzSzILwAZTZyjZ0T0iZ8m2WDVcsL5WNtQW1hQrx/6UXEO47SCxHn6fD4
         3NBp9hMiIq603jopxKmtJ8f5VnqMzYJuDaAe/VctDV1sXMmsxmOl59Z9D7VvbRPSqUfU
         XEwGmqbwIpXAMt7m6HadfxcGI3WmSpduAh2b3n8aWiqEveDu+eVcmWuO/M/Q55uv9Uux
         SGJg==
X-Forwarded-Encrypted: i=1; AL+hErHoMu9cujuPQR/NMB6YDuevSb1kFN358F1XACdnUCrdINjD3xEbCLAlpiijLORCf6JHxqcwRljBP7p+vw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHm1rJY394qR9br8UKA3LaIZkw48MdzeklVAVbRpPCNEaoa0oPF
	PD0KxX0yB3GQnrG7U84fmhdMfnGW0HoWEiuxUuVgwZ1rHfGMfiihJtPk
X-Gm-Gg: AZFdTZcl44E2q67UQxqQ5fIJdr6MKOAuRJ6QsGsUVdwi7AiF8c41WvXCgiUInlMZYyT
	v1FVDRAPADk8WOPTEsRQQK7svriPv29cKu6AhKmlwOlM/4kZ0PAChV73xggGuY5oRhrykNup3X0
	usXhhsDDZYMWXSEKutPFLy29AnWnNuS6hJKyNTttVagOHGeOmQU63m1IA4YndpDV7C1jPHjeWas
	A/7mUhu/WHfO1UpZaGoTlp3EAsad0k+u12hgYn/DHP38LQKtF0Loo6hToLkAMUc12oxn+cuaRNK
	J6HegWB7BFAPIXDc/+Fy0F0HveDgyip//F1Uxw+sHD4AaWgym5TDmnynmfHzdhVTxszRnTY3Glg
	mQuB0UKv3SlCR0ETRPbYkwwVyxk7BUH3b8px5BHBVJPn3hJh3J2MprtNCvcZrpoOnyk2PpEbQYe
	Byafvyxky3PZ5NbsMMP7E6loSWat7wzMapBfCmR29oM5jyyUtei/V0vNk49iZcgOuYMK9ttXMFG
	xDgIrJeBRZxYEO8iVAxosiDrVskzTUFGOQMjMk1hGYMRKyGGf7MFNcJoniqd0Ogtc16w8X6ON73
	33HAIQyVCJbuBoNLDv+o79ox
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr16544403f8f.33.1796687547583;
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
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
Subject: [PATCH v6 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 00:51:57 +0100
Message-ID: <20261207235205.2180813-5-koray.fra@gmail.com>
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

