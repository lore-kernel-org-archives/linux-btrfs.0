Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653516;
	b=4Rg4g39QascUJTwaKR54sWP8Sf4NqtWy9BsDVJ3rIBEqNyXLTtgP7Iu918nwqGuyKSEd
	 OxoQlZuMscE0w5jE+krpyDGtqxANR58gL521soiivLXMxXJpqyN51/3lhoYOEUXuNF13w
	 fsSkGAcHy//WYilClw6iggZ0ORyp4yMdSAjijY2Z1ZF8SEQedsO4k08oeGjU0j66pniMU
	 iln/8FOaVNKD2Os4XINr1zzeUew3mqVnqciUZN5fGYGb1qNRVZ1t9c+QRuRzt2O35VN5v
	 2auRoUPQnJ46aM6BuhJ3S+Xs5hS4cQleZ+UVh/ldWrOe7+MdU+xQKWIMonW2RowBP7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653516;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QjwYnYHZkTqsxQDJsIHuam+SJXa86bG3gysd3XnKkmY=;
	b=vZdwTAX1TngutAQUSaO0PpDoM35pz9NFO4pn7yliJSFqcMvyfWZXNy4lW9Jq8POOwhAQ
	 kXJ3O/iIrIsmP3HXrxiZPWyfUQwLiDxaTh+nDp8loMYpsLbjh20P5QfarW0cV8r7guetG
	 SnlX9BrlctFAJQv3P4uVQX0XWnnH5B43mpsneVf30Pl0nZl1mV3t1tujPtjM1JbZqrUC/
	 YSR1LHkKj5pGpzJFO/OBaORyL5j3PK9+p/OSGDtY2puFFZECp45a3wYKGEh9lgT7odcYO
	 Kvy7ATKPLixH7obAeAwGxR+q5gjHlcDA4vODyKqouQaEj+YGO8cEJSchO6ZU3Ec/0aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+E0hnWE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EFB606A32F
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+E0hnWE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3E51F00A12
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653516;
	bh=QjwYnYHZkTqsxQDJsIHuam+SJXa86bG3gysd3XnKkmY=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=C+E0hnWEV5VxSFXcrBBDQhdBnytb8blZdrr36TOKmJbyr2LaZAPMBudqTKadWLNiu
	 tVVHVVqOp2fD79faqr1d7sf/aVo9fBK8ibiLBe0RxbpS0P6AQq97BGzdaaa66Y06Q6
	 gpt1/O/ueUU3b9ZP510BExBHk0vfPQXKIQbxb4xHweKQU5kZthPtSP+Nis6rSYJi9G
	 2RYzssknpDRZtzA+yxyp7nAPXU4WS/pSYvcBGYl06lOuCzCoHvLJQNO6axbtsg7mbP
	 sVuLt1lgJJBIIX5gAI3b9zyd3XanQH+oIq4Zy0lp8tAr4UpU4kOZGmrkZkPNmRuAGn
	 vHRp3XW3B+Hbg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 5/6] btrfs: warn when we don't find all the csums we need to log in the csum root
Date: Mon,  7 Dec 2026 14:25:06 +0000
Message-ID: <35ad995d0f71eebe648552d7d6322841e0405c2b.1796653355.git.fdmanana@suse.com>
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

If we can't find all the csums for an extent from its csum root, warn
about it and fallback to a transaction commit.

We've had some bugs in the past where for one reason or another we were
not logging all the csums, and this was happening silently.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 5c740c53b799..439fe0ed1bb1 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -4783,6 +4783,7 @@ static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
 {
 	struct btrfs_root *csum_root;
 	LIST_HEAD(ordered_sums);
+	u64 logged_len = 0;
 	int ret;
 
 	csum_root = btrfs_csum_root(trans->fs_info, start);
@@ -4803,12 +4804,22 @@ static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
 		struct btrfs_ordered_sum *sums;
 
 		sums = list_first_entry(&ordered_sums, struct btrfs_ordered_sum, list);
-		if (!ret)
+		if (!ret) {
+			logged_len += sums->len;
 			ret = log_csums(trans, inode, sums);
+		}
 		list_del(&sums->list);
 		kfree(sums);
 	}
 
+	if (!ret && WARN_ON(logged_len < len)) {
+		btrfs_warn(trans->fs_info,
+"did not find all csums for inode %llu (root %llu), wanted %llu bytes found %llu bytes, falling back to transaction commit",
+			   btrfs_ino(inode), btrfs_root_id(inode->root),
+			   len, logged_len);
+		return BTRFS_LOG_FORCE_COMMIT;
+	}
+
 	return ret;
 }
 
-- 
2.53.0

