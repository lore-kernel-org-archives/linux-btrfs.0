Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293159;
	b=KJgq/VxI8BUGxhcbk4Em9soFUyw963vxq7fDjL0P7+lE8bBicDupFBlOzCAJLsr9jwUb
	 rs2NmUAozF8KISQhUOz1CPeCTCX38Xmkj7tpvKjOwsVej4MGl39X8kYha1q8x/2ZQycDG
	 TaC3XiXYmrIfojbrwREIZ3cA4Vgtn3AmmKdPuKFXU2ysGTf/t4dFmluJNfI5BFvZJUx3+
	 sYAzq+8PBkoUaTpbD+qq3I43kO0UDy1MmYuYP+WMQD04EAkrh5BB7TbyPAI9vL/mjNF83
	 /Tcd9SRYw4NC3iTE8g78Vfw+ghpV2kCmTnUfzGTffz418odLf0Y+3nlBGNITytT83vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293159;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:Content-Type:
	 Mime-Version:X-Mailer:Received:To:Subject:Content-Transfer-Encoding:
	 References:X-Lms-Return-Path:From:Date:In-Reply-To:Cc:Message-Id;
	bh=7qhhDnqJb6ij+MtnMqKcRoFYOM8ascDtdFq1zMegwas=;
	b=JaT/419ilqP8l8Ha4NgWM88N97piiuut/253czCr9nyL5Rvp3l8zZ6UzpfM97ToO4lZS
	 XOs3LG/hrZenKk63bErXRVsbH9hKcbbXypzsb5WK4W2saSXNVIyK7ld4SohOPSdFRAkVe
	 ypJ2Ik0Dxv79vK6FekZVo+T7oNllQ5g6w5SCkoJlXrJvTbRnu6r9Vh4NCN/aF6FgumQvj
	 w6o6dFSN0oQ8xZw5Hx7Lz8T2VKKF671aQDXnnB1QrNnT1zChA1nyMBua9vMY9VrQpd+i5
	 rwqNBnSZDWsp6Jak+VXeqeho3hMl1h2k5lw4aUJFmKPNp00moSAd1BAsaC5cCM6fbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=BXByTIg4;
	arc=none smtp.remote-ip=209.127.231.44
Received: from va-2-44.ptr.blmpb.com (va-2-44.ptr.blmpb.com [209.127.231.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2503B606A334
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 10:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2503B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=BXByTIg4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796293151;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=7qhhDnqJb6ij+MtnMqKcRoFYOM8ascDtdFq1zMegwas=;
 b=BXByTIg4pKbYONDbfLj0SWcxn8dl/oSOEXuud071CYybtWxka929QZD4NcXh4Zlw9Wjhah
 JN37Gu2rCdYpjHYAWlOsirIte8A0zUrAuVIEiy61TWi9PI/3yaromK/sst1Fht1lnJBVaK
 uCisKzktxqED7HJyY/TqDQkr95I8evyclycOfKkO2/RrXHTEahU6yz0azosb/NIowYWAPO
 /Goo9tOdjMESHx5ZFVzbDbYTjSdYQIMMj/9X5Blm61myfnz6OwtPK1m7papolarFjs2iQl
 Ni/00pGjW9qPTq82I8pjG3PzEijgF+d/jmzmBqHl7n+w0E/+rsDQel/y7xe93g==
X-Original-From: Dongjiang Zhu <zhudongjiang@fygo.io>
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5
Received: from pdzhu.teiron-inc.cn ([183.34.167.38]) by smtp.larksuite.com with ESMTPS; Thu, 03 Dec 2026 10:19:10 +0000
To: <linux-btrfs@vger.kernel.org>
Subject: [PATCH v5 2/2] btrfs: zoned: serialize zone finishing per block group
Content-Transfer-Encoding: 7bit
References: <cover.1796287795.git.zhudongjiang@fygo.io>
X-Lms-Return-Path: <lba+26b11421e+470f45+vger.kernel.org+zhudongjiang@fygo.io>
From: "Dongjiang Zhu" <zhudongjiang@fygo.io>
Date: Thu,  3 Dec 2026 18:18:58 +0800
In-Reply-To: <cover.1796287795.git.zhudongjiang@fygo.io>
Cc: <johannes.thumshirn@wdc.com>, <naohiro.aota@wdc.com>, 
	<a2jphilipp@gmail.com>
Message-Id: <356b8fc26f97db9b175108b60c3a9d6e60cbb070.1796287795.git.zhudongjiang@fygo.io>

On an HC620 with max_active_zones=128, buffered writes occupied all 128
active-zone slots. A metadata-heavy create/delete workload followed by
sync then forced a metadata block group switch.

A kernel with additional zone finish tracing reported:

  zoned-debug: finish clear-runtime bg=140928614400 caller=btrfs_zone_finish_endio_workfn comm=kworker/u8:7
  zoned-debug: finish early-inactive bg=140928614400 caller=btrfs_check_meta_write_pointer comm=sync
  zoned-debug: pivot finish ret=0 old_bg=140928614400 new_bg=339839287296
  zoned-debug: activate fail slot bg=339839287296 type=metadata left=0 max_active=128 comm=sync
  zoned-debug: finish zone-mgmt bg=140928614400 ret=0 left=0 caller=btrfs_zone_finish_endio_workfn comm=kworker/u8:7
  BTRFS error (device sdb): error while writing out transaction: -EAGAIN
  BTRFS error (device sdb state A): Transaction 67 aborted (-EAGAIN)
  BTRFS info (device sdb state EA): forced readonly
  zoned-debug: clear-active dev=/dev/sdb pos=140928614400 left=1 max_active=128

The transaction was aborted before the old block group returned its
active-zone slot, forcing the filesystem read-only.

This happens because do_zone_finish() clears
BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE before issuing the zone finish operation.
This allows the following interleaving:

  Thread A, endio worker              Thread B, transaction writeback

  clear ZONE_IS_ACTIVE
  call_zone_finish(old)
                                        observe old as inactive
                                        return from do_zone_finish(old)
                                        activate(new)
                                        fail with left == 0
  clear the device active bit
  increment active_zones_left

Thread B treats the cleared active bit as a completed finish, although
thread A has not yet returned the active-zone slot.

Add ZONE_FINISHING to serialize finishers per block group. Keep
ZONE_IS_ACTIVE set until the device operations and active-list cleanup
are complete, then wake waiting finishers. Release any temporary
read-only reference acquired by a waiting caller.

Assisted-by: LLM
Tested-by: Jochen Philipp <a2jphilipp@gmail.com>
Signed-off-by: Dongjiang Zhu <zhudongjiang@fygo.io>
---
 fs/btrfs/block-group.h |  1 +
 fs/btrfs/zoned.c       | 29 ++++++++++++++++++++++++++++-
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
index d567ed822e55..31aca6424d54 100644
--- a/fs/btrfs/block-group.h
+++ b/fs/btrfs/block-group.h
@@ -88,6 +88,7 @@ enum btrfs_block_group_flags {
 	BLOCK_GROUP_FLAG_NEW,
 	BLOCK_GROUP_FLAG_FULLY_REMAPPED,
 	BLOCK_GROUP_FLAG_STRIPE_REMOVAL_PENDING,
+	BLOCK_GROUP_FLAG_ZONE_FINISHING,
 };
 
 enum btrfs_caching_type {
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 4dda1a470237..d2c89fa12da9 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2576,6 +2576,7 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 			(BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM));
 	struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
 	enum btrfs_raid_types index;
+	bool bg_ro = false;
 	bool zones_full;
 	int failed = 0;
 	int ret = 0;
@@ -2587,6 +2588,11 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 		return 0;
 	}
 
+	if (test_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING, &block_group->runtime_flags)) {
+		spin_unlock(&block_group->lock);
+		goto wait_finish;
+	}
+
 	/* Check if we have unwritten allocated space */
 	if (is_metadata &&
 	    block_group->start + block_group->alloc_offset > block_group->meta_write_pointer) {
@@ -2611,6 +2617,7 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 		ret = btrfs_inc_block_group_ro(block_group, false);
 		if (ret)
 			return ret;
+		bg_ro = true;
 
 		/* Ensure all writes in this block group finish */
 		btrfs_wait_block_group_reservations(block_group);
@@ -2634,6 +2641,12 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 			return 0;
 		}
 
+		if (test_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING,
+			     &block_group->runtime_flags)) {
+			spin_unlock(&block_group->lock);
+			goto wait_finish;
+		}
+
 		if (block_group->reserved ||
 		    test_bit(BLOCK_GROUP_FLAG_ZONED_DATA_RELOC,
 			     &block_group->runtime_flags)) {
@@ -2643,7 +2656,7 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 		}
 	}
 
-	clear_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime_flags);
+	set_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING, &block_group->runtime_flags);
 	/*
 	 * If the block group is allocated up to the zone capacity,
 	 * everything is written and the zones should be full already. A
@@ -2702,8 +2715,13 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 		btrfs_dec_block_group_ro(block_group);
 
 	spin_lock(&fs_info->zone_active_bgs_lock);
+	spin_lock(&block_group->lock);
+	clear_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime_flags);
 	ASSERT(!list_empty(&block_group->active_bg_list));
 	list_del_init(&block_group->active_bg_list);
+	clear_and_wake_up_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING,
+			      &block_group->runtime_flags);
+	spin_unlock(&block_group->lock);
 	spin_unlock(&fs_info->zone_active_bgs_lock);
 
 	/* For active_bg_list */
@@ -2712,6 +2730,15 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 	clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);
 
 	return ret;
+
+wait_finish:
+	wait_on_bit_io(&block_group->runtime_flags,
+		       BLOCK_GROUP_FLAG_ZONE_FINISHING,
+		       TASK_UNINTERRUPTIBLE);
+	if (bg_ro)
+		btrfs_dec_block_group_ro(block_group);
+
+	return 0;
 }
 
 int btrfs_zone_finish(struct btrfs_block_group *block_group)
-- 
2.39.5
