Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844752;
	b=szvG56DnrsxRc4XvN5Atd9/p1WbwkATa/2h2nGaI7pEUvWnRcmgwwo+O8f5l07YUwz0w
	 NrDPB21Ge1mbKdRErEUMU/R43LFOElbdayAdwydOmw27ILZ8Rz88+rjPLATNBubemmGwe
	 QDUoWKsp9SiAj+1M7qeve9+mNPSEs/4JECgojU+y80Vr3f/I486jZ2/uHAmcphdV0f+HB
	 h3zq5alyrWGO6ZV78WYzNhqoaoMBqKBrc365yUxvWfni+JVHA2/q9T311ypieu38FAfKh
	 yaNlDFRdR1epstSxOrZDXHkhNYDph6JY1LptTtapgyPxOSVXdb/GmzRk8DIcKqmcDyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844752;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XnfprqJM6yeOgzkzQw2oYBQgfHxBbL+n77MmCAjU2RE=;
	b=iEj8wJooaNF8J8G29weQ1vHejj1hgyt7m3Ty2G+QFwLmFwkSM/KEKk72hyuaJxpVEYjZ
	 2K6Rl7c0MU8nmr7kq35zQ3EPZlkAyS0aF8mafnEwFspEHkG+YbOudZTIf27fgGqT2huIl
	 49MyaP+4hXHsBPAPCfltfv5kC5LHoUNImX8FvTvXsYyJ+SZkMxe0lHICE1+9tyk/QvXQg
	 iqdSLR2+pNbayu8JPxl3DrUCL23vwtaUHzaRP0CIOjgIQNT+7ZjijLUKCVNVQHMbOwed+
	 IuGGRKORHLK3wkjuF9HipU9jLUm7q0Yz3ursH8z3RoIcLOC6Q5hEr39W0RKNEvAV0vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVdwGDX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC1E606A31A
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 19:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVdwGDX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5E881F0092B
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 19:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844752;
	bh=XnfprqJM6yeOgzkzQw2oYBQgfHxBbL+n77MmCAjU2RE=;
	h=From:To:Subject:Date;
	b=OVdwGDX9KhX1cA5aEbYIW8g7rPNGzfJ1VmBqvaImpZ3jzbvQdl5ZddXHF6euA64Eg
	 5gDFaUQLH6mjNgco80MgnEjzYM5CFjD50sM1fvwIEQTb4psYc0Qp7okQKIgxRBRN0o
	 ByIFh42gcCFvggO+PJfe7DTitXjfY466UQeFHOFrDGoKGmH/sO9y+AcQtfeE2Vy+VQ
	 aRSbyL7XTnbAVZeOgQS29cgD+MA2Bb8JzafELmB/D13LDT+YEBIUDinJKCyhFCNbBV
	 R+1udJ7m69NhgGSferkrwvotkcBxCb56TStz4luaw45AcGEKhGoelwTILZGHPTc5xR
	 1TJn0t5BQlGsg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: fix stale PAGECACHE_TAG_DIRTY on folios straddling i_size
Date: Wed,  9 Dec 2026 19:32:21 +0000
Message-ID: <edd526b28cb923f36a076d732c79c3be643b2d15.1796844113.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Filipe Manana <fdmanana@suse.com>

When extent_writepage_io() writes back a subpage or large folio that
straddles i_size, sectors before i_size are submitted with
submit_write_sector(). That clears their dirty bits and calls
btrfs_folio_set_writeback(), which leaves PAGECACHE_TAG_DIRTY (and
PAGECACHE_TAG_TOWRITE) set in the xarray because the beyond EOF sectors
in the same folio are still dirty.

When the loop reaches those beyond EOF sectors, it only calls
btrfs_folio_clear_dirty(). Since "submitted_io" is already true (or
"found_error" is set if an earlier sector failed), the trailing
btrfs_folio_set_writeback() / btrfs_folio_clear_writeback() fallback is
skipped:

    if (!submitted_io && !found_error) {
        btrfs_folio_set_writeback(fs_info, folio, start, len);
        btrfs_folio_clear_writeback(fs_info, folio, start, len);
    }
    return found_error;

That keaves a clean folio tagged dirty in the page cache xarray.

Fix this by doing the set/clear writeback directly on each beyond EOF
sector right after clearing its dirty bit, and remove "submitted_io"
along with the fallback block. This only toggles the writeback bit fo
the skipped sector, so in flight bios on earlier sectors are unaffected.

Link: https://sashiko.dev/#/bug/linux-ad6f1458-05da-4397-9757-a54262aaf8b3
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/extent_io.c | 34 ++++++++++------------------------
 1 file changed, 10 insertions(+), 24 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 38fc842e5975..ba3a71df3ff3 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -1915,8 +1915,8 @@ static noinline_for_stack int extent_writepage_io(struct btrfs_inode *inode,
 						  loff_t i_size)
 {
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
-	bool submitted_io = false;
 	int found_error = 0;
+	const u32 sectorsize = fs_info->sectorsize;
 	const u64 end = start + len;
 	const u64 folio_start = folio_pos(folio);
 	const u64 folio_end = folio_start + folio_size(folio);
@@ -1955,7 +1955,7 @@ static noinline_for_stack int extent_writepage_io(struct btrfs_inode *inode,
 			struct btrfs_ordered_extent *ordered;
 
 			ordered = btrfs_lookup_first_ordered_range(inode, cur,
-								   fs_info->sectorsize);
+								   sectorsize);
 			/*
 			 * We have just run delalloc before getting here, so
 			 * there must be an ordered extent.
@@ -1965,16 +1965,18 @@ static noinline_for_stack int extent_writepage_io(struct btrfs_inode *inode,
 							    cur - ordered->file_offset);
 			btrfs_put_ordered_extent(ordered);
 
-			btrfs_mark_ordered_io_finished(inode, cur, fs_info->sectorsize, true);
+			btrfs_mark_ordered_io_finished(inode, cur, sectorsize, true);
 			/*
 			 * This range is beyond i_size, thus we don't need to
 			 * bother writing back.
-			 * But we still need to clear the dirty subpage bit, or
-			 * the next time the folio gets dirtied, we will try to
-			 * writeback the sectors with subpage dirty bits,
-			 * causing writeback without ordered extent.
+			 * Clear dirty and do a start/end writeback cycle on
+			 * this sector so that if it is the last dirty sector
+			 * of the folio, PAGECACHE_TAG_DIRTY and
+			 * PAGECACHE_TAG_TOWRITE are cleared from the xarray.
 			 */
-			btrfs_folio_clear_dirty(fs_info, folio, cur, fs_info->sectorsize);
+			btrfs_folio_clear_dirty(fs_info, folio, cur, sectorsize);
+			btrfs_folio_set_writeback(fs_info, folio, cur, sectorsize);
+			btrfs_folio_clear_writeback(fs_info, folio, cur, sectorsize);
 			continue;
 		}
 		ret = submit_write_sector(inode, folio, cur, bio_ctrl, i_size);
@@ -1983,24 +1985,8 @@ static noinline_for_stack int extent_writepage_io(struct btrfs_inode *inode,
 				found_error = ret;
 			continue;
 		}
-		submitted_io = true;
 	}
 
-	/*
-	 * If we didn't submitted any sector (>= i_size), folio dirty get
-	 * cleared but PAGECACHE_TAG_DIRTY is not cleared (only cleared
-	 * by folio_start_writeback() if the folio is not dirty).
-	 *
-	 * Here we set writeback and clear for the range. If the full folio
-	 * is no longer dirty then we clear the PAGECACHE_TAG_DIRTY tag.
-	 *
-	 * If we hit any error, the corresponding sector will have its dirty
-	 * flag cleared and writeback finished, thus no need to handle the error case.
-	 */
-	if (!submitted_io && !found_error) {
-		btrfs_folio_set_writeback(fs_info, folio, start, len);
-		btrfs_folio_clear_writeback(fs_info, folio, start, len);
-	}
 	return found_error;
 }
 
-- 
2.53.0

