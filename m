Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691998;
	b=hOfXPOqKzLDAFf+6y2pNsZrMza+QT9Lf5oaKjYRHBhBRwssqn/ZjActvf34eGzU9kxIu
	 nL6W0hVfVmHzmJn8MLv0+lPIMTeN2KEU702XGqIjsTD4KHsWb420m25D5AZNNRgwdCvQ/
	 e5XvJ2SIRilj066qPyLRMRvpuNeMLdcANKPR9XhxwuAo8ibmZyFZ5r46iQBx5v29RDdxn
	 ojoaewsuS6+VsTalBRfLc3CARfArZIqVvNOVPZOFgInQWReXXqZC5Hh7iaAOQs/+E4Ptu
	 6OLypYlx2r0CmNT3q/JlQt98s0b2hSZbX5ilfr7eJGb4ulpz29f7tru2+SrihViFNfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m1dIqbLcE7/tjmfjvHvVvLvd8dziL9VZnD+TundAZ5M=;
	b=nc6eShSiTHUj8nOJUItcNsDJba+Q8qKhN66j+NNyfCMo9SXDdREok9lLYnsmPH7jKeQf
	 ojORDXtfH9XtXrxsdO3l/b4GVm596A7E1HyqVJVSTf+7bAmEHz1SeMCX2nFlo6er9ONJP
	 UszH3s6/bxl6nvsMucpRoW0craSEZnYAWGumvvv0WTjV5FLRTfgXjWAkB6kVnnHzb5g31
	 2sPEn3J4oLUklfkMaAigekO/d7854jRNTHRCp5jKbJXcMDX+EgyY874snLawgRGzVD/Gr
	 kQZ4z0G2+uYkdaCzBvwxL6NMXp5TazlSSArK5z9nnbl7ObOQjPMAZ4tZ1T8bR2dENEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNDDXdjW;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990B9606A32D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 990B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNDDXdjW
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57f0b8669c7so1731380b6e.0
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 17:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691996; x=1797296796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1dIqbLcE7/tjmfjvHvVvLvd8dziL9VZnD+TundAZ5M=;
        b=UNDDXdjWCaaXeHCRY863oj6NNUi7JQ7z5Ogkkzi09DdBbpkIhV3d+6Er2ExgOT9+oy
         2Chjk4xdkV2fx7vL46JfOnSVOIHJu6naQE3F74zmYxcSwTevB1fJ6hS0XtsYTFtNemHu
         6J1yG7iVzYcpyz0/n0bqYJH38UX+tKfOief7K/813uILHY/Lz+yA22i1TXzR2VWv2xPF
         LLQDzwxt3jZ48lCnCPjxBraXOkUxeBiLjmSIFLN1l1Q5PCQYZzYOacP2wed/6w41jkAb
         R+djlQRqHQBuPk7lPsxqzAIrmqIYw9ammgNGgRnmDknd6J2ZP2ULp8XreG7s9e55xJMT
         LymA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691996; x=1797296796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m1dIqbLcE7/tjmfjvHvVvLvd8dziL9VZnD+TundAZ5M=;
        b=vtgxPOehKfClmy0nnq+Xl36rCXcnQrXoHzyxVTz5cTUsmIfQ0oa3E3JKRj60JLNvyE
         VJpTdChqFibr54gL0UqF4FWJQRSP1NCrY1gRgvNU7JwuQxKdsxpRWNwXvsYA8o3WN8fd
         YoArREUWJawdhgqV42hv7VIOnExXv9dVa4EJZK+aZ4Mxhki23RDinemnaat0QtUCZmlh
         +Dih5dadQmPEjikaldiJSFc9ItEuobGDivwMq3gPdWZ9Jy3dq9I87oa3owENlBPOQZu1
         gGADVDrnJvN6d+oR/wey02j05toMzb71eSA0jOk1nY6d/X3vkiZETlF/a1kP3mrXN8Md
         3Qqw==
X-Gm-Message-State: AB4q+uFg+6NF9R4ZYUZe8rz0Oq/d78UrMNjMfIEmXW7Ht2GRdStn4Iah
	OWDqHXcwFmfvXW3jUgaRaRlFGkDmcz1rtmDKkdSm/dOxnmaO8Aa/QCHiWiFwpS7J
X-Gm-Gg: AZFdTZdhfDbCBnKt8V9h9PTDeux26yvtonKcpQDJ/vudt+kVpghutEAclsPOws/xA6J
	DuNT/Up6JhS0YXvbrq0K9a2HxTKAs0QifNEVo7g4igy/fG0gnC5X/BVBS4GEsh09Vy22cnSQAlL
	8mtUryjitIl5eqtmUfygk+kEXPdPy2yKHOd9XvKRneck6/pKNo8im9JJteG06bg4RKnpyINtahh
	3H4+0UGNna+1Ge4I4M+uVquSpC7Oi0/Db1Y3RDB+wNw2wE1C9ncvksfKbz0SyYXdBNQg1GnDtUB
	JN81O7oBzkrl+LmLJFyM+5Hq4f17vOaqwM+EtrxXd+odo2v/iCn9xr9vNmrvy7ChKYGPiW211wj
	IzK46ZzsKxewz5k7osBs8SofWmqbjUuAjZF9qHyP5Q5tiF2UKkvxJok9qMhjfRC5gaA/Jvpsacv
	MzdL3Df+7rs7hwaAz1JcXa6LooXsgDqJDyGmWkDr93SuEm7IdjKQJTQKDmtGznPn1L0Vbc3Efea
	c3jwpmZlflwE/CsqMCgF50F96qDCspdsZ2etVrABWOyY1hw9RMXnP/CmkgmCu7R3b5KR9OgAO8J
	BSgmjqy7gxLOARKv+fXRnHuV
X-Received: by 2002:a05:6808:17a5:b0:4e9:df3c:c45c with SMTP id 5614622812f47-57f20752607mr10892311b6e.19.1796691996450;
        Mon, 07 Dec 2026 17:06:36 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4f::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm8268462b6e.16.2026.12.07.17.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:06:35 -0800 (PST)
From: Leo Martins <loemra.dev@gmail.com>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] btrfs: don't hide logged ordered extents from fsync
Date: Mon,  7 Dec 2026 17:05:58 -0800
Message-ID: <9a074153ddbf4a5657d639fe3ec7040e38667dac.1796691770.git.loemra.dev@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796691770.git.loemra.dev@gmail.com>
References: <cover.1796691770.git.loemra.dev@gmail.com>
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

A fast fsync logs the new extents of ordered extents whose I/O is done
but that haven't completed yet, sets BTRFS_ORDERED_LOGGED on them, drops
the inode lock and then syncs the log.
btrfs_get_ordered_extents_for_logging() skips ordered extents with
BTRFS_ORDERED_LOGGED, so if a second fsync runs before the first one's
log is on disk, it collects no ordered extents. Until an ordered extent
completes, the inode's last_trans doesn't reflect its write either, so
skip_inode_logging() returns true, because last_trans is from a
committed transaction and the list is empty:

  fsync 1                          fsync 2

  log extent X, set LOGGED
  unlock inode
                                   lock inode
                                   collect ordered extents: none
                                   skip_inode_logging() -> true
                                   return 0
  sync log

A power failure before the log sync completes loses data that the second
fsync reported as durable. The first fsync may also fall back to a
transaction commit after logging, for example when btrfs_sync_log()
returns BTRFS_LOG_FORCE_COMMIT. Its log is then never synced, and the
data is only durable after the commit.

Collect every ordered extent, including logged ones. The second fsync
then logs the inode and syncs the log. btrfs_sync_log() either waits for
a log commit already in progress or commits the log itself, and returns
BTRFS_LOG_FORCE_COMMIT if a full commit was requested, so the fsync
commits the transaction instead. A logged ordered extent that hasn't
completed is already pending in the running transaction, which can't
commit before the ordered extent completes. Set BTRFS_ORDERED_PENDING
with test_and_set_bit() so pending_ordered counts it once.

The second fsync now logs and syncs the log even when the first one's
log is already on disk and skipping would have been safe. That costs an
extra log commit, but only between the end of an ordered extent's I/O
and its completion.

Sashiko reported a variant of this in an error path that a following
patch adds, which returns from btrfs_log_changed_extents() after marking
earlier ordered extents logged.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/cover.1796341585.git.loemra.dev%40gmail.com
Fixes: 487781796d30 ("btrfs: make fast fsyncs wait only for writeback")
CC: stable@vger.kernel.org # 5.10+
Signed-off-by: Leo Martins <loemra.dev@gmail.com>
---
 fs/btrfs/file.c         | 3 ++-
 fs/btrfs/ordered-data.c | 9 ++++++---
 fs/btrfs/tree-log.c     | 9 ++++++---
 3 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 7dd2a7c9a471..fea2829343f8 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -1520,7 +1520,8 @@ static inline bool skip_inode_logging(const struct btrfs_log_ctx *ctx)
 	 * last_trans is <= then the last committed transaction, because we only
 	 * update the last_trans of the inode during ordered extent completion,
 	 * and for a fast fsync we don't wait for that, we only wait for the IO
-	 * of the writes to complete.
+	 * of the writes to complete. The list has every incomplete ordered
+	 * extent, including those an earlier fsync logged.
 	 */
 	if (inode->last_trans <= btrfs_get_last_trans_committed(fs_info) &&
 	    (test_bit(BTRFS_INODE_NEEDS_FULL_SYNC, &inode->runtime_flags) ||
diff --git a/fs/btrfs/ordered-data.c b/fs/btrfs/ordered-data.c
index ec8ca1ee7967..0bdce91ab810 100644
--- a/fs/btrfs/ordered-data.c
+++ b/fs/btrfs/ordered-data.c
@@ -1011,6 +1011,12 @@ struct btrfs_ordered_extent *btrfs_lookup_ordered_range(
 /*
  * Adds all ordered extents to the given list. The list ends up sorted by the
  * file_offset of the ordered extents.
+ *
+ * This includes ordered extents that an earlier fsync already logged. That
+ * fsync may not have synced its log yet, or it may fall back to a transaction
+ * commit and never sync it. Until the ordered extent completes, the inode's
+ * last_trans doesn't reflect the write, so leaving it out of the list would
+ * let skip_inode_logging() return before the data is durable.
  */
 void btrfs_get_ordered_extents_for_logging(struct btrfs_inode *inode,
 					   struct list_head *list)
@@ -1025,9 +1031,6 @@ void btrfs_get_ordered_extents_for_logging(struct btrfs_inode *inode,
 
 		ordered = rb_entry(n, struct btrfs_ordered_extent, rb_node);
 
-		if (test_bit(BTRFS_ORDERED_LOGGED, &ordered->flags))
-			continue;
-
 		ASSERT(list_empty(&ordered->log_list));
 		list_add_tail(&ordered->log_list, list);
 		refcount_inc(&ordered->refs);
diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 2a014087dd83..3ce497e2db4c 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5456,6 +5456,10 @@ static int btrfs_log_changed_extents(struct btrfs_trans_handle *trans,
 	 * before it commits and wipes out the log trees, otherwise we would
 	 * lose data if an ordered extents completes after the transaction
 	 * commits and a power failure happens after the transaction commit.
+	 *
+	 * An ordered extent that an earlier fsync logged is already pending in
+	 * this transaction, which can't commit before the ordered extent
+	 * completes, so count it only once.
 	 */
 	list_for_each_entry_safe(ordered, tmp, &ctx->ordered_extents, log_list) {
 		list_del_init(&ordered->log_list);
@@ -5463,10 +5467,9 @@ static int btrfs_log_changed_extents(struct btrfs_trans_handle *trans,
 
 		if (!test_bit(BTRFS_ORDERED_COMPLETE, &ordered->flags)) {
 			spin_lock(&inode->ordered_tree_lock);
-			if (!test_bit(BTRFS_ORDERED_COMPLETE, &ordered->flags)) {
-				set_bit(BTRFS_ORDERED_PENDING, &ordered->flags);
+			if (!test_bit(BTRFS_ORDERED_COMPLETE, &ordered->flags) &&
+			    !test_and_set_bit(BTRFS_ORDERED_PENDING, &ordered->flags))
 				atomic_inc(&trans->transaction->pending_ordered);
-			}
 			spin_unlock(&inode->ordered_tree_lock);
 		}
 		btrfs_put_ordered_extent(ordered);
-- 
2.53.1-Meta

