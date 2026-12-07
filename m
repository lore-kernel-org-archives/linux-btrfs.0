Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680443;
	b=0Qe15zQtK6YrKEKKoX13W6DzPTABlH7Q7GAvKW0kBFW6TYe4DpW07WuhZ+XNUCvWVe4z
	 UjR10X2sSRdUToE1JYe1DBsYpo6RNDVYuhWJuVuW+YX8fSAGv+/+B3m9D7bDsGVFtCOBd
	 B496Sonf8qw5Buq4q1zW/TLGHIS6lKyHns+XB3V8PAgumm1ja/UNxBwMWdrF+B/xTmIgA
	 fUleQOyV5pada9LQgThxlrXvny5aco47sHNeX0mdmifCX5siVMBDK0o8TUtFiW2YX8/Ex
	 BeGA6NckCQKUPzdZDF00WLQ3eMy0Og3nk0TJcS3wHU+giUfirAfbp4BVfhFTaQpZhmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680443;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=86ezxYfiHamzv8mTgi0xD/kS5ER2FkPG7MmeROxBYTU=;
	b=mfJpRa2g8v49AQz9NtczKJrftfPVW/zIzxKIGDO30BbGOFNGhAYi6k2koDg3wAN/xEjd
	 OonAYrK/oDTNURNm9UT8kbKzlzUFaRB2YhVRqAoa3CukKd/40YBnsRuOPVlo5xH5z/XKQ
	 luRqUIGyh6f8rsxhgsqinpDBKeKOkcTQmOPRKaH1a8x7876IFCtYxMWmCPDJfSg1GlocC
	 DSxhUW8JYHxPmmpo7BjEi3CLp+JbniEpfhD2W54kzvUwnBzsYsc/dbX1f6z0RCpedwqMg
	 CjmBbB7sVqmQpNyUTPJ42SIqNQrFcka26uurXHd01tiWiioeSEumbwW5FI9h+OSdmVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SVxK0UlQ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SVxK0UlQ;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A162606A336
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 21:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A162606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SVxK0UlQ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SVxK0UlQ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 511081FCA1;
	Mon,  7 Dec 2026 21:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796680441; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=86ezxYfiHamzv8mTgi0xD/kS5ER2FkPG7MmeROxBYTU=;
	b=SVxK0UlQDIv9uG4VuyZ032ab/JUm+L3+NjconYg6C5cfcC+JG5m0eXvwT0f4RDTAwoyJ1L
	mNPs38mgClQatNyPN4OLlFUlaBZLPXRt03Dlv6eqpGJHMOHLPxxIxwq4of025NRBNIbxL4
	5V3BJApGf7N1vBurl1GcPUw2daQ9gaU=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796680441; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=86ezxYfiHamzv8mTgi0xD/kS5ER2FkPG7MmeROxBYTU=;
	b=SVxK0UlQDIv9uG4VuyZ032ab/JUm+L3+NjconYg6C5cfcC+JG5m0eXvwT0f4RDTAwoyJ1L
	mNPs38mgClQatNyPN4OLlFUlaBZLPXRt03Dlv6eqpGJHMOHLPxxIxwq4of025NRBNIbxL4
	5V3BJApGf7N1vBurl1GcPUw2daQ9gaU=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D89A91352B;
	Mon,  7 Dec 2026 21:53:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id p5YXKfEqF2vKLgAAD6G6ig:T4
	(envelope-from <wqu@suse.com>); Mon, 07 Dec 2026 21:53:59 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH v3 3/3] btrfs: qgroup: only allow assigning or removing a childless qgroup
Date: Tue,  8 Dec 2026 08:23:31 +1030
Message-ID: <26355cc9268cee79c9bc8f0dd0cb554c40a92ca9.1796680261.git.wqu@suse.com>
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
Reject assigning or removing a qgroup with -EINVAL if it has any child.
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
subvolume qgroups last.

So the end users should not be affected too much.
There will be an update to the man page for this behavior
change.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/CAK7HTmKFQNTBAD0A4bSaXiw67C0t80VZ8cZ_rB=5qbxDoZzOcQ@mail.gmail.com/
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/qgroup.c | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index 7b252b81d883..917d84f93da9 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1651,6 +1651,25 @@ int btrfs_add_qgroup_relation(struct btrfs_trans_handle *trans, u64 src, u64 dst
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
+	if (!list_empty(&member->members)) {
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
@@ -1712,6 +1731,24 @@ static int __del_qgroup_relation(struct btrfs_trans_handle *trans, u64 src,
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
+	if (found && !list_empty(&member->members)) {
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

