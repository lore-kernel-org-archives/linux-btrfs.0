Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276501;
	b=2r5xMSWAvt+IPpfznvRu6Mw39dlNRAZo0r5+Oi3eSkdAmeDfq+i8Duv9q7lAbdUMSe3I
	 kS9OOb738n+u8dQl3Pm+O1tfqftPKJ9CankrmOZLfccm6L5ABse0E2yvKw3nY+MzRmJwP
	 4PExnNQZqEqlRPBV0c7TYtveCgWzU+AI7XUBVJiFYIEXV+DvwH2lJT/rfsayEvReiOL4A
	 9RMX6h0b2GeyZBXzadk5kx5gQZEgsW7nWwLbCDUiuodhElDuDtANulDfYy7BcGbcB7eZ5
	 +wyIswIHga/tOknB7Me4pmd9TCz0yeUxMj3MKvvcYzewz/3QzsU6hFH4TXGyIRjctYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276501;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7kYxH0EFO2CPqZbuRpXx3NIJOYPU6X5pR8eqJQWc0/4=;
	b=cGcrxyXhn4yxRfaLiPvIeBf1swM+QLosz2PrW3DhY0FwQzeVmdsThy8qFbg8erwTK+zA
	 px9AigwTgQUAM0IwzLNbhFYx2IOIVsxvWU1JDy1gRscSDDi5MGH3/qr+8200CvtHNaeXG
	 U0Mv2jG8IdWl8uW1wRK9WQG39wD+aaI0NdQaDpb/2UyVZU/wo29oDqrSUl4l9XI+kmWMS
	 j7OHuEMaN9yxW9aqgPi6pg7Ne0ee/wMFVddhbs2Q/0Zw9kxaxVflw2RTFFrMpc/VI2XaQ
	 v6minQgUpSIMX44jcH9a9cyaAFh6XoMmouicjXoBKxgiuBiRbji205H01vOlCPBU7Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRzAMfqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66650606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 19:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRzAMfqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 727D91F00936
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 19:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276500;
	bh=7kYxH0EFO2CPqZbuRpXx3NIJOYPU6X5pR8eqJQWc0/4=;
	h=From:To:Subject:Date;
	b=ZRzAMfqxvcdQ6kFfrGi5fmC+X4ZiOI8bhPvTaQsL2FwLxq0OF7TZSniIIikDNoIRm
	 jUAvgXyOEx31mVTUM9mdPBNoA32RaTQwaU3i1HnwKiwaBp1p3K+gRBUa+Rl/To32vP
	 1+OO37QvsQ5dYJ8t2PaSHach70mplXIwFJSSlPtGho6VfgqPS296GtlFY0mNEd7YKB
	 yjEkbyt9mecjXnnQvvcwKcGjb6BfM/xwSBur5xPi4aw3lUimLuy1Pqad/KeLUwlJYV
	 h8JtwuWPghTx4n8211UpzcZlG6r6ClieEECMdyGgpsKbUAy45Lbegm/mNj+bzJUO3x
	 icmFeFQrtW++A==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: clear eb writeback flag before writeback tag in the buffer_tree
Date: Mon, 14 Dec 2026 19:28:15 +0000
Message-ID: <f72d442b1dbd12dbeed6ec51873b1fbe6b77e201.1797276428.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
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

We have the following race:

  Task A (fs_info->endio_meta_workers)       Task B (close_ctree)
  ---------------------------                --------------------
  end_bbio_meta_write()
    for each folio in eb:
      btrfs_meta_folio_clear_writeback()
    buffer_tree_clear_mark(eb,
      PAGECACHE_TAG_WRITEBACK)
                                             btrfs_commit_super()
                                               btrfs_commit_transaction()
                                                 btrfs_btree_wait_writeback_range()
                                                   -> PAGECACHE_TAG_WRITEBACK is
                                                      clear, misses eb
                                             invalidate_and_check_btree_folios()
                                               invalidate_inode_pages2()
                                                 folio_wait_writeback() -> no-op
                                                 try_release_extent_buffer()
                                                   -> EXTENT_BUFFER_WRITEBACK is
                                                      still set, returns 0 (-EBUSY)
                                               xa_for_each(&fs_info->buffer_tree)
                                                 -> extent_buffer_under_io(eb) is
                                                    true -> btrfs_warn() and
                                                    WARN_ON_ONCE()
    clear_and_wake_up_bit(
      EXTENT_BUFFER_WRITEBACK, &eb->bflags)

Fix this by chaning end_bbio_meta_write() to clear EXTENT_BUFFER_WRITEBACK
from the eb right before clearing PAGECACHE_TAG_WRITEBACK from buffer_tree
and do both operations while holding the fs_info->buffer_tree lock.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261213062324.3679300-1-cucdylandeng@gmail.com/
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/extent_io.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 47b7d80b880e..143343abef80 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -2389,6 +2389,9 @@ static struct extent_buffer *find_extent_buffer_nolock(
 static void end_bbio_meta_write(struct btrfs_bio *bbio)
 {
 	struct extent_buffer *eb = bbio->private;
+	struct btrfs_fs_info *fs_info = eb->fs_info;
+	XA_STATE(xas, &fs_info->buffer_tree, eb->start >> fs_info->nodesize_bits);
+	unsigned long flags;
 
 	if (bbio->bio.bi_status != BLK_STS_OK)
 		set_btree_ioerr(eb);
@@ -2401,8 +2404,27 @@ static void end_bbio_meta_write(struct btrfs_bio *bbio)
 	for (int i = 0; i < num_extent_folios(eb); i++)
 		btrfs_meta_folio_clear_writeback(eb->folios[i], eb);
 
-	buffer_tree_clear_mark(eb, PAGECACHE_TAG_WRITEBACK);
+	/*
+	 * Clear EXTENT_BUFFER_WRITEBACK before PAGECACHE_TAG_WRITEBACK while
+	 * holding the buffer_tree lock:
+	 *
+	 * 1) btrfs_btree_wait_writeback_range() scans buffer_tree by
+	 *    PAGECACHE_TAG_WRITEBACK under RCU. Clearing the flag (with the
+	 *    barrier in clear_and_wake_up_bit()) before clearing the xarray
+	 *    mark ensures a waiter that misses @eb in buffer_tree always sees
+	 *    EXTENT_BUFFER_WRITEBACK already cleared.
+	 *
+	 * 2) Holding the xarray lock prevents release_extent_buffer() from
+	 *    erasing and freeing @eb and prevents lock_extent_buffer_for_io()
+	 *    from setting PAGECACHE_TAG_WRITEBACK for a new writeback before we
+	 *    clear the old mark.
+	 */
+	xas_lock_irqsave(&xas, flags);
+	xas_load(&xas);
 	clear_and_wake_up_bit(EXTENT_BUFFER_WRITEBACK, &eb->bflags);
+	xas_clear_mark(&xas, PAGECACHE_TAG_WRITEBACK);
+	xas_unlock_irqrestore(&xas, flags);
+
 	bio_put(&bbio->bio);
 }
 
-- 
2.53.0

