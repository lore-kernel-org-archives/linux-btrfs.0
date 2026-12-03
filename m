Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327348;
	b=quks4gsLmZy/DxCiwcUyAYb/dDBTVnjkPlwxoC83TkOgXEQRBkZcQ71dxfL6jle4+9WQ
	 cPhWmCfF2KKBsjlD1j4qW7aOB1QnqcSVkeGt1GqO88xvqMKBahjQnyVtBzXGa6CVqi+wb
	 EC82ATKsK9GwFCJbqWAhdgYxksUT8lbt0svXZXR0RPLpC2YuoMn+6wJpx36pGFh/Pa+I9
	 ozr+E71FoYlgZYbByjhv0eVeSHDOKI9sYIVxRPjflab9dTcHqvKJg4vq0lTfsChwrBhbW
	 vIghqAukwubq6kWpTLXFE3bCxEj/h0VQpMggk7lIUSwaHWhW1LycYgg2uFqRZkM9ZQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327348;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=weeY8Jq/qnEfLtNisO6XiB/xnHDnulZ8VaKnhGpgyeY=;
	b=CBXEQdbBnzfAJmcVbN0GNQMHcXj0CxQPRA26E1mTQbJ0HspPtf8lqbXFoMRTCuAaStsx
	 O+THKDOgBwZHhMNnnNFdOpXXb2AKTXsM7+U9GyhpfTkLPOOhHSuUMWcmwo9bKFogRtDGQ
	 KkZBSLo6hL0VtBkYqBEnorex87L8s57lXh8vkv3WeCZbYd+6vGecqkZRBHis/fFPd6fKD
	 4BdnDIOWcy5+XKv+4thFL79JTlnwAeJFIwAq8vDvQzO8TM81JOrdnUFS0rg6qlEsd8Cm2
	 MhsRp5Rkw/IXlv6JcppLb6RrNc45UP5d6r3TKpRgqAKsVZPuxjoX5tieDQWaYNu+Q8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSxm5mk4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D04606A332
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 19:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSxm5mk4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235E71F000C2
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 19:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327347;
	bh=weeY8Jq/qnEfLtNisO6XiB/xnHDnulZ8VaKnhGpgyeY=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=OSxm5mk4Gc3NsJJthgQPDxpS1AVr0/pnbSBBwaQggvy4Z8OxH0dre7MhAuJaNNMZd
	 OwuVc+MKXZWrdbO0d49j5xPcEE5NgRlo6Ok+//IzN5PfnMeZBU5T4GnXw3k8cQ28lZ
	 gln1TwJH3BjWqXb8RlwfeGLdZccfoaxwHYJi60H8UTu+WmuZx/FmfwO8mj6+ZvgAsc
	 Lur5IDthACZ+tqVJdd5E2kF8EjfbKAr+DFxgzjyfMUVLVn7ZeHu5dK8UI8rJMoe8EZ
	 ZGW0hDY+H45UDsREd01KnP0HOLi4jS/DpcXp/guNBXId3fnYX8VXCoqyjEg693YQqJ
	 ByUawI5Rb3H4w==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: detect and warn if we don't log all csum items for an extent
Date: Thu,  3 Dec 2026 19:49:00 +0000
Message-ID: <cc25054a5577d50a7debfef1bb6d480c20753d3d.1796326788.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <be79da3d9b33a421f84a8d23c19612d8318588af.1796319861.git.fdmanana@suse.com>
References: <be79da3d9b33a421f84a8d23c19612d8318588af.1796319861.git.fdmanana@suse.com>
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

Currently we don't check if we logged all the csums for an extent, and
it's bad if we replay a log with missing csum items, as reads will fail
with -EIO. We recently found a few races that could result in logging
extents while the ordered extents had their IO still in progress, which
means their csums were often not yet available, neither in the ordered
extent nor in the csum root. So detect how many bytes of csums we log for
an extent and trigger a warning if we log less than expected, falling
back to a transaction commit as well.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---

V2: Addressed Sashiko's review points.

 fs/btrfs/tree-log.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 4c7cd9059ee8..5b173dfe43ea 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -4852,6 +4852,7 @@ static noinline int copy_items(struct btrfs_trans_handle *trans,
 		u64 disk_num_bytes;
 		u64 extent_offset;
 		u64 extent_num_bytes;
+		u64 logged_csum_len = 0;
 		bool is_old_extent;
 
 		btrfs_item_key_to_cpu(src, &ins_keys[dst_index], src_slot);
@@ -4938,14 +4939,23 @@ static noinline int copy_items(struct btrfs_trans_handle *trans,
 		ret = 0;
 
 		list_for_each_entry_safe(sums, sums_next, &ordered_sums, list) {
-			if (!ret)
+			if (!ret) {
+				logged_csum_len += sums->len;
 				ret = log_csums(trans, inode, log, sums);
+			}
 			list_del(&sums->list);
 			kfree(sums);
 		}
 		if (ret)
 			return ret;
 
+		if (WARN_ON(logged_csum_len < extent_num_bytes)) {
+			btrfs_warn(trans->fs_info,
+"did not found all csums for inode %llu (root %llu), wanted %llu bytes found %llu bytes, falling back to transaction commit",
+				   btrfs_ino(inode), btrfs_root_id(inode->root),
+				   extent_num_bytes, logged_csum_len);
+			return BTRFS_LOG_FORCE_COMMIT;
+		}
 add_to_batch:
 		ins_sizes[dst_index] = btrfs_item_size(src, src_slot);
 		batch.total_data_size += ins_sizes[dst_index];
@@ -5046,6 +5056,7 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 	u64 csum_len;
 	u64 mod_start = em->start;
 	u64 mod_len = em->len;
+	u64 logged_len = 0;
 	LIST_HEAD(ordered_sums);
 	int ret = 0;
 
@@ -5105,6 +5116,7 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 			ret = log_csums(trans, inode, log_root, sums);
 			if (ret)
 				return ret;
+			logged_len += sums->len;
 		}
 	}
 
@@ -5142,12 +5154,22 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 		struct btrfs_ordered_sum *sums = list_first_entry(&ordered_sums,
 								  struct btrfs_ordered_sum,
 								  list);
-		if (!ret)
+		if (!ret) {
+			logged_len += sums->len;
 			ret = log_csums(trans, inode, log_root, sums);
+		}
 		list_del(&sums->list);
 		kfree(sums);
 	}
 
+	if (WARN_ON(!ret && logged_len < csum_len)) {
+		ret = BTRFS_LOG_FORCE_COMMIT;
+		btrfs_warn(trans->fs_info,
+"did not found all csums for inode %llu (root %llu), wanted %llu bytes found %llu bytes, falling back to transaction commit",
+			   btrfs_ino(inode), btrfs_root_id(inode->root),
+			   csum_len, logged_len);
+	}
+
 	return ret;
 }
 
-- 
2.53.0

