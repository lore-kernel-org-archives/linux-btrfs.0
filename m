Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621815;
	b=VsO3tDbKwzL2DPx7U+iqT0aa5RmxgskgQr/EqLDosAmtLcDCeikL2p/tCX5Yxqor7tgN
	 b6Yqkt7rRkddAISz0gtgZDBbTlQChTZGhUem2+PtDvqHqykAl/4myjvMJ0hgLaSGABE6d
	 7leHE3tJxVmIV1up0wqeBCRrsbr75BjT8+VA4CWVJjRL0D7U+6jU4rWLvksXmsEXqeCJf
	 Sn68NjHoQJHivUplF/UsXd6R3uUA0LR7Ce/+01oYVT/VcdaqScA1P/dCTwqosWiqEZADN
	 QhkJ9qMwa9KizX+ME0zaK+cTr93luV3ydKVoDwOZU6XkaBwxBCduX5aK5i8hz+5tY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621815;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=3jpZCe6aCB1GT3UY0ZpJke2c584xjOuR2Ssh2oRYJpE=;
	b=Q20MQ/4BieLIoCQ8+pXshvl3bp5jt6Hc42Kc1NxIRsI9lk3m2lN92Cd+dhxsPaEj0K70
	 kg8f3GT/BkcX1T8P3crZ8HXEEW1dKLaYbAWli9npHrQM6FIaTjpr0aQZdj3qM/JJmSJuj
	 ClFcJHnVTj45hl/FCCfl1aGAiWSQ/ukyEKRx2SvL52SJ2HYvkwlXHPeUwk+wQvZ/P5mem
	 l49X/jdhoLAmhhppF0m3CpCaKf6Jr9P9HNmMdTeiRRRscX5oqpduKmkeGwuP6vTn1un+Z
	 ee+MokJ0A9+aSBbb8SHgbkutIME1116j255L/43hE4wzs9vyEuNOIUqPscGlkrAKZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=TLuKh1SC;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=TLuKh1SC;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE3A606A681
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 05:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE3A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=TLuKh1SC;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=TLuKh1SC
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5995137F1F;
	Mon,  7 Dec 2026 05:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796621810; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3jpZCe6aCB1GT3UY0ZpJke2c584xjOuR2Ssh2oRYJpE=;
	b=TLuKh1SCjRzbbjT147ITvZYwAbU7xKMUM+2OHkyNtHOai2uNRVpXoUqlJsJSQqukc5+L2w
	YxdbrMD444srdtgkIpQiTJnEJFwMQnFywWjIiT28difAN5zpsgqrUm8q3VscbH80PmPADh
	fWUjfOyNL39Mkunys5hF2K08BwaKT/M=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=TLuKh1SC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796621810; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3jpZCe6aCB1GT3UY0ZpJke2c584xjOuR2Ssh2oRYJpE=;
	b=TLuKh1SCjRzbbjT147ITvZYwAbU7xKMUM+2OHkyNtHOai2uNRVpXoUqlJsJSQqukc5+L2w
	YxdbrMD444srdtgkIpQiTJnEJFwMQnFywWjIiT28difAN5zpsgqrUm8q3VscbH80PmPADh
	fWUjfOyNL39Mkunys5hF2K08BwaKT/M=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BB113134C6;
	Mon,  7 Dec 2026 05:36:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2YddBfBFFmt6QgAAD6G6ig
	(envelope-from <wqu@suse.com>); Mon, 07 Dec 2026 05:36:48 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Dylan Deng <cucdylandeng@gmail.com>
Subject: [PATCH] btrfs: qgroup: do not leak reserved space for quick_update_accounting()
Date: Mon,  7 Dec 2026 16:06:30 +1030
Message-ID: <ec6d89c8443c906939f472483bfb17027803f39b.1796621784.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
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
	RCPT_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim];
	DKIM_TRACE(0.00)[suse.com:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 5995137F1F

[BUG]
When removing a subvolume qgroup from a parent qgroup while the subvolume
has pending reservations, and the subvolume is not exclusively owned
(aka, has shared extents with other subvolumes), the parent qgroups end
up with qgroup reserved space leaked:

  BTRFS warning (device dm-2 state I): qgroup 1/1 has unreleased space, type 0 rsv 8192

[CAUSE]
The qgroup 0/5 is already assigned to 1/1, and has some shared extents
with other qgroups.

Then the follow sequence happened:

- Buffered write
  Which reserved 8K qgroup space, charged to both 0/5 and 1/1.

- Remove qgroup 0/5 from 1/1

  btrfs_ioctl_qgroup_assign()
  \-btrfs_del_qgroup_relation(@src = 0/5, @dst = 1/1)
    \-__del_qgroup_relation()
      |-del_relation_rb()
      \-quick_update_accounting()
        0/5 has shared extents, so excl != rfer.
        __qgroup_excl_accounting() is skipped, 1/1 keeps the 8K.

  This leaves the 8K qgroup space still reserved to 1/1.

- Qgroup update

  btrfs_commit_transaction()
  \-btrfs_qgroup_account_extents()
    \-btrfs_qgroup_free_refroot(@ref_root = 5)
      \-qgroup_rsv_release()
        Only walks 0/5 and its current parents, 1/1 is not one of them.
        The 8K in 1/1 is leaked.

The opposite can happen for assigning a qgroup to a new parent, which
will underflow the parent's reserved space.

[FIX]
- Always update qgroup reserved space in __qgroup_excl_accounting()
  Only skip the rfer/excl number update if the @src is not exclusively
  owned.

- Always call __qgroup_excl_accounting() in quick_update_accounting()
  So the parent's reserved space are always updated, no matter if we
  will later mark the qgroup inconsistent.

Since we're here, also do some small cleanups:

- Rename __qgroup_excl_accounting() to qgroup_try_excl_accounting()

- Make qgroup_try_excl_accounting() to return void
  As it never returns anything other than 0.

- Update the comments of qgroup_try_excl_accounting()

- Remove the negative return value comment from
  quick_update_accounting()

Reported-by: Dylan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/CAK7HTm+kmxvEK+KAjJ1hA-KHPAP4PncWQ4BMDcsFeZ0wC6ALcg@mail.gmail.com/
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/qgroup.c | 51 +++++++++++++++++++++--------------------------
 1 file changed, 23 insertions(+), 28 deletions(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index ab382f41957f..57a8cf883f33 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1491,27 +1491,26 @@ static void qgroup_iterator_clean(struct list_head *head)
 }
 
 /*
- * The easy accounting, we're updating qgroup relationship whose child qgroup
- * only has exclusive extents.
+ * Try to do the easy accounting.
  *
- * In this case, all exclusive extents will also be exclusive for parent, so
- * excl/rfer just get added/removed.
+ * If the qgroup is exclusively owned (no shared extent with other qgroup), then
+ * parent qgroup(s) only need a quick update on their numbers, and also update
+ * their reserved space.
  *
- * So is qgroup reservation space, which should also be added/removed to
- * parent.
- * Or when child tries to release reservation space, parent will underflow its
- * reservation (for relationship adding case).
+ * Otherwise, only update the parent's reserved space, and skip the number
+ * update, as the caller would soon mark the qgroup numbers inconsistent.
  *
  * Caller should hold fs_info->qgroup_lock.
  */
-static int __qgroup_excl_accounting(struct btrfs_fs_info *fs_info, u64 ref_root,
-				    struct btrfs_qgroup *src, int sign)
+static void qgroup_try_excl_accounting(struct btrfs_fs_info *fs_info,
+				       u64 ref_root, struct btrfs_qgroup *src,
+				       int sign)
 {
 	struct btrfs_qgroup *qgroup;
 	LIST_HEAD(qgroup_list);
 	u64 num_bytes = src->excl;
 	u64 num_bytes_cmpr = src->excl_cmpr;
-	int ret = 0;
+	bool fully_owned = src->rfer == src->excl;
 
 	qgroup = find_qgroup_rb(fs_info, ref_root);
 	if (!qgroup)
@@ -1521,28 +1520,28 @@ static int __qgroup_excl_accounting(struct btrfs_fs_info *fs_info, u64 ref_root,
 	list_for_each_entry(qgroup, &qgroup_list, iterator) {
 		struct btrfs_qgroup_list *glist;
 
-		qgroup->rfer += sign * num_bytes;
-		qgroup->rfer_cmpr += sign * num_bytes_cmpr;
-
-		WARN_ON(sign < 0 && qgroup->excl < num_bytes);
-		WARN_ON(sign < 0 && qgroup->excl_cmpr < num_bytes_cmpr);
-		qgroup->excl += sign * num_bytes;
-		qgroup->excl_cmpr += sign * num_bytes_cmpr;
-
 		if (sign > 0)
 			qgroup_rsv_add_by_qgroup(fs_info, qgroup, src);
 		else
 			qgroup_rsv_release_by_qgroup(fs_info, qgroup, src);
-		qgroup_dirty(fs_info, qgroup);
+
+		if (fully_owned) {
+			qgroup->rfer += sign * num_bytes;
+			qgroup->rfer_cmpr += sign * num_bytes_cmpr;
+
+			WARN_ON(sign < 0 && qgroup->excl < num_bytes);
+			WARN_ON(sign < 0 && qgroup->excl_cmpr < num_bytes_cmpr);
+			qgroup->excl += sign * num_bytes;
+			qgroup->excl_cmpr += sign * num_bytes_cmpr;
+			qgroup_dirty(fs_info, qgroup);
+		}
 
 		/* Append parent qgroups to @qgroup_list. */
 		list_for_each_entry(glist, &qgroup->groups, next_group)
 			qgroup_iterator_add(&qgroup_list, glist->group);
 	}
-	ret = 0;
 out:
 	qgroup_iterator_clean(&qgroup_list);
-	return ret;
 }
 
 
@@ -1555,7 +1554,6 @@ static int __qgroup_excl_accounting(struct btrfs_fs_info *fs_info, u64 ref_root,
  *
  * Return 0 for quick update, return >0 for need to full rescan
  * and mark INCONSISTENT flag.
- * Return < 0 for other error.
  */
 static int quick_update_accounting(struct btrfs_fs_info *fs_info,
 				   u64 src, u64 dst, int sign)
@@ -1566,12 +1564,9 @@ static int quick_update_accounting(struct btrfs_fs_info *fs_info,
 	qgroup = find_qgroup_rb(fs_info, src);
 	if (!qgroup)
 		goto out;
-	if (qgroup->excl == qgroup->rfer) {
-		ret = __qgroup_excl_accounting(fs_info, dst, qgroup, sign);
-		if (ret < 0)
-			goto out;
+	if (qgroup->excl == qgroup->rfer)
 		ret = 0;
-	}
+	qgroup_try_excl_accounting(fs_info, dst, qgroup, sign);
 out:
 	if (ret)
 		qgroup_mark_inconsistent(fs_info,
-- 
2.56.1

