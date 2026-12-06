Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573622;
	b=NgXD47xuCy6wNMmA6dS1ziFZ5WC5UWjRqT99l7/9mQR3mjatJ2Mrefsz/9PcVX0j6w/J
	 59GnYB0EAgespKnBq8wAOfUFd80tPJmdI4QsfMX896PlXPWQ/jo/X9CH6pAsnehBIL/Rp
	 1DgarG8rC8pk/7c7CoGBhW2NO+gkQRcs9ltsScO619zojAHCwEKXUek4cC5uJVr4V7dNo
	 ba2Gweycf9Bzd4RXyhPQTE/rlCWx5Nl2RQVAwskSUZnbZB4fkJC4lBKelPpuSc+Yim0x+
	 EyvQ9C0wPLzr9mdJr6Tq+LJFZIYFUqyEX5GMaymBtAR6K63GPXfx+rq6HLIwTVajQiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dGuH2i6Y5CvsCF5oaaCQ9A4nYWrWmpJk9qlFyd8hLps=;
	b=DYjIIwFi7ZtGKFbRPckCPU1YQ9zvsUiIZe9O8Wr8/oaTclr+KOhM2xTqbzG6E8RPyCDW
	 DgJzFzyS4PoYrjmMBofXB5J5ToNATqu1zSDbEjprT0DMf5H76Be0GJcW5BtqpoE8pJhxK
	 nRMXs2b8HKmCs/e+KfnnInC1nSjoMOVbKpMRY62vL34h+L87IE77XNJzB0AOBeXWI25An
	 ZuBoDryWFIx2YM+J9Tzng0u7SBD73/4UjpVMwqLGTxspvGVbhxX6YQwkQHiH3VrExK+4O
	 as7kWMV4nNShNIJJVyUpLZcIhnm2fo0CIZzRjwZ4Ze0jzHD4PEArZ7mki839j8kWByg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t4azFD/y";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1247606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 16:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1247606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t4azFD/y
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f08b80a840so18099065ad.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 08:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573621; x=1797178421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dGuH2i6Y5CvsCF5oaaCQ9A4nYWrWmpJk9qlFyd8hLps=;
        b=t4azFD/yhZHeDsZqZ5iJwQmscueYMhASFUFDsbya9jrNXpNAs2iTTJJ5I4ZHJL2c/v
         lhtDlZaEKntCA2/yYAhmNT1z8cohDD49Gxa/4559NvK9IlGv13Zz9TWZ1bGyoStoRlpr
         PcjMXKOt+Hp/jFi6c99n45b0+yOJzxGmy7EBdtkh1a4x8qWG0i1hrXgsiFI5sQHqGyrG
         9PrDRMvpeFgwy3Wvdb9xx8orPU8CmbR5m1oRXcz3xR6/s07uxabAodMsjrrn8O4HpBsJ
         txKik9zKrafExMP41D6trcqv4rXj0OWR1AidhPWVV/3NFueoMJDUHNODnqVEdqpK7AZv
         u8mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573621; x=1797178421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dGuH2i6Y5CvsCF5oaaCQ9A4nYWrWmpJk9qlFyd8hLps=;
        b=EdvE73foWUEwUQCfbZrypCtZivJPvqxd7Str77nvqpkAiNO2ubOIfMxEfGNXoisZA7
         UTa1uv4pYFl3LCgj3/LgQEAOXq7m9+gNkhSZ3CHK3YlolStOBxrywqkmlfoY3pmIVnDU
         tWfw9yXWUBzs5wxq4CajnyYlcTOHTm5LtXl1948UdrSgnHCw73Kkr1FoT08IYAuwSTdX
         Te58XLuNPzs7JANVwLL82oLZwax4FovdL4Zn6KP2NAGw4tB4cxx2WlfAFxByuJYBfFd5
         qpSMfYmyqzihQ4iCwLZKHy6OYfUeWOgHP2bccTyM9gtSWyHuo5JvZmaabu2WVKTooBJX
         nuPA==
X-Gm-Message-State: AB4q+uHtsmDFEAJj+gaK7FTlMu2U2WjvKx1sYEC4dTCmKA93G9xdSlv6
	2Iw0zTJ+SdJjLRDkmrZy7XSsLSY7jZKUOK2hag21ML0qlbaNvCFRu7tu0HCd8vDji2dZsmy/
X-Gm-Gg: AZFdTZd0AoGFy84kgptowJLITtoPMtZ/7RtCtjaOb+3piQoc9h+4Ny+rGa621+Czor2
	gMOLKlPQQU9lXiZoqpX/gBb2CkFmm7GDmXpN8K1BiiWCpxK2sZdFKQEwWzA3lZ/r4Ys5ToaL+lX
	iJxFfRtAwJPSiCA9RVzbwkBdHo9USA+RtsgXpolKXuiKgLlc8xIbXgLlxZqJ/+IVMhpt+lPIOjf
	1/BqgoYeCAmIZQKI/SN1Y6afEvFhrfkiqT6bY/xPqmhvpxLnVD3x38JjIycYshOkYIL+dt5vG19
	x/1K+A8QVToewMWeOmuk9VAJ6HNqPe8H0XhQ7g7wNjv0FE4Vox/XEwOH2gGF7xHLyWyLjur+HHy
	qMtz9EWsLBNPWiI/+y7XCgOqxHPXUXXJqBnA/i1i3CgIgrD5UsRv8k5NkfmyOBDXovU/eO3vOft
	ooACSoX2tszTqq8io05xmFjQTtT5XwC3T8Xn5ifGT3vNoRUXtq8RQ+4YsXhTl37mRtK1L9FMpT8
	t/vkLwnkGUIvHiywG3VKm8rUVDfGCGIpadU+7kJ77BlfbGV0y1tAFDtpTStElbXWUkQj5PVeA7u
	a0mBf7lAE4U6J8UXR3GCBVXsAIMYtw2OCGi6H6FORXZcjYs=
X-Received: by 2002:a17:902:e544:b0:2ed:472:b9d6 with SMTP id d9443c01a7336-2f1b9e69dbemr84958115ad.2.1796573620850;
        Sun, 06 Dec 2026 08:13:40 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:a53:3a01::4e8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b796469dsm37395915ad.66.2026.12.06.08.13.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:13:40 -0800 (PST)
From: W A <waautomata@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	naohiro.aota@wdc.com,
	johannes.thumshirn@wdc.com,
	mason@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [REF 3/3] btrfs: zoned: finish active block groups when metadata activation fails
Date: Mon,  7 Dec 2026 00:10:17 +0800
Message-ID: <20261206161017.50644-4-waautomata@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206161017.50644-1-waautomata@gmail.com>
References: <20261206161017.50644-1-waautomata@gmail.com>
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

When metadata or system writeback in btrfs_check_meta_write_pointer() ->
check_bg_is_active() needs to activate a sequential block group (for
example, a METADATA|DUP or SYSTEM|DUP chunk requiring 2 active zones on a
single device), there are several gaps in the current fallback logic:

1. For normal metadata and system block groups, if btrfs_zone_activate()
   fails because active_zones_left is exhausted (e.g. when active data
   zones already occupy nearly all max_open_zones / max_active_zones
   slots, or when extra active metadata block groups remain open),
   check_bg_is_active() never attempts to finish idle active block groups.
   It returns false, causing btrfs_check_meta_write_pointer() to return
   -EAGAIN, btree_writepages() to abort writeback, and
   btrfs_commit_transaction() to abort the transaction with -EAGAIN and
   force the filesystem read-only.

2. For tree-log block groups (fs_info->treelog_bg), check_bg_is_active()
   calls btrfs_zone_finish_one_bg() only once. When the tree-log uses DUP
   (requiring 2 active zones on the same device) and active_zones_left is
   0, finishing a single DATA|single block group only frees 1 zone, so the
   subsequent btrfs_zone_activate() still fails.

3. btrfs_zone_finish_one_bg() does not skip conventional data block groups
   (which are on zone_active_bgs without BLOCK_GROUP_FLAG_SEQUENTIAL_ZONE)
   or block groups already being finished (without
   BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE), so it can waste a call freeing zero
   device active zones.

4. check_bg_is_active() cannot call btrfs_zone_finish() ->
   btrfs_inc_block_group_ro() directly during btrfs_commit_transaction() ->
   btrfs_write_and_wait_transaction(): the committing task holds
   fs_info->tree_log_mutex with current->journal_info set and
   BTRFS_TRANS_DIRTY_BG_RUN already set, so btrfs_inc_block_group_ro()
   would join the committing transaction, wait for its own commit, and
   self-deadlock.

5. Dropping zoned_meta_io_lock in check_bg_is_active() allows another task
   to pivot *active_bg concurrently; re-checking state via a retry loop
   and holding a reference on tgt across the unlock prevents hitting
   ASSERT(*active_bg == NULL) or a use-after-free.

Fix these issues by:
- Exporting btrfs_try_inc_block_group_ro() (wrapping inc_block_group_ro()
  without starting/joining a transaction or taking ro_block_group_mutex)
  and adding a non-transactional ZONE_FINISH_NO_TRANS mode to
  do_zone_finish() that also re-checks metadata write pointers after
  setting the block group read-only.
- Skipping non-sequential and already-deactivated block groups in
  btrfs_zone_finish_one_bg().
- Adding zone_finish_one_bg_for_meta() to finish the least-available idle
  active sequential DATA block group (falling back to idle extra
  sequential METADATA/SYSTEM block groups if no finishable DATA block
  group exists) using ZONE_FINISH_NO_TRANS.
- Looping in check_bg_is_active() across zone_finish_one_bg_for_meta() for
  both tree-log and normal metadata/system block groups until activation
  succeeds or no finishable block groups remain.

Disclosure: Root-cause analysis, QEMU null_blk reproduction, patch
implementation, and changelog drafting were assisted by an AI coding
assistant (Antigravity / Gemini) based on a production zoned btrfs
incident report; see the bug report email for full details and testing
scope.

Fixes: 13bb483d32ab ("btrfs: zoned: activate metadata block group on write time")
Fixes: 393f646e34c1 ("btrfs: zoned: finish least available block group on data bg allocation")
---
 fs/btrfs/block-group.c |  10 +++
 fs/btrfs/block-group.h |   1 +
 fs/btrfs/zoned.c       | 174 +++++++++++++++++++++++++++++++++++++----
 3 files changed, 169 insertions(+), 16 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 73bb8b322870..885c449bbd3e 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -3238,6 +3238,16 @@ int btrfs_inc_block_group_ro(struct btrfs_block_group *cache,
 	return ret;
 }
 
+/*
+ * Mark @cache read-only without starting or joining a transaction and without
+ * taking ro_block_group_mutex. Intended for contexts such as metadata writeback
+ * during transaction commit where joining a transaction would deadlock.
+ */
+int btrfs_try_inc_block_group_ro(struct btrfs_block_group *cache, bool force)
+{
+	return inc_block_group_ro(cache, force);
+}
+
 void btrfs_dec_block_group_ro(struct btrfs_block_group *cache)
 {
 	struct btrfs_space_info *sinfo = cache->space_info;
diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
index d567ed822e55..857487b81d22 100644
--- a/fs/btrfs/block-group.h
+++ b/fs/btrfs/block-group.h
@@ -352,6 +352,7 @@ struct btrfs_block_group *btrfs_make_block_group(struct btrfs_trans_handle *tran
 void btrfs_create_pending_block_groups(struct btrfs_trans_handle *trans);
 int btrfs_inc_block_group_ro(struct btrfs_block_group *cache,
 			     bool do_chunk_alloc);
+int btrfs_try_inc_block_group_ro(struct btrfs_block_group *cache, bool force);
 void btrfs_dec_block_group_ro(struct btrfs_block_group *cache);
 int btrfs_start_dirty_block_groups(struct btrfs_trans_handle *trans);
 int btrfs_write_dirty_block_groups(struct btrfs_trans_handle *trans);
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 67790900aee5..393ad68b3c96 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -67,8 +67,20 @@
 
 #define SUPER_INFO_SECTORS	((u64)BTRFS_SUPER_INFO_SIZE >> SECTOR_SHIFT)
 
+enum zone_finish_mode {
+	ZONE_FINISH_NORMAL,
+	ZONE_FINISH_FULLY_WRITTEN,
+	ZONE_FINISH_NO_TRANS,
+};
+
 static void wait_eb_writebacks(struct btrfs_block_group *block_group);
-static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_written);
+static int do_zone_finish(struct btrfs_block_group *block_group,
+			  enum zone_finish_mode mode);
+static int zone_finish_one_bg_for_meta(struct btrfs_fs_info *fs_info,
+				       struct btrfs_block_group *exclude_bg,
+				       struct btrfs_block_group *active_meta_bg,
+				       struct btrfs_block_group *active_system_bg,
+				       u64 treelog_bg);
 
 static inline bool sb_zone_is_full(const struct blk_zone *zone)
 {
@@ -2199,27 +2211,41 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
 	const struct writeback_control *wbc = ctx->wbc;
 	struct btrfs_block_group *block_group = ctx->zoned_bg;
 	struct btrfs_fs_info *fs_info = block_group->fs_info;
+	int eagain_retries = 0;
 
+	/* zoned_meta_io_lock protects fs_info->active_{meta,system}_bg. */
+	lockdep_assert_held(&fs_info->zoned_meta_io_lock);
+
+again:
 	if (test_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime_flags))
 		return true;
 
 	if (fs_info->treelog_bg == block_group->start) {
 		if (!btrfs_zone_activate(block_group)) {
+			struct btrfs_block_group *cur_meta = fs_info->active_meta_bg;
+			struct btrfs_block_group *cur_sys = fs_info->active_system_bg;
+			u64 treelog_bg = fs_info->treelog_bg;
 			int ret_fin;
 
 			btrfs_zoned_meta_io_unlock(fs_info);
-			ret_fin = btrfs_zone_finish_one_bg(fs_info);
+			ret_fin = zone_finish_one_bg_for_meta(fs_info, block_group,
+							      cur_meta, cur_sys,
+							      treelog_bg);
+			if (ret_fin == -EAGAIN)
+				cond_resched();
 			btrfs_zoned_meta_io_lock(fs_info);
 
-			if (ret_fin != 1 || !btrfs_zone_activate(block_group))
-				return false;
+			if (ret_fin == 1) {
+				eagain_retries = 0;
+				goto again;
+			}
+			if (ret_fin == -EAGAIN && ++eagain_retries < 8)
+				goto again;
+			return false;
 		}
 	} else if (*active_bg != block_group) {
 		struct btrfs_block_group *tgt = *active_bg;
 
-		/* zoned_meta_io_lock protects fs_info->active_{meta,system}_bg. */
-		lockdep_assert_held(&fs_info->zoned_meta_io_lock);
-
 		if (tgt) {
 			/*
 			 * If there is an unsent IO left in the allocated area,
@@ -2232,17 +2258,40 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
 			}
 
 			/* Pivot active metadata/system block group. */
+			btrfs_get_block_group(tgt);
 			btrfs_zoned_meta_io_unlock(fs_info);
 			wait_eb_writebacks(tgt);
-			do_zone_finish(tgt, true);
+			do_zone_finish(tgt, ZONE_FINISH_FULLY_WRITTEN);
 			btrfs_zoned_meta_io_lock(fs_info);
 			if (*active_bg == tgt) {
 				btrfs_put_block_group(tgt);
 				*active_bg = NULL;
 			}
+			btrfs_put_block_group(tgt);
+			goto again;
 		}
-		if (!btrfs_zone_activate(block_group))
+		if (!btrfs_zone_activate(block_group)) {
+			struct btrfs_block_group *cur_meta = fs_info->active_meta_bg;
+			struct btrfs_block_group *cur_sys = fs_info->active_system_bg;
+			u64 treelog_bg = fs_info->treelog_bg;
+			int ret_fin;
+
+			btrfs_zoned_meta_io_unlock(fs_info);
+			ret_fin = zone_finish_one_bg_for_meta(fs_info, block_group,
+							      cur_meta, cur_sys,
+							      treelog_bg);
+			if (ret_fin == -EAGAIN)
+				cond_resched();
+			btrfs_zoned_meta_io_lock(fs_info);
+
+			if (ret_fin == 1) {
+				eagain_retries = 0;
+				goto again;
+			}
+			if (ret_fin == -EAGAIN && ++eagain_retries < 8)
+				goto again;
 			return false;
+		}
 		if (*active_bg != block_group) {
 			ASSERT(*active_bg == NULL);
 			*active_bg = block_group;
@@ -2599,10 +2648,12 @@ static int call_zone_finish(struct btrfs_block_group *block_group,
 	return 0;
 }
 
-static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_written)
+static int do_zone_finish(struct btrfs_block_group *block_group,
+			  enum zone_finish_mode mode)
 {
 	struct btrfs_fs_info *fs_info = block_group->fs_info;
 	struct btrfs_chunk_map *map;
+	const bool fully_written = (mode == ZONE_FINISH_FULLY_WRITTEN);
 	const bool is_metadata = (block_group->flags &
 			(BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM));
 	struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
@@ -2636,7 +2687,13 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 		}
 		spin_unlock(&block_group->lock);
 
-		ret = btrfs_inc_block_group_ro(block_group, false);
+		if (mode == ZONE_FINISH_NO_TRANS) {
+			ret = btrfs_try_inc_block_group_ro(block_group, false);
+			if (ret == -ENOSPC)
+				ret = btrfs_try_inc_block_group_ro(block_group, true);
+		} else {
+			ret = btrfs_inc_block_group_ro(block_group, false);
+		}
 		if (ret)
 			return ret;
 
@@ -2664,7 +2721,10 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 
 		if (block_group->reserved ||
 		    test_bit(BLOCK_GROUP_FLAG_ZONED_DATA_RELOC,
-			     &block_group->runtime_flags)) {
+			     &block_group->runtime_flags) ||
+		    (is_metadata &&
+		     block_group->start + block_group->alloc_offset >
+		     block_group->meta_write_pointer)) {
 			spin_unlock(&block_group->lock);
 			btrfs_dec_block_group_ro(block_group);
 			return -EAGAIN;
@@ -2711,7 +2771,7 @@ int btrfs_zone_finish(struct btrfs_block_group *block_group)
 	if (!btrfs_is_zoned(block_group->fs_info))
 		return 0;
 
-	return do_zone_finish(block_group, false);
+	return do_zone_finish(block_group, ZONE_FINISH_NORMAL);
 }
 
 /*
@@ -2744,7 +2804,7 @@ void btrfs_zone_finish_relocated(struct btrfs_block_group *block_group)
 	if (block_group->flags & (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM))
 		wait_eb_writebacks(block_group);
 
-	ret = do_zone_finish(block_group, true);
+	ret = do_zone_finish(block_group, ZONE_FINISH_FULLY_WRITTEN);
 	if (ret)
 		btrfs_warn(fs_info,
 			   "failed to finish zones of relocated block group %llu: %d",
@@ -2836,7 +2896,7 @@ int btrfs_zone_finish_endio(struct btrfs_fs_info *fs_info, u64 logical, u64 leng
 	    block_group->start + block_group->zone_capacity)
 		goto out;
 
-	ret = do_zone_finish(block_group, true);
+	ret = do_zone_finish(block_group, ZONE_FINISH_FULLY_WRITTEN);
 
 out:
 	btrfs_put_block_group(block_group);
@@ -2851,7 +2911,7 @@ static void btrfs_zone_finish_endio_workfn(struct work_struct *work)
 
 	wait_on_extent_buffer_writeback(bg->last_eb);
 	free_extent_buffer(bg->last_eb);
-	ret = do_zone_finish(bg, true);
+	ret = do_zone_finish(bg, ZONE_FINISH_FULLY_WRITTEN);
 	if (ret)
 		btrfs_handle_fs_error(bg->fs_info, ret,
 				      "Failed to finish block-group's zone");
@@ -3070,6 +3130,8 @@ int btrfs_zone_finish_one_bg(struct btrfs_fs_info *fs_info)
 		spin_lock(&block_group->lock);
 		if (block_group->reserved || block_group->alloc_offset == 0 ||
 		    !(block_group->flags & BTRFS_BLOCK_GROUP_DATA) ||
+		    !test_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime_flags) ||
+		    !test_bit(BLOCK_GROUP_FLAG_SEQUENTIAL_ZONE, &block_group->runtime_flags) ||
 		    test_bit(BLOCK_GROUP_FLAG_ZONED_DATA_RELOC, &block_group->runtime_flags)) {
 			spin_unlock(&block_group->lock);
 			continue;
@@ -3096,6 +3158,86 @@ int btrfs_zone_finish_one_bg(struct btrfs_fs_info *fs_info)
 	return ret < 0 ? ret : 1;
 }
 
+/*
+ * Finish one idle active sequential block group without starting or joining a
+ * transaction, so it can be called safely from metadata writeback including
+ * during transaction commit. Prefer active DATA block groups with the least
+ * remaining space, and fall back to idle extra sequential METADATA/SYSTEM
+ * block groups if no finishable DATA block group is available.
+ */
+static int zone_finish_one_bg_for_meta(struct btrfs_fs_info *fs_info,
+				       struct btrfs_block_group *exclude_bg,
+				       struct btrfs_block_group *active_meta_bg,
+				       struct btrfs_block_group *active_system_bg,
+				       u64 treelog_bg)
+{
+	struct btrfs_block_group *block_group;
+	struct btrfs_block_group *data_bg = NULL;
+	struct btrfs_block_group *meta_bg = NULL;
+	struct btrfs_block_group *target_bg;
+	u64 min_data_avail = U64_MAX;
+	u64 min_meta_avail = U64_MAX;
+	int ret;
+
+	spin_lock(&fs_info->zone_active_bgs_lock);
+	list_for_each_entry(block_group, &fs_info->zone_active_bgs,
+			    active_bg_list) {
+		u64 avail;
+
+		if (block_group == exclude_bg)
+			continue;
+
+		spin_lock(&block_group->lock);
+		if (block_group->reserved || block_group->alloc_offset == 0 ||
+		    !test_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime_flags) ||
+		    !test_bit(BLOCK_GROUP_FLAG_SEQUENTIAL_ZONE, &block_group->runtime_flags)) {
+			spin_unlock(&block_group->lock);
+			continue;
+		}
+
+		avail = block_group->zone_capacity - block_group->alloc_offset;
+		if (block_group->flags & BTRFS_BLOCK_GROUP_DATA) {
+			if (!test_bit(BLOCK_GROUP_FLAG_ZONED_DATA_RELOC,
+				      &block_group->runtime_flags) &&
+			    min_data_avail > avail) {
+				if (data_bg)
+					btrfs_put_block_group(data_bg);
+				data_bg = block_group;
+				min_data_avail = avail;
+				btrfs_get_block_group(data_bg);
+			}
+		} else if (block_group != active_meta_bg &&
+			   block_group != active_system_bg &&
+			   block_group->start != treelog_bg &&
+			   block_group->start + block_group->alloc_offset ==
+			   block_group->meta_write_pointer &&
+			   min_meta_avail > avail) {
+			if (meta_bg)
+				btrfs_put_block_group(meta_bg);
+			meta_bg = block_group;
+			min_meta_avail = avail;
+			btrfs_get_block_group(meta_bg);
+		}
+		spin_unlock(&block_group->lock);
+	}
+	spin_unlock(&fs_info->zone_active_bgs_lock);
+
+	if (data_bg) {
+		target_bg = data_bg;
+		if (meta_bg)
+			btrfs_put_block_group(meta_bg);
+	} else if (meta_bg) {
+		target_bg = meta_bg;
+	} else {
+		return 0;
+	}
+
+	ret = do_zone_finish(target_bg, ZONE_FINISH_NO_TRANS);
+	btrfs_put_block_group(target_bg);
+
+	return ret < 0 ? ret : 1;
+}
+
 int btrfs_zoned_activate_one_bg(struct btrfs_space_info *space_info, bool do_finish)
 {
 	struct btrfs_fs_info *fs_info = space_info->fs_info;
-- 
2.56.1

