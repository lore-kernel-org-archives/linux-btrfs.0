Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691352;
	b=t48Tw2TcBsKDXpsXQXrhJ89Fw36doG+2UN85TVaR/aBUrTJcNjqNbTFJVTgLwwSW7rw3
	 M1V+ElZk2xGjNjZ62kbPuG3LczN0vtl4tZg14WcUlnanHhFAB3HPkq7YwlyVX9BHZpfdR
	 6m3B1yaqPZW/q2wFRgYOqvEMHY1KyIVuuLicDfS6Wn/Sk6sfyfeZWsErjZZn37rbo9YQb
	 tiREUZ9/65ZlmxcRJY4ZPid20dsdNMeK5vGyIdCyLvGYoO9T32RFxuVg3f9ImrLk/+hHy
	 7Lyp/xQqk/0MdhXwuYoSlVJ36kJN6nTR+8j9n5m18V4G05RI+QRg0+xhes5m7olazbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691352;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=a0KusLXENM2J1DWgCwxYeCFpKsOfOCe9N76ZEN0QucQ=;
	b=ukeXkMFFf/PgIjJFg12Phl+h0Uqz5nWgwj4ISAWK4P+UzVvS2FXzCDjq9FZ9KMgB/lbJ
	 B6bO1Y4tRLVDdUnf4oMjCu3NlNfQiYgpOB9kqjlB0quESDbwhKiVojvakMc63YvXDxrd+
	 kro+/zbHqGGNBnwe8+Y40em4WmcwpOVSXodk8DBqMd+n0+MDM05kN2MI+SlT0yZc7l2nv
	 +WD22hA1ngsArqDC0ictdF+HBo9I5Knb2NDSjTBecnmWrwP3RB0kb63x3cJTgoOdJC9p4
	 C81MMcKwTdae7A2RKnHgbL2dyc0l2It+wU4MF3rOby4gaw//HCT24jWSej46ZhfsSHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=P3UWC3K7;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=P3UWC3K7;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E728C606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 00:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E728C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=P3UWC3K7;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=P3UWC3K7
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B36C522370;
	Tue,  8 Dec 2026 00:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796691349; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=a0KusLXENM2J1DWgCwxYeCFpKsOfOCe9N76ZEN0QucQ=;
	b=P3UWC3K70IWxF/S63fAINujRiBZKQIrwULd494tlO7NIiLqo35VKp9BZXeKKoX47OFBMIj
	qaFzg7+w8eFUXqa7RODox0773mwmo/R4yLcDCBSsRc2/k4jCmiUcMeRk7AjwhwrGAXIL97
	IZo26W1ZiVWvsoUSRRJr67trdUX81aY=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796691349; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=a0KusLXENM2J1DWgCwxYeCFpKsOfOCe9N76ZEN0QucQ=;
	b=P3UWC3K70IWxF/S63fAINujRiBZKQIrwULd494tlO7NIiLqo35VKp9BZXeKKoX47OFBMIj
	qaFzg7+w8eFUXqa7RODox0773mwmo/R4yLcDCBSsRc2/k4jCmiUcMeRk7AjwhwrGAXIL97
	IZo26W1ZiVWvsoUSRRJr67trdUX81aY=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 42A72134C6;
	Tue,  8 Dec 2026 00:55:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4dxrJJNVF2slYgAAD6G6ig
	(envelope-from <wqu@suse.com>); Tue, 08 Dec 2026 00:55:47 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Piyus Kedia <piyus@iiitd.ac.in>
Subject: [PATCH] btrfs: tree-checker: ensure chunk stripes layout matches the profile
Date: Tue,  8 Dec 2026 11:25:29 +1030
Message-ID: <350846decc0347590653eb56ecffede712aedfb1.1796691328.git.wqu@suse.com>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.80

For multi-stripe profiles (everything other than SINGLE), they all have
some requirements on where the stripe can land:

- For DUP, all stripes should be on the same device

- For RAID*, all stripes should be on different devices

Add such check to tree-checker, so that we can reject stupid chunk
layout, e.g. RAID1C3 with all stripes on the same device.

Reported-by: Piyus Kedia <piyus@iiitd.ac.in>
Link: https://lore.kernel.org/linux-btrfs/20261207140632.2586581-1-piyus@iiitd.ac.in/
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/accessors.h    |  4 ++--
 fs/btrfs/tree-checker.c | 47 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 49 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/accessors.h b/fs/btrfs/accessors.h
index 8938357fcb40..4f35c46bf1a1 100644
--- a/fs/btrfs/accessors.h
+++ b/fs/btrfs/accessors.h
@@ -187,7 +187,7 @@ BTRFS_SETGET_STACK_FUNCS(stack_chunk_sub_stripes, struct btrfs_chunk,
 BTRFS_SETGET_STACK_FUNCS(stack_stripe_devid, struct btrfs_stripe, devid, 64);
 BTRFS_SETGET_STACK_FUNCS(stack_stripe_offset, struct btrfs_stripe, offset, 64);
 
-static inline struct btrfs_stripe *btrfs_stripe_nr(struct btrfs_chunk *c, int nr)
+static inline struct btrfs_stripe *btrfs_stripe_nr(const struct btrfs_chunk *c, int nr)
 {
 	unsigned long offset = (unsigned long)c;
 
@@ -215,7 +215,7 @@ static inline void btrfs_set_stripe_offset_nr(struct extent_buffer *eb,
 }
 
 static inline u64 btrfs_stripe_devid_nr(const struct extent_buffer *eb,
-					 struct btrfs_chunk *c, int nr)
+					const struct btrfs_chunk *c, int nr)
 {
 	return btrfs_stripe_devid(eb, btrfs_stripe_nr(c, nr));
 }
diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 89eaf7e724a5..4c559bedf273 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -956,6 +956,48 @@ static bool valid_stripe_count(u64 profile, u16 num_stripes, u16 sub_stripes)
 	}
 }
 
+static u64 get_stripe_devid(const struct extent_buffer *leaf,
+			    const struct btrfs_chunk *chunk,
+			    u16 stripe_nr)
+{
+	if (leaf)
+		return btrfs_stripe_devid_nr(leaf, chunk, stripe_nr);
+	return btrfs_stack_stripe_devid(btrfs_stripe_nr(chunk, stripe_nr));
+}
+
+static bool valid_stripes(const struct extent_buffer *leaf,
+			  const struct btrfs_chunk *chunk,
+			  u64 type, u16 num_stripes)
+{
+	/* Dup stripes should be on the same device. */
+	if (type & BTRFS_BLOCK_GROUP_DUP)
+		return get_stripe_devid(leaf, chunk, 0) ==
+		       get_stripe_devid(leaf, chunk, 1);
+
+	/*
+	 * Other multi-device raid profiles should all have their stripes
+	 * on different devices.
+	 */
+	if (type & (BTRFS_BLOCK_GROUP_RAID0 |
+		    BTRFS_BLOCK_GROUP_RAID56_MASK |
+		    BTRFS_BLOCK_GROUP_RAID1_MASK |
+		    BTRFS_BLOCK_GROUP_RAID10)) {
+		for (int cur = 0; cur < num_stripes; cur++) {
+			const u64 cur_devid =
+				get_stripe_devid(leaf, chunk, cur);
+
+			for (int prev = 0; prev < cur; prev++) {
+				const u64 prev_devid =
+					get_stripe_devid(leaf, chunk, prev);
+
+				if (prev_devid == cur_devid)
+					return false;
+			}
+		}
+	}
+	return true;
+}
+
 /*
  * The common chunk check which could also work on super block sys chunk array.
  *
@@ -1143,6 +1185,11 @@ int btrfs_check_chunk_valid(const struct btrfs_fs_info *fs_info,
 			type & BTRFS_BLOCK_GROUP_PROFILE_MASK);
 		return -EUCLEAN;
 	}
+	if (unlikely(!remapped && !valid_stripes(leaf, chunk, type, num_stripes))) {
+		chunk_err(fs_info, leaf, chunk, logical,
+			  "invalid stripe(s) found for type 0x%llx", type);
+		return -EUCLEAN;
+	}
 
 	return 0;
 }
-- 
2.56.1

