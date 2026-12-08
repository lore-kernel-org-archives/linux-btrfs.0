Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692946;
	b=tAbJoyemMqTI+0/OEiTG6BSI1n8pmybMqQys+T7HCakfDSJrpxoA0XXZXnTGAEXjfssK
	 EuxkRgwz0fAoqGYL+sdOV+SKGnTipCd7gou9hrCVkY6TqzS0pE5hu5jRa1DFoDticADmn
	 e95bpSc0XXh5P2cMi4MS3EVI/Vh5WjX8kVgw5P1vesBMrBuef8uTgEkJI+RdbNj9aUQK/
	 VhYvBkZkZN+sr0ifJGRc/UGSpXRuM8YqzfTqQd+IVoCVu22Sg4xBKS6HAg+Vvtdqd9puK
	 k7zij2zZk8l1bx88KN9dyMCgwrXYdcCDcRNx/F30KTmxYWYM7PM8J0BA7/SBT0qtOsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692946;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=J4ce5fd/cekfQ7LxsWykQ7jDDoADTOpOnl73CUHl1D8=;
	b=cdvXXdZHMbxrFfI8avEZIcoGfsObNTcLqOp4o0JuZWwboxy+D83WxFTwnUmGxAWYACmK
	 tS/dGn3RzSYgdJKhjPPvf9GRpObqWCQ3BR/QxKS0+bz28ln2S60//RGZreXHPS0RTUfBv
	 Op1w7aT2Cs3+4roX9WfyEjyAZR8W8knLgz5JIDRjEjPSJ00pmoHiyOL2tpW0qgg6eSQ4k
	 JH2BC6x2WXZjbSHSG2Do0h/Pmjhijc+NAEeed1zwEkYpuobhbgplr+P2wJ/76dnIR0hwX
	 Y1ofZCl28kaXdK7OX620Fgd7EZq6BeqjN1N+LvrMOi1cnEZskfKcXF1/IhCgL4vRoQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GKcvzQop;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GKcvzQop;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247B2606A338
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 247B2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GKcvzQop;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GKcvzQop
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6670F22582;
	Tue,  8 Dec 2026 01:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796692944; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J4ce5fd/cekfQ7LxsWykQ7jDDoADTOpOnl73CUHl1D8=;
	b=GKcvzQops32dlbVwfnWaIqlkNWrm4GRG67PWkmCb0uUTewDqFZ09V+fZ1plJor5HLHHJqd
	IjbRaEe+oPpOrF+YmKNBjk+BVH74CYb5np/y9yVzyEyIBn4dPqU59bjvD2Q5puTXqODwzj
	r51wvI1GEm+3s0AAuMS3cc8ews+CTdU=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796692944; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J4ce5fd/cekfQ7LxsWykQ7jDDoADTOpOnl73CUHl1D8=;
	b=GKcvzQops32dlbVwfnWaIqlkNWrm4GRG67PWkmCb0uUTewDqFZ09V+fZ1plJor5HLHHJqd
	IjbRaEe+oPpOrF+YmKNBjk+BVH74CYb5np/y9yVzyEyIBn4dPqU59bjvD2Q5puTXqODwzj
	r51wvI1GEm+3s0AAuMS3cc8ews+CTdU=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F319D134C6;
	Tue,  8 Dec 2026 01:22:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id vm2HKcxbF2sdfQAAD6G6ig:T2
	(envelope-from <wqu@suse.com>); Tue, 08 Dec 2026 01:22:22 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH v4 1/3] btrfs: qgroup: do not leak reserved space for quick_update_accounting()
Date: Tue,  8 Dec 2026 11:51:56 +1030
Message-ID: <e8a5b0dbbb021d04b3785ee9a683f0b80676b4a3.1796692866.git.wqu@suse.com>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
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
  owned or the qgroup is already inconsistent.

- Check and pass if the qgroup is fully owned to
  qgroup_try_excl_accounting()

- Always call __qgroup_excl_accounting() in quick_update_accounting()
  So the parent's reserved space are always updated, no matter if we
  will later mark the qgroup inconsistent.

Since we're here, also do some small cleanups:

- Rename __qgroup_excl_accounting() to qgroup_try_excl_accounting()

- Rename @ref_root to @dst_id for the parameter list of
  qgroup_try_excl_accounting()
  To follow the @src qgroup naming.

- Make qgroup_try_excl_accounting() to return void
  As it never returns anything other than 0.

- Update the comments of qgroup_try_excl_accounting()

- Remove the negative return value comment from
  quick_update_accounting()

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/CAK7HTm+kmxvEK+KAjJ1hA-KHPAP4PncWQ4BMDcsFeZ0wC6ALcg@mail.gmail.com/
Tested-by: Yifan Deng <cucdylandeng@gmail.com>
Fixes: 429d6275d501 ("btrfs: qgroup: Fix wrong qgroup reservation update for relationship modification")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/qgroup.c | 56 +++++++++++++++++++++++------------------------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index ab382f41957f..24b54d1e487e 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1491,29 +1491,29 @@ static void qgroup_iterator_clean(struct list_head *head)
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
+ * This is not the case for squota, which never marks qgroups inconsistent, so
+ * the numbers of the parent qgroups are left untouched there.
  *
  * Caller should hold fs_info->qgroup_lock.
  */
-static int __qgroup_excl_accounting(struct btrfs_fs_info *fs_info, u64 ref_root,
-				    struct btrfs_qgroup *src, int sign)
+static void qgroup_try_excl_accounting(struct btrfs_fs_info *fs_info,
+				       u64 dst_id, struct btrfs_qgroup *src,
+				       int sign, bool fully_owned)
 {
 	struct btrfs_qgroup *qgroup;
 	LIST_HEAD(qgroup_list);
 	u64 num_bytes = src->excl;
 	u64 num_bytes_cmpr = src->excl_cmpr;
-	int ret = 0;
 
-	qgroup = find_qgroup_rb(fs_info, ref_root);
+	qgroup = find_qgroup_rb(fs_info, dst_id);
 	if (!qgroup)
 		goto out;
 
@@ -1521,28 +1521,28 @@ static int __qgroup_excl_accounting(struct btrfs_fs_info *fs_info, u64 ref_root,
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
 
 
@@ -1555,23 +1555,23 @@ static int __qgroup_excl_accounting(struct btrfs_fs_info *fs_info, u64 ref_root,
  *
  * Return 0 for quick update, return >0 for need to full rescan
  * and mark INCONSISTENT flag.
- * Return < 0 for other error.
  */
 static int quick_update_accounting(struct btrfs_fs_info *fs_info,
 				   u64 src, u64 dst, int sign)
 {
 	struct btrfs_qgroup *qgroup;
 	int ret = 1;
+	bool fully_owned = false;
 
 	qgroup = find_qgroup_rb(fs_info, src);
 	if (!qgroup)
 		goto out;
-	if (qgroup->excl == qgroup->rfer) {
-		ret = __qgroup_excl_accounting(fs_info, dst, qgroup, sign);
-		if (ret < 0)
-			goto out;
+	if (qgroup->excl == qgroup->rfer &&
+	    !test_bit(BTRFS_QGROUP_RUNTIME_BIT_NO_ACCOUNTING, &fs_info->qgroup_flags)) {
 		ret = 0;
+		fully_owned = true;
 	}
+	qgroup_try_excl_accounting(fs_info, dst, qgroup, sign, fully_owned);
 out:
 	if (ret)
 		qgroup_mark_inconsistent(fs_info,
-- 
2.56.1

