Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827218;
	b=MyNBykJbvR3uJoXld4rBb0sFKKX2INXKwmJ+qQs2lxODNWy9mhouRTNQtwTMpGKCrr99
	 +9EIxOkkWfmoFiN3p5PPo0bxZ4cImzfxIMN3igtIU4s0idjyaZ0KBCXJNqI8e8qkDsfCG
	 7kIuePQXwyX+V5bCAeWYI78ZX0nj4q9OoFCbO9e2VFitMtSwLjjQdBYgJA7t1mc3Us6BU
	 LfkCD5PYr4g4Vp8YNsjXUsuopVTaXEFOnKBUkdAOfYLZju3MOEr+l3joP9aboqNSQIxuA
	 KQLCp+1vkahLepOJCsoAqG052MlAi4rBLYcAXfAdJ3vHJluTPizGZzZh20HihQ+oimw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCtqlBZg4IyRmPFznlPRxd+6XYVRf1tl2yPl+rO2wj8=;
	b=xUIvOOitWiMYeDQeyVr/TqzF5gi6IlciHg+Rv869bkdsBuNa86T9F0dHKDerx8OEjJhB
	 5HvZ42gzVMlcacmoMnaLH9F44KcADZmNdH/zm3xY/HvelkQYAi3p65WR0fADbVgyp7tFK
	 JBemPWtCF/CSI45AATdhwnLLCQgBpHgkRt495ZeFgR7MEwPii3E2BAF49/PeYWTFKKDjH
	 QUeN1TZohSZrQBtO/LMIDqzjsw9JwDHshHDEMRxC+HuFjMVup73iPBQxYIswB3D22Q7TV
	 7a6vh7uI24EJT1saXGAMVRmGCuyGIkdH8m+V8x/Z8U2oL402N7VC0DVPgZCAj4J1J5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0IVhwKu/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB338606F7C9
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB338606F7C9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IVhwKu/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so752229f8f.0
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827216; x=1797432016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCtqlBZg4IyRmPFznlPRxd+6XYVRf1tl2yPl+rO2wj8=;
        b=0IVhwKu/fmYwgv38tQiqOaJ4ZozeH1ODE/o21aIsBmgAvRoYF06C6o6PcCeOUlRJEu
         Kd/2M7lm5umedfxj+XKrQMmMPtLW9HIO9LG/qAcqDMDesrH+LekPC+UzdUebOkZ9pOGn
         7XXIYIwCXPjAMNRj9f5IhgelwYVppdYU7MFe5dBYIB5X3CIEdNn3W3gFGqe7S2MdDOrJ
         CDXZ9LuHnx7yFONaO4VVnmQkWC4Zx98/bYSf2UnuENW4Vp1Qhha4RzMhxBH9mHoRcoAv
         b6sBeG6p1qm8RRLcGCUO/9tVlooQ0dbKzO/9Alycm4Yk2hs7wVdNxrvHlo99dUIj8oAW
         Rasw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827216; x=1797432016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCtqlBZg4IyRmPFznlPRxd+6XYVRf1tl2yPl+rO2wj8=;
        b=Dbk2eY1zCHtT9HzSkAy2r4YXDqPq0QRT4s4GIUT7FVfySLe0b+y+KzbMzfkXN1Q+/a
         8e1QSEc3u7usPOlo+QfVNEQsGCTapcQicsSIdNaqSvjh8fBXhv3HrjQawmPadYpbRxoC
         QtX//SXWc6QtkYbB6WosuKW38BxCJ9lmKf1nMdibtlGdQxIEciBURPQrz5M5ExfLDeBh
         jGVFnOZFtOZGn7yQ2FZMQEs3nX+3amUX2Lku/7V60TiM9EahRpUQ0N6MyJPhNm1Iolpu
         py+8wAmjst55vsdkiiLfjc5zaIHMSkkrp1SVUQjtUKEklqE5VwaXjfzrFuPPoYwkFQ2D
         ov9Q==
X-Forwarded-Encrypted: i=1; AL+hErG4dvgaOrVBvHmbIA8AXeAOOwW2FJkvosvgJ2fF2yh+9sRz9jqDX7Ehcqal8OjqtihsKPyMdURajKn5mA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEq30lt26ypp5+Z8sBREmQSekYDyhcEU/iP2xoC4IbYcyTIr5fA
	PsF2rS0WzkCSPNqU/0gDXDUeK3gGsuxwUpFTsvjoWzl4b1xjR8NyNzuJ
X-Gm-Gg: AZFdTZdvHBKQMS8+qB4rCLPe3pt+qQhiL7N69J4dEaMG02qxHCGA+ZSdOcH5CC7MeHt
	2DCyVckKsXr7r0XgUTbkwXf/WEFk5EpEru2HjHCROj4QxUo8u0oJeH2pm/udNoG8yh3+b7J8c4p
	5Iyz+W7H0xBQMKRLpqRor/Wv3OMD3SRj9T7/n0Z8HfzoKT3WgwiWCq9M3HPjo/8yl1gGhLNiA9k
	kCL16YwGN+aIFYMGYgXOWOmQhEqg+Dh/Dw91ku0pcmiZobKQ2+YF9s5K+vNcQnvVYEKw6Nx3BPc
	fJdQqr2gZJvtgMM0LSoDKhz5C2fdJb8rpaR3FhHNXHVY4LbN1xj8J/9H/8E/KqMsRiOPCwdZMqQ
	RuTj3eiRAiAlubRC9eMbq38Ce1RxLOcsRrkyAEkXOrApE5ZSefcXK6NTYfyRsFGGqews5A2LP5l
	3/LUgEItjF61ZwFVpZTBgV0FjZJkrief7+N2wH0WB///j2aSXGcEEr9xSGSqJ/LjBmAZ4SmhXl+
	bhFbxltIamPIba9AsOOJ3MFPjcXLsKfXoCZ3BZWbciHfhmSVXjDcy08sXrd7zP81PstzuDu6UcF
	wzbBjed+Hk5qK3G1N4+jrUeV
X-Received: by 2002:a05:6000:299c:10b0:4aa:6e52:23a9 with SMTP id ffacd0b85a97d-4e0487984f2mr4190490f8f.15.1796827216050;
        Wed, 09 Dec 2026 06:40:16 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:15 -0800 (PST)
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
Subject: [PATCH v8 08/12] fs: let filesystems report fileattr masks on get only
Date: Wed,  9 Dec 2026 15:39:47 +0100
Message-ID: <20261209143951.211723-9-koray.fra@gmail.com>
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
index da149f79e760..a56363299b57 100644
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

