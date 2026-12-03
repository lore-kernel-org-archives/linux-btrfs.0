Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293157;
	b=f9Plm95pLf/l5a6xAMW+pyAg6UWXjRZWzjr0prUvUgcMGUBOo7DUdxEzCg8PnuzRAYQF
	 oGNwyANKDtcyXgYF9/Rk1Xs8sVJp5HtBpntCSxDtLubQ46683fjXFTpSNO1ovdvNm6F7o
	 UlQR1EXfRUicqNX7mtp1/bV+qrOQUTyLQAMjWUOsJO1RoyaRcdV0p4yRZ4BNgSBCHxxIP
	 AGpU5csHZX9rtk9rlWqjHfpOFnsp2VkVplT7waUfnI0/u4ia+6o+RiC/ZETf5SnFk3xE4
	 PTrxsAB0eHjhexK6fFgMVgxSUuT1zOqtYLSYh7yigautBjEAEHyYyEO9SQrwKwyRk8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293157;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:To:Subject:Message-Id:
	 References:In-Reply-To:Cc:X-Mailer:Received:Content-Type:Date:From:
	 Mime-Version:Content-Transfer-Encoding:X-Original-From;
	bh=36g2wgMdUMLfS5o03pp4NTV9UXV28x5IP2NRwlA0mI8=;
	b=BiEJibgwkYQLe9UBJGUyMGYYmaEjlw8pKaXKz7Of2vFCZaTzV985gDZtuE2AnXa1O5d/
	 dPp81WCWHA/uE1HXo0RfVmcQk5La3l/Wtkfa7GzcrHZ8PEZyfvHnEEgalHgrC3nhwvuGj
	 18kTjnmKp7ANP999qeq1OCMG0J7UWkr/Bf88vzxiCk0setPKiZ4CR9US+6Zhq7r6tTO7W
	 BbSSH6x8uOeUWvgA0zm5+30pJiek86wrywwdYhPD8sE6COThzUH0UOZi4oh5G3DZiaX1j
	 uq1kbRmMuMhpriME1iBoi9RVu4NiR5tJbVLTZgJydnCKJnXDpJjdFWp3cBC8uEMUuvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=g0Re6Hy1;
	arc=none smtp.remote-ip=209.127.231.58
Received: from va-2-58.ptr.blmpb.com (va-2-58.ptr.blmpb.com [209.127.231.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0121C606A32D
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 10:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0121C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=g0Re6Hy1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796293149;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=36g2wgMdUMLfS5o03pp4NTV9UXV28x5IP2NRwlA0mI8=;
 b=g0Re6Hy1ZT1lIE7haiJP0teTdSUXblOKGb+/TleQmus2ZPUdLdyuK6XeNEH+ySX5QnSXyT
 YHwSVlOTvHwj4/q19MURDXhSF0KDNTiFYgWzjYR0uEnxBXWF22lZfuZPyaSBeT2vnkCjyg
 X3aXNCl6/jF7nb/2x1TEYqmjtChwgOodJvNq9kHtgazg97UMJkaV91pF0Jov4QEaFMGWqz
 abvp8AQh63/Sdhw8QNK9T9F09GhxZTcRXiUzsfeGRJE2cBr50noBM779hmOSVopm+gppqI
 X95/myut5kX1IGTGs47Hrli+XG1nEVEi3DyNpzbIJaUCjGisOSlKbo67+Vslkg==
X-Lms-Return-Path: <lba+26b11421c+15ec5d+vger.kernel.org+zhudongjiang@fygo.io>
To: <linux-btrfs@vger.kernel.org>
Subject: [PATCH v5 1/2] btrfs: zoned: remove obsolete non-data block group activation helper
Message-Id: <cc5b9bd44c97b5abb14db2b9f8efa11892fd6bb3.1796287795.git.zhudongjiang@fygo.io>
References: <cover.1796287795.git.zhudongjiang@fygo.io>
In-Reply-To: <cover.1796287795.git.zhudongjiang@fygo.io>
Cc: <johannes.thumshirn@wdc.com>, <naohiro.aota@wdc.com>, 
	<a2jphilipp@gmail.com>
X-Mailer: git-send-email 2.39.5
Received: from pdzhu.teiron-inc.cn ([183.34.167.38]) by smtp.larksuite.com with ESMTPS; Thu, 03 Dec 2026 10:19:08 +0000
Content-Type: text/plain; charset=UTF-8
Date: Thu,  3 Dec 2026 18:18:57 +0800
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
Content-Transfer-Encoding: 7bit
X-Original-From: Dongjiang Zhu <zhudongjiang@fygo.io>

On an HC620 with max_active_zones=128, file writes occupied all 128
active-zone slots. With four direct-I/O writers still running, starting
a balance with

  btrfs balance start -f -dusage=0 -musage=0 -susage=100 <mountpoint>

left the balance task blocked in D state. SysRq-w reported:

  task:btrfs           state:D stack:0     pid:8145
  Call Trace:
   <TASK>
   __schedule+0x50e/0xfe0
   schedule+0x22/0xa0
   schedule_preempt_disabled+0x10/0x20
   __mutex_lock.constprop.0+0x380/0x920
   btrfs_inc_block_group_ro+0x6a/0x270 [btrfs]
   do_zone_finish+0x2b6/0x4c0 [btrfs]
   btrfs_zone_finish_one_bg+0x184/0x1f0 [btrfs]
   btrfs_zoned_activate_one_bg+0x189/0x1d0 [btrfs]
   reserve_chunk_space+0xdb/0x180 [btrfs]
   btrfs_inc_block_group_ro+0x252/0x270 [btrfs]
   btrfs_relocate_block_group+0xc2/0x2260 [btrfs]
   btrfs_relocate_chunk+0x39/0x1c0 [btrfs]
   btrfs_balance+0x911/0x1810 [btrfs]
   </TASK>

The blocked balance task also stalls transaction commit and data writers,
so the filesystem can no longer make write progress or unmount cleanly.

This happens because the outer btrfs_inc_block_group_ro() holds
ro_block_group_mutex while reserve_chunk_space() tries to activate a
system block group. When no active-zone slot is available,
btrfs_zoned_activate_one_bg() starts finishing a partially written data
block group.

do_zone_finish() then enters btrfs_inc_block_group_ro() again. The same
task waits for ro_block_group_mutex that it already holds and
self-deadlocks.

These allocation-time activation calls were needed for
active_total_bytes accounting, which has been removed. Metadata and
system block groups can instead be activated during writeback.

Remove both calls and the unused helper. This avoids recursively
entering btrfs_inc_block_group_ro() while holding ro_block_group_mutex
and leaves activation to the writeback path, where normal metadata
and system block group switching is handled.

Fixes: b6a98021e401 ("btrfs: zoned: activate necessary block group")
Assisted-by: LLM
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Tested-by: Jochen Philipp <a2jphilipp@gmail.com>
Signed-off-by: Dongjiang Zhu <zhudongjiang@fygo.io>
---
 fs/btrfs/block-group.c | 38 +++++++++-----------------------
 fs/btrfs/zoned.c       | 50 ------------------------------------------
 fs/btrfs/zoned.h       |  8 -------
 3 files changed, 10 insertions(+), 86 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 0736132624f8..f600e9f0c380 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -3220,13 +3220,6 @@ int btrfs_inc_block_group_ro(struct btrfs_block_group *cache,
 
 	alloc_flags = btrfs_get_alloc_profile(fs_info, space_info->flags);
 	ret = btrfs_chunk_alloc(trans, space_info, alloc_flags, CHUNK_ALLOC_FORCE);
-	if (ret < 0)
-		goto out;
-	/*
-	 * We have allocated a new chunk. We also need to activate that chunk to
-	 * grant metadata tickets for zoned filesystem.
-	 */
-	ret = btrfs_zoned_activate_one_bg(space_info, true);
 	if (ret < 0)
 		goto out;
 
@@ -4209,29 +4202,18 @@ static void reserve_chunk_space(struct btrfs_trans_handle *trans,
 		if (IS_ERR(bg)) {
 			ret = PTR_ERR(bg);
 		} else {
-			int activate_ret;
-
 			/*
-			 * We have a new chunk. We also need to activate it for
-			 * zoned filesystem.
+			 * If we fail to add the chunk item here, we end
+			 * up trying again at phase 2 of chunk allocation,
+			 * at btrfs_create_pending_block_groups(). So
+			 * ignore any error here. An ENOSPC here could
+			 * happen, due to the cases described at
+			 * do_chunk_alloc() - the system block group we
+			 * just created was just turned into RO mode by a
+			 * scrub for example, or a running discard
+			 * temporarily removed its free space entries, etc.
 			 */
-			activate_ret = btrfs_zoned_activate_one_bg(info, true);
-			if (activate_ret < 0) {
-				ret = activate_ret;
-			} else {
-				/*
-				 * If we fail to add the chunk item here, we end
-				 * up trying again at phase 2 of chunk allocation,
-				 * at btrfs_create_pending_block_groups(). So
-				 * ignore any error here. An ENOSPC here could
-				 * happen, due to the cases described at
-				 * do_chunk_alloc() - the system block group we
-				 * just created was just turned into RO mode by a
-				 * scrub for example, or a running discard
-				 * temporarily removed its free space entries, etc.
-				 */
-				btrfs_chunk_alloc_add_chunk_item(trans, bg);
-			}
+			btrfs_chunk_alloc_add_chunk_item(trans, bg);
 		}
 	}
 
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 23c79191a7d8..4dda1a470237 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3148,56 +3148,6 @@ int btrfs_zone_finish_one_bg(struct btrfs_fs_info *fs_info)
 	return ret < 0 ? ret : 1;
 }
 
-int btrfs_zoned_activate_one_bg(struct btrfs_space_info *space_info, bool do_finish)
-{
-	struct btrfs_fs_info *fs_info = space_info->fs_info;
-	struct btrfs_block_group *bg;
-	int index;
-
-	if (!btrfs_is_zoned(fs_info) || (space_info->flags & BTRFS_BLOCK_GROUP_DATA))
-		return 0;
-
-	for (;;) {
-		int ret;
-		bool need_finish = false;
-
-		down_read(&space_info->groups_sem);
-		for (index = 0; index < BTRFS_NR_RAID_TYPES; index++) {
-			list_for_each_entry(bg, &space_info->block_groups[index],
-					    list) {
-				if (!spin_trylock(&bg->lock))
-					continue;
-				if (btrfs_zoned_bg_is_full(bg) ||
-				    test_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE,
-					     &bg->runtime_flags)) {
-					spin_unlock(&bg->lock);
-					continue;
-				}
-				spin_unlock(&bg->lock);
-
-				if (btrfs_zone_activate(bg)) {
-					up_read(&space_info->groups_sem);
-					return 1;
-				}
-
-				need_finish = true;
-			}
-		}
-		up_read(&space_info->groups_sem);
-
-		if (!do_finish || !need_finish)
-			break;
-
-		ret = btrfs_zone_finish_one_bg(fs_info);
-		if (ret == 0)
-			break;
-		if (ret < 0)
-			return ret;
-	}
-
-	return 0;
-}
-
 /*
  * Reserve zones for one metadata block group, one tree-log block group, and one
  * system block group.
diff --git a/fs/btrfs/zoned.h b/fs/btrfs/zoned.h
index 2c17c31437ca..5d2236a96da0 100644
--- a/fs/btrfs/zoned.h
+++ b/fs/btrfs/zoned.h
@@ -99,7 +99,6 @@ bool btrfs_zoned_should_reclaim(const struct btrfs_fs_info *fs_info);
 void btrfs_zoned_release_data_reloc_bg(struct btrfs_fs_info *fs_info, u64 logical,
 				       u64 length);
 int btrfs_zone_finish_one_bg(struct btrfs_fs_info *fs_info);
-int btrfs_zoned_activate_one_bg(struct btrfs_space_info *space_info, bool do_finish);
 void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info);
 int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info, u64 num_bytes);
 void btrfs_show_zoned_stats(struct btrfs_fs_info *fs_info, struct seq_file *seq);
@@ -280,13 +279,6 @@ static inline int btrfs_zone_finish_one_bg(struct btrfs_fs_info *fs_info)
 	return 1;
 }
 
-static inline int btrfs_zoned_activate_one_bg(struct btrfs_space_info *space_info,
-					      bool do_finish)
-{
-	/* Consider all the block groups are active */
-	return 0;
-}
-
 static inline void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info) { }
 
 static inline int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info,
-- 
2.39.5
