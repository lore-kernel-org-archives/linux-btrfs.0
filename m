Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307958;
	b=okR/9Edgp+acjM920QEUv2nade2ReBthrN12m933bKSdp7WKF/PShL4Bj6427LZGN/OZ
	 fDGqYHp1z+meQdv7N1wvF/4Mj2YOzrAG18CD12BAwW86C9WGeH+wI7UgmBxN9sXAaGMo5
	 vyijM4suxrGQANrODEk/u5ACNuGvlNEdaFuNKUCTtGeT9ot+VUhkxk/gwgIwiON5eB5Rg
	 ixMc2LguwiQ2GXo+Nexi67tIxGzBUGwTf+nBhQYTwoND1K0F2+jQpBfvTC5vu1i5p6tvj
	 jPMrTGlvB4HYdSfYJQg0qk1TCaQRWaW+MBe9q07bL9RNjukMLnw5GbOIESIYG0K6WvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307958;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=HIxJWnGZewFpvmmI1vlRifsmvZcRH73EhMnHZi9LYbg=;
	b=dNNbuqt4T5UfcfZVo6p9nSumDJ/SD4HfkSl0xn72LpfxgudgKlTnMn6Ca+R+iZXynR7J
	 k2RVRx7NOFo+4WfB6UvJWH5kiNCFn3Dg1WVZ3FkC1gyHZoMSVPa9avR5u6eCYxoBBU98q
	 1GCwI2vmY3UxWd+J+HpGjFwYCEgVcmF3o2vEz8xiBHZOaVip5Hh9JbQ6fHSStj99neRRk
	 W/d5K7Bl+yEtZrWJ8xCdUbO+hYRVxX3pGjqF+0mxeeUdVCmO+zpDx1//AGb3eVDEl0T0u
	 FT7s8qGKzRA/aYC99rFsNbalf1+91wIuVGWzlHlk0ET6M98vX/nI5uXuqOXp3CHgpyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZPA2TJbJ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZPA2TJbJ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713B8606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZPA2TJbJ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZPA2TJbJ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7375B225B0
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797307950; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HIxJWnGZewFpvmmI1vlRifsmvZcRH73EhMnHZi9LYbg=;
	b=ZPA2TJbJnAoKADGmbhT8oDNxGYjSzQwyBFdsiXl2w2VArawVnTPPLj24M+6feEUpgOZ7D9
	BkEMQt48++hL9C9bTqnlUzlPeP2X54wxPzOndrTgfSy9O3UBW5+uxctQHV92fPKGhkkVDu
	0OowPnYUzIqeQMjjw7+PPhz7XlOAiQ0=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=ZPA2TJbJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797307950; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HIxJWnGZewFpvmmI1vlRifsmvZcRH73EhMnHZi9LYbg=;
	b=ZPA2TJbJnAoKADGmbhT8oDNxGYjSzQwyBFdsiXl2w2VArawVnTPPLj24M+6feEUpgOZ7D9
	BkEMQt48++hL9C9bTqnlUzlPeP2X54wxPzOndrTgfSy9O3UBW5+uxctQHV92fPKGhkkVDu
	0OowPnYUzIqeQMjjw7+PPhz7XlOAiQ0=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4C6CA1344F
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6AFBASu+IGvscQAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:28 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 1/3] btrfs: force full fsync when prealloc replace fails midway
Date: Tue, 15 Dec 2026 14:42:06 +1030
Message-ID: <fb9bec57a9910ecf924b17c4483836b2b6b8a40a.1797307802.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 7375B225B0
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[sashiko.dev:url,suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_TWO(0.00)[2];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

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

