Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121675;
	b=FJaVYdNRctKZIPxJ9Vqos8B2vnGo2T5E0xlkH3mR3wMlrcuD4kbh3WfzmDGdt36TwS03
	 uED5e2h6fjUBj27vIe6mygrlsGP7Hi8cO9VcuDYECFg6+3Q61lcp5PEibtRrPnzyHL/yY
	 VVpk7eS6guOjh8MCQXbbGu5YWi2KKHpkui2TUaO3btVM2QU4KyqvgU4to8c2pGwHljZLD
	 ZVyOX/pTceTn4Bc59tP48Kfsh90VV3HF+jy1xyAu1o3ExlWVhdH6MXh53E7pd7LaVxu4Y
	 Wf29KA4wqf3E1uP+C6yZDAgxgu3P5X2ljxe4J32lfjgn7NbKfvzkwwLRWNQWfN9yLWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2CklPJx8UxGLYlQKp+Vp9U2XpkxXhskSmJWTaQXNsU4=;
	b=JcvYhDxRPNE5vJHJd17/x7E9tP3iVc2+8i0zGU4KHKIG827K1/bYa86jM1DAOIGytBdW
	 g5rtfmYsx25VEuVV3sj+/rhyGrBiGQNo7JWv1169vHI0Qtv7rXHK/IAhgoUP5EeRV3nq6
	 d6TLnJ4dIdx7H9uDTJdOB01J5xKa7PsTqgWqEgGO6vVjKLc1DLp4SAzE3d+h9E846S9HE
	 9q3BRvs5yBtN6bGCSJeGaoINWNNY9Jl7ke2rWAbxdblQbzGzU+ryUorm2heimNDnwSDlN
	 50lF/AbBmsjTODJY0aLZsK4z6IEyS4yhlNdkQal5UphS+1hkBR+zSiboO8ZejSAXdEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B/7oyGnc";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF0F606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 14:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/7oyGnc
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3cb325425so1352884a12.1
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 06:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121674; x=1798726474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2CklPJx8UxGLYlQKp+Vp9U2XpkxXhskSmJWTaQXNsU4=;
        b=B/7oyGncy6mXcIFVNOdkSD1fSfnFYoIZ3Tj4yxcf7Yi4NrfRQHnyAn1eXcKw8iLRg6
         M6D/+FQwkkpjX0J8NBgd64a/R6hR0GNLArUewzanr0qHzEuz3Lchqo8i4WH0JFFhBWmW
         xFwEBju2C4AVaGfJaZYkUimTr8MgltK4kkdlz2GKujdM1ufFH909yhy+Fqi0EWdZyiuJ
         5Bc9syvwsE1+hNsm2idDIANe5bRHtc/I/vw7pj3pVaDprNyRk92FU5DlGw3gn5GPI1eX
         ZXA+ma5BLZEsfBlogkgWJeOnIhEBGt9m4a4vgApymbRHyHo15zhNo3z3U8PJOgcygNxZ
         Nftg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121674; x=1798726474;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2CklPJx8UxGLYlQKp+Vp9U2XpkxXhskSmJWTaQXNsU4=;
        b=T8gE61atJltl7rMJM16Lka75OhReH6znKyKKL2r/hIv1gIBFWhWIlTkx1SZbOaiGhc
         F1ZNuAoaRGt0uGPsZN3yHsOF8U07zR6elbdF5OiNuQB3m4opQDUsa2z3WwMcJA0EIvyd
         Yuh9bIQ9DrtM28fAPfT2JXdpJ5wu0PPT26skLO6WQqSXDNQ5Q0hkDVfszWQibS4vT9iW
         SuPGTFIRjTaGN9EVjf/5v7YQ16lCat78XHY0yU/Co9hXyYevnA3UhC51XJlBxZOiNRY9
         0eaE7GxHiMud3ZD7mBb+XQsQAlAGF96IcZ7EIBzr4h/0cJhaZstdzmgxCYAJuuov7SdG
         kW4Q==
X-Gm-Message-State: AB4q+uEqwbMq008OD/afs3UslOD2ZLqy8ndLAoSMPUvzHrPywERA5Xju
	FmNd7xdEi7OAQNepnEiO2JkG4+SBZg43kw/b84Su1cexflvvcZGBCAFpyjyr3xsP
X-Gm-Gg: AZFdTZc9AatVOidrgbdBlDtZ1X1kVFcBREAWUf+F2ndurV7jQeGXx9SufAFJzbKc0Gv
	6RM6vJ2h6gmX8ktzT+9cG/UEDA6HWW2r1sLcvqqUe1PaWAdC0+TMRjZYgo4n+PiaFEaV/oYN04O
	wplzm4z52EeiKqsVlwkZXpKEk/kDa0hWyHKam8x4q14vcRbl75l5KCbsZKhWljEmYodtuFrU5wD
	C7W6CJT3i8zQO41ZhzCaK2KkZsrDx5w1mQv/ORFGbvF2csc+tX2QdNGa9SNfPXwLX0h0dvT2h5R
	IvcipsoIujCFdhBsONK3rwaLwmg+DHPcJtjX6RW/F/8vhX5wtaOKDDHcHl2u6Ki1iyYBkV2kN65
	Ls3ZdtLG7CDP7xsvv0bt9txBOp1GDmZhDlDpBUGNodI9Pn6BJ8wB8aySGQSIqxnmXW7avt4yjVa
	wIQ2i/wXzmUhhfgEZN5wm7Tkot1EHjgz26xkz2DCk5Rs+UtIpSww6ZP40MNOTH5+jL3D4+c1qsv
	X83TwJaL/6A6qjWb2mP9EKMEwuW6mK2RXZv47nqnZav0mQNeCgBwWw5OPwr635fCX6X8+eaPXow
	CF9+lImgcFPQ7d82Oy+7grfhmdwcuwl1yxnVmDwpq38IRNh08JH3m6g8IQ==
X-Received: by 2002:a17:90b:5590:b0:3bb:7b71:4f9 with SMTP id 98e67ed59e1d1-3bbbaeb5c2fmr8493001a91.2.1798121673797;
        Thu, 24 Dec 2026 06:14:33 -0800 (PST)
Received: from localhost ([154.192.225.20])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3bbe7c50692sm9354646a91.7.2026.12.24.06.14.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:14:33 -0800 (PST)
From: Umer Saleem <umer.saleem.lke@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH] btrfs: fix delayed_refs_rsv size leak on failed rw remount
Date: Thu, 24 Dec 2026 19:14:27 +0500
Message-ID: <20261224141427.126433-1-umer.saleem.lke@gmail.com>
X-Mailer: git-send-email 2.47.3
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

When a read-only filesystem is remounted read-write with space_cache=v2,
btrfs_reconfigure() sets FREE_SPACE_TREE before calling
btrfs_remount_rw(), which goes on to create the free space tree. If
creating the tree fails, the transaction is aborted and the remount
error path restores the old mount options, clearing FREE_SPACE_TREE while
the aborted transaction's delayed refs are still pending. They are only
dropped later, during unmount.

btrfs_calc_delayed_ref_bytes() doubles the delayed ref reservation size
while FREE_SPACE_TREE is set. The refs created while building the free
space tree are accounted at twice the size, but when cleanup drops them
the option has already been cleared and the release is calculated at the
single size. The other half stays in delayed_refs_rsv.size and triggers
the WARN_ON(fs_info->delayed_refs_rsv.size > 0) in
btrfs_release_global_block_rsv().

Save the FREE_SPACE_TREE sizing decision in the transaction's
delayed_ref_root when the transaction is created, and use that value for
both reservation and release accounting. Forward-looking reservations
still go through btrfs_calc_delayed_ref_bytes() using the current mount
option.

Fixes: c18e3235646a ("btrfs: reserve extra space for the free space tree")
Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261223171708.1737658-1-cucdylandeng@gmail.com/
Signed-off-by: Umer Saleem <umer.saleem.lke@gmail.com>
---
 fs/btrfs/delayed-ref.c | 25 +++++++++++++++++--------
 fs/btrfs/delayed-ref.h | 36 ++++++++++++++++++++++++++++--------
 fs/btrfs/extent-tree.c |  8 +++++---
 fs/btrfs/transaction.c |  2 ++
 4 files changed, 52 insertions(+), 19 deletions(-)

diff --git a/fs/btrfs/delayed-ref.c b/fs/btrfs/delayed-ref.c
index 8bc1929237f7..359301b16c20 100644
--- a/fs/btrfs/delayed-ref.c
+++ b/fs/btrfs/delayed-ref.c
@@ -56,20 +56,24 @@ bool btrfs_check_space_for_delayed_refs(struct btrfs_fs_info *fs_info)
 /*
  * Release a ref head's reservation.
  *
- * @fs_info:  the filesystem
- * @nr_refs:  number of delayed refs to drop
- * @nr_csums: number of csum items to drop
+ * @fs_info:      the filesystem
+ * @delayed_refs: the delayed refs root of the transaction
+ * @nr_refs:      number of delayed refs to drop
+ * @nr_csums:     number of csum items to drop
  *
  * Drops the delayed ref head's count from the delayed refs rsv and free any
  * excess reservation we had.
  */
-void btrfs_delayed_refs_rsv_release(struct btrfs_fs_info *fs_info, int nr_refs, int nr_csums)
+void btrfs_delayed_refs_rsv_release(struct btrfs_fs_info *fs_info,
+				    struct btrfs_delayed_ref_root *delayed_refs,
+				    int nr_refs, int nr_csums)
 {
 	struct btrfs_block_rsv *block_rsv = &fs_info->delayed_refs_rsv;
 	u64 num_bytes;
 	u64 released;
 
-	num_bytes = btrfs_calc_delayed_ref_bytes(fs_info, nr_refs);
+	num_bytes = __btrfs_calc_delayed_ref_bytes(fs_info, nr_refs,
+						   delayed_refs->free_space_tree_sizing);
 	num_bytes += btrfs_calc_delayed_ref_csum_bytes(fs_info, nr_csums);
 
 	released = btrfs_block_rsv_release(fs_info, block_rsv, num_bytes, NULL);
@@ -90,13 +94,17 @@ void btrfs_update_delayed_refs_rsv(struct btrfs_trans_handle *trans)
 	struct btrfs_fs_info *fs_info = trans->fs_info;
 	struct btrfs_block_rsv *delayed_rsv = &fs_info->delayed_refs_rsv;
 	struct btrfs_block_rsv *local_rsv = &trans->delayed_rsv;
+	struct btrfs_delayed_ref_root *delayed_refs;
 	u64 num_bytes;
 	u64 reserved_bytes;
 
 	if (btrfs_is_testing(fs_info))
 		return;
 
-	num_bytes = btrfs_calc_delayed_ref_bytes(fs_info, trans->delayed_ref_updates);
+	delayed_refs = &trans->transaction->delayed_refs;
+	num_bytes = __btrfs_calc_delayed_ref_bytes(fs_info,
+						   trans->delayed_ref_updates,
+						   delayed_refs->free_space_tree_sizing);
 	num_bytes += btrfs_calc_delayed_ref_csum_bytes(fs_info,
 						       trans->delayed_ref_csum_deletions);
 
@@ -406,7 +414,7 @@ static inline void drop_delayed_ref(struct btrfs_fs_info *fs_info,
 	if (!list_empty(&ref->add_list))
 		list_del(&ref->add_list);
 	btrfs_put_delayed_ref(ref);
-	btrfs_delayed_refs_rsv_release(fs_info, 1, 0);
+	btrfs_delayed_refs_rsv_release(fs_info, delayed_refs, 1, 0);
 }
 
 static bool merge_ref(struct btrfs_fs_info *fs_info,
@@ -742,7 +750,8 @@ static noinline void update_existing_head_ref(struct btrfs_trans_handle *trans,
 
 		if (existing->total_ref_mod >= 0 && old_ref_mod < 0) {
 			delayed_refs->pending_csums -= existing->num_bytes;
-			btrfs_delayed_refs_rsv_release(fs_info, 0, csum_leaves);
+			btrfs_delayed_refs_rsv_release(fs_info, delayed_refs, 0,
+						       csum_leaves);
 		}
 		if (existing->total_ref_mod < 0 && old_ref_mod >= 0) {
 			delayed_refs->pending_csums += existing->num_bytes;
diff --git a/fs/btrfs/delayed-ref.h b/fs/btrfs/delayed-ref.h
index 5ce940532144..dda7526834fa 100644
--- a/fs/btrfs/delayed-ref.h
+++ b/fs/btrfs/delayed-ref.h
@@ -256,6 +256,15 @@ struct btrfs_delayed_ref_root {
 	 * the snapshot in new_root/old_roots or it will get calculated twice
 	 */
 	u64 qgroup_to_skip;
+
+	/*
+	 * Whether delayed ref reservations for this transaction use the
+	 * FREE_SPACE_TREE multiplier. Set once when the transaction is created
+	 * and never modified, so reservation and release accounting stay
+	 * symmetric even if the mount option changes before delayed refs are
+	 * dropped.
+	 */
+	bool free_space_tree_sizing;
 };
 
 enum btrfs_ref_type {
@@ -306,27 +315,36 @@ extern struct kmem_cache *btrfs_delayed_extent_op_cachep;
 int __init btrfs_delayed_ref_init(void);
 void __cold btrfs_delayed_ref_exit(void);
 
-static inline u64 btrfs_calc_delayed_ref_bytes(const struct btrfs_fs_info *fs_info,
-					       int num_delayed_refs)
+static inline u64 __btrfs_calc_delayed_ref_bytes(const struct btrfs_fs_info *fs_info,
+						 int num_delayed_refs,
+						 bool free_space_tree)
 {
 	u64 num_bytes;
 
 	num_bytes = btrfs_calc_insert_metadata_size(fs_info, num_delayed_refs);
 
 	/*
-	 * We have to check the mount option here because we could be enabling
-	 * the free space tree for the first time and don't have the compat_ro
-	 * option set yet.
-	 *
 	 * We need extra reservations if we have the free space tree because
 	 * we'll have to modify that tree as well.
 	 */
-	if (btrfs_test_opt(fs_info, FREE_SPACE_TREE))
+	if (free_space_tree)
 		num_bytes *= 2;
 
 	return num_bytes;
 }
 
+static inline u64 btrfs_calc_delayed_ref_bytes(const struct btrfs_fs_info *fs_info,
+					       int num_delayed_refs)
+{
+	/*
+	 * We have to check the mount option here because we could be enabling
+	 * the free space tree for the first time and don't have the compat_ro
+	 * option set yet.
+	 */
+	return __btrfs_calc_delayed_ref_bytes(fs_info, num_delayed_refs,
+					      btrfs_test_opt(fs_info, FREE_SPACE_TREE));
+}
+
 static inline u64 btrfs_calc_delayed_ref_csum_bytes(const struct btrfs_fs_info *fs_info,
 						    int num_csum_items)
 {
@@ -408,7 +426,9 @@ struct btrfs_delayed_ref_node *btrfs_select_delayed_ref(struct btrfs_delayed_ref
 
 int btrfs_check_delayed_seq(struct btrfs_fs_info *fs_info, u64 seq);
 
-void btrfs_delayed_refs_rsv_release(struct btrfs_fs_info *fs_info, int nr_refs, int nr_csums);
+void btrfs_delayed_refs_rsv_release(struct btrfs_fs_info *fs_info,
+				    struct btrfs_delayed_ref_root *delayed_refs,
+				    int nr_refs, int nr_csums);
 void btrfs_update_delayed_refs_rsv(struct btrfs_trans_handle *trans);
 void btrfs_inc_delayed_refs_rsv_bg_inserts(struct btrfs_fs_info *fs_info);
 void btrfs_dec_delayed_refs_rsv_bg_inserts(struct btrfs_fs_info *fs_info);
diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index 517078a89a29..6df488a28aee 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -1921,7 +1921,7 @@ u64 btrfs_cleanup_ref_head_accounting(struct btrfs_fs_info *fs_info,
 		spin_unlock(&delayed_refs->lock);
 		nr_csums = btrfs_csum_bytes_to_leaves(fs_info, head->num_bytes);
 
-		btrfs_delayed_refs_rsv_release(fs_info, 0, nr_csums);
+		btrfs_delayed_refs_rsv_release(fs_info, delayed_refs, 0, nr_csums);
 
 		ret = btrfs_calc_delayed_ref_csum_bytes(fs_info, nr_csums);
 	}
@@ -2057,8 +2057,10 @@ static int btrfs_run_delayed_refs_for_head(struct btrfs_trans_handle *trans,
 
 		ret = run_one_delayed_ref(trans, locked_ref, ref, extent_op,
 					  must_insert_reserved);
-		btrfs_delayed_refs_rsv_release(fs_info, 1, 0);
-		*bytes_released += btrfs_calc_delayed_ref_bytes(fs_info, 1);
+		btrfs_delayed_refs_rsv_release(fs_info, delayed_refs, 1, 0);
+		*bytes_released +=
+			__btrfs_calc_delayed_ref_bytes(fs_info, 1,
+						       delayed_refs->free_space_tree_sizing);
 
 		btrfs_free_delayed_extent_op(extent_op);
 		if (ret) {
diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
index df3a3c78e681..821545cf8885 100644
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -381,6 +381,8 @@ static noinline int join_transaction(struct btrfs_fs_info *fs_info,
 	cur_trans->start_time = ktime_get_seconds();
 
 	memset(&cur_trans->delayed_refs, 0, sizeof(cur_trans->delayed_refs));
+	cur_trans->delayed_refs.free_space_tree_sizing =
+		btrfs_test_opt(fs_info, FREE_SPACE_TREE);
 
 	xa_init(&cur_trans->delayed_refs.head_refs);
 	xa_init(&cur_trans->delayed_refs.dirty_extents);
-- 
2.47.3

