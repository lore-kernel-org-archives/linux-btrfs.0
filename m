Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660353;
	b=bV3wig0p1QL2GQXVEXWu3TAR2X4NMn6jYyQi1Mk02gwVeqadRr9zbczdNl1UhVDDpKg4
	 NfHuTn44VwsUmuH+sVjnKLFl+GKvI/Wy4SZXucsjrZokpodng6sBvHmiSWhjWK3r9vnuQ
	 M2Cj8Ug3Td/EHeqZo5NihDQkNH0lPL8hTvVzCtwRCMhwigIDn3cZ5z300ZkP3QUkYrcHP
	 /3x5lD1E/jjFJdFn19NMOweua8lj6LEi9MfVKV7BjX+Vm/EGqVn53LxChyu+pxBJ0xmN1
	 aK53XPwZMyGgBdmJLjK+lTvy8KAS7W47+dCtCLM4VGWx1sVk5u3DA3OiuoaM/CTVP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660353;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3iI7gWzV6sRc892PsDN8mn1HVp7VSMXsosp84IVgDnk=;
	b=t1PdUPbsHqH3AER4dL0UoZERQnwbZNTGH1ZK7/IdaySzUbcZ5SllAAhhh2V6j1b8TT6S
	 sOS6w/jM2nBv1cyZtBTXM1VIRDDtLw5N0TScGAT0hH1oXOlED8BifxT9AtYeY91ULsOKT
	 dNFCzv+kSCIDTNrcBZ5/F0mqqsy0CszSkWTvUpshOSsEKn/EBN8wjYyXXv7vSPdwH6AhY
	 YUwpqJcDNWfTMdVZRuMgnS0WtuG/zLuXXAdX4aOO8J35CRtHs3L6LS8C/7AHsHCvMW5K1
	 8maooHjP5/0shrBcXQnc4gSGxZS8/I6CEnWetGeZyI092DwHU45tk1kpu/aIknw8Tpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjWode+n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC42606A332
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjWode+n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A71F1F0093B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660353;
	bh=3iI7gWzV6sRc892PsDN8mn1HVp7VSMXsosp84IVgDnk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=NjWode+nnU4VWdyT2o8kSA58ogSQ1esRoRYc/hwDsOo1shfzhG+bnTH9DXsxVvxCf
	 H0ib1DiJPgY5TszETGI2aGRTavzGaWEryJPpRKpxEC3R7gb8oRzqetESjZodS+USh4
	 h2ry3IxpFZLj2LSqqgIMOaNYRkHTTb5VbhJ5KGvHJm3Aq4gjCvqpId/JYnqStd6dEe
	 ovfeJgzbR2g1aWprFZVSNamuy2ICc2MFQNuTZgQEswUtykVoTOwP56UIVjEEJlvfm/
	 gt1BKYR05tm3wd7HY/BiGVvTnseWuFY1EGIp4dwK69xS6e1BfovcGeZ0qqt6OtVcJc
	 okhQYl/B6iaAA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 5/6] btrfs: warn when we don't find all the csums we need to log in the csum root
Date: Mon,  7 Dec 2026 16:19:03 +0000
Message-ID: <c5d3159f26015c591ec31c433e41534575e0ca8c.1796660254.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796660253.git.fdmanana@suse.com>
References: <cover.1796660253.git.fdmanana@suse.com>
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
 fs/btrfs/tree-log.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 5c740c53b799..74a35ca1e9b8 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -4783,6 +4783,7 @@ static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
 {
 	struct btrfs_root *csum_root;
 	LIST_HEAD(ordered_sums);
+	u64 logged_len = 0;
 	int ret;
 
 	csum_root = btrfs_csum_root(trans->fs_info, start);
@@ -4803,12 +4804,24 @@ static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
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
 
+	if (unlikely(!ret && logged_len < len)) {
+		/* Be noisy so fstests reports failure if it triggers this. */
+		DEBUG_WARN();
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

