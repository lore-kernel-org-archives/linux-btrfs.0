Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836447;
	b=Fr9fP5c+6sNtpDVWbNfnopNMQtJNdAuMutFE7PZqvgiyBJ0GKVCGZ+PTvVu9iiCtXLfP
	 ds0mwkMl2bFaAFO/ZHCdjqAWuJEvkkoZksLsZ7bUK7U3MU86haaLkonKOvfUg/2+pCXT0
	 DtZ+ykj0BqpgNOP3i//teuIqwbKMw3EPBDAgXW3hLob+OhGFvkH1hGhUL5RWCtx+4kwFA
	 AoVlqd71StnZbDmqDkg0MjEwDWherg/ZaCWxiTVxGCxnxsVwF4Sw/O3gjXt+pvpFAsv29
	 n/hzvPKgFeYPByf8DMUEWxB3xRlvYQ2R62q4dxuspOYnBjZgtpa4hB7KsduMgEIR0Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836447;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4MO7W9J/oi0Rit5EFoVHR+PNAelQgD6a12p02ikwhQQ=;
	b=3iFHBLULd3VPCRmLf+zQBAatXJLYvacwtTtbJ/gcSOt4codusPhxOF3Yj0hC59M6NW0G
	 595lsYJSlA2aMBHQxSjqaqNZqihq4y/BhX38qoTgzdg3B2HQw4HWYiK0/htks980mvB32
	 FqH8s6OVgu7ijd6BHlrX+BsRaKIvtK9EEbgvAl7HKGGqYpgOWUGkObOrOc9tyoxgNcE10
	 MHmbpVpZw1dx+j7pTIdOvqrAbkYDELrnoJisDbuKFlvoq+SGyzsvqqo3wRbqS/L3mNf3k
	 ziH2f0lq4FTStHCThmsz4m51kb9DZCcJw3CQ+jT6RDE485Qvbrnci6x0OjryE0aZDVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkrrsKSM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B97606A32F
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 17:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkrrsKSM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8651F00A06
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 17:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836447;
	bh=4MO7W9J/oi0Rit5EFoVHR+PNAelQgD6a12p02ikwhQQ=;
	h=From:To:Subject:Date;
	b=PkrrsKSM3F8qwvd6gj7uKPZUIzDBNAyy6ZXjTKS7a2Wbb7xwVCAToAGm1vc599swj
	 TpTg1XnkZB5f9EysVSkMw+XqvRS5fuVrqfuOsnmeHEMBEnHdVbqsBUdxstF5TcxPuE
	 4CcutUbz3v/SXxQ4h6dcjYXxAEy66WUcX2c7bsVkEBJM75/Dp78i6sTxXR+IJz2yC6
	 +yOaM2k//blUVbz+/kwYwNslT71miMFAvOPhc1wrflouit+AaLkTOfiOVbN/C0FTIx
	 UCtX6Nw5tWp3zx1fpcxVPIvbiwbKLDZK+fTzZwAsq7GX73a/uT9wAtEz6cw6Zoy2J1
	 oj/suD/n5wNpw==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: do iput on failure to allocate path in btrfs_remove_free_space_inode()
Date: Wed,  9 Dec 2026 17:14:02 +0000
Message-ID: <a69431a99231428d6a4e167e797351139abcf82a.1796836422.git.fdmanana@suse.com>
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

Callers that pass an inode (only btrfs_remove_free_space_inode() at the
moment) expect btrfs_remove_free_space_inode() to do the delayed iput of
the inode regardless of success or any error. So add the missing delayed
iput in case we fail to allocate a path.

Link: https://sashiko.dev/#/bug/linux-e60fa513-da93-4aa8-af43-75e45040b1ac
Fixes: 36b216c85eb9 ("btrfs: remove free space items when disabling space cache v1")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/free-space-cache.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/free-space-cache.c b/fs/btrfs/free-space-cache.c
index d6bdc421f578..981d80e24946 100644
--- a/fs/btrfs/free-space-cache.c
+++ b/fs/btrfs/free-space-cache.c
@@ -153,8 +153,15 @@ int btrfs_remove_free_space_inode(struct btrfs_trans_handle *trans,
 	int ret = 0;
 
 	path = btrfs_alloc_path();
-	if (!path)
+	if (!path) {
+		/*
+		 * Our callers expect us to always do the iput, reagardless of
+		 * success or error.
+		 */
+		if (inode)
+			btrfs_add_delayed_iput(BTRFS_I(inode));
 		return -ENOMEM;
+	}
 
 	if (!inode)
 		inode = lookup_free_space_inode(block_group, path);
-- 
2.53.0

