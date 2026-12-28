Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798491995;
	b=45Eu9rHsRUYjQzKs5vPgWyFwNk/BgyGVAzlehtdP5KQUQPvw1nYqCJTU8b3ohc4qE7/G
	 SqUjaFkRzcZ0mi+QgITKPSLyBxrvpwePJ+YXylR6rzsTgY2q4W2CQHB5OoBShQUs1J8pP
	 +jgg7RmYk6lg1Zmqdx6gwl4IDpj+8xG6Dgc+KUSXz2vhHh2oKfVpazS1/BdMwA7WFCsp1
	 PKTAGiHUxE+r4SAzZwQjy7SZ1nRQgHy0q4D/qmJ2+Wm86XmY8J9GsiDwnNKdUTHKNT9Z5
	 jXNhTh7CEpZLkC/SZMuvr+jecJC5UVD4gzjGg1QdUBKGzCKnX1vVOPiMtQ5AO0MC5aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491995;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+9cdNCAQmKdxwgfzTqACDOtd44dFYnKL4kLdqkvWBrQ=;
	b=KZj/p1Udp8hNhU3U3IO6mvKu86sH2QsyxNrwbR3qbWi9jKfozWdzvKOihpHJI7dPejWL
	 FyPRmZfElzYhS1qH8UYjOlTYG/R6HKaMRZICk9LxAQyJBYGRJ3+ZBlBNSzdKVj69KcRkf
	 jo3qkJ3Sg716EneZUgiQSt5AYAZyLJe70Gn8tzd0e61xgttkmt1cmHwNroFu+0q0kJkqq
	 44h+qAdkZQeRXbfMtDDxGrkJUbUJEEZNoOyiAeTysWOtQ4gTCkBm12tey9rKJTzT2+NH1
	 jIljsP1AKa9jjYpJpB58QnsAUd8qWhLZ68xEEgBvAsfokl53LCWL15yTK23d0VC/fag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPHwmFwJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1C8606A696
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 21:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPHwmFwJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798491995;
	b=le6lGgYa5EynORUAeJ0460aKE7KzZaepBB1XUNwY+VSZYXrDG878FxEPKKKv8OiahIrp
	 se/5LsLkzvn6K3cbvnvakmGk0TfT2Iyyiwe7nPD9J7be09CC1iuCpU34rQxC2ZwCJokcE
	 BAmIbr9iMxilRYo76SfcsRKqlKZjnKK90guZbsVTK9JZgsm71gccu+oVnWm4sT5iXLwFS
	 Ieur65A+VzV1sQp3TfEMpiRAukZsfyt5pWjGxF0T/1ZQ39rOx364xE8f8OjJIAkEMOSZ9
	 5ZiRxR0AMGuf1EjXhWKoa0/ztv3KBlVcJfM+SDZC1eXCXf1ugaAsmUnxyaCSQ+NaatQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798491995;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+9cdNCAQmKdxwgfzTqACDOtd44dFYnKL4kLdqkvWBrQ=;
	b=1QmFqCG2kbvB8qa1cGKbno1LExvjlO0qLNFCtjq5jkINj93T0d7uk97SKP9R77m/elHN
	 IvjQUaAD7jO02J0wxZEoXydAg3/AoROEq9pH05K+BzVDWLxswVg+eC6tMOOIqic4Yo9fr
	 MkZOBLNv+xGZ3as3o9Ondgzv5qYfpshjPXg/ZiIAD066fKDdgKNS1c601aA0lLvmUyAKZ
	 IhRvCs9b6/2h+44XK9Q2gmm/yJ57shJ1AqMkpULgvEL0LFvqp/8+Mu86r2e9Vu+BlazgE
	 IVgs6eJg4Y9mAdPxqBdECqCviJ5CO0aFlLOF1pkqkyaH583r6ty5GxoZWxkQKmh5hnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7C261F000DD;
	Mon, 28 Dec 2026 21:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491995;
	bh=+9cdNCAQmKdxwgfzTqACDOtd44dFYnKL4kLdqkvWBrQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TPHwmFwJQVF8PQ24n2FmOeBTUI/f8g4mIkgeaIPjAB8QcCj+l2aBdgVY6S0t+G/EB
	 imSkvXEAdkoHgOtXX8Ut/nzT7lSeTbgbZyROGqkpkbRXnVw1thp6Uz584KvjfQ1eM/
	 EgUKyJF0MtY5aRS/AHehxofu7bhLvVi0BAEKP+daqUTMjxvkxOQzDtp5HRr7hw8zKP
	 v4Hl3sa1eO8dElylPzpGA5VI+a0drlldpwWEAzCeYRNg3hehGk7/Yeyu4u44dN13qL
	 hx++S4QGVej0U926lksv2k1+hZiSCMRi9wbvisEXFFZd52z+hEryKCfmoRg/z2DA6r
	 /OSSQjdW1Hb4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 723E458496;
	Mon, 28 Dec 2026 21:06:34 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 22:06:29 +0100
Subject: [PATCH v3 4/4] btrfs: defrag: check ordered extents once for ready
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
Message-Id: <20261228-perf-btrfs-defrag-series-v3-4-3e1332ffd9fa@gmail.com>
References: <20261228-perf-btrfs-defrag-series-v3-0-3e1332ffd9fa@gmail.com>
In-Reply-To: <20261228-perf-btrfs-defrag-series-v3-0-3e1332ffd9fa@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798491992; l=5662;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=F78Vk0Vi33f+OzsMDLRjjUUuAsf4WftB8CNyzlsKxHM=;
 b=EGCRCX3PZvQu5tjBeWY1aoGobT6W2g3Zkt65ao2m+PJFe9DhZ9/ymHr9eQORcM52EDOb3Xgy/
 fuMzsTzbxVsBCdL/TeSWfJLBRp3W7ANe1rupZnEH2ifreh5oCg9KNPD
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
index dd9090064ef79a..88132099d707ed 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/sched.h>
+#include <linux/swap.h>
 #include "ctree.h"
 #include "disk-io.h"
 #include "transaction.h"
@@ -1139,6 +1140,58 @@ static void defrag_one_locked_target(struct btrfs_inode *inode,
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
@@ -1149,7 +1202,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 	LIST_HEAD(target_list);
 	struct folio AUTO_KFREE(*folios);
 	const u32 sectorsize = inode->root->fs_info->sectorsize;
-	u64 cur = start;
+	u64 cur;
 	const unsigned int nr_pages = ((start + len - 1) >> PAGE_SHIFT) -
 				      (start >> PAGE_SHIFT) + 1;
 	struct extent_changeset *data_reserved = NULL;
@@ -1177,7 +1230,12 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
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
@@ -1197,6 +1255,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 	ASSERT(folios[0]);
 	/* Lock the pages range */
 	btrfs_lock_extent(&inode->io_tree, folio_pos(folios[0]), cur - 1, &cached_state);
+locked:
 	/*
 	 * Now we have a consistent view about the extent map, re-check
 	 * which range really needs to be defragged.
@@ -1221,12 +1280,7 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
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
2.98.0


