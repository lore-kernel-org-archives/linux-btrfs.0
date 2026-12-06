Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588950;
	b=RQ9nbRybI7jOIkd3xKuv2z7Mfp/opFZyO5TnvsGVEVifbK4XWZ9NRTLPj1Zk4JCshX+u
	 XT06ER7UHXdrgvK8yprE0Dur6tZTwFNaNYWEVnyfda38HCID4untgwywomE0iokVXVvI4
	 wSTv9s3a+ytdrkB6rU2QQoVythWwwMbhYcV8ZnKHSMsYcYgywk143oAuP6uGUp2BANyvn
	 OTQNt+2Vek1nU9KHRs6QkQMk2t9uGSY4rXSL/DRTyKjQ7nOuPZlRN6SAPyaIGkZlS45Su
	 qInbWy/LGhKtKrJDdxqE8Mijtgr37kpwYY70NL2fWvHnyypxUFHkjQ5shpb7HCORByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588950;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/aoRHy5yVkrejyqF7jvuTGBvOlGSL3zqjpHFCXTqaF8=;
	b=xDvyI+DW1BmKLmanQW8hXWVAJkaJ/12/eoqs5MHmwnxcVjvuh8y25ZhYmB559ajZ790F
	 Nn3C7TbA2PMQz0xCNjdN5hLE8/Ru3Pgvl0xdJEWR+EqGQlgV3YC/XoyQHzOS4ylW2Iz2r
	 eWi5waDulkAU7Yp/1LLfMsYzGnDnHoO3KJvzL1F+LVLXWMrllWLbus8QNBVSWqbt3MJeg
	 wI8G4tk97jMuGcz+sDeTMlW6/wJW0EfsF9yRzWWIbB88qpt+MNTLCzOzkeA6TDEDkY6MR
	 Jiui5fBks/nRyyEiIvjIRpzEPZkhw1d3g+Z6WnO2Hi9N8g7kNYS3rAkAI9NuPssm+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MF93L55D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E319606A322
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MF93L55D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 602411F00A10
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588949;
	bh=/aoRHy5yVkrejyqF7jvuTGBvOlGSL3zqjpHFCXTqaF8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=MF93L55D1Vi2n7eYFXO3FT0WwW2iXiJRf5USkLhY5YTcZCE2poIeXMCKxNdnFpNrX
	 1+XgG5ogUS1hBoAMno+mOPiR6lR02AsKa2eI0gRjF/GxR1VB2lVKCZDMHCNtd/4HRZ
	 A8QODNiNAvBdETqiEmG41m3LMJVjDF0Rx6gHAOgYUgsV4Jqg+Ib6RyXvaO44fqNkOG
	 h8seqmAwVoKvzvDr0h26D3lW9lo1NRXyyvlQqSi4X7KZmPT3D29mWRZE6wnhm1xdgG
	 nDEl++AJKWD7E9mt/coQSDW/WcmVicevpLAfS5abOn3YefoglWDQRjMU5I51fcDBZN
	 hv3Yj4dPstxPA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 5/7] btrfs: avoid page cache walking with no page ops extent_clear_unlock_delalloc()
Date: Sun,  6 Dec 2026 20:29:00 +0000
Message-ID: <a30a96894059afda371d431a20af99d8dbb77317.1796588594.git.fdmanana@suse.com>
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

