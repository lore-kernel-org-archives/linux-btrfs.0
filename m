Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293165;
	b=En+717haRm13r4Lxttuh9SqaPh0uanrSflMmEGBkHB4gXWoU0wZRMryBjH/8rAijR2FM
	 xMTyX6xy36n3X8xL/S1PG7DDZvKBRnrIF3QlkD1S9bQG44AW8yJr772YrpzSzOeWkAFh9
	 uKtk6y4zM5g6ragRiNiSCmp2aKChusreDrAeEipmnXlJtvNLncNcDtHnF2ZMWSR7mu+Wu
	 p4JGznk4LtaPwfp5zq2w463GoMj3FTroIxFuhu/tDDs+oA9cvZRd0l16Ygqfatz6Qotor
	 wcs8D/FchIovmdfVjQ5tvmSOmLFYelrJSflXDAK1Th/g6fgtNE36bojzRiSy9Sl7jnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GkH4++dBijCXwD5VYEy6fAXo1cqRdIgNM8BgDbHwXH0=;
	b=dEf3+VdRVKbx16jWQbZCZdALsAOLSQw5frXdKRZJkqAXVRGrQIvLoj7cSufjHALyhjVv
	 3srJjjZTVnL/bqL50er5MnAIXyrKwJbQCOgnDpTbKZpzcWeIzUyx5egjkETedsj1Z4bkC
	 u393X7g7lda/fS3dmT4sz2OxmXkzU9WXPkykogO/dJAqS8ywmXzxpsvRMPjufvDjG0BG3
	 MFfsO60RzZLZxiDRVOImPz6md5J1R9MzEsw71c1e9B5zK/FjFUHy1vD8vPRwtx7CTdcHM
	 1mrm5JFmFCXZ/yTPkFwjslPZTDmhGgjKmlirSn2i2uHHq040RP3zjHRVB6XMz2m7v7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9hpTBr3;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03480606A33A
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 10:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03480606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9hpTBr3
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a42b34e930so12622675f8f.2
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 02:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293163; x=1796897963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GkH4++dBijCXwD5VYEy6fAXo1cqRdIgNM8BgDbHwXH0=;
        b=Y9hpTBr30U05ec9lrlpNnsboyYFLLJ2zjSLAmICQTkprg9N+4I2ta4vr9fZpFBscl0
         wqVCIlQFoaCiQES2bbkD5Rg64d60LnJ9wAoqSkJGBeddLAImKgsfcd98nQviBt7wB0ZG
         No9MPxs3+5HIp/TCrBG0M9eZlEiyCJ+KGsUah9V2Oebtpkk/tLQqmwxDmTcMEcla5Rtw
         AxWUvaEuUREbZCzh1cgpJM+ZYRicqZT7kTIedh598E4v9LE24aK9S8lEBIPHc+KiUjx3
         BVtXMjTeDoInEVq0lFxSXIYEOLQ52nSEmjx+yBFfGpV+B4j8U51AiV/Pm4Jw9zVVDttP
         gtfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293163; x=1796897963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GkH4++dBijCXwD5VYEy6fAXo1cqRdIgNM8BgDbHwXH0=;
        b=BUEa+CjBiYi5kDf4T3SPKYOkH8DgXAXR5GHnwOiNfcxPe16fIE/9XEF2kNzBA5QWBu
         nDGWrC1J+ZU8rdpDhAuZ/dCrw1dyRf0VJE7zdUy3xiM/PKztiLKo3P4b62zI7b7p2zaD
         fkbchbp8EgPcFcgSrfM7OlunaKozQiNX+LFrRGhn00GiV80/xlEJIBAwVLuivh9W34Gd
         mWMxubGGDvpb3xB/mhuK6VJXGjghOBWNpskHgrvN3Rop1XaghDccGNvG5rfjXdUDBY2H
         uUInQRrQ2YbZ2o9U4cT/k23+zzRUqVLHoB6oS7Ol7IN4JbEZ7nixuq1oFtDcE0eNt81P
         SjkA==
X-Forwarded-Encrypted: i=1; AL+hErFv9+BhT1dnrH/kIaeYIJfY00q4qLlsYioItlK6ivuSnsPYTPY0PDRQCQ+/t4xAlm2RB6kofCzBi0N4zQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z82Z1SvChDpB9cW/Oe8qeLA8VGXZJV1h08nKjAg56XknfIrXsYO
	rvp7x+nr6rSU4nldHmIPmrY64Pethb+o4AhtLBBE12T8XeaOKANwlyRq
X-Gm-Gg: AZFdTZfiu8yxqj4/88jJKp98V/o21/v5Ce5yfYPwFu5BuQu0ofFAgRH1KN8HosgtNlZ
	6jySxf/9xwxVhAveZ9V6zMMbL9yERp8eDKMZZfWRajYpHoqM5UqsjcEGdf+5N9Rpef3gMuK1Uvn
	nSGC/7O+6J9xZvqhJQYjkYrhVqnOQ1B/goWtjqxnNEBsnSExdav5FbSNHzuuLUU1gO+/Xs1VkdC
	zHQKiFLyo0WODr4zQ83xcjty5UsC61gZo/ix8QeLofcAyKZ8O0NXhYYYME0hdrAMhAEob6GeJoP
	e/JYRukCPyqEZie2V4MijIBTy/DKRIJYXhgwwGq0G3iwmToUDWUxcGJfE4q4+zfanGWveZye0OW
	7z8UQUbIiE2ZovAjMPpwjSvMPf+2YszqehB5AP0rndyU2krhtr/rXTOlN5VbLIcZ45WSW3SwT4G
	YaLMBHKZhyIQbACUbuy8qMaJdC9QWxOFSIIen8mDmGZ7tuCivM5EKFgo+zPx0E+Wo6FCEMj+mrR
	AgGTG40phKVQLB0VVsKy2l0dAlvOLB3jk6LDHHvSmyWWCXPJ7vBPrFqvYAWjpO9IN0Tx0s+HYop
	ZS/uUVu4m4mra5U/d+Ju2xOp
X-Received: by 2002:a05:6000:2506:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4abb47b0f64mr98734259f8f.37.1796293163403;
        Thu, 03 Dec 2026 02:19:23 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm85402565f8f.16.2026.12.03.02.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:19:22 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Zygo Blaxell <ce3g8jdj@umail.furryterror.org>,
	linux-btrfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 RESEND 3/6] btrfs: add per-inode compression levels in xattrs
Date: Thu,  3 Dec 2026 11:19:01 +0100
Message-ID: <20261203101904.204251-4-koray.fra@gmail.com>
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

Add support for specifying algo:level using
btrfs property set /path/to/file compression "algo:level".

Add a signed 8 bit prop_compress_level property to btrfs_inode, which
can support from level -128 to 127, plenty for the currently supported
algo:level(s).

Change prop_compression_apply() to use the already present
btrfs_match_compress_type() and btrfs_compress_str2level() to parse the
xattr, using a stack-based buffer and memcpy() to convert the
user-supplied xattr value to a NUL-terminated string to be used by
btrfs_compress_str2level().

Assisted-by: Gemini:3.1-pro antigravity-cli-1.1.5
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/btrfs/btrfs_inode.h |  1 +
 fs/btrfs/inode.c       | 10 ++++++++++
 fs/btrfs/props.c       | 31 ++++++++++++++++++++++++++++---
 3 files changed, 39 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
index 0782f917fccc..58ee9bbd7b5b 100644
--- a/fs/btrfs/btrfs_inode.h
+++ b/fs/btrfs/btrfs_inode.h
@@ -137,6 +137,7 @@ struct btrfs_inode {
 
 	/* Cached value of inode property 'compression'. */
 	u8 prop_compress;
+	s8 prop_compress_level;
 
 	/*
 	 * Force compression on the file using the defrag ioctl, could be
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 0bc668c9ec88..2078a3b004fe 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -945,6 +945,11 @@ static void compress_file_range(struct btrfs_work *work)
 		compress_level = inode->defrag_compress_level;
 	} else if (inode->prop_compress) {
 		compress_type = inode->prop_compress;
+		if (inode->prop_compress_level)
+			compress_level = inode->prop_compress_level;
+		else if (compress_type != fs_info->compress_type)
+			compress_level = 0;
+		/* else use fs_info->compress_level */
 	}
 
 	/* Compression level is applied here. */
@@ -2330,6 +2335,11 @@ static int run_delalloc_inline(struct btrfs_inode *inode, struct folio *locked_f
 			compress_level = inode->defrag_compress_level;
 		} else if (inode->prop_compress) {
 			compress_type = inode->prop_compress;
+			if (inode->prop_compress_level)
+				compress_level = inode->prop_compress_level;
+			else if (compress_type != fs_info->compress_type)
+				compress_level = 0;
+			/* else use fs_info->compress_level */
 		}
 		/*
 		 * We need to pass blocksize and not i_size, otherwise we can't
diff --git a/fs/btrfs/props.c b/fs/btrfs/props.c
index d196b73f4ffa..effc2daa2e3d 100644
--- a/fs/btrfs/props.c
+++ b/fs/btrfs/props.c
@@ -332,6 +332,10 @@ static int prop_compression_apply(struct btrfs_inode *inode, const char *value,
 {
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	int type;
+	int level = 0;
+	int ret = 0;
+	char value_str[BTRFS_COMPRESS_PROP_MAX_LEN];
+	int level_pos = 0;
 
 	/* Reset to defaults */
 	if (len == 0) {
@@ -351,21 +355,42 @@ static int prop_compression_apply(struct btrfs_inode *inode, const char *value,
 		return 0;
 	}
 
-	if (!strncmp("lzo", value, 3)) {
+	if (len >= BTRFS_COMPRESS_PROP_MAX_LEN)
+		return -EINVAL;
+
+	memcpy(value_str, value, len);
+	value_str[len] = '\0';
+
+	if (btrfs_match_compress_type(value_str, "lzo", true)) {
 		type = BTRFS_COMPRESS_LZO;
 		btrfs_set_fs_incompat(fs_info, COMPRESS_LZO);
-	} else if (!strncmp("zlib", value, 4)) {
+	} else if (btrfs_match_compress_type(value_str, "zlib", true)) {
 		type = BTRFS_COMPRESS_ZLIB;
-	} else if (!strncmp("zstd", value, 4)) {
+		level_pos = 4;
+	} else if (btrfs_match_compress_type(value_str, "zstd", true)) {
 		type = BTRFS_COMPRESS_ZSTD;
+		level_pos = 4;
 		btrfs_set_fs_incompat(fs_info, COMPRESS_ZSTD);
 	} else {
 		return -EINVAL;
 	}
 
+	/* Parse level if the algorithm supports it */
+	if (level_pos > 0) {
+		const char *level_str = value_str + level_pos;
+
+		/* and if user specified it */
+		if (level_str[0] == ':') {
+			ret = btrfs_compress_str2level(type, level_str, &level);
+			if (ret < 0)
+				return ret;
+		}
+	}
+
 	inode->flags &= ~BTRFS_INODE_NOCOMPRESS;
 	inode->flags |= BTRFS_INODE_COMPRESS;
 	inode->prop_compress = type;
+	inode->prop_compress_level = level;
 
 	return 0;
 }
-- 
2.56.0

