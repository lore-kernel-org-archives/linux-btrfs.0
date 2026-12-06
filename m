Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586223;
	b=pxhAlKBGUVboMEeLwqtzR/D4HnvONJPCeVfpnQM9vNAHZEUorY4h4HzTFdA1FbTjy1uj
	 tbaOAKUQopMrwQGjDyt6W7RXMDHFm7e7zQCsRZRDLpfUCd30c5WPqjZx9851f/hnAS5Fl
	 JlgPIuv4XqwjZUWAVZlM1sV6C+N/SmZDUmNISQmvu66vNM59hUAFnpZP3K8J24kxYQPA5
	 CzXmad/xIlrVuwyUSV34oAgWsTpSGsfDpr856+geoUcxgeN/8CiQDF/A931YicF5afvhE
	 MztIHPwo+Z6/V3BaMDfW/eHaeIP2tyLfvG6aAhTBFBoV1bKxXK7ho7cEyUABjUGmTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586223;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PjXIjigwvry8Edwq6qMLz0QsDOKyrLNIm4mT2ZcRV1Q=;
	b=cy0Y3H9q+jFzEKLLtulPEP3ACZfM8Hfc+ZZwqakF7ZWva/x6xO2MHlxdPY7X7rW30P6D
	 wZhr4hgGPtCKfnXn/dtOBM3Z2m4SoB1mn9hERep/5FqjH2i4UyMBYrHDu5CVGIeTOGkz3
	 7+42pak3PyvdOYXE2GUuZGyf2pVjUB6v2Xt/PUdI2m0fAG3FuqXExk7jBx0+UupfLAAHs
	 ogczKa0iSgEDtJaQowwo/9TP4eGzRsLW0lqwvmDe4QwkH9cQyIIJ92wOcfKd1nTLbuIZW
	 YeG8QyCwweczvq2r+YlOxFH9r6NQI6QmVJN4PXfiTcpzxMK+z5SJ5AqKpOmLEw80Bsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiQRYzM4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C637606A68A
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiQRYzM4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94F51F00A07
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586223;
	bh=PjXIjigwvry8Edwq6qMLz0QsDOKyrLNIm4mT2ZcRV1Q=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=XiQRYzM41Ia2xMFyjq2mZM6SQ/vW+hrDr0dXbtJSclmL/+PKRA3ufyd7Ww8pi3Trc
	 5qrg2e4PSW0NgWD8f8ljV7nYfMe/kdQyqu9yXSyrtK01CHN+E2l2WodSwqVCnAc3cq
	 RTXNVnGzHbDgNNMNtr/GQAxYJcff+8tuQ/E31d/LEmf4GZlUAUij8X9SEC57cTpxq3
	 eYBK1zJVipgCleAcl+AKZio3qy4dtKNtNgCfVMCJ8BX5BNRAgyq1nhAe4VCUSkXcM0
	 X9HDv0hSOkWyr1tJNeXa7cuuit6yq4WySavLmDrrnhVTVqT0R38WRSmXmBzzqVbb2P
	 YBwzndKwtzK5A==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 8/8] btrfs: free path earlier in run_delalloc_nocow()
Date: Sun,  6 Dec 2026 19:43:31 +0000
Message-ID: <177552946b7ab69cdeab02e77f988e5664ccbe14.1796517648.git.fdmanana@suse.com>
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

We release the path after the main loop, then fallback to COW if we have
a range to COW, then call extent_clear_unlock_delalloc() and then free
the path. There is no point in holding the path allocated while we do
those operations, since we don't need it. So free the path instead of
just releasing it when we don't need it anymore. The same goes for the
error path.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/inode.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 14ef268e0f9d..c1ce7cf40447 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -2187,7 +2187,13 @@ static noinline int run_delalloc_nocow(struct btrfs_inode *inode,
 		}
 		cur_offset = extent_end;
 	}
-	btrfs_release_path(path);
+
+	/*
+	 * Not needed anymore, so no need to hold allocated memory while falling
+	 * back to COW (if needed) and calling extent_clear_unlock_delalloc().
+	 */
+	btrfs_free_path(path);
+	path = NULL;
 
 	if (cur_offset <= end && cow_start == (u64)-1)
 		cow_start = cur_offset;
@@ -2209,10 +2215,12 @@ static noinline int run_delalloc_nocow(struct btrfs_inode *inode,
 	 */
 	extent_clear_unlock_delalloc(inode, start, end, locked_folio, NULL, 0, PAGE_UNLOCK);
 
-	btrfs_free_path(path);
 	return 0;
 
 error:
+	btrfs_free_path(path);
+	path = NULL;
+
 	if (cow_start == (u64)-1) {
 		/*
 		 * case a)
@@ -2298,7 +2306,6 @@ static noinline int run_delalloc_nocow(struct btrfs_inode *inode,
 					     PAGE_END_WRITEBACK);
 		btrfs_qgroup_free_data(inode, NULL, untouched_start, untouched_len, NULL);
 	}
-	btrfs_free_path(path);
 	btrfs_err(fs_info,
 "%s failed, root=%llu inode=%llu start=%llu len=%llu cur_offset=%llu oe_cleanup=%llu oe_cleanup_len=%llu untouched_start=%llu untouched_len=%llu: %pe",
 		  __func__, btrfs_root_id(inode->root), btrfs_ino(inode),
-- 
2.53.0

