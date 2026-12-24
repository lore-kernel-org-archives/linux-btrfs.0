Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119055;
	b=gzXdK/TMyptKXTZbI1Ur7lqStYJxUbC3GmC+z6DV6oYPiW44cuvn1VpNWI8cNNds6GMb
	 mdNTpjgyJNFje9FYA335MWsrCAm7leTorao58x4QCkMihmCg+oHvQsrmj/13CXElJVo2I
	 9MyBLLlV+eOPSmK8e+M6OXx4vhUwls/QPnd0BC2Gv6vSYoR2F39NxGthXdWa8WjFGqaPv
	 5UXiN3KiESBzOcFu4N+lycH1xyyvwSOrKISkfnHKpBfJB+fA6YvhBmC81YdvO7FdDQP19
	 qAqTtGzu9EMXZbi3cCNktaK9By2wVoIFS9l5CO1iYiznuhuRBteB5Syef5xcqXL1GrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119055;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rJDs69Xbde8xlrHZ1Bk3IeSvTnj/nusSJOUgiF6wbsg=;
	b=EKpA8SF2Yz1S6BeJcb1SLt6jNUJQaCvyUMmjgLCpZdieNQMWHX8czwRT+OcZzkkMDccQ
	 8vXzyxvZ5o3WCIGkeTmjI3rcCkXVihZhGxB2ujasI4E081Q1RoD28IVi/B6l1/xsB6xTN
	 0bgGutWZ9oLIuhHrxycGUwZ5ufIKWljXnFLwpLVBHA4eFszH+FmTUbvlKc0hd9oEJL4oN
	 +FDiVObkynLS1Qn7GPj8zEMELkhhxiQ/vAJEnzo+RW+QjjszP4fKpCx/JGYhe+OVsTw3C
	 XTFJLcbNLZb/pVVF2B7tkVKHY8CnkwQXx9xGCGp3EhzFvY+TnV4RAseHj+jk2f83wfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gxDZ3/Un";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4927606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxDZ3/Un
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0141F000D9
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119055;
	bh=rJDs69Xbde8xlrHZ1Bk3IeSvTnj/nusSJOUgiF6wbsg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=gxDZ3/UniDU+UUHEvdIQwWn4jwEhsiebw678/a1T0K3mkhiWj/fZba7uaM5eTafpE
	 +8osvbQS4L04FGNUBFWJWFZO9EJ0Xz30yomqJBhl+5WGuBb6QujmjsSnJPxkT1TewH
	 r9fsEnUwpXkvKNgeNSqvAZZkNuKbXXblgOnw+9I6sGlyTOwXq61vgtsnXs4v/52LS/
	 3VxCgfLgGeB8yZJHGvWLgz85lZDSvuN+396OLn1dW+doIg45Rkp45fDBzsBoeblTNG
	 48iu3JpZsmLGTRyqaAVMG9tc52ijId3nWDdNIGSvyPIQj1gYeGiO9/aKj3eRiVTPp0
	 5rpVBF2Nv/ADg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: fix use-after-free on data reloc inode after finishing relocation
Date: Thu, 24 Dec 2026 13:30:52 +0000
Message-ID: <5b6203ae928b15112a0ed761bfd94e0e77566780.1798118977.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e741f0c0627ae3f24975477c341523d2884109de.1798117742.git.fdmanana@suse.com>
References: <e741f0c0627ae3f24975477c341523d2884109de.1798117742.git.fdmanana@suse.com>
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

From: Filipe Manana <fdmanana@suse.com>

Commit ae2eb64bfd97 ("btrfs: fix use-after-free after relocation failure
with concurrent COW") added reference counting to struct reloc_control so
that concurrent COW paths (such as btrfs_reloc_cow_block()) can safely use
it after fs_info->reloc_ctl is unset. However, rc->data_inode is not tied
to rc->refs: btrfs_relocate_block_group() calls iput(rc->data_inode)
unconditionally before put_reloc_control(rc) without waiting for existing
references on rc to be dropped.

When a transaction aborts or an early error occurs during relocation,
btrfs_commit_current_transaction() (or prepare_to_relocate()) can return
while a concurrent btrfs-endio-write worker is still inside
btrfs_reloc_cow_block() -> replace_file_extents() -> get_new_location().
btrfs_relocate_block_group() then calls iput(rc->data_inode), evicting and
RCU-freeing the orphan data relocation inode while get_new_location()
still dereferences BTRFS_I(reloc_inode)->root, triggering a use-after-free.

We cannot call iput(rc->data_inode) directly from put_reloc_control(),
since put_reloc_control() can be called from contexts holding extent
buffer locks and transaction handles (such as btrfs_reloc_cow_block()),
where evicting an orphan inode would deadlock. Instead, add a completion
to struct reloc_control that is signaled when put_reloc_control() drops
the final reference, and move the teardown (including iput(rc->data_inode)
and kfree(rc)) into a new destroy_reloc_control() helper called after
put_reloc_control() in the two contexts that create a reloc_control
structure: btrfs_relocate_block_group() and btrfs_recover_relocation().
The teardown waits on the completion, after these two contexts removed
the reloc_control structure from fs_info->reloc_ctl (by calling
unset_reloc_control()) and the last reference was dropped.

Syzbot reported this with the following traces from KASAN:

  BUG: KASAN: slab-use-after-free in get_new_location fs/btrfs/relocation.c:873 [inline]
  BUG: KASAN: slab-use-after-free in replace_file_extents+0x871/0x15e0 fs/btrfs/relocation.c:1019
  Read of size 8 at addr ffff8880471210a0 by task kworker/u4:0/13

  CPU: 0 UID: 0 PID: 13 Comm: kworker/u4:0 Not tainted syzkaller #0 PREEMPT(full)
  Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  Workqueue: btrfs-endio-write btrfs_work_helper
  Call Trace:
   <TASK>
   dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
   print_address_description+0x55/0x1e0 mm/kasan/report.c:378
   print_report+0x58/0x70 mm/kasan/report.c:482
   kasan_report+0x117/0x150 mm/kasan/report.c:595
   get_new_location fs/btrfs/relocation.c:873 [inline]
   replace_file_extents+0x871/0x15e0 fs/btrfs/relocation.c:1019
   btrfs_reloc_cow_block+0x504/0xe00 fs/btrfs/relocation.c:5914
   btrfs_force_cow_block+0x9ea/0x1bf0 fs/btrfs/ctree.c:529
   btrfs_cow_block+0x3f1/0xaf0 fs/btrfs/ctree.c:696
   btrfs_search_slot+0xd6b/0x2d20 fs/btrfs/ctree.c:-1
   btrfs_lookup_file_extent+0xe6/0x140 fs/btrfs/file-item.c:265
   btrfs_drop_extents+0x444/0x29b0 fs/btrfs/file.c:170
   insert_reserved_file_extent fs/btrfs/inode.c:3068 [inline]
   insert_ordered_extent_file_extent fs/btrfs/inode.c:3168 [inline]
   btrfs_finish_one_ordered+0x123b/0x2530 fs/btrfs/inode.c:3291
   btrfs_work_helper+0x3a2/0xc50 fs/btrfs/async-thread.c:312
   process_one_work kernel/workqueue.c:3512 [inline]
   process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
   worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
   kthread+0x38b/0x480 kernel/kthread.c:436
   ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
   ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
   </TASK>

  Allocated by task 5355:
   kasan_save_stack mm/kasan/common.c:57 [inline]
   kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
   unpoison_slab_object mm/kasan/common.c:354 [inline]
   __kasan_slab_alloc+0x6c/0x80 mm/kasan/common.c:380
   kasan_slab_alloc include/linux/kasan.h:257 [inline]
   slab_post_alloc_hook mm/slub.c:4720 [inline]
   slab_alloc_node mm/slub.c:5033 [inline]
   kmem_cache_alloc_lru_noprof+0x29e/0x5f0 mm/slub.c:5066
   btrfs_alloc_inode+0x58/0x370 fs/btrfs/inode.c:8028
   alloc_inode+0x6a/0x1b0 fs/inode.c:338
   iget5_locked_rcu+0x17f/0x220 fs/inode.c:1449
   btrfs_iget_locked fs/btrfs/inode.c:5901 [inline]
   btrfs_iget+0x12e/0x340 fs/btrfs/inode.c:5943
   create_reloc_inode+0x455/0x790 fs/btrfs/relocation.c:3870
   btrfs_relocate_block_group+0x44d/0xaf0 fs/btrfs/relocation.c:5523
   btrfs_relocate_chunk+0x114/0x820 fs/btrfs/volumes.c:3771
   __btrfs_balance+0x1b5f/0x29d0 fs/btrfs/volumes.c:4710
   btrfs_balance+0xaa6/0x1180 fs/btrfs/volumes.c:5097
   btrfs_ioctl_balance+0x3da/0x640 fs/btrfs/ioctl.c:3521
   vfs_ioctl fs/ioctl.c:52 [inline]
   __do_sys_ioctl fs/ioctl.c:598 [inline]
   __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:584
   do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
   do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  Freed by task 13:
   kasan_save_stack mm/kasan/common.c:57 [inline]
   kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
   kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
   poison_slab_object mm/kasan/common.c:267 [inline]
   __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
   kasan_slab_free include/linux/kasan.h:239 [inline]
   slab_free_hook mm/slub.c:2780 [inline]
   slab_free mm/slub.c:6637 [inline]
   kmem_cache_free+0x184/0x660 mm/slub.c:6764
   rcu_do_batch kernel/rcu/tree.c:2650 [inline]
   rcu_core+0x92e/0x1230 kernel/rcu/tree.c:2919
   handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
   __do_softirq kernel/softirq.c:703 [inline]
   invoke_softirq kernel/softirq.c:542 [inline]
   __irq_exit_rcu+0xc6/0x220 kernel/softirq.c:786
   irq_exit_rcu+0x9/0x30 kernel/softirq.c:809
   instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [inline]
   sysvec_apic_timer_interrupt+0xa6/0xc0 arch/x86/kernel/apic/apic.c:1062
   asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674

  Last potentially related work creation:
   kasan_save_stack+0x3e/0x60 mm/kasan/common.c:57
   __kasan_record_aux_stack+0xc5/0xe0 mm/kasan/generic.c:561
   __call_rcu_common kernel/rcu/tree.c:3287 [inline]
   call_rcu+0x86/0x300 kernel/rcu/tree.c:3395
   destroy_inode fs/inode.c:392 [inline]
   evict+0xa27/0xc20 fs/inode.c:853
   btrfs_relocate_block_group+0x7b2/0xaf0 fs/btrfs/relocation.c:5564
   btrfs_relocate_chunk+0x114/0x820 fs/btrfs/volumes.c:3771
   __btrfs_balance+0x1b5f/0x29d0 fs/btrfs/volumes.c:4710
   btrfs_balance+0xaa6/0x1180 fs/btrfs/volumes.c:5097
   btrfs_ioctl_balance+0x3da/0x640 fs/btrfs/ioctl.c:3521
   vfs_ioctl fs/ioctl.c:52 [inline]
   __do_sys_ioctl fs/ioctl.c:598 [inline]
   __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:584
   do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
   do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  The buggy address belongs to the object at ffff8880471210a0
   which belongs to the cache btrfs_inode of size 2000
  The buggy address is located 0 bytes inside of
   freed 2000-byte region [ffff8880471210a0, ffff888047121870)

  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffff8880471263c0 pfn:0x47120
  head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
  memcg:ffff888047127cb1
  flags: 0x4fff00000000240(workingset|head|node=1|zone=1|lastcpupid=0x7ff)
  page_type: f5(slab)
  raw: 04fff00000000240 ffff8880416c4a00 ffff8880416cdb88 ffff8880416cdb88
  raw: ffff8880471263c0 00000002000f000c 00000000f5000000 ffff888047127cb1
  head: 04fff00000000240 ffff8880416c4a00 ffff8880416cdb88 ffff8880416cdb88
  head: ffff8880471263c0 00000002000f000c 00000000f5000000 ffff888047127cb1
  head: 04fff00000000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
  head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000008
  page dumped because: kasan: bad access detected
  page_owner tracks the page as allocated
  page last allocated via order 3, migratetype Reclaimable, gfp_mask 0xd20d0(__GFP_RECLAIMABLE|__GFP_IO|__GFP_FS|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 5355, tgid 5354 (syz.0.0), ts 87468169214
   set_page_owner include/linux/page_owner.h:33 [inline]
   post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1873
   prep_new_page+0x22/0xb0 mm/page_alloc.c:1881
   get_page_from_freelist+0x22a1/0x22e0 mm/page_alloc.c:3963
   __alloc_frozen_pages_noprof+0x211/0x450 mm/page_alloc.c:5505
   alloc_slab_page mm/slub.c:3384 [inline]
   allocate_slab+0x7d/0x5e0 mm/slub.c:3499
   new_slab mm/slub.c:3550 [inline]
   refill_objects+0x2d5/0x350 mm/slub.c:7554
   refill_sheaf mm/slub.c:2917 [inline]
   __pcs_replace_empty_main+0x2c8/0x6c0 mm/slub.c:4811
   alloc_from_pcs mm/slub.c:4887 [inline]
   slab_alloc_node mm/slub.c:5021 [inline]
   kmem_cache_alloc_lru_noprof+0x37e/0x5f0 mm/slub.c:5066
   btrfs_alloc_inode+0x58/0x370 fs/btrfs/inode.c:8028
   alloc_inode+0x6a/0x1b0 fs/inode.c:338
   new_inode+0x1f/0x170 fs/inode.c:1192
   btrfs_init_btree_inode fs/btrfs/disk-io.c:2003 [inline]
   open_ctree+0x5e3/0x4140 fs/btrfs/disk-io.c:3462
   btrfs_fill_super fs/btrfs/super.c:971 [inline]
   btrfs_get_tree_super fs/btrfs/super.c:1956 [inline]
   btrfs_get_tree_subvol fs/btrfs/super.c:2099 [inline]
   btrfs_get_tree+0x10cf/0x1a00 fs/btrfs/super.c:2133
   vfs_get_tree+0x92/0x2a0 fs/super.c:1881
   fc_mount fs/namespace.c:1282 [inline]
   do_new_mount_fc fs/namespace.c:3941 [inline]
   do_new_mount+0x325/0xb00 fs/namespace.c:4017
   do_mount fs/namespace.c:4381 [inline]
   __do_sys_mount fs/namespace.c:4608 [inline]
   __se_sys_mount+0x31d/0x420 fs/namespace.c:4585
  page_owner free stack trace missing

  Memory state around the buggy address:
   ffff888047120f80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
   ffff888047121000: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
  >ffff888047121080: fc fc fc fc fa fb fb fb fb fb fb fb fb fb fb fb
                               ^
   ffff888047121100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
   ffff888047121180: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb

Reported-by: syzbot+c435d32981ccbda358da@syzkaller.appspotmail.com
Link: https://lore.kernel.org/linux-btrfs/6b29e5fb.7cdf59f4.3936dd.0001.GAE@google.com/
Fixes: ae2eb64bfd97 ("btrfs: fix use-after-free after relocation failure with concurrent COW")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---

V2: Updated stale comment in merge_reloc_roots() (pointed by Sashiko).

 fs/btrfs/relocation.c | 47 ++++++++++++++++++++++++++++---------------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 4f8deaeab321..466402801814 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -180,6 +180,7 @@ struct reloc_control {
 	bool found_file_extent;
 
 	refcount_t refs;
+	struct completion reloc_done;
 };
 
 static struct reloc_control *get_reloc_control(struct btrfs_fs_info *fs_info)
@@ -212,22 +213,32 @@ static noinline_for_stack void free_reloc_roots(struct list_head *list)
 static void put_reloc_control(struct reloc_control *rc)
 {
 	if (refcount_dec_and_test(&rc->refs)) {
-		struct mapping_node *node, *tmp;
-
 		if (rc->extent_root)
 			ASSERT(rc->extent_root->fs_info->reloc_ctl != rc);
+		complete(&rc->reloc_done);
+	}
+}
+
+static void destroy_reloc_control(struct reloc_control *rc)
+{
+	struct mapping_node *node, *tmp;
+
+	wait_for_completion(&rc->reloc_done);
+	ASSERT(refcount_read(&rc->refs) == 0);
 
-		free_reloc_roots(&rc->reloc_roots);
-		rbtree_postorder_for_each_entry_safe(node, tmp,
-						     &rc->reloc_root_tree.rb_root,
-						     rb_node)
-			kfree(node);
+	free_reloc_roots(&rc->reloc_roots);
+	rbtree_postorder_for_each_entry_safe(node, tmp,
+					     &rc->reloc_root_tree.rb_root,
+					     rb_node)
+		kfree(node);
 
-		if (rc->block_group)
-			btrfs_put_block_group(rc->block_group);
+	if (rc->block_group)
+		btrfs_put_block_group(rc->block_group);
 
-		kfree(rc);
-	}
+	if (rc->data_inode)
+		iput(rc->data_inode);
+
+	kfree(rc);
 }
 
 /* Helper to delete the 'address of tree root -> reloc tree' mapping. */
@@ -2033,7 +2044,7 @@ static noinline_for_stack int merge_reloc_roots(struct reloc_control *rc)
 	 * do the reloc_dirty_list afterwards.  Meanwhile the root->reloc_root
 	 * will be cleaned up on unmount.
 	 *
-	 * The remaining nodes will be cleaned up by put_reloc_control().
+	 * The remaining nodes will be cleaned up by destroy_reloc_control().
 	 */
 	return ret;
 }
@@ -3958,6 +3969,7 @@ static struct reloc_control *alloc_reloc_control(struct btrfs_fs_info *fs_info)
 	spin_lock_init(&rc->reloc_root_tree.lock);
 	btrfs_extent_io_tree_init(fs_info, &rc->processed_blocks, IO_TREE_RELOC_BLOCKS);
 	refcount_set(&rc->refs, 1);
+	init_completion(&rc->reloc_done);
 
 	return rc;
 }
@@ -5504,7 +5516,7 @@ int btrfs_relocate_block_group(struct btrfs_fs_info *fs_info, u64 group_start,
 	}
 
 	rc->extent_root = extent_root;
-	/* Block group ref now owned by rc, put_reloc_control() will drop it. */
+	/* Block group ref now owned by rc, destroy_reloc_control() will drop it. */
 	rc->block_group = bg;
 
 	ret = reloc_chunk_start(fs_info);
@@ -5580,12 +5592,14 @@ int btrfs_relocate_block_group(struct btrfs_fs_info *fs_info, u64 group_start,
 		clear_bit(BLOCK_GROUP_FLAG_RELOCATING, &rc->block_group->runtime_flags);
 	if (ret && bg_is_ro)
 		btrfs_dec_block_group_ro(rc->block_group);
-	if (!btrfs_fs_incompat(fs_info, REMAP_TREE))
-		iput(rc->data_inode);
 	btrfs_free_path(path);
+	put_reloc_control(rc);
+	destroy_reloc_control(rc);
 	reloc_chunk_end(fs_info);
+	return ret;
 out_put_rc:
 	put_reloc_control(rc);
+	destroy_reloc_control(rc);
 	return ret;
 }
 
@@ -5723,7 +5737,7 @@ int btrfs_recover_relocation(struct btrfs_fs_info *fs_info)
 	if (unlikely(!rc->extent_root)) {
 		btrfs_err(fs_info, "missing extent root for extent at bytenr 0");
 		ret = -EUCLEAN;
-		goto out;
+		goto out_end;
 	}
 
 	ret = reloc_chunk_start(fs_info);
@@ -5800,6 +5814,7 @@ int btrfs_recover_relocation(struct btrfs_fs_info *fs_info)
 	reloc_chunk_end(fs_info);
 out_end:
 	put_reloc_control(rc);
+	destroy_reloc_control(rc);
 out:
 	free_reloc_roots(&reloc_roots);
 
-- 
2.53.0

