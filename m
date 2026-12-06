Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586219;
	b=krf/9BxFE8nH6OPYtrE217cCWWi7ISKE3CQZBP6FYwguvNaECErK2R2NiTrSXIBCB7nx
	 yI66aJEHDrqPD/qEI9pExNHrZPweCc+PRD9HUGCt9qUYvasMrrDma0WUgkqie+jN6bZ4s
	 dhNN5ws716pzlLpR/6e72PD0bYH2+rjTRui96DqQj1lzQYs5v1fM0ND5YchPnCTgd7V6h
	 K4Y1fsLJP4vx8au+TqEpcjXxjdbtOPcnSdn+S6jmK+1lAoL5GnIQd5F2b2H3U30TSMXNC
	 Ho8XSfdVHOjSvDqNt/mGg2BPrw+yjqL8Ctdj5gDZR8b+QVtQXvi2hcnlLWa0hqGkw8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586219;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lguXPbEiAtWaobjESxymAtDYa0Hqy+Mw/fh5wjRHQe4=;
	b=IFDy9G/GufqjlRkAVOsWoVNPFHSYrJrIDMb63656ZbVahbCy3KuOtC3+0rypb6s2mg26
	 bf0Fy0u/vDZRZoz8oRv6qn3jndR3vSnXy7WtDa9Rwm78VlElUEtxVNE8U8mjOQGdWa8L0
	 O/Kt/oOuPfyL8UbA/IRW7peFU78U1k4FoJQD3BlPMdxP4rNuO4B1TqK/gyfdoM5TSK3jg
	 NGZm2h/b7qzT95S1pi/XJAdqDdyUzTG/HT+w8WhbY93S2yr+iRroBH5XKhq52lEyVPyZi
	 stEfvtQZBSPcNOZNfuIVUPfBrdzdPCAyldmraf2c+SiMaIcnK68T65CVml8lGtqfgcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYHfTpbV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F5F606A6A2
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYHfTpbV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5F71F00A1D
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586218;
	bh=lguXPbEiAtWaobjESxymAtDYa0Hqy+Mw/fh5wjRHQe4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=dYHfTpbV44oBSFWRyciea5JbWVuMx1P2m9es8N5XVMtKbMnNnk132OBpWWmW7VDnS
	 /QMyNqtzKkzz9mqGzgoNDXj6Gp3j20qtnaVrpdFR0WyHimjXO3NuesnW6tm5m+MljB
	 KJArbQBIG3/0VWuiYgjWkpMeBgMGgyfKGVwj7aUnJzcGXamGl0tQQcb+7y86QDL997
	 zfhwSab0BlJgAo+YG3I0biC6zyzR9X2PkJYvhi+7+lf1DL1FmX8XdNmkkd5fcJr6in
	 tiPyjWulOnTmnwrljua0tx3pVbR5fkwbv8QkzutzWCwzMwADMwkJ+yhTt0sNJg4NXX
	 qfcJoDZxGEg9g==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 3/8] btrfs: fix error path in cow_file_range() that leads to inode block reserve leak
Date: Sun,  6 Dec 2026 19:43:26 +0000
Message-ID: <1c268b233b06dfa08ff9f935d58f2aafa14d1889.1796517648.git.fdmanana@suse.com>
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

The error path in cow_file_range(), calls btrfs_cleanup_ordered_extents()
and then extent_clear_unlock_delalloc().

This can lead to a race that results in leaking space in the inode's block
reserve:

          CPU 1                                                  CPU 2
          -----                                                  -----
   [EXTENT_DELALLOC set on [orig_start, end] (len1 + len2),
    inode->outstanding_extents == 1,
    inode->csum_bytes == len1 + len2,
    inode->block_rsv.size ==
      inode->block_rsv.reserved > 0]

  cow_file_range()
    /* Iteration 1: reserves len1 (< len1 + len2) */
    cow_one_range(orig_start, len1 + len2)
      btrfs_lock_extent(orig_start, orig_start + len1 - 1)
        split_state() -> btrfs_split_delalloc_extent()
          -> outstanding_extents: 1 -> 2
      btrfs_alloc_ordered_extent()
        -> creates OE1 for [orig_start, start - 1]
        btrfs_mod_outstanding_extents(+1)
          -> outstanding_extents: 2 -> 3
      -> returns 0, start = orig_start + len1

    /*
     * Iteration 2: reserves remaining len2 up to end,
     * then fails
     */
    cow_one_range(start, len2)
      btrfs_reserve_extent() -> allocates
        len2 (start + len2 == end + 1)
      btrfs_create_io_em() / btrfs_alloc_ordered_extent()
        -> fails (e.g. -ENOMEM)
      free_reserved:
        extent_clear_unlock_delalloc(start, end,
            EXTENT_LOCKED | EXTENT_DELALLOC | ... |
	    EXTENT_CLEAR_META_RESV)
          -> outstanding_extents: 3 -> 2
          -> csum_bytes: (len1 + len2) -> len1
          -> recalculates block_rsv.size for 2
	     extents + len1
      -> returns -ENOMEM, cur_alloc_size = len2

    goto out_unlock:
    /* Range (1): orig_start < start (cleans up OE1) */
    btrfs_cleanup_ordered_extents(inode, orig_start, len1)
      btrfs_mark_ordered_io_finished(..., false)
        can_finish_ordered_extent()
          sets BTRFS_ORDERED_IOERR
          sets BTRFS_ORDERED_IO_DONE
        btrfs_queue_ordered_fn()
                                                 btrfs_finish_one_ordered(OE1)
                                                   sees BTRFS_ORDERED_IOERR -> goto out
                                                   (skips btrfs_lock_extent_bits()!)
                                                   btrfs_remove_ordered_extent(OE1)
                                                     btrfs_mod_outstanding_extents(-1)
                                                       -> outstanding_extents: 2 -> 1
                                                     btrfs_delalloc_release_metadata(len1, true)
                                                       -> csum_bytes: len1 -> 0
                                                       btrfs_calculate_inode_block_rsv_size()
                                                         -> sees outstanding_extents == 1 (!)
                                                         -> sets block_rsv.size =
                                                              insert_meta(1) + meta(1) > 0
                                                       btrfs_inode_rsv_release()
                                                         block_rsv_release_bytes(..., 0, ...)
                                                           -> releases ONLY excess (csum leaves)
                                                           -> leaves block_rsv.reserved ==
                                                                     block_rsv.size > 0

    extent_clear_unlock_delalloc(orig_start, start - 1,
        EXTENT_LOCKED | EXTENT_DELALLOC)
      /* without EXTENT_CLEAR_META_RESV */
      btrfs_clear_delalloc_extent()
        btrfs_mod_outstanding_extents(-1)
          -> outstanding_extents: 1 -> 0
        (bits & EXTENT_CLEAR_META_RESV) is false
          -> btrfs_delalloc_release_metadata() is NOT called
          -> block_rsv.size and block_rsv.reserved stay > 0!

    /* Range (3): start + cur_alloc_size < end is false (end + 1 < end) */
    -> returns -ENOMEM

  Later on eviction:
    btrfs_destroy_inode()
      WARN_ON(inode->block_rsv.reserved)  <-- FIRES!
      WARN_ON(inode->block_rsv.size)      <-- FIRES!

This is similar to the issue fixed in nocow_one_range(), fixed by the patch
"btrfs: fix error path in nocow_one_range() that leads to inode block
reserve leak", for which there was a syzbot report.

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

Fixes: 94f6c5c17e52 ("btrfs: move ordered extent cleanup to where they are allocated")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/inode.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 8e52f9e6a8e2..bd8ce7c6eea6 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -1480,9 +1480,18 @@ static noinline int cow_file_range(struct btrfs_inode *inode,
 		clear_bits = EXTENT_LOCKED | EXTENT_DELALLOC;
 		page_ops = PAGE_UNLOCK | PAGE_START_WRITEBACK | PAGE_END_WRITEBACK;
 
-		btrfs_cleanup_ordered_extents(inode, orig_start, start - orig_start);
+		/*
+		 * Clear EXTENT_DELALLOC (decrementing outstanding_extents) and
+		 * finish folio dirty/writeback state before marking the ordered
+		 * extents finished. Otherwise btrfs_finish_one_ordered() (which
+		 * skips extent locking on BTRFS_ORDERED_IOERR) can run
+		 * btrfs_remove_ordered_extent() while outstanding_extents still
+		 * accounts for EXTENT_DELALLOC, leaving a retained metadata
+		 * reservation in inode->block_rsv that is never released.
+		 */
 		extent_clear_unlock_delalloc(inode, orig_start, start - 1,
 					     locked_folio, NULL, clear_bits, page_ops);
+		btrfs_cleanup_ordered_extents(inode, orig_start, start - orig_start);
 	}
 
 	clear_bits = EXTENT_LOCKED | EXTENT_DELALLOC | EXTENT_DELALLOC_NEW |
-- 
2.53.0

