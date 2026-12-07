Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653515;
	b=N7Swu3iwHSWWZWumetjKbZGItlGOyLjmFoI7tZYWgGsmsrrpAPfmUich/gq9k1o5V8Zo
	 fEI79LGAL2aGYNTa9hK+3RKq9c/z/r62MjND7J1ugaU00PWIbMybEbnsmqlVt0+MRN1Lb
	 P2XTfiPGqHQr9G+AiEmOnF051qqp8OCXnIjubaSFghmkz44Dt1UwC5KCs49+PXgjbQv1k
	 cYeXCszCqJnNM8OL/3LIXrvfIrAIphOh3Tnr8k46ZjRrHC77+ce8miUrgIz9E4Tjc9q83
	 +aFfqAkasJ/4xIzUrkM34a0qhkpi7lAjSotAdKAtSCbYz20o58peQXAyVtmE2pm4G0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653515;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZpjZ7qkiVZRs0oqxwUqdT4ksUSLD3IcPHiFYIB09CYc=;
	b=24BF4Jyy52JSOZ8i+CrY2XDy+t5F3Po2OYV99hs1YdKXkl72KMqqkeB/39FqKMEf6vS9
	 fj8S6Kp1bId2ZzY3c/S1p8E6GyZY+HZbRpSixS30ek0G4b6gnD6pubxJfHGOipINOZ4Zn
	 P3w3IXgRiKSpqLsCVlDQRVmnnpNWQVbaAqhlXRvjDZADEGzitBBSB86bWjUxPJb4YrpmP
	 AwSTvKWpOS5AwW8JNdrCiVrsO/Rmraea6y0qp7YCVA8DvhXUQgIEWvx+2lN56KA2fqWgM
	 zIWOOQqSBCD9gV0u1tc9lHuxMRkhLu5oKXnymZ6/mTi2/6bj3MN/LvQ6pFD9rXHezYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyxjNa7j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B2D606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyxjNa7j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69971F00A11
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653515;
	bh=ZpjZ7qkiVZRs0oqxwUqdT4ksUSLD3IcPHiFYIB09CYc=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=dyxjNa7juc+hKj/pm8CEGdxvYGmVnAXP3AOKfWkm46k81oxneB+yzcEVIG44DW5QG
	 DSs+lLQ3bBBzeHQkVwws/U1lkmSeseeTU1H/gjyGuah8AEm6Pyip+1hxuU+Fj82KV+
	 fBVDJ+PMSYICyebWv2wy4UR3zAohTDf71KIG8tkfLCcpnNWWnZPNpQ84JSmlMtuMqO
	 gP/ckppxHTXaL3asXIO4WmlTcRCv7ctAcMbZVBBuEwIPN9xOAy9DxxL6iRRgBHkNLH
	 6s5OwCMLq+OGjGYMpHDzLSqXBnL0Py9U5Tj+wn88xyAl4nMEhsieNnzH9ZqGyXdo66
	 jb/WgYSC9D1hw==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 4/6] btrfs: simplify ordered extent iteration when logging csums
Date: Mon,  7 Dec 2026 14:25:05 +0000
Message-ID: <c5385b81a5fb4a78edee006a404543ce3d87c9d8.1796653355.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796653354.git.fdmanana@suse.com>
References: <cover.1796653354.git.fdmanana@suse.com>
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

The current logic is more complex, and larger, then it needs to be.
Make it easier to follow and shorter.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 78 +++++++++++++++++----------------------------
 1 file changed, 30 insertions(+), 48 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 44c1149f2a3c..5c740c53b799 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5068,12 +5068,12 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 			    struct btrfs_log_ctx *ctx)
 {
 	struct btrfs_ordered_extent *ordered;
-	u64 block_start;
+	const u64 em_end = btrfs_extent_map_end(em);
+	/* block_start is already adjusted for the file extent offset. */
+	const u64 block_start = btrfs_extent_map_block_start(em);
 	u64 csum_offset;
 	u64 csum_len;
 	u64 mod_start = em->start;
-	u64 mod_len = em->len;
-	int ret = 0;
 
 	if (inode->flags & BTRFS_INODE_NODATASUM ||
 	    (em->flags & EXTENT_FLAG_PREALLOC) ||
@@ -5082,72 +5082,54 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 
 	list_for_each_entry(ordered, &ctx->ordered_extents, log_list) {
 		const u64 ordered_end = ordered->file_offset + ordered->num_bytes;
-		const u64 mod_end = mod_start + mod_len;
-
-		if (mod_len == 0)
-			break;
+		int ret;
 
 		if (ordered_end <= mod_start)
 			continue;
-		if (mod_end <= ordered->file_offset)
+		if (em_end <= ordered->file_offset)
 			break;
 
 		/*
-		 * We are going to copy all the csums on this ordered extent, so
-		 * go ahead and adjust mod_start and mod_len in case this ordered
-		 * extent has already been logged.
+		 * Log csums from the csum root for any subrange before this
+		 * ordered extent. This avoids double-counting or masking
+		 * missing csums if an interior ordered extent hasn't completed
+		 * yet or completes concurrently.
 		 */
 		if (ordered->file_offset > mod_start) {
-			if (ordered_end >= mod_end)
-				mod_len = ordered->file_offset - mod_start;
-			/*
-			 * If we have this case
-			 *
-			 * |--------- logged extent ---------|
-			 *       |----- ordered extent ----|
-			 *
-			 * Just don't mess with mod_start and mod_len, we'll
-			 * just end up logging more csums than we need and it
-			 * will be ok.
-			 */
-		} else {
-			if (ordered_end < mod_end) {
-				mod_len = mod_end - ordered_end;
-				mod_start = ordered_end;
-			} else {
-				mod_len = 0;
-			}
+			const u64 gap_len = ordered->file_offset - mod_start;
+
+			csum_offset = mod_start - em->start;
+			ASSERT(!btrfs_extent_map_is_compressed(em));
+			ret = log_csums_from_csum_root(trans, inode,
+						       block_start + csum_offset,
+						       gap_len);
+			if (ret)
+				return ret;
 		}
 
-		/*
-		 * To keep us from looping for the above case of an ordered
-		 * extent that falls inside of the logged extent.
-		 */
-		if (test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered->flags))
-			continue;
+		if (!test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered->flags)) {
+			ret = log_csums_from_ordered_extent(trans, inode, ordered);
+			if (ret)
+				return ret;
+		}
 
-		ret = log_csums_from_ordered_extent(trans, inode, ordered);
-		if (ret)
-			return ret;
-	}
+		if (ordered_end >= em_end)
+			return 0;
 
-	/* We're done, found all csums in the ordered extents. */
-	if (mod_len == 0)
-		return 0;
+		mod_start = ordered_end;
+	}
 
 	/* If we're compressed we have to save the entire range of csums. */
 	if (btrfs_extent_map_is_compressed(em)) {
+		ASSERT(mod_start == em->start);
 		csum_offset = 0;
 		csum_len = em->disk_num_bytes;
 	} else {
 		csum_offset = mod_start - em->start;
-		csum_len = mod_len;
+		csum_len = em_end - mod_start;
 	}
 
-	/* block start is already adjusted for the file extent offset. */
-	block_start = btrfs_extent_map_block_start(em) + csum_offset;
-
-	return log_csums_from_csum_root(trans, inode, block_start, csum_len);
+	return log_csums_from_csum_root(trans, inode, block_start + csum_offset, csum_len);
 }
 
 static int log_one_extent(struct btrfs_trans_handle *trans,
-- 
2.53.0

