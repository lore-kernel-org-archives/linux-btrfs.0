Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548779;
	b=mHWA95cbZ8iAIEM/2vNs3QwmGnm3R4T3fhoGENppnRrX7s4hxHGyF2JTYSEj4fy+0DW+
	 3WGc7BU6G1NvN1u/qBZb1f3gmClrbCL6xrsgA8CMMujbt0Cr05iRW34ZNqZewqWHTbgDg
	 7rC4rINgPKurcX/S0pxkfCvCQg+wxPAd5e0AVv9XnrGyvdKx8xt6MZobnfAEG9kjYcgrW
	 s+2vzqaSNF9gDczyCDSU0kFfF8ab4+p+Q3iWj86M6LtH4X0m08dgO2fJRa3kaaUYRPOT8
	 x6F4LAyOGaZEyOnHo6KC5PQTh4Q+rCnlEwIDjb7OEJ6dGWWDwIv2WKoEtk6++1q87yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548779;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=8H6/6W2bjZrc77H2vo8o+QXyaYwSs7gKe8A1UVNoZzk=;
	b=HN1LgNV3QG0CUFiSQMMwW5fZEnASREfyQ0Dt2naQx52+iWP+ZXpZvvVnlw+gc7fPafoL
	 VI0c4jHMxUI16Zg7HtwAmQagfCyH4mYRV9C9DvTF8vqPPFzW2FyKqUdpgfbG9C+jOLG/a
	 BrHePRaU93jw8dgMwWeGvJ0Mer25nC+qqXYLMMVMqY2CrfTuqxLT5e9lFpNQqJ+kM0rY2
	 vica5qmy7nmohqQMvoGZC+cNGDmc0q30oH0Epwc2tD9jx1CXKtS6u5Qt6Qd+NLuT2KkfD
	 cWcyHVem/fCI100qBGUJrYQAQwNrz90JOowo7dEI9JMOVab7EvD9RisvR3hofGTivSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NAvhnfXd;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NAvhnfXd;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96F6606A32C
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96F6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NAvhnfXd;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NAvhnfXd
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D0DA61F863
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797548776; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8H6/6W2bjZrc77H2vo8o+QXyaYwSs7gKe8A1UVNoZzk=;
	b=NAvhnfXdzn2JxSnBu0Owt9YjDMxvFej6MtytjAfSojoFDXtEIbWW9QVZAXIhc86hmNRcsW
	6ttQ+Hv8DK9JpQ5tk00ToxibFoMDtzyyl2JlbYROipU5qobKIAJt0L4SIcYpcwazeM0DHJ
	/AuURgQVvj+fxMwHxwcBTv0Xpy/p0Go=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=NAvhnfXd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797548776; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8H6/6W2bjZrc77H2vo8o+QXyaYwSs7gKe8A1UVNoZzk=;
	b=NAvhnfXdzn2JxSnBu0Owt9YjDMxvFej6MtytjAfSojoFDXtEIbWW9QVZAXIhc86hmNRcsW
	6ttQ+Hv8DK9JpQ5tk00ToxibFoMDtzyyl2JlbYROipU5qobKIAJt0L4SIcYpcwazeM0DHJ
	/AuURgQVvj+fxMwHxwcBTv0Xpy/p0Go=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CFFDF1348F
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Ow2iIOVqJGtHEwAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:15 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 1/2] btrfs-progs: check: add detect and repair for special files
Date: Fri, 18 Dec 2026 09:35:54 +1030
Message-ID: <dde5de8621ad8d33083f8c00f111bc3761fa4a63.1797548657.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797548657.git.wqu@suse.com>
References: <cover.1797548657.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: D0DA61F863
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
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

For special files (char/block/fifo/socket), their size and nbytes should
all be zero.

Detect and repair those special files whose nbytes/size is not zero.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 check/common.h      |  6 ++++++
 check/main.c        |  9 ++++++++-
 check/mode-lowmem.c | 26 ++++++++++++++++++++++++--
 3 files changed, 38 insertions(+), 3 deletions(-)

diff --git a/check/common.h b/check/common.h
index d1c8e8de4af9..a5f9e8d2f973 100644
--- a/check/common.h
+++ b/check/common.h
@@ -20,6 +20,7 @@
 #ifndef __BTRFS_CHECK_COMMON_H__
 #define __BTRFS_CHECK_COMMON_H__
 
+#include <sys/stat.h>
 #include "kerncompat.h"
 #include "kernel-lib/list.h"
 #include "kernel-shared/ctree.h"
@@ -119,6 +120,11 @@ struct device_extent_tree {
 	struct list_head no_device_orphans;
 };
 
+static inline bool is_special_file(u32 mode)
+{
+	return S_ISCHR(mode) || S_ISBLK(mode) || S_ISFIFO(mode) || S_ISSOCK(mode);
+}
+
 static inline unsigned long btrfs_chunk_record_size(int num_stripes)
 {
 	return sizeof(struct chunk_record) +
diff --git a/check/main.c b/check/main.c
index 86369b1e5d20..a7aae5dc5f95 100644
--- a/check/main.c
+++ b/check/main.c
@@ -948,6 +948,8 @@ static bool process_inode_item(struct extent_buffer *eb,
 	if (rec->nlink == 0)
 		rec->errors |= I_ERR_NO_ORPHAN_ITEM;
 	flags = btrfs_inode_flags(eb, item);
+	if (is_special_file(rec->imode) && (rec->isize != 0 || rec->nbytes != 0))
+		rec->errors |= I_ERR_FILE_NBYTES_WRONG;
 	if (S_ISLNK(rec->imode) &&
 	    flags & (BTRFS_INODE_IMMUTABLE | BTRFS_INODE_APPEND))
 		rec->errors |= I_ERR_ODD_INODE_FLAGS;
@@ -2214,7 +2216,12 @@ static int repair_inode_nbytes(struct btrfs_trans_handle *trans,
 	/* Since ret == 0, no need to check anything */
 	ei = btrfs_item_ptr(path->nodes[0], path->slots[0],
 			    struct btrfs_inode_item);
-	btrfs_set_inode_nbytes(path->nodes[0], ei, rec->found_size);
+	if (is_special_file(btrfs_inode_mode(path->nodes[0], ei))) {
+		btrfs_set_inode_nbytes(path->nodes[0], ei, 0);
+		btrfs_set_inode_size(path->nodes[0], ei, 0);
+	} else {
+		btrfs_set_inode_nbytes(path->nodes[0], ei, rec->found_size);
+	}
 	btrfs_mark_buffer_dirty(path->nodes[0]);
 	rec->errors &= ~I_ERR_FILE_NBYTES_WRONG;
 	printf("reset nbytes for ino %llu root %llu\n",
diff --git a/check/mode-lowmem.c b/check/mode-lowmem.c
index a05f78fd75f7..3aab292f2607 100644
--- a/check/mode-lowmem.c
+++ b/check/mode-lowmem.c
@@ -39,6 +39,7 @@
 #include "common/utils.h"
 #include "common/device-utils.h"
 #include "check/repair.h"
+#include "check/common.h"
 #include "check/mode-common.h"
 #include "check/mode-lowmem.h"
 
@@ -2346,7 +2347,12 @@ static int repair_inode_nbytes_lowmem(struct btrfs_root *root,
 
 	ii = btrfs_item_ptr(path->nodes[0], path->slots[0],
 			    struct btrfs_inode_item);
-	btrfs_set_inode_nbytes(path->nodes[0], ii, nbytes);
+	if (is_special_file(btrfs_inode_mode(path->nodes[0], ii))) {
+		btrfs_set_inode_size(path->nodes[0], ii, 0);
+		btrfs_set_inode_nbytes(path->nodes[0], ii, 0);
+	} else {
+		btrfs_set_inode_nbytes(path->nodes[0], ii, nbytes);
+	}
 	btrfs_mark_buffer_dirty(path->nodes[0]);
 fail:
 	btrfs_commit_transaction(trans, root);
@@ -2731,6 +2737,22 @@ static int check_inode_item(struct btrfs_root *root, struct btrfs_path *path)
 		      root->objectid, inode_id, flags);
 	}
 
+	if (is_special_file(mode) && (isize != 0 || nbytes != 0)) {
+		if (opt_check_repair) {
+			ret = repair_inode_nbytes_lowmem(root, path, inode_id, 0);
+			if (!ret) {
+				nbytes = 0;
+				isize = 0;
+			}
+		}
+		if (!opt_check_repair || ret) {
+			err |= NBYTES_ERROR;
+			error(
+"invalid inode size/nbytes, size %llu nbytes %llu expect 0 for char/blk/fifo/sock files",
+		      isize, nbytes);
+		}
+	}
+
 	while (1) {
 		btrfs_item_key_to_cpu(path->nodes[0], &last_key, path->slots[0]);
 		ret = btrfs_next_item(root, path);
@@ -2897,7 +2919,7 @@ out:
 			}
 		}
 
-		if (!nbytes && !no_holes && extent_end < isize) {
+		if (!nbytes && !no_holes && !is_special_file(mode) && extent_end < isize) {
 			if (opt_check_repair)
 				ret = punch_extent_hole(root, path, inode_id,
 						extent_end, isize - extent_end);
-- 
2.56.1

