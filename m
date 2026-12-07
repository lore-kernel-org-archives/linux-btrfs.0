Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665363;
	b=3GFgg8U/K9KVRzNWfFZIRL1MEAeuvnvLDKq3bt6UdEDyC0BFjw907zmoQT7Rqd5emY3F
	 pJVEb6TJTGv2qNjGVUKtq6r0YqqEh7uePBKVguMl3wyQG9R6rmvjAo1vWzmN9MuleQPGB
	 axGdFD/0lM5bVgxxn+jANx0KIl1iLWCZhpCLCW3pluTpor/+7AhP0gWjyiXHhQvLo09Lt
	 K4MgxCpSCIRORtVFJwYTamfxT/3wYQYJCy3ZqldgoORKgoHjyreEeDLNbwymhwEIEz6Ds
	 uhVV8/tluVGzp9ZmQv9pUh6o63EqBiihw20YEZBMGHWuVTWn4ZTMZs4yZUErlat9Adw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IHA/0HnzNw1m865mAn1aYsaKDCD/9lPXJCoQxTVBLKQ=;
	b=CII0QATgmRdsL1XA+AsSiugQIGdJxDX7uFp359CocOFd9d+UJsIWQ48zZGf/10yP6fuw
	 y33XxWya6txAJlbyKMgRx14Ff6B3MiHLCP0PScy+RyOOFQrZPR4Oowa97lyd036knxJQb
	 Ywa9V3/no0PabeNi6vHR4rTrZP3LvXlYscvS1POKJPI0S0R5OcM3kNlGL4Y7Hr0sbnH3z
	 QmF+cF6Ra/vdeQWcUpWTm6x7avBslNI415OXjDhH7k6LpjZWEA5BlGLX9UasLAWbJKmN/
	 jp3Iqha5NbaJRA8yS9aYXAghQsqOIETFTs1gdoyIr2szQPx6zJg/8JnbQUAh41QadjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QqdhxNuv;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C893E606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 17:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C893E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QqdhxNuv
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3866a784546so5084783eec.0
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 09:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796665361; x=1797270161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHA/0HnzNw1m865mAn1aYsaKDCD/9lPXJCoQxTVBLKQ=;
        b=QqdhxNuvPKTiTnU5MEvm2SbYFmcsYrtkd9fXmPN9b0QDlQ6JYzJA8uiQCECfvH05iy
         yTIysqCLTVnapJksf5LI70ubMLbDcQwfes4f3HYvWviX89YBrie6G3TfzwAlHVGDJt4z
         t5D2b2EJJupB730BGjdzxsklgfiuMfTFMiItI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665361; x=1797270161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IHA/0HnzNw1m865mAn1aYsaKDCD/9lPXJCoQxTVBLKQ=;
        b=PadN+k+KWCbImK0wFV1bKqaWiMCnJyQxji0vUIYwU3Anya/SiMo/VfaFawpAVuCN2r
         AIkzwPDTkoP8FACvJYo0Z8z7cAp/AzQz/2B2OQBD2ptscqM1hDgJ+BY/h52L4fvD9y7w
         i1e49E3pIcLttP8lyuJcb1Ghx2vg8KguDzpzZtOaEyY3psbG+NVyoBVHJs2zdz0PJ6Q2
         m2i9LrWgzpGpaAaWsmy1bmB2omW6rLQ/w7ZbSmFwFyfXbzd+jwcQKIpvUHuBDcXjN7pn
         wxP3uORLYvG7uL8sZuMNn0EVao3hPNqxlJXEisv6MgUAa5kgfA+BCPp/kkIjVsRlGeQ3
         5Hkg==
X-Forwarded-Encrypted: i=1; AL+hErFRn54n4+o4y3yfcCQCDydcNFvfCvR36wyMmHnGCrv4okArgUKp2NVYqZZhnKoEDJC29MgscZ7gHeLbDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uESkaTm1NWH60r0EHHrvUNMd8PgYpbnmMtYZ+89uiTupt5Vl7Cb
	tPJpoXeJXaKuIpz/G+jU2ROeMu9dRs3kUxLpkAQg0ndv8fcFJmh34fZyPAbfkaopaRs=
X-Gm-Gg: AZFdTZciYTbxdZLu3QqNMlQNB2TAYuHvkr20we7i/Xgo7zh5WACXIT6XiAf0GR1zZ8T
	j2G/6ej6f11oVcw0gttNOIg2YLKlr/+p4PVKERD9IB6fTKterqvVqQZvdNoHdueyk8dAgK68Ns2
	qGQgQuT2LqhSqZVCz5zqcNlbJExD1hitNrX9MJghs+/OaCXHmmzgN6O0CdzZXXlBeHeyg8pfMub
	j36kuaGRXg1mvVJg9N220D1CQctu9Nq/atDakLOBDjp0Hgnwh+u5YdhaDc94xzIx0hON3oC7mho
	/+rbQUSU6HN4IqUTk48IEMuDxDDSkLAYioPGE6+BVI/3SElU3nVy0xZe8pCzpF54IjLtBMbgcV5
	iXmhoZLxdKR8f5WO48sX80WfmJH67w54uGixBKSwc5NginyPlXi5KWjNQSlV/jVF7QSVBpO3G6t
	zGyw3AOvn+s3KFlchm3vA3i9womklcZlGI0Lvw5y0LWK736GOSExrLdf1K7kTUPqOgS+damilud
	9jwxzLTTt9tiZHkNQ15IuPCuz3BJo0L8VRVFEgONQMkH4egxAbkDQXeeyXrfVmUtjfyAspy7v2X
	LojbnldoEKmHcNdeHC7iLeHW8rjtwTjffviAmAv4hm0SzRjBRxTiYa9txnI8oyR9ZJC+UzL+Vbj
	35UILM2Btbc9DeqY1W54zzOpJe/AjSDjU2GZQJmO82celpmCLdxYDW+eKCKlUBnT9
X-Received: by 2002:a05:7300:ac90:b0:387:4916:5f47 with SMTP id 5a478bee46e88-387521443ddmr13064647eec.30.1796665360813;
        Mon, 07 Dec 2026 09:42:40 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm41159611eec.29.2026.12.07.09.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:42:40 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Omar Sandoval <osandov@fb.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] btrfs: free-space-tree: reject items past the block group on conversion
Date: Mon,  7 Dec 2026 23:12:35 +0530
Message-Id: <20261207174235.2950703-1-piyus@iiitd.ac.in>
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

btrfs_convert_free_space_to_extents() copies every bitmap item into a
bitmap sized for the block group, and btrfs_convert_free_space_to_bitmaps()
sets every extent item's bits in one.  Both check that the item ends
inside the block group only with ASSERT().  The tree-checker compares a
free space key with the block group's FREE_SPACE_INFO only when that is
the previous item, and the loaders' validate_free_space_key() only fails
the caching: freeing an extent of that block group still updates and
converts its free space tree.  With a crafted image whose second bitmap
item runs 64 MiB past its 128 MiB block group, the first free there
copies the item past the bitmap during mount:

  BUG: KASAN: slab-out-of-bounds in read_extent_buffer+0x270/0x2c0
  Write of size 2064 at addr ffff888048cdc800 by task poc/9457
   read_extent_buffer (fs/btrfs/extent_io.c:4461)
   btrfs_convert_free_space_to_extents (fs/btrfs/free-space-tree.c:409)
   update_free_space_extent_count (fs/btrfs/free-space-tree.c:513)
   modify_free_space_bitmap (fs/btrfs/free-space-tree.c:713)
   btrfs_add_to_free_space_tree (fs/btrfs/free-space-tree.c:1047)
   do_free_extent_accounting (fs/btrfs/extent-tree.c:3187)

With extent items instead, le_bitmap_set() writes past the bitmap the
same way.  This is on a kernel without CONFIG_BTRFS_ASSERT; the mount
succeeds and nothing but the caching error is logged.

Check the items with validate_free_space_key(), moved up for this, and
abort the transaction with -EUCLEAN; such a mount now fails with EUCLEAN.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: a5ed91828518 ("Btrfs: implement the free space B-tree")
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN and CONFIG_BTRFS_ASSERT=n on d70570cf8003 (fs/btrfs
identical to mainline c3500c5ef648; the patch applies to next-20261204):
both forms overflowed in 4 of 4 mounts before, 0 of 6 after (mount fails
with EUCLEAN); with the last item ending at the block group's end both
mount as before.  They also overflow with next's e2869114a1de applied.
A 128 TiB block group (u32 bitmap size) still overflows with this alone;
e2869114a1de rejects that image.  Reproducer available on request.

 fs/btrfs/free-space-tree.c | 60 ++++++++++++++++++++++----------------
 1 file changed, 35 insertions(+), 25 deletions(-)

diff --git a/fs/btrfs/free-space-tree.c b/fs/btrfs/free-space-tree.c
index b7a4a6ade30f..4b6c7cda5c73 100644
--- a/fs/btrfs/free-space-tree.c
+++ b/fs/btrfs/free-space-tree.c
@@ -193,6 +193,29 @@ static void le_bitmap_set(unsigned long *map, unsigned int start, int len)
 	}
 }
 
+static int validate_free_space_key(struct btrfs_block_group *block_group,
+				   const struct btrfs_key *key, u8 expected_type)
+{
+	const u64 end = btrfs_block_group_end(block_group);
+
+	if (unlikely(key->type != expected_type)) {
+		btrfs_err(block_group->fs_info,
+			  "block group %llu has unexpected free space key type %u, expected %u",
+			  block_group->start, key->type, expected_type);
+		return -EUCLEAN;
+	}
+
+	if (unlikely(key->objectid + key->offset > end)) {
+		btrfs_err(block_group->fs_info,
+			  "block group %llu has invalid free space key (%llu %u %llu)",
+			  block_group->start, key->objectid, key->type,
+			  key->offset);
+		return -EUCLEAN;
+	}
+
+	return 0;
+}
+
 EXPORT_FOR_TESTS
 int btrfs_convert_free_space_to_bitmaps(struct btrfs_trans_handle *trans,
 					struct btrfs_block_group *block_group,
@@ -248,7 +271,12 @@ int btrfs_convert_free_space_to_bitmaps(struct btrfs_trans_handle *trans,
 
 				ASSERT(found_key.objectid >= start);
 				ASSERT(found_key.objectid < end);
-				ASSERT(found_key.objectid + found_key.offset <= end);
+				ret = validate_free_space_key(block_group, &found_key,
+							      BTRFS_FREE_SPACE_EXTENT_KEY);
+				if (unlikely(ret)) {
+					btrfs_abort_transaction(trans, ret);
+					goto out;
+				}
 
 				first = div_u64(found_key.objectid - start,
 						fs_info->sectorsize);
@@ -395,7 +423,12 @@ int btrfs_convert_free_space_to_extents(struct btrfs_trans_handle *trans,
 
 				ASSERT(found_key.objectid >= start);
 				ASSERT(found_key.objectid < end);
-				ASSERT(found_key.objectid + found_key.offset <= end);
+				ret = validate_free_space_key(block_group, &found_key,
+							      BTRFS_FREE_SPACE_BITMAP_KEY);
+				if (unlikely(ret)) {
+					btrfs_abort_transaction(trans, ret);
+					goto out;
+				}
 
 				bitmap_pos = div_u64(found_key.objectid - start,
 						     fs_info->sectorsize *
@@ -1554,29 +1587,6 @@ int btrfs_remove_block_group_free_space(struct btrfs_trans_handle *trans,
 	return 0;
 }
 
-static int validate_free_space_key(struct btrfs_block_group *block_group,
-				   const struct btrfs_key *key, u8 expected_type)
-{
-	const u64 end = btrfs_block_group_end(block_group);
-
-	if (unlikely(key->type != expected_type)) {
-		btrfs_err(block_group->fs_info,
-			  "block group %llu has unexpected free space key type %u, expected %u",
-			  block_group->start, key->type, expected_type);
-		return -EUCLEAN;
-	}
-
-	if (unlikely(key->objectid + key->offset > end)) {
-		btrfs_err(block_group->fs_info,
-			  "block group %llu has invalid free space key (%llu %u %llu)",
-			  block_group->start, key->objectid, key->type,
-			  key->offset);
-		return -EUCLEAN;
-	}
-
-	return 0;
-}
-
 static int load_free_space_bitmaps(struct btrfs_caching_control *caching_ctl,
 				   struct btrfs_path *path,
 				   u32 expected_extent_count)
-- 
2.34.1

