Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480705;
	b=pyAwjW5fC9mFIdvIHP3rXrJreeyL9PEQT0dKaVvOcgEJqFNQ3SD5v3+ymRNbmmOqPZdV
	 uV3mRMadwij0dNFSVJKbdToij3llGosablpZ/nF8aO1/rg6HWXh/UWHzbqCObWBWqEcgN
	 fBRqiIkoEABapofCCJjCC+we1SqMYBOD4UaxMJbnFmK9wgiR8NmglptobGUa4DUe+B4qM
	 eGp2zODM/7oFdvI8Rx+Lg592aLFRkd2jmuj9VKQs5A5kDtpEooRw/hdAtwYzx64icDuZ4
	 IDKKm4d30ZmSER04hAKQVPtSwpAzXXKbZpUv5z0P0QuSYHgyHNCIb0VfLmPEW1L4GmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
	b=vv1fxfSPyyxv7q/OEcb+Y5PVOy7IxInmjMQtvmjNEJvc6qyK7cwkRVY2USSYa42zSXiV
	 zL6rkJUPAfxQEPIfx2YXfwv5FDXaLKVId6oyjuAdA8aGCzwwuOs048q+9rtwUF+9iEI4R
	 hWrDERK5n/JL1F9evPG9FK2O/4y/LCefhvYzdTGSC0eMwaY6ktbME+o8RYjoXWKUwHl9C
	 cnIG3Ga/yDgTkEzF6bgdIv9TRUtGXBAkBx/fk3pFF6yqL32qhokXWXTDpxE+Es0qLor9G
	 qmfJqlNTOKZI+GX1Qt2QtNu/VzyDfyiV1OCkoAQbSkxBytuCIk6AN0rH4pzZQ1pr8yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIARjmCX;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B99360A6F65
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 14:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B99360A6F65
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIARjmCX
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1451931f8f.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 06:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480703; x=1797085503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
        b=NIARjmCXy1kgkULZV7vTo10aNSpuYANoyNEBZpAhCGqqeTIWoO2J1d+4KGhTN3ixhz
         YWXPiRjVLCR1Lba1gi3tAE4wLuXCrQhbCbjyJ9n3PYcs9r0LPn30p+QMxfRr4+jkdcKk
         0jX1d/tS/a+r4KyWsu7LA28KiHxH4oWyykQsjApFPkUZ3HkaTgSkZybl3BkKuBnvq7Bq
         q6fGbenbpMvTGi3+nlWHNQ7aNPsuNcOazPinPO0xcIpao9WEkDmXfdiL+5qZo3kCaHo8
         ZhKQjMogXi2HCHFaS9vizzQp2pf6H9MMovG2st5F7+2Mkp3l+1VumIy1CN9rYrPihrvB
         tpSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480703; x=1797085503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
        b=SshmRtB86nR+v1cuUKNBdIqkKodwiw7DmXZkXaMMSI2biYP8Ek271TJMTVnB0E73XH
         ppusDoV6yxD604h3dLYK7WCXR8aH2F+xWc2ljpBQgxV2usN3rB3vrQONa2NK8ckprUTB
         nStlFUnrP2vRLnuZMdZyAV7TyfTNajrrBir+lgw1LWBpbIAoFeA6QG+QXwFBkFrKtlRz
         IYsEcWqz8Abs2NVAit2PIYfSvoVuk1S5dvPIEzPnzjNg1Fr+Qb5+S+MNSTs93+TTaTqR
         rOdyBfDfqzkQTQWFLLlfBUDbLRlqtl8hm4EQbPdWmABz6iVFGVneuPSy9VekyxvOLstq
         FzKA==
X-Forwarded-Encrypted: i=1; AL+hErFpkR7E+rhIb3D0ocNKZzcxynzrcGuYjgt8DsgluP7W4A/4VPNgEeF48JUY29ePZWC9X/00M9uIlDoW+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFuWo9HZwFRbdwKnE/suvJMobbJKl2grFlBFGkXRLVAOzfSZk3c
	C/QSpfCOUT1PavTTgmxUPODesDFCfw1DGMwuZE/Gg+G0qXuZZ+VdL45M
X-Gm-Gg: AZFdTZc/O6wcqwNMI7MNmDevG6K/0kB+fglwNRGt/HIVji4H/kt/YSmhO3X6Evx82oX
	gqgHvCwyG47CvvprArrMhXybT976+vnyCqIueBaX0tu2UozP7GyDNzP3wLX4YAw7m20cbxC4hJA
	5wB03SKqFx/iVxPFeIxOCIUlQS5m9QA4ORCubYYB9riYOr+MxhpC5IMfsgvq52cQDuAxg5XqtVg
	nIbJ+evSQkS66Jm8gDPbW2AIFQJuZX/OyaNLX5D375sI/ZSyqeUBAqN5t98qdocGnjw7zxwj5fL
	ZhgDN2kIHGvNLYxuPAu7nsN3h1CzK9c0hjP49boAynJ/0XHwuGQzr9/v3f6NSQsj54yXmKfQT00
	VJPFra8BB4U5kqWmEjOe/rJJEdCnlEgi2w/3OH024oqG7LCGU5hPcneFym4ozeMnhbXXIUql8jG
	RqRIGrGxuSGWnp9Ae0DCIlTSZNLXa4CXCPnm/4jxqDZhp5SUu0RrrQo3kxpeplZTn6HdE9I/QA2
	N9PLKx+hFvsv+CpHaTEamuXl8GdCV04NdcLn9ty0eAfMOL3Fdv/A5DtySqg+OCro9KnaNSoMi2S
	z8hICwmnNKBuv14ZrXgb86uk
X-Received: by 2002:a05:6000:4a13:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4d1eb7d7142mr9650701f8f.37.1796480703347;
        Sat, 05 Dec 2026 06:25:03 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:03 -0800 (PST)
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
Subject: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
Date: Sat,  5 Dec 2026 15:24:07 +0100
Message-ID: <20261205142411.164484-9-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their read-only mask on GET but don't want to
receive masked requests on SET.

Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---

Amir, is this commit message correct?
This is what I understood, but I'm not 100% sure.

I wanted to mention the actual bugs fixed, but since I haven't
understood them that much I didn't want to just leave the robot's
explanation in the commit message :D

Thanks.

 fs/file_attr.c           | 2 +-
 fs/overlayfs/inode.c     | 3 +++
 include/linux/fileattr.h | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 7bfd7651d1d8..7ca19364d8c9 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -401,7 +401,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	if (fa->has_masks) {
 		if (!fs_has_masks)
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 92df4f5c071e..8d4753fd2d92 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -747,6 +747,9 @@ int ovl_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		err = ovl_real_fileattr_get(&realpath, fa);
 	ovl_fileattr_prot_flags(inode, fa);
 
+	if (!err && fa->has_masks)
+		fa->get_only_masks = true;
+
 	return err;
 }
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..3a8a00545686 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,8 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    rw_mask for set, but supports ro_mask on get */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

