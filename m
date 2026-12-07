Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651764;
	b=Msc5PAseSC4AuqNQW6KUc6nYBqSOZsi+B+vzK90a4zDB0zrnrTI2wDL4n16qTrDiDxaM
	 4dwagJA2vlJa9VhychPN/utQx6vh5UANxdjGSIl9dFx1CEBCA6M+SHKTxe2ScuwgKInS6
	 l/CImYic6h5CdnsBV5lxZQ0MwQ7HTBb7IKEHj1Xi/R90y6QKuopVvM1bLE1Aah7/tZafs
	 DDmhYNUIvEHPqQgG5bjzeCdRBLlyL/dbZhEhppuYJZI40qqW1kl5hvPOinQdansa1yvvI
	 xuwSeOpv6eM01f576WSf5g1qHVmAVbb3jUYpCvEX/gRQCv2SUMaCZqotq+YZQ/tNXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651764;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mPVRSSlVxsqJuqJfvhx9QKc5pyjyywwfDAbTh2mB2Bw=;
	b=LEE3NxXx0vcihLG0TILtFBwYjPLJHl9g69HW1bcyfJkgFZru6SsUiXk3be9cCC2bScS5
	 7q7E5gmULLvQAV+S8pUc2ocvPXiisLjFIZ9T4vm7WlsDIRf7MVkHD9LeLjQ1ByOzf3nzj
	 wFR4aZyIgt62tv1NbkV/VNnaaa6hpTAT2Nn8STKZTII8RXLP0bMsWwxMfNp2anMM8xe4q
	 BSKdMG5K8MOc6KrcfW5zWxJ5kYCTOfGVnnYsh5RBCJVLw12FcPa4jfreouUkl2Y+AMSdL
	 VjhsiShMqGvPGRQ/AXilKbvm0HOEhXsoln1r1sSoUNKXnmRT3fo8MAh7mna+kflhjeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6zF9C30;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49F4606A682
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 13:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6zF9C30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30BF21F0093B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 13:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651764;
	bh=mPVRSSlVxsqJuqJfvhx9QKc5pyjyywwfDAbTh2mB2Bw=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=G6zF9C30VFdOP1XktXVVcEG+ANWQ9PXM5Sd2luL5befgz/l56tN7wFzeddV+Iyzok
	 r+qde2isq7TDLHKKBRsU4nOLANp8TP2ZDNeuuP4Qwc+QNdteovHH2QLra6b+pTKthW
	 izO6Qt4R9xO3WnCjBtzEz9ZL3eHN18lNhfRTXTjFTuTZDfWUbqXmHPQi8Hd1lBU6vq
	 EyKhLe5Fp5SlVZEdxARA31xZGVUEROzsLbvA6tBr/oLFqb5RhMfLCUnCsJmBgn/di+
	 Ivl4CkF44ijpKgrn+eb+saYAxz6UNl/LmBlN+u9ZZXTo0mGBhXQWdku+Xm90/p2UDs
	 +f1k3JaG/GEfQ==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 2/6] btrfs: remove redundant log_root parameter from log_csums()
Date: Mon,  7 Dec 2026 13:55:53 +0000
Message-ID: <20010f5fd7ac88284f9c7b0dc6ed60bfa6941442.1796650570.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796650570.git.fdmanana@suse.com>
References: <cover.1796650570.git.fdmanana@suse.com>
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
 fs/btrfs/tree-log.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 01c4836cdcfd..5c831e28a242 100644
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
@@ -5112,7 +5112,7 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 			continue;
 
 		list_for_each_entry(sums, &ordered->csum_list, list) {
-			ret = log_csums(trans, inode, log_root, sums);
+			ret = log_csums(trans, inode, sums);
 			if (ret)
 				return ret;
 		}
-- 
2.53.0

