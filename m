Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293166;
	b=bqN1yay/OCIxVw8C2FhjypPfezIEMX0bUozRlxwag9Y59ZM+T/4eQ7AOQNVRZyg0PycX
	 R35HvvP9vShWe0P+nMdZ5Zys8PuoMxtzd7R9u8Bel4t9VnTHfpEfJM8DdjtWecsVeS+pK
	 Piz9IaPdXyYFtrEn29lSzy2GEH2hDVAQudhPj4Vv/gO86rVVKH/3qv/X0lmJtjBzI0Jl9
	 yvJK5nV6bYS8ugAs0fme8zVHaN/k0RBi/NxCvzU9MzUEPGokMDEo/QZUE8AqiIjbif3+N
	 u7kVkS59vbHT8MIle0HXSapyipAbYqDSn66uDSaTPoC1hjBEcSjSbKgUKes3owUjtqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/7r7P3YMoBGWCUUonasZDrZPyrkJPF1x9FqYUOS92s=;
	b=iQ9J1s9o/Xx3O7HW/75gvp/IHHHouhYHkIk6gGKUMQoH0SXppImEhDHv7t5+MuSKRiBl
	 hQHfLD0CG6CJaaenZiq2ncNvS2Vw5Dy22zvKAC4BOxoqbvBhPoMkPGQtyrzRszvHYZzna
	 t/N6QOl4mPe9TTDToftOC4dNP9l5v8Wxmc901+ouE5+NRwdeEBKjQAiZJ1WvNrPOzk5lE
	 pNIgCtmYf1FjcZ3Z/uAXgfF2acA/oVuV8S4MUMQdzFIwfcR/FNklFjcKcdhvLzKf4jRi8
	 4A/xAu7AbKetv0EmX7hf78Cx5msWGbTa1hio2SzPNpciqAxTMFtY5O/BN1rTSJzTcxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TLZHa2CR;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAD9606A687
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 10:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EAD9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TLZHa2CR
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so13040989f8f.0
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 02:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293165; x=1796897965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/7r7P3YMoBGWCUUonasZDrZPyrkJPF1x9FqYUOS92s=;
        b=TLZHa2CRWXU7p3mjIOn5YrIRfayRrxnOmy3x1Sn25iG6e3rs/IzNGyE4tIrjVqqFam
         AndwxGIppVjebX8Pkxpoh4DSevgt+PpRI80amY+v7Dz+yxWTMDpqvOTv3QMzmkhk/Uhx
         nULUe8Qgsdt77E+yATeP7vTw5b1KGVxEBWTzhKM4BqlaxOc7sQNgChW7EcaY/7+yJs/a
         fOyZghqnZw0w4/kgMZAAFei8Ri9qfv9ggkd62/1/PFx55BACicLH59GjHxp3icI4daDf
         jHZZRCt1hjeZ7a935Dqe1+zLgM3Al38vIBa1qEamD8nxl+rcPMCeQc/dOfuWzDL5GvcZ
         3Wug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293165; x=1796897965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/7r7P3YMoBGWCUUonasZDrZPyrkJPF1x9FqYUOS92s=;
        b=Hbu56w0SByymhhE5Fjv+0p6iydrF9deHSWyA3My286eR4QgFsPFphaaHBGTPUrIUuN
         GwyCTh5VMYl+yte7yBz40Trnq5tTWhzI+hUTg6nIlNu0+hcUxQ3GJNT9ilCNoP07goqZ
         8iu/7gMQqmHawchD4HqlML2CJp/ZFIyQE7IVmxSyJ19G9RP/VjAKBfV4kEdWwc7l03oC
         0SmIc53n4obzuBFYt8HMx/Ke+EHi4A85meZeaQI3lWQAOwzxM6rwrbTtK5Hi35NXjlK+
         GfHWxJZkPGOVMvcifn+pGNqImpIvanlNG7zHOzI+IROsSGjxPchQQGAo/8NFgFG5jy/4
         4TXg==
X-Forwarded-Encrypted: i=1; AL+hErHxmtVUmJEvPul9tcvVsB+w4Coo+E45QFvFe16NB7urQ9XFZPP6LVeR96BM+vTVZznKUgmwUvRdwcK8+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+id8+akYurR6QTWQS1/ssSnBf0qdCyy/sq+mcQbQPB8kWbOlyr
	dIOkFhx6BRrcC+GwZ3jMpw89q89Rz9M6p7pY1OSrRSmmMyhngU34tM6L
X-Gm-Gg: AZFdTZcZ8ns3CCDuMUOMPUyLSljQj6EdZE+BBCZUYfoR8+5oHpqm2udJnpMEX/wGXKK
	8830qAJh5XY1h7lXXvBXD5G+KgEFNvB0GTawTyB2j9m5MGEatgpSPXWUQ417fd3+nBAd2sl9xpg
	MYXfSaiRwUNv9Oic7nC+zwkIWkCq8TgIMLIIqC32dwMu6gwhLxA/XWoPynnzvegIc8UkSde4nXf
	6PfCI15R1mlG++FCaJLPXkXETlfjBrab5yXRIZ2RUIjHS+oYTUX/8PBE3iP54JpYrYp9ruUCoUh
	QLhdXMUSqQ+4PUrrBYeGIE0mk2G8A+1zinhTdr7ctWF1jER9E5IGF1fB318YwXcGE2sMSNJeO07
	83z2SiNml62wDIJvuYbKdNxGXm7TiBHddoFq9PRDqHrdHbStMug7iU7bnZXbmvQQONm59Z2VCBZ
	TYQifGtMCvDLvKlsBzzDSU4HG+MKC8o7UdbRd8imGAOwU6RJyjiuUEz8M9Pr246Sat4UtQ0yzuT
	h3bGz0JF8/k2nx5H4++OMM9qPZTK9QaAbr/idUh5SpBs7Gb654Dp26Bct+/oMEbKyxxiqb7QhSa
	MXssrpenNe/kH8ZCznPmPJn3
X-Received: by 2002:a5d:5c83:0:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4ce53bffa6fmr5492922f8f.4.1796293164912;
        Thu, 03 Dec 2026 02:19:24 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm85402565f8f.16.2026.12.03.02.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:19:24 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Zygo Blaxell <ce3g8jdj@umail.furryterror.org>,
	linux-btrfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 RESEND 5/6] btrfs: add btrfs_compress_typelevel2str() helper
Date: Thu,  3 Dec 2026 11:19:03 +0100
Message-ID: <20261203101904.204251-6-koray.fra@gmail.com>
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

Add the type:level equivalent of btrfs_compress_type2str() and use it
in prop_compression_extract() .

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/btrfs/compression.c | 20 ++++++++++++++++++++
 fs/btrfs/compression.h |  2 ++
 fs/btrfs/props.c       | 19 +++----------------
 3 files changed, 25 insertions(+), 16 deletions(-)

diff --git a/fs/btrfs/compression.c b/fs/btrfs/compression.c
index b1f8323fffe7..068c24576b71 100644
--- a/fs/btrfs/compression.c
+++ b/fs/btrfs/compression.c
@@ -53,6 +53,26 @@ const char* btrfs_compress_type2str(enum btrfs_compression_type type)
 	return NULL;
 }
 
+const char* btrfs_compress_typelevel2str(enum btrfs_compression_type type,
+					 int level, char *buf, size_t len)
+{
+	switch (type) {
+	case BTRFS_COMPRESS_ZLIB:
+	case BTRFS_COMPRESS_LZO:
+	case BTRFS_COMPRESS_ZSTD:
+		if (level) {
+			snprintf(buf, len, "%s:%d",
+				 btrfs_compress_type2str(type), level);
+			return buf;
+		}
+		return btrfs_compress_type2str(type);
+	default:
+		break;
+	}
+
+	return NULL;
+}
+
 static inline struct compressed_bio *to_compressed_bio(struct btrfs_bio *bbio)
 {
 	return container_of(bbio, struct compressed_bio, bbio);
diff --git a/fs/btrfs/compression.h b/fs/btrfs/compression.h
index c63bed9f4152..b9cc1bdd3ccb 100644
--- a/fs/btrfs/compression.h
+++ b/fs/btrfs/compression.h
@@ -132,6 +132,8 @@ extern const struct btrfs_compress_levels btrfs_lzo_compress;
 extern const struct btrfs_compress_levels btrfs_zstd_compress;
 
 const char* btrfs_compress_type2str(enum btrfs_compression_type type);
+const char* btrfs_compress_typelevel2str(enum btrfs_compression_type type,
+					 int level, char *buf, size_t len);
 bool btrfs_compress_is_valid_type(const char *str);
 
 int btrfs_compress_heuristic(struct btrfs_inode *inode, u64 start, u64 end);
diff --git a/fs/btrfs/props.c b/fs/btrfs/props.c
index 9427be2f28e0..3edda1f11a74 100644
--- a/fs/btrfs/props.c
+++ b/fs/btrfs/props.c
@@ -414,22 +414,9 @@ static bool prop_compression_ignore(const struct btrfs_inode *inode)
 static const char *prop_compression_extract(const struct btrfs_inode *inode,
 					    char *buf, size_t len)
 {
-	switch (inode->prop_compress) {
-	case BTRFS_COMPRESS_ZLIB:
-	case BTRFS_COMPRESS_LZO:
-	case BTRFS_COMPRESS_ZSTD:
-		if (inode->prop_compress_level) {
-			snprintf(buf, len, "%s:%d",
-				 btrfs_compress_type2str(inode->prop_compress),
-				 inode->prop_compress_level);
-			return buf;
-		}
-		return btrfs_compress_type2str(inode->prop_compress);
-	default:
-		break;
-	}
-
-	return NULL;
+	return btrfs_compress_typelevel2str(inode->prop_compress,
+					    inode->prop_compress_level,
+					    buf, len);
 }
 
 static struct prop_handler prop_handlers[] = {
-- 
2.56.0

