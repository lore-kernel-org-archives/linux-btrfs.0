Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319937;
	b=s2605xa+Q+QwwhG2OhP//xx2GNgh3RreL0uSFKIsYkRKDBjkYfybY8y7NTBRXIkjg2Rp
	 1csmSk0wG2QC6W8Vz4hoJO5t2xPoMrfBG4CWk1+gkqmpzDEbwh8MOn5/oYloHVvsbUzkl
	 HiguMzbnOI6PBD3Jo0S+CRSFuiDrN6bIYuzDl3vGavrPbcbLWkYjV/Lt/m7g7yop4TB3K
	 T8PhNiuH+0ZO8EjVohMyhrc0avmPipVRXbUJ5relZlVyav2GT5hlCUKvIOkrHhZvKqq9U
	 1m0zCj4+bzn5dzHVI4qt62r8zUYVsiEEdfn5f2n6R9b18+/GLxTGwHSn/LXEssbDclg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319937;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S+h84BYQB8B7dOKLAx3eD6pNJbsIzpLm8xRe8Vqfees=;
	b=bXVTRhPCFgCx/wHaGgPtPWpttG5NYaR3hU6RIgiLk1mPioUkSu7cyAepnGKIzNMaDP1T
	 eFxNHuzTXoiF7qjY8I8kwSWax4yiyN+QumlJKtfeP5YSnu0ixt1s6ijJ2OIRAVjTi6267
	 G16BvMqfqkcei/3tdFvKGtxWzXirtcP48frRxxZo4jIC/Vff2g41H6ZeKtwMToJz3+wWE
	 51DltKV3zL6+c2nBACHa5v++RIePwXaUlYkn89ZS7VWsMOcs43dihnNLmNTSQmd7eH07/
	 UjwQsSqTzz9Q686kghgn6qi7/Qb9GPRc42i6T9h5tAQWcArmCYM5JAOswfxr7XfXTqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/3q+cQu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC0D606A32C
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 17:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/3q+cQu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 457341F000C1
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 17:45:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319937;
	bh=S+h84BYQB8B7dOKLAx3eD6pNJbsIzpLm8xRe8Vqfees=;
	h=From:To:Subject:Date;
	b=F/3q+cQuaMbrR4WK+jt4Hw05pT0/wvR/U7SywmU+aogWRM9a0oHIp3xAnpSY/7fi/
	 UMBjMJp/pxNpbUEjmW5Pj2xKkXluGqtwxoHCFFI6khvCbrtKLtsMv+S2ZsxZrssMxn
	 /x3RI3LJOVHpjXshNn8oLQs5pY3z0W4VW9MEuB17cDDsyPD1ehnCCHBn12LQgDJeY+
	 rs9Pbrc5i6/0DQHI0ZylIn2vlXKvldx1Ly12EOLk7mGKqk1w+dvyQ7+QYsyO1/4BUe
	 S58duW/45H5I9idbYv8ZeeHkkpPX2/rUtekrxYyIIdL3JnIC7pMs2AVr2C8zLdpfBE
	 //5L8AewdRHcA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: detect and warn if we don't log all csum items for an extent
Date: Thu,  3 Dec 2026 17:45:33 +0000
Message-ID: <be79da3d9b33a421f84a8d23c19612d8318588af.1796319861.git.fdmanana@suse.com>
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
 fs/btrfs/tree-log.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 4c7cd9059ee8..80caef2bc26c 100644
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
+				   logged_csum_len, extent_num_bytes);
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
 
@@ -5142,12 +5153,22 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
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

