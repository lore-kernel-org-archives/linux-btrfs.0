Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181392;
	b=aeowY+I1OzCxl+8lav/eqT8kIUuiWBykBPBxPB92zYrhMYUvw6L8k9Va8knqxxxxMfe6
	 ixQO+prhJpxGQ8092yd+BKizGmWFkmkTyzBoKxTAox/74WLigc/BieDM/+gTHzo5ORnTD
	 t5p9kv+GmgjhFjy4QpZJ4iwpjhbxsjFUBpwVCtSE7hiLqcLKT6/L6ELVYVbN+E6pegva2
	 VATUtgB4135SYfkzKcCJFSfXdFNKnlt3rftnGTSC1WeWiEYaZuImP5DLkhSbhHr0L6axV
	 mMiMnpspNFJPRQfFCxu6OBDETOzMS3G/PWJXpWE7SPZMekybaTHPkLokYaEGkJjGMkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A3izni1wwmUKlTd5Ugbvucc6aYsU/9ooLt53ggqhARw=;
	b=dbKYUVXdHh6vBXsmDUl8O50AHqrWDjctghI0z5kov4fS+NY1TmjHtARSVEAOuPd+4L0q
	 EeRT4GQPa89f1lOYD90kdqGWvXXfDio7xI43h4ySZtgmeEmomY4TYlKOngBsvh9pqXtjQ
	 WAW40lvubG2ZHEVTlXnPYrrSl6odRsiOss4F2blGLOwaGgY/8CZgjULmATE/JsSniOIo5
	 9M8H44kFqzEfWfWgapNok6md/24uSoIxyQoodAZ8sD+IGwqBxOePcMRXWvo+brXHnZYUP
	 J2yfa/eG7PopLwr3x5Gqzdw4Pr6NVvn4d0jMkW3ZjOqxUtcxTc/WbRtZTJc1x6zyLTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9pwAf1h;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDC9606A6A2
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 03:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EDC9606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9pwAf1h
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10454402f8f.1
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 19:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181390; x=1796786190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3izni1wwmUKlTd5Ugbvucc6aYsU/9ooLt53ggqhARw=;
        b=f9pwAf1hqiXJIx2lyZnH76YVrtPkZjHo06nDfrZE3eqK/iBbHYCRbl6gw1HD0MZES6
         oakTdnK5YpwK6oOZTdeWvKjJaGR8XYfjAMD4I0AuE8bzEYHIy3Fk2zDopPWr1qazbeG/
         cDa3y2QwET7vJMRrYnppsi3z4zfVt2WJJQ9q4rrK/k7XRNjOAf/qjvULSAgXHccxv3Bb
         PcqVuYtDbvhm+ugGmjvBNHNk0vrDI0JfdL/hQVS4jHy5vVRtcSs4lxWw0rZoq67Svzry
         WwxhkCLTo4hX+8zdLgxs2+/0tB7j0xqo2Eiq19dr7xmY6afaqS6tzKlWJY2Mj5SwF2ie
         4KHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181390; x=1796786190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3izni1wwmUKlTd5Ugbvucc6aYsU/9ooLt53ggqhARw=;
        b=pNW3/+IFsY/sWKLPyR+0KKGuJ6n0mLzAY9BNOOLir9GjaytLyFOq379NCCx/19e68H
         xerWYU016Xi7gCcOecJGe8RF/BLgQgLXzF0zUsX3C8yn/X/5pCdH41lZi3juVbQnwynb
         S1jgWsGAfWufdasO89TO9TkYVg17uVQ7Q/fQTzOB0XxI0Y1LAiqUs7HY8Q9luAWZe7cP
         ugTWbe57hVbg4ughPSEyEM5ZgSbzmMi/a7cE4OBUhwbn15UNVAlSiTfECsJzTjRm06xQ
         nHAqw0jfozlce0mFQnmh1ub9pw68xYtfPyzzDggaFI51A/Nyn9S3XcDdbTpDNccpUEZv
         ZpKQ==
X-Forwarded-Encrypted: i=1; AL+hErF7PFboXyXO/vQeoerfAhOXtEHm4xzQ8WGWEKiNT2LUoEoWzneI1InUhJNY+qek2Ofz0FogmdmN0metCg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/SgRBNAdUJ6TIhahCjJ5h52KywBg4l9n/zLLGIUnG2V6d8F09b
	uOQ7ypO0MKdmB/9L8nGg7r63WHCbyZXrFpu7IwjBtEsKRy/4d44tor3xWhKBWk4S/JBUsFPN
X-Gm-Gg: AZFdTZdemije6ExSS5UBkj9m9IbsaXv8N1z/eRhsMSoHJECzhYHWqQGB+aUe+VSXhj+
	zadzRfjnuFdyPxxWZ2NRM1ADR66kcFswQYRCRfP95ZoxdM3lkG8P0YKpD5dMreyeQLXhOP1oM0h
	rub5PgUMlGnDMe7Q723VkBGjcWBy48myDCAJtLXEz1YHEZ7E+VtY4BTuSYKMq0kFbUvJsyGcUoX
	c9+/AytX+6W96mUDRZ1+OsVDeWVxX9J0P3qoey+aGHVX7c2vnNeK3ROH3TSGJ95cXz7pNdf9dVg
	rBCOg+K6Qd8GmIG6zyqFRp0thrqsXBY0yWArb9Ky/xtI00uocUTkm5o9WkIQqQjgUbC4OTLiCS9
	DHJpB0wdO2pXUY1kPUNbvr56s5WPLX/T0J0EDsp32HR/M7YVex2oEajC1q46IoFANCInyKoyz12
	z7D6Rf9CPGmFgZRxVsSMqQGWThKcQOWGPUD4watFBkbbsuQeUSs8VA8r9s+1lHzJe7IQK5Cc/hI
	S8vlI7HXPA+LxERtMa9k9NyxOzRyxlgIa2N1HRuZQF7XunOAqF1gYnHVufMvaheW4mFnNRpYg2u
	VOSwEGqlZjIcmku+Zw8hIm00am+Xt8t8CPgDdhoQedVJa0KcycmHyjAHvtI=
X-Received: by 2002:a5d:6f0d:0:b0:4af:cd40:6fcb with SMTP id ffacd0b85a97d-4afcd40712emr62033329f8f.57.1796181390019;
        Tue, 01 Dec 2026 19:16:30 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:29 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Petr Tesarik <ptesarik@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org
Subject: [RFC PATCH v2 19/22] btrfs: Use PAGE_SIZE_MAX and PAGE_SIZE_MIN for compile-time checks
Date: Wed,  2 Dec 2026 03:15:22 +0000
Message-ID: <20261202031533.1665444-20-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in static assertions or to size arrays.

Check alignment against PAGE_SIZE_MAX in the static_assert()s for
BTRFS_MAX_COMPRESSED, the defrag CLUSTER_SIZE, and BTRFS_STRIPE_LEN in
scrub. A size aligned to PAGE_SIZE_MAX is also aligned to any smaller
page size.

Compute INLINE_EXTENT_BUFFER_PAGES with PAGE_SIZE_MIN, which gives the
largest number of pages per extent buffer and so is the worst case for
the inline pages[] array.

No functional change for compile-time page sizes.

Co-developed-by: Petr Tesarik <ptesarik@suse.com>
Signed-off-by: Petr Tesarik <ptesarik@suse.com>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/btrfs/compression.h | 2 +-
 fs/btrfs/defrag.c      | 2 +-
 fs/btrfs/extent_io.h   | 2 +-
 fs/btrfs/scrub.c       | 4 ++--
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/compression.h b/fs/btrfs/compression.h
index 1022dc53ec51..7b3506d4202f 100644
--- a/fs/btrfs/compression.h
+++ b/fs/btrfs/compression.h
@@ -34,7 +34,7 @@ struct btrfs_ordered_extent;
 /* Maximum length of compressed data stored on disk */
 #define BTRFS_MAX_COMPRESSED		(SZ_128K)
 #define BTRFS_MAX_COMPRESSED_PAGES	(BTRFS_MAX_COMPRESSED / PAGE_SIZE)
-static_assert((BTRFS_MAX_COMPRESSED % PAGE_SIZE) == 0);
+static_assert((BTRFS_MAX_COMPRESSED % PAGE_SIZE_MAX) == 0);
 
 /* The max size for a single worker to compress. */
 #define BTRFS_COMPRESSION_CHUNK_SIZE	(SZ_512K)
diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index cbc532b49c67..9795a612e3c9 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -1117,7 +1117,7 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 }
 
 #define CLUSTER_SIZE	(SZ_256K)
-static_assert(PAGE_ALIGNED(CLUSTER_SIZE));
+static_assert(IS_ALIGNED(CLUSTER_SIZE, PAGE_SIZE_MAX));
 
 /*
  * Defrag one contiguous target range.
diff --git a/fs/btrfs/extent_io.h b/fs/btrfs/extent_io.h
index c55b37cb24b7..ca86d619dfaa 100644
--- a/fs/btrfs/extent_io.h
+++ b/fs/btrfs/extent_io.h
@@ -81,7 +81,7 @@ enum {
 int __init extent_buffer_init_cachep(void);
 void __cold extent_buffer_free_cachep(void);
 
-#define INLINE_EXTENT_BUFFER_PAGES     (BTRFS_MAX_METADATA_BLOCKSIZE / PAGE_SIZE)
+#define INLINE_EXTENT_BUFFER_PAGES     (BTRFS_MAX_METADATA_BLOCKSIZE / PAGE_SIZE_MIN)
 struct extent_buffer {
 	u64 start;
 	u32 len;
diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index bbe74af3506c..426e00c1d59e 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -219,8 +219,8 @@ struct scrub_ctx {
 	refcount_t              refs;
 };
 
-static_assert(BTRFS_STRIPE_LEN >= PAGE_SIZE);
-static_assert(IS_ALIGNED(BTRFS_STRIPE_LEN, PAGE_SIZE));
+static_assert(BTRFS_STRIPE_LEN >= PAGE_SIZE_MAX);
+static_assert(IS_ALIGNED(BTRFS_STRIPE_LEN, PAGE_SIZE_MAX));
 
 #define scrub_calc_start_bit(stripe, name, block_nr)			\
 ({									\
