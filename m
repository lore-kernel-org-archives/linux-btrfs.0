Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588951;
	b=gkkHVgQejxOnYfLfJF1C1Eq7YsOk9oKqvJz7+Oqho2CZG8OQZKx9RU27BFHnCqx17uVW
	 25oX53zWfRDkrHkpBvwnuq/BU61OLosRQ1YtApEFERLRFbA9pcP1M9BrkvtgkRlwjGYFO
	 RaNqTKB2zqNpGDjR1OqUdz3IuS7MN6DnXaqG2+VBB6hVAl82uPZnl/jnNt+9GHNir9lSt
	 uY/aDR5jL1HM6BoGLOECOPcVolGhQcTkvDCJgY43QWoj/tdrMjFbvcJVUAf9xmfdiqnkr
	 YGztb/eHhoqNSyPOKZg3mde2uMqLbQpZfTy45pZ1xK0oSjQAw+0wEJ7nflvK6TShB3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588951;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UoSAONLV8m4We3kV+pvleDW8CqedDGO9++dsyKoLHtE=;
	b=xq5d64DarE0rpmaBrHYraCGEud5KFfSkVG1Yy09pB0zTdrIuBAMclI+mYfrqsIR8E8gm
	 c13bGgrzh1Tn6VOsQcrJd4nrDkuPi5P2I2Mwr3+z80/lmv+ck49T8cXaERUr4X8AY8tMA
	 7zl52N3DS43oOjitAPY1TNPGb7sFhEH+xctKmYvXvY1HmTNnODbJFj4F4a1ubkkegXkw3
	 VhRU9ppDgh/5A5PNGClkmF9qO3lV+cFYz92AoumieZJy9xBf60VLj6eQbgAWHeAvC80Kr
	 BpWtMQATn1SpuDMD+hbepnxjtc43Ut7qOoXUnvXxRBgYzrVH/lxNGEmEjXknNP1EKfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksplvkLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DBB606A333
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksplvkLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47C1E1F0092B
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588950;
	bh=UoSAONLV8m4We3kV+pvleDW8CqedDGO9++dsyKoLHtE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ksplvkLrDY87SweXsJNP4YXb/Ijdk7+ulUSxFug0NSRV0cagUJfwTnftk8DVjtr9/
	 MI+T0emQeeZk5EHV9/XBMJije98UXbMqqAezL2kJL2iP09wuPJGnIf2kCy8KhGjk1h
	 niPDmQESIzGbg7bgpBWIAeviQHMRZQ1XfsqoTB5TZuHNfFU9YaAPJyYElyynqlTVN9
	 2dq2Jyaeqd/NZa+3sTJNSRMI8ll7m66km790nn0zswQp31HE1TjLI6kJHbfz2TM7ew
	 2iTSzi2+37nUaqvLeHG9Vb6+La9H2k6v4RbmFIvrr0cJTb44LBOGQIlCSTu3KDlDio
	 VNfIo8xWhODDA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 6/7] btrfs: avoid page cache walking for single folio in extent_clear_unlock_delalloc()
Date: Sun,  6 Dec 2026 20:29:01 +0000
Message-ID: <019223b7f876d0812aa16ebff85722c8f539d89f.1796588594.git.fdmanana@suse.com>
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

If extent_clear_unlock_delalloc() is called only for the range of the
given locked folio and the only page operation requested is PAGE_UNLOCK,
then it calls __process_folios_contig(), which walks the page cache xarray
to get a reference to the locked folio and then do nothing, since the
locked folio is skipped for PAGE_UNLOCK operations. Such case happens
in cow_file_range() and run_delalloc_nocow() for common, non-error, paths.

So change extent_clear_unlock_delalloc() to do nothing if the requested
range falls within the locked folio and only PAGE_UNLOCK is requested.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/extent_io.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index d6ad5d4e1d95..a69e1b4c448a 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -495,9 +495,20 @@ void extent_clear_unlock_delalloc(struct btrfs_inode *inode, u64 start, u64 end,
 		btrfs_clear_extent_bit(&inode->io_tree, start, end, clear_bits,
 				       cached);
 
-	if (page_ops != 0)
+	if (page_ops != 0) {
+		/*
+		 * If we only target the locked folio and the only page op is
+		 * PAGE_UNLOCK, we don't have anything to do, so avoid doing
+		 * page cache folio lookup
+		 */
+		if (page_ops == PAGE_UNLOCK && locked_folio &&
+		    start >= folio_pos(locked_folio) &&
+		    end < folio_next_pos(locked_folio))
+			return;
+
 		__process_folios_contig(inode->vfs_inode.i_mapping, locked_folio,
 					start, end, page_ops);
+	}
 }
 
 static bool btrfs_verify_folio(struct fsverity_info *vi, struct folio *folio,
-- 
2.53.0

