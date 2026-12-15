Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305941;
	b=zhmiRZr6PQ2MhhbVH65HYo/3A3NP1tfEqwTJ70EhNlaph/mY+ywyU9LoskMQUlb9cZLC
	 LZHXMJYFYIpuYd1cp8pVVYcqN8czPa9qUOfWOE1e4vOkEZ6yOoDu+Bx7O6/gUMcK84IrO
	 AtCXE5Syv8KTL3BbERfL5WlmVuASE/hT4XlITBEU3BL5m+kpiV8YyGyeGNVhrxdeIe1ge
	 209ZdkHQ0Y9a2qlsXBBJxTzWmeMNBZ3srcR00Y/cZhHU4b3NZ68eJiXMQQVvBHMePPnAr
	 M9TZTjxh6u5cNc//wRh69foKQ6+j1v/wTuW0aXhVbIlEP2g9z3jIEHHoxpN/4x6UCYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305941;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=Am/6HvOCqgK+m8llk9MuC8SLYTglXKGGJNFQQc3mInY=;
	b=hTpHULUaXVjqm5bTqRM5kxvEmO83PwtCoWcU8eEGSwjuBiUJ4TI2MCh6EztYlIj+OjBF
	 1/8HMlLnPWRUljOyuWklTD4rFLClHw6i+gCikaO5AXRWOvry0b0Zh5CvCL/Jj/ZWH1bSA
	 0SRw2jxD0+MrQBYDXc8VVbHiGLE4a21IvfsJpwQNiTD3rAg5HM6FdBSaYV0TPxbldfDso
	 REpkAPv083N+NG1qbUwcTR4ViFTetFPDmT5e9MY4gB1zUrmYXomOzZUrNTc2cCcJWNian
	 qUc98AQyuxIIE6EyypjOjxPRNfH+NWVlHxRMzn+G34zbxT/Pb9duD5knNWrrBshkaRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=uFcg6e7y;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=HB8lLo1X;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8525606A327
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8525606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=uFcg6e7y;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=HB8lLo1X
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E38611F766
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797305939; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Am/6HvOCqgK+m8llk9MuC8SLYTglXKGGJNFQQc3mInY=;
	b=uFcg6e7yPfDYTfJuEgrpBYErytkIR/kUlDJBwwws+Cvrx6pSRwS97KfYUCCvm1prsnT94D
	vK6ZdhL7oQUdU3ga5eSEhtD+Cy5RksL71e9TekLequJSD/2MM5JCsizGLAZpuoOYo3C+8H
	Rr6UDUooxzyiCPz3FhXchu0qR4o3llg=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797305938; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Am/6HvOCqgK+m8llk9MuC8SLYTglXKGGJNFQQc3mInY=;
	b=HB8lLo1XIaVb6lBHSjMp/Svb4+MGuZtuGtb3jdhrgdFklWC1dg1vSjTE/1kU4HJgIVhGTh
	fYRsRiJbOfT2DVl6yCgkyVtW2mdMY6EbBEwtytoiwX/CrHItKyzAAyY/i8k8+MF3TclD64
	Xv7/f92jO6kAnecRtZCsJsoQz4Tesyk=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E2EE813505
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:38:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1NGWJU+2IGt3UwAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:38:57 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 1/3] btrfs: force full fsync when prealloc replace fails midway
Date: Tue, 15 Dec 2026 14:08:31 +1030
Message-ID: <0379538ec22c85a1838aa2f55ca1a8ea2a5d473f.1797305729.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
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

For fallocate zero range, any regular extents will also be replaced by
prealloc ones.

If anything fails after the first transaction already replaced part of
the range, no extent map is added for the new prealloc extent, and a
fast fsync logs nothing for that part of the range:

  fallocate(FALLOC_FL_ZERO_RANGE)
  \-btrfs_zero_range()
    \-btrfs_prealloc_file_range()
      \-insert_prealloc_file_extent()
        \-btrfs_replace_file_extents()
          |-btrfs_drop_extents()
          | Failfast rsv exhausted, returns -ENOSPC.
          | The extent maps of the whole range are dropped, and part of
          | the old regular extents are dropped.
          |
          |-btrfs_insert_replace_extent()
          | The new prealloc extent is inserted for the dropped part,
	  | but still no extent map for it.
          |
          |-btrfs_end_transaction()
          \-btrfs_start_transaction()
            Failed, e.g. -ENOSPC.

  fsync (before the transaction commits)
  \-btrfs_sync_file()
    \-btrfs_log_dentry_safe()
      \-btrfs_log_inode_parent()
        \-btrfs_log_inode()
          \-btrfs_log_changed_extents()
            Fast fsync only logs file extents from the modified extent
            maps, but there is none for the replaced range, so neither
            the new prealloc extent nor the dropped extents are logged.

After a power failure and log replay, the range shows the old data again.

[CAUSE]
Only after insert_prealloc_file_extent() succeeded,
btrfs_prealloc_file_range() adds the new extent map.

So for a partial success case, no new extent map is inserted, thus later
fsync() won't catch the new preallocated file extent.

[FIX]
Force a full fsync if insert_prealloc_file_extent() failed, like the
extent map allocation failure path already does, so that the next fsync
copies all file extent items of the inode from the subvolume tree.

This can be a little overkilled, as if no preallocated extent is
inserted, we do not need a full sync.
But for now we do not have the ability to know if such extent is
inserted, so we have to require full sync for every failure.

Fixes: 8fccebfa534c ("btrfs: fix metadata reservation for fallocate that leads to transaction aborts")
Link: https://sashiko.dev/#/bug/linux-8a4f92b4-daf7-4f57-8369-8e6ef323652f
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/inode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9f75a0bef4e4..6f3d3e528205 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -9289,6 +9289,12 @@ int btrfs_prealloc_file_range(struct inode *inode, int mode,
 		btrfs_dec_block_group_reservations(fs_info, ins.objectid);
 		if (IS_ERR(trans)) {
 			ret = PTR_ERR(trans);
+			/*
+			 * Part of the range may have been replaced in a previous
+			 * transaction, with its extent maps dropped and no new
+			 * one added, which a fast fsync would miss.
+			 */
+			btrfs_set_inode_full_sync(BTRFS_I(inode));
 			btrfs_free_reserved_extent(fs_info, ins.objectid,
 						   ins.offset, false);
 			break;
-- 
2.56.1

