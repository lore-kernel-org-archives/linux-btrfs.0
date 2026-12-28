Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798491995;
	b=I3NhS9Qei7igW2LZAMOarSJmG2aeL8aOYpIRYTS2RgE/qpX/fvYVHb9aPbqNmPLWRdfN
	 dLAwY1AtWM0o06apdnR8iwM21ieGhAGzyWTATIgua2S+zu+rcDpsQPwUzqZof40jNWsun
	 6kmU06yfvP0n0TpwDcgTsal4WdiRHXz/re09yKzPJpFjzbnaBSuoyGSpVzR/I3AQ0sBz2
	 H1oPt07y/U+vdFS+Gk/9e3of7hnYM+gft79Gx0cT4g2+3NLiXAej3Xipd40x5yvHA3Ivn
	 JD8nS6A5N6XMCMcv2otYiFWkQ5XB9F4esrnIb0Dd+MATTIQmnxTNw3S6wFb9twIhNcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491995;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=44syumi7K77wRI031lUrOCevCHX1i+PydPRM/FQaMK0=;
	b=CgJ8oJP2tik3fKw/9Ds3o4TzPO91rfE/9bGli/lrf8ZW+wS2HXTGpgcF3qVWQGJKvOl/
	 /WWbsy9F1ANRg0sMLwlc4Bxoi+o4SxcGK5UIq0W/YO3nED23FK+mY6DeelTmRCZAKxIZh
	 bb+FWpmDIaCYcPA+8eV1wM8isy+2i16ZBLaCGoilx9LpnkQ9++sJTMCQDh8IgN9jQJywa
	 ESyTrxxvzbA4zlMb4dQZLnTMFhbcaGdTAml5j7500Aazmo79q9jws2TNxRr2PmaF5QsIa
	 2FiFO+eSH1z8snQ56Zw2Kn4wn5/9KEronnft0SBwKW261bM3rSr4sJsW88KfDtSMcXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPXUHimu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844C6606A68C
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 21:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPXUHimu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798491995;
	b=KtXEucn8SQ9vBuR5Vc0BUokkDbjC1oOgisry+GN0gou3dlHfyMpdI00+ZL0bhuIgu9OG
	 hTdLdoyL7pvZa3jjDYNGq82acYgKWWJfEGDvOXz0tWvmbhYrSegC6MO2vjUWCodxLvAcN
	 asYcn2wLDHhWTdChULy7OQBOmqnTUPQkxSDlBv5hnIqXdfD/R5EWN9UUGLPG2rcBw2cWS
	 eLieO/7PP6BhnLt21VqnQQCcSTQKwgAwes3TAW5/7L71CdzpSJf5AjOJluuzlsJWAeo3j
	 iym2N4ec0poctRwzB053eq90GSJ41KDhsAeBw6dBi2eli94VR3GXocIqeKW4dD/77dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798491995;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=44syumi7K77wRI031lUrOCevCHX1i+PydPRM/FQaMK0=;
	b=oERTz3k5f9PEEATL5UrQG0UyI8tSPaP3K/Pbkv7p140jnqTayPP4A6GH4dCT65IOzIVO
	 mPJ7LOVvf8cf5Ej58lK7iYIjjcQOSvqK7nagEvKmBiITiFTaRWidHybFtb4uzC6oZ6+Zs
	 9OwgjL1eLbZhmFnrXAvB2wA57KHSw+7tX+HneB+l4UeK4P1WvpUYpBJwa9rw4l7RqFfn4
	 CEjho3sKl3ikVj813dfDBlqtsihMcFg97plM6mHMSBJt69tEafkNTAdHumBKKQFS5ntHW
	 dI27wUiqO9vrtaYwKIlhiFFeV4xOULGqRQhW3DDPEW/eP4O9wCuUBpYloIdKrLX4weg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA31C1F000DC;
	Mon, 28 Dec 2026 21:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491995;
	bh=44syumi7K77wRI031lUrOCevCHX1i+PydPRM/FQaMK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gPXUHimuFVsCO5+c/aTLkOYjy41hxtiLkgTG7C2GWGcQ77dGGnrK16l8lxudDcMMs
	 KXNx671LgZB8iY5rqOmN3ZmdAS/l/7K4pacFYr/RGKixsg5itGnrAJ9Affoyxnko1+
	 +raZJgjkzXOIhGA6Bzk59levK0FRSDmPqQleQbi7W3gPmarRhfVQOWvq+UNHRuT8px
	 5s/lfjmNg6qws6QLEhtwlOJzGsUTw/QEkiKFC6o/qBdg2RmUi6jWRPuRDPeP8eJ7FO
	 q2Dtj/1JYXzlUotb0Pi/vdmvAWxrpF8LFCSEOoN9/EaFbVYYorX6ciAeJkUJ5VgPqo
	 zKOnCHksJAwlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 32C8358492;
	Mon, 28 Dec 2026 21:06:34 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 22:06:28 +0100
Subject: [PATCH v3 3/4] btrfs: defrag: skip readahead until the first page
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
Message-Id: <20261228-perf-btrfs-defrag-series-v3-3-3e1332ffd9fa@gmail.com>
References: <20261228-perf-btrfs-defrag-series-v3-0-3e1332ffd9fa@gmail.com>
In-Reply-To: <20261228-perf-btrfs-defrag-series-v3-0-3e1332ffd9fa@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798491992; l=5096;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=GWCSLr97PeNX3cudION0AkzDxbp6HFpsakKIzYugpPk=;
 b=Mx9vx4VcR7tmVJPcnUPqdagqZqcxH5qqcNDfCuokYVH/Mrfa49/CwzbH+qmlW8EXihZ20aL4P
 NQCtfGckAwXDTrtC3SaXbqI9iZl53W1ARgahK8J4I4hwgaY5is1+E4h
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
the next window while processing it. Only check the cache when
readahead is enabled and userspace starts at offset zero. Later
ranges may continue a stream started by an earlier ioctl.

On a cached 32 MiB file with 64 KiB extents, tracing shows one
page_cache_sync_ra event instead of 128 and no block requests in
either case. The lookahead goes past EOF on the last target.

With the same file initially cold and a separate ioctl for each
256 KiB range, tracing shows all 128 calls to page_cache_sync_ra
both before and after this change.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/btrfs/defrag.c | 62 ++++++++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 52 insertions(+), 10 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index 824930ebce29ba..dd9090064ef79a 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -1236,8 +1236,47 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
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
@@ -1278,10 +1317,7 @@ static int defrag_one_cluster(struct btrfs_inode *inode,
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
@@ -1326,6 +1362,9 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
 {
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	unsigned long sectors_defragged = 0;
+	struct defrag_ra state = {
+		.ra = ra,
+	};
 	u64 isize = i_size_read(&inode->vfs_inode);
 	u64 cur;
 	u64 last_byte;
@@ -1339,6 +1378,9 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
 
 	ASSERT(ra);
 
+	/* A range starting later in the file may continue an earlier read. */
+	state.check_cache = !max_to_defrag && !range->start && ra->ra_pages;
+
 	if (isize == 0)
 		return 0;
 
@@ -1418,11 +1460,11 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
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
2.98.0


