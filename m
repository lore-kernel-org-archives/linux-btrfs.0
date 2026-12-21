Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843974;
	b=zmyCBNVBEEmEdOlGdvdbebgm0ddTjnZZiulYsjcSNmxoLFf9IY8zEXW8csY3eOvuW0tV
	 +8jaBkeoqs/NdGOzOLS1XvmJgMZuzqILFZG2IpMsxrNIGHnU5rd8zUjVHuL9neuURKz9O
	 RD9ztxhlOLBtEvvhXamgoagefMRcVBhKml4P9DPr6hVcuSO+5TYBcotxsAe8Mo9+yWo4T
	 clynMoSHjTLX+IeH/GK1L3R+yoiPIx/ixJN76dEyFeJsGkBhOMQ1pf7qNRVbD1eEtUHB6
	 YKdfXRxgb06n3ojadUqxpwuYmKK4MtjPQlNXILu1GU+tHSzWyt/8slou4teabYmoteg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843974;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=6cVFtoOn13bSTEglp3z+uBRsLrOLZYLoc0FGdOlLOE8=;
	b=2GxjFbBKJ3ILWp+Lhxbs+rxV41BY9jQ04NhdbrrQ54E794omilQyM2S7s2YVtOBwoZ+o
	 zmYwEYAp0HLmCIXbxwe36F8LP2JNGNJs7tjL1EHNRnso6FhBacD1VHV3f5yjU13ryLd73
	 bp6YIc7r5E8XRf6ETYdG87wY8UCAtdHlmDY/CGD93nVBtl67W3kTJPyAiWLlEyXKHCh1r
	 KchUqCIIV0+Z3TpiKfonnRpQZoSHW4Es5m4Ac/GteVzjPuoGdSCkX4rCR6J+0Wz3E0FJn
	 7eS7guz403Eyaob9zSzkWFAjWt4vOUEdby4KfgugvphfW5Qjw66sgwQ0xYyxY2OR/1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="cQn/zmRl";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="cQn/zmRl";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E871E606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 09:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E871E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cQn/zmRl;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cQn/zmRl
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id BE2C322CEB
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 09:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797843966; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=6cVFtoOn13bSTEglp3z+uBRsLrOLZYLoc0FGdOlLOE8=;
	b=cQn/zmRl7EkjK5lFw1fejwFpspoq38ScEKXgcLBqBOtnSYBflW2s4b/KK7d6cSJUEClTzd
	fyee8DFjCxoAgVwu3+XafK+zZI6QxGBzdB9crEJKnVDH+sT6U5hE48Q74IHskDo4VZYtgI
	dfzuu2/FNCiQ3Bt8EowFkHbXeVSan8U=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797843966; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=6cVFtoOn13bSTEglp3z+uBRsLrOLZYLoc0FGdOlLOE8=;
	b=cQn/zmRl7EkjK5lFw1fejwFpspoq38ScEKXgcLBqBOtnSYBflW2s4b/KK7d6cSJUEClTzd
	fyee8DFjCxoAgVwu3+XafK+zZI6QxGBzdB9crEJKnVDH+sT6U5hE48Q74IHskDo4VZYtgI
	dfzuu2/FNCiQ3Bt8EowFkHbXeVSan8U=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B4BAD134B1
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 09:06:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id dEoNBfrrKGuxYwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 09:06:02 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: tree-checker: add size check for btrfs_dev_replace_item
Date: Mon, 21 Dec 2026 19:35:44 +1030
Message-ID: <343e25636aa8bef759ff1d82adb996a77bec7a8e.1797843899.git.wqu@suse.com>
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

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

  For future expansion, one should introduce a dedicated incompatible bit.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
Changelog:
v2:
- Remove the dead check for smaller replace item in
  btrfs_run_dev_replace()
  Since we have no history of smaller dev replace item, and all replace
  item size is already checked by tree-checker, we should never need to
  delete the old item.

  Replace the whole block with a simple ASSERT().

- Update the commit message about the compatibility change in the future
  It will require an incompatible flag instead of compatible one.
---
 fs/btrfs/dev-replace.c          | 35 +++++----------------------------
 fs/btrfs/tree-checker.c         | 24 ++++++++++++++++++++++
 include/uapi/linux/btrfs_tree.h |  6 ++++--
 3 files changed, 33 insertions(+), 32 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index d666862f3623..a7aad9fea42f 100644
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
@@ -369,7 +363,7 @@ int btrfs_run_dev_replace(struct btrfs_trans_handle *trans)
 	if (!path)
 		return -ENOMEM;
 
-	ret = btrfs_search_slot(trans, dev_root, &key, path, -1, 1);
+	ret = btrfs_search_slot(trans, dev_root, &key, path, 0, 1);
 	if (ret < 0) {
 		btrfs_warn(fs_info,
 			   "error %d while searching for dev_replace item!",
@@ -377,28 +371,9 @@ int btrfs_run_dev_replace(struct btrfs_trans_handle *trans)
 		return ret;
 	}
 
-	if (ret == 0 &&
-	    btrfs_item_size(path->nodes[0], path->slots[0]) < sizeof(*ptr)) {
-		/*
-		 * need to delete old one and insert a new one.
-		 * Since no attempt is made to recover any old state, if the
-		 * dev_replace state is 'running', the data on the target
-		 * drive is lost.
-		 * It would be possible to recover the state: just make sure
-		 * that the beginning of the item is never changed and always
-		 * contains all the essential information. Then read this
-		 * minimal set of information and use it as a base for the
-		 * new state.
-		 */
-		ret = btrfs_del_item(trans, dev_root, path);
-		if (ret != 0) {
-			btrfs_warn(fs_info,
-				   "delete too small dev_replace item failed %d!",
-				   ret);
-			return ret;
-		}
-		ret = 1;
-	}
+	if (ret == 0)
+		ASSERT(btrfs_item_size(path->nodes[0], path->slots[0]) ==
+		       sizeof(*ptr));
 
 	if (ret == 1) {
 		/* need to insert a new item */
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

