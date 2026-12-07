Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653514;
	b=pwplPOZMgjvr9uUZHkZFdygPEdMvdZvBQEOE6P9IZVt3aBmKxd+odXRpVAfNAOk6aQwT
	 1T6zrg762qIie3j1mTV5xUta/9rzLqlgk83HOok8Zn7mK5uaSqXVhyvq+IzIPkOjYARft
	 D4QVPaP7JwdGTb28JZa7mQxmbYgrfOSIWdQV+WR41w+v7/EDnnVDlSrzcsPKrdg+6Ara0
	 /DcijU30GVeA5kHQyfjnUvWWJRHcT/R2JdVkimaDt5EK7k4uBEJoJlDeDNEVwzJ4OtkKA
	 QM5fJ98N0IiHGnd2kQOlC8t++VMqCKwozynWDmgjYzSafsIYlUg8EHJokvjEOJEbXYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653514;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RZ5+3AZoAYzfZbx7SQJOx38C76vGd/xR8vgGrv1WyLg=;
	b=RyrS0Sg7/VdXb5ohScBBTxqHm8H9IScpkl+Dr1OFPsK0SZeUDjn8MYUAvAJ5i6f3SKJs
	 MVjNMBp2iH9V8LncLTT8HdEpZ5BtytJCdR9dSyEJ6NprPPcisgg8WV6BDmZ+CnU9TzmuY
	 3BtRJhL8/s/Jt5VjbMjOAjbfn83xXovyLPPM2ndUvRnIooYPvWwlDWqoHK3/wnOUdsMIb
	 gTIHP0rz4TgMOUnlgUTV2WKuJsGlZo3fc4hoAh4W35tDfOvEkuHFgV9+SrAgSKz/NWtbO
	 IjcQRatBQ4b9jdjK/4AnJKQYtmpnwDmqdZKSdsgjSpFRYZ1YEa+RYA5Iao3eOtipZxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCgyYrGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF871606A32F
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCgyYrGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C02EB1F00A10
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653514;
	bh=RZ5+3AZoAYzfZbx7SQJOx38C76vGd/xR8vgGrv1WyLg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=GCgyYrGi6avhgIgMOHbzF2htPtTRV2OiYS4pMJtYN0Sx6+fOo4emRAuQlOT08Hbhs
	 fbSXxijJ/rWAwQmv4OJFxudHTVyNbZvaf9mltWKBXSUVDKmHWussi8o1V1sIx8h63u
	 jGdi2EPbHWUK2OzFQna/Cp8lHRkwXPVn+FSjGR4AvHMRurULTbDSxYjxzUNasEaSKO
	 AXEPBzygPOYA7ewZBi7IbgKbbsAMTSmMh9w+fTmD3lTDtR5ND4sXM7r1qGG3ppj+y9
	 p7TR6359w3a/uT79gz6xkfNoo4fh2aToKZ3fXlQpFPuxbgsIOQNhHR9eZ17lUCq2ab
	 DX5JSqwLUArQw==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 3/6] btrfs: factor out code to log csums from ordered extent into a helper
Date: Mon,  7 Dec 2026 14:25:04 +0000
Message-ID: <710675bac9edfab38d6a9204b581f02f9eea5509.1796653355.git.fdmanana@suse.com>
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

In preparation for upcoming changes, move the code to log the csums of
an ordered extent into a helper function and use it. This will help
reduce the size and complexity of log_extent_csums().

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 593e24b310b9..44c1149f2a3c 100644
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
 			    const struct extent_map *em,
@@ -5066,7 +5083,6 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 	list_for_each_entry(ordered, &ctx->ordered_extents, log_list) {
 		const u64 ordered_end = ordered->file_offset + ordered->num_bytes;
 		const u64 mod_end = mod_start + mod_len;
-		struct btrfs_ordered_sum *sums;
 
 		if (mod_len == 0)
 			break;
@@ -5110,11 +5126,9 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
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

