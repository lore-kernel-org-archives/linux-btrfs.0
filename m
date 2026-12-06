Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586220;
	b=BaaNpb5XPCrYlR6gEFF8uGVpb/qsldZT4AejsFiZdknLz0yvN978G/qGxM0Bd5D5aJZ+
	 kHpCA6mDWvb2Z06bS321+CSsOMkA4S5unRWJfggsBGZK56OXYk5CdPpwVjzXNKVkxJ+Tz
	 K8s+QxSY1+Oh3rb3EovX1sjdGP2kezWhRnUwenRHewWtncZGiaxPCpVh6t0WJBoLbtRC6
	 1qsPi6e2hvpan3x5vb7PhN+KFYDqoIJuajHviLpXnzUDzRvAkFVCz27gOy+D0aIxAEoOD
	 UNVXckoGQqrjS6wZ7201RUeXAdwSA/b9dbEFCcB/li6EadeGyR4zlFBmQaIkk6iK1Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586220;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+uOVw1ZrDaJ8ijAAu4vlFqxpFA+AXbugs4bbVGc/qC8=;
	b=Y4qk1xqpxW9cG+qXo/mmM+xdVU8+yww35+mG9WXXrfhjoLeZMFqhRCrM2LvTzXcHsqGb
	 o1bsV47vhdFu/dU8Tua2NbOttjbc6V5rWL/1moUvN175iCED9D1YGYoD83OGpTWX/TPok
	 W8ZZAtYN+7NQeSe/+kYVLzwu2EnqEiwp8ctVjYS50gvcfVYWz/9Rhx9m8PkZ2t1WHV++x
	 CNeOWuBj6sClG9DwrQDZQmqQqp8aHKB22qlD5ZVGbR9zRoqPJ758ja/WaYfuWR0nY6D0e
	 OES3OhnSFgMf+yysqNb9X7gPPko40Fo54dP1rU2/lHo86qXIwSUvJ81Vtss2007aTQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djseDjLc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1432960A2600
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djseDjLc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C28D1F00A14
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586219;
	bh=+uOVw1ZrDaJ8ijAAu4vlFqxpFA+AXbugs4bbVGc/qC8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=djseDjLcea2DNAbj/m/qLl+kjBK5poRKxpCw96REbKHOjjcyFSP+5i4/7rDUYhfGn
	 p1vov8FARiLmi8+hFCMjcxCzMVWjiYDs/HskttmsntB9nmcy8UbaTgHqve5lOEfPFw
	 q/DZOV1iP7HehZjMWtBWCysj3beCXMxFoGyGCHMiQZfOAJ1ILWFS4azLedYNBdS0pB
	 Y14FOrYyTckbky4mjv23xLga8Bn+lzejnNGOt82xVNPCjLY7NMpwPlW/VHwXxJRr6i
	 LmW+ULfsnf/kasGMTiL4XUkYMe+NnOxtUKptgP7CoZJXhcJhUd2WN3hXhV/YeNxXaB
	 D6z9N6MM+n4Yg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 4/8] btrfs: fix extent range cleanup on error in run_delalloc_nocow()
Date: Sun,  6 Dec 2026 19:43:27 +0000
Message-ID: <890ac9c1f18695e882103479435f764a98e68f36.1796517648.git.fdmanana@suse.com>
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
index bd8ce7c6eea6..14ef268e0f9d 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -2268,10 +2268,14 @@ static noinline int run_delalloc_nocow(struct btrfs_inode *inode,
 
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

