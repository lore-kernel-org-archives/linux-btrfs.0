Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798491995;
	b=nOeqqAALDG71pjY6+wUYK5CQ9RsypkGhOZuj1inLRAFzVV955PN2tWcWD2PdviKuk09M
	 ZNnaOpFwUu7fvcYDvNYKfHnPYMwfiqdcqhx6yU4L2kZaHwQhmdLWjXtvPga6k8Q3hkhuK
	 fgaDyWI6Uwu8/Xjs3sK/CCnrHJYE+YyfSXxDKF3UZQm6gtNY5dQXo2NtKj0gtDRHhh1gp
	 97A9rtXZV56yQkRrao+e0cuL0Gv1gw6m8PrMKLDUjnBvByUQUH6GjxUcmX5FTNvCF+TMA
	 ++3tNO+GaSdn72a6vunpFJFYj/nhLhWoK1zfR++iQzKlnCXIK6OWOWZObaEtd4B8/8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491995;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xumu5nyb0veooKNUaDHcaFVy2Bbzit2XI1UWANGBBkY=;
	b=i3kLQ6VV9Tx2zCfuVaxtadf6JOlSNNv/oxTa4f0/DPBXmrbyzoE12/9b09Vea2sLIYWT
	 TahkoGhTlwjwYOhBQ2JLfKR5yjGJkgRuqLXxRnfjXUYghhPGFz3YajZtlOc7USct8yfMC
	 /pMsyjX09++qIY/SRgfBWWO/imwxnPyIhINr4fpHQNaprpM9sYCivEpvrW+qHU8Maxig4
	 nXgMlbHNOwr2ifbL66vZV2jzJTRcq9mBIxCJpVpCtdJBO+QOflwHzETdi3XT+RrduCktX
	 dV6ibZ3jynGT6UCe7opLi8I3wRwd/Ihsfk8w9CUXQ/N1q+J606xsvLUOKzbMJ4InvLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6RFXJ22;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7230D606A68A
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 21:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6RFXJ22
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798491995;
	b=0oc8cRViK0gNbTrxYekISHJpI/iu+2wyGkBcS2LYBFvo2IhXvQlpTW4dJLLIp4tA+FQv
	 XHRij7XLGuOcEcdSIFH4oti4jrlnIjTIUJX9UAnCBXjmYoX2MveeRdf7564GY3Fqo8ikS
	 +Dzr7knymFPyX6XT8XUYh4W6+NN9S3GU5zU5E5RNjhWfql1EGrY2ZaE/baFdsB88i7SGs
	 qWWiXC9FZVTKgo8Sj3sqdB9WsbSuAoxatxwCpGWGiMdSLu+p56n49Sd/FIYjZCGYxL9nd
	 l+36nLXTHMZjMMiq7YvksfgXCHe+Z1qTNI4nuTVSUmCHTH++1ErQ4YzMJR+oRfO6hrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798491995;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xumu5nyb0veooKNUaDHcaFVy2Bbzit2XI1UWANGBBkY=;
	b=goBlkpoadp5oxJCGeGz0dl7cfgtHRGLP18ENdPWQ3Tj/F0i3zYh9Uj/fL4Og4SdCP/BW
	 0j+oX4UIWfRceUhrlMzPKaEVQ/mGELwc6/oQ31yOYVQRBsnx8tEj0BmSB/DG5fn6/WIL9
	 odZ53mRMn7aiep0ABqyDakABcivFpl7xKjgrRPPAFB34gASr1KnoFgeihSKDT93M1a3DJ
	 YrMI0mhTJqiTqoxT5reO0wzgFzJCeO5BMwQ2DHQVf+Sg7JgtoAoCBDUEgexjD1b5H99JI
	 gUnLiw/zmDUjhk01Yx8IJJWOVppyIdg5OXfE1czRyWiVNDvzFmgQrsOpxNwTUwKkJzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 680CD1F000DB;
	Mon, 28 Dec 2026 21:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491995;
	bh=Xumu5nyb0veooKNUaDHcaFVy2Bbzit2XI1UWANGBBkY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b6RFXJ22k2reiwcKKp2ZtybEpBgMQqbK7/VghlhpmcKTwdMJjMZAfHlgeQflrcfgi
	 JPu/qzEgK58YOpxifYZbmIQAsXauwazfwKTuCH/rQL4JrqYD1/rCs6C/pQY0GHwW04
	 IIlTK6VZlUP7bPqgMeWym65UkRrMRajH1FMnM9GRZKQkztvlRp9HVF8+jeJRZGGZbG
	 ac/CyLhfiJIzrRu78uUZkS/E4T611K5oI4v0AQmzfv2mfhP7RmNa4KrdxAjI5xp0of
	 3po25j096pvxWrVxz6gxhYQWc1Q6wAjfnfrfxnE156nC1+wKJ5i1eRqdu39wNGcZcl
	 aiz+is/sS/CqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E63625848E;
	Mon, 28 Dec 2026 21:06:33 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 22:06:27 +0100
Subject: [PATCH v3 2/4] btrfs: defrag: reuse the extent map from the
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
Message-Id: <20261228-perf-btrfs-defrag-series-v3-2-3e1332ffd9fa@gmail.com>
References: <20261228-perf-btrfs-defrag-series-v3-0-3e1332ffd9fa@gmail.com>
In-Reply-To: <20261228-perf-btrfs-defrag-series-v3-0-3e1332ffd9fa@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798491992; l=4384;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=4J8fBzRWrLIKoiqYB4weCquxMKPNvNOpN06a2a8+/Zg=;
 b=0f5cQhhkppjsYCuowLrVOgmDo/Gf8fG4Hq6GWX1/tnS0ODn7d17F9Tn10MOGzSl00mTd9NP7s
 U/xNyVOL8O3CXrY0CLxu0M9PNxinBcJcyfAJdTW9GBZtj8iATk7KjOh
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
 fs/btrfs/defrag.c | 54 ++++++++++++++++++++++--------------------------------
 1 file changed, 22 insertions(+), 32 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index a6a263281b3987..824930ebce29ba 100644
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
 
@@ -1049,8 +1033,13 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 		if (extend)
 			goto add;
 
-		if (!defrag_check_next_extent(&inode->vfs_inode, em, extent_thresh,
-					      newer_than, locked))
+		end = btrfs_extent_map_end(em);
+		if (end >= i_size_read(&inode->vfs_inode))
+			goto next;
+
+		/* Keep next_em for the next iteration, even for a hole. */
+		next_em = defrag_lookup_extent(&inode->vfs_inode, end, newer_than, locked);
+		if (!defrag_check_next_extent(fs_info, next_em, extent_thresh, newer_than))
 			goto next;
 
 add:
@@ -1076,6 +1065,7 @@ static int defrag_collect_targets(struct btrfs_inode *inode,
 		cur = btrfs_extent_map_end(em);
 		btrfs_free_extent_map(em);
 	}
+	btrfs_free_extent_map(next_em);
 	if (ret < 0) {
 		struct defrag_target_range *entry;
 		struct defrag_target_range *tmp;

-- 
2.98.0


