Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305944;
	b=lmasrixUcI7DWfp38inY7Hz6aW23VCgYQyEcagRRZySFH93opF7b9+Zm8WnYg3unq+F9
	 AGEuOBS9Xn6CWC0ctaLA/Mgudq/jjjJVj47Ueko9hOAKD5b6eR4sURBqk6LNYX4CchfLY
	 MjDG/7NGJzqZMHrxvnVZ7OkXrhQ5L+A5XpgaIMi8Q1EaJJhMiJ9hroDQz8EfVHg8qptr4
	 YlXif8X1wCLlh/0VRCNgCfN16QiARviv1Kz0O1fWnq1AY1JyMCs/qXNAVFWs4/bZ6hm3r
	 S+HFjF+iyjgyQ+EvAIzL9G0mcqyM+C1tXBuBG3jh7UzKnfVOmjJ5tp/+qkTqravzvLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305944;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=ipYtCKImPnjCIlt/Yz/A0XlE/3E0ZQEmytNwFwu+V78=;
	b=Xx6ykp2SqWer6QFhBsuGlB2bQBIKo0rKPxzJVqHRa8bgllVfY12CDASax488JXLySAqU
	 G0zWh1tASgSSIYBJ5aqrxrLEXCRe5JS/yhY4DMcY9oIB66eNR5SIliQ0h7gd7k8+lQSoa
	 EknKUWUldjMjyG8IjsUglwWuelH21yE4xS0wEe4Oi8lNfKJiPChUdWq/yK9mdjEOHQm8y
	 1pdgyE3qbDhi55inNo/tRGFjE52/pUgr4MWYMrKqWr4CA8Is7Ka8QocgQ6EApcwbym6l/
	 Kimk+61c7tcC41mBtS4FD4QglluqMomkNDJOlmf8YU/E/OlxafYVhA7W3azHLFitZ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=J6TZWhZR;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=J6TZWhZR;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D91606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=J6TZWhZR;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=J6TZWhZR
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6A54322051
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797305942; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ipYtCKImPnjCIlt/Yz/A0XlE/3E0ZQEmytNwFwu+V78=;
	b=J6TZWhZRIEqHW3QqpKRIVRjnKzNvCzPMqI1FW+Derw8GqsH2nsBufFoTS4IwQ1O4Y4/KIU
	ELCopFJugqK1u7F9V6qJSxMxc8k3AkhCrD2rzWDVIBFEBoWPlTvhUBj8xf+JKXeRylQlT7
	dzpWRlurOhBku3QvSHAM+LZ3UduOTb4=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=J6TZWhZR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797305942; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ipYtCKImPnjCIlt/Yz/A0XlE/3E0ZQEmytNwFwu+V78=;
	b=J6TZWhZRIEqHW3QqpKRIVRjnKzNvCzPMqI1FW+Derw8GqsH2nsBufFoTS4IwQ1O4Y4/KIU
	ELCopFJugqK1u7F9V6qJSxMxc8k3AkhCrD2rzWDVIBFEBoWPlTvhUBj8xf+JKXeRylQlT7
	dzpWRlurOhBku3QvSHAM+LZ3UduOTb4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3252613408
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:39:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1NGWJU+2IGt3UwAAD6G6ig:T4
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:39:00 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 3/3] btrfs: set BTRFS_INODE_PREALLOC flag with the inserted prealloc extent
Date: Tue, 15 Dec 2026 14:08:33 +1030
Message-ID: <bc274bc2cef66b90330ba55dcda85f7ab70e5be4.1797305729.git.wqu@suse.com>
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
	RCVD_TLS_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim,suse.com:email];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 6A54322051
X-Spam-Flag: NO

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
index 3f7b11f74200..562d3d123af6 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -9344,7 +9344,6 @@ int btrfs_prealloc_file_range(struct inode *inode, int mode,
 		inode_inc_iversion(inode);
 		if (update_times)
 			inode_set_ctime_current(inode);
-		BTRFS_I(inode)->flags |= BTRFS_INODE_PREALLOC;
 		if (!(mode & FALLOC_FL_KEEP_SIZE) &&
 		    (actual_len > inode->i_size) &&
 		    (cur_offset > inode->i_size)) {
-- 
2.56.1

