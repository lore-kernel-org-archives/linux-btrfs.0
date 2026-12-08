Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751984;
	b=KdxkkdKz4TVaPmzR8BpANAzrrUsOI1RoDlKsssqpIBqlOgqRytu1Ue011xE6jYZCnOfS
	 cjzkLVWuR8CektljLNXWpqGs9npj9X9KcjHV2zQ7fdaHA9wSKtEfK+WRTD83rYllazhi/
	 s1cGsd0LQatleKFagLw3VB2cTxC+2Tc1PzBIsWFRNLYOFLlHTni2HzIgJLWygbxQG0W2R
	 0VaSkabZp6kn4h0qjqXDRDfVvza/172Yqjuq2I3PndMGBtx0yGvwwSleG5C1h+4aj08gm
	 YmLab60slY4Nuxno64o7VLyK6eBS2Gx6p2pgQ7eVVJ0s+HrTphVxyp19Vqs5Fvea1sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
	b=UWgBrgUzAaP8zEktGCBgc1YG5w4VE0SW1Xozn8atwHaKlnqOUuh0ELx0XOCQwNr+OS91
	 FrP6gCk3L1kelgpqgp0AQVOT5WsjBz193isuV8LhCkr4tsna9rbWyQaamQtgVSlW/h+Ld
	 6NApY9vqUYtGahED93iGZWaRGhWVufjrZnWY/Zns6BBOesWo1RGRo9ugg0ZuFOou653dC
	 Tsn7Ux5KGcDcP0n203Q5kdCzF8JgN5qrsKBRZCLiDG4ezcD4eBPuHiIFanaIsx+udzgDH
	 RrJgLJBBPjnJZgJWZdmfLzkCcuPAtQJ5VQYu9VOToC7eLkFDnW5RIf8aq5Xu77su9Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0aWS5oA;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC87660A6F61
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC87660A6F61
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0aWS5oA
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso40976355e9.1
        for <linux-btrfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751982; x=1797356782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=P0aWS5oAEGi47C7Q/Hpn0AxyhToFdULHC1+eE4c4vV0GOmAKmbdHBHmiUr9H866Tep
         ZC4c8NLuSNES1HtXSQjx1EZM3Oh7W9dUNs6pgx0LPTig5D4McNvNbBjOtnGL7PaJvFj6
         kfvgKxK1MQ5lKhG93ay0O8XVH/a3NKXgzlhoco0cQ14jLh0uiJYHtTtScPOPVQJeBSm8
         Np219OFlyBRwn4kTanIRPRx9/tqq+3YSysm4LROEGzzFmdKhVmn093u6PiGUzb1bkieH
         hNzsKemgMJ5ZfVSouOZI90LRE3rpQqePiYH0crf/CvWwlbIp/c4JUsa6IfHgeBAkuXcy
         oIHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751982; x=1797356782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=fN1LKEgi5K7Cc/i2/xBPAFrK1xVGNsTv3Cgs8/4Wa53ujQVm5BsGaj8GFEvolGPICX
         w7Oo8LTu28DSRSnPaQts9FP5Fo3+sKCv8wqTpQRhSKUDw+MrVlWVSEutNu+1BbNGzuVT
         3Ss9DVmiMurrVoRqKyvMvBwkvxPWfniRGiVN28y7EbrrrDWi7+NNyQsgSDaFNihIlny/
         4Eo0wbo33KDe6Ynxt/JqBzV8YHoXkGKMVkMXWkmBe3pH0vy/A4Ns9X3TStdaFxNxoNdt
         ISXbqfIvERmTeu559dxS+OdtaiMv2Y5CWl59X5cAaSE9yS6xMUzKNhAYmgIMj2fvbuxz
         +SKw==
X-Forwarded-Encrypted: i=1; AL+hErGToF6oA3PZ6b2zRXvn3seOG9tek9O2JITRVMevNDi6ZFh7Ly/E4ZueD1TqMPSYgb7DzIy6Z0Bp3yiWNw==@vger.kernel.org
X-Gm-Message-State: APuU4Z80OTvr+IuE9OfGcU0SDTxx8BDdq1WZujevV18TVTrrstDp6RMy
	FAHFFEji7mFsP78KUO56zcvFXqUQ0w+IetVgUBYQeCrYnbs6GFbE7eFQ
X-Gm-Gg: AZFdTZeR/Hh377r/yRMhKY837Bq4jJG40NVv1Jq6OSvd0BOO82Pu4Il+7+dCfRUYWeb
	43DwdPkILg0xa5HvAN5JUYJmSDcn7QvllYsDC2SRkPiwIE8wkTjf8wKzF9wZfASobwOEPmuitR9
	q2ogDIEG3orBTMYk6ThcUDbYzaph/ekwXIAhzpZB1uB9EEdX1qKT2Um0cYhd7ipsztaKd2BCVgN
	fWa/hpYNDng8uE/c7T41+c75z+lodrNStP1H5Nx7sw5pzxLBnT4NxLRK3HsXsLK8f1q6OLBjHdo
	kV2H9JYUeJmdyNjIZaVgGujNVyBlk7Dyen22pLu4qi2DP3fbEeLsY3iVWB8x4huAPli4Us4U3qE
	WtUCRU7G9HFnIxLXg3ZbgtlkP10sBEh+lmrXevaKWfwBuY5ulKZkY6cUr/eiBBkkNeueXc7RFxO
	b/UF/RW96Rvc0Q+61yJujZsJvUbp2R7VTQR2j4Krf105BqpiYO32qn8tiN/wshMDOV9owHDmKDu
	hk1KspW8Zr4y6+ijdEUr9KmMDR7ewaLuvq/GIrSUuHtht88mjUKttncLBMVgjkBvSPEETwd2K8o
	UnkKMnmD822XmOouA1TPZxd1
X-Received: by 2002:a05:600c:4f0c:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bc0ed341bfmr1314385e9.23.1796751982101;
        Tue, 08 Dec 2026 09:46:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:21 -0800 (PST)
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
Subject: [PATCH v7 08/12] fs: let filesystems report fileattr masks on get only
Date: Tue,  8 Dec 2026 18:45:53 +0100
Message-ID: <20261208174557.468649-9-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their masks on GET but don't want to receive
masked requests on SET.

No user exists currently, but it will be needed for ocfs2 (see the
thread in Link:).
Because it's part of the VFS masks architecture, add it now.

Link: https://lore.kernel.org/DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move overlayfs handling to the VFS masks patch and drop ",overlayfs"
  from title;
- reword commit message to reference future user ocfs2 with link;
- clarify get_only_masks explanation.

 fs/file_attr.c           | 2 +-
 include/linux/fileattr.h | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 1f335dec37c5..1ae4cf0bdea8 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -405,7 +405,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	/* Pass a masked request as-is if the filesystem supports masks. */
 	if (fa->has_masks && fs_has_masks)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..724a71287b74 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,10 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    masked requests on set, but supports
+				    reporting its rw and/or ro masks on get so
+				    callers can use them if they want to */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

