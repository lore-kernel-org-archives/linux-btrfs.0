Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660350;
	b=pjzpAagNAHLRa4/qa0M6y4B2hB6Ywm/bdevWo9bsl82VNzsqo7/BMfIUKTR0rOG6sg/U
	 tyCOp0JAT7V+gPvTOKbIwBdqINKT4o7gIN8aWhjvMqFTqWkxU/Z9sB6VIgMdkVpUyWbkA
	 BCtb8F3mrerMclAeECPxyjI3KWMXQPrZSkjfbbH9wuCJAIwLDC0F69wBPlsDkPiPj5eQv
	 iRFwqnDRHlaREo6U1ieEiRhZA1/n7vfa9ko0I4/lKgjmTHCtDwmOa8Hyn2aXAj7AQaMEU
	 /c4rXMhGJnhXEYJO/LJmjawElZJYcl2Q2QZUgGt9JQlEggrnbataSpQQIzfF9hOtruQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660350;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qZOVCl6IR4Friwka5voNXsaGleG59Dw5Wnd8g/Xmwy8=;
	b=dcu4JPaOyQOKdEnYF01RvZR77XxzLVhzfwfn4u944V2UBJ7DXzsi6x6j+SshVZp0M31w
	 fFsEhmHno6GYqWDlMK//wf9V9741eBchO/vA1HXde/pMqlERvqh6xVY5SLU59H/cTYRHs
	 H9IDLFtNSALMJsEP9q98rAj1Jpe/wo3ViNSjHuvW3uN2EapSZIJRojVgykOsL/W8zj2jA
	 A9Qa9l62ykTjcldd3jxGm5HjMAAUGy5nEwxKtL9oRrmnxiHa1ii2s0fhPuK8UYHtl1xiH
	 02xv7EwT25Ta/6emPtdJSCkin5oH/YAwDAk68vOzzwsvNr9sWyGiXj07jYk6e+f03qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xf0e72u+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408D4606A32D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xf0e72u+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785751F00936
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660350;
	bh=qZOVCl6IR4Friwka5voNXsaGleG59Dw5Wnd8g/Xmwy8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Xf0e72u+Y6fEIK0nOtt2JE7CjjmtokbvP2x/+ty4ENj+M8pnbLuN9oKX8VOuSv5hP
	 JlubCrRXWTihIYF1jLCkLPC24fzLjL01p78nhiYZVlkyU8qgl558TkxwqY840DwRHT
	 gHXsCfzdFO6+rattiX2sMnaNvyWl4PRMQ/qDABsfBWC0dSjjXZflHG8sEkyxnsH9x7
	 TW42ZR0e82yGxf2NAVmy92sbj4xLNxMGfbVZ/iYFjbqAHDQ9sszKJmjcaiyBWPT9vY
	 G1Ax3R+LKrVzvlhrR9IUxoWqeAeXCCFeM5tVxLq6rAk3/BpIpfV0DP2gs0u3hND4wT
	 w8XW1ZqQsOl0A==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 1/6] btrfs: factor out code to log csums from csum root into a helper
Date: Mon,  7 Dec 2026 16:18:59 +0000
Message-ID: <e867adc9c6e6a3f005ae834f18e163e8eb49bf37.1796660254.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796660253.git.fdmanana@suse.com>
References: <cover.1796660253.git.fdmanana@suse.com>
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

Instead of repeating the same code twice, once in copy_items() and once in
log_extent_csums(), move that code into a helper function and use the
helper instead. This also reduces the size of log_extent_csums() and
copy_items() functions, which are large and complex. It will further help
avoiding repeated code in upcoming changes.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 92 +++++++++++++++++++--------------------------
 1 file changed, 39 insertions(+), 53 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 4c7cd9059ee8..01c4836cdcfd 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -4777,6 +4777,41 @@ static bool log_extent_needs_stripe_tree(struct btrfs_fs_info *fs_info,
 	return btrfs_need_stripe_tree_update(fs_info, map->type);
 }
 
+static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
+				    struct btrfs_inode *inode,
+				    u64 start, u64 len)
+{
+	struct btrfs_root *csum_root;
+	LIST_HEAD(ordered_sums);
+	int ret;
+
+	csum_root = btrfs_csum_root(trans->fs_info, start);
+	if (unlikely(!csum_root)) {
+		btrfs_err(trans->fs_info,
+			  "missing csum root for extent at bytenr %llu",
+			  start);
+		return -EUCLEAN;
+	}
+
+	ret = btrfs_lookup_csums_list(csum_root, start, start + len - 1,
+				      &ordered_sums, false);
+	if (ret < 0)
+		return ret;
+	ret = 0;
+
+	while (!list_empty(&ordered_sums)) {
+		struct btrfs_ordered_sum *sums;
+
+		sums = list_first_entry(&ordered_sums, struct btrfs_ordered_sum, list);
+		if (!ret)
+			ret = log_csums(trans, inode, inode->root->log_root, sums);
+		list_del(&sums->list);
+		kfree(sums);
+	}
+
+	return ret;
+}
+
 static noinline int copy_items(struct btrfs_trans_handle *trans,
 			       struct btrfs_inode *inode,
 			       struct btrfs_path *dst_path,
@@ -4844,10 +4879,6 @@ static noinline int copy_items(struct btrfs_trans_handle *trans,
 	dst_index = 0;
 	for (int i = 0; i < nr; i++) {
 		const int src_slot = start_slot + i;
-		struct btrfs_root *csum_root;
-		struct btrfs_ordered_sum *sums;
-		struct btrfs_ordered_sum *sums_next;
-		LIST_HEAD(ordered_sums);
 		u64 disk_bytenr;
 		u64 disk_num_bytes;
 		u64 extent_offset;
@@ -4921,28 +4952,9 @@ static noinline int copy_items(struct btrfs_trans_handle *trans,
 			extent_num_bytes = btrfs_file_extent_num_bytes(src, extent);
 		}
 
-		csum_root = btrfs_csum_root(trans->fs_info, disk_bytenr);
-		if (unlikely(!csum_root)) {
-			btrfs_err(trans->fs_info,
-				  "missing csum root for extent at bytenr %llu",
-				  disk_bytenr);
-			return -EUCLEAN;
-		}
-
 		disk_bytenr += extent_offset;
-		ret = btrfs_lookup_csums_list(csum_root, disk_bytenr,
-					      disk_bytenr + extent_num_bytes - 1,
-					      &ordered_sums, false);
-		if (ret < 0)
-			return ret;
-		ret = 0;
-
-		list_for_each_entry_safe(sums, sums_next, &ordered_sums, list) {
-			if (!ret)
-				ret = log_csums(trans, inode, log, sums);
-			list_del(&sums->list);
-			kfree(sums);
-		}
+		ret = log_csums_from_csum_root(trans, inode, disk_bytenr,
+					       extent_num_bytes);
 		if (ret)
 			return ret;
 
@@ -5040,13 +5052,11 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 			    struct btrfs_log_ctx *ctx)
 {
 	struct btrfs_ordered_extent *ordered;
-	struct btrfs_root *csum_root;
 	u64 block_start;
 	u64 csum_offset;
 	u64 csum_len;
 	u64 mod_start = em->start;
 	u64 mod_len = em->len;
-	LIST_HEAD(ordered_sums);
 	int ret = 0;
 
 	if (inode->flags & BTRFS_INODE_NODATASUM ||
@@ -5122,33 +5132,9 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 	}
 
 	/* block start is already adjusted for the file extent offset. */
-	block_start = btrfs_extent_map_block_start(em);
-	csum_root = btrfs_csum_root(trans->fs_info, block_start);
-	if (unlikely(!csum_root)) {
-		btrfs_err(trans->fs_info,
-			  "missing csum root for extent at bytenr %llu",
-			  block_start);
-		return -EUCLEAN;
-	}
-
-	ret = btrfs_lookup_csums_list(csum_root, block_start + csum_offset,
-				      block_start + csum_offset + csum_len - 1,
-				      &ordered_sums, false);
-	if (ret < 0)
-		return ret;
-	ret = 0;
+	block_start = btrfs_extent_map_block_start(em) + csum_offset;
 
-	while (!list_empty(&ordered_sums)) {
-		struct btrfs_ordered_sum *sums = list_first_entry(&ordered_sums,
-								  struct btrfs_ordered_sum,
-								  list);
-		if (!ret)
-			ret = log_csums(trans, inode, log_root, sums);
-		list_del(&sums->list);
-		kfree(sums);
-	}
-
-	return ret;
+	return log_csums_from_csum_root(trans, inode, block_start, csum_len);
 }
 
 static int log_one_extent(struct btrfs_trans_handle *trans,
-- 
2.53.0

