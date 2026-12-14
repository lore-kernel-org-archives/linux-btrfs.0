Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266494;
	b=REYGgh0QWHDibcmX9uDB6VDZ5B+ci5DpVVNjzDlatgCcvTMKrliImnllH++09ttEHeFT
	 L1j6k0IWNIUbYgV/xEHpqd+DwvzoDJ0ZjCYjMYAPikU8HvaD5vqBA5SUvaxdyDzduts2Z
	 1Dq2eJ384OYIsX4cpN7llrseg4z9vWBhsu2OITLefqFJlK5LchffCDzVOlGr2hevLP7l6
	 22CJ91J/q2KlWhtuCF6VQrcqUDuDzs/S0oAx8TdqWn7xHVZIYf19SZ+QYRhHR5j48uyZg
	 qwtUdbWdNUqs+wywGHDEuJomMPQpZgHGSWSPOk/w1L15mFBRCnLIiZXNRh7yv1kuIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266494;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6c12n+SC8PB6Rjd1NichE/+7zV/HCLdlOB4wGuhhqrE=;
	b=CKXDaPFYBwi13hSbCXFQDBscN4u9jSRGnAkaXCDEewUKlaZGl2UQyKPBqsoIZKHXSx52
	 cjyT0HymTfkQkBQwJWqNNmqZIRKsF2SGet/aNfupIwW7yLJvjsxgQrUUob+n2CVeF9q9Q
	 YrdpfFltfV/KC2z9RZ9nMtul58Hyjh5vx+OlMbgtTE4VjCyXVPPKGFRrNmzlhLO3bd3kn
	 oXGRr52uLmbHTUEQP1mv0W4SWaJADbPQbcNPfbmWQnPLReWtGLdLiFP9dTqRoPIGAski2
	 MY6ZSLgl47cOloBsrM26LcD27EHBvvmWOk5lsa8csN8KdzSjJ4r5O0B0ArsJJtbuaLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgFMDBOD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A04606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 16:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgFMDBOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B35011F00936
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 16:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266494;
	bh=6c12n+SC8PB6Rjd1NichE/+7zV/HCLdlOB4wGuhhqrE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=YgFMDBODmKcFiixCaAcrIYQpAdyu5pFOkVlTtfhQcRBFO5z3fBpLwQ8GyRPTjS6Bo
	 RVR3qUl/z6XnatJgGrkzAX5Q+45zqdnLWA/EV4GgdJmxlktRBViHGKi0MTZ6uyf0w5
	 k+2aajkDft7rZWK6jpM9m9BBPmEH2fA8JJHjQM/JQ2fbcQ1Q+zk8zMGCxNtNvWuiLL
	 5+ntl9XM2/jjE/7GuovHlOg3JIm2JlYdCh7de455frcb0RlDMT5Bg9ocknSSSN9ji1
	 kvBfjbNboXD8pKh1k4gR7+zuR+MiBAz+JcKqCdOztmET7pW2EIQY7oivkZs1m56vat
	 9F5jmlYnrMfSw==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3] btrfs: fix delalloc handling on error in nocow_one_range()
Date: Mon, 14 Dec 2026 16:41:30 +0000
Message-ID: <70cd8b81717c3a17a8031b29551ed14d6cc83427.1797266423.git.fdmanana@suse.com>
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
   extent.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261213082708.3761726-1-cucdylandeng@gmail.com/
Fixes: 13141df705b7 ("btrfs: make nocow_one_range() to do cleanup on error")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---

V3: Address one more issue reported by Sashiko.
V2: Free qgroup data before unlocking range (Sashiko).

 fs/btrfs/inode.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9f75a0bef4e4..53853407c037 100644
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
@@ -1955,11 +1951,24 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
 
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
+		/*
+		 * If btrfs_alloc_ordered_extent() failed, it has already freed
+		 * the qgroup data.
+		 */
+		if (!ordered)
+			btrfs_qgroup_free_data(inode, NULL, file_pos, len, NULL);
+	}
+
 	/*
 	 * Clear EXTENT_DELALLOC (decrementing outstanding_extents) and finish
 	 * folio dirty/writeback state before marking the ordered extent
@@ -1970,10 +1979,9 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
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

