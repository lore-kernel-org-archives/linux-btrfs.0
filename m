Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797888112;
	b=JBk1QZIKXKFMDybUEmJkaPxzt6scosJNIb8/a25E/RQHCmB425BXlBdtDo0dquIDWMXR
	 WAG/9puqMB6HGN5E3gSazYCDIT/w/TLPYTRvEMkmAARnJoHlQXCbgPs5+UHd4WDDe+ePG
	 jv8v76Ow30X5/hcDRJHq8KaeKRnM3GKfSYmTsS5V+/hWOM3FDZeHbjH+bjSZLzEQpDi+h
	 NgPJHPMn73lBX75Af4m0/3uxPwymOQXtZBo9y4HuPY2E1BLsbRc47Y9tgABeDW9GfnKbT
	 7Cw7NQmYGR9QVqVeofDOxFev73AmDqaOOKzug6NXPPrMOHjCfdjz50YUpb1L1yAjilQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888112;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QUYD9f/1pXe2SgNzlVOYWmpCuVivjnRN8QPJJG93JbM=;
	b=UUL7NQ8Qk8FLf/wkdG0o/EEgD6uFtwKBEWpJ0oZAqrLj1ETjeA3UR8vqQcE6u/2/gJiT
	 nBKuLB+PtxCUTU+hyvrCdZSfemwpgZ3obC+RGVIk8XzIlZnf+CW7OPpqpQW1BnMRCjXQO
	 bsuNx3kKBdqQt7tRSv1n6ougm5tALh6Pg3RZOJMnjSpdeAy3fiLFJBnQVRJQxYBDDA0YF
	 JsmJcmU7HrZ8m4AOsJri6jxuIWHtxSKVt+tWQTb2U/PMA8Zhs9blQnwzzh1PPENb2FebV
	 y7RB4qdbg5yD6gW0i4f2TvlfjvszPr3YJnWsanTovdKjyV1UOUYxDzrGCb+QtSlQGKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgduF7Wj;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF020606A680
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 21:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgduF7Wj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797888112;
	b=A3UP61WMdkRb6BSdGCo/O5RGj+wBNQL43/xYtCtrZ85KQkpvIiFE2NcuMZW9C857kiMJ
	 7WI2FVcAtkiH2QEmDeRG1FwRJoNy5jbZ4BPvMfrc5vWIUcqA2UH7bWJyE9OsZr0lbVcOU
	 E3WSp8xIlEQbhjEZ7eYeEWk6Lezuu7fdcpEyZA9nMil0RkcB1IywzhdBTOju10R+zvrTu
	 jT9wWpgeJ7PtY4YCEysDxVhn6ZtaTi0H/br6CLd3K+y5TiBhUDtGjbtQeR62KAMzHwsEP
	 RQJBwGKYE4ZJf+0Xc2XCOO1Qjljynoyt0FyYa6Ylf2XzThEP4FJcHuA7fuoWV7LHOuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797888112;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QUYD9f/1pXe2SgNzlVOYWmpCuVivjnRN8QPJJG93JbM=;
	b=iAVUNFcvumQwL7AjZ36wL8nMM6dU9l5PJPfXSAHmaeuu5l9r879jAC6ICvYYg9qVr8Vx
	 KNWaop9U+kbHUwI3hhvTnMXfPreL/tXmKrF+PRHBP/ylor8Yi4AlHZuh4TQfiE4i0EeTT
	 MPPiBKHzsX+3hXvU3sEs9ktI6rsATpYg7uBIQeoCwJaHoWEin8pTZKdJ42KT+fPDjhUp2
	 n4/rDp6DEmupbyZV12gkKh2BKQT/17wjGDxtbaACOfqvUmF70FE8VTF8ZPPtKeUgp8loh
	 4OVf0k2f7um5QdnxDCdRSBAtHtfIsMb51sCUjVapAHJ/NEvFCXnA6wI3wTQ0AjaCbQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C87A11F000D9;
	Mon, 21 Dec 2026 21:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888112;
	bh=QUYD9f/1pXe2SgNzlVOYWmpCuVivjnRN8QPJJG93JbM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YgduF7WjgG3ik/DlX6piw8An8b+NUo2cny36HTmpWiqyy+4JvTix9V7ELVwe1a41Z
	 3+WRRKHb6K2Ndd+FvRLPW/k6vF5+81SLfD6D+tWrB/tbSavEGxAPeoS502GgOB3lf+
	 beJgVuErok7hMFVKN+bv0lHPSa+PHDAE/cpZmm0Ju6/AUbvgIWO1LCHd1rDKRdp80r
	 VN/wBelVXa89UvD5JN3YnM1sVCeKsr7OJ8mAiDF+AlGxtROyPAxhdQcMF/ZCczr8q5
	 jLdccftRossn2MZLw9jsjJnoMlHovnBl58Qktk2pcORYo2smOKwehuMDwikXcEDnuq
	 GcfXHBv1D9zFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D56F5647E;
	Mon, 21 Dec 2026 21:21:51 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 22:21:44 +0100
Subject: [PATCH v2 4/4] btrfs: defrag: check ordered extents once for ready
 folios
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
Message-Id: <20261221-perf-btrfs-defrag-series-v2-4-af971d47c46c@gmail.com>
References: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
In-Reply-To: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797888109; l=5662;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=Pj48VUCrXA+a30uVUjBwjIKbC8r/hXY8fJT7RpG8Oxo=;
 b=aeUbxFSapQFp/V9arlUz1AlIhjwzQtu+R21n4zXGtC1ocGgKJKQ/uuV3uVsxXSfx1ewhpcXOR
 Vt0SIFmIEwuB9jtXziB6EAVp0IjVcjj0/yov1qiv67wBO1gf/166dYh
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

When preparing a range for defrag, we lock and unlock the extent
for each folio to check for ordered extents. We then take the
extent lock again for the entire range to recheck the targets.

Larger folios reduce the number of checks, but requesting a larger
allocation in defrag_prepare_one_folio() would not change the size
of folios already in the page cache.

Try to lock the existing folios without waiting. If they are all
mapped, uptodate and not under writeback, use the range lock for
both the ordered extent check and target revalidation. Cover the
full span of the folios even for a partial target.

If a folio is missing or busy, or the ordered range cannot be
locked, drop all folio locks and references before trying the
original path. Waiting for an ordered extent may require writeback
of those folios. Defer folio_mark_accessed() until the whole batch
succeeds so a failed attempt does not mark folios accessed twice.

I traced btrfs_lookup_ordered_range() during defrag with forced
zstd compression on a cached 4 MiB file. With 4 KiB sectors and
CONFIG_BTRFS_EXPERIMENTAL=y, I measured these call counts.

  Folio size     Before    After
      4 KiB        1024       16
     16 KiB         256       16
     64 KiB          64       16
    256 KiB          16       16
      2 MiB          16       16

Defrag prepares each 256 KiB cluster separately. A folio spanning
several clusters is checked again for each cluster, so there is no
reduction when one folio already covers the entire target.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/btrfs/defrag.c | 68 +++++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 61 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index 40a20dea7e3394..ecaafa98fc94fc 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/sched.h>
+#include <linux/swap.h>
 #include "ctree.h"
 #include "disk-io.h"
 #include "transaction.h"
@@ -1142,6 +1143,58 @@ static void defrag_one_locked_target(struct btrfs_inode *inode,
 	}
 }
 
+static void defrag_release_folios(struct folio **folios, unsigned int nr)
+{
+	for (unsigned int i = 0; i < nr && folios[i]; i++) {
+		folio_unlock(folios[i]);
+		folio_put(folios[i]);
+		folios[i] = NULL;
+	}
+}
+
+/*
+ * If all folios are ready, check for ordered extents once under the
+ * range lock that we need for the final target scan anyway. Return the
+ * exclusive end of the locked folios, or zero to retry one folio at a time.
+ */
+static u64 defrag_try_lock_folios(struct btrfs_inode *inode, u64 start, u32 len,
+				  struct folio **folios, unsigned int nr_pages,
+				  struct extent_state **cached_state)
+{
+	struct address_space *mapping = inode->vfs_inode.i_mapping;
+	unsigned int nr = 0;
+	u64 cur = start;
+
+	while (cur < start + len) {
+		struct folio *folio;
+
+		if (nr == nr_pages)
+			goto fallback;
+		folio = __filemap_get_folio(mapping, cur >> PAGE_SHIFT,
+					    FGP_LOCK | FGP_NOWAIT, 0);
+		if (IS_ERR(folio))
+			goto fallback;
+		folios[nr++] = folio;
+		if (!folio_test_private(folio) || !folio_test_uptodate(folio) ||
+		    folio_test_writeback(folio))
+			goto fallback;
+		cur = folio_next_pos(folio);
+	}
+
+	if (!btrfs_try_lock_ordered_range(inode, folio_pos(folios[0]), cur - 1,
+					  cached_state))
+		goto fallback;
+
+	for (unsigned int i = 0; i < nr; i++)
+		folio_mark_accessed(folios[i]);
+	return cur;
+
+fallback:
+	/* Waiting for an ordered extent may require writeback of these folios. */
+	defrag_release_folios(folios, nr);
+	return 0;
+}
+
 static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 			    u32 extent_thresh, u64 newer_than, bool do_compress,
 			    u64 *last_scanned_ret)
@@ -1152,7 +1205,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 	LIST_HEAD(target_list);
 	struct folio AUTO_KFREE(*folios);
 	const u32 sectorsize = inode->root->fs_info->sectorsize;
-	u64 cur = start;
+	u64 cur;
 	const unsigned int nr_pages = ((start + len - 1) >> PAGE_SHIFT) -
 				      (start >> PAGE_SHIFT) + 1;
 	struct extent_changeset *data_reserved = NULL;
@@ -1180,7 +1233,12 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 	if (ret < 0)
 		return ret;
 
+	cur = defrag_try_lock_folios(inode, start, len, folios, nr_pages, &cached_state);
+	if (cur)
+		goto locked;
+
 	/* Prepare all pages */
+	cur = start;
 	for (int i = 0; cur < start + len && i < nr_pages; i++) {
 		folios[i] = defrag_prepare_one_folio(inode, cur >> PAGE_SHIFT);
 		if (IS_ERR(folios[i])) {
@@ -1200,6 +1258,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 	ASSERT(folios[0]);
 	/* Lock the pages range */
 	btrfs_lock_extent(&inode->io_tree, folio_pos(folios[0]), cur - 1, &cached_state);
+locked:
 	/*
 	 * Now we have a consistent view about the extent map, re-check
 	 * which range really needs to be defragged.
@@ -1224,12 +1283,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 unlock_extent:
 	btrfs_unlock_extent(&inode->io_tree, folio_pos(folios[0]), cur - 1, &cached_state);
 free_folios:
-	for (int i = 0; i < nr_pages; i++) {
-		if (!folios[i])
-			break;
-		folio_unlock(folios[i]);
-		folio_put(folios[i]);
-	}
+	defrag_release_folios(folios, nr_pages);
 	btrfs_delalloc_release_extents(inode, len);
 	if (last_defrag_end < start + len)
 		btrfs_delalloc_release_space(inode, data_reserved, last_defrag_end,

-- 
2.56.1


