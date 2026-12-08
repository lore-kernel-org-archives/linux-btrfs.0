Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692949;
	b=x4LFihpbTbxdoIPffa4TIo1aL5+V00hw/jmp0N5byFzRmKRmpspI9EhQUn3dVdMRRG+A
	 IKzVkJHwb+EkA+s/VDOGK0T9angTVMdXmIQBQGcjfJ7OilIFaHrWlfcovIhpqh8pjLMc+
	 esm3/6lpvHSbTHCHb4bwjSdGwSFmBp8UARkkI3ZEhwGq0tobdDpNLkmNqpbmYFXSUE2xM
	 1YPVxoBhEZCc32oH3Tc7REESYAAMn3vBrl1eAvCMG813H1QtH0AZEC1KCWB1ErMAb+rcj
	 OKaAmkM82xMCJVNm41MPrq8ycqtl7sh45THI6dWgC3garmDyY17U9A9mNgeUNxil/dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692949;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=qPonSTUqsbp6tN0vIANFPkYFtxvgo3RPFblIE74xOuU=;
	b=LvfZZgb/q29nGlMlwDykOTAVkJCt4WGHTq2QBFmW3JeKrqWytEQwslIfboPHJwGlhQeM
	 fEHsBFepHlTPbOhdS4sNxMaFLNbiO0JzBd0utuyk2CLKwsfrn+VQeKJn4ZfrF2dR+1x+L
	 WEVIa9XHaPEPiUdc99NDVY7tA6/oNnVb6sHhM4zokpiHYRlj69TXBHGH7SHlXqLXstuKe
	 r9ue4kkTOKhGxQgzZL+ruk9ynYLBVJGdzXSCm1MawxGJ5droK0ASPNq5ZsdWWiINi4uTo
	 6o7JAV8daDBZ7JZdr0a4pwa68lZEW9djMDfLp8vxnb6sh0I6mmWpqEBdpvuthuJcFaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Qd8ytLC+;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Qd8ytLC+;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B46C606A33B
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B46C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Qd8ytLC+;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Qd8ytLC+
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5F15E1FFB6;
	Tue,  8 Dec 2026 01:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796692946; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qPonSTUqsbp6tN0vIANFPkYFtxvgo3RPFblIE74xOuU=;
	b=Qd8ytLC+oDnM6XyBoqwKrtkQ3kaFvAPgMlqixIVSwvp9S6wKoJo9Uc7O1U07qEianWySwJ
	lE6rAG7EYKWjccFwANVZ2dhasaqZcHmVKrJo5ucuatyR19ioZaSvHjyky0O/BZ9AjAwqo/
	53Y6eBzTeIx7AocIXQo0Q5xDGk89jDQ=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Qd8ytLC+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796692946; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qPonSTUqsbp6tN0vIANFPkYFtxvgo3RPFblIE74xOuU=;
	b=Qd8ytLC+oDnM6XyBoqwKrtkQ3kaFvAPgMlqixIVSwvp9S6wKoJo9Uc7O1U07qEianWySwJ
	lE6rAG7EYKWjccFwANVZ2dhasaqZcHmVKrJo5ucuatyR19ioZaSvHjyky0O/BZ9AjAwqo/
	53Y6eBzTeIx7AocIXQo0Q5xDGk89jDQ=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id ED064134C6;
	Tue,  8 Dec 2026 01:22:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id vm2HKcxbF2sdfQAAD6G6ig:T3
	(envelope-from <wqu@suse.com>); Tue, 08 Dec 2026 01:22:24 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH v4 2/3] btrfs: qgroup: do not account twice for qgroups already reachable from the child
Date: Tue,  8 Dec 2026 11:51:57 +1030
Message-ID: <69f8c6db06670227e4a819b1a59e7eba2e04ce94.1796692866.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796692866.git.wqu@suse.com>
References: <cover.1796692866.git.wqu@suse.com>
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
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.com:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 5F15E1FFB6

[BUG]
If we have the following qgroup layout already:

         1/1 -\
 0/5 -         - 2/1
      \- 1/2 -/

Where qgroup number and rsv of 0/5 is already charged into 2/1 through
1/2. And qgroup 1/1 is also a child of 2/1, but it's empty.

Then assigned 0/5 to 1/1 will leak the reserved space:

  BTRFS warning (device dm-2 state I): qgroup 2/1 has unreleased space, type 0 rsv 8192

[CAUSE]
qgroup_try_excl_accounting() starts from the parent @dst and updates every
qgroup reachable from it.
It never checks if @src already reaches some of them through another path.

So if one parent, 2/1 in the above example, is already reachable from
the @src (0/5), then the qgroup_try_excl_accounting() will update 2/1
again, causing the above leak.

[FIX]
Collect all parents of @src (excluding the parent being changed) into
an @existing list first, then only update the parents of @dst
that are not in @existing.

A qgroup can only be in one iterator list, so qgroup_iterator_add() skips
those automatically.

This only handles the case where @src is a subvolume qgroup.  For a
higher level @src, its descendants can also be shared with a sibling
under the same parent, which needs a different solution.

This is only for full accounting mode, squota has a similar problem, but
that will not be addressed in this series.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/CAK7HTmKFQNTBAD0A4bSaXiw67C0t80VZ8cZ_rB=5qbxDoZzOcQ@mail.gmail.com/
Fixes: 429d6275d501 ("btrfs: qgroup: Fix wrong qgroup reservation update for relationship modification")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/qgroup.c | 57 ++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 44 insertions(+), 13 deletions(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index 24b54d1e487e..9492e52247e2 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1508,19 +1508,52 @@ static void qgroup_try_excl_accounting(struct btrfs_fs_info *fs_info,
 				       u64 dst_id, struct btrfs_qgroup *src,
 				       int sign, bool fully_owned)
 {
+	struct btrfs_qgroup *dst;
 	struct btrfs_qgroup *qgroup;
-	LIST_HEAD(qgroup_list);
+	struct btrfs_qgroup_list *glist;
+	LIST_HEAD(existing);
+	LIST_HEAD(new);
 	u64 num_bytes = src->excl;
 	u64 num_bytes_cmpr = src->excl_cmpr;
 
-	qgroup = find_qgroup_rb(fs_info, dst_id);
-	if (!qgroup)
-		goto out;
+	dst = find_qgroup_rb(fs_info, dst_id);
+	if (!dst)
+		return;
 
-	qgroup_iterator_add(&qgroup_list, qgroup);
-	list_for_each_entry(qgroup, &qgroup_list, iterator) {
-		struct btrfs_qgroup_list *glist;
+	qgroup_iterator_add(&existing, src);
+	/*
+	 * @src can already reach some of the parents of @dst through
+	 * other paths.
+	 * E.g. before the assign of @src -> @dst
+	 *         @dst -\
+	 * @src -         - 2/1
+	 *       \- 1/2 -/
+	 *
+	 * Since 1/2 and 2/1 are already parents of @src, we should not
+	 * charge numbers/rsv again to them.
+	 *
+	 * So first collect all parents of @src into @existing, which do not
+	 * take the relation to @dst into account.  Then only update the
+	 * parents of @dst not in @existing.
+	 */
+	list_for_each_entry(qgroup, &existing, iterator) {
+		list_for_each_entry(glist, &qgroup->groups, next_group) {
+			/*
+			 * Skip the relationship between src/dst, which
+			 * is just recently changed.
+			 */
+			if (qgroup == src && glist->group == dst)
+				continue;
+			qgroup_iterator_add(&existing, glist->group);
+		}
+	}
 
+	qgroup_iterator_add(&new, dst);
+	/*
+	 * Since a qgroup can only be in one iterator list, all qgroups in
+	 * @existing will not be added to @new.
+	 */
+	list_for_each_entry(qgroup, &new, iterator) {
 		if (sign > 0)
 			qgroup_rsv_add_by_qgroup(fs_info, qgroup, src);
 		else
@@ -1537,20 +1570,18 @@ static void qgroup_try_excl_accounting(struct btrfs_fs_info *fs_info,
 			qgroup_dirty(fs_info, qgroup);
 		}
 
-		/* Append parent qgroups to @qgroup_list. */
+		/* Append parent qgroups to @new. */
 		list_for_each_entry(glist, &qgroup->groups, next_group)
-			qgroup_iterator_add(&qgroup_list, glist->group);
+			qgroup_iterator_add(&new, glist->group);
 	}
-out:
-	qgroup_iterator_clean(&qgroup_list);
+	qgroup_iterator_clean(&new);
+	qgroup_iterator_clean(&existing);
 }
 
 
 /*
  * Quick path for updating qgroup with only excl refs.
  *
- * In that case, just update all parent will be enough.
- * Or we needs to do a full rescan.
  * Caller should also hold fs_info->qgroup_lock.
  *
  * Return 0 for quick update, return >0 for need to full rescan
-- 
2.56.1

