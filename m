Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293164;
	b=hAreQn1iZLrvHXnwqD3LK5OYkdCdEyuaT18ZIQY0/YrSAmntNDfgq1Nq5uscRGzIEwM6
	 z0EDQ3rF/3fXwBnVyC/iQI9QDQnsZow5EVF4iFuRIHM+YPnwaivgFgcqPn/d6tKyN8/bn
	 ZTdajdUHw3hOxLhFc65wYMVhQc7XDA+jMGHtmCUjlAS8d6rj6VFmZHfKmwgrUTQmoqlAg
	 kl1frz9YzxOyJO0XAOMeRhqvVfH9W2CHAhB438GynqpG/P6tWYdKNGHAelJyKhwi4HtRH
	 PLvgzIafgTdMSw58RX/6lJk+AEdyO5EIlTP7tqHDhbkNyxiz0cRcLgATp4P2mDTdIVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AdI/eon8A/CzNBGX83JVE2YSRlHTuYUC+ShbS+v5DuM=;
	b=NzA28lnyULrC4L0QEbn1iVXN2OV4LCTUxq/6t397zBkSikNba8N+MQhiXPcK6QqtzBhy
	 PagO16mbp5ecZfwG+EgVUzvSNDR0q6fxz9BTbPWNc0SwDFi2ONc965dKkwdMqDocz7ZfQ
	 osdhrV8MKwSgQZyxFajodgGFMLxwAN80qhdV1zaXq+XHZP6I6W41v4hAnxziwWACgzZ8s
	 s2ExVTmPBaw03QqyXAVBfFh+lXr/xDxYWv5eA4Wkw35XqQavAES4jQAu6zs81CAb75rFw
	 d7hNQF8pCwEmr9adQ0987phyVfHGKAXAJ0QY2a6tkE1FjsBrTTOmb11YBXPwpJERjMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYPYgQLJ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071F5606A681
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 10:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071F5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYPYgQLJ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4aa5833c263so13451495f8f.2
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 02:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293162; x=1796897962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdI/eon8A/CzNBGX83JVE2YSRlHTuYUC+ShbS+v5DuM=;
        b=OYPYgQLJVNo/ebqrv0x9O0gV+aedag4m95w2VUUahB6fO15AcnaP9njmHL34DMGdCa
         DVo2xxSOOQ8DTHE1x+yvtnroSZfninUqAYystJECI4KDQHRRXQrkUb6hElcMI3FigQbe
         5oLLExT6sZ0IeAODVUr3a5ANEu5RRPuedsXTlsI2ZUP5RckdgApCu8GnA/yfymJS6Jpn
         B0hA6i2A/Bbw8dyylN5EhsE09DA0zojnR9d2oF5h/HMgHG4RDCj2gaOXUrdp+BZ3pkTA
         xxaouwGupZKaifMensIW+j9KNex/VYGHRtxOKHYaadEZ2R1JIBdc63NDpoxJgYqil4ll
         VJ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293162; x=1796897962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdI/eon8A/CzNBGX83JVE2YSRlHTuYUC+ShbS+v5DuM=;
        b=l5y7AQY9cDZe7G/8rULtPKoCktwXmrPsMpqfRLKiQumwsLJK04JO6Y9u8Mf+LNnpro
         JmwAsTyillOEPwqQR0+GxObgziJpwURj6LkjdlDXshJdtVS53DRxaqI7wVeHHd2T8F+/
         MAp7VZamiZelf6AxuCZuQ3/cjzzoYNFTEwV/LPwS6MYOMy36XksM3g8puascUGTs6SXx
         u4+qjMojqpk8MH/DAN1ZNEM/TYUMsdGa6U0YgkSNn2o4GXhm7dEUBxNcZs/jj3iMQ36T
         XmEaHrdp8Se+jCMrs4/tc/1t77QqNYG73CLBSCDYEBFtiYqm9qmBY8BTi23zyzjP0aQm
         yJLw==
X-Forwarded-Encrypted: i=1; AL+hErGQeP56nuXsgZtRBMsBEzZ0/VaxjaVqbY/EsImL1YE8z721qXPiajWW3JxhS+iNqzo/F9w49nyQkEnypg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9DYbDGyyVI4/s96+qXdfhB7W5hxbSQljNAT2pcllp5/+ImlZzP
	tkMtF260htnVYCAqS3dU0Slhs/DPgUEflpMH5yXn9KIlqLVwKzTswus7
X-Gm-Gg: AZFdTZdgDEY0fX0RDUofomUxJI3ytm5aKc4C/uu0LBHxT+zA74guRZheJx2kjX/lByi
	q26hi/RBuKERzVx8nRbPd6eSrdYNSeNi/anmuCumUrPw3C2XOqmj0mVsOQJNCwPbswhm86OM6bz
	rGrjm7yO/rbkyETeU+e6mNuMougZ7027hGEw0yqG9dXJYhBqDcEdAGoFFkQlJZh0YcL4RBsZw9B
	Oq186bcE07PuKidzOxrA8utTo5DeQiTYiHQYH1/pWKxGaWL6bCLkgAxYqDxpYCkmJXU9fU1ueVh
	R0W/INAvcWa3tZAP/HvBJh2PwAP+70KxpKmLCutd0R5ELG/wcznG6gP7P3OIVob/VA1Ui+aaser
	V3JnQNAtpMWfV/ggStM7uG+fxAwSeTYYWqFdK8tp88N9QzRWwHXZudNZTuTL5yhrYd9r0x6SQya
	sWZQgLk0jkdQNCleZ1BITZhoa9Gkp+isZsCHnSx57Zj5nsDl/ZFVIs3dVZj98LFkZptNotPuUGF
	BPHnBM4XvRBfVu7PTUXEuPwKkX4RlEz6FZ/+IvWzwHfw61nWSmqXxdq5gWuJ0Y1WZdMh/bV42Un
	RCG6/w+FQbq8K5dhrbZOKsc2
X-Received: by 2002:a05:6000:1847:b0:4ad:d65:ab13 with SMTP id ffacd0b85a97d-4ad0d65aed2mr81016531f8f.51.1796293162392;
        Thu, 03 Dec 2026 02:19:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm85402565f8f.16.2026.12.03.02.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:19:22 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Zygo Blaxell <ce3g8jdj@umail.furryterror.org>,
	linux-btrfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 RESEND 2/6] btrfs: also validate compression levels in btrfs_compress_is_valid_type()
Date: Thu,  3 Dec 2026 11:19:00 +0100
Message-ID: <20261203101904.204251-3-koray.fra@gmail.com>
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

Change btrfs_compress_is_valid_type() to use btrfs_match_compress_type()
and btrfs_compress_str2level() instead of a simple strncmp(), which would
validate even incorrect strings (e.g. "zstd:invalid" or "zstdinvalid").

This also makes the function validate levels in the same way the
compress= option gets parsed, allowing bigger or smaller values, but
still clamping them to the min or max supported.

Furthermore, remove the len parameter, since now it requires a
NUL-terminated string because of btrfs_compress_str2level(); this change
is fine because btrfs_compress_is_valid_type() is used only once in
props.c by prop_compression_validate(), which now uses a stack-based
buffer and memcpy() to convert the user-supplied xattr value to a
NUL-terminated string.

Assisted-by: Gemini:3.1-pro antigravity-cli-1.1.5
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/btrfs/compression.c | 18 +++++++++++++++---
 fs/btrfs/compression.h |  2 +-
 fs/btrfs/props.c       | 18 +++++++++++++++++-
 3 files changed, 33 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/compression.c b/fs/btrfs/compression.c
index 9f0e42424e86..b1f8323fffe7 100644
--- a/fs/btrfs/compression.c
+++ b/fs/btrfs/compression.c
@@ -70,18 +70,30 @@ static struct compressed_bio *alloc_compressed_bio(struct btrfs_inode *inode,
 	return to_compressed_bio(bbio);
 }
 
-bool btrfs_compress_is_valid_type(const char *str, size_t len)
+/**
+ * btrfs_compress_is_valid_type - Check if a string is a valid compression type.
+ * @str: The compression string to check. Must be null-terminated.
+ *
+ * Return: %true if the string is a valid compression algorithm (optionally with
+ * a level suffix, e.g. "zstd" or "zstd:9"), %false otherwise.
+ */
+bool btrfs_compress_is_valid_type(const char *str)
 {
+	size_t len = strlen(str);
 	int i;
 
 	for (i = 1; i < ARRAY_SIZE(btrfs_compress_types); i++) {
 		size_t comp_len = strlen(btrfs_compress_types[i]);
+		const char *comp_type = btrfs_compress_types[i];
+		int tmp_level;
 
 		if (len < comp_len)
 			continue;
 
-		if (!strncmp(btrfs_compress_types[i], str, comp_len))
-			return true;
+		if (btrfs_match_compress_type(str, comp_type, true)) {
+			if (btrfs_compress_str2level(i, str + comp_len, &tmp_level) == 0)
+				return true;
+		}
 	}
 	return false;
 }
diff --git a/fs/btrfs/compression.h b/fs/btrfs/compression.h
index e67ba47b4cdc..c63bed9f4152 100644
--- a/fs/btrfs/compression.h
+++ b/fs/btrfs/compression.h
@@ -132,7 +132,7 @@ extern const struct btrfs_compress_levels btrfs_lzo_compress;
 extern const struct btrfs_compress_levels btrfs_zstd_compress;
 
 const char* btrfs_compress_type2str(enum btrfs_compression_type type);
-bool btrfs_compress_is_valid_type(const char *str, size_t len);
+bool btrfs_compress_is_valid_type(const char *str);
 
 int btrfs_compress_heuristic(struct btrfs_inode *inode, u64 start, u64 end);
 
diff --git a/fs/btrfs/props.c b/fs/btrfs/props.c
index 7cc82366a1df..d196b73f4ffa 100644
--- a/fs/btrfs/props.c
+++ b/fs/btrfs/props.c
@@ -18,6 +18,15 @@
 #include "super.h"
 #include "dir-item.h"
 
+/*
+ * Max length of compression algorithm:level string.
+ *
+ * For now the longest possible string is "zstd:-15", which is
+ * 8 characters + 1 terminating null byte.
+ * Rounding it up to the closest power of 2 gives 16.
+ */
+#define BTRFS_COMPRESS_PROP_MAX_LEN 16
+
 #define BTRFS_PROP_HANDLERS_HT_BITS 8
 static DEFINE_HASHTABLE(prop_handlers_ht, BTRFS_PROP_HANDLERS_HT_BITS);
 
@@ -295,13 +304,20 @@ int btrfs_load_inode_props(struct btrfs_inode *inode, struct btrfs_path *path)
 static int prop_compression_validate(const struct btrfs_inode *inode,
 				     const char *value, size_t len)
 {
+	char value_str[BTRFS_COMPRESS_PROP_MAX_LEN];
+
 	if (!btrfs_inode_can_compress(inode))
 		return -EINVAL;
 
 	if (!value)
 		return 0;
 
-	if (btrfs_compress_is_valid_type(value, len))
+	if (len >= BTRFS_COMPRESS_PROP_MAX_LEN)
+		return -EINVAL;
+
+	memcpy(value_str, value, len);
+	value_str[len] = '\0';
+	if (btrfs_compress_is_valid_type(value_str))
 		return 0;
 
 	if ((len == 2 && strncmp("no", value, 2) == 0) ||
-- 
2.56.0

