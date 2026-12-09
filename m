Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837615;
	b=Bk5baKXmu709zqtKNshsff01Lmsq3fZS1iJzVPTIE6MJ4gLrSkMrnCJjUYI/S2F3vRtF
	 aUKuS1erxSweYYgHwFNKI37bD9UVMYyVn/g6I09ksRwm0L6A+zpMtoHlTfVYNoZwfNGTK
	 pQZGFx9H/N/P8Tu7+g6PPY9nYe+DoQDIhSOxyqXnzd6fGK3/N/Nf51k4MNLbDU+mfBi3l
	 iS+yBrc0NTP5U+CBCNSGnzQyBkllrp1RS2l3uZklYQA5BLHxY0s6B7I2ky7VJMd8RkNKJ
	 M7XwuAeqpGvGdbspu3VU9M94EaFT0o+GyjMQPVJAb0rv3XyBQBBWMukZmYGuvxNvG6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837615;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/h4ScDDNMp/Fr+mrH8A1ian7fuN8vIFUsUdBKpLRung=;
	b=1r7Z5XLmRc7/2wySUvyloUPTnUdUrSaozCVY27GGywhgwvFiiVqoN7CdI5YhypJIRQv3
	 9h14gAnHAoxhjVPHYEVtnDdwbZrCbpCVY/02mTbGg32i1BT0ixA9eCCfZTbwx0hlszCqB
	 FecQf+6wkFEvbUK3nkhHIiFMLmjXhHStlHPvAftC4ZlYVo9OROX52tlTpyBGT1RkDtrna
	 IJ3uxUVfyNuilM3qaPqC0XZEOcl+YXt+6dvNA6JDbwKl2jdtHodW5V0CLGtLj/33dXhyP
	 XwKNgwkXOPsA5HTzFhskjgxiWhOQx6HPhReMQDarTwv092c28HVtQovoTzNhbd1KgBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwvtBEem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C596606A69A
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 17:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwvtBEem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BA201F00A12
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 17:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837614;
	bh=/h4ScDDNMp/Fr+mrH8A1ian7fuN8vIFUsUdBKpLRung=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=cwvtBEemAUo0XmcT1tvIU7nHP0/zZzFdbkViPhHYOjwJkOaufPuHjfZlm87PEVUkQ
	 jAH21Hdni0urmiq+O32+Cglbtx73kY75EAklnnXEoWPgGridNLKeUF0n6ZeH/EUO4C
	 Eqv9H3ej5i3p9zdH+o2LoPym3B3MbBtf22au04OezDFDt+9hIo6Cc7qYBlytHHoCJL
	 onjMU2o0a+Ag2OgCLlWNgSsyFkrAsRmQJPTH0rJ3SlH++dj9QBBRfbuuJJYAPNts2M
	 4wt617bb7YHcD1CJH0OF5q9CWjRD0GsE5boqnVk/DuCqROV9WefEEBa6P0kUBKJY3P
	 f0M0zRBl8QCXA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: do iput on failure to allocate path in btrfs_remove_free_space_inode()
Date: Wed,  9 Dec 2026 17:33:32 +0000
Message-ID: <393b60286b2e28782ba1d779bad4837e8cf92196.1796837518.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a69431a99231428d6a4e167e797351139abcf82a.1796836422.git.fdmanana@suse.com>
References: <a69431a99231428d6a4e167e797351139abcf82a.1796836422.git.fdmanana@suse.com>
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

Callers that pass an inode (only btrfs_remove_block_group() at the moment)
expect btrfs_remove_free_space_inode() to do the delayed iput of the inode
regardless of success or any error. So add the missing delayed iput in
case we fail to allocate a path.

Note: the inode pointer passed by btrfs_remove_block_group() can be an
      ERR_PTR() (odd interfacing, but that's what we have atm).

Link: https://sashiko.dev/#/bug/linux-e60fa513-da93-4aa8-af43-75e45040b1ac
Fixes: 36b216c85eb9 ("btrfs: remove free space items when disabling space cache v1")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---

V2: Deal with an error inode pointer.

 fs/btrfs/free-space-cache.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/free-space-cache.c b/fs/btrfs/free-space-cache.c
index d6bdc421f578..4f2954234fc4 100644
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
+		if (!IS_ERR_OR_NULL(inode))
+			btrfs_add_delayed_iput(BTRFS_I(inode));
 		return -ENOMEM;
+	}
 
 	if (!inode)
 		inode = lookup_free_space_inode(block_group, path);
-- 
2.53.0

