Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797888112;
	b=EIl57yQX2Yf5e/b5xWFpS07qocmRrZuM3/i4Kvi/EMKxi5cCNp+QylbcUHXHkjrxT/mi
	 r6nHAdZxGiPv6TBJuyAd8sH467yM2drOn0tQB3N0Zr+8K/4WNXRlBgBtqce3J3seomzvJ
	 T2s56uxRU80LI3SiHT6QyftxxJ1eoq7Tlf8Mdjwp6sbLhWkV77Dw9ubh+mhC7hdsz1juT
	 q6+MDg47B3io1MfSXiwiaN8r7hWc+VwwWqBXYc+06F8v0TY0fOhMESHWkscOQVbz77MTc
	 rXhOOGCPgf6qL3HMNIphY9w8cfWbfpVH9j1+jWEWmV8a+pvbIeN5ayP3gF4JvRqHjrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888112;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IqwZCR+HEzVA+EKoam2cJtNSo7nXkJ0CCxIRgOOT1DQ=;
	b=PuBpbNOKIRnmW6sTqvIHz6/UFyGFD9ygbVVi4cEH7UPYpm0bnTyg/1BUAbFJdozMIa5C
	 7+8hZMChO4vsTnCJqumyyWNBjT7nS6m4xtqgf1oakfVCYHftGXqziMkwR2W8Q0s/BYsTA
	 BI08GEfTWJGfb+2CB4UAagJD/Pr7Y+6qWpw+GMwOsgGrOilQm5qf4LmX2Gr7NVtKPcKFw
	 mmif0of347uj6w2Wm4UEu38tTRpLCcKj2kKv+F6pjuPXK6ALCIN2ebKm/NLOxzvs9RJLs
	 1HWupl1n+WVLeicu0HRkmEag9d3oZIQ2jqNr+D9R4dzzC42MSdiMVwGYuumy5mHjm5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V042jrZ3;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF058606A682
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 21:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V042jrZ3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797888112;
	b=Ww27MoGHsQkd+buh8RlQbrvQt9+R2enzaFOtGTXVdImDxICPeiYb+aqqjnoWUolUJ++K
	 WdQXM5Tg+9wNJdfbz9gk544xW9Tvykkopw14dvWRBxO6TBn29r5oC5KKzC3JC2A8yTggz
	 ZasWmP1DJPWlxN7d+dWywUizotLGANtphGT3/JPwGpMTd86EyOPDFw0X+xZxG9+DQCfp0
	 owWDAjZfjTpcmQTEbFVBWCsA93ezU1gmfssOjcDHomccxgVTo3gVA2sRt1DYBE9YDfrM4
	 Cqy0q0E0Elyxank2JNGFc/BE7kqzi5RJIlEy993jJQSJ6CI1zN/ibsQTJFt/ZmShHwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797888112;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IqwZCR+HEzVA+EKoam2cJtNSo7nXkJ0CCxIRgOOT1DQ=;
	b=qEUsY4tHmZQO1hWxOvYnyCFRYfp/brNdVgGSOmNgxYrcfFKoE3N5ya+UsYKg6rvAPoRY
	 5UJlBee+/Tk8hO3N79fByJ4CU9/hsR6+bbDZxZS7GmHueYl8hGXLhfVZxNoBFa34dxA63
	 2/cKvG1k8RZ6XLWUe/xxxVtJPVYGoO1GH6fmUkVV39wuZTudQdM32XUPpQDordaVgpUKr
	 KkVW8ouoPLu9BISqCxBa7/2k9oYX1hItcqF2jnFYDHGKPYbDzu1668cdsrnUiab8P++5y
	 sQtmMyoX9o/I5UbumWXQcrcrD5VVkvbJkjSDBx1m3dy6pUoTqtZPIIaK3DaDAPq9BxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5BA4D1F000DC;
	Mon, 21 Dec 2026 21:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888112;
	bh=IqwZCR+HEzVA+EKoam2cJtNSo7nXkJ0CCxIRgOOT1DQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V042jrZ3NjRJJkj14wjLf26t8/brfNhkZJrYLNRxwXnBT6pK9ZPJhGk+w1XnnjUaY
	 snzpywVRWOS5kg78KxrHem+Cpa+IpxhKk4VnwfLw5tr039DnY2G6vU2HHBXMd5INMU
	 +vqTLMnjHx6I+koGploZB9gLRGcCmQBW6utTINPpPVSBXlO5FvG9bkExlMQyPb1J8j
	 MFTk5ZDvNJABazeVoIGnpnfFgW+b62GFRM8WLzdMVrijRId8DSkj6XXvC7iAP5KY09
	 gM1dTBOWILdYFePUUIsAO/CUZdy2F9uDZWR73CaAt7kJ65J32R5Ksfg8uc0RBlnglZ
	 AP43snp3f3dLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5B8856476;
	Mon, 21 Dec 2026 21:21:50 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 22:21:42 +0100
Subject: [PATCH v2 2/4] btrfs: defrag: reuse the extent map from the
 lookahead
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
Message-Id: <20261221-perf-btrfs-defrag-series-v2-2-af971d47c46c@gmail.com>
References: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
In-Reply-To: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797888109; l=4492;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=h3BxmAHt9cpp04FQedBUNnAxrH3YEpJ+BUQb4XHGQkc=;
 b=z6qRbVt8g5571Ff5ZG9bcCqVwuzZBjmDoF1/+ZoZ16U+I9L3F1tEOYOe/LSPVqpzKsUZNHLHy
 mOcXjoqnTy8CWzQMGmogYINfxDCcFT/9OF7Nxti7yUXUU7ROvJJ5fhC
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
 fs/btrfs/defrag.c | 56 ++++++++++++++++++++++++-------------------------------
 1 file changed, 24 insertions(+), 32 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index 855f4b5ff17637..3dc3986cd01358 100644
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
@@ -961,10 +941,14 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 		struct defrag_target_range *new;
 		struct defrag_target_range *last;
 		bool extend;
+		u64 end;
 		u64 range_len;
 
 		last_is_target = false;
-		em = defrag_lookup_extent(&inode->vfs_inode, cur, newer_than, locked);
+		em = next_em;
+		next_em = NULL;
+		if (!em)
+			em = defrag_lookup_extent(&inode->vfs_inode, cur, newer_than, locked);
 		if (!em)
 			break;
 
@@ -1050,8 +1034,15 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 		if (extend || em->disk_bytenr == EXTENT_MAP_INLINE)
 			goto add;
 
-		if (!defrag_check_next_extent(&inode->vfs_inode, em, extent_thresh,
-					      newer_than, locked))
+		/*
+		 * The next iteration starts at @end. Keep the reference
+		 * even for a hole so we don't search the tree twice.
+		 */
+		end = btrfs_extent_map_end(em);
+		if (end >= i_size_read(&inode->vfs_inode))
+			goto next;
+		next_em = defrag_lookup_extent(&inode->vfs_inode, end, newer_than, locked);
+		if (!defrag_check_next_extent(fs_info, next_em, extent_thresh, newer_than))
 			goto next;
 
 add:
@@ -1077,6 +1068,7 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 		cur = btrfs_extent_map_end(em);
 		btrfs_free_extent_map(em);
 	}
+	btrfs_free_extent_map(next_em);
 	if (ret < 0) {
 		struct defrag_target_range *entry;
 		struct defrag_target_range *tmp;

-- 
2.56.1


