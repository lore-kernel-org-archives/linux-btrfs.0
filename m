Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022563;
	b=tNpcAS1ggp49+6zwACPGxwXIhggI7e0CG9GSEYG5bUGcSgHF2XS1Fb9Q0jt5yfVq3SVa
	 rFbrpeTM8JtjLjRToGk8pJ3h9LtrLcZlil5bqVqRkaFDqRmOr7HU3yxWa8P4oge20yLit
	 WnWDLu3ylUWInJitgvqt1qtC97s+O9DrrYsDPn26GSZHAGBZc1oVn8P4lJku0HDhNvvGi
	 dGkNnQAreKrEzjTkY+GWBpZYA3gcYHXyV6PA7r43T47d1fD5H6LuGapsLnw4QzBF79eFm
	 i1MBvdwXpbM7XHxxG/x6CVfs2wRHafb6vtRJH8tSLLMTgGppy/3evsyu2ch3JxFrSlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022563;
	h=DMARC-Filter:DKIM-Signature:Content-Type:Content-Transfer-Encoding:
	 User-Agent:X-Original-From:In-Reply-To:Date:Message-Id:
	 X-Lms-Return-Path:From:Mime-Version:References:Received:To:Cc:
	 Subject;
	bh=FDa0iIajRSlWKKFLZ/eDw04dnLUJ6PIl5SoRY3L/YvA=;
	b=JAmXZFMll3Do6WJh+I23N4pdMPQyCosuXE3IDFp6PWBvhGQmYl88YHEREUtOVwVo+cvs
	 ujdYX9sK7rMrow+eKmLXgh7rz2xB7sdcEe5YiuuHGZuJpe0w4TT5CVdCWNG6yputlXhk5
	 aByY7SDwk6I2dNh+egLuTjRbyJLnaS9cWRST1tNJSJRfK513+rsGnqdkTzmPX802Xsuq6
	 UjI7EnIT8WwcAfqubxC9snRRZtpv/KfbCagm2Kbla4s1g3LwkzXzZtlO+LWJjouYCvI4M
	 0tK2bmn2/QOWHMrZmSPthfol7/lymR1+k15AXUd0yGNIxsn9Euj6KQ4Zg2UIq6YtaTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=HcRQVvF8;
	arc=none smtp.remote-ip=209.127.231.53
Received: from va-2-53.ptr.blmpb.com (va-2-53.ptr.blmpb.com [209.127.231.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D47606A31C
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 07:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D47606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=HcRQVvF8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796022556;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=FDa0iIajRSlWKKFLZ/eDw04dnLUJ6PIl5SoRY3L/YvA=;
 b=HcRQVvF8E/pvysyA8hAPxHdEXInEbyKLAG1o7O+TPbX0nBJPl0n8sJq8D19OAAEyhKURZH
 gjUnxWoyoqGbJb38GPDqrqC67Ya3zhSF4ZVgFuLqqJfmPpvV3aTCybeamTdK5p617C86yp
 V4e1iAxfGZW1DFaZOcndreUPUkwl9qdcD+WIIg37SRmbiLnv6KO2F6vU+vurkCpSgYPl1/
 cqWkM6+L5fV21ab3TQCQQzqJFgp1mSN4TIwGvqoLM0rahf7BD/jmQovgYQ1chgxeaRU153
 q8rVmFZPAjd0Hu7TnvDLoAahdK7Yb6bluFFuK2GkMmDc30EToDr8xViOipAszw==
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: Mozilla Thunderbird
X-Original-From: Dongjiang Zhu <zhudongjiang@fygo.io>
In-Reply-To: <CAD=K2o9Pr8xBH_+ZYZM6vxCzaA_TVjHCd+oSLw+YsQ+qP5vHzw@mail.gmail.com>
Date: Mon, 30 Nov 2026 15:09:08 +0800
Message-Id: <5d809bb5-9808-4313-8a16-fd9e3bb5ec8d@fygo.io>
X-Lms-Return-Path: <lba+26b0d211c+463ce4+vger.kernel.org+zhudongjiang@fygo.io>
From: "Dongjiang Zhu" <zhudongjiang@fygo.io>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1795600611.git.zhudongjiang@fygo.io> <CAD=K2o9Pr8xBH_+ZYZM6vxCzaA_TVjHCd+oSLw+YsQ+qP5vHzw@mail.gmail.com>
Received: from [192.168.8.64] ([183.34.162.226]) by smtp.larksuite.com with ESMTPS; Mon, 30 Nov 2026 07:09:15 +0000
To: "Jochen Philipp" <a2jphilipp@gmail.com>
Cc: <linux-btrfs@vger.kernel.org>, <johannes.thumshirn@wdc.com>, 
	<naohiro.aota@wdc.com>
Subject: Re: [PATCH v4 0/4] btrfs: zoned: fix active-zone accounting and transitions

Hi Jochen,

Thank you very much for offering to do more testing.

I suspect the issue you encountered is the race addressed by
patch 4. Would you be willing to test the standalone diff below?

Some of Johannes's recent zoned work overlaps with patches 1 and 2
and may address the same issues. I may therefore submit patches 3
and 4 separately, as they address independent problems.

The diff is based on btrfs for-next at 80bef0a:
https://github.com/btrfs/linux/tree/for-next

I've checked that it builds.

Thanks,
Dongjiang


--------------------- git diff -----------------------------

diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
index d567ed822e55..31aca6424d54 100644
--- a/fs/btrfs/block-group.h
+++ b/fs/btrfs/block-group.h
@@ -88,6 +88,7 @@ enum btrfs_block_group_flags {
        BLOCK_GROUP_FLAG_NEW,
        BLOCK_GROUP_FLAG_FULLY_REMAPPED,
        BLOCK_GROUP_FLAG_STRIPE_REMOVAL_PENDING,
+       BLOCK_GROUP_FLAG_ZONE_FINISHING,
 };

 enum btrfs_caching_type {
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 0277b2a48a73..1eabd2a9b882 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2574,6 +2574,7 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
                        (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM));
        struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
        enum btrfs_raid_types index;
+       bool bg_ro = false;
        bool zones_full;
        int failed = 0;
        int ret = 0;
@@ -2585,6 +2586,11 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
                return 0;
        }

+       if (test_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING, &block_group->runtime_flags)) {
+               spin_unlock(&block_group->lock);
+               goto wait_finish;
+       }
+
        /* Check if we have unwritten allocated space */
        if (is_metadata &&
            block_group->start + block_group->alloc_offset > block_group->meta_write_pointer) {
@@ -2609,6 +2615,7 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
                ret = btrfs_inc_block_group_ro(block_group, false);
                if (ret)
                        return ret;
+               bg_ro = true;

                /* Ensure all writes in this block group finish */
                btrfs_wait_block_group_reservations(block_group);
@@ -2632,6 +2639,12 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
                        return 0;
                }

+               if (test_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING,
+                            &block_group->runtime_flags)) {
+                       spin_unlock(&block_group->lock);
+                       goto wait_finish;
+               }
+
                if (block_group->reserved ||
                    test_bit(BLOCK_GROUP_FLAG_ZONED_DATA_RELOC,
                             &block_group->runtime_flags)) {
@@ -2641,7 +2654,7 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
                }
        }

-       clear_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime_flags);
+       set_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING, &block_group->runtime_flags);
        /*
         * If the block group is allocated up to the zone capacity,
         * everything is written and the zones should be full already. A
@@ -2700,8 +2713,13 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
                btrfs_dec_block_group_ro(block_group);

        spin_lock(&fs_info->zone_active_bgs_lock);
+       spin_lock(&block_group->lock);
+       clear_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime_flags);
        ASSERT(!list_empty(&block_group->active_bg_list));
        list_del_init(&block_group->active_bg_list);
+       clear_and_wake_up_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING,
+                             &block_group->runtime_flags);
+       spin_unlock(&block_group->lock);
        spin_unlock(&fs_info->zone_active_bgs_lock);

        /* For active_bg_list */
@@ -2710,6 +2728,15 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
        clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);

        return ret;
+
+wait_finish:
+       wait_on_bit_io(&block_group->runtime_flags,
+                      BLOCK_GROUP_FLAG_ZONE_FINISHING,
+                      TASK_UNINTERRUPTIBLE);
+       if (bg_ro)
+               btrfs_dec_block_group_ro(block_group);
+
+       return 0;
 }

 int btrfs_zone_finish(struct btrfs_block_group *block_group)
