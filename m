Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307960;
	b=on7d57iV3qXPf8f1D1b6H1e/XUQg6mZ+pxm59m3AR8s4+zJEeaZuP4Z38v2tvASM2cop
	 /Pb83m2b7r/vgrIrDAVHa+LIn82xzr2HB/sQSFzGUdzObklp9o7JZ5d9ePl2KvxvGRjM7
	 t2kXvK5CgEa/9t9aBW+cGd8beEfF3Tkfz6HoAx3U8bInj3sNmd72ZFSekfnvzVjfBOpoI
	 ZP1CUuCS1Z08M3uy4suhEtvS1IopZhaoyIEC8+3DmHkxnv9NV7GyAt1L5z8K+XR2+3ap/
	 VNN0ykMgz/8h22B/pFA8L55GRnglqjwt3e8uUnNIr+ba1t4fHL17liTj8OKosO3bhJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307960;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=Pe1qXozDXwB6ddYhdIqW4ne35GQrw5lTC15kehTCurQ=;
	b=BPgT6Ajh3CYy+TDPhRV5YZzgEesYxg5liiG9MgM5LrmaGNDQjWE8ogEvDjlyT9IFNa0N
	 q3T5jc6zpg+rQTxZuKpEN9BhUHpkXaqHrNVfEZ2oJ2qRUzjXbsOlUqrkcttDOUYxJg0SX
	 uRoNbFQRFkYLc0WULq9C6P6bJ0BNcDP+0fA/ymWHpSwzeMthOpmRAa/O1smv54TmLBnYR
	 E2Ois/ujq1aWctq9tqQJT2dZpZwxgZoweD/NxipJUEOeZfBy0jMkOSuRzZNhtzBGCllzS
	 xNrd53Ag7bsd9zvCHxPlMLTlTYtFanc+EYMQCClDuIL79NK9jX3eelo5tdekVq2lpuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=a3H3kSej;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=a3H3kSej;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D199606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D199606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=a3H3kSej;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=a3H3kSej
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 256572262F
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797307952; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Pe1qXozDXwB6ddYhdIqW4ne35GQrw5lTC15kehTCurQ=;
	b=a3H3kSejvItlzJKcMP+OtfWDCbI0Uthw2qaPe2ijHr8U3hD64mNe5qP2y/dpGEQ8ZLApkK
	xbFAdshBVBrousMWF+uwEsoAaS6Qe2Cv4mxG64Ba4Ml5yuKepxNABB9137Gg+blY2jNjcm
	WYWYsd9A71nouOxy3VuRk92ExcPTMBE=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797307952; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Pe1qXozDXwB6ddYhdIqW4ne35GQrw5lTC15kehTCurQ=;
	b=a3H3kSejvItlzJKcMP+OtfWDCbI0Uthw2qaPe2ijHr8U3hD64mNe5qP2y/dpGEQ8ZLApkK
	xbFAdshBVBrousMWF+uwEsoAaS6Qe2Cv4mxG64Ba4Ml5yuKepxNABB9137Gg+blY2jNjcm
	WYWYsd9A71nouOxy3VuRk92ExcPTMBE=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E7EF51344F
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6AFBASu+IGvscQAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:30 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 2/3] btrfs: fix double free of reserved extent when prealloc replace fails midway
Date: Tue, 15 Dec 2026 14:42:07 +1030
Message-ID: <360d51b444778c9e7aed18d97cb91d2dcb98b7d2.1797307802.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797307802.git.wqu@suse.com>
References: <cover.1797307802.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email,sashiko.dev:url];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

[BUG]
btrfs_replace_file_extents() can split the replacement across several
transactions, when btrfs_drop_extents() runs out of the temporary block
reserve for a fragmented range.

If anything fails after the first transaction already inserted the new
prealloc extent, the callers free the reserved extent and the qgroup data
reservation that now belong to a delayed ref:

  btrfs_prealloc_file_range()
  |-btrfs_reserve_extent()
  |-insert_prealloc_file_extent()
  | |-btrfs_qgroup_release_data()
  | |-btrfs_replace_file_extents()
  | | |-btrfs_drop_extents()
  | | | Failfast rsv exhausted, returns -ENOSPC.
  | | | The operation will still continue, falling back to do the file
  | | | extent replacing in different transactions.
  | | |
  | | |-btrfs_insert_replace_extent()
  | | | \-btrfs_alloc_reserved_file_extent()
  | | |   The extent and qgroup_reserved now belong to a delayed ref.
  | | |
  | | |-btrfs_end_transaction()
  | | \-btrfs_start_transaction()
  | |   Failed, e.g. -ENOSPC, the first insertion is still live.
  | |
  | \-btrfs_qgroup_free_refroot()
  |   Frees qgroup_released, which is already belonging to the delayed
  |   ref.
  |
  \-btrfs_free_reserved_extent()
    Adds the live extent back to the free space cache and decrements
    bytes_reserved again.

[CAUSE]
btrfs_replace_file_extents() reports the error, but the callers have no way
to know whether the extent was already handed over to a delayed ref.
extent_info::insertions tracks this, but insert_prealloc_file_extent()
ignores it.

Furthermore btrfs_insert_replace_extent() increases insertions even if
btrfs_alloc_reserved_file_extent() failed, in which case the delayed ref
head was not added and nothing was handed over.

[FIX]
- Only increase extent_info::insertions when the insertion succeeded.

- Make insert_prealloc_file_extent() skip freeing the qgroup reservation if
  insertions is not zero, and report it to the caller through a new
  @extent_consumed parameter.

- Make btrfs_prealloc_file_range() skip btrfs_free_reserved_extent() if the
  extent is consumed.

Fixes: 8fccebfa534c ("btrfs: fix metadata reservation for fallocate that leads to transaction aborts")
Link: https://sashiko.dev/#/bug/linux-8a4f92b4-daf7-4f57-8369-8e6ef323652f
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/file.c  |  3 ++-
 fs/btrfs/inode.c | 26 +++++++++++++++++++++-----
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index b01287248919..260b9499efd2 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -2406,7 +2406,8 @@ static int btrfs_insert_replace_extent(struct btrfs_trans_handle *trans,
 		ret = btrfs_inc_extent_ref(trans, &ref);
 	}
 
-	extent_info->insertions++;
+	if (!ret)
+		extent_info->insertions++;
 
 	return ret;
 }
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 6f3d3e528205..419cd4c96e18 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -9172,7 +9172,8 @@ static int btrfs_symlink(const struct mnt_idmap *idmap, struct inode *dir,
 static struct btrfs_trans_handle *insert_prealloc_file_extent(
 				       struct btrfs_inode *inode,
 				       struct btrfs_key *ins,
-				       u64 file_offset, bool update_times)
+				       u64 file_offset, bool update_times,
+				       bool *extent_consumed)
 {
 	struct btrfs_file_extent_item stack_fi;
 	struct btrfs_replace_extent_info extent_info;
@@ -9217,8 +9218,19 @@ static struct btrfs_trans_handle *insert_prealloc_file_extent(
 				     file_offset + len - 1, &extent_info,
 				     update_times, &trans);
 	btrfs_free_path(path);
-	if (ret)
+	if (ret) {
+		/*
+		 * btrfs_replace_file_extents() can fail after a previous
+		 * transaction already inserted the extent, which then belongs
+		 * to a delayed ref together with the qgroup reservation. Tell
+		 * the caller, and free neither of them.
+		 */
+		if (extent_info.insertions > 0) {
+			*extent_consumed = true;
+			return ERR_PTR(ret);
+		}
 		goto free_qgroup;
+	}
 	return trans;
 
 free_qgroup:
@@ -9254,6 +9266,8 @@ int btrfs_prealloc_file_range(struct inode *inode, int mode,
 	u64 end = start + num_bytes - 1;
 
 	while (num_bytes > 0) {
+		bool extent_consumed = false;
+
 		cur_bytes = min_t(u64, num_bytes, SZ_256M);
 		cur_bytes = max(cur_bytes, min_size);
 		/*
@@ -9279,7 +9293,8 @@ int btrfs_prealloc_file_range(struct inode *inode, int mode,
 
 		last_alloc = ins.offset;
 		trans = insert_prealloc_file_extent(BTRFS_I(inode), &ins,
-						    cur_offset, update_times);
+						    cur_offset, update_times,
+						    &extent_consumed);
 		/*
 		 * Now that we inserted the prealloc extent we can finally
 		 * decrement the number of reservations in the block group.
@@ -9295,8 +9310,9 @@ int btrfs_prealloc_file_range(struct inode *inode, int mode,
 			 * one added, which a fast fsync would miss.
 			 */
 			btrfs_set_inode_full_sync(BTRFS_I(inode));
-			btrfs_free_reserved_extent(fs_info, ins.objectid,
-						   ins.offset, false);
+			if (!extent_consumed)
+				btrfs_free_reserved_extent(fs_info, ins.objectid,
+							   ins.offset, false);
 			break;
 		}
 
-- 
2.56.1

