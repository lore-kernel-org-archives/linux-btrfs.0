Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588948;
	b=WSOaTJkMo0nx/qoeCNNc8cCHshDVDsmXYOgBfJHKHNLuWP9GKZpH7BpOE8OONX/Gxb7S
	 lTzh41CTqDrEa90Wt7zW3SMg93RboXiGXK1dA/S0lY1wapVC5FLAtq+LCqlxmwNC2vJR1
	 jjAc1OZ79KRAXFaNrYv85n4JK7R9L9kdBAk4h7bYg4NetXp8Ga0XJQfPnydYj3j69fc/o
	 JZa31Ydm9B6INcYAAA92oQ3N1zdWHGkByN7l21joJFtLATbkukIKWrpT9Ho164utcnJbj
	 v8MGum77l3Ndyt8OBuMCplxSgkKMs7C0jQ8/7InoKPZWa5gzms4ZgoKyQ97ZmOYcOyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588948;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eVdI4/nR0jPHcgH6t5KEEeiuf1gpYQmFiMFEEHRxB0g=;
	b=ibJX7S9LLnsGNKJNhO6qaxWcVFjci2f9/TXhS4zMsvsJLTVXpKzHTrYzWp68UDz177aP
	 bOLR3xTu4+MZWtcLhlf6ykRZbEC6FTWduoOePRpWlcj0GA9dBDHpHaq7DSEfCQKTULLZy
	 VQYsnSSebtW4Z+YTGnrvwg8Fck1sl7NtdnxpuwjFmGq50rHNU6PJ+Jafz5cKHKjUuBuNk
	 SFL+GqKgJbTMOUo4p4Ibv4V/9YSPGIH3IFl9DfBgQzw5K700GlRx8PNDXCidZH5RR5bfB
	 JvMqgpJr7bQ6ZniMXeNHjCw47IsH6MB7vw9ymOqmNdLJQBkMeb/H4Ly3vUdBcCtk86w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMuUCKBT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A39606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMuUCKBT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90CCA1F0093B
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588948;
	bh=eVdI4/nR0jPHcgH6t5KEEeiuf1gpYQmFiMFEEHRxB0g=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=FMuUCKBTOM3t9S3AograXWewTj5YkIFZ7/lWMJ8Omw9zpxeZEwp/IY1UkyjxobrcR
	 h7A9fIT8qDCrh7uLhBLZ34rRaOi0lAw47+RKUYq0xZpzbn+FbxdCvDxRQJX104INdM
	 HdUiqzV2e37It2CPa+bq2/w+P+giUFSgGtq1OKBfJU2aFwYL9cp3ug3tMqt9nbNGiL
	 QOj3SzykeLybjG2AsA3zEjQ8Ez1UKOG6yI3/GA7kzjEN2TPYtaSAMLQMmd4GETlKX/
	 jFlD7u37uuZAxvNRUn53pEAmx5Y6YQFNFNaCJrSquUBP3FT8S+aA9gPlBcxPBnDu0O
	 hAEaIbR90hNNQ==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 3/7] btrfs: fix extent range cleanup on error in run_delalloc_nocow()
Date: Sun,  6 Dec 2026 20:28:58 +0000
Message-ID: <ebbb644b96ee158e3a9fb6ec5d04ae0068c48a4a.1796588594.git.fdmanana@suse.com>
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

We should not clear EXTENT_LOCKED and EXTENT_DELALLOC from the inode's
iotree range in case we had an error because nocow_one_range() and
fallback_to_cow() already do that regardless if they succeed or fail.

By clearing them we risk clearing a range that in the meanwhile was
already locked/marked for dellaloc by another task.

Fixes: 737852c060fb ("btrfs: keep folios locked inside run_delalloc_nocow()")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/inode.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index a374a11e5caf..643465a5770a 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -2262,10 +2262,14 @@ static noinline int run_delalloc_nocow(struct btrfs_inode *inode,
 
 	if (oe_cleanup_len) {
 		const u64 oe_cleanup_end = oe_cleanup_start + oe_cleanup_len - 1;
+
 		btrfs_cleanup_ordered_extents(inode, oe_cleanup_start, oe_cleanup_len);
+		/*
+		 * EXTENT_LOCKED and EXTENT_DELALLOC were already cleared by
+		 * nocow_one_range() or fallback_to_cow(), so don't pass them.
+		 */
 		extent_clear_unlock_delalloc(inode, oe_cleanup_start, oe_cleanup_end,
-					     locked_folio, NULL,
-					     EXTENT_LOCKED | EXTENT_DELALLOC,
+					     locked_folio, NULL, 0,
 					     PAGE_UNLOCK | PAGE_START_WRITEBACK |
 					     PAGE_END_WRITEBACK);
 	}
-- 
2.53.0

