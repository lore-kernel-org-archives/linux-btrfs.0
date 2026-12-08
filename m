Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693241;
	b=IMJtyqpMR6r0plho7M7WVNef/QPMd3YvwY6vkRI8KOV7NcAqJoIWu5nXkdglnbF7Bih5
	 +yKi+zP0VAWm5Ugi12ES0CSZcFGfoQW72M3iaMjtiC9CBcdInemSWHVmVnsFTMa4i+MUp
	 acAZ8pQPpz8gsLSYnBa5xcYSrtuJsjH8ptxH4XTgwXU8CiMHseL7MF6k19m5HsN892qMr
	 PsudCBwMGfJWOaPoPUemKIlyvzqduf4JEo01kJ+2TkHqd2U5bSaTViO4LjsqhyfuOZWJ2
	 CneAqYh3DhDYeZYAbQYFPr3OWFttA0no0388x5RCnEbeCkQTt6lxwvPI+UPdtm6prKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693241;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=m+U/w31VsU+9DuzxP8kcHsYx+5VUmrjc4cvzotVJwmc=;
	b=b9jg6L5Nsc0tQVVlLbCtNC+9q7W9xNgJK50S4rUgiH+W9Jk5W/P604DCfOCaM7OA3Ymj
	 pNDGFjlpF8szHzZF8hXJVQ52TCmw6LG066JWZnbqxHDwb5+fg1sM3yWysv1o3WpQj7rwx
	 EegoSYqYOodXcp48BQZS2aQbFJakGio865uARslhK4pyCCqI5f2OA57D/TjHQ6wgPrJ93
	 XJMpLaqUBNX3nmzwO7Eiz1r6uJZ4nW0iqT7zm0pE9QtMBurMWkZaT4g9fHWIFX3tfkcVa
	 BA8vLcjl4PnevtLJ3ucdDX4Bxkfr8vvGrrp1jdNJy7jw0WBmO5ycW2Cj7g0eQpt2/0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KN0Z0vMz;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iAWEhGcO;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250EC606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KN0Z0vMz;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iAWEhGcO
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 27F7B2287A;
	Tue,  8 Dec 2026 01:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796693239; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=m+U/w31VsU+9DuzxP8kcHsYx+5VUmrjc4cvzotVJwmc=;
	b=KN0Z0vMz+94rezd1LB1KvX5DSQj0C0M7XntAi3wyamPS45o8oFCK2SzBIhVp8u12uDnYKv
	AsZHWWioDj/LsG7Pr0FiGW6TC83wt2ixZpv4jd/MsfmS5XlSoGKFC2iAuExQCYkCoIL+dK
	jCb44MNj4701y7Q2R82rAwqx8lpTCwQ=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=iAWEhGcO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796693238; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=m+U/w31VsU+9DuzxP8kcHsYx+5VUmrjc4cvzotVJwmc=;
	b=iAWEhGcOG9NKmkr3sXPSIyWw2gtX0s8T7ZegXz15asyul6qGSUSOsl5QAEyxJOpnSQVUkY
	M86EmFwEv3/hd83lGGuh4Le67Jj6r8AyvSitRjBe2lKtwQtG+lOFYpPkf4jdWQhcOs219L
	35vl6gMgtIb62dvl+fHJl+GyIG2asKs=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AD592134C6;
	Tue,  8 Dec 2026 01:27:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id f2nEAvRcF2vwAgAAD6G6ig
	(envelope-from <wqu@suse.com>); Tue, 08 Dec 2026 01:27:16 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Piyus Kedia <piyus@iiitd.ac.in>
Subject: [PATCH v2] btrfs: tree-checker: ensure chunk stripes layout matches the profile
Date: Tue,  8 Dec 2026 11:56:58 +1030
Message-ID: <06241ebabae1513e11304ed0f4f1c5f191dea5f9.1796693183.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 27F7B2287A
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
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,iiitd.ac.in:email,suse.com:dkim,suse.com:email]
X-Spam-Score: -12.01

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
Changelog:
v2:
- Fix the condition before calling valid_stripes()
  As partially remapped chunks can still have stripes, but will skip the
  valid_stripes() checks.

  Change the check to "num_stripes" so that partially remapped chunks
  will still go through the devid checks.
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
index 89eaf7e724a5..eee3c089129d 100644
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
+	if (unlikely(num_stripes && !valid_stripes(leaf, chunk, type, num_stripes))) {
+		chunk_err(fs_info, leaf, chunk, logical,
+			  "invalid stripe(s) found for type 0x%llx", type);
+		return -EUCLEAN;
+	}
 
 	return 0;
 }
-- 
2.56.1

