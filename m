Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660354;
	b=AxJd589kcXPqyCUZZHt4yogTCIvGtX2M8n2cofSrA748TJgsTW75GVht4nxv6luFeSFo
	 8wnkrVbZpoN/+uamzfoCCm1PQXc/BJuj+d7E2trqepHYUgjA2VkkcASVRF8YG5pRO52fi
	 XXOfcjpjNtiprb5/e9hyq3Wg3xWMn1T/VHAGmLsiB86YMTuexg7dtGPqHsN4uoF4ZqWet
	 D2ONgFZmnIujwH6g97i4D/5InvAfA2HciO7nC6a7CnW6y0RitFR8F1hhdHDPVOv+0urcI
	 ahzZ36LqCLTXn+pTvt8hEkhZHTUBSSso3ZrO6H5N+MUz68QSVlcEOcAPLKBfGHmntew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660354;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8IEAdDfRRPaAXfl3517G2SRv0IKMhxXBhlkhXyDKg7Y=;
	b=y3PVdr5uzrGmIWAYsdKp6+NcuqWhW032PvPYOXXObC80KjQ8+mxBS0pVX/Fd6SeM6MY8
	 v4+sZPDaWzq6sxf4KVGm8f097ccG3UGf+lOoyezdVMgQlJ+hB7y2zrSCPYKY4yeMnN/q6
	 xu/INN5G7SmhjAC7agdHKpnCASEebNad/tm6QOnASqRrjx1pQlyRLCbGrKwVEzuhMH9Gy
	 AItQ9KyJY9J/7tmmVB4OFL/F6t79SQoNpifabi1H8auxHzSN9ATh2jXXPucxKZs80v8R8
	 1WuwOEgnhdGP35KA5tTWZ2ah+a6gnHbOjjPtxkzu3o1E7pRAUmjZS7/twFaHvz3/IgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9nL8CiW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98625606A321
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9nL8CiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0365C1F0093B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660354;
	bh=8IEAdDfRRPaAXfl3517G2SRv0IKMhxXBhlkhXyDKg7Y=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=f9nL8CiWJRApaHMegT9DcdZrg56uWFz6M8qpjm/53wMWc5XINsqDhMpdsMtL651KN
	 WuE560G5Uoh9ihbT+HYilkDatBRT+8DkoeVGukrcx/11PCOWaSSsRMj45ZX/K5eRij
	 SEss77unaA1LS/1fgVJX14At+qzDkwD6puxVbHg3qNI+OBmHHhDeol2qy3jpRzYFmG
	 +jK8Yd+4tC1y0mJFJt9slF2ZYiOJHd4MP8t+6QTUANz+UD+HbT9c5QdcSH8Y2JVaka
	 EDUsxO7wDnK1wJhTnhe40JmqbOi/sdkZ1kT+8mjdG6p0n1qFwL18XVpMA0Sl4gnG8X
	 Tle3FsnpF4rBg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 6/6] btrfs: warn when we don't find all the csums we need to log in an ordered extent
Date: Mon,  7 Dec 2026 16:19:04 +0000
Message-ID: <ae7fd5ff77e83d545cfa34a2bb6ad3ff4d286778.1796660254.git.fdmanana@suse.com>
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

If we can't find all the csums for an extent from its ordered extent, warn
about it and fallback to a transaction commit.

We've had some bugs in the past where we were not logging all the csums,
and this was happening silently. For example, due to not waiting for the
IO from ordered extents from async direct IO writes to complete before
we started logging an extent (so the csums were not yet added to the
ordered extent).

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 74a35ca1e9b8..d898e97a1c64 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5063,6 +5063,7 @@ static int log_csums_from_ordered_extent(struct btrfs_trans_handle *trans,
 					 struct btrfs_ordered_extent *ordered)
 {
 	struct btrfs_ordered_sum *sums;
+	u64 logged_len = 0;
 
 	list_for_each_entry(sums, &ordered->csum_list, list) {
 		int ret;
@@ -5070,6 +5071,17 @@ static int log_csums_from_ordered_extent(struct btrfs_trans_handle *trans,
 		ret = log_csums(trans, inode, sums);
 		if (ret)
 			return ret;
+		logged_len += sums->len;
+	}
+
+	if (unlikely(logged_len < ordered->disk_num_bytes)) {
+		/* Be noisy so fstests reports failure if it triggers this. */
+		DEBUG_WARN();
+		btrfs_warn(trans->fs_info,
+"did not find all csums for inode %llu (root %llu), wanted %llu bytes found %llu bytes, falling back to transaction commit",
+			   btrfs_ino(inode), btrfs_root_id(inode->root),
+			   ordered->disk_num_bytes, logged_len);
+		return BTRFS_LOG_FORCE_COMMIT;
 	}
 
 	return 0;
-- 
2.53.0

