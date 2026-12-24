Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119209;
	b=STZMa7FtDrJKVB3qfSetim47jQtE9HvQkTzTxGzP2cpp0R3VnNxPNJOkXbqEck9nz5hZ
	 yrrwEAxp6QmnxggutTc0VUxkYIYsQOWugRzz676z8jTOU1Pa9pv843n5y52FMoL4UoF/k
	 CYYvy2AmMXq9fd9J9q9bChRvCWL1L7jWXAbiXKlRdfuiHUoIpJYSVnIXCv4UlyR0JSARg
	 wWQdrsK3/6Q+uhse3DeDa17fGgBhCNWgzdis7C3OYcfpq5GQyPFg1lxj5qqvdpy6Y7DXb
	 qWsMKHLZI0pmQdW3FYfY56pqYksGuo9OTh7F65iDkDPnRR3tT0NDc0l0GNO/YbjCCkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6rlsfF4gvubo7a7Dt1JhKsAUsoFz7hQuFuMY9pTheGg=;
	b=eipNlXghm2rJKBOZm1glKdS/QDlkzJ0nm1wrhp86VJYYomxZD8SnGG1UYCCBMrCZeGeo
	 5Ybo7eklbwgYjgtF9gHVc0Ri4syuzszT3Tqso8PUd7qwhoLmMlLuj7gFWRKZvrgInar4s
	 OBhBgdjKsQqcx4j9kqZEo8BEzoN0Q+Pz+zJx7WomhWmk2AMNTr+HPHvUUDLAWj01U5QN9
	 DDRxDC7zj+FstT00xZPEgZu7/ZUcOYyIsoWO1sEFMLq6l53v5SuDS2H+mg8P8tRmopCoH
	 t993YOntjKkihPF2Y/rZMjtHACfOid+eqvjXIwMzU74JF2Lq03ygj4xU2MIdUHL96sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnG8PE7R;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB3E606A326
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB3E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnG8PE7R
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ca0025c1so458149266b.0
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 05:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119207; x=1798724007; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6rlsfF4gvubo7a7Dt1JhKsAUsoFz7hQuFuMY9pTheGg=;
        b=fnG8PE7RpDBzqNmmL3LdCrQpU1PLmYAPft5dHTh3cGJ5/Yp7TzCZ//v0TWuJCMMp/e
         qiZmt/tmRBxWx+/4JU9LQbsfY2OlXDA/HywkAu3NJDk8svbrM4zbz9qZ291WkQkHYu8b
         gJ67vq9y1aaTOUdqrNe/WacTm+IPx85pDx8ikBU/MQUEnO0yzl9vZi0tIReWrBK2Frt1
         ny7rMT4vHg5hY7Tr9eCxhcGE9+HxGptjaZDVXo6LpvqNT8XljJZJxC+I6rY4T7CPZ84x
         owCoh8VlOecE9AfU3JRkIJmDr63qjmRs5KHfiYZ4JQpkEwk2XAjrHw90Eo/RamMwppHT
         fXgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119207; x=1798724007;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6rlsfF4gvubo7a7Dt1JhKsAUsoFz7hQuFuMY9pTheGg=;
        b=ORXCUxrSlEHpopEoY3oDeDnNu85MygWGrFFcSV/E5kdcnSG/mGUiSu6gpAL+ivjFjV
         k0wODRfTcyeiOPKQvtVghZO08JT653VxGSLnkhrVSqWmTP9kWk1Hnv5hO4mK1Z2zZmsb
         gvdB1ZtJsmxWT4xgagnsNDHX7M5FS28iFp+fESDj84WKyO0sf6Zb+miInT0yWidoKQO+
         u21IZsrEuMlg7NJx8Q4hr2pk313qxcPMpD9Ky45RL6kumOBjuEZ8V5mdSkRQD03KmtG1
         DbkF5IYwOR/KRqZXhABHUuZYcQ99P04A1u7UrAUSVyAfv9xV7nb0rewmkgOeOCQ5mpms
         yM9Q==
X-Forwarded-Encrypted: i=1; AL+hErGWAHCiSx7U9cdW7ic5amKfPDtBeb9GR9eLXsPK2NN2H+7IF4HvtgANnPZ3mvVAXlHj/83utLrJloGhew==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbCCigoLYZWcVrkDY0cy4sTove+hJRRHalJlMeZfLHfCOshnDN
	AdJlhX6XvVEXtCrzpeW1Ep7CRlDyhyPL8RpiBq32Ax+tZNfXETJTz+uT
X-Gm-Gg: AZFdTZfmI+w9s7B1EVC2FYdr5HQ+JfpB0iIRGtGt6kS4qjmyyWHnUZYOFu93aozCzMZ
	dpvJt8R4srAhMOF2NHe4MofXmGVDnnq7nrurenWdX324lwkj94R+7ayNe+QNDAMRGGa47yTtE9h
	QoIXv5oAtElzdQlyRMMvLGliN7MED8rlgxcKPF5q22B+7HApXZ0g1OlB+tmJJd4YYABB9e6y65B
	kfj1gO6qE9xcnbiB9RFkkEgZcH/ds+W8rrJu6XEzz+/6+0gPttYW6zCDg2sV0eAecS3u11+Yvrc
	uDDfr9ZrcRnOT/qsEHVmw0Ykl++p/HN7nxs6t7NCizzjqcSwcbqcvQzIWykXRlZTCRikD+sEMTw
	Dtj/uFULBmS0cyPTbxFIAHKETqw4rf0pLHd2J/0+OtsD7wz5/jupBhvspFuLnEmL+8asiMn2Bj8
	mLWZbf7hN+8b30p3lCWOwGM/3HbW0sM4eHDS9l18m0MLYtLBB6kO2+1jJSQ9hyOS1IEagU9iF49
	NCRcGiAmnwXCIcE7Xl3kIo3Y7Yn4uN1GzShdRuJRCI/U+MyoPMQ2OLOX6CiEYec4z3RqCDjptlh
	b7y881kkD+iBn1f8w0T96l5EQUPTVWishlCVels7+YC8XDI+rotJ7niQBxg=
X-Received: by 2002:a17:907:7287:b0:c55:53cc:a871 with SMTP id a640c23a62f3a-c59ea81afbbmr632590966b.35.1798119206979;
        Thu, 24 Dec 2026 05:33:26 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm442500566b.31.2026.12.24.05.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:33:26 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:33:20 +0100
Subject: [PATCH v3 3/5] btrfs: scrub: commit before dev-replace copies a
 raid56 block group
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-btrfs-raid56-replace-parity-v3-3-0eb557702f85@gmail.com>
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119200; l=2649;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=Pz0yxYYjOSKYqt5O+z/1GUYRyS8PF4q5NSmGGGz7Xh8=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QAwJh6cNG095Fp3IRGDBLtCvpYdW2h1jMj/lCd39HVTy/YjvtymFAdoif9X976jhyxNlE0hackU
 op81+xA47gAU=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

From: Christoph Berliner <caberliner@gmail.com>

[PROBLEM]
A later patch copies the free sectors of RAID56 block groups. Without
this change, that copy could overwrite new data on the target.

This comes from reading the code. It was not seen in a test.

[CAUSE]
Dev-replace looks for extents in the commit root. A new extent of the
running transaction is not there, so its sectors look free:

  dev-replace                    transaction
                                 allocate a tree block
  set block group read-only
  read the old content
                                 write the tree block
  write the old content

[FIX]
Wait for the writes and commit after the block group became read-only, as
zoned filesystems already do. Also unfreeze the block group if this step
fails.

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
[ Torstein: split from one patch, new commit message ]
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/scrub.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index a7aa41cc6fdb..daa4b3a6bf8e 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2686,12 +2686,23 @@ static noinline_for_stack int scrub_chunk(struct scrub_ctx *sctx,
 	return ret;
 }
 
-static int finish_extent_writes_for_zoned(struct btrfs_root *root,
-					  struct btrfs_block_group *cache)
+/*
+ * Make sure everything allocated from the read-only block group is written and
+ * committed before dev-replace copies it.
+ *
+ * For zoned the target has to be written sequentially.
+ *
+ * For RAID56 we also copy sectors which have no extent in the commit root.  They
+ * must not be allocated by the running transaction, or we would overwrite the
+ * new content on the target device with the old one.
+ */
+static int finish_extent_writes(struct btrfs_root *root,
+				struct btrfs_block_group *cache)
 {
 	struct btrfs_fs_info *fs_info = cache->fs_info;
 
-	if (!btrfs_is_zoned(fs_info))
+	if (!btrfs_is_zoned(fs_info) &&
+	    !(cache->flags & BTRFS_BLOCK_GROUP_RAID56_MASK))
 		return 0;
 
 	btrfs_wait_block_group_reservations(cache);
@@ -2879,9 +2890,10 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
 		 */
 		ret = btrfs_inc_block_group_ro(cache, sctx->is_dev_replace);
 		if (!ret && sctx->is_dev_replace) {
-			ret = finish_extent_writes_for_zoned(root, cache);
+			ret = finish_extent_writes(root, cache);
 			if (ret) {
 				btrfs_dec_block_group_ro(cache);
+				btrfs_unfreeze_block_group(cache);
 				scrub_pause_off(fs_info);
 				btrfs_put_block_group(cache);
 				break;

-- 
2.53.0

