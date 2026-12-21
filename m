Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833932;
	b=OyEUjYkcjph4AtQZgRmBhNjTQqw8LZpFbwEH4F/saTzIUhSUc17nI81T6ljkT3x6jYxC
	 W6nHHacGtEbLpn/KKeJ2YVre4bKMhVCQxAh89fnKnaN57b6tQRCkCRoMkMAVSndGrk3Bu
	 zivGKU3A2Qy2eN7+55EUROTncajhMGgghQIUYq/prGDFcIS40zDnbIbLHi0cyoKQmMVyo
	 H4AhVZZTk2SQEQSmjcnIGTeYjifApSn3e72MivRJfyLVUMKqdbGSLpVF326F10zOsmwJO
	 0/pQB8QEy69kQIiquoMvFquV9jIc/FWsbVKhTZ+oGsq0IxkOjRTZjnWbT4ehh810lZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MoYdLBwpUGTtf5+4ArnS9/rAADzuywnJo0J3lPU7Lcg=;
	b=NcK22EzSBgRU0BxzkRiyf5UO8B2L0HyR3LmYfFtJ862IzdPhc1q1w/YANOIpSWGkFMRk
	 sis+cCFcv2vv/MBnLYU+wfnFrfxf7/zlQan6nMJ17jLqbOUGpFbwyPZv7tjretmmoDhGD
	 DG6RIxryhcMXdb4MhuVcjZDu8pgToOO2Aj2d2MooxSu2IIssOoLFUPuB589TEGmhU4sP9
	 sWsL+1W07ykdh5VBFK72zY1kpiiHFo+BgWfu8XD4fS6z13Qej4Vvb6quliWHnc7+Yga3T
	 qb2PFXPBlcgNwJUcezP/On5EsHYYdeVp4QrZvtqYawwwAdzzrPzJYiFO88sR/Zp03dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vECC/5vf";
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDBC606A333
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 06:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFDBC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vECC/5vf
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso2176366eec.1
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 22:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833931; x=1798438731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MoYdLBwpUGTtf5+4ArnS9/rAADzuywnJo0J3lPU7Lcg=;
        b=vECC/5vfwI5gs3JoS2vZdag8Lpl2EU+8/z4Z5IAXg5LZzlZAC5iKWaQo/7g1JMmqp8
         VWNhb0HWkylUGuWLu/WfhtuUAOigVHTp5HtPy0MzfVbHoJSQZSKL1kwGy5l+MCLRKxnz
         cPRhP+LF6fiv3vPmVEZqwfUa0DOgSWSJj9ITJT1zRISO2N9D2IGmPJSEAdhWs9UG/cCl
         xbHSF/1Kf74tHcEfJl7clEYUA+s2dXvaSBi1OuaIJ1rU7G042RPv9iMpy76Srsan97Yw
         xA8p63h0NCB8haMTGEa8LMjbrAbC0GvIgFp24i+GxR//61yV5zsUluN+CUcafUXIo4bA
         mR6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833931; x=1798438731;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MoYdLBwpUGTtf5+4ArnS9/rAADzuywnJo0J3lPU7Lcg=;
        b=FKiOltm0RxaS1zMlsTMCWOwh27QY7ZDmL+lm/HAYVaDV1mJnYIgefavG8NRYRSVR4T
         qExdPnt9eqW0qEDgDoCd1wxWM9/kkfao1D3CaI3Cl4be5oc8YpCyeR6GUaTdi1/pgbZV
         q8lJPE1PXABxR7b9P7cJRAxDrrg+kUXeHwXRXEUKngq7crZspoOTotTg0eNWPqFC0OHC
         Xs7ed8zt5NOKciScpvS/S9pWZP9bY0KbKQ87e01bfu7iLU/DIPGhvZ7ZyPxEcssn8tH/
         Fc2sqk6VPuLY3Hk0uYJYgVqHqrMXH6CR/5SDVmYFF2GFEC0T1t4NoNP8KGd34f1SO9BH
         tLiw==
X-Forwarded-Encrypted: i=1; AL+hErHwM2zsmLC7luFgfXZvLt2p9aG3fYUuFu3G5+7W5powzwKGFsLWRjkjhVDLik/BUBs0C3oaXMlmb7nAlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/ir+vLNlOw1sOkO3yVqKWovSn3pHppefLEKiX0okJiD8xQN3R
	uOmHwlwCMfHkcvYz9hVcR8XfhRnJ7PuwcIbPR3qwBrw/Ud6icN8S7+MWSeht5Ruk
X-Gm-Gg: AZFdTZcgFgHTWp0pTaYbK/v7jQphRstP2UwQGdWV1mGpo5PPNnTrxCxrIJyZNaGn7QV
	QfShlTa+i5qrs8MVsQgGcdPsNhPWKhe3FLhxQjrU8wyUZJBIVqvuMEtJiVEXLNOJYokFNYrMdMt
	PnbAPFDypKHKGvNpgkJCE/WbB6wXD3HpN7eF6uHosA0QBVqUAtzp4Nn8Y7XGLpUFjuaNHepwvsB
	OXrFLwVM1hI5MPAtCw9QfTsw6YKtTpxytKYDrCJhto179u/LSxhtIJN/ttZQwxZDKDc1RLsw0Of
	dZJwQyh3SqxFfAKUA8k9MKV/ksbY1BTsxQlOf2FMZbkLtwfk4+QgOiUY9pz3k6x20sM9EpoZ/NG
	W4UJWg/w21wzhuAMNZkUN2M4JuAtweuxiAApZ9EF4MxpqEzc6cHdb4+q7C3YWCBIr1PT8F0joY2
	q1h61bcSELfKorj+cp12/BVL5JYYu0dhKk1cxy04x4wKhzjaN8eSD4Ncq91HHpJHHacxxj2K52z
	utmdBLNMpQhnKgVn3scvOgguGwSpzeslOFTnR1VUTSaUXGL/Fz31GZkj8V482OLRnzjT3qS/0I3
	fZyGrcNZMmowTG2zU2/lxM8d2nywuNWE1X3g+LIkNYFslaysdAtyKGkROEbcoWk8HdhWwPsqEVv
	ycw==
X-Received: by 2002:a05:7300:6920:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38a9a087eccmr9770151eec.22.1797833930746;
        Sun, 20 Dec 2026 22:18:50 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm22848017eec.9.2026.12.20.22.18.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:18:50 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] btrfs: fix data races on the compression folio pool count
Date: Mon, 21 Dec 2026 06:18:39 +0000
Message-ID: <20261221061840.880495-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

btrfs_compr_pool_scan() checks compr_pool.count for zero without taking
compr_pool.lock, while btrfs_alloc_compr_folio() and
btrfs_free_compr_folio() update the count under that lock. KCSAN
reports the race:

  BUG: KCSAN: data-race in btrfs_alloc_compr_folio / btrfs_compr_pool_scan
  read to 0xffffffff89c243d8 of 4 bytes by task 1 on cpu 2:
   btrfs_compr_pool_scan+0x4e/0x210 fs/btrfs/compression.c:160
   do_shrink_slab+0x32a/0x6e0 mm/shrinker.c:452
   shrink_slab+0x21c/0x9c0 mm/shrinker.c:683
   drop_slab+0x107/0x1f0 mm/vmscan.c:506
   drop_caches_sysctl_handler+0xdf/0x1b0 fs/drop_caches.c:68
  read-write to 0xffffffff89c243d8 of 4 bytes by task 3090 on cpu 3:
   btrfs_alloc_compr_folio+0x12f/0x160 fs/btrfs/compression.c:195

btrfs_compr_pool_count() also reads the count without the lock. It uses
READ_ONCE(), but the updates under the lock are plain accesses, so
KCSAN reports that pair as well.

The races do not corrupt the pool. A stale value at worst makes one
scan call return early, or take the lock and find the list empty.

Do the zero check under the lock. Reclaim calls btrfs_compr_pool_scan()
only after btrfs_compr_pool_count() returned a non-zero value, so taking
the lock for an empty pool is rare. Update the count with WRITE_ONCE()
so that the writes pair with the lockless READ_ONCE() in
btrfs_compr_pool_count().

Hanxiang Xu reported the race with KCSAN and a trigger module. It
reproduces on v7.4-rc6 with the same setup.

Fixes: 4cea422a7765 ("btrfs: use shrinker for compression page pool")
Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
Closes: https://lore.kernel.org/all/4cbd7a1f.28fd9.1a1e983f1b1.Coremail.xuhx@hust.edu.cn/
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Tested on mainline 292ac9b693fa in QEMU with KCSAN, 8 vCPUs and a
btrfs filesystem mounted with compress-force=zlib. The reporter's module
calls btrfs_alloc_compr_folio() and btrfs_free_compr_folio() from four
threads while drop_caches runs every 20 ms. In 900 seconds the unpatched
kernel gave 75 KCSAN reports on compr_pool.count: 74 against
btrfs_compr_pool_count() and 1 against btrfs_compr_pool_scan(). The
patched kernel gave none, with 1.34 million allocations and frees.
A further 300 seconds on the patched kernel with lockdep gave no
lockdep reports. Built with GCC 8.5 and W=1 without new warnings.

AI tools assisted with the analysis, the code and the changelog.

 fs/btrfs/compression.c |   14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/compression.c b/fs/btrfs/compression.c
index ad90e14..ec61b01 100644
--- a/fs/btrfs/compression.c
+++ b/fs/btrfs/compression.c
@@ -157,14 +157,16 @@ static unsigned long btrfs_compr_pool_scan(struct shrinker *sh, struct shrink_co
 	struct list_head *tmp, *next;
 	int freed;
 
-	if (compr_pool.count == 0)
+	spin_lock(&compr_pool.lock);
+	freed = compr_pool.count;
+	if (freed == 0) {
+		spin_unlock(&compr_pool.lock);
 		return SHRINK_STOP;
+	}
 
 	/* For now, just simply drain the whole list. */
-	spin_lock(&compr_pool.lock);
 	list_splice_init(&compr_pool.list, &remove);
-	freed = compr_pool.count;
-	compr_pool.count = 0;
+	WRITE_ONCE(compr_pool.count, 0);
 	spin_unlock(&compr_pool.lock);
 
 	list_for_each_safe(tmp, next, &remove) {
@@ -192,7 +194,7 @@ struct folio *btrfs_alloc_compr_folio(struct btrfs_fs_info *fs_info, gfp_t gfp)
 	if (compr_pool.count > 0) {
 		folio = list_first_entry(&compr_pool.list, struct folio, lru);
 		list_del_init(&folio->lru);
-		compr_pool.count--;
+		WRITE_ONCE(compr_pool.count, compr_pool.count - 1);
 	}
 	spin_unlock(&compr_pool.lock);
 
@@ -216,7 +218,7 @@ void btrfs_free_compr_folio(struct folio *folio)
 		do_free = true;
 	} else {
 		list_add(&folio->lru, &compr_pool.list);
-		compr_pool.count++;
+		WRITE_ONCE(compr_pool.count, compr_pool.count + 1);
 	}
 	spin_unlock(&compr_pool.lock);
 
-- 
2.53.0

