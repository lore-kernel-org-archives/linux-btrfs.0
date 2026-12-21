Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845226;
	b=oNbxa4dro62c0TrDKWPdlPAOqTZUf9Ija5ayLB1oVdQAjIO9geVmPIdGsQ5I7aS4OfeW
	 p7zjMKj9o6KWQ9h88ERAzcYZuJrwMat3JAY6IVg8vxQhV97VSpPwTRTsoY6e2Ju9tbW24
	 /Voia9kXBBuUDUozZ/ENKx25fFQ/q5bc6KnALlCUm4AYYFcfK9uRmaPYETAB5McrY3VV9
	 hNFaYtijEVxlCmX3S5/dV45VYeyY70I7SSGzlTMBEC9XRuRGdEn4amiSYM+4Pd9bR1Pdw
	 ybYXgftj8u7Pld7oDJERsvgKcsyr8082WDRGRrM7/mN7u17TGc1fvMP3lEbg44WAEjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845226;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9PV+sOrx+ualVkWSpQkP/tuteq4MT0HDQEzEr2q3J20=;
	b=ZOripP2EK50NkcIuTQ2gfKPp4ieIOIlZLXOZBYEodGAcFxSZ1VgxalhvixVrTepummV5
	 0b+rWbTeSJQONl1kq7rOJD4F0bvHLcTNThAdUsxgQ2vIRvn6R8n8MYvs2PN/hOE+MAslE
	 Ybje1IQcSXhc4467dfREIdl5eQlYv2IcqkNC+gVtPDlVWZGnL0TzcufJG2ayszAPR0xqL
	 h7ZRUPqG3HN18g1bkgKoy4nvbdulUYa0EesmBvMPJcNxffW69KAPJMCteqhrYaScqZ4Om
	 irfJB1Rzzxg6NdYLDNx4Gc5lwdwpkenYm2kRoaUQllLB09qfyZ6r+cliDihza2wwZEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EF5A606A332
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 09:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF5A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMA2H0nl8ChrSSQ0AA--.21311S2;
	Mon, 21 Dec 2026 17:27:01 +0800 (CST)
Received: from pride-PowerEdge-R740.. (unknown [222.20.126.129])
	by gateway (Coremail) with SMTP id _____wBH81Tj8ChrQCQVAA--.4757S2;
	Mon, 21 Dec 2026 17:26:59 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: dsterba@suse.com,
	mason@kernel.org,
	linux-btrfs@vger.kernel.org,
	wqu@suse.com
Cc: Quan Sun <m202672221@hust.edu.cn>,
	Lei Guo <M202572300@hust.edu.cn>
Subject: [PATCH v2] btrfs: drop sprout chunk maps before releasing the failed device
Date: Mon, 21 Dec 2026 17:26:56 +0800
Message-ID: <20261221092656.3029694-1-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:IAEQrMA2H0nl8ChrSSQ0AA--.21311S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxKrWDAry7urW3XFyruFWktFb_yoWfJrWxpr
	W5WFn8GrWDJr1qgrs3uw40vr1F9w4vk3y5Jr9ayFZ8Ca13JrySgrZF9a4j9ryqyFZ3JFyj
	qF1Yy34UCF4qyaDanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQ0b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	W8Jr0_Cr1UMcIj6x8ErcxFaVAv8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUAVWUtw
	CY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8uFyUJr1UMxC2
	0s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI
	0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE
	14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20x
	vaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_
	Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUv6pPUUUUU
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

init_first_rw_device() sets up the first metadata and system chunks of a
sprout filesystem in memory only, so that the allocation cannot fail with
-ENOSPC against the read-only seed block groups.  Nothing is written to
the btrees at that point.

If a later step of the device add fails, error_sysfs() releases the new
device without removing the chunk maps that point back at it, since no
other structure records them.  fs_info->mapping_tree is then left with
stripes referencing freed memory, and at unmount btrfs_mapping_tree_free()
takes device->alloc_state.lock through a dangling stripe->dev pointer:

  BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x2c/0x40
  Read of size 1 at addr ffff8881078009f0 by task poc_btrfs_sprou/103
  Call Trace:
   dump_stack_lvl+0x66/0xa0
   print_report+0xd0/0x630
   kasan_report+0xe4/0x120
   __kasan_check_byte+0x36/0x50
   lock_acquire+0x110/0x300
   _raw_spin_lock+0x2c/0x40
   btrfs_clear_extent_bit_changeset+0x10a/0x1660
   btrfs_mapping_tree_free+0x1d7/0x370
   close_ctree+0x798/0xf70
   generic_shutdown_super+0x144/0x450
   kill_anon_super+0x35/0x60
   btrfs_kill_super+0x36/0x50
   deactivate_locked_super+0x97/0xf0
   cleanup_mnt+0x9a/0x130
   task_work_run+0x118/0x200
   exit_to_user_mode_loop+0x17d/0x530
   do_syscall_64+0x376/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  Allocated by task 103:
   __kmalloc_cache_noprof+0x22c/0x530
   btrfs_alloc_device+0xad/0x3e0
   btrfs_init_new_device+0x4b0/0x42d0
   btrfs_ioctl_add_dev+0x174/0x560

  Freed by task 103:
   kfree+0x2e9/0x520
   btrfs_init_new_device+0x55b/0x42d0
   btrfs_ioctl_add_dev+0x174/0x560

Reproduced by adding a device too small to hold the first writable chunk
to a filesystem mounted from a seeding device (btrfstune -S 1), which
makes BTRFS_IOC_ADD_DEV fail with -ENOSPC after btrfs_setup_sprout(), and
unmounting afterwards.

Drop those maps from the error path, after btrfs_end_transaction():
__btrfs_end_transaction() calls btrfs_create_pending_block_groups(), which
still needs the maps, and frees the transaction handle, so the cleanup
must not use it afterwards.

A reference is taken on each map while mapping_tree_lock is dropped,
because chunk_mutex does not exclude every mapping tree removal (for
example btrfs_unfreeze_block_group()).  The map is erased only if it is
still on the tree, and both the tree reference and our own are dropped.

The block groups are left in place: on an aborted transaction
btrfs_end_transaction() drops them from trans->new_bgs, and
btrfs_free_block_groups() releases the rest at unmount.  On a zoned
filesystem a block group keeps its own reference to the map in
->physical_map; that reference is left untouched so that
btrfs_zone_activate() does not see a cleared pointer, and only the tree
reference is dropped in that case.

This is the third reference to a failed sprout device that the error path
has to detach; post_commit_list and latest_dev were already handled by
"btrfs: detach failed sprout device from transaction update list" and
"btrfs: restore active device pointers after failed sprout".  Only the
seeding path is affected because init_first_rw_device() is only called
there.

Fixes: 2b82032c34ec ("Btrfs: Seed device support")
Reported-by: Lei Guo <M202572300@hust.edu.cn>
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
Changes in v2:
- v1: https://lore.kernel.org/linux-btrfs/20261217144925.3239031-1-m202672221@hust.edu.cn/
- Include the full KASAN call trace in the commit message, as requested by
  David Sterba.
- Rename the static helper from btrfs_remove_sprout_chunk_maps() to
  cleanup_sprout_chunks().
- Hold a reference to each chunk map while mapping_tree_lock is dropped,
  and erase it only if it is still on the rbtree (Sashiko, medium).
- Stop clearing bg->physical_map on zoned filesystems; the block group
  keeps its own map reference and only the tree reference is dropped
  (Sashiko, high).
- Move the cleanup after btrfs_end_transaction(), which still needs the
  maps for btrfs_create_pending_block_groups(); pass fs_info instead of
  the now-freed transaction handle (Sashiko, medium).
- Device size checks for BTRFS_IOC_ADD_DEV are intentionally left to a
  separate change.

 fs/btrfs/volumes.c | 98 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 88a337e3d3..dbab391ecf 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -2856,6 +2856,94 @@ static void btrfs_rollback_sprout(struct btrfs_fs_info *fs_info,
 	free_fs_devices(seed_devices);
 }
 
+/*
+ * Undo the in-memory chunks that init_first_rw_device() created for a sprout
+ * device which is about to be released.
+ *
+ * Those chunks are set up in memory only, so that the allocation cannot fail
+ * with -ENOSPC against the read-only seed block groups.  If a later step fails,
+ * nothing else records them: the chunk maps and their block groups stay
+ * published, and releasing the device without undoing both leaves
+ * fs_info->mapping_tree referencing freed memory.  At unmount
+ * btrfs_mapping_tree_free() takes device->alloc_state.lock through a dangling
+ * stripe->dev pointer.
+ *
+ * This must run after btrfs_end_transaction(): __btrfs_end_transaction() calls
+ * btrfs_create_pending_block_groups(), which looks these maps up.  The block
+ * groups are left in place and released by btrfs_free_block_groups() at unmount;
+ * only the maps, which nothing else records, are removed here.
+ */
+static void cleanup_sprout_chunks(struct btrfs_fs_info *fs_info,
+				  struct btrfs_device *device)
+{
+	lockdep_assert_held(&fs_info->chunk_mutex);
+
+	for (;;) {
+		struct btrfs_chunk_map *map = NULL;
+		struct btrfs_block_group *bg;
+		struct rb_node *node;
+		bool found = false;
+		bool bg_owns_map = false;
+
+		/*
+		 * Take a reference on the map while dropping mapping_tree_lock:
+		 * chunk_mutex does not exclude every mapping tree removal (e.g.
+		 * btrfs_unfreeze_block_group()), and we must not touch map after
+		 * that lock is released without holding one.
+		 */
+		read_lock(&fs_info->mapping_tree_lock);
+		node = rb_first_cached(&fs_info->mapping_tree);
+		while (node) {
+			map = rb_entry(node, struct btrfs_chunk_map, rb_node);
+			for (int i = 0; i < map->num_stripes; i++) {
+				if (map->stripes[i].dev == device) {
+					refcount_inc(&map->refs);
+					found = true;
+					break;
+				}
+			}
+			if (found)
+				break;
+			node = rb_next(node);
+		}
+		read_unlock(&fs_info->mapping_tree_lock);
+
+		if (!found)
+			break;
+
+		/*
+		 * On a zoned filesystem the block group holds a reference to
+		 * this map in ->physical_map.  Leave that reference alone: the
+		 * map stays alive until the block group is freed at unmount,
+		 * and we must not clear ->physical_map on a live block group
+		 * (btrfs_zone_activate() dereferences it).  Drop only the tree
+		 * reference in that case.
+		 */
+		bg = btrfs_lookup_block_group(fs_info, map->start);
+		if (bg) {
+			bg_owns_map = (bg->physical_map == map);
+			btrfs_put_block_group(bg);
+		}
+
+		/*
+		 * Erase the map only if it is still in the tree; a concurrent
+		 * removal may have beaten us to it.
+		 */
+		write_lock(&fs_info->mapping_tree_lock);
+		if (!RB_EMPTY_NODE(&map->rb_node)) {
+			rb_erase_cached(&map->rb_node, &fs_info->mapping_tree);
+			RB_CLEAR_NODE(&map->rb_node);
+			btrfs_chunk_map_device_clear_bits(map, CHUNK_ALLOCATED);
+			write_unlock(&fs_info->mapping_tree_lock);
+			if (!bg_owns_map)
+				btrfs_free_chunk_map(map);	/* tree ref */
+		} else {
+			write_unlock(&fs_info->mapping_tree_lock);
+		}
+		btrfs_free_chunk_map(map);		/* our lookup ref */
+	}
+}
+
 /*
  * Store the expected generation for seed devices in device items.
  */
@@ -3232,6 +3320,16 @@ int btrfs_init_new_device(struct btrfs_fs_info *fs_info, const char *device_path
 error_trans:
 	if (trans)
 		btrfs_end_transaction(trans);
+
+	/*
+	 * Drop the in-memory sprout chunk maps only after the transaction is
+	 * ended: btrfs_create_pending_block_groups() above still needs them.
+	 */
+	if (seeding_dev) {
+		mutex_lock(&fs_info->chunk_mutex);
+		cleanup_sprout_chunks(fs_info, device);
+		mutex_unlock(&fs_info->chunk_mutex);
+	}
 error_free_zone:
 	btrfs_destroy_dev_zone_info(device);
 error_free_device:

base-commit: d175eb4783a29f9582e17f1a3031f1ac1dd3ccd7
-- 
2.43.0

