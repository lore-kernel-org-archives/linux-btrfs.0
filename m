Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586217;
	b=x/lcuFW1qZ4l+qZZrSwtFxiFd9Y19pPm0kniUiSOkYLZEEaTw4EWfmYdCjWsMvOp8ExZ
	 UJowC6J7tBfU2HPg8zHGQsbvvYbuViFNMTmrVERXdJU4Hpf5Fa19r7hAbpJHRr7uUm5QH
	 OuaWYKVKgdHZGYUrNBgwlR9EizNnBbgPQnvx4wpg0YtQblSnMiVrIdMMvbWfha5d875qf
	 gty9HmYAaq9FJwlGpoifOXLQt++HDgjhPB7WECuSuPP+kOBb0cQcSK4QJOKR57l8iwZld
	 S89IdKEb9+u0KIZy9OcuR5X1n8C7VGNq+Pg+dMozBURSuhYMVfJwKSgCKUOOquCG/ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586217;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ao7QFDEC7fjThbXOFeUaFrS7T3gaE9P79wLCEovyNoc=;
	b=OdTj7jTzUYSY5AvtRaxku/wE0PbADBFptHyoE+Z13aF5NWXV/LD5O7g55mYY9sZ3g8XO
	 UVL9w3GL7pgO9/mXCkBK9b0J4y6sN6B4ERJ5edTirGtr4uwHPsilf/cePGLm3UKV7RHFv
	 HFrfw/x2t5+QakJbLJy+sKfcZKVVlURABMJMlOO364aOzKJdp+eMLu2BOOpB0xgvRgnLr
	 yEiPJmdqossQ9FKFWwBQ8xHQoyzPT2jEVR0QaHeivAcYgJ/jxvFr9VK8Gbfzke8y8avJ1
	 3iVEg/Tip2nHQH9i1d0Bd/pJ+Ti7or//nVfNLG6J/AXk9clWeG8uD0CvdnVceutAmpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebpQh5Cz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45881606A324
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebpQh5Cz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BEBB1F00A07
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586217;
	bh=ao7QFDEC7fjThbXOFeUaFrS7T3gaE9P79wLCEovyNoc=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ebpQh5Czg0uZ/GN+cyAr5Ra1l775a/uTlzOl9od1BfAmr6TZsaGIGAE3mNDmmY3Bq
	 4dq1ZAp0GGc+jLkczS2wNCvaqjr5DFDNEUHdRIbuZoN9uQp9ZlN8N38X2kZzdpHTRX
	 uIFqzLcb/vSbraAgWRZIQen4Llhbs0bByOobVpYk9tbRRtA4vhaa8BtloTYIDfcwmt
	 PhOxLtnnXD0hPfWOTAV5/LpwqCN/l8H4U8h5PaWUC3hkUPeDEJ0xl2kLY2Nbroykv5
	 kup58GDRakAJMZfyQce05ly1440uAdWWnwY78wC/LCKLjnYKbyRSEVwykRJ7l6PBq5
	 aECIxKUg2IfvA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 1/8] btrfs: fix error path in nocow_one_range() that leads to inode block reserve leak
Date: Sun,  6 Dec 2026 19:43:24 +0000
Message-ID: <d0978209edf3d05e126a4c1f7bcd9e28e8737b6e.1796517648.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796517648.git.fdmanana@suse.com>
References: <cover.1796517648.git.fdmanana@suse.com>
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

The error path in nocow_one_range(), calls btrfs_cleanup_ordered_extents()
and then extent_clear_unlock_delalloc().

This can lead to a race that results in leaking space in the inode's block
reserve:

       CPU 1                                               CPU 2

  nocow_one_range()
    --> inode->outstanding_extents is 1,
        set through
	btrfs_set_extent_delalloc()
    btrfs_alloc_ordered_extent()
      alloc_ordered_extent()
        btrfs_mod_outstanding_extents(inode, 1)
	  --> sets inode->outstanding_extents
	      to 2

    --> jumps to 'error' label
        EXTENT_DELALLOC still set in the
	inode's io_tree for the range

    btrfs_cleanup_ordered_extents()
      btrfs_mark_ordered_io_finished()
        can_finish_ordered_extent()
	   btrfs_mark_ordered_extent_error()
	     sets BTRFS_ORDERED_IOERR
	     sets BTRFS_ORDERED_IO_DONE
        btrfs_queue_ordered_fn()

                                             btrfs_finish_one_ordered()
					       sees BTRFS_ORDERED_IOERR, skips
					       extent locking
					       btrfs_remove_ordered_extent()
					         --> sees
						     outstanding_extents == 2
                                                     and decrements it by 1 (to 1)
						 btrfs_delalloc_release_metadata()
						   btrfs_calculate_inode_block_rsv_size()
						     --> sees outstanding_extents == 1
						     --> calculates new size for the
						         inode's block_rsv based on the
							 current outstanding_extents
							 value, which is 0
                                                   btrfs_inode_rsv_release()
						     block_rsv_release_bytes()
						       --> sees block_rsv->reserved is >
						           block_rsv->size
                                                       --> releases the difference with
						           btrfs_space_info_free_bytes_may_use()

    extent_clear_unlock_delalloc()
      --> called with EXTENT_DELALLOC and
          without EXTENT_CLEAR_META_RESV
      btrfs_mod_outstanding_extents()
         decrements by 1 outstanding_extents
	 which is 0, resulting in
	 setting outstanding_extents to
	 UINT_MAX

          CPU 1                                             CPU 2
          -----                                             -----
   inode->outstanding_extents == 2,
   inode->csum_bytes == 12288,
   inode->block_rsv.size ==
     inode->block_rsv.reserved > 0

  nocow_one_range() -> error:
    btrfs_cleanup_ordered_extents()
      btrfs_mark_ordered_io_finished(..., false)
        can_finish_ordered_extent()
          sets BTRFS_ORDERED_IOERR
          sets BTRFS_ORDERED_IO_DONE
        btrfs_queue_ordered_fn()
                                               btrfs_finish_one_ordered()
                                                 sees BTRFS_ORDERED_IOERR -> goto out
                                                 (skips btrfs_lock_extent_bits()!)
                                                 btrfs_remove_ordered_extent()
                                                   btrfs_mod_outstanding_extents(-1)
                                                     -> outstanding_extents: 2 -> 1
                                                   btrfs_delalloc_release_metadata(12288, true)
                                                     -> csum_bytes: 12288 -> 0
                                                     btrfs_calculate_inode_block_rsv_size()
                                                       -> sees outstanding_extents == 1 (!)
                                                       -> sets block_rsv.size =
                                                            insert_meta(1) + meta(1) > 0
                                                     btrfs_inode_rsv_release()
                                                       block_rsv_release_bytes(..., 0, ...)
                                                         -> releases ONLY excess (csum leaves)
                                                         -> leaves block_rsv.reserved ==
                                                                   block_rsv.size > 0

    extent_clear_unlock_delalloc()
      (with EXTENT_DELALLOC,
       without EXTENT_CLEAR_META_RESV)
      btrfs_clear_delalloc_extent()
        btrfs_mod_outstanding_extents(-1)
          -> outstanding_extents: 1 -> 0
        (bits & EXTENT_CLEAR_META_RESV) is false
          -> btrfs_delalloc_release_metadata() is NOT called
          -> block_rsv.size and block_rsv.reserved stay > 0!

  Later on eviction:
    btrfs_destroy_inode()
      WARN_ON(inode->block_rsv.reserved)  <-- FIRES!

Syzbot reported this with the following trace:

  WARNING: fs/btrfs/inode.c:8096 at btrfs_destroy_inode+0x7a6/0x8c0 fs/btrfs/inode.c:8096, CPU#0: syz.0.0/5337
  Modules linked in:
  CPU: 0 UID: 0 PID: 5337 Comm: syz.0.0 Not tainted syzkaller #0 PREEMPT(full)
  Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  RIP: 0010:btrfs_destroy_inode+0x7a6/0x8c0 fs/btrfs/inode.c:8096
  Code: 46 fd ff (...)
  RSP: 0018:ffffc9000e4af8c8 EFLAGS: 00010287
  RAX: ffffffff842e4b85 RBX: 0000000000028000 RCX: 0000000000100000
  RDX: ffffc9000ef02000 RSI: 000000000008704f RDI: 0000000000087050
  RBP: ffff8880143231e0 R08: ffff88804236c7c7 R09: 1ffff1100846d8f8
  R10: dffffc0000000000 R11: ffffffff842e43e0 R12: ffff888014323448
  R13: 1ffff1100286463c R14: ffff888014323570 R15: dffffc0000000000
  FS:  00007fce767d26c0(0000) GS:ffff88808a9e5000(0000) knlGS:0000000000000000
  CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
  CR2: 0000555ab4af6168 CR3: 0000000014b66000 CR4: 0000000000352ef0
  Call Trace:
   <TASK>
   destroy_inode fs/inode.c:387 [inline]
   evict+0x99e/0xc20 fs/inode.c:853
   btrfs_relocate_block_group+0x7b2/0xaf0 fs/btrfs/relocation.c:5562
   btrfs_relocate_chunk+0x114/0x810 fs/btrfs/volumes.c:3768
   __btrfs_balance+0x1b5f/0x29d0 fs/btrfs/volumes.c:4707
   btrfs_balance+0xaa6/0x1180 fs/btrfs/volumes.c:5094
   btrfs_ioctl_balance+0x3da/0x640 fs/btrfs/ioctl.c:3518
   vfs_ioctl fs/ioctl.c:52 [inline]
   __do_sys_ioctl fs/ioctl.c:598 [inline]
   __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:584
   do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
   do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  RIP: 0033:0x7fce759a9b59
  Code: ff c3 66 (...)
  RSP: 002b:00007fce767d1fe8 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
  RAX: ffffffffffffffda RBX: 00007fce75c35fa0 RCX: 00007fce759a9b59
  RDX: 0000200000011440 RSI: 00000000c4009420 RDI: 0000000000000005
  RBP: 00007fce75a3a18b R08: 0000000000000000 R09: 0000000000000000
  R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
  R13: 00007fce75c36038 R14: 00007fce75c35fa0 R15: 00007ffef2235c48

In order to fix this, call btrfs_cleanup_ordered_extents() after
extent_clear_unlock_delalloc().

Note that we can not simply pass EXTENT_CLEAR_META_RESV to the
extent_clear_unlock_delalloc() call, because when there is an existing
ordered extent, it would decrement inode->csum_bytes twice:

1) Reservation, done in btrfs_delalloc_reserve_metadata(), increments
   inode->csum_bytes;

2) Ordered extent creation, alloc_ordered_extent(), increments
   inode->outstanding_extents by 1 but does not touch inode->csum_bytes;

3) Ordered extent removal, btrfs_remove_ordered_extent(), calls
   btrfs_delalloc_release_metadata() which subtracts ordered->num_bytes
   from inode->csum_bytes;

4) Passing EXTENT_CLEAR_META_RSV to extent_clear_unlock_delalloc() also
   calls btrfs_delalloc_release_metadata(), subtracting the extent length
   from inode->csum_bytes again.

So we have to call btrfs_cleanup_ordered_extents() after we call
extent_clear_unlock_delalloc(). This is actually the same order as when
there are no errors when we run delalloc: we create the ordered extent,
clear the delalloc range, submit bio(s) for the range and then when the
ordered extent completes btrfs_delalloc_release_metadata() is called.

Fixes: 13141df705b7 ("btrfs: make nocow_one_range() to do cleanup on error")
Reported-by: syzbot+4bfcefc87d9600b7e26a@syzkaller.appspotmail.com
Link: https://lore.kernel.org/linux-btrfs/6b0fc13b.3ba11d86.1c9c77.002c.GAE@google.com/
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/inode.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 906b1cf38607..e831f69d2bf7 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -1938,12 +1938,22 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
 	return ret;
 
 error:
-	btrfs_cleanup_ordered_extents(inode, file_pos, len);
+	/*
+	 * Clear EXTENT_DELALLOC (decrementing outstanding_extents) and finish
+	 * folio dirty/writeback state before marking the ordered extents
+	 * finished. Otherwise btrfs_finish_one_ordered() (which skips extent
+	 * locking on BTRFS_ORDERED_IOERR) can run btrfs_remove_ordered_extent()
+	 * while outstanding_extents still accounts for EXTENT_DELALLOC, leaving
+	 * a retained metadata reservation in inode->block_rsv that is never
+	 * released.
+	 */
 	extent_clear_unlock_delalloc(inode, file_pos, end, locked_folio, cached,
 				     EXTENT_LOCKED | EXTENT_DELALLOC |
 				     EXTENT_CLEAR_DATA_RESV,
 				     PAGE_UNLOCK | PAGE_START_WRITEBACK |
 				     PAGE_END_WRITEBACK);
+	btrfs_cleanup_ordered_extents(inode, file_pos, len);
+
 	btrfs_err(inode->root->fs_info,
 		  "%s failed, root=%lld inode=%llu start=%llu len=%llu: %pe",
 		  __func__, btrfs_root_id(inode->root), btrfs_ino(inode),
-- 
2.53.0

