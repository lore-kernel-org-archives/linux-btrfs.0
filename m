Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651768;
	b=5NfD19SIPTbja+XpitEPlH65dwIc0Hx/A5MQAa0Ao1dUT05VC8cmDlTWdyMC2J4cy0fX
	 4lVdYUe+qMquUIXJIu5Zbf5Jeur1TKIkNlKUseAPgI6hCzcRchyWRr5l5eudLJMIZ8uC2
	 p3tyF2e7zqbtlttwo3yOp1dCuK0c2mmRvePpUNBiJLCeFEDBDqQAwhzQ/RkE01qlLdpAO
	 wwAwQWVd7KMKbQd9ATDtL05PPYenx/IAo7Z1ICxP747TNY6DWmBA4veTlvOZFi1Dvgtze
	 b31K0tfRdzV78EQ177R+YO4SdOwGYrI1uYl16wY8deYeKZ5oGtYZSFUUbECRo+7DCZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651768;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ELajMiwB93/Kz/hiN9USqO6iS4bwwPa7S2eLC2guzVo=;
	b=kA23LhqZecVWLGQuLrDps1S1WU8MaEQdlfuqeiFobwYwXnQOyCd/h9Pw2ZB8bQlbsGrs
	 7vtKq9hvgVPQ6RzkTF0/NqWk/PwnrvKdKKzlKZLlfe2BL0VzTKUzTuv/xKYqfEY4vwnSz
	 /9ho4Vhn3JVuN5HEJGz4fhLPjSEO/xgeRSE/ihMSaF30XwdvUn/Hn48/8TPP3FXhOGY6K
	 QgMpfe8KaPgmUK9qIHvYDAk4X1vTxFCXBWBda57vBNe39CyvyEFcJboQdSwVOqvRRWilY
	 omhUfpQS0qwuMmQcmK+KznrJufq9+OYRZSlk+jtcO5flR4urfWoEBqLEguwuAnAXZgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPMzR0QU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962BC606A333
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 13:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPMzR0QU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF82B1F0093B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 13:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651768;
	bh=ELajMiwB93/Kz/hiN9USqO6iS4bwwPa7S2eLC2guzVo=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=gPMzR0QUKw7kHYD6grZ2Pd+N42pIusMmlVORMF8pi/gz8jHgiyCrgmgVDasT1GaZW
	 B33oQsQJYD69BkLQ2DpMgOLmT5iWIloDrV8dG7c0ianrSm9OErziQPfIiqkE15gk4O
	 +6cnbB2tIMy4MpF+wX+KbjHq73TjClGe8yfZbaoDhQ7e02Gmxid6Pi/Dr4O4w8r2bj
	 mvpsKPUexsUU+3JyhO+YBZKdAaEJgN3zibvelqZuwTnk37qmf8YNIeXNg/zqB8BTcm
	 Uhr0XPCS+a4XiZIf/7bdAKXS2kuK5nEct19mMSxN+tbeP3vU2sAXo0W/bH1/QiNUd+
	 DAhFuXkJJRbrw==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 6/6] btrfs: warn when we don't find all the csums we need to log in an ordered extent
Date: Mon,  7 Dec 2026 13:55:57 +0000
Message-ID: <5516346e0c9a415ebc0846c9d9bb63223a576bfc.1796650570.git.fdmanana@suse.com>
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
index e08062a9e59b..57292f609ab2 100644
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

