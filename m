Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680441;
	b=VCn7CVyAXL60uBWGIJtPxRf7Fauw9iVljkt1nbyK70O3w4SLdB7+M9/Liw44OXxvOmCW
	 ZMwarQbz3VICy0DXVBRTm1qvxmEhrm2/oLwClmeSqWKddnERhyjX45G1cA0BWoPYIKEv6
	 Lqbi4Ae0NQToPa62M8dhAbtYTVe7pKjYXx/Z85K7C+piMgvzLEfyx21j+hgLFwA2osODW
	 UGgJWWbcfBkgz52Re7TJ3Nawv1cNZ1Cx17VugVmSF364EYduoyNldTGzeIrl9arkvY6H8
	 u3rRRrBrmeghl4syNisSNfx9y+50L2/jK7VOwYhCIG7qWOcZ2UjT1vG0WoTnkIKYmjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680441;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=1zJjizTkHhZLrjTt7r88/OwHbAahRnKRI3qmt4Z9c+k=;
	b=G8JrRHbmPd1pv3z9NDthSjVheG62gEOjOxHF2pPiejwRm1sH6tiYGPBF3fxe2io7FfZj
	 Aicpavm6Egkok0t25/4euJLEP6OglWvT96JLc4cNQ7f+HAwPlVpyjVpCs7/cRJGSc2vut
	 sChyQQGmEAeigQ2cQkdDYmsMtsRVhJaWeO49DejpnX0dPa2+WEs+x3QwytVZSZ8xqG+vr
	 jast/sXmIFL6ZwxLfaaD2JWD6fSs5zcMYTpfpkU1SDECyA5VD628bTtw1kPyZ3n8NlGE+
	 diIAUPgMsKB6OLikFNpnlEe3+9KKwEvi8NrO5ffPPkzD87Iokrxj+aCUx/MZPJPbSDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cZL53hkd;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cZL53hkd;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F9F606A336
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 21:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F9F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cZL53hkd;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cZL53hkd
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5580222AC1;
	Mon,  7 Dec 2026 21:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796680439; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1zJjizTkHhZLrjTt7r88/OwHbAahRnKRI3qmt4Z9c+k=;
	b=cZL53hkdbQ/SpPqYbfHqtNSSnqBNyvMurb1/cerbPGfZgNHDy+MALd8pI8JuZHCLq4ydC4
	i6IAQCa9pk2Gei6xJBaIn1t/++h8bnGHt4cxr4LYOwaXYCYRJlA6w8i/FqzlLsBoHK3EhH
	NxXcbwfrIzVctIMlPPh2bsFlXqzrCWo=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796680439; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1zJjizTkHhZLrjTt7r88/OwHbAahRnKRI3qmt4Z9c+k=;
	b=cZL53hkdbQ/SpPqYbfHqtNSSnqBNyvMurb1/cerbPGfZgNHDy+MALd8pI8JuZHCLq4ydC4
	i6IAQCa9pk2Gei6xJBaIn1t/++h8bnGHt4cxr4LYOwaXYCYRJlA6w8i/FqzlLsBoHK3EhH
	NxXcbwfrIzVctIMlPPh2bsFlXqzrCWo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E387F1352B;
	Mon,  7 Dec 2026 21:53:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id p5YXKfEqF2vKLgAAD6G6ig:T3
	(envelope-from <wqu@suse.com>); Mon, 07 Dec 2026 21:53:57 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH v3 2/3] btrfs: qgroup: do not account twice for qgroups already reachable from the child
Date: Tue,  8 Dec 2026 08:23:30 +1030
Message-ID: <1ca0a28bfebe13934e93ebf6cb4608c496ead04a.1796680261.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796680261.git.wqu@suse.com>
References: <cover.1796680261.git.wqu@suse.com>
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
X-Spam-Level: 
X-Spam-Flag: NO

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

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/CAK7HTmKFQNTBAD0A4bSaXiw67C0t80VZ8cZ_rB=5qbxDoZzOcQ@mail.gmail.com/
Fixes: 429d6275d501 ("btrfs: qgroup: Fix wrong qgroup reservation update for relationship modification")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/qgroup.c | 57 ++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 44 insertions(+), 13 deletions(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index e3a9857e2e9e..7b252b81d883 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1506,22 +1506,55 @@ static void qgroup_try_excl_accounting(struct btrfs_fs_info *fs_info,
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
 	bool fully_owned = src->rfer == src->excl &&
 			   !test_bit(BTRFS_QGROUP_STATUS_BIT_INCONSISTENT,
 				     &fs_info->qgroup_flags);
 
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
@@ -1538,20 +1571,18 @@ static void qgroup_try_excl_accounting(struct btrfs_fs_info *fs_info,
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

