Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321579;
	b=qqxLk+WwEirdvi6NnFiH338heC27no0VK/cOQIhl/0UKmu9nG0iMheoG0szaNIK0e9Ov
	 TyMu+VsfjrPDdwsR+ihNhPemOm58pROY+Ic/PP3tLFS3lhJxACRXTwNC6Kx3usu2Ns/rr
	 n7IpmckNfJmMMgRBSi1EQtPUBq+EVNg6MkS1VxanfNy27W+SR+fRPM+UKKzNXHkzsaqZM
	 xQtYhiQEQdGdEJO89T9WQtQeLoJRh2eUg8+p99RGiEZJ3taxGBqAtwc2+j6cDu9tfk26f
	 W4Q2grWTRlo3eV7YERdARHlVGxPEhE8vUSLe5h3mnByfqUOZwBRbBRK8yA5lOn2r2xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321579;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=5bLYh4HWrMIS6FvsJVkPb/W534f/lzOh3A/xJ86eG0A=;
	b=NksK8JnqnHBnpZQFrwTf9P7CjlWNL+pWaUO3ljOCvT8irsJjTvWuTLbnng3ICrwS89DA
	 evaP3YrxGzs3NMGStcwwwXGaGCe4VcP+oyP1tP9+EuX+bIuaZeUQhH/0mlZkAHs4/cdka
	 arGErXbD/g3Yh5jv8CJR+Y/768nHCaBKAF4SkltDkFUsqG/k6f/bbJ3EGlzBnXw4XbXTL
	 pL+SPDg1dvAnFKKBsnMVr/M5K5xWaHUJfdcpdMGuyscSOuzq02e/s//5WXPy0vuxDljdC
	 IzpBfjhzHajmJTQctDZdoTGnERSw2Dz/C1oCZ1EOs3pcAaxK+Iwx2W1fdLKkLhb6MKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=j0s+apZg;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=j0s+apZg;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A45606A321
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A45606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=j0s+apZg;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=j0s+apZg
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0607421E72
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797321577; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5bLYh4HWrMIS6FvsJVkPb/W534f/lzOh3A/xJ86eG0A=;
	b=j0s+apZgPiPeFo9fcFeQ91rFifFmg0p2ziLarHz2EKsf6I+0Op4eVTtq29/xTZOwm1zVCo
	b04ZJi2/0N9kOjyxyQmEBZ1TRqcFRG9+8OTtOvxVClvRr3LUi1HZ78eiv283hm1NGa8z6A
	/LACrePeUlz1BIP6E52Hd+h4H4DRm0Q=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=j0s+apZg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797321577; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5bLYh4HWrMIS6FvsJVkPb/W534f/lzOh3A/xJ86eG0A=;
	b=j0s+apZgPiPeFo9fcFeQ91rFifFmg0p2ziLarHz2EKsf6I+0Op4eVTtq29/xTZOwm1zVCo
	b04ZJi2/0N9kOjyxyQmEBZ1TRqcFRG9+8OTtOvxVClvRr3LUi1HZ78eiv283hm1NGa8z6A
	/LACrePeUlz1BIP6E52Hd+h4H4DRm0Q=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CCFD513408
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:35 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /IjpLmPzIGsXSQAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:35 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 2/2] btrfs: tree-checker: validate btrfs qgroup relation key
Date: Tue, 15 Dec 2026 18:29:09 +1030
Message-ID: <b2e60536692b86c0babe87af9db5cc02d23a4d81.1797321482.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797321482.git.wqu@suse.com>
References: <cover.1797321482.git.wqu@suse.com>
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
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim,suse.com:email];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 0607421E72
X-Spam-Flag: NO

The validation is pretty simple:

- The item size should be 0

- The qgroupid in key->objectid and key->offset should have different
  levels

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/tree-checker.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 61c2c4b130f9..99f9df70fc51 100644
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
+	if (unlikely(btrfs_qgroup_level(qg1) == btrfs_qgroup_level(qg1))) {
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

