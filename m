Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185150;
	b=X9ad0vF9xd9WRZkLUFafJgX8kZcghvlN1OgTjXhUYu8rx7OBS8ob16v6GMnSaRwgGvQK
	 MSa3C9knK+Sq+/Hj4Vbpr79cjW8QXOTX6vpZ5BOa1f97EDLVP669CJN54Lz9BTILthRyF
	 8X165mb513YNDOlP9SAkX5qq2zVy/NfqvGo5CZtsQ63DxLia9zWLT4X2KJP8OOmiRT1Ce
	 97BfCqYUwkpPf1Isc6E4GFzTZhINsA/wzN9mPU7bohHj/ASiJR+vK9KF6379M6u7jnvMk
	 wT5OzWbXZ77XPnEHel2XjU1IVdsY3AD1NWIdWPhDYW+yYvhsUl+o7TWvoHEuGnwQ5Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185150;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=QyuUmqeTXgeJ96NWLq3WLtFF17Wf2lks/SUxfr7wFxg=;
	b=FigxEZaGTM9q7TgW4P7v494jIdBSAu1wnYGEwyGoLE2LGoiuBaZIBQ9Bk4+FZNRRcFri
	 n9CigHavFi0CQmsczFsyCki8WNG0mtPL1Co60Fx82n6K/R7Z477119S/nsqf23GghGpnk
	 cEsaRJu3+osEVDNN5gSgE94hqnwr66Lb7RUjAqUQ8MA1Zbh6TPWvrzn+0sDG7uKE13/kM
	 /CMkZAxDcdUQybnNxDPrqzwX9AU7R9pvMB8hhLcAkPU3MH9zdKmKV0j/an8CeZvsHKKHm
	 6RtXQS22Eyfv82iTPaYh1q+JjSo2G58zVCdMFuiMuGDfJA6fKySC8mQYWeyfzU0p/MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F339D606A31A;
	Wed,  2 Dec 2026 04:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F339D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jfPf22MmczKqGZ;
	Wed, 02 Dec 2026 05:19:06 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: dsterba@suse.com,
	linux-btrfs@vger.kernel.org
Cc: quwenruo.btrfs@gmx.com,
	clm@fb.com,
	mason@kernel.org,
	david@kernel.org,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	Brahmajit Das <bdas@suse.de>,
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
Subject: [PATCH v2] btrfs: re-attach folio private when a released folio gets dirtied
Date: Wed,  2 Dec 2026 09:48:53 +0530
Message-ID: <20261202041853.4184717-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jfPf22MmczKqGZ

From: Brahmajit Das <bdas@suse.de>

syzbot reported an assertion failure in wait_subpage_spinlock():

  assertion failed: folio_test_private(folio) && folio_get_private(folio),
  in fs/btrfs/inode.c:7616
  kernel BUG at fs/btrfs/inode.c:7616!
  Call Trace:
   btrfs_invalidate_folio+0x26e/0xc50
   extent_writepage fs/btrfs/extent_io.c:2058 [inline]
   extent_write_cache_pages fs/btrfs/extent_io.c:2843 [inline]
   btrfs_writepages+0x129f/0x28c0
   do_writepages+0x338/0x560
   filemap_fdatawrite_range+0x1ef/0x2f0
   btrfs_start_ordered_extent_nowriteback+0x305/0x6e0
   btrfs_page_mkwrite+0x856/0x1a40
   ...
   __gup_longterm_locked+0x1032/0x15c0
   ...
   blkdev_direct_IO+0x121d/0x17b0
   aio_read+0x33a/0x4d0

The program does an O_DIRECT read into a MAP_SHARED mapping of a btrfs
file, while the same file is being truncated.

A dirty folio of a btrfs data inode is expected to have folio::private,
but a folio can lose it while it stays in the page cache and is pinned
by an in-flight O_DIRECT read, e.g.:

  truncate_inode_partial_folio()
    folio_invalidate(folio, offset, length)
      btrfs_invalidate_folio()
        btrfs_release_folio()          /* folio is clean */
          __btrfs_release_folio()
            clear_folio_extent_mapped()
    folio_split_or_unmap()
      folio_split()                    /* fails, the folio is pinned */

or from any failed large folio split, as __folio_freeze_split_file()
calls filemap_release_folio() before folio_ref_freeze().

When the read completes, the folio is re-dirtied without notifying the
fs:

  bio_release_pages()
    folio_mark_dirty()
      btrfs_data_dirty_folio()
        filemap_dirty_folio()

If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
touch any btrfs state, and the next writeback calls folio_invalidate()
on a folio without private, triggering the above ASSERT() in the
bs < folio size case.  If the folio straddles EOF,
btrfs_folio_set_fixup_dirty() dereferences the NULL folio private
instead.

Fix it by re-attaching the folio private in btrfs_data_dirty_folio()
if it is missing.  ->dirty_folio() may not block, so use GFP_NOWAIT.
The new folio state has empty bitmaps while the folio, which was only
released and not invalidated, may still be uptodate, so sync the
uptodate bitmap with the folio flag.

If the allocation fails, skip marking the blocks for fixup rather than
dereferencing a NULL private, and attach the private in the beyond-EOF
branch of extent_writepage(), which can sleep, before calling
folio_invalidate().

Note: syzbot has no reproducer for this issue.  The fix was only build
tested, the race has not been reproduced locally.

This patch was written with the help of an AI coding assistant (Claude),
from the syzbot report, console log and review feedback.

Reported-by: syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d6f123d4060990f0f3ff
Fixes: 0680cbbf39ca ("btrfs: trigger cow fixup via dirty_folio()")
Signed-off-by: Brahmajit Das <bdas@suse.de>

---

Notes:
    v2:
    - Re-attach the folio private in btrfs_data_dirty_folio() instead of
      skipping folio_invalidate() for folios without private (Qu)
    - Attach private only inside the beyond-EOF branch of extent_writepage(),
      leaving the unexpected dirty folio check alone (Qu)
    - Sync the uptodate bitmap of the new folio state with the folio flag
    - Explain where the folio private is dropped in the changelog
    - Cc GUP maintainers for the GUP part of the reasoning (Qu)
    - v1: https://lore.kernel.org/linux-btrfs/20261130182637.468143-1-listout@listout.xyz/
    
    Open: if the GFP_NOWAIT allocation fails for a folio inside EOF, the
    blocks are not marked for fixup and writeback hits the existing "marked
    dirty without notifying the fs" error path.
---

 fs/btrfs/extent_io.c | 24 +++++++++++++++++++++---
 fs/btrfs/extent_io.h |  1 +
 fs/btrfs/inode.c     | 22 +++++++++++++++++++++-
 fs/btrfs/subpage.c   |  5 +++--
 fs/btrfs/subpage.h   |  3 ++-
 5 files changed, 48 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index b2739838c646..9d54dbd01591 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -923,11 +923,12 @@ static int attach_extent_buffer_folio(struct extent_buffer *eb,
 		folio_attach_private(folio, prealloc);
 	else
 		/* Do new allocation to attach subpage */
-		ret = btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_METADATA);
+		ret = btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_METADATA,
+					       GFP_NOFS);
 	return ret;
 }
 
-int set_folio_extent_mapped(struct folio *folio)
+int set_folio_extent_mapped_gfp(struct folio *folio, gfp_t gfp)
 {
 	struct btrfs_fs_info *fs_info;
 
@@ -939,12 +940,18 @@ int set_folio_extent_mapped(struct folio *folio)
 	fs_info = folio_to_fs_info(folio);
 
 	if (btrfs_is_subpage(fs_info, folio))
-		return btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_DATA);
+		return btrfs_attach_folio_state(fs_info, folio,
+						BTRFS_SUBPAGE_DATA, gfp);
 
 	folio_attach_private(folio, (void *)EXTENT_FOLIO_PRIVATE);
 	return 0;
 }
 
+int set_folio_extent_mapped(struct folio *folio)
+{
+	return set_folio_extent_mapped_gfp(folio, GFP_NOFS);
+}
+
 void clear_folio_extent_mapped(struct folio *folio)
 {
 	struct btrfs_fs_info *fs_info;
@@ -2046,6 +2053,17 @@ static int extent_writepage(struct folio *folio, struct btrfs_bio_ctrl *bio_ctrl
 	pg_offset = offset_in_folio(folio, i_size);
 	if (folio->index > end_index ||
 	   (folio->index == end_index && !pg_offset)) {
+		/*
+		 * btrfs_invalidate_folio() requires folio::private for the
+		 * bs < folio size case.  A folio can still get here without
+		 * it, if btrfs_data_dirty_folio() failed its GFP_NOWAIT
+		 * allocation.  We can sleep here, so attach it now.
+		 */
+		ret = set_folio_extent_mapped(folio);
+		if (unlikely(ret < 0)) {
+			folio_unlock(folio);
+			return ret;
+		}
 		folio_invalidate(folio, 0, folio_size(folio));
 		folio_unlock(folio);
 		return 0;
diff --git a/fs/btrfs/extent_io.h b/fs/btrfs/extent_io.h
index c55b37cb24b7..1da7606efaad 100644
--- a/fs/btrfs/extent_io.h
+++ b/fs/btrfs/extent_io.h
@@ -285,6 +285,7 @@ int btrfs_writepages(struct address_space *mapping, struct writeback_control *wb
 int btree_writepages(struct address_space *mapping, struct writeback_control *wbc);
 void btrfs_btree_wait_writeback_range(struct btrfs_fs_info *fs_info, u64 start, u64 end);
 void btrfs_readahead(struct readahead_control *rac);
+int set_folio_extent_mapped_gfp(struct folio *folio, gfp_t gfp);
 int set_folio_extent_mapped(struct folio *folio);
 void clear_folio_extent_mapped(struct folio *folio);
 
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 95c9530554d0..f30f334a099e 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -10739,7 +10739,27 @@ static bool btrfs_data_dirty_folio(struct address_space *mapping,
 				    round_up(i_size_read(&inode->vfs_inode),
 					     fs_info->sectorsize));
 
-	if (range_end > page_start)
+	/*
+	 * The folio may have lost its private while it stayed in the page
+	 * cache, e.g. btrfs_release_folio() from a partial invalidation or
+	 * from a failed large folio split, while it was pinned by GUP.  When
+	 * the pin is released, the folio is dirtied through here, so
+	 * re-attach the private, as every dirty folio is expected to have it.
+	 *
+	 * We may not block here, thus GFP_NOWAIT.  If that fails, writeback
+	 * attaches it later for folios beyond EOF.
+	 *
+	 * The new folio state has empty bitmaps.  The folio has not been
+	 * invalidated, only released, thus can still be uptodate, so sync
+	 * the uptodate bitmap with the folio flag.
+	 */
+	if (unlikely(!folio_test_private(folio)) &&
+	    set_folio_extent_mapped_gfp(folio, GFP_NOWAIT | __GFP_NOWARN) == 0 &&
+	    folio_test_uptodate(folio))
+		btrfs_folio_set_uptodate(fs_info, folio, page_start,
+					 folio_size(folio));
+
+	if (range_end > page_start && folio_test_private(folio))
 		btrfs_folio_set_fixup_dirty(fs_info, folio, page_start,
 					    range_end - page_start);
 	return filemap_dirty_folio(mapping, folio);
diff --git a/fs/btrfs/subpage.c b/fs/btrfs/subpage.c
index ebf18efe1ea3..c779bf4771b9 100644
--- a/fs/btrfs/subpage.c
+++ b/fs/btrfs/subpage.c
@@ -36,7 +36,8 @@
  */
 
 int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
-			     struct folio *folio, enum btrfs_folio_type type)
+			     struct folio *folio, enum btrfs_folio_type type,
+			     gfp_t gfp)
 {
 	struct btrfs_folio_state *bfs;
 
@@ -59,7 +60,7 @@ int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
 	if (type == BTRFS_SUBPAGE_DATA && !btrfs_is_subpage(fs_info, folio))
 		return 0;
 
-	bfs = btrfs_alloc_folio_state(fs_info, folio_size(folio), type, GFP_NOFS);
+	bfs = btrfs_alloc_folio_state(fs_info, folio_size(folio), type, gfp);
 	if (IS_ERR(bfs))
 		return PTR_ERR(bfs);
 
diff --git a/fs/btrfs/subpage.h b/fs/btrfs/subpage.h
index 9b106a73d682..83e758af4e4e 100644
--- a/fs/btrfs/subpage.h
+++ b/fs/btrfs/subpage.h
@@ -104,7 +104,8 @@ static inline bool btrfs_is_subpage(const struct btrfs_fs_info *fs_info,
 }
 
 int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
-			     struct folio *folio, enum btrfs_folio_type type);
+			     struct folio *folio, enum btrfs_folio_type type,
+			     gfp_t gfp);
 void btrfs_detach_folio_state(const struct btrfs_fs_info *fs_info, struct folio *folio,
 			      enum btrfs_folio_type type);
 
-- 
2.56.1

