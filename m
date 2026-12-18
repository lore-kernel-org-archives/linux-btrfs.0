Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585959;
	b=MiNSMjSzWxfOtR7HIUwdtWnjJVkQg74YifHuAzZ6XvDRWNzR8LWo/cvAmQ5eY9He1yEh
	 gXuZQeiHRnTzevgHqxUlONSKAvwHiq530JA9XH4w7VX4ba90l4Q63wdg3Y3rL/rsySohc
	 asFFtBrbeUZ0cvOpJoNSBoyRTmD/Ivi7qJuvoZggd0CvtuzlquE1qlC2CTBt0vuZSpKm/
	 M3ztDZl2qiDD+s/QvGBRGityLbFMaJqBO4wc5f08pf16q/Ijfg8a+iNvL220EMOZdMG6F
	 0RRRpK1RgsWZklNnJs632yi2nXXcqgx2PL7QB6xve0ah6QS/FJ4YyVIRZAKLOFDou7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585959;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6cv56WH7t6efRDZZdM0rU+OUj9HTNKrImAenWo+4wxo=;
	b=s6o5DO0Dn0cFNFiBunTXG9pXCmszdiPEh8Em6x3WiXfAO/wnA88OwOa26PRwwFj+1bl/
	 Eb71Vuc9Jz5uWQpy3zEfZJhpA/nBhTHXiKv/KKNq4L7h/kjjdGLUAax4BOnedFXA8Zovd
	 dBZZ8sYdM2Vzy6C3u+rtO5hUv/XvOV3KTbZc7XNFFYwfhiU4gJ3VZiheLp5z0YAydoB8Y
	 ujiSLbvWWoBSmy0py8jj0/rzivBK4aGmqsfAoy8C50INR6N3e+jXOpLICS/9A0B4fkvsp
	 79PlwUIZ9G5NOFDGDj9QnEl3wE3Lms7tNo4AvYbO/eVNKMc0job7/fGAOXR9gLQXL8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZsqi1n3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76805606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 09:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZsqi1n3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576091F000DE
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 09:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585958;
	bh=6cv56WH7t6efRDZZdM0rU+OUj9HTNKrImAenWo+4wxo=;
	h=From:To:Subject:Date;
	b=kZsqi1n3do0yAsV2XyZJaWBQ/9TIVcHE4E7XlllwzVUs6s3P+8XftoeT/qaMhKjo6
	 XJ1sHMZwMxf2VfryaANiBdUkzfzjD/SW2t1nHGfh4otG90wKCnHXimjK9uB01dCAtG
	 LltWOvrH37BWiGcYOd3P0P/9Zwy2qjggPV148ZeJ4/JEJSq9NgLnvrk4VAnIUo2VIu
	 7dp/LBd63WnWopmau1KBABgAVWW3enX18PxWpR/tDSA3b6x9AO8j22T69xbwLt2Iml
	 kYkmKRsC4TtQ8S/BVLXs1NtWbiBucCBLRbzdFaU9LPK2/LsmGRn0/Gnl/42DfLzvf+
	 9idx6lI+d9q9g==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: fix iput imbalance on failure to allocate path in log_new_dir_dentries()
Date: Fri, 18 Dec 2026 09:25:54 +0000
Message-ID: <9536d5783a23f394a0515ca945ea27b33113d5ee.1797585929.git.fdmanana@suse.com>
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

If we fail to allocate the path, we jump into the out label where we add
a delayed iput for the inode, however we did not get a reference for it,
leaving it unbalanced. Fix this by doing the ihold() before allocating
the path.

Fixes: bb10bfba7526 ("btrfs: tracepoints: add trace event for log_new_dir_dentries()")
Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261218074924.3364401-1-cucdylandeng@gmail.com/
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index a27fbee6c910..5841ed538022 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5950,15 +5950,15 @@ static int log_new_dir_dentries(struct btrfs_trans_handle *trans,
 
 	trace_btrfs_log_new_dir_dentries_enter(trans, start_inode);
 
+	/* Pairs with btrfs_add_delayed_iput() below. */
+	ihold(&curr_inode->vfs_inode);
+
 	path = btrfs_alloc_path();
 	if (!path) {
 		ret = -ENOMEM;
 		goto out;
 	}
 
-	/* Pairs with btrfs_add_delayed_iput below. */
-	ihold(&curr_inode->vfs_inode);
-
 	while (true) {
 		struct btrfs_key key;
 		struct btrfs_key found_key;
-- 
2.53.0

