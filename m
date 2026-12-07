Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651766;
	b=s5wtmhmqXdUn5qRy9kKVnVKAXChCDeGHvtAvAxVw9BrAI28FKdkxwwKVkKWILAtDpK0Y
	 RjCrdL+n9hkqb7bNSEqI4p6HD3mjT0ZlYp3LRXJNWD52Aumvo0jBVITi3ytARGe32RO6Q
	 NzOsHJDetrmfRroDkRODL73ctal3Cg3Fufgci/ztubhC6qZ8NwvbWeKU230OAvq/TI6AX
	 vy4wraQVOQg6ITxFV8W1qEsj3A/udeWmHDJcthHHW9whF9cdn+cxUn7A4v871ysNx81Pk
	 9e7AWtuBs20Q7jaiLRKdDR8N/fHo9fyJ5rJrqWDRbIsMn2KGu7XcIXSJddkJeaP1/3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651766;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HAc48Yw31hZKL+lPzijOinGpqxQqjZKYiiY8+nvbcsg=;
	b=KqkuGQ0WSSgQl56Pk4Sp7uVrnJgxUG3E0YBKXgESDwuXlTcX1DqoqBE+0eJ27AeH6U46
	 pwP0P4la158aToz2wjPEaLs5+7qVB6TCYO4iqjsetOi1wi6HAr46JCctxGDSuYaMnIq0D
	 QnWNVBksbSC72U7/4O0bSwABXEEMh/Xuk84A8v/sXbcXG0Xg1d2MKZ3VVArNrgEECUImX
	 YgA/WmqWM7eHeEgDDp7JwmkJciF+Pi5nsJBKsunhtkUVMtO5CtjRpis/8QEc8PEcth9aL
	 lqOdkWvHXBaWGfUrg2dSuzOsxCilPoKdttNYT4EElfbKWAmyrra7EIWExfzK/oCOq6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTJ9ddQ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF02A606A326
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 13:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTJ9ddQ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1705B1F0093B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 13:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651765;
	bh=HAc48Yw31hZKL+lPzijOinGpqxQqjZKYiiY8+nvbcsg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=TTJ9ddQ7o62Ml/6EbEgzrEuE5Ya6x4q2HFTBatdrxUDHa4fFWEBupBVr0i5upOnC0
	 g5MRqNwVSuqzlETH3JiHWNV5DMOKT+ntyMdv6fZ6n1v7/6rx93xNbrhALTWwPWn6mF
	 UT1gUWGEUNyphBNAPcA+/jDhMi1iW213b/xucFsJX6tjPDEmoZ54EldW6NkuB9rw5K
	 9slO1BGy7E1s9dmuX61JPiscwyXijcJv7APQfZ8yTx5SK+URr+WLbTvkgOP6Xob+/4
	 mBvtGFckzLueq5NkuyAHPXQMt2qaz+lQ2WGHLA0HHWr+tEdm0PZ3IILKZtpZr+JjDg
	 DwhGJtW/w28dg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 3/6] btrfs: factor out code to log csums from ordered extent into a helper
Date: Mon,  7 Dec 2026 13:55:54 +0000
Message-ID: <f02eb0ef6d8c709d56e56022468fc97cb345a4a5.1796650570.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796650570.git.fdmanana@suse.com>
References: <cover.1796650570.git.fdmanana@suse.com>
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

In preparation for upcoming changes, move the code to log the csums of
an ordered extent into a helper function and use it. This will help
reduce the size and complexity of log_extent_csums().

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 5c831e28a242..8a7a962b010e 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5045,6 +5045,23 @@ static int extent_cmp(void *priv, const struct list_head *a,
 	return 0;
 }
 
+static int log_csums_from_ordered_extent(struct btrfs_trans_handle *trans,
+					 struct btrfs_inode *inode,
+					 struct btrfs_ordered_extent *ordered)
+{
+	struct btrfs_ordered_sum *sums;
+
+	list_for_each_entry(sums, &ordered->csum_list, list) {
+		int ret;
+
+		ret = log_csums(trans, inode, sums);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int log_extent_csums(struct btrfs_trans_handle *trans,
 			    struct btrfs_inode *inode,
 			    struct btrfs_root *log_root,
@@ -5067,7 +5084,6 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 	list_for_each_entry(ordered, &ctx->ordered_extents, log_list) {
 		const u64 ordered_end = ordered->file_offset + ordered->num_bytes;
 		const u64 mod_end = mod_start + mod_len;
-		struct btrfs_ordered_sum *sums;
 
 		if (mod_len == 0)
 			break;
@@ -5111,11 +5127,9 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 		if (test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered->flags))
 			continue;
 
-		list_for_each_entry(sums, &ordered->csum_list, list) {
-			ret = log_csums(trans, inode, sums);
-			if (ret)
-				return ret;
-		}
+		ret = log_csums_from_ordered_extent(trans, inode, ordered);
+		if (ret)
+			return ret;
 	}
 
 	/* We're done, found all csums in the ordered extents. */
-- 
2.53.0

