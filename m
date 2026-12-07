Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660351;
	b=qgcvZHrFnVSWh0fh30vDHzOssKwZDmR2bIzOP3MJUiwhSs1Ld540oue354YVTP4+2BfO
	 z9sV770VRxw42UGRzQECLGgqQsSRSyBNfZVxGjWQu8mi5HkCHc6WqiIEKK4FfCBGDUw7c
	 4yJfYMW3MLJopSDDv5oy7GtKYUdE4ospHrjVDFeGaqkzKOFbvpkHFI5iMVv0fmq70vvQ2
	 gHlnyvVLDS+5AnNl4K1ifwcXuCcf2oDFNdfWg7jW/w+ZuXADwcj91PNxA5Ckv92hyBlA9
	 H5LIUDPXShpXg27/2OYCYDDJUnRt4R073xdhDCIcBYtXwgb9QorZlokEiRo0cw7jw5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660351;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6+abzfAE6vXOQZs30bKVsg+WRNUi/dx3OPsKsTBPA+E=;
	b=jgapyeLifvSXlJdziqaOdyBjU2guujIncMKlq5gkN64TrlXcWi5i/+VMIoJijp285PW7
	 EXcEq256ql0J9num+rX3uIA0774Kl337QHOzQAlWwqz++3wWcvtoPNlbTd9iP6hiX4XGY
	 afjpoANZobx2nNxTJ3p4K0T1BLbef1lzB0pEokUjbxV2bHM5kf3Cma/yKs4K7nrchTtBp
	 DQiIJT+/jXrjNCq13vh0VCNSt1GZWKC/BCwzp8sP+SVR/8vQOTXMB5dQMypZphjvR8bEQ
	 eUcycO6nja8Vgd4qSxQ/uYP9dWi2iYERlSqgHDr7Lcf8s/dTlWwagd87V3DAQFVvKlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtcFjwkt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B3F606A337
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtcFjwkt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60D561F00A11
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660350;
	bh=6+abzfAE6vXOQZs30bKVsg+WRNUi/dx3OPsKsTBPA+E=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=XtcFjwktofBm+h9rdF1VbSvVwMRtYp0IQBx5ZrIokY5fPNJTH3hQ61134GkghXPKX
	 Haz6fb8vvOAjhnJ4ps3hGvU10n3knaabs7KpYWBKhO7ocZubtNRwhfAfrBSeLeBKbK
	 FqIHcxRbNmotrDXO9MKzRrclW0VptgEq2HS7M1c2rR3ne12FV8sx8jDFsAdiQkN3D0
	 tl3JjfVj0ySLDnT2+pXbVjSBI5jdGyhWHgV5aNbll+7dhcedfSy7MXnlQS8RPdLSRT
	 casGJKQvm5A1wCcYR6fv4oQDkmVO18/ZKL4dt18N3+2qjD1xkArjgfhlJ3B+Rvk1AA
	 0HbmRG0+za4eg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 2/6] btrfs: remove redundant log_root parameter from log_csums()
Date: Mon,  7 Dec 2026 16:19:00 +0000
Message-ID: <2e6e31d7e0d0cec25dbcc98bc867b73a5351ed58.1796660254.git.fdmanana@suse.com>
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

