Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687556;
	b=QzwjaqwZMDJTccDSb0aHRS1WlHM6M/ZdpmjXQXUDdJP99tQVW18ncEh4CK3GYciA1QRO
	 1MplSpJZ7kEBgVg2KfzpL6J5jFl6BAvMuVHC9SNCDr+PeKkCktDOWjtL2NmSIvse3v8bZ
	 0Fm29bwQrbfAW2q+yL1XjouF9B55+ZznAVuG0Q098W8U75ZwEQtSayP+NPlljjPOfRoq8
	 95NEdJ3Vr0cMqqjdkpCVy0rIKZfKVFSaPhmCUofA34Od84yvxWcOFrU0DEt2G3bGUhrhX
	 7jiIIA3UArt2nN7eCjdx4vN2q1NOHUK5VoUxgPi4GcwODY/7ZAeNPE+DXvBU4ue/eqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
	b=VeJwnFA4Ayon/wR5kNjxM+xIBRE37QuQs3HPHP1vOXOPk+g0EEaFlV0xc1bWgJtwCB19
	 i8gS3Wb9ItFCuJRvkTP/zO/EOl8LX5Ag3bN+p/HEkOdHoyTJJBTjakf33LIJSwm4ivSE7
	 vsax9bu86arXhmZhdFhkT2dvD3OIoxDUJlMyq27Oo2g8akFKUV/eiiaYlSRyauTf/zD7b
	 R+Nuzj6QmhuyLlFngguiHDfPlLUhdC+SIZr0NyO5Wc6ALEFLbsWQ2H0zjx3vAAg2qBWfU
	 sdXcJfhdcfkgPu2bot9RzcWuf429vam31WXB1qPXsYOmxFXHU6CfHe+3BVORXBwebKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Xu7/t20L";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE0B60A6F66
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE0B60A6F66
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xu7/t20L
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so30932095e9.0
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687555; x=1797292355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
        b=Xu7/t20LJSH/08WrlezufATSpEFLUA7wHB8gwbbp+3iqEU99C0+wGXERJXe5iM912G
         bRvjEUYz0Bsvk4PT+cxpWfi+QN14IGwOQVy/5OC8qsEoTXLgw5J6OLFP5YOHLYnmxMox
         QCKT7rkgxEWkE9nmBYjhT99ml0DIS3GcU3mzniTkTO72Z7RsTOjbayQE9IvXksmNZ1bT
         MAbXoA4LX94HSq0HbLWNXhIcSIu6AazPt2OTRPGLgerrcs4zqz9PHcGWIkTImVj8OCVm
         FhMx+yEfd/IhLhm4oiHVsxSez3KM8K8WcKO3o811dG63rzk8U3h/KR64S/LVHbZctYxc
         JcUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687555; x=1797292355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
        b=lpcRRDTgRB9EvY8n8zbJzjM0e/sI63z0ujhe15bUsNMrJEtRNuX4bXWokKLh3bmdwT
         QsB7+Ucj76ceSYm/nXNgWAEa6mXndvHR2dAnVFKvIAyfU92Ee/0FQMXE9FEedt9liWWa
         X+QeHUDqcBljWWduDUhJJnxeHiXOg2bT3Z/p23GCj3v97vJ8qGvbj0qzN8YE86WAkVES
         fgkp4PLwAM/oFb7537ixNmLPBvKzSyipmpwamE3g7NE10d7JoM1N4YFA0xAE+/IyT4rF
         hhybx8x+P1W4JodnnFLdd8ECk86bMMyyAU0uXa31OwPRPYP3UX4Ufnt1DYMi2VD+3oOH
         u8Ig==
X-Forwarded-Encrypted: i=1; AL+hErGWpHwOGk7rwlWpmp38DAa8Tq+EjcHUl0re/clceF7jKsHMu8W/MLmuJlb6Cd/QM+ZH+lUegWaQ/pc+lg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/QQwun1RmWBIoDm3gsl59bM/rHwrSpGaa2ZWZuovgpWUWw/ute
	+VnUb0QAVxcjR7IC70Pcu22fA64VISkTKSO92lA46Ey0uarYhK/7C8ag
X-Gm-Gg: AZFdTZewcie9iIxINGpSAWlwo4ruDzj/aKuBvRVWwYgNwbfxzmTc+lG0d2JTL08alBt
	deGtuGqUlP5e1SUA4/02TTei8Kl5WyLDKr30mGZaLM6aZ0AdItoCi4iY2qTRfZIKTrU+e5/VWIy
	AGRjQ84dutMIKBr0MmhaN9aeQXJPNxnkWn3vxSNr7gZ1zzlRGErV0fTrhV7G8DTVtN5atz1IPlh
	9h2W1HkkaA3pWVvT1ZgngoTIMgBc1dQl2nxrxXVzaugMir4fIPIOb9BZh5tQ/RDM+CnWdYB8WYW
	Iw/7YeniXpwNDlk1D3b3kj3Wzb1PQvsO6QK2hTD+cGG/CnUjv2K2yXH9jjJZ1+YTwtDtmhUExMs
	2jOqUnWAk5b4xHDIW7HqT4eCfpUuz/4Fomornv4W8792j/fwuQjfrP2Pz9YJ7Y1KCLacKNODXDE
	eCarxxqXiFv0n2+7lLJ/ORjvbu4xBeKZH/wGxCmNIlpjnprWk20bqjrhY9TZHVXxYbWAftCria7
	WbQRxIMJAGpfGpLGRR1c34VhvkRi7iB4T0jnYPS18luHFX6HX6kp3gJlvwarhuShWaSMsM30hXt
	9RVQO7gZuEsnrIA+uqjKsbAvXEy1fJ1XF/SsmDYLWmZ2MA==
X-Received: by 2002:a05:600c:4f88:b0:4bc:4de:39bf with SMTP id 5b1f17b1804b1-4bc04de39dbmr47843305e9.14.1796687554593;
        Mon, 07 Dec 2026 15:52:34 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:34 -0800 (PST)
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
Subject: [PATCH v6 08/12] fs: let filesystems report fileattr masks on get only
Date: Tue,  8 Dec 2026 00:52:01 +0100
Message-ID: <20261207235205.2180813-9-koray.fra@gmail.com>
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
index 0294ce4c5bab..feb67b464373 100644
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

