Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325163;
	b=bmMTpm8ak5BgmDqHswC23skvbE1Umf/UahUDpGsfdTDtynWWI4UCIsHnpD7F1L2dlbsh
	 zzJodNQ0wqszaW3UsCqZJkxaWS031hC/9qQZ4rq+6DEnC1MDnMposPSHNdZV27eK8Ps3H
	 ScG0AU6+NwjrDsBQoE/NRAJUFIviqdlSJV87sGwKycoGMSCfc9tYRdpNQmBgdGiAiWIrs
	 iNoS79HtLibzJlxEnd7JFFd5AWBlvr7USo0nnYjsI0FqyODEM++qt2K1cUdL8EW31ZK8+
	 Vx0rl+f93z07ASnhfK8sb3k1qtKacApZ2TaN8/+HhPZPV5WXUITKrRKqgFahg03nTAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325163;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=xnVTS71ezPgoo5pUWhFTZJdmLw8ApmPE8HxQFWHdUGA=;
	b=2CxWskEm6qm4XQVvSS5emLTZwQMQdVYSLkoiEN40nyw2u9ZF0JKJmKDY8+YVvzE3+A2Y
	 G43AUK358qRRq/T2fEjm9W/qDXZN/lez0hnF7F6FZuZ8fUbRl0PiU2tLiAXXeuuGkO5z5
	 yVX1Q2ley0pFkQG37hoSKKi463dCBwXhekREttKxBnOampAOJPRlcZvZnsQYx2FHHC951
	 h/qVJPPTigvGziCPpR22y/7WtWIIR1N9stlGQ22pOBU53HdDepoEvvG1zxbi2Jc2qUnII
	 aTIkTfw6mxq2sZpEztIXrcT+AnZSKinbuCHLQ692Wl4IQPzUNwpWURJcyd1z4bArzmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Z6rHjCIP;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Z6rHjCIP;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8270D606A321
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8270D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Z6rHjCIP;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Z6rHjCIP
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id CB40C2260E
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797325160; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xnVTS71ezPgoo5pUWhFTZJdmLw8ApmPE8HxQFWHdUGA=;
	b=Z6rHjCIPZFTjrcCBhKIACp+i+EUmxJ7rAqrEegff6cUgOJUMj2wXP6v+MXgRb+H1fSaS8A
	JpKT9g0DkHZsLNYPMsKMe68g5/KrJ9KqQJKh6lKnsCwb7/PgoUXMVcCuKtVDMYmJI1xCtN
	gJZjGS0XasHfI7EFQ5wYlzX04AeOCas=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797325160; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xnVTS71ezPgoo5pUWhFTZJdmLw8ApmPE8HxQFWHdUGA=;
	b=Z6rHjCIPZFTjrcCBhKIACp+i+EUmxJ7rAqrEegff6cUgOJUMj2wXP6v+MXgRb+H1fSaS8A
	JpKT9g0DkHZsLNYPMsKMe68g5/KrJ9KqQJKh6lKnsCwb7/PgoUXMVcCuKtVDMYmJI1xCtN
	gJZjGS0XasHfI7EFQ5wYlzX04AeOCas=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A8AF913505
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:19 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id osKcK2MBIWstBQAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:19 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 2/2] btrfs: tree-checker: validate btrfs qgroup relation key
Date: Tue, 15 Dec 2026 19:28:53 +1030
Message-ID: <fb70951398e8d51a2b62f753a7e1c9b2c10f2fa6.1797325049.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797325049.git.wqu@suse.com>
References: <cover.1797325049.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

The validation is pretty simple:

- The item size should be 0

- The qgroupid in key->objectid and key->offset should have different
  levels

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/tree-checker.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 61c2c4b130f9..9bd75638ec38 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -30,6 +30,7 @@
 #include "inode-item.h"
 #include "dir-item.h"
 #include "extent-tree.h"
+#include "qgroup.h"
 
 /*
  * Error message should follow the following format:
@@ -2174,6 +2175,34 @@ static int check_qgroup_status_item(const struct extent_buffer *leaf, int slot)
 	return 0;
 }
 
+static int check_qgroup_relation_item(const struct extent_buffer *leaf,
+				      const struct btrfs_key *key, int slot)
+{
+	const u64 qg1 = key->objectid;
+	const u64 qg2 = key->offset;
+
+	if (unlikely(btrfs_item_size(leaf, slot))) {
+		generic_err(leaf, slot,
+		"invalid qgroup relation item size, has %u expect 0",
+			    btrfs_item_size(leaf, slot));
+		return -EUCLEAN;
+	}
+	/*
+	 * The relation key exist for both src->dst and dst->src.
+	 * So here we only reject level(objectid) == level(offset) case.
+	 */
+	if (unlikely(btrfs_qgroup_level(qg1) == btrfs_qgroup_level(qg2))) {
+		generic_err(leaf, slot,
+		"invalid qgroup relation levels, %hu/%llu and %hu/%llu",
+			    btrfs_qgroup_level(qg1),
+			    btrfs_qgroup_subvolid(qg1),
+			    btrfs_qgroup_level(qg2),
+			    btrfs_qgroup_subvolid(qg2));
+		return -EUCLEAN;
+	}
+	return 0;
+}
+
 static int check_remap_key(const struct extent_buffer *leaf,
 			   const struct btrfs_key *key, int slot)
 {
@@ -2569,6 +2598,9 @@ static enum btrfs_tree_block_status check_leaf_item(struct extent_buffer *leaf,
 	case BTRFS_QGROUP_STATUS_KEY:
 		ret = check_qgroup_status_item(leaf, slot);
 		break;
+	case BTRFS_QGROUP_RELATION_KEY:
+		ret = check_qgroup_relation_item(leaf, key, slot);
+		break;
 	case BTRFS_IDENTITY_REMAP_KEY:
 	case BTRFS_REMAP_KEY:
 	case BTRFS_REMAP_BACKREF_KEY:
-- 
2.56.1

