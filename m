Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586220;
	b=rnYo1Kfo43QhIFNkXhWDEp5NmS2P8gqWDH1CDzQyaO0wc02jj6/QWWF/prgt8dO3q1nL
	 byYop2WJ0g3i6RlztUtYWQgWAjKdkclzHI8UaDRgVdQmIaFYuWWzW8/tslcip8SU3eIbQ
	 GDfGx/cTY7daD64D7vkNe/HMPoU8CFAtOmyfcu2pXm1UfEhuyN+1zLaI8Ovfbb8MQAzUD
	 My0ZvCMTFvlLu9Jl41EDpf9xkvthA/7vLtoDvyj/09c9+SYNl12TUUz3wk0JNGDDKjqTY
	 gAXkpsSuswoottypmJEgmRF/lLLH8VQsaFcvWTeFa5od7Sb/N9iMRBYRd/Ma4GN10tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586220;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vpS3L4YrVuPsB1HaJ3Ma4hMr8uBuJbRtvilwtPOqJS4=;
	b=yW9wpP1SKA7hP8KWH8YenUHACe7ACJ9iQnzEpqhxA2Ljw73slNhz9FWSUKsv0ENuUF1I
	 UBnpN0fmpYTR6bOJ0By6YUH+qE6ABhfG9+y47kGu0gpGlod+Uw+QBsY6quS2EMJbgMqul
	 nAytsmq9Dj7pOP0w3hiKygv1ga9tua6wIR1eWJnK8W+0pr/4SUvE/DQ/nHbrACOxYjoUZ
	 4jk6j3tponZowwB3grVn9MKBoM9+cNx0Rn8TxFZ82FZl1RajA5HTosKdr/M8GYMySXeJv
	 sVzI3XvJ0znAnKDtJVb/310tTrbPmiJ60Y+qLgvHTjVHRDoYE+oc2Un+aEbBQ5x5JdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsoighsl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4A3606A681
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsoighsl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270641F00A21
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586220;
	bh=vpS3L4YrVuPsB1HaJ3Ma4hMr8uBuJbRtvilwtPOqJS4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=dsoighslLIV7t4lW1wIix9xM/lg48C9SA7ZT6GgKRpwyM9rDwtPv8z85IVeMgLtNL
	 mghAw0C17rzuJ7Zxi2C+Z/dTQ+MZy7JB88/kd/PPvthgere6H7WcZlEOcr/oBYdzuw
	 07itCOZ/dC1dQ92srJfBm+ayQkWKDUSW0RQxPx7Y1XG/s0a2MPvcwAn0sxrI5PoAvV
	 gaQe9TrgS5BBXwfeQQEp0v5Zwb/dB2RksVgYt2l6a6P/BpKc813DC2lsOSVIyDU+8g
	 BtBU4bBF1jCWZtv0W/k4SWHMTHCflEBEXHej+Jl7gN2lOWVgtl1q4coBvgvy9SaGNE
	 e+hbANkp/e3Bg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 5/8] btrfs: avoid iotree ops when not passing bits to extent_clear_unlock_delalloc()
Date: Sun,  6 Dec 2026 19:43:28 +0000
Message-ID: <653e131e81ad96ccb0cf5e1afefd0c3d4faf5cc2.1796517648.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796517648.git.fdmanana@suse.com>
References: <cover.1796517648.git.fdmanana@suse.com>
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

We have two callers of extent_clear_unlock_delalloc() that don't pass any
bits to clear in the inode's iotree. Both are in run_delalloc_nocow(), one
of them is for the non-error path, very common, and the other for an error
path. While this is not a problem, it's currently not efficient because it
results in locking the inode's iotree and search/iterate the underlying
rbtree for nothing.

So make extent_clear_unlock_delalloc() skip the iotree operation if its
clear_bits argument is 0.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/extent_io.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index d92dee95b290..448071339d62 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -491,7 +491,9 @@ void extent_clear_unlock_delalloc(struct btrfs_inode *inode, u64 start, u64 end,
 				  struct extent_state **cached,
 				  u32 clear_bits, unsigned long page_ops)
 {
-	btrfs_clear_extent_bit(&inode->io_tree, start, end, clear_bits, cached);
+	if (clear_bits != 0)
+		btrfs_clear_extent_bit(&inode->io_tree, start, end, clear_bits,
+				       cached);
 
 	__process_folios_contig(inode->vfs_inode.i_mapping, locked_folio, start,
 				end, page_ops);
-- 
2.53.0

