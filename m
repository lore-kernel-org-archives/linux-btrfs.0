Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847256;
	b=VdcJx0RwQ3vPIYrXzwXl5E78nGDs59dE9gI8lCTCWDj5XZsdhFk0nKVYdklBAUTmXXcD
	 Qb2SSjPh932gquGkfjvgRzS8ePBlyrypyie5cXWxiOxTexzdD4bQ1UpsqUrf8ny5HwMEm
	 /3x8S/JuoBL8CLYBr5Yg9H1Ws5Hzx26+iEBTb6qXA4hLJx7ZBwaTBl0OouOM5f1sjX0eu
	 790TRNkO05p7EW2cs8nLw5Ruco7ou90nBYNzQjlQ9YC9q4+CCyYHmUI6zLc4AHwSns8ZW
	 47yTvjy91cStalVCgUvlfhQKumChcK3acR7T+VqkbvY6UxZ4gl1Be6UsX2g82EEFRGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847256;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yQw6nvBNuEVE7wY+yeUPIeGLkYtfB+mPXYzx8NBdwJs=;
	b=mZL4XrG74O78nr1WQ6YtHJZWVD2xNazPOt5gzBzYnbssiaGetONGuh+i3JGPgRgXNo6v
	 Cq7wflcH5EfFH7w5+6IV8iMWODUUydhNYxYQJivfNE+gik7EtnZYUMLMT4ZGJr5G7c4rZ
	 cCQeH6ZTyxuDjytO26QjOLKZnBNCY9nSJX4N1ReUsTkPwmZP5UlhssjTCEdYE7a+PX8Nr
	 6nHysXfbYQIC2VXsBvUnSsq92RLNeuSETKWt8Yk2K0Pz+uIifC9sitB3+D4G8COL1Lzl5
	 aiohq6ajD5YOFVA25JO5ux5lhBB11Hv6bOzGr3ct21LwwZY6nQsFUp26nv3EcmcWp1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jcZJS1/c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35225606A31D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 20:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcZJS1/c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CDD1F0092B
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 20:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847256;
	bh=yQw6nvBNuEVE7wY+yeUPIeGLkYtfB+mPXYzx8NBdwJs=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=jcZJS1/cvumXxJRYpTj9xrHetFl8EdaVnff3afUqiY+X5k0DQgmxLmoopWjyyDcLj
	 RPumgzwanoas1s+rVucNsIQQYFBHY14L686SlEyPVl5yB9OLnXAdWblFF9h6BSbx6a
	 wQB3F2eDSgTkYAu4sJpN7R/kdmYvQFPQkEDpor54Eyw0eLOkK0cqKbkDlGOkyL5qXb
	 DPtYI+CtsaJ9VU/eaSHNppbWlhS/tJ/CnKw475xAWvcwl+1ubfz2HrjH2rj14jLion
	 yme++BOEOxtbk1VdZQzMALs9THsOBwzbSjQOS0FJGZy+bt3HZ3A9VCYcz4xl7lGalO
	 jpEdoJC4Jd3ow==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: fix stale PAGECACHE_TAG_DIRTY on folios straddling i_size
Date: Wed,  9 Dec 2026 20:14:10 +0000
Message-ID: <f1279d3c6448c76c7905420cf15b24eac4e44af1.1796847199.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <edd526b28cb923f36a076d732c79c3be643b2d15.1796844113.git.fdmanana@suse.com>
References: <edd526b28cb923f36a076d732c79c3be643b2d15.1796844113.git.fdmanana@suse.com>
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

That leaves a clean folio tagged dirty in the page cache xarray.

Fix this by doing the set/clear writeback on the last beyond EOF sector
when the folio is no longer dirty so that PAGECACHE_TAG_DIRTY and
PAGECACHE_TAG_TOWRITE are cleared from the xarray. Doing this once on a
single skipped sector avoids per sector writeback cycles (and inflated
writeout accounting) while leaving any in flight bios on earlier sectors
untouched.

Link: https://sashiko.dev/#/bug/linux-ad6f1458-05da-4397-9757-a54262aaf8b3
Fixes: 095be159f3eb ("btrfs: unify folio dirty flag clearing")
Fixes: 9b73625a4f24 ("btrfs: fix a regression where PAGECACHE_TAG_DIRTY is never cleared")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---

V2: Address Sashiko's review. Add Fixes tags and avoid doing the
    set/clear writeback for every sector beyond EOF to avoid the
    overhead (taking locks, inflating writeout accounting, distorting
    dirty throttling, etc).

 fs/btrfs/extent_io.c | 32 +++++++++++++++-----------------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 38fc842e5975..47b7d80b880e 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -1915,13 +1915,14 @@ static noinline_for_stack int extent_writepage_io(struct btrfs_inode *inode,
 						  loff_t i_size)
 {
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
-	bool submitted_io = false;
 	int found_error = 0;
+	const u32 sectorsize = fs_info->sectorsize;
 	const u64 end = start + len;
 	const u64 folio_start = folio_pos(folio);
 	const u64 folio_end = folio_start + folio_size(folio);
 	const unsigned int blocks_per_folio = btrfs_blocks_per_folio(fs_info, folio);
 	u64 cur;
+	u64 last_skipped = U64_MAX;
 	int bit;
 	int ret = 0;
 
@@ -1955,7 +1956,7 @@ static noinline_for_stack int extent_writepage_io(struct btrfs_inode *inode,
 			struct btrfs_ordered_extent *ordered;
 
 			ordered = btrfs_lookup_first_ordered_range(inode, cur,
-								   fs_info->sectorsize);
+								   sectorsize);
 			/*
 			 * We have just run delalloc before getting here, so
 			 * there must be an ordered extent.
@@ -1965,7 +1966,7 @@ static noinline_for_stack int extent_writepage_io(struct btrfs_inode *inode,
 							    cur - ordered->file_offset);
 			btrfs_put_ordered_extent(ordered);
 
-			btrfs_mark_ordered_io_finished(inode, cur, fs_info->sectorsize, true);
+			btrfs_mark_ordered_io_finished(inode, cur, sectorsize, true);
 			/*
 			 * This range is beyond i_size, thus we don't need to
 			 * bother writing back.
@@ -1974,7 +1975,8 @@ static noinline_for_stack int extent_writepage_io(struct btrfs_inode *inode,
 			 * writeback the sectors with subpage dirty bits,
 			 * causing writeback without ordered extent.
 			 */
-			btrfs_folio_clear_dirty(fs_info, folio, cur, fs_info->sectorsize);
+			btrfs_folio_clear_dirty(fs_info, folio, cur, sectorsize);
+			last_skipped = cur;
 			continue;
 		}
 		ret = submit_write_sector(inode, folio, cur, bio_ctrl, i_size);
@@ -1983,23 +1985,19 @@ static noinline_for_stack int extent_writepage_io(struct btrfs_inode *inode,
 				found_error = ret;
 			continue;
 		}
-		submitted_io = true;
 	}
 
 	/*
-	 * If we didn't submitted any sector (>= i_size), folio dirty get
-	 * cleared but PAGECACHE_TAG_DIRTY is not cleared (only cleared
-	 * by folio_start_writeback() if the folio is not dirty).
-	 *
-	 * Here we set writeback and clear for the range. If the full folio
-	 * is no longer dirty then we clear the PAGECACHE_TAG_DIRTY tag.
-	 *
-	 * If we hit any error, the corresponding sector will have its dirty
-	 * flag cleared and writeback finished, thus no need to handle the error case.
+	 * If we skipped any beyond EOF sectors and the folio is now completely
+	 * clean, do a single set/clear writeback on the last skipped sector so
+	 * PAGECACHE_TAG_DIRTY and PAGECACHE_TAG_TOWRITE are cleared from the
+	 * xarray. Doing this once on a single skipped sector avoids per sector
+	 * writeback cycles (and inflated writeout accounting) while leaving any
+	 * in flight bios on earlier sectors untouched.
 	 */
-	if (!submitted_io && !found_error) {
-		btrfs_folio_set_writeback(fs_info, folio, start, len);
-		btrfs_folio_clear_writeback(fs_info, folio, start, len);
+	if (last_skipped != U64_MAX && !folio_test_dirty(folio)) {
+		btrfs_folio_set_writeback(fs_info, folio, last_skipped, sectorsize);
+		btrfs_folio_clear_writeback(fs_info, folio, last_skipped, sectorsize);
 	}
 	return found_error;
 }
-- 
2.53.0

