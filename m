Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586218;
	b=mFewXFZXlFhdioLMYojMWCmZxJny8QTB0ztRzfv9SGdGnAeWA4fE1ynOFKcdOGe0jAeR
	 7tJVQf4T/BU5977nM/olQMtZ3jWfB4BtxE7FsWFjvFASs0cPSE8SFXPTxoo+kCuh5tr9W
	 iwt5kNRewY3C0uld8m7uhqn3QaiJ7scleYY7Ux+fCh+y62/tr/mlYCs0dODU4F/6/k4Hb
	 dMARJMJEyk6xQurLLSWOUGS3+5VBQFxZ8nKLB5mRnsOh8kpHTHsX1jC9BIi7G7X70kOG3
	 vK5gd3qHzFKgPlGtUWki8E3ES+vc+fmMfqibhb36O8tMl6voL8auwjMZ1qouxsazkhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586218;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lWyaR8BK/VRKuqlyl+AwPcDHUGfy82dRMTcwLjG9IiQ=;
	b=alskMxWA+fsvoiXQeMevsylUryj0Y/nNLeLT8Ucsqj8pGHB/RFWE5UhoJ3zy5dzFYuO6
	 bJd179J129Vj3+ZoLGX+YxwjLm6iTZU3wGcGnQD14zYTA1HKSGmDSK96CCdaXVkyp4f9R
	 RTJYiaNcU49c42gzCpJUQ97HMR0PNGpPCp9aUNulEkAowDMwwwF2VlZcVMRPpQC51uueu
	 PzdhxLFeX2CqM2n2AwWMjpUBaOdze0td8sEXso/nbcAWW/fC4r9jbsz7594c9UQHr2r7L
	 yzNIXpsLTyKNUtaLo+CJVq9a0FtoZg9qiNzDuCPYleThfBlK+F7h/QMks/nT/MpFRUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8ZSLrFp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E58D606A32F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8ZSLrFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652611F00A07
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586217;
	bh=lWyaR8BK/VRKuqlyl+AwPcDHUGfy82dRMTcwLjG9IiQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=G8ZSLrFp1QkPq+CrvSyS8rF1d83tKaIAuGHgZZpSOo8oAOCuqxAEjaqmlcww3byjD
	 T+6U8IQGzW14RPsmNUrsoMxK+f7M9uA76GVl7MiNYwIOzqWc+yp31XLJdQUgEzN8sr
	 +IsZQDrV423PZGtUfKx+Lg6nFI1SzzDpAZC8ydva/n8SbtFRT025WUH2fIrwKI4Bro
	 E8WRbvfRNNTjHzKSmOov84f3pAs3L2fpWGliT8eaqjNlQCEZm4IqOGj0d90wN06K1U
	 j8hpOPaQ/lcsenlIr36D2QPSgrkgDrLwQknK0IjhLqpoACsqd9hKveKRl/uHawlUH5
	 ZjjTkRhTEtd3Q==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 2/8] btrfs: fix error path in cow_one_range() that leads to inode block reserve leak
Date: Sun,  6 Dec 2026 19:43:25 +0000
Message-ID: <1f9d8d8ad8bdcb237c30888e166817da0c525f55.1796517648.git.fdmanana@suse.com>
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

Fixes: c28214bde6da ("btrfs: refactor the main loop of cow_file_range()")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/inode.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index e831f69d2bf7..8e52f9e6a8e2 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -1269,11 +1269,20 @@ static int cow_one_range(struct btrfs_inode *inode, struct folio *locked_folio,
 	 * The accounting will be done by ordered extents.
 	 */
 	if (unlikely(ret < 0)) {
-		btrfs_cleanup_ordered_extents(inode, file_offset, cur_len);
+		/*
+		 * Clear EXTENT_DELALLOC (decrementing outstanding_extents) and
+		 * finish folio dirty/writeback state before marking the ordered
+		 * extents finished. Otherwise btrfs_finish_one_ordered() (which
+		 * skips extent locking on BTRFS_ORDERED_IOERR) can run
+		 * btrfs_remove_ordered_extent() while outstanding_extents still
+		 * accounts for EXTENT_DELALLOC, leaving a retained metadata
+		 * reservation in inode->block_rsv that is never released.
+		 */
 		extent_clear_unlock_delalloc(inode, file_offset, cur_end, locked_folio, cached,
 					     EXTENT_LOCKED | EXTENT_DELALLOC,
 					     PAGE_UNLOCK | PAGE_START_WRITEBACK |
 					     PAGE_END_WRITEBACK);
+		btrfs_cleanup_ordered_extents(inode, file_offset, cur_len);
 		mapping_set_error(inode->vfs_inode.i_mapping, -EIO);
 	}
 	*ret_alloc_size = cur_len;
-- 
2.53.0

