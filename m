Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588949;
	b=E2zoxspUN4wJAUQ4LbPKzU4zEvxcb7MrBkxwRF+86EpXeKUKPbZeU97cvoQUc9jI2Sfg
	 6S/hK0Ir1DLDO41nf85uj2tMkRgCtgLkaAm19agEKKAhB3Qe/lHsVyzoOeWWAyiwsM+1+
	 eUeKwB2d7/+892kcyb3Vk8qrsqJw+wQskzkA6w+tjq8vY5otFWfX1X/0L5X7r1aj9cXso
	 fBqDbh28hR2v0YqiNCSKnYRFTn3lF+WMkU7XKubgAKhovNakVgLtugRUPfSv6u7CtmrQy
	 FP/sNjA1bIGalQ5aH0oQkA3OHlMhaRqMsIpy7pJOEAeGiGTW46GhUQXSNceZlHd218g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588949;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vpS3L4YrVuPsB1HaJ3Ma4hMr8uBuJbRtvilwtPOqJS4=;
	b=mlgMZ174VZKO3WmGkTV94lX9Aig0KbuZweINxaerR6D6ZIyAVVn8XknM+j2slCBr+Mph
	 uVpdIktSQUNihmvg+p7kjZfp839ffhlMSA2aHXfpG+7P7qa9vpwaUIDEeL8//5/gxYiYI
	 I95mryI1BT69J0UcsIjxY7dYMahvZPL0ZTYaHH7RNsvWUNMs+lsfveg1kA9r5MNS+EJh+
	 cGZGrjoPkgrST93ElFpS8H3DvuFQ15XTnZoqrqTRHSva0jjdrpCaeIx4oVnM7wslgnzkd
	 sBK6Bk16QAQl9grJeirAh+IK9khsnbf4puRt2w5/1dd1cgV55zed2q93amrVDSmaENw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyOi1f4e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EC7606A330
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyOi1f4e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D451F0092B
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588949;
	bh=vpS3L4YrVuPsB1HaJ3Ma4hMr8uBuJbRtvilwtPOqJS4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=YyOi1f4ev8ykI6OLt8dexFhy3HV+UU3ageCFg0keWHBuizjQwrUP06GG66LYwmc+m
	 iMUQ8V/IDAfSRPHgSjZA3RA8OykUjBQxeszKb3nagG6DHuSJFnOs1v5EadfJcGqMUK
	 DPEs7/PYRl6xAKOb6ypKJ8nvbGmfaWyyIglp73Bi733UhUvg5NRVabXIFAKBE0xK8A
	 e7lBMFucUSSSkwWGSYL8w1ykl82m3jXaQJh2wV+THyhS+Zd0vHMS8VIpRsnIO3iQVO
	 duCgD0Sch4ycb3T+0VO+ixG1X9VkU/mb62Z50tX+HYTi3S2HhwXvsZ2gFQ460FXD9q
	 IEjNu2fPbFcnQ==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 4/7] btrfs: avoid iotree ops when not passing bits to extent_clear_unlock_delalloc()
Date: Sun,  6 Dec 2026 20:28:59 +0000
Message-ID: <064f59f06fe3390a57015949d0f36d6f9de3aebe.1796588594.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796588594.git.fdmanana@suse.com>
References: <cover.1796588594.git.fdmanana@suse.com>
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

