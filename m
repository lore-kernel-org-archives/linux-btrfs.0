Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260628;
	b=NASGjvlnsebAz8id3HBOV9bfKkOOLEVsqAGYG7aySyLLR6O/GKnWBnTIXkzZcFoneMz6
	 Q8KIed28rQm6xmkn9ZJoJ+sKRSeCb4NEF2HF/aZRVrslKIuUb3cfg+iYYz4GEIysq6TXu
	 DYiB0ps2hhrFH1hQDrSx6mvKbqtszBu/qPar+2Ixn6QuGz32kvTDkzI+EamsxN2MZ9z6x
	 ZmHiWkDHB6eWviJ6GrUFMJUvYZmi0mtwxDBVSPyGa77+BSh911riy9fQ7tqijk0qM2+DS
	 tmWrgZ53FIayLM1tipv2Jq8fWt334TMeJFR5FGigrvV+Ea4sXZ5Isc9BlNu3rHRw50A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260628;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D2j1H5yVL+miQPfAx+K5Wh6HUqjcdpfgQqhATGJfDdk=;
	b=x1dYie8DojzR11zKV99Fkcbszm+RRA28FXNROB0T7A1xJQb4d6ljsAv3vDJsXiWKS4Ct
	 oFKC1RWlYOyabm3sQ+nSpU3us6fQhmdPSnmNSe2HSZePGZQNYp4EggvZqIGyqBC2mr4TV
	 XH2ubE+soTdnrQbp77oki45TnnKT6yGWDCO4Q655ZDVSMWp5Pnd90HevxCmxaip4DNjYC
	 7iwYEoRyvUjG6oid1+8U5gOmcIuB3L2tYKHBIYy7isA6/VpYQRIQfQfrwNGyCN6RMjl2n
	 X6HR+W7047gPMrZF5u212f58WO/SyrkKoex0a1XDRQU5Gl5BcP+UaS2QnTfFLZNuiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zifsx7gg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2131606A68F
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 15:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zifsx7gg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001FC1F00936
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 15:03:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260628;
	bh=D2j1H5yVL+miQPfAx+K5Wh6HUqjcdpfgQqhATGJfDdk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Zifsx7ggVUgecJHargvHIwPlfr9MOyYTyVTdxlYR9RqOdx1oYvxtZ9NA/xmWl9k5U
	 9MuxQEBayh4VZ2lFn1IOgn0zL5ctaoIABBaV/SsSD4u1/xn3t7rtPWklNlSWKnw3SW
	 nTD1VBdRaigyJNmozmoZqp6PaNrABGwTaFXy+vyK66P2GeJft8mYD5FhkS7FzVL+CO
	 OYpnIPA2UPC28CgvpO7Q5h3V3+2AWAM6iabxMtvQvlQh2wESOrOUFBbk9V1C+4DeZh
	 Ev7LBqVsJKq2cs9TA4UmrrmOkAVAQvYu6k7A/bSY3HU0mp6Q02Vnv0V6iw2ThavoXE
	 RHBlfmsbWfwvg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: fix delalloc handling on error in nocow_one_range()
Date: Mon, 14 Dec 2026 15:03:45 +0000
Message-ID: <92e8245a213aec955c0a1ff63bf82b18b6797a96.1797260566.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <325279265186ab90a3ecf5dad0a501c8ba71f185.1797257037.git.fdmanana@suse.com>
References: <325279265186ab90a3ecf5dad0a501c8ba71f185.1797257037.git.fdmanana@suse.com>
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

In nocow_one_range() if we fail before creating the ordered extent, we
end up having two problems:

1) We leak space in the inode's block reserve.
   This is because when we don't have an ordered extent, which after
   decrementing outstanding_extents releases space reserved in the
   inode's block reserve with btrfs_delalloc_release_metadata() when
   btrfs_remove_ordered_extent() is called, we are not passing
   EXTENT_CLEAR_META_RESV to extent_clear_unlock_delalloc() so when
   it enters btrfs_clear_delalloc_extent(), it skips its call to
   btrfs_delalloc_release_metadata(), leaking space in the inode's
   block reserve.

2) We are not freeing qgroup data space.
   When we create an ordered extent for a nocow (or prealloc) write,
   we release the qgroup data space when creating the ordered extent
   in alloc_ordered_extent(). So if we fail before entering
   alloc_ordered_extent(), we never free qgroup data space.

Fix these by doing the following:

1) Pass EXTENT_CLEAR_META_RESV to extent_clear_unlock_delalloc() if we
   were not able to create the ordered extent.

2) Explicitly call btrfs_qgroup_free_data() if we don't have an ordered
   extent. It's ok if we actually entered alloc_ordered_extent() and
   that already called btrfs_qgroup_free_data() and failed later,
   since btrfs_qgroup_free_data() does nothing in that case as the
   flag EXTENT_QGROUP_RESERVED was already removed from the range in
   the inode's iotree before.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261213082708.3761726-1-cucdylandeng@gmail.com/
Fixes: 13141df705b7 ("btrfs: make nocow_one_range() to do cleanup on error")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---

V2: Free qgroup data before unlocking range (Sashiko).

 fs/btrfs/inode.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9f75a0bef4e4..ea6aa0f6370d 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -1915,6 +1915,7 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
 	struct btrfs_ordered_extent *ordered = NULL;
 	const u64 len = nocow_args->file_extent.num_bytes;
 	const u64 end = file_pos + len - 1;
+	u32 clear_bits = EXTENT_LOCKED | EXTENT_DELALLOC | EXTENT_CLEAR_DATA_RESV;
 	int ret = 0;
 
 	btrfs_lock_extent(&inode->io_tree, file_pos, end, cached);
@@ -1943,11 +1944,6 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
 	}
 
 	if (btrfs_is_data_reloc_root(inode->root)) {
-		/*
-		 * Errors are handled later, as we must prevent
-		 * extent_clear_unlock_delalloc() in error handler from freeing
-		 * metadata of the created ordered extent.
-		 */
 		ret = btrfs_reloc_clone_csums(ordered);
 		if (ret < 0)
 			goto error;
@@ -1955,11 +1951,19 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
 
 	btrfs_put_ordered_extent(ordered);
 	extent_clear_unlock_delalloc(inode, file_pos, end, locked_folio, cached,
-				     EXTENT_LOCKED | EXTENT_DELALLOC |
-				     EXTENT_CLEAR_DATA_RESV, 0);
+				     clear_bits, 0);
 	return ret;
 
 error:
+	if (IS_ERR_OR_NULL(ordered)) {
+		/*
+		 * No ordered extent was created, so we must release the
+		 * delalloc metadata ourselves and free qgroup data.
+		 */
+		clear_bits |= EXTENT_CLEAR_META_RESV;
+		btrfs_qgroup_free_data(inode, NULL, file_pos, len, NULL);
+	}
+
 	/*
 	 * Clear EXTENT_DELALLOC (decrementing outstanding_extents) and finish
 	 * folio dirty/writeback state before marking the ordered extent
@@ -1970,10 +1974,9 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
 	 * released.
 	 */
 	extent_clear_unlock_delalloc(inode, file_pos, end, locked_folio, cached,
-				     EXTENT_LOCKED | EXTENT_DELALLOC |
-				     EXTENT_CLEAR_DATA_RESV,
-				     PAGE_UNLOCK | PAGE_START_WRITEBACK |
-				     PAGE_END_WRITEBACK);
+				     clear_bits, PAGE_UNLOCK |
+				     PAGE_START_WRITEBACK | PAGE_END_WRITEBACK);
+
 	if (!IS_ERR_OR_NULL(ordered)) {
 		btrfs_finish_ordered_extent(ordered, file_pos, len, false);
 		btrfs_put_ordered_extent(ordered);
-- 
2.53.0

