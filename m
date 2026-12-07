Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652400;
	b=j+Ac70eq1nFjMA2I+Ptpu5gzz/k/cBwpStCIfEF/7KICiUYDQZQYhunhCMcCzYKVqpvC
	 JTSgQlkyW1hwEVEQV03XCiEQu7QQQuG7B7oYkkQ1jlMeYsLvkFiwSfbQ4T9lacSSh/xk+
	 3wj0P7HmaVjNIiRe6IT0bJzGtz0mOkgnRTNYW8Umvmv/UpLZh/i5KwLww16COf3Ka1+5I
	 2+KXwTB6TJWeaG3Kc0RlfXDexoPClU8zLWaaONNuu+6TVbidO1bVBSx9yliQev+SpuQzU
	 rwChUQYIbS9wACca8d0lW7EnjadAl0ToxITAV54cgeh5eANBzawn7I0uIMgartb7sYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9yhRAfoHWnkGPYSb5qhQBsBqih14WMNvR8a+axa+3jM=;
	b=c9XYHfwYcHypP6DZBcJZ4FWBUttetTd5o+Ra9Wcps9mCzrSx5rjVGUcscGu+znRFtGao
	 HgJc1gRFTdZCGZIZvHWW4bGestcsNKStbjFRu7pfxARtpwDAFkOMt0A4grpymNumHmdr6
	 Iso7PIH/9x7XvaPU90mOS7S3V3xF/Y+JWFGsTpzf1DduBZMW3d1++vJGOYU9ly5vpsojR
	 SVlgAkRn0FiilfcF6oaKfhpkiz18034r93cJph33hDPubkuuTFHRM2NpRlCp7BYY4mzyt
	 bazAxdhTLaJB5s+A0AHf3IDP6MO+kSkE92e01FC/W87hQphSQYw3SpTyRWtqcf4/p7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ak+plQtH;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AD0606A33E
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55AD0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ak+plQtH
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso2201593a12.2
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 06:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796652397; x=1797257197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9yhRAfoHWnkGPYSb5qhQBsBqih14WMNvR8a+axa+3jM=;
        b=ak+plQtH0Bd4VMreTuG3bq0bEKP90tAdhAFw7eDvEThw+IzJiGjWDPG6U4FLyaersF
         AkMPROmiFtDE59ZpRnWTVpjkSbI0oaQWEYoX0iG8dWL8g2P5J3Y7k8gQCUAxefK8vvFO
         Kp1RzY5531uIU6BvkrETwX5GJdZ2tkBc7LDxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652397; x=1797257197;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yhRAfoHWnkGPYSb5qhQBsBqih14WMNvR8a+axa+3jM=;
        b=XraosvSy4iTTAi1yF8p5kZDZofksksghbPlabIignrfzNg7LoqzX5n8VDcH98rZoyz
         9qqn4fqbfWI2BaOdYW1XC6dcM6aKQ0ZoHTXfHCkTYgpuQybpHizgKzQe4IGIixqPOHcR
         e94VNIg33R2jhwW1KnSI74n7x3dbG7wuNF2X4+2oRNQ8tuh3tFocw5jXR0nFDhFZWlv+
         i/34g00+TA4cpMxDEPOaGacCfKMm3TXcsmSFgkdP7Gc07cBXFLdb/qudkqAG+2ehuPHI
         TJ72NNTSxDS0+wxJtzO49I2BiKLtE40nBoxTfZ9+SLNDkoIAbnbqevIhoGYh6/e3u92F
         lCpw==
X-Forwarded-Encrypted: i=1; AL+hErEkrORGKm6XSj6va8HI+eZRObJuICtOByVrbKrdIITgQf7fdDYVCQMIqMKHSS9EOCl9PIzfJyV19k25qQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/DNgUF2K/C6njbttOG4oZGO184Lz2lUfLTwijmi8gfIQ9pFEWO
	Gm/8twA7G6P6gUOiFt7puAVwX6hRI2aS2hAK+t6LMWjCCtRtsnCdx9uMIf819xYB4F8=
X-Gm-Gg: AZFdTZe/G2L2vk+W/BvFo72iZHPZofGW6jag0HLJjLXMem2oGf57tH1cc+Ei2PSWQZ3
	2bUjoZeBy8tYxzqUNSdt1IMTBFdVj25flGBx0wxtjv+qcUIkP1jifSe3yJQ3O3ZCo19WoEttlKX
	f02jPW46db9QbvO5gamZIyNK8BjJC0s1pAx6YRctEieUZLbWRl4hEhy3EQ0Kl8ESWHPIxNWyA4j
	gyKx5Oqu/xrXlMW6d6vu4ZI8+A3c9mGDM1GWij0SfH97qxCBqVyVGL53iDDd3RqiXIUbUnYsj6o
	431ApcwTIkt6jZxN/6yxy89VJXI+pBh+KM5CzTQNwqj0oFYZ2DiJ+OkLgUCepg58hVFQkPVQLwu
	oBc6dRlhxQA3bJz22MzxSIhf6uV16tX5f/GFQ1d0G9gX2PTcVaOO9hKHim4N+DMOdJ2Kj0oorlj
	35EuVOD0+kzhbnJTqRdKqTG6gIh+GIhLRIqKfS/j5ESXZq5pPbDIiHKbtHwdLCq8TA16sqfa9lO
	BxAgFi3lCR1wPm0AKOwM9HHTJu5uiHWirmhWZXhpXjRpfFchkXJh/Yt/8UNF34AUubZRIp3ewLY
	j5s2FIe07S12gGaBme7c5TIL+LL2Fz1w75MNDydcnXiROPBGZrETtnVitO1BaKMRHRXoVVkGAg3
	Alnx8qoUMi6A7Mey2V5VxtG3x2lp+pBZvDb97TkgrckhkoVSexjEA64asLuCQ8tjI
X-Received: by 2002:a05:6a21:398e:b0:3c3:6f6c:aa21 with SMTP id adf61e73a8af0-415625252c7mr10493632637.11.1796652397426;
        Mon, 07 Dec 2026 06:06:37 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1584a8d7esm1102636a12.17.2026.12.07.06.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:06:36 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] btrfs: fix out-of-bounds bioc write during dev-replace
Date: Mon,  7 Dec 2026 19:36:32 +0530
Message-Id: <20261207140632.2586581-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

Since commit 1faf3885067d ("btrfs: use an efficient way to represent
source of duplicated stripes") btrfs_map_block() gives the bioc room for
only 2 extra stripes while a replace is running, and
handle_ops_on_dev_replace() adds one for every stripe on the source
device.  A valid chunk has at most 2 stripes on one device (DUP), but
nothing checks that when the chunk tree is read.  With a crafted image
whose RAID5 data chunk has all 3 stripes on devid 1, replacing devid 1
writes the third extra stripe past the end of the bioc:

  BUG: KASAN: slab-out-of-bounds in btrfs_map_block+0x1017/0x1d50
  Write of size 8 at addr ffff888044fedd00 by task x/9446
   handle_ops_on_dev_replace (fs/btrfs/volumes.c:6977)
   btrfs_map_block (fs/btrfs/volumes.c:7466)
   scrub_raid56_cached_parity (fs/btrfs/scrub.c:2100)
   scrub_raid56_parity_stripe (fs/btrfs/scrub.c:2260)
   btrfs_scrub_dev (fs/btrfs/scrub.c:3170)
   btrfs_dev_replace_start (fs/btrfs/dev-replace.c:715)

The ASSERT(nr_extra_stripes <= 2) comes after the write and is compiled
out without CONFIG_BTRFS_ASSERT.  Mounting the image and the ioctl need
CAP_SYS_ADMIN.

Check the count before adding an extra stripe and fail the mapping with
-EUCLEAN; BTRFS_IOC_DEV_REPLACE then fails with EUCLEAN.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 1faf3885067d ("btrfs: use an efficient way to represent source of duplicated stripes")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/btrfs identical to mainline
c3500c5ef648; the patch also applies to next-20261204): replacing devid 1
on the image hit this in 3 of 3 runs before, 0 of 6 after, where the
ioctl fails with EUCLEAN; a DUP chunk replaces as before.  Reproducer
available on request.

 fs/btrfs/volumes.c | 31 +++++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index d297acfcf2fa..a8bbc146a5dd 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -6935,10 +6935,10 @@ static bool is_block_group_to_copy(struct btrfs_fs_info *fs_info, u64 logical)
 	return ret;
 }
 
-static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
-				      struct btrfs_dev_replace *dev_replace,
-				      u64 logical,
-				      struct btrfs_io_geometry *io_geom)
+static int handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
+				     struct btrfs_dev_replace *dev_replace,
+				     u64 logical,
+				     struct btrfs_io_geometry *io_geom)
 {
 	u64 srcdev_devid = dev_replace->srcdev->devid;
 	/*
@@ -6955,7 +6955,7 @@ static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
 	 * the dev-replace process. We can avoid cloning IO here.
 	 */
 	if (is_block_group_to_copy(dev_replace->srcdev->fs_info, logical))
-		return;
+		return 0;
 
 	/*
 	 * Duplicate the write operations while the dev-replace procedure is
@@ -6974,6 +6974,17 @@ static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
 		if (old->dev->devid != srcdev_devid)
 			continue;
 
+		/*
+		 * btrfs_map_block() allocated room for 2 extra stripes, the most
+		 * a valid chunk (DUP) can have on one device.
+		 */
+		if (unlikely(nr_extra_stripes == 2)) {
+			btrfs_err_rl(dev_replace->srcdev->fs_info,
+				     "too many stripes on replace source devid %llu, logical %llu",
+				     srcdev_devid, logical);
+			return -EUCLEAN;
+		}
+
 		new->physical = old->physical;
 		new->dev = dev_replace->tgtdev;
 		if (bioc->map_type & BTRFS_BLOCK_GROUP_RAID56_MASK)
@@ -6981,8 +6992,6 @@ static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
 		nr_extra_stripes++;
 	}
 
-	/* We can only have at most 2 extra nr_stripes (for DUP). */
-	ASSERT(nr_extra_stripes <= 2, "nr_extra_stripes=%d", nr_extra_stripes);
 	/*
 	 * For GET_READ_MIRRORS, we can only return at most 1 extra stripe for
 	 * replace.
@@ -7010,6 +7019,7 @@ static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
 	io_geom->num_stripes = num_stripes + nr_extra_stripes;
 	io_geom->max_errors = max_errors + nr_extra_stripes;
 	bioc->replace_nr_stripes = nr_extra_stripes;
+	return 0;
 }
 
 static u64 btrfs_max_io_len(struct btrfs_chunk_map *map, u64 offset,
@@ -7463,7 +7473,12 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 
 	if (dev_replace_is_ongoing && dev_replace->tgtdev != NULL &&
 	    op != BTRFS_MAP_READ) {
-		handle_ops_on_dev_replace(bioc, dev_replace, logical, &io_geom);
+		ret = handle_ops_on_dev_replace(bioc, dev_replace, logical, &io_geom);
+		if (ret) {
+			*bioc_ret = NULL;
+			btrfs_put_bioc(bioc);
+			goto out;
+		}
 	}
 
 	*bioc_ret = bioc;
-- 
2.34.1

