Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257190;
	b=wPFamXLnGn0hDl6Gu97tztZ5VbpAb2R0WjaKLYZhHbq4JMUunsVtO66zkJs0plMw3yYp
	 tC0ibOKMD8HveLw1573V/Sas8wL0C8lySYpjsmMLq9WV0SDRjvK6/CYNv3oGG9zOCy/ja
	 NRjnd5+5NkBl6WEhOPUSj33D3xj/Csv6f0EApgwAlk4mHToPGspq1yX0eSZS5R6Bfc00I
	 vz3IHWuLS8HDRx4Buz9WbC1Xt5V954g/WV3qX7xOnCxZnrlVVG64tIjM2a4zGO/jnKpkJ
	 KHo/hcmbg9YhGxH1BQdZnQnGlrCUhF4nyzgQGBKItGymNr/CxKO0AFcYayobdnOTcAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257190;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66SjN+vcNrte3DXaGMmCVd1975LhunaAxtr8fpQpNYQ=;
	b=L8u1jCyaRa2jEc38vbR+re/EmwU++M1hyrG55bAHtWOLjIpBy7AdAzu2SrI6BC4hGFqr
	 rV6ZAw03ubbuOe42AAFEAkGkLIDh52GNkMPCtBsqu5GOQ8WCoxobDJJTKuXIT3irUecBB
	 KBQb97q9qQEo8FWuZ0M5Xk8WYbjsYC4PhaA+psttwLQr2coCH254pv+vOey46BevtgH0T
	 xvJq6FOvny+DdSe/qoqY94X/1WveVOpP22PL6HuCSSOULKJImh2wPVM3b+us4368Dd1x5
	 lDxeOPOJL06OmGPwIq3C97/LlHZGOPcqrSfRjUbTjCuzHA+wEeMA+E4UprNwI0N4Aww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oa2PE0an;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A30E606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 14:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oa2PE0an
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23A91F01563
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 14:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257190;
	bh=66SjN+vcNrte3DXaGMmCVd1975LhunaAxtr8fpQpNYQ=;
	h=From:To:Subject:Date;
	b=oa2PE0anj87ViOLPRnPSJt3a6ppB7z3aj7G8Jk+nkCEdOImemRyyXzKyG5xJ/WXb3
	 b0dwPopv9+Dl/FvgXzLB0Du8kPquUHcNQ6O9QMd+Pku7x5h7e/Nhia9Ld+j3fSsR+9
	 hzaEZ4O7Xicvdo4Gi6VikfVg5p+Ie+sM/UV7zlD1QqJOiQsj/mpLti0ODhM/jmdyNu
	 b+3hNklORItXQCY3BpMF3+iNBiV33HxKuUGwoxALa7lUi8X4NHiOKKmgrZSAiBvb6a
	 sYnFGJDyFhvTu90oBK1Ech0Ed72SGTDqWI+vJva9bsnZ0xpjJ7ik8OrXy8uwI+XzP6
	 3uI+h0Ao0bInQ==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: fix delalloc handling on error in nocow_one_range()
Date: Mon, 14 Dec 2026 14:06:27 +0000
Message-ID: <325279265186ab90a3ecf5dad0a501c8ba71f185.1797257037.git.fdmanana@suse.com>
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
 fs/btrfs/inode.c | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9f75a0bef4e4..6d060984e65e 100644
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
@@ -1955,11 +1951,18 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
 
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
+		 * delalloc metadata ourselves.
+		 */
+		clear_bits |= EXTENT_CLEAR_META_RESV;
+	}
+
 	/*
 	 * Clear EXTENT_DELALLOC (decrementing outstanding_extents) and finish
 	 * folio dirty/writeback state before marking the ordered extent
@@ -1970,11 +1973,13 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
 	 * released.
 	 */
 	extent_clear_unlock_delalloc(inode, file_pos, end, locked_folio, cached,
-				     EXTENT_LOCKED | EXTENT_DELALLOC |
-				     EXTENT_CLEAR_DATA_RESV,
-				     PAGE_UNLOCK | PAGE_START_WRITEBACK |
-				     PAGE_END_WRITEBACK);
-	if (!IS_ERR_OR_NULL(ordered)) {
+				     clear_bits, PAGE_UNLOCK |
+				     PAGE_START_WRITEBACK | PAGE_END_WRITEBACK);
+
+	if (IS_ERR_OR_NULL(ordered)) {
+		/* If no ordered extent we must free qgroup data ourselves. */
+		btrfs_qgroup_free_data(inode, NULL, file_pos, len, NULL);
+	} else {
 		btrfs_finish_ordered_extent(ordered, file_pos, len, false);
 		btrfs_put_ordered_extent(ordered);
 	}
-- 
2.53.0

