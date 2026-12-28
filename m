Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485899;
	b=jS/khY22UkhPAzLl+iGO8ecR7Ss7E1WKCTAt5lDPAo8G/+3NLewN+/b4+K/puK7YTZC/
	 d2s7WFBoc9j7m+XoaWVrPkiBkAPfpjoUGYKRAVM1orL286vpphvR/nqYAiGLCiejupXSO
	 8jEX4pCP8aKZMCrarNSD8hqmc38sck7YZtvR7AJzhKnHkX3I8pL0cs4NE0rsWr9biAnhW
	 8x21EZ32I40gGWgH6S91fedkCJMaQ0yTE0nhkNJXuMGbHlJYnTYk1risxKKcXXboKNqjv
	 3/FKzLkJD1R6TGeJK9QgWss1Iat1MQIH4DXZjT8MaoNVigXMTN29YGIoYtxknyWB0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=buhpnIIVi8nwsHM1ePfHcmxLdcr5x78rZRH5oEwKh4A=;
	b=vM3cITCiwIrdsI7lOCoJNEW5cGVSxi4tSA++kRu37J9gB/xi7OR20/+5l4YrmcibhwBJ
	 pe0gWWImK5HgkCkvaTLnVdYT4+R/qufXOMLxCGEXeq86iMEZP0VdU+5AgYs+Thipw6KU8
	 FLyx+1Owr5rrv+xL3Nq2Ft39AvVILGyh1tUCeWUaDHpF7P7PcZEOadfoU8l8JLwA6S6+S
	 WQpRosl0olaYJduKAMlnyxzN6MzxjMo1pobGVz9K/BR1R5I5W8Smw4I2l/g66I1xcgKYd
	 EMEFf7+s024Qxv6xil/BDZle+FPXkKP15SJyZSnCGE0IZl6cQmtFd7ddNJ6W2jVREDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQFMM7V7;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D9A606A68C
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 19:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D9A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQFMM7V7
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86649c36fa0so5146725a34.0
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 11:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485897; x=1799090697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buhpnIIVi8nwsHM1ePfHcmxLdcr5x78rZRH5oEwKh4A=;
        b=pQFMM7V7cidqFy6/jQ5OrKceTSpTJ+HHFvHRjejF9X9Eyll8pYBlwro3nfpRYgnCRA
         hfZEuzV4e6FSbEGGBauQVwFVO5ABvNftvXlJHAXbLji6uXbMxCH0/IkPURv2LEs2+wfa
         y/f25peaG0SWG0MccB/7+Vir7yvdDYjw4d/86/zutnJtyfad+9lg7IjkPZBRKrsJbuJk
         2+l634an+eeRnECq+DwTT4+plyVouk8+giVr7owgbJgXvau0UqcsZK+k5jM607aKwHRZ
         TU91kklsAjSaXO8iZ3fTjQOlz7Yj2gIxZW+lPqky47auIwoQJQi5C08KrgXMu5lRAjI3
         TrSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485897; x=1799090697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buhpnIIVi8nwsHM1ePfHcmxLdcr5x78rZRH5oEwKh4A=;
        b=X/+GHeB6jjUQbjovnqucmo8jEKRYDB/X7SDZ9bcrsrADj2qXWbkVrJKnsmkCVQiJWw
         eIP0VfeNX6fND8TuEZFKPZvBQ69y9btWC5+4W0iKhW1zfcwlzGBy4eVPqYh9ba1nGMWk
         DrZCaEfu4g2CN184idZHzC9uw4Tms5L/E0mdUGwDHX1qeyNje3q0igdTIHhtPtGIcYTk
         CLDbWX7owNTU7jBjiPCtv4PZNg4ql70RIzd58blgQk3e1vfk1svz4HX1GTsyateYUwzF
         +1DqlAZyGzbCwq1YN8PmJDgwP/+FSc4bAGobf4SEX0L4YmDIzvDEyf8ib0qkM1y+pzvb
         f+cw==
X-Gm-Message-State: AB4q+uGl2lwiSLdCHaFEMQrjdTkEWRXL5CA7SIc1f092oBWhoqfM8Ome
	zgJX3P/tP/GPXFvFoFQhs+PciveDfBj2HSOlfVSYGgmnU5U9G1OLblk0
X-Gm-Gg: AZFdTZdc6a/Zqs6KIqioDqzqUkxom071XHnTplO7THtGVNlFUGB8x/fsqWiBFy/gG7s
	nfFtqGla2Eujhe3wQFKCnaFuPyEst2WuES92CHDcgjSL81kkCw/wsvMvCbURfzNeH7WLbbY13Z7
	/YMVCE/sOq158TTt/sTZeI0obnm+szpdm3tsP6oisa9JV4/oNxYMcIobZENcqHpIPYwa+UZouKc
	Jro2LLRzpItKsyx2FisSV/lD83kG0Az41mdOFvuBpoc+EW5TdyJShe/o+O+kx3R1woe9XGQTZ21
	cI5NJ9k3LpV16beAu/7J9ZhT6HbJ9gKUW6PA17swtUT438mLcnW3c0VZ9QySir1Tk1wAcph6HOW
	fVzyY1vuYMciB2uEGRGfhUe4tveMDW9p9LKBcSgIqYWrFYX6hlOqvMwCuhKurt4dBBZiPJbeoFJ
	Dv9pPuSd12XR7Flv9yi0tBnupReyMNElJJxbv6oUFxGaZvif9u5YkUGJrrN1GnO+8Qx+nqeBvD8
	TBDiek9KR2n/T5KIbvnJ+X2Bgpbb4p7LpnYNF4qryQFgzJXh47zezJZGZtw45cGpnwYrVYo8/Xg
	2g6XNwvdzPTy3ueYGu3XXnxWQSkeHXLyP3nTVju9pbLzGJjrFeR2ft3H+OBG1cxODC/v80tDW2q
	ymIAzhO5KPit6g1M=
X-Received: by 2002:a05:6830:270b:b0:866:21ef:66e0 with SMTP id 46e09a7af769-8667b645be2mr14627921a34.37.1798485897543;
        Mon, 28 Dec 2026 11:24:57 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm27914152a34.4.2026.12.28.11.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:24:57 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: boris@bur.io
Cc: linux-btrfs@vger.kernel.org,
	regressions@lists.linux.dev,
	dsterba@suse.com,
	mason@kernel.org,
	fdmanana@suse.com,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] btrfs: abort the transaction if the system chunk array is full
Date: Mon, 28 Dec 2026 19:24:07 +0000
Message-ID: <20261228192407.618242-3-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
References: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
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

btrfs_chunk_alloc_add_chunk_item() inserts the chunk item into the
chunk tree, sets BLOCK_GROUP_FLAG_CHUNK_ITEM_INSERTED, and for a SYSTEM
chunk it then calls btrfs_add_system_chunk() to copy the item into the
sys_chunk_array of the super block. If the array is full, that fails
with -EFBIG, but the chunk item stays in the tree.

Since commit 79bd37120b14 ("btrfs: rework chunk allocation to avoid
exhaustion of the system chunk array") check_system_chunk(), now
reserve_chunk_space(), calls this for a new SYSTEM block group and
ignores the result. Because of the flag, phase 2 of the allocation
skips the block group too. It is used for the chunk tree, the
transaction commits, and the next mount fails with "failed to read
chunk root": the tree blocks are in a chunk that the super block does
not know.

Abort the transaction at the place of the failure, so that this state
never reaches the disk. In the test of the previous patch, without that
patch, the allocation of the 22nd SYSTEM block group then ends with a
transaction abort, 21 chunks are in the array, the filesystem mounts
and btrfs check finds nothing.

Such a filesystem gets rid of the block groups at the next mount with
the previous patch. If a balance was interrupted, it can need
"-o skip_balance" for that mount: the resumed balance wants another
SYSTEM chunk before anything is removed.

Fixes: 79bd37120b14 ("btrfs: rework chunk allocation to avoid exhaustion of the system chunk array")
CC: stable@vger.kernel.org # 5.15+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---

Notes:
    Refusing the chunk in btrfs_create_chunk() instead was tried in the same
    test. The filesystem then goes on until no byte of SYSTEM space is left,
    and every later mount aborts with -ENOSPC at the first block group
    removal. The abort here stops while the space for one more chunk tree
    update is still free.

 fs/btrfs/volumes.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 8918143f58002..f50988e43ee25 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -6447,8 +6447,16 @@ int btrfs_chunk_alloc_add_chunk_item(struct btrfs_trans_handle *trans,
 
 	if (map->type & BTRFS_BLOCK_GROUP_SYSTEM) {
 		ret = btrfs_add_system_chunk(fs_info, &key, chunk, item_size);
-		if (ret)
+		if (unlikely(ret)) {
+			/*
+			 * The chunk item is in the chunk tree already, and the
+			 * caller in reserve_chunk_space() ignores errors. Tree
+			 * blocks in a chunk that is missing in the array of the
+			 * super block can not be found at mount time.
+			 */
+			btrfs_abort_transaction(trans, ret);
 			goto out;
+		}
 	}
 
 out:
-- 
2.56.1

