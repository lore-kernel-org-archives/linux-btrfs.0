Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485894;
	b=GmPgMgDZFqXEWpC2T36FkVQKUjFlt/rkr4G2/nWvoCWgB2Z8dFt+a7PubFBDiVWtwSNx
	 2gseYrBHR6edIrWVzTVepdUvUqsLogujWprq1Kv6s8JqKPaD5rE1WRFj1PWAvyCRKALF5
	 kojvhTWQc34zekegetVNNRDhGX4fbWhMktNlDvOEM84jDeCQ0X4acVDGhx6bi9WBSku6V
	 mOmiLGaq5GJKGyFbbSPejv0Qa4qWPJMh06mNkdMSMsNqxe/mk1vs3EO05hTa1p/eydh6g
	 j45fPDWl90yvt2YMCzhWK8QlFhx4+mbivNwSjNVAFzeYF+bFH3qyMRfWzeAKaf4/acw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Z6rVbA7P1JHHhWqbtsGPm7nGxnSldOkleNuIXRlDng=;
	b=JGzEW5pI4PdOwyY5rjQJVTWLx8MrntpQ367ZTU2wYsy4F4Hs/dxLXqmBunlWWDEnJPoQ
	 ATRLPSL2mHu/737Tow9XNenkgKPJ0Wugfe+JIQ+KwuF05L/W16plZ/f1sFf30fvTRxjVp
	 UD33VWV9eCg6/YVtiPuO5ZYb8i2A2DwKosyIQd6ks6Xj6K2cEwUf7fwPx+05P4zocy4QM
	 xJwktFLhZGPkYPh+c2ZylVrIV42widYG+qCh6PvItp4n5SuqS7jEWbZI5t+r5V6cri6H6
	 Bt5PksFPpbV3xLGyI6prkddhTYmS9acnFDlp1dk5fORb+n/cjLOKZyBtZ813vTKvH4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF2i1I6V;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62063606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 19:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62063606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF2i1I6V
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-72fdbc0d8d6so1954585eaf.3
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 11:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485893; x=1799090693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Z6rVbA7P1JHHhWqbtsGPm7nGxnSldOkleNuIXRlDng=;
        b=eF2i1I6VX/mtktlp4DiwSnerRjAiT+qI7YvtK1skelRtPZ3qI/DP+DFn6MQP2FTgKR
         KiVihoe8LH1AvFWeJWqsX5f7Gsdd55uP0HUFmSAcXns7cn/CT2u5U8T8FagPOFpwYSjw
         qcyWEugTS9bYZsPFkzudiPBfVVTpqdwJZGlYk1q+EaJGqaN5DeGkDPQuy/j2ASCFCbAS
         zxKV9nwjr4w+CKpuiQKBrQwrgvz9C+kAS3f4AVoS15KtxW+DIn+twLDTfDhdzRYe0EIj
         TBf9w7L08txrllmfG2MN/W2z+1fj306hwRXvxxevdxiKNyI+Qrdt5nTKgXdg86cetNdo
         AWKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485893; x=1799090693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Z6rVbA7P1JHHhWqbtsGPm7nGxnSldOkleNuIXRlDng=;
        b=IkSaGNhHLx08mzZqRjLXBI+R/U+eMiKHpwbA7FM98rRN8DWhX0lcJRdNbhQ7YoP7dC
         VyyAtoS/exRVwRDl22GH9qMw6raBOvwz3I15H2m2HxZapC/8ccDAV9Oj2UXTh2EB0PAp
         LqI/OQKpN0EFG3RcrgOpXBymAigTnp9yHGOmkUNuhwV0lqpMTlkp9O0nHIql5LBrOu3L
         adXXjDIQqyY5pyW/76+DJbRCzsH8KJGLHmQ9DiR3vkhl6srKCQ32Nshz5Yz+6JTC7cag
         quPgu6a4hF9FD79VNQCLBj2a+Am0A8/AGR9VILM4T6mqtxbu4C8112tMFNwAKQdzgV5x
         pb2A==
X-Gm-Message-State: AB4q+uFc3bMIVt6fDTnmIwizF4bHFoYKZvGQo8rqPX0P2PXbe10mMSjM
	25Vfn5c5/zv+EnbLCmmRyttvaXlNXKAGdzTqnj7BpWnWE2qtPphbw06SrNBCrrt6YsjyOA==
X-Gm-Gg: AZFdTZf3aRNU/kX+HtFtTQuHTm336uZNNUbxbyT3wZiQZ+MGZGiMOfxkKJxOfp2NZ93
	ZWLJOv6I+FUS3PRbfQuAH9A75fAuTa8/oFZf1IF81Rkt78VrLVdna82xY4UGrxDheABeowuk7j2
	QHfzTPN/WqH6ea+0rseN+NACjj6urEfGvMXu7Mr+VfoLyuaDk2CBjPs/oTBQd6oxVTjHCtnBcnM
	dksn6x8W+hDBUPCXwncE4lBRvnAp6Usw7vw+EW8QaLVLAPD/VzLDKPVw2L0qXpdL45yCnz51yVy
	bQkf5Hh+GVeBKAHGrHIt2XqnonvVIxgRBRvM/R5G7XUqi1pY542+QFa1tAtRTv83b/PKHMryu3h
	yZm1jqGSAxzEk+lqwpNUzFPE7PKU27sNAJjJ3eSnK9fnznLdD+nqNMYc4xe3DnfeABFBxByvY55
	laiDYwW8WD8IHcrVXKPYydS7yICM+BnnA9v3gE9zXCGtc5wctYKbKySBmemhdNToWAbOgazyx1k
	kRu6fwkz99KHncHER+Kj6ULgMqK1XI0gebuDtWvgREbIUNUqt6GtawOIdF91GklxF5Fmpy3UsX9
	3XNwNO5HiPCvdQnl/9L93ZKK4B9QsETV5gYchNBCNheVKMc9jg6Et4NgOgeg7f2yBcRLuJ+ho58
	JN+a+JixYZlW/AzlDQWQigZcSgovV8Jj+95E=
X-Received: by 2002:a05:6820:200e:b0:729:a8a:f38 with SMTP id 006d021491bc7-73ac515391bmr15208867eaf.32.1798485893331;
        Mon, 28 Dec 2026 11:24:53 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm27914152a34.4.2026.12.28.11.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:24:52 -0800 (PST)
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
Subject: [PATCH 1/2] btrfs: zoned: remove used-up SYSTEM block groups again
Date: Mon, 28 Dec 2026 19:24:06 +0000
Message-ID: <20261228192407.618242-2-gdgaidarov+lkml@gmail.com>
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

Since commit cd5e2d2f2ea2 ("btrfs: allocate additional SYSTEM space
earlier") a zoned filesystem collects SYSTEM block groups until the
sys_chunk_array of the super block is full (21 chunks with the single
profile, 15 with DUP or RAID1). The next one is used without being in
the array, and after a clean unmount the mount fails:

  BTRFS critical (device nullb1): unable to find chunk map for logical 21475065856 length 16384
  BTRFS error (device nullb1): failed to read chunk root

That commit keeps an unused SYSTEM block group in
btrfs_delete_unused_bgs() if the space info would have less than
system_space_target() without it. The target includes
bytes_zone_unusable. A zoned block group that was written to its end
and has no used bytes left is all zone_unusable, so its length is on
both sides of the comparison: it is kept unless the other SYSTEM block
groups have more than its length plus bytes_used free. A kept block
group leaves the unused list, and in normal operation nothing puts it
back (a scrub and the next mount do, with the same result). Every block
group that is allocated or removed writes a bit of the chunk tree, so
the SYSTEM block groups are used up one after the other and stay.

Never keep a block group that is all zone_unusable, it gives no head
room. Commit a8b70c7f8600b ("btrfs: zoned: don't skip block groups with
100% zone unusable") did the same for the other condition in this
function. For a block group with space left, take its own
zone_unusable bytes out of the target, they go away together with it.
Regular devices have no zone_unusable bytes and see no change.

Test on a zoned null_blk device (768 MiB, 4 MiB zones, single
profile): one 100 MiB file, then "btrfs balance start -d" 130 times.
SYSTEM block groups after 10, 20, 30 ... 130 balances:

  kernel             SYSTEM block groups   in sys_chunk_array   mount
  before the commit  1 1 1 ... 1 1         1                    ok
  with it, for-next  3 5 7 ... 26 29       21                   fails
  with this patch    1 1 1 ... 1 1         1                    ok

A filesystem that has collected SYSTEM block groups, but none beyond the
array, gets rid of them at the first mount with this patch.

Fixes: cd5e2d2f2ea2 ("btrfs: allocate additional SYSTEM space earlier")
CC: stable@vger.kernel.org # 7.4+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
 fs/btrfs/block-group.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 3c8230e629f08..173bacaa001e4 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -1649,8 +1649,9 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 		    (block_group->ro && !(block_group->flags & BTRFS_BLOCK_GROUP_REMAPPED)) ||
 		    list_is_singular(&block_group->list) ||
 		    ((block_group->flags & BTRFS_BLOCK_GROUP_SYSTEM) &&
+		     block_group->zone_unusable < block_group->length &&
 		     space_info->total_bytes - block_group->length <
-		     system_space_target(space_info)) ||
+		     system_space_target(space_info) - block_group->zone_unusable) ||
 		    test_bit(BLOCK_GROUP_FLAG_FULLY_REMAPPED, &block_group->runtime_flags)) {
 			/*
 			 * We want to bail if we made new allocations or have
@@ -1667,7 +1668,10 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 			 *
 			 * Also bail out if this is a system block group that
 			 * system_space_target() relies on to ensure head room for
-			 * mass deletion.
+			 * mass deletion. One that is all zone_unusable gives no
+			 * head room. For the others, their own zone_unusable
+			 * bytes go away with them, so they are not counted in
+			 * the target.
 			 */
 			trace_btrfs_skip_unused_block_group(block_group);
 			spin_unlock(&block_group->lock);
-- 
2.56.1

