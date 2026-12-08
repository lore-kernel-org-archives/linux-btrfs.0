Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757802;
	b=nALwYQsGrcNCz+w3P1ze527Rq7uLWoFlXDDHvsEnERxrL5xh/03YsJKHX3YscGdeqLe4
	 pJ+5YRW/yQSOHqK1wNOxgTIwpXoNQSciSCydIcHnIni/6Uc+UHcw1MBV0Trukh0cV8GU3
	 NH8+bLtvqilbu/lQn0ekgbLmxCp0JNl5XxeR/LZlXdU9ZoqetU/nkbNZSWnsuCj+v6ljY
	 p5bAnXJj3rSl136CERlP4tOwIUqX7MOH7vFZCkYQ6j25p+FKhR7gLY27cYNpiAEojaXcs
	 duSP4eJ7f1HHTQnvZ6ZuNZbClLzR5OfPRhzOGJs5Au+sju0t1uTYqD8G3XhjapjD+/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757802;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6AciQW/lWQCLQNPdStwkXhAB9CK6zDqBcZVEdT+zM/g=;
	b=iYRWgSFrw7vwBAa8HN9zMfocXhd8L+nQTf+y6V2+Fp3mPdV613u5LUay2cwW6WkYNqar
	 o6f8r3Kr+zjhn8pDx7Q61OPtULWss/c0NLz6e6XiL6EBXsqxWj4EYjchnCMeyWqwlR4+E
	 i+9QN+x3/O6751vOS6ksErnXSw+TVixTe+QhnfOCMk87PdpAiQZx6Yw8x3wQaifRUTWAE
	 /amiDxirHdvOTNHOOhPkaAEWKPjnO2Kk9y9ruAoOnGn93lRGkpnFUU+/MD8XUxOIvjqZi
	 eEht7nm1F3q1QL83teWFkZQPMNaJpiKlQqe/pUTZeCmF2iAJB+dN9UAan2hiR9QF0bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6bohdSg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6866606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 19:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6bohdSg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59A81F0092B
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 19:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757802;
	bh=6AciQW/lWQCLQNPdStwkXhAB9CK6zDqBcZVEdT+zM/g=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=n6bohdSgtWYfHu7INgl15QsoZUv7oRVGp3UaWzwvvRAcMZ7ncVziGASS4vuAMMkf0
	 GnUWH20ARDzumS4vc+ANfPcEdGuX3Up35YrpMejDhbgDLryl6cCq2NNlT/VGNBGo1D
	 gU6MVJU6Q6ke72u0KKTjTCeMMQoysIi7skGjf8waMZ4k7IkPPanyaEvRkrknOEeari
	 rGx1YdHqkjD5nvUSCoiX6ACW87bM70I1Obvx5NN2rRX8E/kVyvFP776Zg+d8KI0pf5
	 jHXI9xw/FSlH0QB5gaORWpHCl7e2iUPF5o03HaROe/7OzNyBWkU2ySjmtk+EsXUX/5
	 7FpvUPj0RzqEA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: don't clear dio locked bit when releasing folio
Date: Tue,  8 Dec 2026 19:23:08 +0000
Message-ID: <85ac548dde8bb2e117e4544c3e658d2a3648f8fb.1796757701.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <45501f183616df847c8228b52cf12ef43f6ad0b2.1796754885.git.fdmanana@suse.com>
References: <45501f183616df847c8228b52cf12ef43f6ad0b2.1796754885.git.fdmanana@suse.com>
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

Early when a direct IO write starts, at __iomap_dio_rw(), it invalidates
any pages in the page cache with kiocb_invalidate_pages(). From there we
end up at btrfs_release_folio() and try_release_extent_state(), where we
accidentally clear the bit EXTENT_DIO_LOCKED from the inode's iotree for
the folio's range:

  clear_bits = ~(EXTENT_LOCKED | EXTENT_NODATASUM | EXTENT_DELALLOC_NEW |
                 EXTENT_CTLBITS | EXTENT_QGROUP_RESERVED |
                 EXTENT_FINISHING_ORDERED);

  ret2 = btrfs_clear_extent_bit(tree, start, end, clear_bits,
                                &cached_state);

That's because we forgot to add EXTENT_DIO_LOCKED to the mask.

So we can end up removing EXTENT_DIO_LOCKED set by a concurrent task
that is doing a direct IO read or a direct IO write and waiting for an
ordered extent in lock_extent_direct().

Also a folio may be released through memory reclaim, so we also end up
in try_release_extent_state() and clear EXTENT_DIO_LOCKED after being
set by another task doing direct IO.

Fix this by replacing EXTENT_LOCKED with EXTENT_LOCK_BITS, which
ORs EXTENT_LOCKED with EXTENT_DIO_LOCKED.

Fixes: 7e2a59508472 ("btrfs: introduce EXTENT_DIO_LOCKED")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---

V2: Update changelog, per Sashiko's review.

 fs/btrfs/extent_io.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 892f9a6f35a8..38fc842e5975 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -3038,7 +3038,7 @@ static bool try_release_extent_state(struct extent_io_tree *tree,
 	    !(range_bits & EXTENT_FINISHING_ORDERED))
 		goto out;
 
-	clear_bits = ~(EXTENT_LOCKED | EXTENT_NODATASUM | EXTENT_DELALLOC_NEW |
+	clear_bits = ~(EXTENT_LOCK_BITS | EXTENT_NODATASUM | EXTENT_DELALLOC_NEW |
 		       EXTENT_CTLBITS | EXTENT_QGROUP_RESERVED |
 		       EXTENT_FINISHING_ORDERED);
 	/*
-- 
2.53.0

