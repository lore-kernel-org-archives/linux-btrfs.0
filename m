Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755330;
	b=wmPGg/Whe9xTXlXUHkr1k8+EgWBIJldhXqA2JKfAbH68lA729Hb51zlsGavp4CLMfCVC
	 X//pzdgF2eqrXTzKDp8zeuqZsGpm5Px+5C3mGbJK4U4rlvKmptOhafHYdC12gMrT3QMZu
	 +C9+n/XHErcc9SyhOF55m7iBwE1pTYKvJPPafDlZxWz9idPaK54jhSBt3e7IpAF3c57rT
	 J8vRdN8tm0t779xlcOnoA3AiDpbh+nTJOfsZcv+5WEy6MFKwlZ6RGsoSORm0dTRUhnWrg
	 l2EaL3OR0EEy75FYf5Q9ctFzfg0ekYfjyUwlXHEcghTjmmgw3QvaphwwgwO1bp/Lo0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755330;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pjubJmEj20HIo7QFkKSKIP3JPhx0kuv3nxCgqef3ABQ=;
	b=ow0mJ2T07VB2H80826BP5HUnLxbnie/T+DIgpVQGyPcUmxKCLV+D3pSOFSJd2mHhgdpi
	 c43V8On4EKRbD9IySI/s4V/vFK43P9+XMgf3AJmLiEwqSJ2mLXTsHznLuCRBUxMTognZ4
	 +Uut/29sEW3lrvaY+v0hYH/1yqcHNTrWKQ92eCKIwkbbrZpj351UsILyAmSdCZL7Fg8/F
	 0KsqkQ8CKJ11SPLBdFiS5iQD88roVh48oejbVD8KC2fSPqkayOEvzNcUm8mTQFAfrCgI7
	 eSP3TSfHeUxNz4zSbUPAn7MTbPxsAfYUnHYZtYmJu/QTFHIwDEmhu0ePqdEHaqHqyjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFGpNH5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5363606A334
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 08:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFGpNH5p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755330;
	b=TOkw6GRw9QPi9EJpr6fZz0HtGijymwdXn4jZjRpPelWK94sWY5uRCqqAth8IKVdMVyPW
	 L0yf251Ndw/SWeUwDoq2QSgMcJe9o5aMVS5L+czkid6gRE2mrRz5X39ej4rbazUZajwo5
	 Wzk5NE2qtXqptkXufPnkFIt91gUQfunURJxrgqxoo73ZN/IaSuEKPrvcIJpL9ebw5egwT
	 FPGIbAdaIHIjBnkVMxIZL4WRMPgew+lxfGe+FlJhWdoI2uol/shJzbk+1s+jvkYbWIZ2F
	 cllxMueiy56PTOntGexAbFsrsBlaYxv3Yph7oNaklqysQN+qZ9v+gN14iSomYinyp+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755330;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pjubJmEj20HIo7QFkKSKIP3JPhx0kuv3nxCgqef3ABQ=;
	b=psOk6ZHPL/rJqm0M0Yq0nzVZ2dOD1kcDXtV86lcqdVx45Q9xfCLdvbGA/z4WWCIAiPr3
	 ozn0rUconstHFygdkynaOjFQtQ4U5wlQ7F1Lqu3anYGWFt0MdY4Tz2H8P3FZXLIiongVw
	 VBSRqGqGuqQMDau3cKlqyVz6oGMriMxqDafQn7K/5pkKNGHfiknQ9RyOFpT0mWNVZzozn
	 2vOLJJNOEwvgXcwbJ2d9VHwXN+eGAlaGIj0CdSzzOqsUzGRsOU2XK5A57kjvp1fYBitqc
	 ztIhpDNyzZsnBXGolzBXEWPVGKOs65jSaA2t/CZCduE777AQfhxllLOMsmubhQGD3cQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E66991F000DB;
	Sun, 20 Dec 2026 08:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755330;
	bh=pjubJmEj20HIo7QFkKSKIP3JPhx0kuv3nxCgqef3ABQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nFGpNH5pRtZ8tAO01LM4A4aoloritE68WHiW7S9lEAO4nYLpVvKTixzA3oFVXEAXQ
	 uMfvrsOH7jssqBIulRjwpYrVUdTEuiESL7e5ACy5HHJueMNZE5omg6KrwKfOI1AJj6
	 D8O1HZ6YokzkwtMe1ryhtjt6tCPMCb8/6Y+3OFt7KrlYT7Fsr/DcfyzUdlFJKDMyDF
	 oeul2JvKQSUEYSbJ57SGPdOxWuXO8RsGThcjxoYl7Qc4aIPWSInmiiPEb0ak6O88OV
	 lg+dRbZkA5dFyVsjdwG2OLt8NLeD+U47xxJLsB1taFzacjzK0PPS6OvAxHUYsQeriF
	 j6pB9kCEg/iQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D40255BA8;
	Sun, 20 Dec 2026 08:28:49 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:25:50 +0100
Subject: [PATCH 2/4] btrfs: defrag: reuse the extent map from the lookahead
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
Message-Id: <20261220-perf-btrfs-defrag-series-v1-2-bfb7b5e7c95e@gmail.com>
References: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
In-Reply-To: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755328; l=4660;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=ES8Ghlb6+GMatC9S+QE8uoO8GT/+xGbagf3GdY0klgU=;
 b=V6omhoQRxbnLShL+CIP1uvLnn2reY0I49xwZ9BLGl6+2YuyOfIzZwth8723GAm9cVDsXmw0pO
 FHliaCKo6ROC79gTUbn0CGdx3+iwXkDbFFcDimgqdFZ8sHgOYJCbR0A
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

When deciding whether to start a target, we look up the extent at
the end of the current extent. The next iteration starts at that
same offset. Dropping the map immediately can force a second tree
search since defrag_get_extent() does not populate the map cache.

Pass the referenced map to the next iteration, including when it
describes a hole. Run the usual eligibility checks on it and drop
any unused reference when the scan ends. Keep the two passes
independent so the locked scan still revalidates the targets.

For a 4 MiB file with alternating 4 KiB extents and holes this
reduces defrag_lookup_extent() calls from 1536 to 1025.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/btrfs/defrag.c | 63 +++++++++++++++++++++++++------------------------------
 1 file changed, 29 insertions(+), 34 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index 435d547250d4a3..87aa7b1d36b907 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -798,47 +798,26 @@ static u32 get_extent_max_capacity(const struct btrfs_fs_info *fs_info,
 	return fs_info->max_extent_size;
 }
 
-static bool defrag_check_next_extent(struct inode *inode, struct extent_map *em,
-				     u32 extent_thresh, u64 newer_than, bool locked)
+static bool defrag_check_next_extent(struct btrfs_fs_info *fs_info,
+				     const struct extent_map *next,
+				     u32 extent_thresh, u64 newer_than)
 {
-	struct btrfs_fs_info *fs_info = inode_to_fs_info(inode);
-	struct extent_map *next;
-	const u64 em_end = btrfs_extent_map_end(em);
-	bool ret = false;
-
-	/* This is the last extent */
-	if (em_end >= i_size_read(inode))
-		return false;
-
-	/*
-	 * Here we need to pass @newer_then when checking the next extent, or
-	 * we will hit a case we mark current extent for defrag, but the next
-	 * one will not be a target.
-	 * This will just cause extra IO without really reducing the fragments.
-	 */
-	next = defrag_lookup_extent(inode, em_end, newer_than, locked);
 	/* No more em or hole */
 	if (!next || next->disk_bytenr >= EXTENT_MAP_LAST_BYTE)
-		goto out;
+		return false;
 	if (next->flags & EXTENT_FLAG_PREALLOC)
-		goto out;
+		return false;
 	/*
 	 * If the next extent is at its max capacity, defragging current extent
 	 * makes no sense, as the total number of extents won't change.
 	 */
 	if (next->len >= get_extent_max_capacity(fs_info, next))
-		goto out;
+		return false;
 	/* Skip older extent */
 	if (next->generation < newer_than)
-		goto out;
-	/* Also check extent size */
-	if (next->len >= extent_thresh)
-		goto out;
+		return false;
 
-	ret = true;
-out:
-	btrfs_free_extent_map(next);
-	return ret;
+	return next->len < extent_thresh;
 }
 
 /*
@@ -952,6 +931,7 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 				  u64 *last_scanned_ret)
 {
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
+	struct extent_map *next_em = NULL;
 	bool last_is_target = false;
 	u64 cur = start;
 	int ret = 0;
@@ -963,7 +943,10 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 		u64 range_len;
 
 		last_is_target = false;
-		em = defrag_lookup_extent(&inode->vfs_inode, cur, newer_than, locked);
+		em = next_em;
+		next_em = NULL;
+		if (!em)
+			em = defrag_lookup_extent(&inode->vfs_inode, cur, newer_than, locked);
 		if (!em)
 			break;
 
@@ -1041,10 +1024,21 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 		}
 
 		/* Inline extents can be converted without a mergeable neighbour. */
-		if (!do_compress && em->disk_bytenr != EXTENT_MAP_INLINE &&
-		    !defrag_check_next_extent(&inode->vfs_inode, em, extent_thresh,
-					      newer_than, locked))
-			goto next;
+		if (!do_compress && em->disk_bytenr != EXTENT_MAP_INLINE) {
+			const u64 end = btrfs_extent_map_end(em);
+
+			if (end >= i_size_read(&inode->vfs_inode))
+				goto next;
+			/*
+			 * The next iteration starts at @end. Keep the reference
+			 * even for a hole so we don't search the tree twice.
+			 */
+			next_em = defrag_lookup_extent(&inode->vfs_inode, end,
+						       newer_than, locked);
+			if (!defrag_check_next_extent(fs_info, next_em, extent_thresh,
+						      newer_than))
+				goto next;
+		}
 
 		last_is_target = true;
 		/* Allocate new defrag_target_range */
@@ -1062,6 +1056,7 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 		cur = btrfs_extent_map_end(em);
 		btrfs_free_extent_map(em);
 	}
+	btrfs_free_extent_map(next_em);
 	if (ret < 0) {
 		struct defrag_target_range *entry;
 		struct defrag_target_range *tmp;

-- 
2.56.1


