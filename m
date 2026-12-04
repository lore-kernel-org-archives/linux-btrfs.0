Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425863;
	b=j8vpjXbqOyqgq92YXkd/DBUED/fMNaJOJwjpyi7gRrTule9YiLy1JRltppktrTmZJIeZ
	 pACP3cZDP6DR3DuPIdVieyOmOSKWq4vgtKYAF8OklWXEWZ7oTiKdE0D2xPuwDOrsfonUO
	 qekudTTmlSs785NQl7Xb5aO2godBiBaKracHAZsNXZCFIRJI2xlOz2VoTXPBkHGEfG5Zs
	 ufSfE2agBSlKJUglAH1JMqnYj45LUZUQ61S0v2SdjSkK3eCW8nMyTyT2S3Gej5Uh9SYxK
	 FG31bgRdS800C4cvG5rG1PryFoK85h6cpj8AltLvh43P2eAY7tpIYJGxvcg0nU5TjIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425863;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=JJzHHj410WgtbL/vVxDpYemn9mRlvQj9L6f1Me0eZUo=;
	b=kfSFKJFtLTwT0FZowbQHWQJkt+etI/vrToVTfNlJcrYJuBgzLbw6WtTdj5J0qdwS97Io
	 c/ze+61a1wAMWW0fCXG9B8EZBC2cjs7azXdpLf0N4T54LW6LIfl0eifWNz73i1f1aZuqn
	 vDmGMitp4jbsxcFII4uqpTweBWqococrdAiL1QUkDIUa7hx1WCBH08tb1EKFYjkHHHqMQ
	 NhF8MMamUgqniDCcapgJMzfBL/CL69xEnH/geItOyMkdIZVzjeIZ/HOh9roJLa32dtGUW
	 FQk7WDs8uNjIGbD2KJo/PmwpYochlqMJP95IskQXG3DAxoIL+Qj9YM8Zl4V0JQGc9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i05SUObI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E97606A322;
	Fri,  4 Dec 2026 23:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i05SUObI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DFDE1F0093B;
	Fri,  4 Dec 2026 23:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796425862;
	bh=JJzHHj410WgtbL/vVxDpYemn9mRlvQj9L6f1Me0eZUo=;
	h=From:Date:Subject:To:Cc;
	b=i05SUObI3Hjx42a+pj0eu1EXOyrhSUlfA7FT6yNp9IMOuxISuCQxrooet9/u4GUgz
	 4xgvQppejPAR5ut+tkodkY23hepGmyOiIDPjbvKCR9XV18xae+/akeNTnPIG4y0zDx
	 5+p4vUfZTd6Q+vjcJ3DZDLQlfahDQ80YVXsIdUM4j4OUG8mAyjnbQqaamDIQJqlTY9
	 GA/bMbz1CBC1IC91iv2CSCbT/FXM6SN9g3iWTx/ErdPT3tCdzvSFgJ9xGRX+kEpzCU
	 F5lX7Xe/9fWzvvuq9v+qHPBW48henZJmcC7lDFf2fd3Nm6cbjLikqhZ0D6Ur47PulN
	 wRkQ7eG0Kq4Fg==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Fri, 04 Dec 2026 23:10:52 +0000
Subject: [PATCH] btrfs: subpage: do not end writeback of blocks owned by
 async submission
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-btrfs-subpage-writeback-fix-v1-1-89e375d29668@kernel.org>
X-B4-Tracking: v=1; b=H4sIAHtIE2sC/yWMSw7CMAwFr1J5jaUmpaHiKohFEhwwSKWyw0eqe
 ndcupz3NDODkjApHJsZhN6s/BwN3K6BfIvjlZAvxuBbH5xv95iqFEV9pSna+RGulGJ+YOEvdqk
 LJbhDH+IAVpiEbP7XT+eNTbxTrmsSluUH5/C1nn8AAAA=
X-Change-ID: 20261204-btrfs-subpage-writeback-fix-3b36f61756a8
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, Qu Wenruo <wqu@suse.com>
Cc: kernel-team@meta.com, linux-btrfs@vger.kernel.org, 
 Boris Burkov <boris@bur.io>, Leo Martins <loemra.dev@gmail.com>, 
 stable@vger.kernel.org, "Harry Yoo (Meta)" <harry@kernel.org>
X-Mailer: b4 0.16.0

In the Meta fleet, we observed hung tasks on ARM64 hosts with 64k
pages, where a task waits forever for writeback (btrfs, 4k blocks,
compression enabled).

While it was observed on ARM64 systems, it also reproduces on x86
systems with large folios (which was introduced in v7.2) on btrfs:

  INFO: task repro:246 blocked in I/O wait for more than 30 seconds.
  Call Trace:
   folio_wait_bit+0xda/0x1e0
   folio_wait_writeback+0x34/0xa0
   truncate_inode_partial_folio+0xa2/0x3b0
   truncate_inode_pages_range+0x240/0x480
   truncate_pagecache+0x49/0x70
   btrfs_setattr+0xd1/0x330
   notify_change+0x380/0x570
   do_truncate+0xc9/0xf0
   do_ftruncate+0xa2/0x1a0

The task hangs because the folio has the PG_writeback flag set but
nothing clears it, ever.

This happens due to a race between 1) a truncation, 2) writeback of a
folio, and 3) the async compression worker writing back other blocks of
the same folio.

When extent_writepage_io() doesn't submit any block due to a truncation
(as every block subject to writeback is beyond i_size), it clears the
dirty tag of the folio without actual writeback:

	if (!submitted_io && !found_error) {
		btrfs_folio_set_writeback(fs_info, folio, start, len);
		btrfs_folio_clear_writeback(fs_info, folio, start, len);
	}

However, the task performing writeback on a folio can race with the
async compression worker writing back other blocks of the same folio,
when both find all of their blocks beyond i_size.

Task A (writeback)             Task B (compression worker)
----------------------------   ----------------------------------
extent_writepage()
 writepage_delalloc()
  blocks 6-10:
   run_delalloc_compressed() -->
                               compress_file_range()
                                blocks 6-10 >= i_size,
                                not compressed
  block 12:
   cow_file_range()
  submit_bitmap = 0x1000 (block 12)
 extent_writepage_io(0, 64K)
  block 12 >= i_size,
  submitted_io == false
                               submit_compressed_extents()
                                submit_uncompressed_range()
                                 extent_write_locked_range()
                                  extent_writepage_io(24K, 20K)
                                   submit_bitmap = 0x7c0 (blocks 6-10)
                                   all blocks >= i_size,
                                   submitted_io == false
  btrfs_folio_set_writeback(0, 64K)
    wb bitmap 0x0000 -> 0xffff
    folio writeback flag set
                                   btrfs_folio_set_writeback(24K, 20K)
                                     wb bitmap stays 0xffff
  btrfs_folio_clear_writeback(0, 64K)
    wb bitmap 0xffff -> 0x0000
    folio_end_writeback()
                                   btrfs_folio_clear_writeback(24K, 20K)
                                     wb bitmap already 0x0000
                                     folio_end_writeback() again (!)
                                     ^ PG_writeback is set and never
                                       cleared.

With CONFIG_BTRFS_ASSERT=y, an assertion failure shows up:

  assertion failed: folio_test_writeback(folio), in fs/btrfs/subpage.c:494
  kernel BUG at fs/btrfs/subpage.c:494!
  RIP: 0010:btrfs_subpage_clear_writeback.cold+0x20/0x22
  Call Trace:
   extent_writepage_io+0x45d/0x480
   extent_write_locked_range+0x1db/0x380
   run_delalloc_cow.constprop.0+0x6c/0xd0
   submit_uncompressed_range+0x82/0x110
   submit_compressed_extents+0x309/0x500
   btrfs_work_helper+0x138/0x370

This supports that the folio's PG_writeback flag has already been
cleared when the async compression worker clears writeback on its
blocks, which matches the scenario above.

This has become a real problem with commit 1d2fbb7f1f9e ("btrfs: allow
compression even if the range is not page aligned") in v6.13 (and under
CONFIG_BTRFS_EXPERIMENTAL until v6.16) as it allows compression for
non-page-aligned ranges when the block size is smaller than the folio
size. Before the commit, all blocks of a folio were written either by
extent_writepage() or by the compression worker, and no folio had blocks
owned by different contexts.

It has become easier to trigger with commit 59615e2c1f63 ("btrfs:
reject single block sized compression early") in v7.0 as it made a
single block delalloc range inside a compressed inode take the
synchronous path while the rest of the folio still goes through
compression.

To fix this, set and clear writeback only for the blocks in
bio_ctrl->submit_bitmap. Blocks owned by an asynchronous submission keep
their writeback bits and the folio writeback ends exactly once when
the last owner clears its bits.

Fixes: 1d2fbb7f1f9e ("btrfs: allow compression even if the range is not page aligned")
CC: stable@vger.kernel.org
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
 fs/btrfs/extent_io.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index d92dee95b290..3c1e8ec1e2fc 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -1993,15 +1993,27 @@ static noinline_for_stack int extent_writepage_io(struct btrfs_inode *inode,
 	 * cleared but PAGECACHE_TAG_DIRTY is not cleared (only cleared
 	 * by folio_start_writeback() if the folio is not dirty).
 	 *
-	 * Here we set writeback and clear for the range. If the full folio
-	 * is no longer dirty then we clear the PAGECACHE_TAG_DIRTY tag.
+	 * Here we set and clear writeback for the blocks in submit_bitmap,
+	 * which clears PAGECACHE_TAG_DIRTY if the folio is no longer dirty.
+	 * Do not touch other blocks in the range as they may be owned by
+	 * a different context, e.g. an async compression worker.
 	 *
 	 * If we hit any error, the corresponding sector will have its dirty
 	 * flag cleared and writeback finished, thus no need to handle the error case.
 	 */
 	if (!submitted_io && !found_error) {
-		btrfs_folio_set_writeback(fs_info, folio, start, len);
-		btrfs_folio_clear_writeback(fs_info, folio, start, len);
+		unsigned int start_bit;
+		unsigned int end_bit;
+
+		for_each_set_bitrange(start_bit, end_bit, bio_ctrl->submit_bitmap,
+				      blocks_per_folio) {
+			const u64 block_start = folio_start +
+				(start_bit << fs_info->sectorsize_bits);
+			const u32 block_len = (end_bit - start_bit) << fs_info->sectorsize_bits;
+
+			btrfs_folio_set_writeback(fs_info, folio, block_start, block_len);
+			btrfs_folio_clear_writeback(fs_info, folio, block_start, block_len);
+		}
 	}
 	return found_error;
 }

---
base-commit: d7a35bfad47f033380f6f6d42d186adc1d9fe406
change-id: 20261204-btrfs-subpage-writeback-fix-3b36f61756a8

Best regards,
--  
Cheers,
Harry / Hyeonggon

