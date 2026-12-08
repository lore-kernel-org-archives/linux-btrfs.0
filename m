Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754940;
	b=DSGrsJdT+y2QwfflUCwBbwtp+JK2/Om+WSrACbSrizi/KXU7Jb5aA5PTDxxkb4oWhh+U
	 ewK/xDDVF8iTnATcnpHHDlW1rFTh63vGQnc8dgjpxTBW6yhWwnB/4I24HWuK88eBqqWJg
	 EPMSR+j1PTw134SUQrIWTdYy9hAn8ziG6ZPKS/HKRYou39XiY9MIp3MEGguOiO8OavdaD
	 uy9G/a6g/if2y8BuJI5S3E9w82Eib7cRZ4BAv9X0K5f5tqs8wlRQdS8riBBB4zCoWtjP2
	 r+jbmG3w+ESDUbSIGN7Et6vGNRyD8/ZHkEw+i7rNME8qUD6JiqmTQnB9nfUR8u7ceHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754940;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jtmY23dryUg0zyGvgIstS4Q0YB7OWZkKqJeEpGpZ+BQ=;
	b=jiNwo+cmGMQCdsiTMsD1Da//0l0Qs3ntmzOOoyRzgKYEhedLNFTvOfpxxNpOCrVEaYC+
	 yaBrJJ9tQJo8uryWWVkMZDq5qRGxQvtLV6w2NWi+mVKh7ZraIgsilsVktKbmzRMHB1l6G
	 w0Lz1V8ipaAm8PJoCDs3H4uS9eg+X+Re/UFx3z3Ts3h+pdxXJS8/tsbSvQe39I2upK0Wh
	 VbXukm4qNZGkDsglFRY/4MRpEzeIU6mKv30KVTtLxGd57oiQC4NHAcmxwUtwOlZFJBVnH
	 6c1M0CnuCz2TNn7FgBSxfvuFuBfr9IAbZnZfxGj4/XHTS8cF3cnVULGogszkdVtdcuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Re8VGaqi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310E6606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 18:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Re8VGaqi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 580A71F0092B
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 18:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754939;
	bh=jtmY23dryUg0zyGvgIstS4Q0YB7OWZkKqJeEpGpZ+BQ=;
	h=From:To:Subject:Date;
	b=Re8VGaqiyGkZEhIC9UnHh5JZnn+OIqGHbMqXxTYKGLr5rLksSEb7QHCXQE8pIYYVR
	 zNcNOA/nV0JEinN5j0R8CfHl08RmTKlm2jk7bz1qv2gytLqhP9w78mcydSj5pCrOAF
	 QD2043o8m3RF9inuWYkYfrtCF87NVJuMWgA0IzebjUhpWp5xVChMk4gcHhlSoBWGQ3
	 kSmW1huspt1fyeZs+7yixOOZNuEt8Bm5+E9VxcfTng3ruZpEF1FdDNWUe8kWbQm/YU
	 zoTfyvDsR4wB/R/7AIlNV2yVMUCskmZ9TV5F5AeuTgxGB0OG/WkUJnGk1Jt7q+s5iH
	 JhRPwIWwz75Ug==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: don't clear dio locked bit when releasing folio
Date: Tue,  8 Dec 2026 18:35:28 +0000
Message-ID: <45501f183616df847c8228b52cf12ef43f6ad0b2.1796754885.git.fdmanana@suse.com>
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

If we do a direct IO write, we lock the extent range in the inode's iotree
(bit EXTENT_DIO_LOCKED), and then if we happen to have pages in the page
cache for that range, iomap will invalidate them by calling
kiocb_invalidate_pages(). From there we end up at btrfs_release_folio()
and try_release_extent_state(), where we accidentally clear the bit
EXTENT_DIO_LOCKED from the inode's iotree for the folio's range:

  clear_bits = ~(EXTENT_LOCKED | EXTENT_NODATASUM | EXTENT_DELALLOC_NEW |
                 EXTENT_CTLBITS | EXTENT_QGROUP_RESERVED |
                 EXTENT_FINISHING_ORDERED);

  ret2 = btrfs_clear_extent_bit(tree, start, end, clear_bits,
                                &cached_state);

That's because we forgot to add EXTENT_DIO_LOCKED to the mask.
Fix this by replacing EXTENT_LOCKED with EXTENT_LOCK_BITS, which
ORs EXTENT_LOCKED with EXTENT_DIO_LOCKED.

Fixes: 7e2a59508472 ("btrfs: introduce EXTENT_DIO_LOCKED")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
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

