Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305943;
	b=lUax9SzZ/UgjAEZ6vkhw2g4Hgl6CdbcicSrgJjkx2dhNDgkGVTPTNE16Z4GLvcoVCfH/
	 7phUnyAtfELOvOQhF4H3NO12lQmJFCqJgGVp6Uin+2tFlqAnEcuf2DfWNyOygJH5WIsNQ
	 NN7de1T/QU16CwOgaFAinqVPiCdYCXspDgHGKvX2OOTpU82hivyXN4ywNxH2E/cLre1c7
	 QU/EcvwhahigbOZq9ZM567aFzsWAP9fzI+IM7t7R5+fMhghK7Po5zSPYDqQu7MT6wxia+
	 x9ER6gBRzMQfkbLK4GwIe9feqGDWhXE5bN3607lyNPPF23QAmxKFZAF3dAD1ChrJNHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305943;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=nTXycVyMKp8fw/ZVnXrwBMgrEDSrbLZ2Q36jbTMKKjk=;
	b=A1N3PJwIEChlFZdhjH7IhcsbLO/RlYXcqAp0ZMaRh1siW/Q0Ozc5EGPhrK633izrnr4y
	 UmccPFhR++H3LT2xBqLFtqL4zERxyGnEw49HdfJTOxU2gLr58KZHHlf42h1jS9ahX6Zdf
	 ispBV5z+6ZLjdztUd2BXLq1U1ol6fR1M1lMgwDlo3NlPL/C2jtt9kE7vRhk1VweN7APZ7
	 I1ZfbuBo1Uv7EQXBVPHBLmmEyMoBaC87CM3kOJNENeUIxGrFDOVQjvqGZUvRl5OrZSJH8
	 qdGr+E/JFedguOZp0K358neghba0JQXBlJI/k9P1WUgUYVSm5tNhhmjSbiUNEcnVkEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jIVrInSD;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jIVrInSD;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E5F606A337
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E5F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jIVrInSD;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jIVrInSD
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D073E21F4C
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797305940; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nTXycVyMKp8fw/ZVnXrwBMgrEDSrbLZ2Q36jbTMKKjk=;
	b=jIVrInSDqH8pUmd6KtwGkGkbrZtT2UXcIudulNsroUPf8JCn8S9Tc6TfeP8LX/KlVb8k8Y
	QR8IlJf27TAYpfJmWX08oNrIfnX3I9DJZqKts4PCZlW1SgHSKs/LdE4BADuwDfI/vkNVJB
	DZkwsnAzKr8NI3LtJfpPVMBMJDrGLOM=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=jIVrInSD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797305940; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nTXycVyMKp8fw/ZVnXrwBMgrEDSrbLZ2Q36jbTMKKjk=;
	b=jIVrInSDqH8pUmd6KtwGkGkbrZtT2UXcIudulNsroUPf8JCn8S9Tc6TfeP8LX/KlVb8k8Y
	QR8IlJf27TAYpfJmWX08oNrIfnX3I9DJZqKts4PCZlW1SgHSKs/LdE4BADuwDfI/vkNVJB
	DZkwsnAzKr8NI3LtJfpPVMBMJDrGLOM=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8AD1413408
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:38:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1NGWJU+2IGt3UwAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:38:59 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 2/3] btrfs: fix double free of reserved extent when prealloc replace fails midway
Date: Tue, 15 Dec 2026 14:08:32 +1030
Message-ID: <0ed84f651f8e36165e4d317cdaa06080d788e31e.1797305729.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797305729.git.wqu@suse.com>
References: <cover.1797305729.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: D073E21F4C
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_NONE(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,suse.com:dkim];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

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

- Optimize the full sync condition
  We only need a full sync if a new file extent is inserted.

Fixes: 8fccebfa534c ("btrfs: fix metadata reservation for fallocate that leads to transaction aborts")
Link: https://sashiko.dev/#/bug/linux-8a4f92b4-daf7-4f57-8369-8e6ef323652f
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/file.c  |  3 ++-
 fs/btrfs/inode.c | 29 +++++++++++++++++++++++------
 2 files changed, 25 insertions(+), 7 deletions(-)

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
index 6f3d3e528205..3f7b11f74200 100644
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
@@ -9294,9 +9309,11 @@ int btrfs_prealloc_file_range(struct inode *inode, int mode,
 			 * transaction, with its extent maps dropped and no new
 			 * one added, which a fast fsync would miss.
 			 */
-			btrfs_set_inode_full_sync(BTRFS_I(inode));
-			btrfs_free_reserved_extent(fs_info, ins.objectid,
-						   ins.offset, false);
+			if (extent_consumed)
+				btrfs_set_inode_full_sync(BTRFS_I(inode));
+			else
+				btrfs_free_reserved_extent(fs_info, ins.objectid,
+							   ins.offset, false);
 			break;
 		}
 
-- 
2.56.1

