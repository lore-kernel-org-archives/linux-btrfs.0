Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823482;
	b=qFw1/BwC4vOb2qugTORdZwCJFlxU7uv9DOS8dACJ7sGL6I5/9vhJMvODgG8qejGwS2ce
	 IbV7IakrlYED7WkgAibJkm4VkyyNUXj+9PeHsXl6B4KHpPSAm+i35Ns6AGKSkZEpKpgcr
	 NalSeRqD7W1QzmyomG4JKIrezl5Gy+FVnkJzNVbAIG9wP35ExDK0oOYFBWRmKqR9YwUDu
	 Ih7q0dtZokUg/O3CLGUeEM0dyMXcelISnSWHPwBuAluG2GahjVhIaa7KxlobRyAMUlbl8
	 Zy7HHRfDXkc8tXexv4ThnZJfoPMUMEmZ5J96t3NUXqelJb3fX9BZR9HPmy7Aw5mbeYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823482;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K5Y/JrRaCraBMIIlx5LS8h7RKpmh4WW1ARzusHv3nfA=;
	b=sVfdYRr0pX8OgW7VPFy5SnTSsTrt5vPstlX4lAJ2yaYW4H0siUlZjQr1oxdrA3wavg/P
	 JPbpye+Pzvp911LX1fGNIkM8eQ5KBfm3w41y3BgQ3KXM6aUVedqYiVYhkK39aSzWBLMGD
	 s1qGpR6VRZ4X/cwXHy8foOTSWcArnF78ztYQdYKGxg4alfQzltbcO59MWSD32JfKX5NNQ
	 F5WVkPmGvNB8eUODBDHt4hKtPpjFTkgeI1GBs5356IjHDPPdz7CD94ALrgUTVgEqjeH1f
	 LCIdmuaINMXxoovcBy6ywIt2hBVorREEylCOEHBKpTas2B2wBcpWRlS0PYPFbokPOrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Bn9H3yhy;
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505B7606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 03:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 505B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Bn9H3yhy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797823479; x=1798082679;
	bh=K5Y/JrRaCraBMIIlx5LS8h7RKpmh4WW1ARzusHv3nfA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Bn9H3yhyu9uwL3jx0J2ZbXaA478f3AQuFkXhFkTe0axDzVabv4f35aJMgDTuvqyQo
	 LXGIamMTmA9F5h8mysFCEFpqcQc25LvZEKmbEgKOQMHZpDzjz2WQHG8nGibtyODITm
	 TIa2fePvp//Z+u0Z9TlLOEPAdLD5Jirty8gEVlFKi/Gmuw7IVBssXohuSfqJNmD/i7
	 wwlhmp7IcJalR+GUcB9ZNwyDX/3UpKM6V8J2J2UesXQm1IwyyudUcDKF1gSrdgzwg+
	 7CeT0dGe5zqU/WdLjZ1Q4z7Dic+5Y15eVrcWpqz6ayAYjoo2twdEq4cwvvfI6/NOzJ
	 AF6c65hiCSEWg==
X-Pm-Submission-Id: 4jt3XN4Ftxz2ScQD
From: Miroslav Cimerman <mc@raidlab.org>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v4 2/3] btrfs: zoned: wait for zone finish works at removal and unmount
Date: Mon, 21 Dec 2026 03:24:23 +0000
Message-ID: <20261221032424.399036-3-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221032424.399036-1-mc@raidlab.org>
References: <20261221032424.399036-1-mc@raidlab.org>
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

btrfs_schedule_zone_finish_bg() finishes the zones of a full metadata
block group from zone_finish_work. The work holds a reference to the
block group, and nothing waits for it at unmount. When unmount starts
shortly after a metadata block group became full, the work can still be
queued or running when close_ctree() frees the block groups:

  close_ctree()                     zone_finish_work
                                    still queued
  btrfs_free_block_groups()
    empties zone_active_bgs
    ASSERT(refs == 1) fails
                                    do_zone_finish()
                                      drops the active_bg_list
                                      reference a second time

Without CONFIG_BTRFS_ASSERT, the work then drops its own reference on a
freed block group.

A block group removed by relocation or by btrfs_delete_unused_bgs() is
no longer in the tree that unmount walks. Its work can then run after
close_ctree() freed the fs_info.

btrfs_reset_unused_block_groups() resets the zones of an unused block
group and keeps the block group. A work that is still queued then
finishes the zones of the reused block group. btrfs counts them as
empty, and writes to them fail.

Wait for the zone finish works of all block groups once no write is
left, in close_ctree() and in the error path of open_ctree(). Wait for
the work of a single block group before it is removed, in
btrfs_zone_finish_relocated() and btrfs_delete_unused_bgs(). Neither
holds a transaction handle there. btrfs_reset_unused_block_groups()
picks a block group under two spinlocks and cannot wait there. Let it
skip a block group whose work is queued or running.

Fixes: 56fbb0a4e8b3 ("btrfs: zoned: properly finish block group on metadata write")
CC: stable@vger.kernel.org # 5.19+
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
v4:
- Wait before the block group is removed and without a transaction
  handle, in btrfs_zone_finish_relocated() and
  btrfs_delete_unused_bgs(), instead of in btrfs_remove_block_group()
  (Sashiko).
- Let btrfs_reset_unused_block_groups() skip a block group with a
  queued or running work. This was in 3/3 before, and the metadata work
  needs it too.
- Dropped Reviewed-by from Johannes.

btrfs_zone_finish_relocated() is new in 7.4 (8c3d1c20617e). Trees
without it need the wait in the relocation code.

The flush at unmount runs after btrfs_zoned_release_dirty_metadata(), so
no later metadata write can queue a work. It runs before
invalidate_and_check_btree_folios(), because a queued metadata work
holds an extent buffer.

 fs/btrfs/block-group.c |  2 ++
 fs/btrfs/disk-io.c     |  7 ++++++
 fs/btrfs/zoned.c       | 50 +++++++++++++++++++++++++++++++++++++-----
 fs/btrfs/zoned.h       |  6 +++++
 4 files changed, 60 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 3c8230e629f0..1078ed583daf 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -1736,6 +1736,8 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 			goto next;
 		}
 
+		btrfs_zoned_flush_finish_work(block_group);
+
 		/*
 		 * Want to do this before we do anything else so we can recover
 		 * properly if we fail to join the transaction.
diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 20302219fa4e..e5c317031880 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -3860,6 +3860,7 @@ int __cold open_ctree(struct super_block *sb, struct btrfs_fs_devices *fs_device
 	 * kthreads
 	 */
 	filemap_write_and_wait(fs_info->btree_inode->i_mapping);
+	btrfs_zoned_flush_finish_works(fs_info);
 
 fail_sysfs:
 	btrfs_sysfs_remove_mounted(fs_info);
@@ -4648,6 +4649,12 @@ void __cold close_ctree(struct btrfs_fs_info *fs_info)
 	 */
 	btrfs_zoned_release_dirty_metadata(fs_info);
 
+	/*
+	 * No write is left that could queue a zone finish work. Wait for the
+	 * queued ones. They still hold block groups and extent buffers.
+	 */
+	btrfs_zoned_flush_finish_works(fs_info);
+
 	/*
 	 * We must make sure there is not any read request to
 	 * submit after we stop all workers.
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 3703450f9227..7f3ce392867d 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2763,10 +2763,11 @@ int btrfs_zone_finish(struct btrfs_block_group *block_group)
  * Here nothing is left to write: the block group is read-only and empty,
  * relocation waited for its reservations and ordered extents, and
  * relocate_block_group() committed the transaction. So only wait for extent
- * buffer writeback and finish it as fully written. do_zone_finish(bg, false)
- * would take it read-only again, which for a system block group can allocate
- * a system chunk under ro_block_group_mutex and finish another block group to
- * activate it, taking the mutex again.
+ * buffer writeback and for a queued or running zone finish work, and finish
+ * the block group as fully written. do_zone_finish(bg, false) would take it
+ * read-only again, which for a system block group can allocate a system chunk
+ * under ro_block_group_mutex and finish another block group to activate it,
+ * taking the mutex again.
  */
 void btrfs_zone_finish_relocated(struct btrfs_block_group *block_group)
 {
@@ -2779,6 +2780,7 @@ void btrfs_zone_finish_relocated(struct btrfs_block_group *block_group)
 	if (block_group->flags & (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM))
 		wait_eb_writebacks(block_group);
 
+	btrfs_zoned_flush_finish_work(block_group);
 	ret = do_zone_finish(block_group, true);
 	if (ret)
 		btrfs_warn(fs_info,
@@ -2969,6 +2971,33 @@ void btrfs_schedule_zone_finish_bg(struct btrfs_block_group *bg,
 	queue_work(system_dfl_wq, &bg->zone_finish_work);
 }
 
+/*
+ * Wait for the zone finish work of a block group before the block group is
+ * removed. Unmount waits only for the works of the block groups in the tree.
+ */
+void btrfs_zoned_flush_finish_work(struct btrfs_block_group *bg)
+{
+	/* The work is initialized when it is queued the first time. */
+	if (bg->zone_finish_work.func)
+		flush_work(&bg->zone_finish_work);
+}
+
+/*
+ * Wait for the zone finish works of all block groups. Unmount calls this before
+ * it stops the workers and frees the block groups.
+ */
+void btrfs_zoned_flush_finish_works(struct btrfs_fs_info *fs_info)
+{
+	struct btrfs_block_group *bg;
+
+	if (!btrfs_is_zoned(fs_info))
+		return;
+
+	for (bg = btrfs_lookup_first_block_group(fs_info, 0); bg;
+	     bg = btrfs_next_block_group(bg))
+		btrfs_zoned_flush_finish_work(bg);
+}
+
 void btrfs_clear_data_reloc_bg(struct btrfs_block_group *bg)
 {
 	struct btrfs_fs_info *fs_info = bg->fs_info;
@@ -3302,7 +3331,18 @@ int btrfs_reset_unused_block_groups(struct btrfs_space_info *space_info, u64 num
 			 */
 			if (!spin_trylock(&bg->lock))
 				continue;
-			if (btrfs_is_block_group_used(bg) || bg->zone_unusable < bg->length) {
+			/*
+			 * A queued or running zone_finish_work would finish the
+			 * zones after the reset. Nothing is left to write to an
+			 * unused block group, and no new work can be queued.
+			 * work_busy() is exact then: it reports the work from
+			 * queue_work() until the work function returns. The
+			 * work is initialized when it is queued the first time.
+			 */
+			if (btrfs_is_block_group_used(bg) ||
+			    bg->zone_unusable < bg->length ||
+			    (bg->zone_finish_work.func &&
+			     work_busy(&bg->zone_finish_work))) {
 				spin_unlock(&bg->lock);
 				continue;
 			}
diff --git a/fs/btrfs/zoned.h b/fs/btrfs/zoned.h
index 5d2236a96da0..2e014ae3e613 100644
--- a/fs/btrfs/zoned.h
+++ b/fs/btrfs/zoned.h
@@ -92,6 +92,8 @@ int btrfs_zone_finish_endio(struct btrfs_fs_info *fs_info, u64 logical,
 			     u64 length);
 void btrfs_schedule_zone_finish_bg(struct btrfs_block_group *bg,
 				   struct extent_buffer *eb);
+void btrfs_zoned_flush_finish_work(struct btrfs_block_group *bg);
+void btrfs_zoned_flush_finish_works(struct btrfs_fs_info *fs_info);
 void btrfs_clear_data_reloc_bg(struct btrfs_block_group *bg);
 void btrfs_zoned_reserve_data_reloc_bg(struct btrfs_fs_info *fs_info);
 void btrfs_free_zone_cache(struct btrfs_fs_info *fs_info);
@@ -260,6 +262,10 @@ static inline int btrfs_zone_finish_endio(struct btrfs_fs_info *fs_info,
 static inline void btrfs_schedule_zone_finish_bg(struct btrfs_block_group *bg,
 						 struct extent_buffer *eb) { }
 
+static inline void btrfs_zoned_flush_finish_work(struct btrfs_block_group *bg) { }
+
+static inline void btrfs_zoned_flush_finish_works(struct btrfs_fs_info *fs_info) { }
+
 static inline void btrfs_clear_data_reloc_bg(struct btrfs_block_group *bg) { }
 
 static inline void btrfs_zoned_reserve_data_reloc_bg(struct btrfs_fs_info *fs_info) { }
-- 
2.53.0

