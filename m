Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635626;
	b=wRDTvc35duBmos4kxHGM3hOPeZZcp06/eS47vOcYPkUsO/+s6hv5EQrVmjx1Tai5f0ge
	 OZCP+38D2xl0Q/ofUCiXuorATgDUHEHwc5N+iE7c5v7tYWfbwn82IfecyGFkWMSQH70D/
	 rpk4UOgEpbsTrCsaeMg2KGbXVCJ+DWZmJR3ExxEo4u5jwtBNM4MxaFZdmAluWv1pFoz4g
	 on1QYAw32ketYrQbogJX2B1jbX83ZHzuD8/ZXpK/ry7fsbobKEW4r7iE8+Ou1lreUaYs7
	 FfeKdRdId+w9+dSfCsh/86nhWHhmkjbt6bJELRneUMv52wb5UIWXwINnv/+VlhQRGmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635626;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=bwq8M53nXl4HeFiZ3zBqG97lL+TdUB9WhuESG2Qo6tQ=;
	b=VRC2XV0TjtT7zRJDin8oa26hvfPBXlqHciKeMzqAUw/rZnjB4uCC430A0LZIyeIy9oB5
	 uBXiDDBmcnh/7nQ5RdoHgqI/83uzH4bbwZyz2xVYhZJp5yImLJQQek+aDxoN2ylpAF5Jk
	 aaRya9Bgh91tkbIK4weIK7jyits3X7lTks7BnmjTlaSOeHsZ9JaMxGmEk5hjlyiJDLtnt
	 +ZoEc+8s7ajdAzPW3abwJcu/Wb2gz5CSFu48AFziAWLjxaEK7eACtcfW4YK6jf/EGoA33
	 nioQj4N15WpNM79yvirhW4+vmMi8q1IJRjHxvXgzoZ+6NY24mCceQmm+TVRNNYbFLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="CjjGNqF/";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="CjjGNqF/";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB3E606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 09:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=CjjGNqF/;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=CjjGNqF/
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6205767516
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 09:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796635275; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bwq8M53nXl4HeFiZ3zBqG97lL+TdUB9WhuESG2Qo6tQ=;
	b=CjjGNqF/Y+C6ZPRNZjVwp+n49M+gYdXikMxLy++1rK455jz0foCgjLlCTczX0vN5HD7TfO
	nIS9RpVPAQ0p+o85wbo19myWYPQQF7ZFdXWNjThkxlFA6Tcv00JTsUSZ7JBOVisC9fe6I+
	9wIJC1WuaCXFO/PeknwJmjj0auka2H4=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b="CjjGNqF/"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796635275; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bwq8M53nXl4HeFiZ3zBqG97lL+TdUB9WhuESG2Qo6tQ=;
	b=CjjGNqF/Y+C6ZPRNZjVwp+n49M+gYdXikMxLy++1rK455jz0foCgjLlCTczX0vN5HD7TfO
	nIS9RpVPAQ0p+o85wbo19myWYPQQF7ZFdXWNjThkxlFA6Tcv00JTsUSZ7JBOVisC9fe6I+
	9wIJC1WuaCXFO/PeknwJmjj0auka2H4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 47BDD1352B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 09:21:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oZrbAoZ6FmtnKQAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 09:21:13 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 2/3] btrfs: qgroup: do not account twice for qgroups already reachable from the child
Date: Mon,  7 Dec 2026 19:50:47 +1030
Message-ID: <73ba4baa5d0585abee4753ec07f24b9fb57c963e.1796634429.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796634429.git.wqu@suse.com>
References: <cover.1796634429.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	DWL_DNSWL_LOW(-1.00)[suse.com:dkim];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_ONE(0.00)[1];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email,suse.com:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 6205767516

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

Fixes: 429d6275d501 ("btrfs: qgroup: Fix wrong qgroup reservation update for relationship modification")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/qgroup.c | 57 ++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 44 insertions(+), 13 deletions(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index 55cc40344035..725470139534 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1506,20 +1506,53 @@ static void qgroup_try_excl_accounting(struct btrfs_fs_info *fs_info,
 				       u64 dst_id, struct btrfs_qgroup *src,
 				       int sign)
 {
+	struct btrfs_qgroup *dst;
 	struct btrfs_qgroup *qgroup;
-	LIST_HEAD(qgroup_list);
+	struct btrfs_qgroup_list *glist;
+	LIST_HEAD(existing);
+	LIST_HEAD(new);
 	u64 num_bytes = src->excl;
 	u64 num_bytes_cmpr = src->excl_cmpr;
 	bool fully_owned = src->rfer == src->excl;
 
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
@@ -1536,20 +1569,18 @@ static void qgroup_try_excl_accounting(struct btrfs_fs_info *fs_info,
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

