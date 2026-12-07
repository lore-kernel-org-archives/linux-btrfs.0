Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653513;
	b=Jp+hKJiI/DIkFWylbLUQxtR5+j1SVboOhEAytQkRmBVdj1/XGD6BGjb0dDZcZ9aN/hvf
	 /i97mDwy6+bsZv9y0EY6WjsxoBImjtVM8QKqpm5QVEci/u/rppg3xyQfXAsxAVwmMbTJg
	 EeboG+2mxyMRa1Lf7bRJE5zujolXqC/bQADFoNRB8HExDOK0jRnM29AFBV2W4qQ5RuCRn
	 J998rERHpkIj80M+T4pJYXTJ3p3svLtBnqhDaztrhyXlUVv1gxxLoPCCCIWqtfkz7SnlH
	 wVmnTIlNtGPmhy5xk35HjJHYl10ikDx/be5A+GG0azzX1hWkE6B1uo71Ds9T2S5qKPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653513;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6+abzfAE6vXOQZs30bKVsg+WRNUi/dx3OPsKsTBPA+E=;
	b=uVIb3d0aX2wtr6qXz8FNR9K6eanPzhyiLVUmtFANqtNBCCPQDvsYX+CPZWSxXSm7wUjE
	 yQmtqWRfFPp6jlrOxbK2Qg0CwzKsA/9VNrZbStbefjx7yGFpT2KTlIFBuUcnU6PiL202P
	 E5ZqDbiucNz5KPUAYC1NMo+e3dl2f4DU3Exs62as3RlWm4lsGPRzLhDZZ4B2GRhcdZV1K
	 /fTgFLnLjQGczvDTvZFe4cPdpjs9NDA7TElRqdU8rUj0dtyLq80NMegqrzuKchdcyT49L
	 FdSUiUydFayf29dQ6zAhDERqzh+FdfTvTKVgO9zYK1PKl7H9S3AarudQnqTMRhjAkuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGcnL9OP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897B4606A324
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGcnL9OP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9E361F00A11
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653513;
	bh=6+abzfAE6vXOQZs30bKVsg+WRNUi/dx3OPsKsTBPA+E=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=PGcnL9OPFJ/WIh1l+EGIoipwsUwMMuR8pocC3VmDPZ9vP8QQvJjVlDv2N1utx3yGP
	 XEjHcfO0iU7hEfKRV3tBrHc+fqPi7oXSkZvLqBaVPfMroQ6ikQNdeO46eFC/ABWz8W
	 DmL/T1SB76L7BFe8J5+NulXqYWWDbdHE1JdJgBbzHkJX2HavjFVap3zZhj64aro+xc
	 b5mkjV3l5yNZOx9oHautLQTJltYVzr4CDJUtHz/E7SPgndi33i/yB/tIEu0t3Y5sfP
	 EWz3IEH/SA2UHYHP0z3Dob2Aqktpz175XuqGmoD5kg8Tgb4f0W8tqgtKz3GXoYFqD2
	 RkWmmXN3ij30g==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 2/6] btrfs: remove redundant log_root parameter from log_csums()
Date: Mon,  7 Dec 2026 14:25:03 +0000
Message-ID: <2e6e31d7e0d0cec25dbcc98bc867b73a5351ed58.1796653355.git.fdmanana@suse.com>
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

There's no need to pass the log root as we can get it from the inode.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 01c4836cdcfd..593e24b310b9 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -4715,10 +4715,10 @@ static int log_inode_item(struct btrfs_trans_handle *trans,
 
 static int log_csums(struct btrfs_trans_handle *trans,
 		     struct btrfs_inode *inode,
-		     struct btrfs_root *log_root,
 		     struct btrfs_ordered_sum *sums)
 {
 	const u64 lock_end = sums->logical + sums->len - 1;
+	struct btrfs_root *log_root = inode->root->log_root;
 	struct extent_state *cached_state = NULL;
 	int ret;
 
@@ -4804,7 +4804,7 @@ static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
 
 		sums = list_first_entry(&ordered_sums, struct btrfs_ordered_sum, list);
 		if (!ret)
-			ret = log_csums(trans, inode, inode->root->log_root, sums);
+			ret = log_csums(trans, inode, sums);
 		list_del(&sums->list);
 		kfree(sums);
 	}
@@ -5047,7 +5047,6 @@ static int extent_cmp(void *priv, const struct list_head *a,
 
 static int log_extent_csums(struct btrfs_trans_handle *trans,
 			    struct btrfs_inode *inode,
-			    struct btrfs_root *log_root,
 			    const struct extent_map *em,
 			    struct btrfs_log_ctx *ctx)
 {
@@ -5112,7 +5111,7 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 			continue;
 
 		list_for_each_entry(sums, &ordered->csum_list, list) {
-			ret = log_csums(trans, inode, log_root, sums);
+			ret = log_csums(trans, inode, sums);
 			if (ret)
 				return ret;
 		}
@@ -5178,7 +5177,7 @@ static int log_one_extent(struct btrfs_trans_handle *trans,
 	btrfs_set_stack_file_extent_ram_bytes(&fi, em->ram_bytes);
 	btrfs_set_stack_file_extent_compression(&fi, compress_type);
 
-	ret = log_extent_csums(trans, inode, log, em, ctx);
+	ret = log_extent_csums(trans, inode, em, ctx);
 	if (ret)
 		return ret;
 
-- 
2.53.0

