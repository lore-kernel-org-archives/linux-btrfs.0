Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293163;
	b=J3WSDAZ4euyVK99C0LCLXDhZS0CH8JxHJIKXRcTnxHBlZqRsjvmhf/YFWTWx5IgV93xd
	 26cpa66uAVuwt3mKLrIeGlKP5FpOtvdyvND5tJP34N6z2kIE58wk1O24zznvgYeXsx/GW
	 K85/2MIVqgNGqkY7+81W7mSPWUgYUyjltJfgNT2KUX9jl3PiFqy9hHXThV7iODYfFJT5z
	 1WoGKPGEgEHBeUDIxV91DW4HfnMULNvGplzNUIeKjVmeqoof9XcnXd3V9ofPjC10adGxy
	 27zJGHK8VjOAiRLYdHSSj6x6TPEAkm4Fqre2PMDzx8uwxv1/I0nOKD3Y3Xlm8xxNl+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WGtTYsgHZU2Xo1JHDEb/zFgOTE/Pnd35ZkM7zjcF8u0=;
	b=4hbAyx++m+4WH9rz6Lbdk8EF/5QR5hCmRNi2dH0S3c4nXRqfsVF9EwdQMsiC8MmYmh8H
	 5tWvahHOCeBix/OXj9pLL15tI3SQXoTFHcdnqfLmTl98N2Mxcxbty4ftNLW1r691NudtD
	 Kuu23DqstdNNMFLKtUgPhx8g6Q2J1nnkhQPztV7NZdL0/l8TKoY2ArICuye3ZEseIO5S2
	 dSDwS+irv+YC6CfvOkf9YRqjADcJ6br88cr6pvNYyVEEL7N3/psOf5j6QtcKYKBcE6X7k
	 /pJ4co1Wv3cGJprw2LwWnOEHMd/RoONMgf7m1gKodyhqE5E6g2ZVyMAcD8d5Tjs/DTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2mHZbnh;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F921606A32F
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 10:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F921606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2mHZbnh
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dee593f18so13462347f8f.3
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 02:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293162; x=1796897962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGtTYsgHZU2Xo1JHDEb/zFgOTE/Pnd35ZkM7zjcF8u0=;
        b=V2mHZbnhQdZVTrlfMvphwgUhGOoGXe3mD5b1CT4mf2uIVXhIKfZfeaTLuAOVn7meZQ
         bkX89019zG3JreBXyAbwdKu9x8bHR84fGTlROr9BB1MDWgyWEul25xCPJn++Lz2nGtnV
         V7+P9RvTMxM6cbBvuWwiVrhuPWNUYcvfthtuUtborsx4mRrYlTW7W4dc9Mu4kRPGS1dd
         iOEU/mpZf6wPSCiU6bgOhz2yLGa1UW3rHZ754FRYMHjtFDvwaeTraB6GCxwD8Twk3HHF
         NVdnEcbYsgqnfsNYHZZcg5eIOLMLfELS2ExpT2Eb8Y8nq+wrc8x3Lwxa5oPyDrcHefNI
         kLxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293162; x=1796897962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGtTYsgHZU2Xo1JHDEb/zFgOTE/Pnd35ZkM7zjcF8u0=;
        b=AZj/5PmaNCKGbM6eLALfoyGHgbsMfe4FtaP5DphLsVftZcVTI2rMVP2mYvQeqxlGyU
         hcXkn9eSTCXFvYvXnFIJN5vg1C7bHOBNcXItKo4ckY5XRCnlIlmwvZA6BrhEpfzc0DnY
         TAav6rImmB/T9VXZWM5zfbf4zVyd1J0YmqC9JYQCTQ1a2SFLNJ1LGsnQVvNQWo8BLsQR
         8u377BUIpa1xlpX3NuOZJDKHpvPJc5eeOkoCQsYhFIcWtHb/cJIbjd7jvKuQu+Tt+dQ/
         rboPDMJArKGPXJNhRQlgKUDeK+xqkCl/A/8DWea138qA2/t43hcfryBy4mvHjk3guO9V
         oZEg==
X-Forwarded-Encrypted: i=1; AL+hErEasvFB+i1O2Qr+lpjBGk4XuXmwr2o7Vh9jyvRHtNPtGncVBS2ITUNiuVOF7rKHxszbUCNTm4OZCBGBGA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+wvyoHniNQkv/10itvLKiK6qStdiWajoFCfRrVBZWxeKs5umQW
	Qy5yqydfuNpOMJFPNM6B7vsAUnLHebJvnCodj9ruDASMSZ4qAfcbFACr
X-Gm-Gg: AZFdTZduudIuOUNQ1aN4l9zwFSDcHxGwmdDdJeaxpwl3mtAK4aCoU8q8R/zpVytRpi9
	WKL7FMlpPz+WWz5zk1xTBeae97uHy/cZHmILoRNb5zkeObmTS86WLpyy/+hWSXX6k1h15T1hPDc
	/2c9DZElSsHJqLHdWGBIOZO+4NH93YAhL4Skr1B9yfzUZXBWirf63gjEe92e2Qhim8C+iGNIIue
	ati9Pq7lP1VVfpeKOTyYWRWRh4M/hLwpd/vXm2a/56F5cKgHgidL1yaDq80R8TvkQvyIl3dk+Yq
	BluYA0OyaK5Ttf3RYoShhXamTFH3tfBo8TiTCSOkMCzCMTHmYF3JAezCCDvm98rnDHBrIal7O5C
	btl7m7KNGkff8rAUf3nCwWF2Cdn16/yoJdiXwKWcFS9lm8GRXc0+eJjH0W4cojixhyxzCjOodlF
	WzoG1kSzEYO9+35v/MmSH1//BPEZiUnw0SjnJGY7iXMU2/LT6CW5xNApy+Dgh2McFzBMNtOMF7w
	+UU5F/EIYHnAhqmNWSDhxUeIve0qVa2Tzmrxw3zsUvwiYnpZfCzuRp96jL6Wg9skDmgq5ylpaks
	jBqUdBEBoLLtlPc5+Zt8ZnxZ
X-Received: by 2002:a05:6000:41c3:b0:4cd:2310:d329 with SMTP id ffacd0b85a97d-4cd2310d9camr8006777f8f.11.1796293161588;
        Thu, 03 Dec 2026 02:19:21 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm85402565f8f.16.2026.12.03.02.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:19:21 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Zygo Blaxell <ce3g8jdj@umail.furryterror.org>,
	linux-btrfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 RESEND 1/6] btrfs: export btrfs_match_compress_type(), move it to compression.h
Date: Thu,  3 Dec 2026 11:18:59 +0100
Message-ID: <20261203101904.204251-2-koray.fra@gmail.com>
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

Export btrfs_match_compress_type() from being a static and locally used
function in super.c and move it to compression.c, exporting it in
compression.h.  This allows it to be used in the next patches as
validation for compression algorithm names.

Assisted-by: Gemini:3.1-pro antigravity-cli-1.1.5
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/btrfs/compression.c | 17 +++++++++++++++++
 fs/btrfs/compression.h |  1 +
 fs/btrfs/super.c       |  8 --------
 3 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/compression.c b/fs/btrfs/compression.c
index b12b7f1b31fd..9f0e42424e86 100644
--- a/fs/btrfs/compression.c
+++ b/fs/btrfs/compression.c
@@ -1646,3 +1646,20 @@ int btrfs_compress_str2level(unsigned int type, const char *str, int *level_ret)
 	*level_ret = btrfs_compress_set_level(type, level);
 	return 0;
 }
+
+/**
+ * btrfs_match_compress_type - Check if the string matches the compression type
+ * @string:         The string to check
+ * @type:           The compression type string (name) to match against (e.g. "zstd")
+ * @may_have_level: If true, the string may have a level suffix (e.g., ":1")
+ *
+ * Return: %true if the string matches the type and, if %may_have_level is %true,
+ * has a level suffix, %false otherwise.
+ */
+bool btrfs_match_compress_type(const char *string, const char *type, bool may_have_level)
+{
+	const int len = strlen(type);
+
+	return (strncmp(string, type, len) == 0) &&
+		((may_have_level && string[len] == ':') || string[len] == '\0');
+}
diff --git a/fs/btrfs/compression.h b/fs/btrfs/compression.h
index 1022dc53ec51..e67ba47b4cdc 100644
--- a/fs/btrfs/compression.h
+++ b/fs/btrfs/compression.h
@@ -97,6 +97,7 @@ void btrfs_submit_compressed_write(struct btrfs_ordered_extent *ordered,
 void btrfs_submit_compressed_read(struct btrfs_bio *bbio);
 
 int btrfs_compress_str2level(unsigned int type, const char *str, int *level_ret);
+bool btrfs_match_compress_type(const char *string, const char *type, bool may_have_level);
 
 struct folio *btrfs_alloc_compr_folio(struct btrfs_fs_info *fs_info, gfp_t gfp);
 void btrfs_free_compr_folio(struct folio *folio);
diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index b424cc836bd4..372d4e75bfb6 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -270,14 +270,6 @@ static const struct fs_parameter_spec btrfs_fs_parameters[] = {
 	{}
 };
 
-static bool btrfs_match_compress_type(const char *string, const char *type, bool may_have_level)
-{
-	const int len = strlen(type);
-
-	return (strncmp(string, type, len) == 0) &&
-		((may_have_level && string[len] == ':') || string[len] == '\0');
-}
-
 static int btrfs_parse_compress(struct btrfs_fs_context *ctx,
 				const struct fs_parameter *param, int opt)
 {
-- 
2.56.0

