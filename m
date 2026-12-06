Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586221;
	b=gE6CZ6ocsDzg70Lg3g5JmEk9nlf9RIu4nN0THTRvoTJOCg7BulxhPu622B1Y5m+0c685
	 GnEctruGMTcBoCbjx3ou89g5wU5kIUxtfWwLDRgsFNUOmFWDRZOC3AwRyjJuovEkGGskn
	 WIO3K/XnqhaI8vcJwNYKs5Nw5/SG9TUBNnz7J4PfHCWww0jjkXeTaUOxmN5CmXJ31s/Dd
	 wOGose1QApjhKbn+R4VCLMa0jNhHC1e5xHKlppzuo2tFqFNjz2HGT+eUvfxymq91OSsKx
	 7yiR7uQUzvWEE0qj+HUvWUcGrBYKtgyKWrXZrazcYffR3FgFQGHWBCvcd7XCTRv6reA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586221;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/aoRHy5yVkrejyqF7jvuTGBvOlGSL3zqjpHFCXTqaF8=;
	b=AuV4SjPxHG0K/uy68Ri4dqIxzKNchY/lwfc8gdsLInh3YpkU5U5xb6bshG1r0tmUXAXb
	 HsN4AY3mEc8ku7T1Z71mrpD9AGDV0Kt9aeEmSOyyM4KPqpOZb9u89Qc1Jkhs3sKDI6Z4o
	 eWYoPcqRqBiCgB1UuOD6PvC215GiPSBjwBuUGkfvmBx7pB4LAGYCJGYFgWVV2HW/Z3Bib
	 qhBYQ/qWfWz7Iv7zopFOP1S7EJBOTc7HVK5QXDDXVazw6SxJpjbqFefKcZwHTY7+w3Lcp
	 WSdBxYHf9NEv7Aj7kNPqkEN0UR/V4LIqHGwZK+o4uSIYS4Sqk1uOtH4VVwEN6joe9SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1iCRfgw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A65606A332
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1iCRfgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E461F00A07
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586221;
	bh=/aoRHy5yVkrejyqF7jvuTGBvOlGSL3zqjpHFCXTqaF8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=L1iCRfgwiN2rfo5weeOhUHkPT2RDPEWIEi+VLoRv2fqhwcyGjvo2FXzBP7RGHJWkA
	 vvYWi4MmFwNFbyyF9BYDgUPllacJlyo2pe3ZpWp1+lcwHE5u5MCaXppz51jN1OJsc7
	 S/G1CPW+u6AqRG/frE5GTE1qg/+Rpp8ruuoGLwbMQHlTgcFuUJmjaWKC9PBK3ZoEjL
	 wfCSoG8xYwwHuGwurC58lVnUj5+jJdpE4SUyUhOEJZQytsFVFKoyhyhCQxBk3F5rOR
	 qXA2ABEmcl1qByMADGVzKEAofGvqYRa33hcARtElSicBKW9AXP3E4RyuPs9bGpO1aI
	 yp1tlZSp9oJdA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 6/8] btrfs: avoid page cache walking with no page ops extent_clear_unlock_delalloc()
Date: Sun,  6 Dec 2026 19:43:29 +0000
Message-ID: <e021c7cba0e11a7c23a2388a621cc774491a4a8f.1796517648.git.fdmanana@suse.com>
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

If extent_clear_unlock_delalloc() is called without page ops (page_ops
== 0), it still calls __process_folios_contig(), which walk the page
cache to get folios, using filemap_get_folios_contig(), and do nothing
with them, just wasting time. We currently have two such callers, that
can pass page_ops == 0, for common (non-error) paths:
cow_file_range() and nocow_one_range().

So change extent_clear_unlock_delalloc() to call __process_folios_contig()
only if it received page ops.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/extent_io.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 448071339d62..d6ad5d4e1d95 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -495,8 +495,9 @@ void extent_clear_unlock_delalloc(struct btrfs_inode *inode, u64 start, u64 end,
 		btrfs_clear_extent_bit(&inode->io_tree, start, end, clear_bits,
 				       cached);
 
-	__process_folios_contig(inode->vfs_inode.i_mapping, locked_folio, start,
-				end, page_ops);
+	if (page_ops != 0)
+		__process_folios_contig(inode->vfs_inode.i_mapping, locked_folio,
+					start, end, page_ops);
 }
 
 static bool btrfs_verify_folio(struct fsverity_info *vi, struct folio *folio,
-- 
2.53.0

