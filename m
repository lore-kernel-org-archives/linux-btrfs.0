Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480741;
	b=xNbEwa7typML0s4OvtGRi45AQ6VlLmjFjh7PBqgXqYld7g6s5enLK5oiUJya2kjtoo/6
	 AkTlRoTooFYxejbdOiDR2vT9t7q5VCGw62ESDiJrOc0jH3+xqNN/V45IF4jupmrRs/Wue
	 D+VRyaScvCmTzA7rUOVQ25SVUWiAuv/bUA5MNkSO/Vdu0e8UgbsFZLpqWNpghr2cXO8hh
	 kobv6PeqDyi2nVFnKDs8TNfzculLYbNTBkRYh0kDuiuJv8Aw3b3EQufceZHzL8pImCGcc
	 9b7Ze/U3qtRvSuo1ZqTYtbEXMqmFgEC6LiiaOQA5ydAh481xBLVFT+CYu3hBKWZF60A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480741;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=W3U954SAlzsJksEPhtCdRHf/Jke/XL4cEYFe7t6c0D4=;
	b=XxMtQLXsUyTdxFkRlnj8WA+48Nh2NMhDhHEFD4oH0rBvKUPj9b59vWpPhMsAbUpykbD7
	 h0uj67F5UXYZCYAvbCy2fl32PtZWTmY+Obv4oY1LoBpwSt52hlDwsnf4zhMpMYvJtW2/l
	 1f8tI96VdGqWJyiN+UxYoNI3g3aymL26ugHFhd/djLB1NTYW3aPbVVEWNSTYR7PfRFCwN
	 bOj5D+F1gCWQMlh8DRjtD4dwUDWRQpMY1kupB9dzIWc8RrO5m3zpYfcqUtPT7UUmfOKkd
	 jL17rIsgvohLvClzloYuupf4ZXPalBvF7Q6urpDR3CyYWDO0hnf2IHF9kuJgdPe1Acw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=bqOIDqBG;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=bqOIDqBG;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00C1606A327
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00C1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=bqOIDqBG;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=bqOIDqBG
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 168971F7BD
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480739; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W3U954SAlzsJksEPhtCdRHf/Jke/XL4cEYFe7t6c0D4=;
	b=bqOIDqBGGmOwfP0SMvP4xhkv76a++rYI+KepfUUhLGArvsOyQxO6zKEvlu1MXvSDR1UmZO
	iUCDwwzBnpnH+07c+zWK/0BbszKnHwytellkaJev1/dy804MkBCZih5WiDKh5SzTInQCCt
	gwBFejemNTH1fXK+SxXidFmQswJMxdg=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=bqOIDqBG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480739; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W3U954SAlzsJksEPhtCdRHf/Jke/XL4cEYFe7t6c0D4=;
	b=bqOIDqBGGmOwfP0SMvP4xhkv76a++rYI+KepfUUhLGArvsOyQxO6zKEvlu1MXvSDR1UmZO
	iUCDwwzBnpnH+07c+zWK/0BbszKnHwytellkaJev1/dy804MkBCZih5WiDKh5SzTInQCCt
	gwBFejemNTH1fXK+SxXidFmQswJMxdg=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 178971348F
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:17 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HNV3Lx9hI2szJQAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:17 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 1/5] btrfs-progs: map-logical: remove the extent tree check
Date: Thu, 17 Dec 2026 14:41:53 +1030
Message-ID: <d52f9e31ec66b90a90ab3ec6f53137cbeed3b216.1797480682.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797480682.git.wqu@suse.com>
References: <cover.1797480682.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FROM_HAS_DN(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 168971F7BD
X-Spam-Flag: NO

Current btrfs-map-logical can only be executed on ranges that are
covered by an extent.

This is overly strict, as the end user may want to dump the content of a
previously freed extent to recover data.

Furthermore, such extent tree search can fail, causing unnecessary
failure during the dump.

Completely remove the extent tree search, and only check if the range is
fully covered by chunks.

There is a special note for REMAP tree feature, that btrfs_map_block()
will return -ENOENT if the range is not covered by an extent, and
btrfs-map-logical will error out.

But I believe anyone using btrfs-map-logical and REMAP feature should be
clever enough to know what they are doing, so I'd say this behavior
change should still be fine for most users.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 btrfs-map-logical.c | 147 +++++---------------------------------------
 1 file changed, 16 insertions(+), 131 deletions(-)

diff --git a/btrfs-map-logical.c b/btrfs-map-logical.c
index 35ab5aa2cb38..ec5eae7dc9ee 100644
--- a/btrfs-map-logical.c
+++ b/btrfs-map-logical.c
@@ -46,71 +46,6 @@
  * */
 static FILE *info_file;
 
-static int map_one_extent(struct btrfs_fs_info *fs_info,
-			  u64 *logical_ret, u64 *len_ret, int search_forward)
-{
-	struct btrfs_root *extent_root;
-	struct btrfs_path *path;
-	struct btrfs_key key;
-	u64 logical;
-	u64 len = 0;
-	int ret = 0;
-
-	BUG_ON(!logical_ret);
-	logical = *logical_ret;
-
-	path = btrfs_alloc_path();
-	if (!path)
-		return -ENOMEM;
-
-	key.objectid = logical;
-	key.type = 0;
-	key.offset = 0;
-
-	extent_root = btrfs_extent_root(fs_info, logical);
-	ret = btrfs_search_slot(NULL, extent_root, &key, path, 0, 0);
-	if (ret < 0)
-		goto out;
-	BUG_ON(ret == 0);
-	ret = 0;
-
-	if (path->slots[0] >= btrfs_header_nritems(path->nodes[0])) {
-		ret = btrfs_next_leaf(extent_root, path);
-		if (ret)
-			goto out;
-	}
-again:
-	btrfs_item_key_to_cpu(path->nodes[0], &key, path->slots[0]);
-	if ((search_forward && key.objectid < logical) ||
-	    (!search_forward && key.objectid > logical) ||
-	    (key.type != BTRFS_EXTENT_ITEM_KEY &&
-	     key.type != BTRFS_METADATA_ITEM_KEY)) {
-		if (!search_forward)
-			ret = btrfs_previous_extent_item(extent_root,
-							 path, 0);
-		else
-			ret = btrfs_next_extent_item(extent_root,
-						     path, 0);
-		if (ret)
-			goto out;
-		goto again;
-	}
-	logical = key.objectid;
-	if (key.type == BTRFS_METADATA_ITEM_KEY)
-		len = fs_info->nodesize;
-	else
-		len = key.offset;
-
-out:
-	btrfs_free_path(path);
-	if (!ret) {
-		*logical_ret = logical;
-		if (len_ret)
-			*len_ret = len;
-	}
-	return ret;
-}
-
 static int __print_mapping_info(struct btrfs_fs_info *fs_info, u64 logical,
 				u64 len, int mirror_num)
 {
@@ -149,14 +84,7 @@ static int __print_mapping_info(struct btrfs_fs_info *fs_info, u64 logical,
 }
 
 /*
- * Logical and len is the exact value of a extent.
- * And offset is the offset inside the extent. It's only used for case
- * where user only want to print part of the extent.
- *
- * Caller *MUST* ensure the range [logical,logical+len) are in one extent.
- * Or we can encounter the following case, causing a -ENOENT error:
- * |<-----given parameter------>|
- *		|<------ Extent A ----->|
+ * Caller *MUST* ensure the range [logical,logical+len) is in one chunk.
  */
 static int print_mapping_info(struct btrfs_fs_info *fs_info, u64 logical,
 			      u64 len)
@@ -232,9 +160,7 @@ int main(int argc, char **argv)
 	u64 logical = 0;
 	u64 bytes = 0;
 	u64 cur_logical = 0;
-	u64 cur_len = 0;
 	int out_fd = -1;
-	int found = 0;
 	int ret = 0;
 
 	while(1) {
@@ -311,75 +237,34 @@ int main(int argc, char **argv)
 
 	if (bytes == 0)
 		bytes = root->fs_info->nodesize;
+
 	cur_logical = logical;
-	cur_len = bytes;
+	while (cur_logical < logical + bytes) {
+		struct btrfs_mapping_tree *map_tree = &root->fs_info->mapping_tree;
+		struct cache_extent *ce;
+		u64 cur_len;
 
-	/* First find the nearest extent */
-	ret = map_one_extent(root->fs_info, &cur_logical, &cur_len, 0);
-	if (ret < 0) {
-		errno = -ret;
-		error("failed to find extent at [%llu,%llu): %m",
-			cur_logical, cur_logical + cur_len);
-		goto out_close_fd;
-	}
-	/*
-	 * Normally, search backward should be OK, but for special case like
-	 * given logical is quite small where no extents are before it,
-	 * we need to search forward.
-	 */
-	if (ret > 0) {
-		ret = map_one_extent(root->fs_info, &cur_logical, &cur_len, 1);
-		if (ret < 0) {
-			errno = -ret;
-			error("Failed to find extent at [%llu,%llu): %m",
-				cur_logical, cur_logical + cur_len);
-			goto out_close_fd;
-		}
-		if (ret > 0) {
-			error("failed to find any extent at [%llu,%llu)",
-				cur_logical, cur_logical + cur_len);
-			goto out_close_fd;
-		}
-	}
-
-	while (cur_logical + cur_len >= logical && cur_logical < logical +
-	       bytes) {
-		u64 real_logical;
-		u64 real_len;
-
-		found = 1;
-		ret = map_one_extent(root->fs_info, &cur_logical, &cur_len, 1);
-		if (ret < 0)
-			goto out_close_fd;
-		if (ret > 0)
-			break;
-		/* check again if there is overlap. */
-		if (cur_logical + cur_len < logical ||
-		    cur_logical >= logical + bytes)
+		ce = search_cache_extent(&map_tree->cache_tree, cur_logical);
+		if (!ce || cur_logical < ce->start) {
+			error("no chunk found for logical %llu", cur_logical);
+			ret = -EINVAL;
 			break;
+		}
+		cur_len = min(ce->start + ce->size, logical + bytes) - cur_logical;
 
-		real_logical = max(logical, cur_logical);
-		real_len = min(logical + bytes, cur_logical + cur_len) -
-			   real_logical;
-
-		ret = print_mapping_info(root->fs_info, real_logical, real_len);
+		ret = print_mapping_info(root->fs_info, cur_logical, cur_len);
 		if (ret < 0)
-			goto out_close_fd;
+			break;
 		if (output_file && out_fd != -1) {
 			ret = write_extent_content(root->fs_info, out_fd,
-					real_logical, real_len, copy);
+						   cur_logical, cur_len, copy);
 			if (ret < 0)
-				goto out_close_fd;
+				break;
 		}
 
 		cur_logical += cur_len;
 	}
 
-	if (!found) {
-		error("no extent found at range [%llu,%llu)",
-			logical, logical + bytes);
-	}
-out_close_fd:
 	if (output_file && out_fd != 1)
 		close(out_fd);
 close:
-- 
2.56.1

