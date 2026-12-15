Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307955;
	b=BpDHP0/Y+sUoviA8YZXg0uoOfblUM8KKmmHFMvBELQkdpe3QEuRNrp6xQdbVSdhc1rU/
	 IgnEeXtNK05wWwh+/IsYvpAIDG9D9fg8tLnSdhFgpB3DA6qFBWuKIlSZeyCDyJ0k2D0XY
	 tDVzkEhHx6qE7Rcma3mW1dIgmYC5bPY1ZymWLKSVl+FHyg+Ub4sW+0jccF59Y9b/JCJyW
	 jNEuiRwRVkSjoPQTUP4PoswGZc2uiWsyHXHCFIi/xLoiEU46CzeDAopFRnHwCqihHzoRp
	 OUleibLwbtR3j54drSLnzB4TCf50n7OZ0x6r8fI0RspYj3m1R+1bRy5o0c4+lQIgPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307955;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=/D/UOCD4uTi3zR5ezin2QhWoj91HkRszGdxfDBNHeYo=;
	b=uIKO04l72FbNjgqQ0slf+DtTyrmRYps31soh4oso9jwnCCg4ZsSP+SzkHQA/+hWaWVeh
	 mWSEYOCfXe5w+yH7RFp4gLd368ubUv9AkphrVE4UtR1IGUa4MZthezi/LXq9+PI87gW3M
	 z8kbqkMFtRp5FT7Vh4sycDsm4p5EsE8NlTrjhG0ts4tPubv1lL8LDdpp5nFjqHL3pj3Os
	 r6phsbXt1K/nUc7A6ImgRX9PyZy+KGtsEAQmqP7s6AHLDbKCK0F7tdnSm59riaBX8eVfK
	 6Qe8DDmaWQpfLTxezBC66OIrw7WVNanyiJACsWr6Romn2uvRnR4XYF6QdSqIMXMMv3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=baOcyZd6;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=baOcyZd6;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442B7606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 442B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=baOcyZd6;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=baOcyZd6
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 901381F38C
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797307953; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/D/UOCD4uTi3zR5ezin2QhWoj91HkRszGdxfDBNHeYo=;
	b=baOcyZd6633B3tKWfHBaELszpT0nMKpHOHAIkRcAlG1EW6wjJ3VFzDdI9maDPXjfaDgI/M
	yks9Lywhf1MM1D+0u+vpj6zJtOZ4lXvNoQOCrZ3sAocxTkyswlzHF7ubkr6aXnvdH9awIp
	uICMKH9/FfN+v3u2o3CGY0rk3qUOmxo=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797307953; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/D/UOCD4uTi3zR5ezin2QhWoj91HkRszGdxfDBNHeYo=;
	b=baOcyZd6633B3tKWfHBaELszpT0nMKpHOHAIkRcAlG1EW6wjJ3VFzDdI9maDPXjfaDgI/M
	yks9Lywhf1MM1D+0u+vpj6zJtOZ4lXvNoQOCrZ3sAocxTkyswlzHF7ubkr6aXnvdH9awIp
	uICMKH9/FfN+v3u2o3CGY0rk3qUOmxo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8F2041344F
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6AFBASu+IGvscQAAD6G6ig:T4
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:32 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 3/3] btrfs: set BTRFS_INODE_PREALLOC flag with the inserted prealloc extent
Date: Tue, 15 Dec 2026 14:42:08 +1030
Message-ID: <61da1ffa8d771584ee032332c134bb61c34a62af.1797307802.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

[BUG]
btrfs_replace_file_extents() can split the replacement across several
transactions, when btrfs_drop_extents() runs out of the temporary block
reserve for a fragmented range.

If it fails after the first transaction already inserted part of the new
prealloc extent, btrfs_prealloc_file_range() bails out before setting
BTRFS_INODE_PREALLOC, while the prealloc extent is already inserted:

  fallocate(FALLOC_FL_KEEP_SIZE)
  \-btrfs_prealloc_file_range()
    \-insert_prealloc_file_extent()
      \-btrfs_replace_file_extents()
        |-btrfs_drop_extents()
        | Failfast rsv exhausted, returns -ENOSPC.
        |
        |-btrfs_insert_replace_extent()
        | Part of the new prealloc extent is inserted beyond EOF.
        |
        |-btrfs_update_inode()
        | The inode item is updated without BTRFS_INODE_PREALLOC.
        |
        |-btrfs_end_transaction()
        \-btrfs_start_transaction()
          Failed, e.g. -ENOSPC.

[CAUSE]
BTRFS_INODE_PREALLOC is only set after insert_prealloc_file_extent()
succeeded, but the insertion can be done partially by a previous
transaction.

[FIX]
Set BTRFS_INODE_PREALLOC in btrfs_insert_replace_extent() after a new
prealloc extent is inserted.

Fixes: 8fccebfa534c ("btrfs: fix metadata reservation for fallocate that leads to transaction aborts")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/file.c  | 9 ++++++++-
 fs/btrfs/inode.c | 1 -
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 260b9499efd2..7166f2e4a3c6 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -2406,8 +2406,15 @@ static int btrfs_insert_replace_extent(struct btrfs_trans_handle *trans,
 		ret = btrfs_inc_extent_ref(trans, &ref);
 	}
 
-	if (!ret)
+	if (!ret) {
 		extent_info->insertions++;
+		/*
+		 * A new preallocated file extent is inserted.
+		 * Inode flag should reflect this.
+		 */
+		if (extent_info->is_new_extent)
+			inode->flags |= BTRFS_INODE_PREALLOC;
+	}
 
 	return ret;
 }
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 419cd4c96e18..57577b1bea1d 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -9343,7 +9343,6 @@ int btrfs_prealloc_file_range(struct inode *inode, int mode,
 		inode_inc_iversion(inode);
 		if (update_times)
 			inode_set_ctime_current(inode);
-		BTRFS_I(inode)->flags |= BTRFS_INODE_PREALLOC;
 		if (!(mode & FALLOC_FL_KEEP_SIZE) &&
 		    (actual_len > inode->i_size) &&
 		    (cur_offset > inode->i_size)) {
-- 
2.56.1

