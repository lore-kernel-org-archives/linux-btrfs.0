Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588952;
	b=ZwLdk4uQ3eLXjbXSfTQjmz5QiBLHfZ1qCap9tA/P/R9vUQY1QLB57DCGVDzTDtZKnrie
	 jAMtZ7xg6/N6axUSSbQE+uDoeRBAl+AuG280u2Qvxwdg6xd1jMzy2tob3eIwyjQHp7pH4
	 TdWJmUrZfR1V9c7tOqy7QWgAZz7HQp0F4AwHMjmnFvKcmStkG1TeVvo6pZHkfgoDHgG2n
	 UKamxd5kmQqzTrIzvAvGBN718C1VdzJjF8sjLFraatwJPD55bNvxPHysUpy0yOc5nqK9R
	 n1yPGYNVNse/TJ2Zr9APK54cayp4MMpBrbP9zp5gOxEwDjtUpUaPAvPybzboWio9GBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588952;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GamDQx+WBD7aUDct6HFMHDBVdakF7DL4VBsh2w4YvlI=;
	b=DYo1r3yDwMMcMSx93Xi89Tb8R5L6jh61tezKqzTJqjf3hLxH/eMEztH+AxqghVWDGJiE
	 sNs31e9W4dnw9FZtvWZlieYMuFq5yASvQhtahQM1XpjY1a1oKWEmWRmdS4/5bc+c7sygY
	 gZI1VpqQ1jAIOdtgOaErbBh0rnSeyABsLvLnzQZEl565wsm4EpvDLbyx6Tig+7lgRSxCt
	 AbEePiJ7vuL3w7WU72mMrEoYkPHDgh4Em1d6YEGsT9c4ZDS2mlosUbhThw5A0cQ3yogZ5
	 RBd5upehiOmDx2G91lNgQcoCxsoMQjRBQI2ybSzVwkYp05/GfWXST/gkCT5nKPpcCEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=euWeH52m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5E8606A330
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=euWeH52m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F16F1F0092B
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588951;
	bh=GamDQx+WBD7aUDct6HFMHDBVdakF7DL4VBsh2w4YvlI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=euWeH52meXqHM1TLz0i912ZOKIbs8yOqq+ewCrDIhVpMzuBVsIiEGGa/pkvnpY0uJ
	 m5uX8e53PSYxo1q6dMcEE3rbs1DJeykEUFTdVCOdqYSaqgxs4Yt1razrV/VJOiTGhY
	 VxiNk2XRcM66W4xsDlNFyBbYMKu1XT2Ihej3+ECjjeHqUUidMuVexdvpw1t+gxzCjd
	 z0RFYW2K5Wcpk1i8rH77B1sbvXuB3WGCyHrmq/BgX0s0ns6yESXyDJCMphWW1Laf43
	 MZdwDtUm8WukGej9HYHH2GFIfTL62Gm0KKlCaLCo8kdRtte+fqBj2OyuTiTHheR+6Z
	 4/Kq6nFk9GCVA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 7/7] btrfs: free path earlier in run_delalloc_nocow()
Date: Sun,  6 Dec 2026 20:29:02 +0000
Message-ID: <e5cb64640bfc3fd98c5b46caf939ea3c278a123e.1796588594.git.fdmanana@suse.com>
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
index 643465a5770a..6a9133213189 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -2181,7 +2181,13 @@ static noinline int run_delalloc_nocow(struct btrfs_inode *inode,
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
@@ -2203,10 +2209,12 @@ static noinline int run_delalloc_nocow(struct btrfs_inode *inode,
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
@@ -2292,7 +2300,6 @@ static noinline int run_delalloc_nocow(struct btrfs_inode *inode,
 					     PAGE_END_WRITEBACK);
 		btrfs_qgroup_free_data(inode, NULL, untouched_start, untouched_len, NULL);
 	}
-	btrfs_free_path(path);
 	btrfs_err(fs_info,
 "%s failed, root=%llu inode=%llu start=%llu len=%llu cur_offset=%llu oe_cleanup=%llu oe_cleanup_len=%llu untouched_start=%llu untouched_len=%llu: %pe",
 		  __func__, btrfs_root_id(inode->root), btrfs_ino(inode),
-- 
2.53.0

