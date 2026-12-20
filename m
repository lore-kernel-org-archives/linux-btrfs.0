Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755330;
	b=jTg8IrHN2RAkWXsGEoMPwh2pHCBcWWCTeOTf/c/GRGSao4tHxWwfj98KVdOiQZD172Y+
	 NO/lBcbqFW/G1Mjd2WsRpoWrEPhYBiHeppehcQNGrtl25k62dwCa3P6Tt2yodSMRZUJEK
	 SXKJcJAzHummA2hk1jmHakAP36lo5Z+lBbWx7fKRMB/fuwuAOjgp4S1LsKnM5dvs6WSU4
	 Q9q4lHCCKsai4Rymh/ziGkYaBjR4s3vRwt9nqbEUUfBXZjiyrWD5aG8SvpHheYK6LBugN
	 tpgCsikLWtaNkgxtlqdJP4B6XHIEpu7HBT01moSB1xtrD9FnSWd3TC6A5ckbs1sRg3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755330;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8fBEQk5+QjguETcSP+susF2A6o1ufSU208Be9ZS50bs=;
	b=AMh+xYEWADMw+KJOf8pEiDlPJYdWbkMoNTM0YrbMSpgOcD0iK/p0OOyF8i0HhX2X6Zbv
	 zO7XRwQAzp/HCn23xHr5tXgkMUMZ0cG6wjEDXKM+mkpI2Bzh9jUBbPXQUeaU+ClPTR5ks
	 RztrHSYEnL/dbNklqhfNuXxsPBDPeqWdnkBqq6+zUklwrnkOhFSN0L1d5l32Aq75tvAlW
	 2xul/9VDtThGC49vGzYVETf6vSKHi7GlLGjkbxwX9f6X6QUXtToyb/ggBJVEIKR5N749b
	 GnLM3gCdWE+jHQlwM5oK5ZFXvRk7WKO7gZSqD67UjV8Dom0zQQzHA9ZFeeN5NwikWZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8aUyflF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F534606A325
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 08:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8aUyflF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755330;
	b=0Lm7VmAv+/k7iWQWPfE1Bff0FVKLP2CLDKF3MoxVgU8pojKe0pDNolzjKn5o+GXacOrf
	 B2Gwk0zyE9OfJLczQ7igCKqejynF32bEmCUfXhewumwH7dlZ6QhMy0U2Ugv1/ndlKdJaj
	 l3vq3Qs4VgEfI0LDqEcmrKAgtL3Efhl3Vc1eZ9VfwrN8Nv1CuYGd1NYJKifh261+RS9Uo
	 MpPngI4BhQzgqhb924wP38XlGBQs09wgymYJAMpoSTNdx37WAUtCq15+9AA3BzN42SEm4
	 l6ENGrvG9XFYDXlOD59FHtQTVqzvLLPhAx4BWG1vWMGQNaC8viFb9x5+lXbRki7QqTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755330;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8fBEQk5+QjguETcSP+susF2A6o1ufSU208Be9ZS50bs=;
	b=DGeEqiTqBNoW43fOKea+uhpmgGqvfoCuAO32U7QWGd6mw+9pzvBq8IUflbmQdO9JbrKw
	 QSjYH3l7tL8IXw62vEBKUaKQtSp++SJkonmdrgiBEEj1K5lOFEwXFRyle2DAnlYWJUTA+
	 RHEhJjFyqsh9oL3G2SzwbcJIlil9UTdj/66RxEYVZDV8RA9Wq1JMRcVziO8F6guZ94RkL
	 p6ryMYIvBZ2TmgRRd7uaejFJwLLE78YR9rnGN1fk0SmQOHL5ZGiu3Nf4x2Y/OQ9gn+/yn
	 daFfo6jsU3/CJuAgNriTRfrbu2H+0cYxMsUY6jx9L6rr8BUnO9xXy/uLp4kS2vfqAGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A99B01F000DA;
	Sun, 20 Dec 2026 08:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755330;
	bh=8fBEQk5+QjguETcSP+susF2A6o1ufSU208Be9ZS50bs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e8aUyflFc3kZFfL6wdjDxF15beykRUHZPslWXkO4PYJnoT2gqYmaTp9TUR5IyUX0u
	 e6Oofz2P4vwWj7Uxp4iHI/b13VwjNoGX4/bjQizmYj6Kz2e8Di5uJ2pXZYbobwv02I
	 POThGw2yqpwNS21FUSphT6LTHJ++s3n+i19omasfRNO1drNd1v2tars6UuP6uWS8Cm
	 tH80yh7RVDXdZ/YSW+uFFhyFJ7CklSnudCahsGpEpzIGVmjkNHjnyOZXv1ZE8rmbjb
	 mU/4ZIjaYeiOEQ2A6jHD/YSyTrUG579l2aIfDRvu+9+YPYSPJKxMVzqKXqKfSTPx6W
	 AuGH9R9lzRAQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2FDD955B92;
	Sun, 20 Dec 2026 08:28:49 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:25:49 +0100
Subject: [PATCH 1/4] btrfs: defrag: skip the next extent lookup when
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
Message-Id: <20261220-perf-btrfs-defrag-series-v1-1-bfb7b5e7c95e@gmail.com>
References: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
In-Reply-To: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755328; l=4563;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=z1yXc6gFCt3wd6Hx3YgLLJr3MfgQqKb+oirR6d7/8UI=;
 b=S1DHNcOrvsHlA8Mw+oL9IV17kT4+3C6a0+W2rt+X3x2aLS4axi/wxueLfv1hYubRucCkQLUuc
 mJwnbDpb8n5CQTKee50Fx/KOdBt+g8GePxp1l3ZawasGBglp9QDjBV1
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

When collecting defrag targets we look up the next extent to check
whether it can be merged with the current extent. If it cannot, we
still accept the current extent when it extends the previous target.
On an extent map cache miss the lookahead can require a tree search.

After the size and eligibility checks, extend the last target first
if it ends at the current offset. Only check the next extent when
starting a new target for a regular extent without forced compression.
Keep the locked recheck and update last_is_target on both paths.

On a 4 MiB file with 1024 adjacent 4 KiB file extents, tracing a
defrag shows 2080 calls to defrag_lookup_extent() instead of 4094
across both passes. With alternating 4 KiB extents and holes the
count stays at 1536.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/btrfs/defrag.c | 77 +++++++++++++++----------------------------------------
 1 file changed, 20 insertions(+), 57 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index 32d4975874f2dd..435d547250d4a3 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -959,7 +959,7 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 	while (cur < start + len) {
 		struct extent_map *em;
 		struct defrag_target_range *new;
-		bool next_mergeable = true;
+		struct defrag_target_range *last;
 		u64 range_len;
 
 		last_is_target = false;
@@ -1020,70 +1020,33 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 			goto next;
 
 		/*
-		 * For do_compress case, we want to compress all valid file
-		 * extents, thus no @extent_thresh or mergeable check.
+		 * For compression we want all valid extents. Otherwise skip
+		 * large extents and those already at their maximum capacity.
 		 */
-		if (do_compress)
-			goto add;
-
-		/* Skip too large extent */
-		if (em->len >= extent_thresh)
+		if (!do_compress && (em->len >= extent_thresh ||
+				     em->len >= get_extent_max_capacity(fs_info, em)))
 			goto next;
 
 		/*
-		 * Skip extents already at its max capacity, this is mostly for
-		 * compressed extents, which max cap is only 128K.
+		 * If we can extend the last target, there's no need to look up
+		 * the next extent. On a cache miss that requires a tree search.
 		 */
-		if (em->len >= get_extent_max_capacity(fs_info, em))
-			goto next;
-
-		/*
-		 * Normally there are no more extents after an inline one, thus
-		 * @next_mergeable will normally be false and not defragged.
-		 * So if an inline extent passed all above checks, just add it
-		 * for defrag, and be converted to regular extents.
-		 */
-		if (em->disk_bytenr == EXTENT_MAP_INLINE)
-			goto add;
-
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
-
-add:
-		last_is_target = true;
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
+		last = list_last_entry_or_null(target_list, struct defrag_target_range, list);
+		ASSERT(!last || last->start + last->len <= cur);
+		if (last && last->start + last->len == cur) {
+			last->len += range_len;
+			last_is_target = true;
+			goto next;
 		}
 
+		/* Inline extents can be converted without a mergeable neighbour. */
+		if (!do_compress && em->disk_bytenr != EXTENT_MAP_INLINE &&
+		    !defrag_check_next_extent(&inode->vfs_inode, em, extent_thresh,
+					      newer_than, locked))
+			goto next;
+
+		last_is_target = true;
 		/* Allocate new defrag_target_range */
 		new = kmalloc_obj(*new, GFP_NOFS);
 		if (!new) {

-- 
2.56.1


