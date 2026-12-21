Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842588;
	b=JK7n2aUfMdlOMLDtTvatBnr4xXfGXLfO6JsH0ZIWg8YTKgEmcEUH1Rw+7VZ7wJtdIi4N
	 Sp+so10h4RvvNSvnbnPQuk4b4/ApGzumbHEqLpNuekFovtRFK8KvXMCKaoAZm9LgR3/Ii
	 3AEU7PNQ647+LpClWN45FzGbPPcJvv9rTbm4TX49ZTJlOC8sn3TO5BzQrt0969p7xWige
	 Txq/6jI89i1UAn1lnpcGsRfwkid6tSbBpExdwqbDtVbPq0GqY/tnaGKXkt4OzOZbR43Bc
	 I3qpakEnHM7FEUcjRYDtx/VKqk7YhrCNBcV5ngZWlG/I1RePf43WNH6N7+BOxC5da7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842588;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=3yK6iRg5ynt0pAx6ansCdBSLuy1xMx+F7NfNiW53lX4=;
	b=rOhNSdEYpujTTRQZx2rc9tSKc4p/CC0v0YEyy+Ov4UNvdBgLxqP1pSP0CssgcmKb9STo
	 lc2MHO0uy1oaQtkbhK2wmU8wAryZtUEJNZ376fl9/AEj04CrbCGki95FTQRJCbRw7jOz0
	 NJfSioZ28qQb4Qyh5l09wN7re3NRRDmFMQ7mn5mWFDgw3y2/uQHlmE4ZxVhPl+QgFAT6i
	 TEUHgkmyLzQ8zXu30iz0LmvIXCtr8fuHtC/du3twRj8MlhadxJPN2ADmB1DUu5xIy+Tvb
	 cnjeizhPckofix+ChGSqVbU4qvRKqpV8qdE2R3U881bbTIZWo0OXusuqPxwYvNX6Y4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="u/Nk0sDi";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="u/Nk0sDi";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1AE606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 08:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=u/Nk0sDi;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=u/Nk0sDi
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5AD91203A7
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 08:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797842586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3yK6iRg5ynt0pAx6ansCdBSLuy1xMx+F7NfNiW53lX4=;
	b=u/Nk0sDitSV912OJSDMvV2bdxI46BVN00mzmQ1ZKeInnWUAqtoS/4MCQM4bli7ZgRCKdMW
	38iKPdrDytwKVnSbJSl/gK2kB4my8zAv+4kYh4Exl/QGWhte7zhDfPWYydqo2nWujqI9u/
	eZqa5gPuRZGzTahLCNVwT0RY8QPWaDY=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b="u/Nk0sDi"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797842586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3yK6iRg5ynt0pAx6ansCdBSLuy1xMx+F7NfNiW53lX4=;
	b=u/Nk0sDitSV912OJSDMvV2bdxI46BVN00mzmQ1ZKeInnWUAqtoS/4MCQM4bli7ZgRCKdMW
	38iKPdrDytwKVnSbJSl/gK2kB4my8zAv+4kYh4Exl/QGWhte7zhDfPWYydqo2nWujqI9u/
	eZqa5gPuRZGzTahLCNVwT0RY8QPWaDY=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 53092134B1
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 08:43:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Y9tuKJjmKGuMTQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 08:43:05 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: tree-checker: add size check for btrfs_dev_replace_item
Date: Mon, 21 Dec 2026 19:12:42 +1030
Message-ID: <3e6998e92ff8274d8ae594d01580683001c0ed61.1797842549.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 5AD91203A7
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,suse.com:dkim];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_TWO(0.00)[2];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

Since the introduction of the structure in commit a2bff64025d7 ("Btrfs:
introduce a btrfs_dev_replace_item type"), its size has never changed,
despite a comment mentioning it can be expanded.

Add new checks to dev replace items:

- Key objectid/offset check
  Both should be zero.

- Item size check
  The structure size has never changed. So the item size should always
  be a fixed value.

  This will also replace two existing runtime checks, so runtime callers
  can just use ASSERT() to compare the size.

  For future expansion, one should introduce a dedicated compatible bit.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/dev-replace.c          | 13 ++++---------
 fs/btrfs/tree-checker.c         | 24 ++++++++++++++++++++++++
 include/uapi/linux/btrfs_tree.h |  6 ++++--
 3 files changed, 32 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index d666862f3623..002bbb2a3302 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -94,7 +94,6 @@ int btrfs_init_dev_replace(struct btrfs_fs_info *fs_info)
 	key.offset = 0;
 	ret = btrfs_search_slot(NULL, dev_root, &key, path, 0, 0);
 	if (ret) {
-no_valid_dev_replace_entry_found:
 		/*
 		 * We don't have a replace item or it's corrupted.  If there is
 		 * a replace target, fail the mount.
@@ -127,12 +126,7 @@ int btrfs_init_dev_replace(struct btrfs_fs_info *fs_info)
 	item_size = btrfs_item_size(eb, slot);
 	ptr = btrfs_item_ptr(eb, slot, struct btrfs_dev_replace_item);
 
-	if (item_size != sizeof(struct btrfs_dev_replace_item)) {
-		btrfs_warn(fs_info,
-			"dev_replace entry found has unexpected size, ignore entry");
-		goto no_valid_dev_replace_entry_found;
-	}
-
+	ASSERT(item_size == sizeof(struct btrfs_dev_replace_item));
 	src_devid = btrfs_dev_replace_src_devid(eb, ptr);
 	dev_replace->cont_reading_from_srcdev_mode =
 		btrfs_dev_replace_cont_reading_from_srcdev_mode(eb, ptr);
@@ -377,8 +371,9 @@ int btrfs_run_dev_replace(struct btrfs_trans_handle *trans)
 		return ret;
 	}
 
-	if (ret == 0 &&
-	    btrfs_item_size(path->nodes[0], path->slots[0]) < sizeof(*ptr)) {
+	if (ret == 0) {
+		ASSERT(btrfs_item_size(path->nodes[0], path->slots[0]) ==
+		       sizeof(*ptr));
 		/*
 		 * need to delete old one and insert a new one.
 		 * Since no attempt is made to recover any old state, if the
diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 6ad9fbe7bfdd..07f51cd2f300 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -2524,6 +2524,27 @@ static int check_free_space_bitmap(struct extent_buffer *leaf,
 	return 0;
 }
 
+static int check_replace_item(struct extent_buffer *leaf,
+			      struct btrfs_key *key, int slot)
+{
+	struct btrfs_dev_replace_item *ri;
+
+	if (unlikely(key->objectid != 0 || key->offset != 0)) {
+		generic_err(leaf, slot,
+	"invalid key objectid/offset, has objectid %llu offset %llu expect 0/0",
+			    key->objectid, key->offset);
+		return -EUCLEAN;
+	}
+
+	if (unlikely(btrfs_item_size(leaf, slot) != sizeof(*ri))) {
+		generic_err(leaf, slot,
+		"invalid item size for dev replace item, has %u expect %zu",
+			    btrfs_item_size(leaf, slot), sizeof(*ri));
+		return -EUCLEAN;
+	}
+	return 0;
+}
+
 /*
  * Common point to switch the item-specific validation.
  */
@@ -2612,6 +2633,9 @@ static enum btrfs_tree_block_status check_leaf_item(struct extent_buffer *leaf,
 	case BTRFS_REMAP_BACKREF_KEY:
 		ret = check_remap_key(leaf, key, slot);
 		break;
+	case BTRFS_DEV_REPLACE_KEY:
+		ret = check_replace_item(leaf, key, slot);
+		break;
 	}
 
 	if (unlikely(ret))
diff --git a/include/uapi/linux/btrfs_tree.h b/include/uapi/linux/btrfs_tree.h
index 47ee52859b45..28229a19ee24 100644
--- a/include/uapi/linux/btrfs_tree.h
+++ b/include/uapi/linux/btrfs_tree.h
@@ -1144,8 +1144,10 @@ struct btrfs_dev_stats_item {
 
 struct btrfs_dev_replace_item {
 	/*
-	 * grow this item struct at the end for future enhancements and keep
-	 * the existing values unchanged
+	 * Grow this item struct at the end for future enhancements and keep
+	 * the existing values unchanged.
+	 * A new flag is required to expand the structure, otherwise larger
+	 * item will be rejected by tree-checker.
 	 */
 	__le64 src_devid;
 	__le64 cursor_left;
-- 
2.56.1

