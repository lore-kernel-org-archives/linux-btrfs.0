Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226029;
	b=YT6Pk7f5iwTpvFsQ5ac2cQsVHEHxRQkrMBX7ogB0FDgLdpl8gJAFuaH0sKUPfCe6lsKM
	 GM+YDxF2aPGZq2TTlkU2n4KJyHbT1dPyGbYl1zl1Uc2In7GeKUXtOFQ2J2UeAWwMr9X6/
	 l5MrN0aI0ioYS5Eh9B1vGRQYu0wbmFCfQtNnZ0EPA4dGOQVocnIlwS8AdOT8sM8NHGAwD
	 Jr8At3Lt1dvCi1Q3MJMU1yPAo2YIR8g+983gT1QghbR4bW8eRJLfdxmH2hBsSD5/y2UVR
	 Yb+lk1bVSN3Oc/HW8EEwC7qVQ4Z+RqA0pTYB5pBjidqIEO0Fa9DmGvPfyxjeEbnqQbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226029;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=EvnGllNKzKQilZes6DiZvlGOfU1dfPVM55xbx8l4SUw=;
	b=vs2f5o/0Qu9tcqTJbIOYYwBVVC0QZMT+zQwZIyxkGs33M0MnN/LeUA5Jf/GyZ1PAG9D9
	 9WwjIdb57++lfqwfvwCfQ2QA0tWcdhRRkdZuQvkEl7Pxf9CDUoXXo23291xv6ngN2/jDB
	 wZkjnz2ru9pfe208eXvQtdCLvJAPeDtRAIkylqPMoD+fNUw6D90Hzho22cFbrcAD/hcPn
	 W3XLncxb0UIXXC3Oqh2d3nBM87vaiFnVWXPkQYoMSW5ovCRSXcF0xpH19lmIZviV168W9
	 5cDnTG07wXZXnZnLb3U6ieB3nXT3AtZK8eeeHV7Veg8dqcuAUjxGDb1SFVGbLec0L6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=oZKSdjdo;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=oZKSdjdo;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F99606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 05:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=oZKSdjdo;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=oZKSdjdo
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 66AB41F395;
	Mon, 14 Dec 2026 05:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797226027; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EvnGllNKzKQilZes6DiZvlGOfU1dfPVM55xbx8l4SUw=;
	b=oZKSdjdou1XdhIdBWs/E/y8sbHYsOdvnsrEOO8gQfBhV7D8pTJ2zMoTwiqa0lcxXWPjLFA
	Y03I0sCIaZRZID96WoqI/dWcFSxdXAKdExtt1s369IbUEzFQGlryuQEnga7/VAoicl3zHH
	ftCOzcbq4us+eVynE+eXG+ls+reD+Dk=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797226027; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EvnGllNKzKQilZes6DiZvlGOfU1dfPVM55xbx8l4SUw=;
	b=oZKSdjdou1XdhIdBWs/E/y8sbHYsOdvnsrEOO8gQfBhV7D8pTJ2zMoTwiqa0lcxXWPjLFA
	Y03I0sCIaZRZID96WoqI/dWcFSxdXAKdExtt1s369IbUEzFQGlryuQEnga7/VAoicl3zHH
	ftCOzcbq4us+eVynE+eXG+ls+reD+Dk=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9D2D013353;
	Mon, 14 Dec 2026 05:27:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id veqAJyZ+H2uIZQAAD6G6ig:T2
	(envelope-from <wqu@suse.com>); Mon, 14 Dec 2026 05:27:05 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH 1/2] btrfs: qgroup: free data reservation of dirty extent records on abort
Date: Mon, 14 Dec 2026 15:56:42 +1030
Message-ID: <2ca09b7b62a7877cb5fa8db43fe52ce9b2bed12e.1797225828.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797225828.git.wqu@suse.com>
References: <cover.1797225828.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_CC(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

When a data range is written back or preallocated, the qgroup data
reservation is released from the inode io_tree but not from the qgroup.
Its ownership is moved into btrfs_qgroup_extent_record::data_rsv, and it
is only freed by btrfs_qgroup_account_extents() at transaction commit.

If the transaction is aborted before that,
btrfs_qgroup_destroy_extent_records() frees the records without freeing
their data reservation:

  btrfs_fallocate()
  \-btrfs_prealloc_file_range()
     \-insert_prealloc_file_extent()
       |-btrfs_qgroup_release_data()
       \-btrfs_replace_file_extents()
         \-add_delayed_ref()
           \-init_delayed_ref_head()
             Now record->data_rsv is set.

  Some error caused the transaction to be aborted

  btrfs_cleanup_transaction()
  \-btrfs_cleanup_one_transaction()
    \-btrfs_destroy_delayed_refs
      \-btrfs_qgroup_destroy_extent_records()
        |-ulist_free()
	\-kfree(entry)
	  Not releasing the qgroup reserved space.

The reservation is then leaked for the lifetime of the mount, and
close_ctree() reports:

  BTRFS warning (device loop0 state EAI): qgroup 0/5 has unreleased space, type 0 rsv 36864
  WARNING: fs/btrfs/disk-io.c:4603 at close_ctree+0xa11/0xbd0
  BTRFS error (device loop0 state EAI): qgroup reserved space leaked

Fix the leak by freeing the reserved space during
btrfs_qgroup_destroy_extent_records().

Since we're here, there is also no need to hold the delayed_refs->lock
during the freeing, so move btrfs_qgroup_destroy_extent_records() call
out of the delayed_refs_lock.

Fixes: 1418bae1c229 ("btrfs: qgroup: Move reserved data accounting from btrfs_delayed_ref_head to btrfs_qgroup_extent_record")
Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261213082653.3761628-1-cucdylandeng@gmail.com/
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/delayed-ref.c | 4 ++--
 fs/btrfs/qgroup.c      | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/delayed-ref.c b/fs/btrfs/delayed-ref.c
index 8bc1929237f7..571765c7c3a4 100644
--- a/fs/btrfs/delayed-ref.c
+++ b/fs/btrfs/delayed-ref.c
@@ -1372,10 +1372,10 @@ void btrfs_destroy_delayed_refs(struct btrfs_transaction *trans)
 		spin_lock(&delayed_refs->lock);
 	}
 
+	spin_unlock(&delayed_refs->lock);
+
 	if (!btrfs_is_testing(fs_info))
 		btrfs_qgroup_destroy_extent_records(trans);
-
-	spin_unlock(&delayed_refs->lock);
 }
 
 void __cold btrfs_delayed_ref_exit(void)
diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index 41553298f227..d8b95c8e0a61 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -4980,6 +4980,8 @@ void btrfs_qgroup_destroy_extent_records(struct btrfs_transaction *trans)
 	unsigned long index;
 
 	xa_for_each(&trans->delayed_refs.dirty_extents, index, entry) {
+		btrfs_qgroup_free_refroot(trans->fs_info, entry->data_rsv_refroot,
+					  entry->data_rsv, BTRFS_QGROUP_RSV_DATA);
 		ulist_free(entry->old_roots);
 		kfree(entry);
 	}
-- 
2.56.1

