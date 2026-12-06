Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588947;
	b=2vqXafuJ5Hfmbyhr3A88CzsBeXjlq+CutybpfjvSsxtxTAWUQKG/nn0NCWGQJevRe+XG
	 SamWkREMGvD4PvPZOfLSIkU1GeWLYSEBHDYb2Cn7+Hacc4RCHP8P5D8gNAYPpqBKyYDtC
	 uYUzPMvGzbNWThscuLk/rxGRD3JRMWcp9htFlCmicDL7hARu+8k97l4klPCPFqROzD4em
	 5k3TkxbSg0Bun6uQk5hBrAEM0ubBohosh9XUM5ctBkcrPEbI97n1l/awZy8eIY2/iQMna
	 2n9aPr5+iYYegh9jFWzM38oyC6vorjKuGO1Sag55Pgn+tZ6gwHnj9VROqAmbUEjftgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588947;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Sa7MlW6ovIyMKEYAZZDM64FCjrNay3V5QvuQPp9xkeE=;
	b=Lt2vISWQPbl+4PbC5CzGsglHpRc2j0p82cjQM9KIs4bMeJV+XszPEvbL6UJDBkZlLzb0
	 vGlOuIKkVDsOnoXvJeTIc4hTTKRHKdiZYKz33ElgSftM1W9ddJ+hQq36q4PHgDMte5zF9
	 CLuw2/5ocaBUs6t+VU35MiO5naVD18hEmONJ/63cOI+obqBiBe//FsNecFUuyz7WZxE89
	 1WukzMiz0vj/k3BrC0PCSsJ6znUs6FsZlUMkpOJ89PXbNP27hf5d55+9oKLlH9KXApbzu
	 sfTD14dW/Cx53oUX4mp+U9wWKJQbTHqAaq9weBEVxHJAVkNEStqHCv5btXX9ZzghDjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLhJMdGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496BC606A333
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLhJMdGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95481F0093B
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588947;
	bh=Sa7MlW6ovIyMKEYAZZDM64FCjrNay3V5QvuQPp9xkeE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=oLhJMdGySF7Rk0p9CKtF6n56K36PoMqY+bXMoMVzR/vFwwEU/d2CFlgs7eF/MqTnE
	 1oP0ouzZhpSlaxfVeb895CT5eOZYMYSDSq9YIdegO6xMbqWnD2KBd4mSWttJVSTuiu
	 MmyQRvOp7xJDGEYIvp3Movs90opL8Qt8RNmMk6glSYuz8nI0C32EBQmo3dX9e+3dg0
	 GMQNceajpyxm4c//7WHWTIi3SHIF7Qpi2ICPnv5aMllYp77QVh6XkyE3MVtnZMNheP
	 ENwYdypXxNH3dYzaUSGRcvrX3hXrVn4NiSA4cXYT9hj2Pahbx8wGuAOgGHKoDnoTHB
	 U5oJzVlDz2gng==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 2/7] btrfs: fix error path in cow_one_range() that leads to inode block reserve leak
Date: Sun,  6 Dec 2026 20:28:57 +0000
Message-ID: <f9742728a19f4f02abeb9e9ed6fe1dae5ff6f1df.1796588594.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796588594.git.fdmanana@suse.com>
References: <cover.1796588594.git.fdmanana@suse.com>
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

The error path in cow_one_range(), calls btrfs_cleanup_ordered_extents()
and then extent_clear_unlock_delalloc().

This can lead to a race that results in leaking space in the inode's block
reserve:

          CPU 1                                             CPU 2
          -----                                             -----
   [EXTENT_DELALLOC set on [file_offset, cur_end],
    inode->outstanding_extents == 1,
    inode->csum_bytes == cur_len,
    inode->block_rsv.size ==
      inode->block_rsv.reserved > 0]

  cow_one_range()
    btrfs_alloc_ordered_extent()
      btrfs_mod_outstanding_extents(+1)
        -> outstanding_extents: 1 -> 2

    btrfs_reloc_clone_csums(ordered)
      -> fails (e.g. -EIO)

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
                                                   btrfs_delalloc_release_metadata(cur_len, true)
                                                     -> csum_bytes: cur_len -> 0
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
      (with EXTENT_LOCKED | EXTENT_DELALLOC,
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
      WARN_ON(inode->block_rsv.size)      <-- FIRES!

This is similar to the issue fixed in nocow_one_range(), fixed by the patch
"btrfs: fix error path in nocow_one_range() that leads to inode block
reserve leak", for which there was a syzbot report.

In order to fix this, call btrfs_finish_ordered_extent() against the
ordered extent we created after calling extent_clear_unlock_delalloc().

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

So we have to call btrfs_finish_ordered_extent() after we call
extent_clear_unlock_delalloc(). This is actually the same order as when
there are no errors when we run delalloc: we create the ordered extent,
clear the delalloc range, submit bio(s) for the range and then when the
ordered extent completes btrfs_delalloc_release_metadata() is called.

Fixes: c28214bde6da ("btrfs: refactor the main loop of cow_file_range()")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/inode.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index c87f5a2a6b7b..a374a11e5caf 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -1260,7 +1260,6 @@ static int cow_one_range(struct btrfs_inode *inode, struct folio *locked_folio,
 			btrfs_drop_extent_map_range(inode, file_offset,
 						    cur_end, false);
 	}
-	btrfs_put_ordered_extent(ordered);
 	btrfs_dec_block_group_reservations(fs_info, ins->objectid);
 	/*
 	 * Error handling for btrfs_reloc_clone_csums().
@@ -1269,13 +1268,23 @@ static int cow_one_range(struct btrfs_inode *inode, struct folio *locked_folio,
 	 * The accounting will be done by ordered extents.
 	 */
 	if (unlikely(ret < 0)) {
-		btrfs_cleanup_ordered_extents(inode, file_offset, cur_len);
+		/*
+		 * Clear EXTENT_DELALLOC (decrementing outstanding_extents) and
+		 * finish folio dirty/writeback state before marking the ordered
+		 * extent finished. Otherwise btrfs_finish_one_ordered() (which
+		 * skips extent locking on BTRFS_ORDERED_IOERR) can run
+		 * btrfs_remove_ordered_extent() while outstanding_extents still
+		 * accounts for EXTENT_DELALLOC, leaving a retained metadata
+		 * reservation in inode->block_rsv that is never released.
+		 */
 		extent_clear_unlock_delalloc(inode, file_offset, cur_end, locked_folio, cached,
 					     EXTENT_LOCKED | EXTENT_DELALLOC,
 					     PAGE_UNLOCK | PAGE_START_WRITEBACK |
 					     PAGE_END_WRITEBACK);
+		btrfs_finish_ordered_extent(ordered, file_offset, cur_len, false);
 		mapping_set_error(inode->vfs_inode.i_mapping, -EIO);
 	}
+	btrfs_put_ordered_extent(ordered);
 	*ret_alloc_size = cur_len;
 	return ret;
 
-- 
2.53.0

