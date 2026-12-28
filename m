Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798491995;
	b=jzzTJCbsVsRwSHSaHQxKify3twAgNwPRHZYGR1px8chCbtDrclXQQ5rqyj3KxOARKb2S
	 q9yTI3t9vMBEIGtPCpzm9/RVPc1QLhdAWLYKnyU1jSuzdZ/RGXCLL4lLWxWnEhJ4cGcOW
	 aVXsgoCw3WWzR6SOh8tfxXs9W/WIkisZtt25XtjIdbUyKDY01LBvCtsUu223aU/VNvcj4
	 uoQL2G2mqGQeQwjX2QSEQ549/leUpL+d/pY5SuKZM1ja7w1k85rg5vu1G56eg+Wibok/W
	 mIBHAduAiPXsFYqmEw8ylDKKfMirHPNuVhryDI1pRlJQzO1FaNqhhIlrSQ8f+4w4BYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491995;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TdUkbqRViWBd5+4dunOhkWk/G4brHSmUdiAcRbDyHnc=;
	b=N+QvvRrtMcYd9pNu7h4YErn3rIFEv4bbQdYvuM8Z28iFi/6Qkx+b1jOo/eIkfX2VAmCP
	 vM1XKxZWJdnAPLGbGAqi78vilmZvhUDsKqJ1ETqsFUZZAUTXJvwlwDTTYwqyw/Yr7bjKI
	 mvFe+zRricbvmN8ykvGvy+7STkSDnsh09nRhxBHeGElbgqysO9eItPv6HhK1/zfrzBdH3
	 yhxGHZTJbR2JCCiLNnPvfFDQgEW3F1ZcR9PUqZg9l8exz/JgZp3hNTkunljEPUd68HzE9
	 n/NuQoQOckfXHzPqtqbWl5tU4GX0M5vI2fO744kZNiIobEM1tiFn87dpFnM+gZOOESg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYahfSXg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2955606A335
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 21:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYahfSXg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798491994;
	b=A8abRZdhk8iXoz34c9ULKRO/dLBpjKQYsfJArNsqUcEJZjj7fX7/2ZNF8rQcLlAnuLBl
	 nGLBcdZLCsx4hg1N5AyDygzHq4a6WhusEZFr9asU8jh4LPsljvV9xFfQCUh3N2muKkrMY
	 fPFjugO+UJTNdXX8lFoYPnRqbTYZ8IMxVYIbamGcC4XNnWMVQBXr2wAfs/iA4qLG5q03G
	 safUD7e0WUv23jwTr0n4dfTiJS6g7Yjw76yidVer2TZaxwT+O6GQ9NjFf7ObAxSW4TQV4
	 789eFjPb10MBb0bPH4JnFLKqu6YN4TtldAYC2Vpz8NCnzbKnlUcG6DLHZ32JB948l3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798491994;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TdUkbqRViWBd5+4dunOhkWk/G4brHSmUdiAcRbDyHnc=;
	b=mCDigg5JaS22PGrCMCkzqVLu5WKk3HLr+Z/8Sn3vH4vuknnsnBMAfNPaJt1Tw1vyvtRZ
	 kYu6PSiGgwgXH5tStM0o9Il25Q0HMMaZccFmRGvEOED6vpFdvmnMe7Dx0z9d9JoJH4sBa
	 Yy4n2IAkD9Z0WgB/TKVS36A8rpYqgddx+VPBbeJjAy0WL0Y+gNyd5P9xB1RYKNil/kICJ
	 I36zx4PtQlCLT/EzXVhRhSslTg4EwVbP6OaVKmNZlxpWyUsp5VEoBtOuVxJOUP3ySMI5I
	 AFipMoHX872awcYsGNgc8GAbvXJOUjaqaa/ctlpOSgxPyOdp1V+fx8Eth8dL293+XBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 20F7A1F000DA;
	Mon, 28 Dec 2026 21:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491994;
	bh=TdUkbqRViWBd5+4dunOhkWk/G4brHSmUdiAcRbDyHnc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UYahfSXg0FuWp3rDO2Xq5lyYZVCOrPupQEQX4FpQdoBBdNtuY3/Ou2b9QDFBynNUD
	 NbZfUTMmUxwVz1Pm8KSPoAEq8VLA7LCFBVvVNTj3YTewu6+7NuwsjDnDuohNzY9eyi
	 1nRz7yb14NwUUywoasDKFRtIn/grW7p7kvfzF4jDVE6vwIJ2UXJevng6OUU/svoZ99
	 sInJq9lE7Pq+8LUa3klgN6a2l9D8pEdCh9QisV/GpQcpxo+r4E1Xdvwih7/fxFjdf7
	 Xk4cA4QQpEkRccNod1LZObYgWeslEATDOipAEVpir1RqnbOSZjNfp1R3xGwbKNSh7t
	 jWqTTi9TNut+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9EC135848A;
	Mon, 28 Dec 2026 21:06:33 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 22:06:26 +0100
Subject: [PATCH v3 1/4] btrfs: defrag: skip the next extent lookup when
 extending a target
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
Message-Id: <20261228-perf-btrfs-defrag-series-v3-1-3e1332ffd9fa@gmail.com>
References: <20261228-perf-btrfs-defrag-series-v3-0-3e1332ffd9fa@gmail.com>
In-Reply-To: <20261228-perf-btrfs-defrag-series-v3-0-3e1332ffd9fa@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798491992; l=3758;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=TkdwyEq4BWNhXeG59VZvzT5rt6RvF4Q3+CbZ9UZAJ3o=;
 b=lQHoNCrbpJc29Bs1yIcemWHOe1ZUcqX2xY9Vk0XcTIfuEJtxjVHwBa2V+NlIkqty5F5JQUrwL
 UQ1W5A4VTVlDMaCDdVW/yH1TOBcdQz4rO7+NTDlSLVAhbPtWAakVD5F
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

When collecting defrag targets we look up the next extent to check
whether it can be merged with the current one. On an extent map
cache miss this can require a tree search. The result does not
matter if the current extent can extend the previous target.

Remember whether the previous target ends at the current offset.
After the size checks, go straight to adding the extent if it
extends that target.

On a 4 MiB file with 1024 adjacent 4 KiB file extents, tracing a
defrag shows 2080 calls to defrag_lookup_extent() instead of 4094
across both passes. With alternating 4 KiB extents and holes the
count stays at 1536.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/btrfs/defrag.c | 53 +++++++++++++++--------------------------------------
 1 file changed, 15 insertions(+), 38 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index 32d4975874f2dd..a6a263281b3987 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -959,7 +959,8 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 	while (cur < start + len) {
 		struct extent_map *em;
 		struct defrag_target_range *new;
-		bool next_mergeable = true;
+		struct defrag_target_range *last;
+		bool extend;
 		u64 range_len;
 
 		last_is_target = false;
@@ -1019,6 +1020,10 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 						EXTENT_DELALLOC))
 			goto next;
 
+		last = list_last_entry_or_null(target_list, struct defrag_target_range, list);
+		ASSERT(!last || last->start + last->len <= cur);
+		extend = last && last->start + last->len == cur;
+
 		/*
 		 * For do_compress case, we want to compress all valid file
 		 * extents, thus no @extent_thresh or mergeable check.
@@ -1037,51 +1042,23 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 		if (em->len >= get_extent_max_capacity(fs_info, em))
 			goto next;
 
-		/*
-		 * Normally there are no more extents after an inline one, thus
-		 * @next_mergeable will normally be false and not defragged.
-		 * So if an inline extent passed all above checks, just add it
-		 * for defrag, and be converted to regular extents.
-		 */
+		/* An inline extent can be converted on its own. */
 		if (em->disk_bytenr == EXTENT_MAP_INLINE)
 			goto add;
 
-		next_mergeable = defrag_check_next_extent(&inode->vfs_inode, em,
-						extent_thresh, newer_than, locked);
-		if (!next_mergeable) {
-			struct defrag_target_range *last;
+		if (extend)
+			goto add;
 
-			/* Empty target list, no way to merge with last entry */
-			if (list_empty(target_list))
-				goto next;
-			last = list_last_entry(target_list,
-					       struct defrag_target_range, list);
-			/* Not mergeable with last entry */
-			if (last->start + last->len != cur)
-				goto next;
-
-			/* Mergeable, fall through to add it to @target_list. */
-		}
+		if (!defrag_check_next_extent(&inode->vfs_inode, em, extent_thresh,
+					      newer_than, locked))
+			goto next;
 
 add:
 		last_is_target = true;
 		range_len = min(btrfs_extent_map_end(em), start + len) - cur;
-		/*
-		 * This one is a good target, check if it can be merged into
-		 * last range of the target list.
-		 */
-		if (!list_empty(target_list)) {
-			struct defrag_target_range *last;
-
-			last = list_last_entry(target_list,
-					       struct defrag_target_range, list);
-			ASSERT(last->start + last->len <= cur);
-			if (last->start + last->len == cur) {
-				/* Mergeable, enlarge the last entry */
-				last->len += range_len;
-				goto next;
-			}
-			/* Fall through to allocate a new entry */
+		if (extend) {
+			last->len += range_len;
+			goto next;
 		}
 
 		/* Allocate new defrag_target_range */

-- 
2.98.0


