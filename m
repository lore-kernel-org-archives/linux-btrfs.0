Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586222;
	b=twmKQ113WEwNA04jOo/rohIBmn5cxCgZPMO1KynEtqBjUim57l8iykInTrgdpEEiduzp
	 FpCiuLhQ+Rozxo1idl4tD0H3T6aldmWxib4n21/F74fVxGRmeHRLjZ3E4CLsawJaY/Huo
	 TrGv+dvYwlyz2fPHgdqaOrQbfdeRgFD9MXd7IgAMWWRQTLi+LALFq5MpgZPaA94UzBjYe
	 ahoCxR5RcnTQ3tF8WUhcQ5k9LhRH7JTUPuabLNDsmXO0YiP+HFfQtsqLwY/HqnP34+NrV
	 GU7HNAjk3UJ1EsRyvoaHHBoNzsQFXUZuta9ue8QpO6mGW+bpTT81w+5OlTWbyFf/FbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586222;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UoSAONLV8m4We3kV+pvleDW8CqedDGO9++dsyKoLHtE=;
	b=WzoBGSWEui5Wv8mx8FOOQmrwn+3xkA50JGhFxL7ZmsRUUI3L2HDXsukmvNmLDJfQnJ6M
	 JwRO3w7+xYdkC0g5I1+Z0BWMBYhqlHK5DnroM5/pq/0L9mk/sKD6xAWHjE4p/1F4ZlfrW
	 vrcU0m+nVsvev9zQCiqz9k4PeDaQweSxXZXziVHJVE2RGVIC5OeLn3OI7lAPBKZXOhwXv
	 9tVF6p2OsIIXF2AoIlQJWKC+KAkdLay6p2QV2Rp9l0ARdQ99TkPIAPWeJP00377dkbvtd
	 cC8DuamzWaRlmYDn+T4767ebzmWks5jkV7poNLNOEbxmUenwdciNPLO8rnuDLY1FnCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1KWpmQC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9143F606A336
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1KWpmQC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3871F00A07
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586222;
	bh=UoSAONLV8m4We3kV+pvleDW8CqedDGO9++dsyKoLHtE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Q1KWpmQCGpmfz3QACSyidUD/aAsCJxap2qrr53quzZ0unKoDOHcWM7RXmcoi0KLI8
	 4p6YaCne24pA9G3bn347neqSUhkXRAKDVDw+ymjb2IMZWVq4DrA7vMaHZOvicUgf2q
	 ecl54HamsGt510K2rTjx/HSzm1ex1n/ZgYMiy9USxUefk+JYQNERWCuBruRlZf36Iz
	 1/wv+n//3l1YUiJoyKqMHGzgJY0mXqvBQlyM9fo+zfjCCAYRlIabgT82X1GEC6o/7y
	 0MMtNbd+V4K5tUmYC7fJ+VITwLVIQO3YDJwIqGMixfsjGUwW4+mtegzPf4N0NrUrzM
	 j52hFQkKekPbA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 7/8] btrfs: avoid page cache walking for single folio in extent_clear_unlock_delalloc()
Date: Sun,  6 Dec 2026 19:43:30 +0000
Message-ID: <c590ff3468631c6856aaa1c951d21fa36b2766ba.1796517648.git.fdmanana@suse.com>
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

