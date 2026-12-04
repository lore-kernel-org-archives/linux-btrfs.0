Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374106;
	b=Fd5FC7YBZGc70S1mYoxSsCkaANkmSRdXHt8gaRhBE4EH5n4MKpKCUq1EFZVH1ipDZCVL
	 UfOefvKHfoAAgKTg3CvfLotMNGXnGP6AuJ1LqKPgh9mPi3Zb7UKvF1ObLpok1k0XvOXCy
	 zrmMq/CLIq0uCZlWhafGAuNiyEThXyIk3rORwL+snvJq9ZsO6jYWdMHJALtLIKZzfHRs0
	 grA6uMSeIbrVAinJeslbcviUS3YT0CAf71k6T9MQ1+6fSRoyJMHoQ5DFC7dxK+CHRjN78
	 r7EasbOm00oNGhuAgY4ZUqIOHL9dtxycsDCLEWkDrWfu4+dWN9KqfUoXczzg2ngtv5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374106;
	h=DMARC-Filter:DKIM-Signature:To:X-Mailer:Content-Transfer-Encoding:
	 Subject:Received:Content-Type:From:Date:X-Lms-Return-Path:Message-Id:
	 Mime-Version:X-Original-From;
	bh=VRvhmMLdgBzbTwDbv4c5B1yk2JDgd4AkqbqYNTlIytU=;
	b=TozojwPHXPfhbrzFIU9rnG/BrING/wE6Wb6VAzJMKmnCa2V2KMrEVDW5sk36BZqiw7uv
	 XEQOs8/xy9pgWv7Jabndosvt86eyUEnZ5y908ApfWWtjlxkvelspSL4ofCJhJyDiFf82o
	 dvYyzLvQnMYjocUJ3ACI5MWX4E4L4IyGcv8xD2sKl8sxXuYg/3XonHAg57B69Iz0yTQR1
	 YhnPAEc22f0UJALGoo62J2tlsFCz5QVdUjMSE0uvG0s4ODL/EPRH6crTDHuMmzv2BoGR+
	 N1GGWGvJZRnlQMZPyjB/kxIQ6/XGKNvoEYnlKukyOE3L3BkGxZxi0/9jQr34KcI6oXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=UTnm0v2B;
	arc=none smtp.remote-ip=209.127.231.54
Received: from va-2-54.ptr.blmpb.com (va-2-54.ptr.blmpb.com [209.127.231.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D4E606A68F
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 08:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D4E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=UTnm0v2B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796374093;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=VRvhmMLdgBzbTwDbv4c5B1yk2JDgd4AkqbqYNTlIytU=;
 b=UTnm0v2B3QZh5Ys8afXacR1UasX+zCHQhyoGxHrI7dmuopLtdSZudyEWvOPBtxGClk7J7g
 fdb2rTxVTaR+F4lRTSY7ppxw4yYZLVXB3iEwOxKghqvrgA1LLY/h+BYHL+ZUi7KfLi+bNp
 Ur1/NWmfPkZr523O2uAv8CaZ4KIszcbNBcuGX/nD9oovmYemAE2IldI7ej9Z69Pko7/lZc
 tq+WZPcrn3Y+R3hi1IOAc+jU53C3tYBf4OW5Wp3plFNQs8LKZfOr3Gp1bOiY3MDoQDs+Z4
 qfNxdPgRUfTBx6tNPX+p3HyYDD0t5clu4jTx8ThH3NKppO1B/D1ogLa3CdCsHQ==
To: <linux-btrfs@vger.kernel.org>
X-Mailer: git-send-email 2.39.5
Content-Transfer-Encoding: 7bit
Subject: [PATCH] btrfs: remove redundant level checks in insert_ptr()
Received: from pdzhu.teiron-inc.cn ([183.34.168.145]) by smtp.larksuite.com with ESMTPS; Fri, 04 Dec 2026 08:48:12 +0000
Content-Type: text/plain; charset=UTF-8
From: "Dongjiang Zhu" <zhudongjiang@fygo.io>
Date: Fri,  4 Dec 2026 16:48:03 +0800
X-Lms-Return-Path: <lba+26b127e4d+141c24+vger.kernel.org+zhudongjiang@fygo.io>
Message-Id: <20261204084803.2437674-1-zhudongjiang@fygo.io>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Dongjiang Zhu <zhudongjiang@fygo.io>

insert_ptr() inserts a block pointer into an internal node, and all
current callers pass a level greater than zero.

Remove the redundant level checks around the tree modification log
operations and add an assertion to document this constraint.

No functional change.

Signed-off-by: Dongjiang Zhu <zhudongjiang@fygo.io>
---
 fs/btrfs/ctree.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/fs/btrfs/ctree.c b/fs/btrfs/ctree.c
index b05fc297ebea..8ceec1a509a8 100644
--- a/fs/btrfs/ctree.c
+++ b/fs/btrfs/ctree.c
@@ -2944,6 +2944,7 @@ static int insert_ptr(struct btrfs_trans_handle *trans,
 	int nritems;
 	int ret;
 
+	ASSERT(level > 0);
 	BUG_ON(!path->nodes[level]);
 	btrfs_assert_tree_write_locked(path->nodes[level]);
 	lower = path->nodes[level];
@@ -2951,27 +2952,25 @@ static int insert_ptr(struct btrfs_trans_handle *trans,
 	BUG_ON(slot > nritems);
 	BUG_ON(nritems == BTRFS_NODEPTRS_PER_BLOCK(trans->fs_info));
 	if (slot != nritems) {
-		if (level) {
-			ret = btrfs_tree_mod_log_insert_move(lower, slot + 1,
-					slot, nritems - slot);
-			if (unlikely(ret < 0)) {
-				btrfs_abort_transaction(trans, ret);
-				return ret;
-			}
+		ret = btrfs_tree_mod_log_insert_move(lower, slot + 1, slot,
+						     nritems - slot);
+		if (unlikely(ret < 0)) {
+			btrfs_abort_transaction(trans, ret);
+			return ret;
 		}
+
 		memmove_extent_buffer(lower,
 			      btrfs_node_key_ptr_offset(lower, slot + 1),
 			      btrfs_node_key_ptr_offset(lower, slot),
 			      (nritems - slot) * sizeof(struct btrfs_key_ptr));
 	}
-	if (level) {
-		ret = btrfs_tree_mod_log_insert_key(lower, slot,
-						    BTRFS_MOD_LOG_KEY_ADD);
-		if (unlikely(ret < 0)) {
-			btrfs_abort_transaction(trans, ret);
-			return ret;
-		}
+
+	ret = btrfs_tree_mod_log_insert_key(lower, slot, BTRFS_MOD_LOG_KEY_ADD);
+	if (unlikely(ret < 0)) {
+		btrfs_abort_transaction(trans, ret);
+		return ret;
 	}
+
 	btrfs_set_node_key(lower, key, slot);
 	btrfs_set_node_blockptr(lower, slot, bytenr);
 	WARN_ON(trans->transid == 0);
-- 
2.39.5
