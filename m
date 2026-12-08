Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692950;
	b=TqY81ULeEXCLNQagdlTrnU8kxIwJWCWDbrgn1rOAcZSjS27bMo44e6PsZ4UCWD7g9jB3
	 3ZxR6DuG7+szv/v83xXeABfQCTdWWwPsdcHXUSyZ5DDx0hFZBZWHWihrYJ9NgOjX2xjPN
	 RBPhl4dZYyslv0UlYYaykiQUs88xjIiCeWJ1tQx2ox3gzmqijmh4aoCMXcjML8x2ZtSdq
	 yjFX/Q6pqu3TGFD9UIzeWtYuGGCC3dqpcINyFtfag/pt71S+c3smzUYpLHbHL4Je3B3SV
	 qR7tn0QMFXNStuk5S7qai0hjKRjvf1RE1g0Y43NYgKYFzZ7brGE++VcFdStF62H1GqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692950;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=l2IT0ecm+/6ABEimEXGkRAsnjCe8ym7SEPGdLPRP7+Q=;
	b=K2Jdx84M80rB0uW+se7znjSChN7wOKjHAvIkUh7HHDSy9SH62q4Y3ttSeSs3/eEy3B44
	 rO0ifr/ytqWFi8/2mP+5G3CkHf5SBvSokn6P9iH1ewO8aDts13E8XJlk5/pWOjfPPJBxO
	 0KilD2hxmTTtN30tb2jmNsc4H4F+cm4gd45zI1YtyHzPNPmzTQ6M57MBAohTWRZfpB0Ht
	 eQ+o+OsqzcI2V+adXz1YLT5rYCX2rKAC1QcjWDobentn7PIjgUZYcaHz7itQS39oJEkNT
	 JLKfOFqbXDyUhZQI8HZ8dxfeCZjklGc/7wpy3B9/V9MRZ9OZCTvDTQdnzqR3TWE5djg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=m500Ao0S;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=m500Ao0S;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0946606A33A
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0946606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=m500Ao0S;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=m500Ao0S
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 58CAA1FFB8;
	Tue,  8 Dec 2026 01:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796692948; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l2IT0ecm+/6ABEimEXGkRAsnjCe8ym7SEPGdLPRP7+Q=;
	b=m500Ao0SXvTT1OC0Z3q8e+wWXnp1aGtoF5pMC6fHxo+9hqo23Q4zCeqhxqkGeMhsFPDFtO
	Vyjtf8TuFaVmFvclKSVsqODQkfj9KCZTjYJfvgFf7vsbDBZPjmLLW8KoXmAoYBH2MWrqU5
	QzaMaCxCzHz46jIDjj/MMUE+dvt7cp8=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=m500Ao0S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796692948; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l2IT0ecm+/6ABEimEXGkRAsnjCe8ym7SEPGdLPRP7+Q=;
	b=m500Ao0SXvTT1OC0Z3q8e+wWXnp1aGtoF5pMC6fHxo+9hqo23Q4zCeqhxqkGeMhsFPDFtO
	Vyjtf8TuFaVmFvclKSVsqODQkfj9KCZTjYJfvgFf7vsbDBZPjmLLW8KoXmAoYBH2MWrqU5
	QzaMaCxCzHz46jIDjj/MMUE+dvt7cp8=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E5819134C6;
	Tue,  8 Dec 2026 01:22:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id vm2HKcxbF2sdfQAAD6G6ig:T4
	(envelope-from <wqu@suse.com>); Tue, 08 Dec 2026 01:22:26 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH v4 3/3] btrfs: qgroup: only allow assigning or removing a childless qgroup
Date: Tue,  8 Dec 2026 11:51:58 +1030
Message-ID: <a57a7f2a4e06fdf148223c5c6a38d28f47bb33f3.1796692866.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 58CAA1FFB8
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim,suse.com:email];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.com:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -12.01

[BUG]
If we have the following qgroup layout already:

      /- 1/1 -\
 0/5 -         - 2/1
      \- 1/2

Where qgroup numbers and rsv of 0/5 are already charged into 2/1 through
1/1.  And 1/2 is a parent of 0/5 only.

Then assigning 1/2 to 2/1 will charge 0/5 into 2/1 again, as 1/2 includes
0/5.  If 0/5 has pending reservation, the reserved space of 2/1 is
leaked:

  BTRFS warning (device dm-2 state I): qgroup 2/1 has unreleased space, type 0 rsv 8192

Removing a qgroup from its parent has the same problem: the parent can
release something which is still reachable from another path.

[CAUSE]
qgroup_try_excl_accounting() only skips the parents which @src itself can
already reach.

For a non-subvolume @src (1/2), its child (0/5) can reach the parents
of @dst (2/1) without going through @src.

We have no cheap way to know which part of a non-leaf qgroup is already
included in a parent.  And a rescan only fixes the rfer/excl numbers,
never the in-memory reserved space.

[FIX]
Reject assigning or removing a qgroup with -EINVAL if it has any child
for regular mode.
For squota mode, it's not touched yet, and all problems are
pre-existing, will not be addressed by this series.

A subvolume qgroup (level 0) never has children, so it is not affected.
Removing a qgroup also goes through __del_qgroup_relation(), but that is
only allowed for a qgroup without children.

This rejects more than strictly needed, e.g. assigning the children first,
then the group to its parent is now rejected, even when the result would
be fine.  But multi-level qgroups are rare, and have many corner cases
which are not covered nor tested, so rejecting the risky operation is the
safer choice.

Furthermore, the new restriction can be worked around safely. For
assigning, always assign higher level qgroups first, and assign the
subvolume qgroups last.  For removal, remove the children first.

So the end users should not be affected too much.
There will be an update to the man page for this behavior
change.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/CAK7HTmKFQNTBAD0A4bSaXiw67C0t80VZ8cZ_rB=5qbxDoZzOcQ@mail.gmail.com/
Fixes: 429d6275d501 ("btrfs: qgroup: Fix wrong qgroup reservation update for relationship modification")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/qgroup.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index 9492e52247e2..305ea41b2dd6 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1653,6 +1653,25 @@ int btrfs_add_qgroup_relation(struct btrfs_trans_handle *trans, u64 src, u64 dst
 		}
 	}
 
+	/*
+	 * Only a childless qgroup can be assigned to another qgroup.
+	 *
+	 * Otherwise some parents of @dst may already include part of @src
+	 * through its members, and we have no cheap way to tell.
+	 * And reserved space cannot be fixed by rescan.
+	 *
+	 * A subvolume qgroup (level 0) never has any child, so it is not affected.
+	 */
+	if (!list_empty(&member->members) && btrfs_qgroup_full_accounting(fs_info)) {
+		btrfs_warn(fs_info,
+"unable to assign qgroup %hu/%llu to %hu/%llu, qgroup %hu/%llu already has children",
+			   btrfs_qgroup_level(src), btrfs_qgroup_subvolid(src),
+			   btrfs_qgroup_level(dst), btrfs_qgroup_subvolid(dst),
+			   btrfs_qgroup_level(src), btrfs_qgroup_subvolid(src));
+		ret = -EINVAL;
+		goto out;
+	}
+
 	ret = add_qgroup_relation_item(trans, src, dst);
 	if (ret)
 		goto out;
@@ -1714,6 +1733,25 @@ static int __del_qgroup_relation(struct btrfs_trans_handle *trans, u64 src,
 		}
 	}
 
+	/*
+	 * Same as btrfs_add_qgroup_relation(), only a childless qgroup can be
+	 * removed from its parent.
+	 *
+	 * Otherwise some parents of @dst may still be reachable from the
+	 * members of @src, and must not release the numbers/rsv of @src.
+	 *
+	 * Removing a qgroup also goes through here, but that is only allowed for
+	 * a childless qgroup, so it is not affected.
+	 */
+	if (found && !list_empty(&member->members) &&
+	    btrfs_qgroup_full_accounting(fs_info)) {
+		btrfs_warn(fs_info,
+"unable to remove qgroup %hu/%llu from %hu/%llu, the qgroup still has children",
+			   btrfs_qgroup_level(src), btrfs_qgroup_subvolid(src),
+			   btrfs_qgroup_level(dst), btrfs_qgroup_subvolid(dst));
+		return -EINVAL;
+	}
+
 delete_item:
 	ret = del_qgroup_relation_item(trans, src, dst);
 	if (ret < 0 && ret != -ENOENT)
-- 
2.56.1

