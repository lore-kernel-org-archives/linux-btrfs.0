Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797888111;
	b=1HZSDuCgmJmoYjYigkEIDtHB1XZ4C6tO/9QWx844PDL81MR5S4X7TrRLWRVhRc7pPhGM
	 59a/qcoxK+g3m6Vi28ZGauxOhALL4BkoPJDk9VebFUpkoaEHG7HCmwppu8dHFHNeLe+ua
	 npZoeS+HlvXxagRTBLkJTQmnXkPrkmrL8O1LO9cThnpkr+JOUIRcCvdb/4iuZtt4BRsc/
	 bM5dHr1erFqib/7UpOO+JDRdr6w4NJ3YAnmgcKlxmzIRdrh67oXep29seVVExb/RDq6qm
	 sZHgE0wZHIF5aLF5/ZQF5ooCx+xeh0biddPjZ1sDRIWx5pIoxzwae7MI7Bjt5UqvcmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888111;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sB1MwyJGaHGW2ClWcEEdUAUQ0JTSiXqKo7v8u1MRtyI=;
	b=MEkzAGg7GiRNkzqzNXay4A0R0BTTPOo5PtNPpi/2su5FTnRqgXM1GH9/ps+57hEpPjNT
	 VcShHjgLBbShMAdGQWurDi10bAZFxxbhfA+YEXXukT2saWwGnCLh2i6ROzTU7kXukZCuy
	 dGvK581GZJ3OEUQH9l60AzDm095eG+/7s4tUOPhLWZMr2GhDNAGFN0gEzAzcownHMaygj
	 e+Qznqgk6R5oei/GGro2dZyfMo1enecy/uTfjFoo/PqYAOFKljhfjeLn/+U2GKTGOFJAA
	 SMZ6WeScIZ7hLzrO5Qt0yC/hg8X7nL8vR/90IcSzk2LbWl80a0DRhDcSON/doWtdnkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnTSrliA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F2A606A333
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 21:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnTSrliA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797888111;
	b=fFvI+SYxnwl+3Xnhb33B1NIUlDDHRnLqVGeAsJfWrS5zolgpJeBq0sOO9dJxXeKw/ZqR
	 oj3djI03lT2w7dibbAZEp7IwqGgyYKCdex8886WpV9y/U4Mo+wI7dTWaAATymTQeevHMg
	 xE2kTNtXzTXA4XfM8FvgA8+aRVczS7k9Bt/BN5vii8CiFFRp4ixcaKKkWkw0ux1J+Vs/C
	 NNeuy02H9i80lywICm9FxVi8PNTvUmdb0aMtPsFoEsogCBpAsqgS0HjQWt8Oc0t/5E7n+
	 j8U1ReaWvge44LITn5fzle1ZiyjxJ9R1b408q01OH79l11j3a+rG0SZ+gcEuJf7tOtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797888111;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sB1MwyJGaHGW2ClWcEEdUAUQ0JTSiXqKo7v8u1MRtyI=;
	b=MXZvR5XZdOx4gtqABiexc4waTnUOAzhS9ETsj5NjitC/tG3sL7E+yGwpvRBWH7W34ZBJ
	 I3a67quXYBaqGdfzV8gvkZEiB6HcipbZI8ijjfROV/1qxyVZnClOK71zlok1PkJTN9XFO
	 W/1Ps4BD0bt6l16QbeINuuUX7Icq1oQ2yDDf+aMK9fzrCZ7gy2zrY04suCuEoWpu9267B
	 niUjEZ5UwZiEiM/Kkigeqjo4j9iiYGhAXObNHpv1OGmJ6zFUxgT/yqF3bd63YgPSrG+Im
	 CKRYXzlX8LAr1QvSl4UAuVd1ekVYzzoETfakPhhse2dAdELbYbtOQqSo8dIau+OBM/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1EDB91F000DA;
	Mon, 21 Dec 2026 21:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888111;
	bh=sB1MwyJGaHGW2ClWcEEdUAUQ0JTSiXqKo7v8u1MRtyI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bnTSrliARebms4apc6KWU1AuHx/p77oRQSuCGNqTnD46qmc+UsG3STm9VYzUX9t1T
	 WN0cFbjajT5Qi9aihjyxtaw9mqSDDsy0lGFLQ0DmgY1Ov0ftGOIi86rrzWUgugdj3v
	 /HvdUGxsQ5FkSmM1OphhVxyRAJrwyAke/d1d23e7KzlytDZ+ntjqbHq9cOFGh7JRNt
	 wOuCswqDcp1U5+lN02CSOW50igMfd0NE/x+JxuwE+j6bS3OG6LgNbecCc/pV0TDnhU
	 guv8e/Iql6vtRnLNJksb+o6aNL2Fga6jeR6HHCmG+1sepiX1nlKGElrQrq/1FIB86x
	 C3bGJIogxxNyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A8CF95646D;
	Mon, 21 Dec 2026 21:21:50 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 22:21:41 +0100
Subject: [PATCH v2 1/4] btrfs: defrag: skip the next extent lookup when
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
Message-Id: <20261221-perf-btrfs-defrag-series-v2-1-af971d47c46c@gmail.com>
References: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
In-Reply-To: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797888109; l=3943;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=cVcp0JGNA/y0paOKdrp6pa69bdscCXAAF5wQJCEj3Qc=;
 b=gO9MYCwUaFzJi8AYZJr4u1jmyDRQi+os3tVTtu3IG1XEdVaYbmzL5UHBdG9VOcBgKSL82uVB2
 AbjlYhPtZSpDkCu/nX2fMktE9lqK4E9k5Ht7hG3uYcwxh8TfQEueLWT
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
extends that target. Keep the early jump for compression, which
bypasses both the size and mergeability checks.

On a 4 MiB file with 1024 adjacent 4 KiB file extents, tracing a
defrag shows 2080 calls to defrag_lookup_extent() instead of 4094
across both passes. With alternating 4 KiB extents and holes the
count stays at 1536.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/btrfs/defrag.c | 54 ++++++++++++++++--------------------------------------
 1 file changed, 16 insertions(+), 38 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index 32d4975874f2dd..855f4b5ff17637 100644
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
@@ -1038,50 +1043,23 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 			goto next;
 
 		/*
-		 * Normally there are no more extents after an inline one, thus
-		 * @next_mergeable will normally be false and not defragged.
-		 * So if an inline extent passed all above checks, just add it
-		 * for defrag, and be converted to regular extents.
+		 * An inline extent can be converted on its own. If we can
+		 * extend the last target, we can also avoid looking up the
+		 * next extent, which may require a tree search.
 		 */
-		if (em->disk_bytenr == EXTENT_MAP_INLINE)
+		if (extend || em->disk_bytenr == EXTENT_MAP_INLINE)
 			goto add;
 
-		next_mergeable = defrag_check_next_extent(&inode->vfs_inode, em,
-						extent_thresh, newer_than, locked);
-		if (!next_mergeable) {
-			struct defrag_target_range *last;
-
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
2.56.1


