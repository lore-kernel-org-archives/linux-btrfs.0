Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798845528;
	b=qaE0oQKcIf+cf7clgp5h/hzmd/Q90Sip9ECEea6hT1FiiK5BqYzh41f/6l+HEmXHQlFI
	 LzsMeo36MfCvgYpeJ/1H5X4ezsACq8IhgTkUgd0JC5zp3mOD3ooN9WlYoGSIvZQAMo6iW
	 6zPPfgwWXNd4fMInDLGQ67KM6TLvSqt8ZOw7tAK1r8UBQJBoHI6jSBZ5AYr6P4Zm53zXO
	 zFxPPqz32l4wgjb7JQV59DPDGqNclVp87Ibg4f8fqcgzi621jC3mftYaMkyGT0xfYXWUF
	 tPG7ElovrqtM4jXXtX4m9KrENL86hjkTWMfIE6A8lCAhXRC28PmNKGeS/KTx+pViHzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845528;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=xjSMURUypOWqKzW5sSy0TKkS2uV7xpWp5f4fOFC0tuM=;
	b=1B44bzZJwtDnD/CgMS+e5wjzXrhkS4+EV+t3UxSyAmlX6Mje/cnzOndXNzFNJU7nJJVm
	 lQxO/+cA4c1AAHNJXhsfURb1fW8sZ8FXObgw/32sPBWbUsDH9i8G7jvM7FdkT0zQL+NAn
	 7J1kd1rBpHc8VGw4v9hRuQx0iI1HVyU3S7KWyx28Ox8dp8l7FbWZIN2QMXc+q3Sx3hjVv
	 qfkcI8OpzpRM/DYrHG8vCKYL5+NDxZjurcbk5mGRHdRPsx6dYFfH7AdYBnfA1nvGp9CY2
	 gN3anoo6kkLPuWbhiOtLroFRQvOkxUNCZe0qcvRZuJpr/ivye+iOiUv2dVYpTg23ChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=anu27N4p;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ETZFaq4K;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A737606A31F;
	Fri,  1 Jan 2027 23:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A737606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=anu27N4p;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ETZFaq4K
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E48602251C;
	Fri,  1 Jan 2027 23:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798845519; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xjSMURUypOWqKzW5sSy0TKkS2uV7xpWp5f4fOFC0tuM=;
	b=anu27N4pxuhXvuV3UqbPEASiXd+o3gUt3O4UoWw15XW+9AGmCMaFwUS4DAmyUHAj7zUEm7
	vmQ9LQ56vu6kWsYu/1uZnRfv1lqKcp1jwvtgV7FXGE+Iz5x2Uw1xivQrtchHYfF+nDJcG1
	O1NHa6gqaz3IJ2nUe4KD49aTR9LV0iM=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=ETZFaq4K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798845518; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=xjSMURUypOWqKzW5sSy0TKkS2uV7xpWp5f4fOFC0tuM=;
	b=ETZFaq4KD/zkd799Jx2S0zVfeZm8XJVHrgC9jmg+M6lxl8yB9eZ500AuFlWnx3w0y6sEDi
	kfUsbu43NdwuZ08p+VvtFNKKVVqp3PuAj2JVU7t0sWN+D81Ve4KHwdF0ARoq0eoiBLLxiZ
	n3/4xyubtdmRpLL4QANrXgMd85K/XM0=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 45DED13419;
	Fri,  1 Jan 2027 23:18:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 7RxYJEw0OGthRgAAD6G6ig
	(envelope-from <wqu@suse.com>); Fri, 01 Jan 2027 23:18:36 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH] btrfs: skip new block groups during free space tree rebuild
Date: Sat,  2 Jan 2027 09:48:14 +1030
Message-ID: <9111c3f72d6d917456af498fbce61fa983d077a0.1798845487.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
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
X-Rspamd-Queue-Id: E48602251C
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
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
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_NONE(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,sashiko.dev:url,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_TWO(0.00)[2];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

It is possible to create a new block group during free space tree
rebuild.
And during rebuilding we already have FREE_SPACE_TREE compat_ro flag
set, new block groups will have NEEDS_FREE_SPACE flag set.

Then inside populate_free_space_tree(), we will try to insert the same
free space info twice, causing -EEXIST and finally abort the rebuild
and mount:

  btrfs_rebuild_free_space_tree
  |- populate_free_space_tree (bg=A)
  |  |- __btrfs_add_to_free_space_tree
  |     \- btrfs_alloc_tree_block
  |        \- btrfs_chunk_alloc
  |           \- btrfs_make_block_group
  |              A new bg B is created, with NEEDS_FREE_SPACE flag set.
  |
  \- populate_free_space_tree (bg=B)
     |- add_new_free_space_info()
     |  The free space info item inserted.
     |
     \- __btrfs_add_to_free_space_tree()
        \- __add_block_group_free_space()
           \- add_new_free_space_info()
	      The same free info item inserted again, returning -EEXIST

Fix the possible -EEXIST path by skipping such block group during
rebuild. When rebuild is finished, either delayed refs or
btrfs_create_pending_block_groups() will add the correct free space info
and items.

The flags are checked under block_group->free_space_lock, because
__add_block_group_free_space() can run in parallel from another
transaction handle, e.g. the async metadata reclaim worker finishing a
chunk allocation, and it clears NEEDS_FREE_SPACE before setting
FREE_SPACE_ADDED under that lock.

Fixes: 1d6a4fc85717 ("btrfs: make clear_cache mount option to rebuild FST without disabling it")
CC: stable@vger.kernel.org # 6.4+
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
This is mostly to address the complaint from Sashiko on the revert of
commit 882af9f13e83 ("btrfs: handle free space tree rebuild in multiple
transactions"), where the complaint is in fact an pre-existing bug:
https://sashiko.dev/#/patchset/20261225081547.329734-1-caberliner%40gmail.com

There is still a smaller window at the beginning of the rebuild, inside
clear_free_space_tree():

- The async reclaim worker adds the free space items for a new bg B
  after the deletion loop has emptied the tree.
- The FREE_SPACE_ADDED reset loop then clears the flag of B.
- populate_free_space_tree() sees neither flag and hits -EEXIST.

This comes from the FREE_SPACE_ADDED design of commit 1e6ed33cabba
("btrfs: fix failure to rebuild free space tree using multiple
transactions"). Swapping the two loops would be worse, as B could end
up with no free space items at all. The current behavior only aborts
the transaction and fails the mount, without writing a corrupted tree.

Closing that window needs per-bg deletion and repopulation under
free_space_lock, which is too large for a stable fix.
---
 fs/btrfs/free-space-tree.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/fs/btrfs/free-space-tree.c b/fs/btrfs/free-space-tree.c
index 1b5e3d5e8fef..47a304f46ae7 100644
--- a/fs/btrfs/free-space-tree.c
+++ b/fs/btrfs/free-space-tree.c
@@ -1079,20 +1079,34 @@ static int populate_free_space_tree(struct btrfs_trans_handle *trans,
 
 	path->reada = READA_FORWARD;
 
+	mutex_lock(&block_group->free_space_lock);
+
+	/*
+	 * Block groups created during a rebuild are added to the free space
+	 * tree by __add_block_group_free_space(), which can run in parallel
+	 * from another transaction handle. Both flags must be checked under
+	 * free_space_lock, as that function clears NEEDS_FREE_SPACE before
+	 * setting FREE_SPACE_ADDED.
+	 */
+	if (test_bit(BLOCK_GROUP_FLAG_NEEDS_FREE_SPACE, &block_group->runtime_flags) ||
+	    test_bit(BLOCK_GROUP_FLAG_FREE_SPACE_ADDED, &block_group->runtime_flags)) {
+		ret = 0;
+		goto out_locked;
+	}
+
 	ret = add_new_free_space_info(trans, block_group, path2);
 	if (ret)
-		return ret;
+		goto out_locked;
 
 	extent_root = btrfs_extent_root(trans->fs_info, block_group->start);
 	if (unlikely(!extent_root)) {
 		btrfs_err(trans->fs_info,
 			  "missing extent root for block group at offset %llu",
 			  block_group->start);
-		return -EUCLEAN;
+		ret = -EUCLEAN;
+		goto out_locked;
 	}
 
-	mutex_lock(&block_group->free_space_lock);
-
 	/*
 	 * Iterate through all of the extent and metadata items in this block
 	 * group, adding the free space between them and the free space at the
@@ -1363,17 +1377,12 @@ int btrfs_rebuild_free_space_tree(struct btrfs_fs_info *fs_info)
 		block_group = rb_entry(node, struct btrfs_block_group,
 				       cache_node);
 
-		if (test_bit(BLOCK_GROUP_FLAG_FREE_SPACE_ADDED,
-			     &block_group->runtime_flags))
-			goto next;
-
 		ret = populate_free_space_tree(trans, block_group);
 		if (unlikely(ret)) {
 			btrfs_abort_transaction(trans, ret);
 			btrfs_end_transaction(trans);
 			goto out_clear;
 		}
-next:
 		if (btrfs_should_end_transaction(trans)) {
 			btrfs_end_transaction(trans);
 			trans = btrfs_start_transaction(free_space_root, 1);
-- 
2.98.0

