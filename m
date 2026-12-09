Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840052;
	b=p5KRYuoleGmFR/MYudIlVjGECPiidiSRiETkhDcptGUBo9xpObtMlUAObBj2bqdWt15Q
	 PDUu1yQvCzOHL+MCgmrDMzwqhq04WKJEur5EBExZhcChuG84RoWkkV/v8srDXur3YuB8t
	 r2xH2lCNODFkFZiSNdpHPfYk4XWP4smQS25wOxuDx2SeJzVx/FqNvGiA2vpOXKnTvYyJ3
	 zjWJS0nx2sFycVZZp1AfTeFOEpY0lL9IO9xIr/PM8TxjwDsj2FT/Oh/Dlcy9ALp0SqmNS
	 9apeCI78uCmm0nDLpiVq38InMm12U+yWiMBuX66jSVPgS6a973vL0Ixbptw0GXK9ltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=sMCD4g+nrMQVdbXl0frA+BTCRqKiq3PL20yOTM327gE=;
	b=H8Ne83ikJ8toxg4CSdFd1LpYcV5U6O4eGrSK07vg9cK/DEzko1wBeEpwU8CJLHdPx+fX
	 QHo3lQm07eF3/6BIYEe/kUQb3fYd/6cuDPkU7t+Kha6ZSN9+bpogSfUffDaXYBQuoNQCl
	 n2DSwEUXf2BvVQWlul4Yy3QlZYtgvnZ68CNxevtAlGy1nU2DKCKnwhJ7/BEntE8qOvG92
	 /wQrpuzsPF4qinIJjfnJ2MN51EIg+gGtzs6G8jAgNytzOAmtS/MpdeR0EUiN5ektJeNzc
	 oEOfPEwSHNRks2xIJPCxA72D/aBAz1OFcIf7Df37t8UIwWqhT3BayDuhfYN5ToYxhpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="Lmd/z0ki";
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C657606A336
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 18:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C657606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Lmd/z0ki
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4efdc8c20so9032347b3.1
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 10:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840050; x=1797444850; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sMCD4g+nrMQVdbXl0frA+BTCRqKiq3PL20yOTM327gE=;
        b=Lmd/z0kiVdPhhOsael1hRoHOUMFq2E+3jFO/M53zCwXdnrCpU9mrkaufI4vgE4dLpt
         IxSUdOaIEUfsLPTzw0w3pYtCYH8wPIz7RSVncSq+IVLWP6PjjTwI05NtArk3cHleQtAU
         Y40LVP8HBZIxoXDDtNm5tRQNI63y/CgpdGFz0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840050; x=1797444850;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sMCD4g+nrMQVdbXl0frA+BTCRqKiq3PL20yOTM327gE=;
        b=bz0g1eH7aR2GkhOnLzqPtTHIBhJYCz2tJxSCtNhtOkxe/xOk5+fKfBY+t0AVpRNi5H
         fjPofC9oY9qK47uQ91FNKZyzHyvAm1qUeXAZKEOU4g5tGBAqZOB0HqPGeThES4c7J1nB
         BTwlyIM3E2kp0D/0jNUcc7YV8cW0RQBnOTG+UKalQOhfCgb5x0Z1d7ciKz4vlRgfCtb1
         ALaJRoFpyTTc7/J7nVomF2GEkusAZksAw6DwVtMnG9ul5E45E5we7GVuN3cPVOAnbmTX
         cn3QV/9IVhKP9Dr3rt6TEys+vhwWz/bJrlncvM9YJrWMcg5TvTNc/1vi9bV4lLHgsvBG
         bk2Q==
X-Forwarded-Encrypted: i=1; AL+hErGRESiTrQhSaRda6jiZMNslBJPmy5IA2SKvokVWXV3axdvqvDDPiUvos/gbjY9hLUVQiz9o9noYV6TNpw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9oeOkhvn7R8OQ6uzAN1eReoB8CcQx/vksLhbIJ6LTs47VSzr/1
	nn5Trwr1dq0tXO1WTy/AAYfh+rp+F387mOYeX/ooe94gFSGdMMGylp+BeeX1IExUSsY=
X-Gm-Gg: AZFdTZdvXBYEKk4coy8A1coOe0yIKSDVVMIxDF21oRJY+U/A3bA72AS0eMl8db68lnb
	HBUMKjerT3qh62eCQIstZCo5kOczan6YFuKBXQGWbvXqsRAPdH/krBnC7doR9hJXZAM52G2vDab
	ym+GdnMgE6fXp2VW7iIUwHEI3dVCxU9yNbokGRIywTK1D6cgHkmM2h7or5/AQIsO5S32A2dFepc
	BBwgQEf0ViJe4o3ifLWDid5l6LLyn4zJ/rynRw67rl1vyfC7dryfU91t0aBU9qoNVBpccKqxtbz
	aQs27PsjfANGAIQXYxYj4ZFRjzBzhoAFQHYl8GkwAdSNXKbDrEBHr1OkwZji3um/FNctmb7fEv8
	3+YOVD2jyFp0YJ8C7HT2D38r1YVlZYubn2vwzo6WkoRbIYZaKdLWRgfDDPZvAqWh7wO8bxojabF
	N9f/yESWkXUx8rdhxc1qbA2HcPuIehAW1GI2hHkw9cCRqYeC5C87Nm6GnlMdv0NydfSQ/Ortgbt
	UC0JB6qitxctBrLAxeZfUbHNEnNUqZWn5sY3YcL30XceDLHSAYL9jTrAcT6ibBkBI7xK56Qu0bC
	+c7fmtnluyWwuQAGzR0Ae9MXne+lfsSxkPgoxkjT8vnukIfk0Rs54G1m4A2wNLjxbXC+w9XAQdh
	1ULTdXNPeRmsSKz0GZePv0E4VADHiCDk/D7EETYIsU1Lxso93YYaBGua8GlpknsQqUl8V7y3y9B
	Q/3aqxpaLQg8/TQt49CQor44TDvlvFOJ/F7L1bfslYuOJaZDDHO43Kb9WlJAG7QtqVXqPOPQJY5
	84cBnQxG4vltzKxN7hmF/DHeRI4Ob5mSBtVKnsn
X-Received: by 2002:a05:690c:446:b0:8b4:dc54:1d37 with SMTP id 00721157ae682-8b735aa61c7mr17896647b3.19.1796840050503;
        Wed, 09 Dec 2026 10:14:10 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366aeadasm12843987b3.26.2026.12.09.10.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:14:09 -0800 (PST)
Date: Wed, 09 Dec 2026 13:14:08 -0500
Message-ID: <694063115a817a0514dd9504b3291dfb2d18fc1b.1796839761.git.chris@chrisdown.name>
In-Reply-To: <cover.1796839761.git.chris@chrisdown.name>
References: <cover.1796839761.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] btrfs: track flushed dir index deletions for fsync
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
    linux-btrfs@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Filipe Manana <fdmanana@suse.com>,
    kernel-team@meta.com
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Directory fsync can miss deletions after the delayed items have been
flushed. With 4K nodes, the first leaf with dir index keys for /mnt/dir
in this example holds the first 60 keys:

    mkfs.btrfs -f -n 4096 /dev/sdc
    mount /dev/sdc /mnt
    mkdir /mnt/dir
    touch /mnt/dir/file_{000000..000499}
    sync

    rm /mnt/dir/file_{000000..000059}

    # Flush delayed items without committing the transaction.
    mkdir /mnt/other
    touch /mnt/other/f_{1..700}

    xfs_io -c fsync /mnt/dir
    <power fail>

...after log replay, /mnt/dir has all 500 entries again.

The cause is that log_dir_items() uses btrfs_search_forward() to find
leaves changed in the current transaction. It logs the gaps between
their dir index keys, including the gaps to the preceding and following
keys. If flushing delayed deletions removes all of the directory's index
keys from a leaf and the leaves with the adjacent dir index keys are
unchanged, btrfs_search_forward() then skips past the deleted range.

Let's have btrfs_batch_delete_items() keep the lowest and highest dir
index it deletes this transaction in the directory's delayed node, and
we can then use those bounds to log the gaps between the surrounding dir
index keys.

Fixes: e02119d5a7b4 ("Btrfs: Add a write ahead tree log to optimize synchronous operations")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/btrfs/delayed-inode.c | 64 +++++++++++++++++++++++++-
 fs/btrfs/delayed-inode.h | 10 ++++
 fs/btrfs/tree-log.c      | 98 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 171 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/delayed-inode.c b/fs/btrfs/delayed-inode.c
index 36efeda1644a..0db888b8f4e5 100644
--- a/fs/btrfs/delayed-inode.c
+++ b/fs/btrfs/delayed-inode.c
@@ -836,12 +836,25 @@ static int btrfs_insert_delayed_items(struct btrfs_trans_handle *trans,
 	return ret;
 }
 
+static bool is_dir_index_slot(const struct extent_buffer *leaf, int slot, u64 ino)
+{
+	struct btrfs_key key;
+
+	if (slot < 0 || slot >= btrfs_header_nritems(leaf))
+		return false;
+
+	btrfs_item_key_to_cpu(leaf, &key, slot);
+
+	return key.objectid == ino && key.type == BTRFS_DIR_INDEX_KEY;
+}
+
 static int btrfs_batch_delete_items(struct btrfs_trans_handle *trans,
 				    struct btrfs_root *root,
 				    struct btrfs_path *path,
 				    struct btrfs_delayed_item *item)
 {
-	const u64 ino = item->delayed_node->inode_id;
+	struct btrfs_delayed_node *node = item->delayed_node;
+	const u64 ino = node->inode_id;
 	struct btrfs_fs_info *fs_info = root->fs_info;
 	struct btrfs_delayed_item *curr, *next;
 	struct extent_buffer *leaf = path->nodes[0];
@@ -849,6 +862,7 @@ static int btrfs_batch_delete_items(struct btrfs_trans_handle *trans,
 	int nitems, slot, last_slot;
 	int ret;
 	u64 total_reserved_size = item->bytes_reserved;
+	bool leaves_hole;
 
 	ASSERT(leaf != NULL);
 
@@ -890,10 +904,31 @@ static int btrfs_batch_delete_items(struct btrfs_trans_handle *trans,
 		total_reserved_size += curr->bytes_reserved;
 	}
 
+	/*
+	 * Directory logging may miss deletions that leave a leaf without any
+	 * index key of the directory, see log_dir_index_holes().
+	 */
+	leaves_hole = !is_dir_index_slot(leaf, path->slots[0] - 1, ino) &&
+		      !is_dir_index_slot(leaf, path->slots[0] + nitems, ino);
+
 	ret = btrfs_del_items(trans, root, path, path->slots[0], nitems);
 	if (ret)
 		return ret;
 
+	if (leaves_hole) {
+		lockdep_assert_held(&node->mutex);
+		if (node->index_hole_trans != trans->transid) {
+			node->index_hole_trans = trans->transid;
+			node->index_hole_first = item->index;
+			node->index_hole_last = curr->index;
+		} else {
+			node->index_hole_first = min(node->index_hole_first,
+						     item->index);
+			node->index_hole_last = max(node->index_hole_last,
+						    curr->index);
+		}
+	}
+
 	/* In case of BTRFS_FS_LOG_RECOVERING items won't have reserved space */
 	if (total_reserved_size > 0) {
 		/*
@@ -2287,3 +2322,30 @@ void btrfs_log_put_delayed_items(struct btrfs_inode *inode,
 	btrfs_delayed_node_ref_tracker_free(node, &delayed_node_tracker);
 	refcount_dec(&node->refs);
 }
+
+bool btrfs_log_get_delayed_index_hole(struct btrfs_inode *inode, u64 transid,
+				      u64 *first, u64 *last)
+{
+	struct btrfs_delayed_node *node;
+	struct btrfs_ref_tracker delayed_node_tracker;
+	bool ret = false;
+
+	node = btrfs_get_delayed_node(inode, &delayed_node_tracker);
+	if (!node)
+		return false;
+
+	mutex_lock(&node->mutex);
+	if (node->index_hole_trans == transid) {
+		*first = node->index_hole_first;
+		*last = node->index_hole_last;
+		ret = true;
+	}
+	mutex_unlock(&node->mutex);
+
+	/* See the comment at the end of btrfs_log_put_delayed_items(). */
+	ASSERT(refcount_read(&node->refs) > 1);
+	btrfs_delayed_node_ref_tracker_free(node, &delayed_node_tracker);
+	refcount_dec(&node->refs);
+
+	return ret;
+}
diff --git a/fs/btrfs/delayed-inode.h b/fs/btrfs/delayed-inode.h
index 57ba96cfaf9c..b4f0e94e2376 100644
--- a/fs/btrfs/delayed-inode.h
+++ b/fs/btrfs/delayed-inode.h
@@ -80,6 +80,14 @@ struct btrfs_delayed_node {
 	 * actual number of leaves we end up using. Protected by @mutex.
 	 */
 	u32 index_item_leaves;
+	/*
+	 * Range of dir index numbers deleted in transaction @index_hole_trans
+	 * by flushes that left a leaf without any index item of the directory.
+	 * Protected by @mutex.
+	 */
+	u64 index_hole_trans;
+	u64 index_hole_first;
+	u64 index_hole_last;
 	/* Track all references to this delayed node. */
 	struct btrfs_ref_tracker_dir ref_dir;
 	/* Track delayed node reference stored in node list. */
@@ -181,6 +189,8 @@ void btrfs_log_get_delayed_items(struct btrfs_inode *inode,
 void btrfs_log_put_delayed_items(struct btrfs_inode *inode,
 				 struct list_head *ins_list,
 				 struct list_head *del_list);
+bool btrfs_log_get_delayed_index_hole(struct btrfs_inode *inode, u64 transid,
+				      u64 *first, u64 *last);
 
 /* for init */
 int __init btrfs_delayed_inode_init(void);
diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index d898e97a1c64..4950fe94744d 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -4418,6 +4418,94 @@ done:
 	return ret;
 }
 
+/*
+ * log_dir_items() finds deleted dir index keys only through the leaves changed
+ * in the current transaction. It misses deletions that left a leaf without any
+ * index key of the directory if the leaf with the next key was not changed.
+ * Log range items for the gaps between index keys around [@first, @last],
+ * where such deletions were made. The ranges never cover an existing key, so
+ * log replay doesn't delete live entries.
+ */
+static int log_dir_index_holes(struct btrfs_trans_handle *trans,
+			       struct btrfs_inode *inode,
+			       struct btrfs_path *path,
+			       struct btrfs_path *dst_path,
+			       struct btrfs_log_ctx *ctx,
+			       u64 first, u64 last)
+{
+	struct btrfs_root *root = inode->root;
+	struct btrfs_root *log = root->log_root;
+	const u64 ino = btrfs_ino(inode);
+	u64 prev = BTRFS_DIR_START_INDEX - 1;
+	struct btrfs_key key;
+	int ret;
+
+	key.objectid = ino;
+	key.type = BTRFS_DIR_INDEX_KEY;
+	key.offset = first;
+
+	ret = btrfs_search_slot(NULL, root, &key, path, 0, 0);
+	if (ret < 0)
+		goto out;
+
+	ret = btrfs_previous_item(root, path, ino, BTRFS_DIR_INDEX_KEY);
+	if (ret < 0)
+		goto out;
+	if (ret == 0) {
+		btrfs_item_key_to_cpu(path->nodes[0], &key, path->slots[0]);
+		prev = key.offset;
+	}
+	btrfs_release_path(path);
+
+	key.offset = prev + 1;
+	ret = btrfs_search_slot(NULL, root, &key, path, 0, 0);
+	if (ret < 0)
+		goto out;
+
+	while (prev <= last) {
+		const int nritems = btrfs_header_nritems(path->nodes[0]);
+
+		if (path->slots[0] >= nritems) {
+			ret = btrfs_next_leaf(root, path);
+			if (ret)
+				break;
+			continue;
+		}
+
+		/*
+		 * We can't modify the log tree while holding a lock on a leaf
+		 * from the subvolume tree, see the comment at copy_items().
+		 */
+		ret = clone_leaf(path, ctx);
+		if (ret < 0)
+			goto out;
+
+		for (int i = path->slots[0]; i < nritems && prev <= last; i++) {
+			btrfs_item_key_to_cpu(path->nodes[0], &key, i);
+			if (key.objectid != ino || key.type != BTRFS_DIR_INDEX_KEY)
+				goto out;
+
+			if (key.offset > prev + 1) {
+				ret = insert_dir_log_key(trans, log, dst_path, ino,
+							 prev + 1, key.offset - 1);
+				if (ret)
+					goto out;
+			}
+			prev = key.offset;
+		}
+
+		path->slots[0] = nritems;
+		cond_resched();
+	}
+	if (ret > 0)
+		ret = 0;
+out:
+	btrfs_release_path(path);
+	btrfs_release_path(dst_path);
+
+	return ret;
+}
+
 /*
  * If the inode was logged before and it was evicted, then its
  * last_dir_index_offset is 0, so we don't know the value of the last index
@@ -4503,6 +4591,8 @@ static noinline int log_directory_changes(struct btrfs_trans_handle *trans,
 {
 	u64 min_key;
 	u64 max_key;
+	u64 first;
+	u64 last;
 	int ret;
 
 	ret = update_last_dir_index_offset(inode, path, ctx);
@@ -4522,6 +4612,14 @@ static noinline int log_directory_changes(struct btrfs_trans_handle *trans,
 		min_key = max_key + 1;
 	}
 
+	/*
+	 * Deletions flushed before btrfs_log_inode() collected the delayed
+	 * items are not in its list, but any hole they left is recorded by now.
+	 */
+	if (btrfs_log_get_delayed_index_hole(inode, trans->transid, &first, &last))
+		return log_dir_index_holes(trans, inode, path, dst_path, ctx,
+					   first, last);
+
 	return 0;
 }
 
-- 
2.56.1

