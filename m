Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797888112;
	b=uqDQnkC0iXtWd7J3Ngl9jI/lB2+NeqRwR3KZ72r/X+RhqQWJnE8rxD4dEalNWuN47guj
	 W0/DEoCQ0AC9AIJOZmmeMaE7f+ISCWIk5GYB7RDEWvenQZ6WKkOif+6fIX+mOrEuu9UkZ
	 jeChZ4yhvTSrCGkOSRQKlOz3rmeeyqIF61xjQ16RnBKMGvXpBl/jADx2f1uX1a902xpC5
	 zyTuUbyTGfmdK0zCwMxwukYWHQCvoWllT2TC9JSHj4ID/DmuJLoSXZ46UnYlhVc48NupP
	 NfeRUrUyLzACR42bXLxS+FfpZxpQSqCJv5rPeI9b4CvaqnY4hxiN5bg/l6OZy8N275g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888112;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FhHS3Du5v2himTXbFCH6aLMfpojfKeEK9xLf7RyHOgY=;
	b=SNL9GUHWIcJCiSs5bsDLi0o1LPse7gMUb1lmoUQgwiHBn/tpJVYSSDSCT7Ye7r2RqjG2
	 Wv4uT+ZgT8mTkY4iori2AaLs9PtkoEbb15v3vMk1jy+BzKIpgJuruSSnItX3ZouvfRFs+
	 HZfXeyoi490WtY9tPP7VZJFBJ2F4Duej4DHlykwBznn+wiicydoY6ncrXfCkSMCyEq/t5
	 0T3IRsReTs7Flw5VvSaOSPK24+y8vZBmggjHboaLvfgyfPOS4QuGLs89W9OfP6m5SJxJS
	 nPAIiNgYTkbWusZ5gSw7AIsoC1p5H5qdM3yYi5Eujp9ud18eft5IcTVuuT9gARaEZjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAimQi8H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF03E606A681
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 21:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAimQi8H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797888112;
	b=X/4vWUgkoE/9aQAUQFG7JPlhKgBYZHmYANJrBaa724B/FRblrKupm99r8Qbf02Toy8zy
	 QihOXqv+h4gownUOk+hJ+cWZJdedJ+Yq2udjAiXeIinLxr5vc1b3kx9MfhYTw4pLgs0Hi
	 l3Tf6jTPLUAQokFPpu8daHt/RXZihZhFGDR95ZbYgjQyiZSkAx8CLpuU7SNStXLVK+a7p
	 +gESQkK0dPgCFbWrF1vn0dkbFhU6bG7OEu3kl4IjfjdWuH4jFskZPzgaCq7fIA0itn4CO
	 WdPeRirzc0mgtKEsdS678cTphUzuWD8yn8EWILZKcjr/xfZ6IPiOQ8SoVGJFLW9xUXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797888112;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FhHS3Du5v2himTXbFCH6aLMfpojfKeEK9xLf7RyHOgY=;
	b=IiCIIJu4iFqKDKUfcLBnY3KenZ8sdYldFTGATwfWki9ENLeQlOABbuMImr6n1V34DI5p
	 Q2Ys4iXmXg7G+4VxIsNd/oGcpF7IywfO46YRlkp6NutF6OFayQfBk/6YHglC9AF82yvid
	 NkdduIAD8Bs8uFi2qaip9HDqoQlAK2dkhV1J5fQzinUO0DMTb63SuJ7ylVEAVsqAOU2xw
	 tNt0Ez0WYndBKUJbNHZnJN7heM+Z0LR/p7VV9k3q3xN4HFb8fBdNn/TOba4SbQLYgmufn
	 SaBJQ2rDokIpWeqmF2wlsb7b+GZJlx0HZNfD/oOOHNaPEiXZkZfzRgYAQn/t10tSIWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9159B1F000DB;
	Mon, 21 Dec 2026 21:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888112;
	bh=FhHS3Du5v2himTXbFCH6aLMfpojfKeEK9xLf7RyHOgY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eAimQi8HHbfukXfFMdUFOENzSLy1GUuftqDKiFc9kSwFBYQ0Z3ux1EJsygHYzi72v
	 7uNUAY05jXk3+jXwm6pCWoZfCS/9P0dgwjojz3OIpvNyzd0C87wMp4uDaOIKVpabub
	 iA4BaVshBiRY+bF1UzDoLZWS2yyn9xJNvrKu8pfCznunngE0r/FJo9Bi3WmLpaBH9L
	 EI7F9qJGRupN7N2WR/hnfYukhfIsahrbEhBpWMkHSyw+g1KyJ1opMRURAylLzZq964
	 zsbfVk9sqBuGXTExHce4BtwXsclLcZSvToHD/Yp1Ath57W8p8qzGKsOyipa42mimJ6
	 VLxfD0S5LW26Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 278BE5647A;
	Mon, 21 Dec 2026 21:21:51 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 22:21:43 +0100
Subject: [PATCH v2 3/4] btrfs: defrag: skip readahead until the first page
 cache gap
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
Message-Id: <20261221-perf-btrfs-defrag-series-v2-3-af971d47c46c@gmail.com>
References: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
In-Reply-To: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797888109; l=5304;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=DaeHjRHxVmNVIN0ccC8jYVWN7BZrZUeiyjPT/kvKjY4=;
 b=NtlMxs8kwdtaRzM/Ja61jneyoXP/cv76qSpnuIqG/0dVZeC84nHfSFRQBvQy4vzzMq1qaIqXE
 Di3T5fEVumpCbWlKkkypN44WEQj/AbjfVSkBxPtbmW9VmayyzWfYhLm
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

Defrag requests readahead for every target. Even when the whole file
is cached and no reads are submitted, readahead walks overlapping
windows of cached folios. For example, on a 32 MiB file with 64 KiB
extents, page_cache_ra_unbounded() scans 320 pages at index 128
and then 448 at index 192, just one 256 KiB cluster further on.

Check for a gap in the target and one page beyond it so we can start
readahead before reaching the first missing page. Take a reference
to each cached folio with filemap_get_folio() and advance to its end
even if the target starts partway through it. This is only a hint.
We still check each folio when preparing the range.

After the first gap, keep issuing readahead for every target. Earlier
readahead may have populated the current target and we want to read
the next window while processing it. Keep this decision local to the
defrag call. Leave autodefrag alone as it can resume a stream across
multiple calls.

On a cached 32 MiB file with 64 KiB extents, tracing shows one
page_cache_sync_ra event instead of 128 and no block requests in
either case. The lookahead goes past EOF on the last target.

I timed btrfs filesystem defragment on 32 MiB files before fsync
in a two-vCPU KVM guest with NVMe-backed virtio storage and a
4 MiB readahead limit. The table shows geometric means of per-boot
medians from three trials per layout in 12 paired rounds against
the parent of this patch.

  Cache and extents     Before     After
  Cached,  4 KiB       2.58 ms   1.69 ms
  Cached, 64 KiB       1.98 ms   1.06 ms
  Cold,    4 KiB      21.65 ms  21.30 ms
  Cold,   64 KiB       9.24 ms   9.40 ms

Both cached layouts were faster in all 12 rounds. The cold runs
showed no consistent difference.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/btrfs/defrag.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 51 insertions(+), 10 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index 3dc3986cd01358..40a20dea7e3394 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -1239,8 +1239,47 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 	return ret;
 }
 
+struct defrag_ra {
+	struct file_ra_state *ra;
+	bool check_cache;
+};
+
+static void defrag_readahead(struct address_space *mapping, struct defrag_ra *state,
+			     u64 start, u32 len)
+{
+	const pgoff_t index = start >> PAGE_SHIFT;
+	const unsigned long nr_pages = ((start + len - 1) >> PAGE_SHIFT) - index + 1;
+
+	if (state->check_cache) {
+		pgoff_t cur = index;
+
+		/*
+		 * Check one page past the target so we can start readahead
+		 * before reaching a gap. This is only a hint, as we still
+		 * check each folio when preparing the range.
+		 */
+		while (cur - index <= nr_pages) {
+			struct folio *folio = filemap_get_folio(mapping, cur);
+
+			if (IS_ERR(folio))
+				break;
+			cur = folio_next_index(folio);
+			folio_put(folio);
+		}
+		if (cur - index > nr_pages)
+			return;
+
+		/*
+		 * Once we start reading, even a fully cached target can
+		 * advance the readahead window for the following targets.
+		 */
+		state->check_cache = false;
+	}
+	page_cache_sync_readahead(mapping, state->ra, NULL, index, nr_pages);
+}
+
 static int defrag_one_cluster(struct btrfs_inode *inode,
-			      struct file_ra_state *ra,
+			      struct defrag_ra *state,
 			      u64 start, u32 len, u32 extent_thresh,
 			      u64 newer_than, bool do_compress,
 			      unsigned long *sectors_defragged,
@@ -1281,10 +1320,7 @@ static int defrag_one_cluster(struct btrfs_inode *inode,
 		if (entry->start + range_len <= *last_scanned_ret)
 			continue;
 
-		page_cache_sync_readahead(inode->vfs_inode.i_mapping,
-				ra, NULL, entry->start >> PAGE_SHIFT,
-				((entry->start + range_len - 1) >> PAGE_SHIFT) -
-				(entry->start >> PAGE_SHIFT) + 1);
+		defrag_readahead(inode->vfs_inode.i_mapping, state, entry->start, range_len);
 		/*
 		 * Here we may not defrag any range if holes are punched before
 		 * we locked the pages.
@@ -1329,6 +1365,11 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
 {
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	unsigned long sectors_defragged = 0;
+	struct defrag_ra state = {
+		.ra = ra,
+		/* Autodefrag can resume an existing stream across batches. */
+		.check_cache = max_to_defrag == 0,
+	};
 	u64 isize = i_size_read(&inode->vfs_inode);
 	u64 cur;
 	u64 last_byte;
@@ -1421,11 +1462,11 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
 			inode->defrag_compress = compress_type;
 			inode->defrag_compress_level = compress_level;
 		}
-		ret = defrag_one_cluster(inode, ra, cur,
-				cluster_end + 1 - cur, extent_thresh,
-				newer_than, do_compress || no_compress,
-				&sectors_defragged,
-				max_to_defrag, &last_scanned);
+		ret = defrag_one_cluster(inode, &state, cur,
+					 cluster_end + 1 - cur, extent_thresh,
+					 newer_than, do_compress || no_compress,
+					 &sectors_defragged,
+					 max_to_defrag, &last_scanned);
 
 		if (sectors_defragged > prev_sectors_defragged)
 			balance_dirty_pages_ratelimited(inode->vfs_inode.i_mapping);

-- 
2.56.1


