Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293166;
	b=2vNUnEFrsOklUk2jWMliOX2JWCwYFgLRc0ymu7pSGGS2hCkY7+WIjF9I+uwuyR5243KJ
	 WueEuqDQqxg8/HI9TuQoJ4j6p2+8Xdnq71NQ5xuJJ0dCmaFBHbCf4LX7reCed1Gq2yTex
	 zyXqmAP2CEaonBTNe/ce+Jpg/YDB8zME6MIwYb5Mvp/monTpWFyfT9jwleLzk6j+6+qY4
	 khHF6bhvj72qNIUgiT32rwLaP5vCw9ISl7NCNo2yGa88UlwLlqWgTApnlg2JXWwNbfGqa
	 btxMO0tweGzejBLy/uMAjKGCJzzYq+mfsmqet+4nb6YS9oQe9flrgjJ0Xly/JeVBcyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hTkEOPsHRDG69921BJ5F8RjkjoByfmO/efjCn+VQlX8=;
	b=xjWcmxTvSA6rT+7wGcBe51dqVgntBNq+9tCt+25sdOgJRa5RbUDzGAu+nt4HEZBQRJLE
	 RrwmI2tpF0mi+rO8tEAxCTsmhsnpVOEHWmciAHd+fB71kNioGpskz+0BlILklve9u42jB
	 qP3SF7xcqewO0on1fTMEOdjtFAyQy5f1vc6znyRHq7y8TRBWs/Ma207OlnV63XcS3Pegb
	 krOm7qu3QxLEsrbFVQ05giB6YJs5aDHOsRSxKIJ5Sdtdd1kidRx7SyYP5nAOYf/b5Z+wh
	 DTxINc5JpS5YGsbRo4m48vK7WFd+S91NsDeV0tNVD4oAEsuHw6S4x5mUlX5ecetVAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnZIZ99I;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC881606A683
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 10:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC881606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnZIZ99I
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so116788365e9.0
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 02:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293164; x=1796897964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hTkEOPsHRDG69921BJ5F8RjkjoByfmO/efjCn+VQlX8=;
        b=ZnZIZ99I9+Q44pGtPgqJmB3/Ve0F2XHMAZ8J2SLZ/H61ArnwGCzn9zan2/muBLQYmw
         9gNAEOa2b63fx/WdvDNXRuK8LxXmEpLBygB5uJFVlgevyYbpaChZUe5nE/rXZV+Qa5eW
         FG2T0WMF4SK6JNlMd6PcQVd1n0rLdxWFFWYIcydb0GCOa/U3ZolWJnFHYlzQvtMCOM57
         oIzLy6eKvfJzKLtI+LjWteAZr72Beq4B1wbYU3YRDbYe7ydKVIGQf0nF2Hx6qW+3MDSx
         SxM+jzlWkKT7NrV14tjTSsmuacM+A19DMackAssMeVKTsSKDespj4tCVW+cC2NKS5s7u
         ZTWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293164; x=1796897964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hTkEOPsHRDG69921BJ5F8RjkjoByfmO/efjCn+VQlX8=;
        b=oYr08oDhfX5Eksbfd7Mpx+V11FURlQs1pIPmsQyuKHnUdfvOvtmJ4YqMcMehnt5BjP
         uAzVywz2f0lTlkzVj1jvW6b1hKWgOlHABDnY65vO8AdTsBtriNUWSWpA5Xo1P3eXSjbg
         fHdq0D5AsXStRm8ebneEOYQm1pAR1sYBPk8hTKyNUp3wMUYr9zVMfGODJvcgcnCldpAC
         n5DcXTAscAOgWf5JclpcH7ETVUaZoQ4JT78TYuoxrIJlmoer5G+n9NMInTemtBCkEqBd
         jxGYx1vlTturmKqIaSuDTPpmTc4nfuNbVU3iLnH1f5dQaF21shfpQyVkerNOO2EuOb85
         70MA==
X-Forwarded-Encrypted: i=1; AL+hErHEbvyFvrF8AyQT70vjW2nCsMPu59AEkmS5CPH5qP5BkUKC0hpxI3i8dbe+ptUh3ltyKnpmqZzXk5cK+A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8CM5jHDDiIRN1x8pOZjAX48DfdnldTLSOVaCR5i3J8XxXw+sMa
	A0HCmcpXoNOa5X3f/cpdBoz0LbWWuKdrdb3tCZ/NQDMK5qwPLaKOZwex
X-Gm-Gg: AZFdTZdwNRBBzvGOuIYBNaQBwuZaGq03GQMOD/GBqP3h6d60bO6442mHiyVEVtZMHEv
	sUzzM2STdm/OBkAElmAVfFFn+IvRry2heCe3Xcz0rcxIiFH6HIngcChmko91XvAxXOWyXnoxy8v
	IXbv/BBkzCzsMylbTN4bmEY03fjyZjGiiFBMkq3nCol5hq01wEFbPwd6F1OUmZgnCSnAWu1CoD0
	kajcVI9DdjnRfQgXNalaOti3GDLg7mLLrQ+QQIadsQ8w2gb+CTBb3hj4vIKxs21D7Z7A7QOITve
	8m61sQdb1Jg8kNjaRE07LUXG8I45UbHwx7/fW1fzqYEH0u7W3mUK0QKXvtZrABjfruAVE3ZiWT1
	72KoKcKnbYZv5xSmZmurBaPQo6EhK4w/j2nyfk2ixRJBVN/E2OZGCttAvxT/I/6xL5umCY7GiQQ
	1dOIYRZLO7Sigv5JHLSdOjwqb9mfNcMf2YhiRInDOnPE4ccHpkuqBEwrmIiE9ZAN0rSbNOs0KxK
	gz8PIaOA0J/vvWjPBhNQQY29s43KDanFbmRURknLIUcIr49gLJcNMNFg6xTNZR6D2JloQ/NbuN4
	GoRUnXZE5WiTm4ub3VHAbOSEZjkjPkNP7QdDf0OEp++RXg==
X-Received: by 2002:a05:600c:4f0f:b0:4bb:87f4:3674 with SMTP id 5b1f17b1804b1-4bb8880ef40mr1080071135e9.15.1796293164202;
        Thu, 03 Dec 2026 02:19:24 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm85402565f8f.16.2026.12.03.02.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:19:23 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Zygo Blaxell <ce3g8jdj@umail.furryterror.org>,
	linux-btrfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 RESEND 4/6] btrfs: support inheritance for per-inode compression levels
Date: Thu,  3 Dec 2026 11:19:02 +0100
Message-ID: <20261203101904.204251-5-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203101904.204251-1-koray.fra@gmail.com>
References: <20261203101904.204251-1-koray.fra@gmail.com>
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

Change prop_handler's extract() signature to take an output buffer and
its length. This allows for the algo:level string to be generated
dynamically, but now the caller is in charge of managing that buffer
memory. Before this patch prop_compression_extract() would return only
the address of statically compiled string without being able to add the
level, now it concatenates the level to that statically compiled string.

This signature change is fine because the only currently supported prop
is compression, so there is only 1 extract() function.

Assisted-by: Gemini:3.1-pro antigravity-cli-1.1.5
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/btrfs/props.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/props.c b/fs/btrfs/props.c
index effc2daa2e3d..9427be2f28e0 100644
--- a/fs/btrfs/props.c
+++ b/fs/btrfs/props.c
@@ -36,7 +36,7 @@ struct prop_handler {
 	int (*validate)(const struct btrfs_inode *inode, const char *value,
 			size_t len);
 	int (*apply)(struct btrfs_inode *inode, const char *value, size_t len);
-	const char *(*extract)(const struct btrfs_inode *inode);
+	const char *(*extract)(const struct btrfs_inode *inode, char *buf, size_t len);
 	bool (*ignore)(const struct btrfs_inode *inode);
 	int inheritable;
 };
@@ -411,12 +411,19 @@ static bool prop_compression_ignore(const struct btrfs_inode *inode)
 	return false;
 }
 
-static const char *prop_compression_extract(const struct btrfs_inode *inode)
+static const char *prop_compression_extract(const struct btrfs_inode *inode,
+					    char *buf, size_t len)
 {
 	switch (inode->prop_compress) {
 	case BTRFS_COMPRESS_ZLIB:
 	case BTRFS_COMPRESS_LZO:
 	case BTRFS_COMPRESS_ZSTD:
+		if (inode->prop_compress_level) {
+			snprintf(buf, len, "%s:%d",
+				 btrfs_compress_type2str(inode->prop_compress),
+				 inode->prop_compress_level);
+			return buf;
+		}
 		return btrfs_compress_type2str(inode->prop_compress);
 	default:
 		break;
@@ -453,6 +460,7 @@ int btrfs_inode_inherit_props(struct btrfs_trans_handle *trans,
 		const struct prop_handler *h = &prop_handlers[i];
 		const char *value;
 		u64 num_bytes = 0;
+		char buf[BTRFS_COMPRESS_PROP_MAX_LEN];
 
 		if (!h->inheritable)
 			continue;
@@ -460,7 +468,7 @@ int btrfs_inode_inherit_props(struct btrfs_trans_handle *trans,
 		if (h->ignore(inode))
 			continue;
 
-		value = h->extract(parent);
+		value = h->extract(parent, buf, sizeof(buf));
 		if (!value)
 			continue;
 
-- 
2.56.0

