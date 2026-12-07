Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653517;
	b=z2l/N2X61yOalexVgBQ1xxPHpkgX9ChUrUH6UJXo3r+5zkqc4A9wDZ7+xRMiPSB8mO2D
	 y0G2ppOj4WW44nbiGJqL3lZzBgFiSAmLTEnZAp+tIG3M8qGtBCvdF6iF03vm86/ozugPQ
	 jayww9YPXwUn4uORdtG2kfaloaDXYthch6JkbDiRYsnUIhed4VFlI2VTpI8ITAGAXQWwb
	 9qSPbBFPxmhtuIGEMzG4NlPuDm6pN0Ak61MBp7zQndUt4/ZschqJOmD6aKsEpPu8+pCj0
	 Gwls6oEguDCzWTyvJT9Xy3K4sr/atsl+Ll0P0SDFzcB+jSuPbvik2LtTv3ifhO55AAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653517;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/uIqmBEslLFCY/zBdyTHwB7HOa4eKwkVTx+fC4Y8Fzo=;
	b=B7Wd6KGG0S3iEe07KuESbQBRu0Krzc7CbhPq8qS8n7FDb6slbewdSuHvyJS1YO5OZC90
	 HDVDGotF3LzwMkcY/zVe+9Zyd4KPTAZIeFrwV8W2cqIokpcMHz2TDAGX0M3RElhzmMao5
	 taLI7iYucBhLKNIhgOCt2hy4ZL5Sbf4WkWJGA1qr8A7g2WcO4IC0qiUarC7BWiH6nmIEn
	 4UACrmwKWQxgNauL2hERyDt1/g17bWzEV6mM9tPBLaYKAo5L7W6YQCZfH4oUyAbz2u5FB
	 kCtttu92kilGdQqGonN0U47LVFKo1uS3QnqhNJXu7ge96MsxWwDyHR6dQbTQvVIuTgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bhF0Doh/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129FA606A321
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhF0Doh/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 731041F00A10
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653516;
	bh=/uIqmBEslLFCY/zBdyTHwB7HOa4eKwkVTx+fC4Y8Fzo=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=bhF0Doh/y+bGrJ3z7n24fV9WjFkoGomsupDQBw/ZD/MrdfPp7+G2MhK0Sv4Jvs6Io
	 4NEWDY0HoKWhfA6KB4dYUIcvSITUuP0e8dwYXNOmyVZcnQGstTK9UMFl/4iHjmB2Ac
	 fg01lG+cQs5FRDBfQjx7sOLAsJl+YGvaCp1spp/iHC3qiVUyxK+l+SHNDVXZ6UbAes
	 6Np+nbzQWD2C8w9Mu0ldnhb1vLGvp2sKKPx1TfVnM+u3cMm5J/Pka0h4mBc6E1Sr1s
	 3weuOzbwUauJtFQjXSpeE/qc8w05ny5OHQL1QXij61W511lTeXpJGawbo0EKIGlKxF
	 q3RUzB8jDmG1Q==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 6/6] btrfs: warn when we don't find all the csums we need to log in an ordered extent
Date: Mon,  7 Dec 2026 14:25:07 +0000
Message-ID: <e3963bce7330da3233e89f0c05f4450d8280a234.1796653355.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796653354.git.fdmanana@suse.com>
References: <cover.1796653354.git.fdmanana@suse.com>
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

If we can't find all the csums for an extent from its ordered extent, warn
about it and fallback to a transaction commit.

We've had some bugs in the past where we were not logging all the csums,
and this was happening silently. For example, due to not waiting for the
IO from ordered extents from async direct IO writes to complete before
we started logging an extent (so the csums were not yet added to the
ordered extent).

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 439fe0ed1bb1..ef91c9ce4dce 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5061,6 +5061,7 @@ static int log_csums_from_ordered_extent(struct btrfs_trans_handle *trans,
 					 struct btrfs_ordered_extent *ordered)
 {
 	struct btrfs_ordered_sum *sums;
+	u64 logged_len = 0;
 
 	list_for_each_entry(sums, &ordered->csum_list, list) {
 		int ret;
@@ -5068,6 +5069,15 @@ static int log_csums_from_ordered_extent(struct btrfs_trans_handle *trans,
 		ret = log_csums(trans, inode, sums);
 		if (ret)
 			return ret;
+		logged_len += sums->len;
+	}
+
+	if (WARN_ON(logged_len < ordered->disk_num_bytes)) {
+		btrfs_warn(trans->fs_info,
+"did not find all csums for inode %llu (root %llu), wanted %llu bytes found %llu bytes, falling back to transaction commit",
+			   btrfs_ino(inode), btrfs_root_id(inode->root),
+			   ordered->disk_num_bytes, logged_len);
+		return BTRFS_LOG_FORCE_COMMIT;
 	}
 
 	return 0;
-- 
2.53.0

