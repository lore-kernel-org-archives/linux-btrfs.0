Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840054;
	b=QBcvWewhEytmknNQF5DPBjLUlXIWsO4ydxAi1SjXmdQqhSKkcFC0zAAaXTT/dq0y2HFq
	 5+M9TtO5/2iFPcQGIdr8Ry6u9u8FlyApdIF7ChlIgVjFKDgMfgOyZYPpZpRija9wKnnWh
	 A/cJqph8hKYVRRW1DUf569dwx9p7Hlec0hxCDqCwwDTWoLC0Mi/y+dQ14Rt+Wrwh0KZGC
	 GQkqU0rWGL1d1uia+OMK8oXkdbOBjX3ufkefgWiJZPdli2J3HXk1vxGl1jxIbpdm34sUl
	 m6rrHkGrVNV0Y/R8H2gxKE04g3ZT7pBboM/6qPES8pQEz+PkYbRqqlTwuvoHSLTk7gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Els/HGH9cWedaJcMaJY0M80yk6v/8UYbFCLdl8UTqS0=;
	b=2sGzs56O15W97qIXDcF7oiXmivyLkYsfk9ohXGGSlAvhL1dso98L92z6M1P9V7N/tQ4T
	 wo2uSC9p6v8pvmj5F1ej34oMUHexsaUOz6qI0wlWbWy1e0Eh+YAv+J2rZiYXa3J0GDJoB
	 ZTVQV2J7Xu2Ee3VCErL2zmp+vYPwSCRkhtCmmLV9OwfmDi9iT1qGwpoMgIPIUH/B5tb5b
	 hjv6c7cCaHnSslaD+F1oywhzdWYKugLwXtyGfH8+f9L7WsaivFOKBBLKPVWbfeeGHwEFr
	 3sq0kpSB9RILq2Sn4v6E08kUJU1lxpFP+fFAl79jJrroLbUtjeAG1/IHmWi8YsAkmSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="d5fGH/24";
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A709E606A32D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 18:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A709E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d5fGH/24
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4e04eda5aso10293577b3.1
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 10:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840053; x=1797444853; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Els/HGH9cWedaJcMaJY0M80yk6v/8UYbFCLdl8UTqS0=;
        b=d5fGH/24HhmvnMMcHMjbxqmdU+wR+Q5HrKHHsC+0llNJKp6ONdR41Qvwo8ir6ituYz
         t0mJfZJtIyrCdNEIqa4gfYmrPof5eQrSgqKWZhR+AbOIu524/lcYwjlfj6OsxTOOc1zK
         QgEVU4JVq+tqLCABMdmN1KclBZSFEBCqp0aDM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840053; x=1797444853;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Els/HGH9cWedaJcMaJY0M80yk6v/8UYbFCLdl8UTqS0=;
        b=XcMtwI+0kqNjpFTaNKumAABDE/UPl6VtmQYkIHMBvu8/eU+7okHnVzwV0/in8evYZj
         c76vgudieIQ5ZUPoqTyOB55rMcMJfzNxR/wj0qaLvWfg/EdWUjbBvC7hsiOrZiDODNzD
         rTAFrNDthQ8bYTVK2qyDkDEypZ2IDTv60HglDq+5vXX74NnzJMgsbIOCpYM5IqK52+zr
         /tipuW/zHwsKDasGKuJmjBpC7JeJZLw8umXzI+x/5M0JRfF6jlWs9hy6EcNUuTvTqK5d
         4Uxmr4PbDSC267FQgiNE39y/3Wks5AnC3IE2UyXEfqT5cTmEuRvyksK+nspspYCRTL4R
         I4Ag==
X-Forwarded-Encrypted: i=1; AL+hErF6MDczWikcPaMKsyIDXeUjoE9T/DSaWUS0mCPpHJdnGAAoPU51w/DKD4cPiLCrVCL2E4DdKUitZ8HKTQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/1HatNrVPuM1I/8tTgUqa0RtU0uf9Als01o4fQC10/3j5nPl1/
	7TL6w8EJx/OHxVz9R9q1jm1c0VBnqC8d1UHz+IFOGBB9QHa8BTxUe7WRds8z4UgMc6k=
X-Gm-Gg: AZFdTZcZ6VhSwD1AUfC8GhcWA1poStAO5IrTuuBcSGLx2mtUlj3kUKpUm5X046A76s1
	W5maeGFoJDBeJMnD+WNosTsCqr8OLL8z2V314FO5bx6LuAufJ465JgZNiAJzUkVNNNnyUDwtwXF
	CjGMWejOoMMfQYA358Ea/tH4lS+xMl30bDHxE4MQA8Cc53RzkSib3hoN2NG0qwBGj+uWlHLx2ar
	cPIogLkLPuveGDugW6BlDEDJPai03CbfEl7uH7pqx7MAIcqVwbgFVLx//6yRpRQP8mPv87rzz0Y
	jg3WhXwPslxr0XRvB2K241RMTQaH0hRu1jYquOcPdqeFxfTv4LAfWA+kybX4P5TdfyLLOsTA8KK
	ETVnuZvgAjeUR6HrTUjGDan+zsPSarBP7RQ66dOlcz/IjmmNHqhhcp4QwRmGP54UmHWHuAbZ/jv
	w0EFD2GFMeRt0Pfq2GbbJN49bXP20svUhrvY5x+8blxkRg4dodL1m2ZpnjGSKhYGjhfgXbzKESR
	7lh8lLUZqWtgpYTiQZZqJLCptM8kXMZesdNZlts75gJQIRlyeVUZ5gjkdWXuaP+LeijNLO2kNgN
	d2UmKg3UMPwcAjszDQxgXNT5V1jeDfCbEO/DwnCcCTtmaSp/yAu48l16QpXY6c3JlvNP1GGxlB7
	PcNglaK+mXnqb6/SzLexhobdI3PYci1MR5P7CzjPLBGTbIiqlPJNVbIS1q8XBA+MuzlfUnyRNx2
	gMtLGUs8ifjoT35bQbOr0phe9AtH6rAHpO9UKcelC8HEjhUi9ybafe3wUbRa8ycQgCTaB9DDA0d
	kygT1XtAxVpcqabL1pl
X-Received: by 2002:a05:690c:38b:b0:8b3:7621:f695 with SMTP id 00721157ae682-8b735a8970emr19742477b3.34.1796840052692;
        Wed, 09 Dec 2026 10:14:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73681ae13sm13064137b3.43.2026.12.09.10.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:14:11 -0800 (PST)
Date: Wed, 09 Dec 2026 13:14:10 -0500
Message-ID: <b7f805d21c5dc3a2994fd87ce9ebd4836b33b835.1796839761.git.chris@chrisdown.name>
In-Reply-To: <cover.1796839761.git.chris@chrisdown.name>
References: <cover.1796839761.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] btrfs: drop dir index keys with pending deletions from
 the log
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

If a directory has yet to be logged in the current transaction, fsync
can log an entry whose insertion has been flushed and whose deletion is
still pending.

    mkdir /mnt/dir
    echo data > /mnt/foo
    sync

    ln /mnt/foo /mnt/dir/bar

    # Flush delayed items without committing the transaction.
    mkdir /mnt/other
    touch /mnt/other/f_{1..700}

    rm /mnt/dir/bar
    xfs_io -c fsync /mnt/dir
    <power fail>

After log replay, dir/bar has come back from the dead and foo has a link
count of 2.

The reason is that unlink queues a delayed deletion, so bar's dir index
key is still in the subvolume tree when log_dir_items() copies keys
added in this transaction. The deletion range from
log_delayed_deletions_full() has nothing to delete from the committed
subvolume tree, so replay then goes on to insert the copied key.

Before commit 30b80f3ce0f9 ("btrfs: use delayed items when logging a
directory"), we flushed the directory's delayed items before logging it,
so the deletion had already removed the key, but that is no longer the
case.

Let's drop the copied keys in log_delayed_deletions_full(). This is the
first time we've logged the directory in this transaction, so all of its
dir index keys in the log came from this btrfs_log_inode() call. We only
need to search the log when the deletion range overlaps the range of
indexes we just logged.

Fixes: 30b80f3ce0f9 ("btrfs: use delayed items when logging a directory")
Cc: stable@vger.kernel.org # 6.1+
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/btrfs/tree-log.c | 76 +++++++++++++++++++++++++++++++++++++++++++++
 fs/btrfs/tree-log.h |  5 +++
 2 files changed, 81 insertions(+)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 4950fe94744d..8a3e1843fdc4 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -3224,6 +3224,7 @@ void btrfs_init_log_ctx(struct btrfs_log_ctx *ctx, struct btrfs_inode *inode)
 	ctx->logging_new_name = false;
 	ctx->logging_new_delayed_dentries = false;
 	ctx->logged_before = false;
+	ctx->start_dir_index_offset = 0;
 	ctx->inode = inode;
 	INIT_LIST_HEAD(&ctx->list);
 	INIT_LIST_HEAD(&ctx->ordered_extents);
@@ -4599,6 +4600,8 @@ static noinline int log_directory_changes(struct btrfs_trans_handle *trans,
 	if (ret)
 		return ret;
 
+	ctx->start_dir_index_offset = inode->last_dir_index_offset;
+
 	min_key = BTRFS_DIR_START_INDEX;
 	max_key = 0;
 
@@ -6790,6 +6793,60 @@ out:
 	return ret;
 }
 
+static int delete_logged_dir_index_range(struct btrfs_trans_handle *trans,
+					 struct btrfs_inode *inode,
+					 struct btrfs_path *path,
+					 u64 first_index, u64 last_index)
+{
+	struct btrfs_root *log = inode->root->log_root;
+	struct btrfs_key key;
+	int ret;
+
+	key.objectid = btrfs_ino(inode);
+	key.type = BTRFS_DIR_INDEX_KEY;
+	key.offset = last_index;
+
+	while (true) {
+		struct btrfs_key found_key;
+		int start_slot;
+
+		ret = btrfs_search_slot(trans, log, &key, path, -1, 1);
+		if (ret < 0)
+			break;
+		if (ret > 0) {
+			ret = 0;
+			if (path->slots[0] == 0)
+				break;
+			path->slots[0]--;
+		}
+
+		btrfs_item_key_to_cpu(path->nodes[0], &found_key, path->slots[0]);
+		if (found_key.objectid != key.objectid ||
+		    found_key.type != key.type ||
+		    found_key.offset < first_index)
+			break;
+
+		found_key.offset = first_index;
+		ret = btrfs_bin_search(path->nodes[0], 0, &found_key, &start_slot);
+		if (ret < 0)
+			break;
+
+		ret = btrfs_del_items(trans, log, path, start_slot,
+				      path->slots[0] - start_slot + 1);
+		/*
+		 * If the first key we deleted is not at slot 0, there are no
+		 * more keys in the range, otherwise the previous leaf may still
+		 * have some.
+		 */
+		if (ret || start_slot != 0)
+			break;
+		btrfs_release_path(path);
+	}
+	btrfs_release_path(path);
+
+	return ret;
+}
+
 static int log_delayed_deletions_full(struct btrfs_trans_handle *trans,
 				      struct btrfs_inode *inode,
 				      struct btrfs_path *path,
@@ -6797,6 +6854,8 @@ static int log_delayed_deletions_full(struct btrfs_trans_handle *trans,
 				      struct btrfs_log_ctx *ctx)
 {
 	const u64 ino = btrfs_ino(inode);
+	const u64 logged_start = ctx->start_dir_index_offset;
+	const u64 logged_end = inode->last_dir_index_offset;
 	const struct btrfs_delayed_item *curr;
 
 	curr = list_first_entry(delayed_del_list, struct btrfs_delayed_item,
@@ -6826,6 +6885,23 @@ static int log_delayed_deletions_full(struct btrfs_trans_handle *trans,
 		       "last_dir_index=%llu first_dir_index=%llu",
 		       last_dir_index, first_dir_index);
 
+		/*
+		 * log_dir_items() may have copied the index key of an entry
+		 * added and removed in this transaction, if its insertion was
+		 * flushed and its deletion wasn't. Replay would add it back.
+		 * The directory was not logged before in this transaction, so
+		 * all its logged index keys are in (logged_start, logged_end].
+		 */
+		if (logged_end > logged_start &&
+		    last_dir_index > logged_start &&
+		    first_dir_index <= logged_end) {
+			ret = delete_logged_dir_index_range(trans, inode, path,
+							    first_dir_index,
+							    last_dir_index);
+			if (ret)
+				return ret;
+		}
+
 		ret = insert_dir_log_key(trans, inode->root->log_root, path,
 					 ino, first_dir_index, last_dir_index);
 		if (ret)
diff --git a/fs/btrfs/tree-log.h b/fs/btrfs/tree-log.h
index 81ab5eeeb974..a29af6901452 100644
--- a/fs/btrfs/tree-log.h
+++ b/fs/btrfs/tree-log.h
@@ -43,6 +43,11 @@ struct btrfs_log_ctx {
 	bool logging_new_delayed_dentries;
 	/* Indicate if the inode being logged was logged before. */
 	bool logged_before;
+	/*
+	 * last_dir_index_offset of the directory being logged, before
+	 * log_directory_changes() logs any of its dir index keys.
+	 */
+	u64 start_dir_index_offset;
 	struct btrfs_inode *inode;
 	struct list_head list;
 	/* Only used for fast fsyncs. */
-- 
2.56.1

