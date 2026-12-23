Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995489;
	b=HAaXCS4rga4AJRQg6V/OsoLbyHlsSltm/enOQ/E4V05Ygdt6lxE5kU983fhNCPP2N1gZ
	 1p6bpLQ7QhFydrQJr/5hE9+rZWxWkF4kN2sJ9/YcpiMKsdTONd8CcWUBSe1d9xzLuNvBd
	 hn7DBYQ0bqTducbENaT7z/4now69rg3W0BC7lZoPQzAcbzBOE3/ba+fi9CNaHr+PZ4eKP
	 2FPOBKRDap4gLCmsh84aVQpVDyDW6OdtlGGJx7wB9wFHhSGSLitjUUOAdmTMlTZRTs4H2
	 xJWkDCmfQVtsZ7ach1UUwCGr271Nuj1HKDEqe6LdAfo0WywqR205AN7qccVHpWVpF7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995489;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:
	 X-Spam-Level;
	bh=2ZuOxyLkYyo8oxlYxwrXfoAwZm6OmjZj/SPccNkT2Xg=;
	b=d4eA/EeGDLjdekbvmA7sW3AtH6mxd+rxV/KmoMyyCcb1vrZzqmZWwdYXVb37dzvkXjiz
	 daTgPssrTB66nwAH7t05Rqd3vINRcMiU8cCGlO/dWCc72KzztMsE0nit23AzY8YvnPTzW
	 ENZ8JbpWg24Ne6L60bGp4cCUlrK/nvAZ8brq0154IuMmds0c+KiuVStKc6frWTBoISVMI
	 g6zTZ/zilg9p2l12pxQwhnq52CZ8D2DtwkRKN3Jo6e8mX791KqlFkEiXR1CtoTP9IPcP7
	 R3SRBuD1Bg2L5aw3EaRd0V7fQ0UaDLmt3DLcu+BfDxBKYstA8vcoFFwTfFoVF8jeLHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=byQhfjy+;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=byQhfjy+;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172FF606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=byQhfjy+;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=byQhfjy+
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1D6E222050
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797995487; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=2ZuOxyLkYyo8oxlYxwrXfoAwZm6OmjZj/SPccNkT2Xg=;
	b=byQhfjy+hyBw+xQ2H+FNgDe8EzN3xYj8veWW9O3a6nwFDksZvG6IDmcAeOd4LZCnVwwDr9
	5jFYMhiCfPzHw3GR9W3M1Zt8XWvJ8YLXWUOwn/+BEIZGs9+9xdPgKQQDHpeK3rt0ah4Lcr
	C90xst8wbNngbw8Ghv6FCNc3GKwL2Vo=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797995487; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=2ZuOxyLkYyo8oxlYxwrXfoAwZm6OmjZj/SPccNkT2Xg=;
	b=byQhfjy+hyBw+xQ2H+FNgDe8EzN3xYj8veWW9O3a6nwFDksZvG6IDmcAeOd4LZCnVwwDr9
	5jFYMhiCfPzHw3GR9W3M1Zt8XWvJ8YLXWUOwn/+BEIZGs9+9xdPgKQQDHpeK3rt0ah4Lcr
	C90xst8wbNngbw8Ghv6FCNc3GKwL2Vo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EB1EE134E6
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:11:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +31wEt07K2urOAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:11:25 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: tree-checker: reject devid 0 in device item and chunk stripes
Date: Wed, 23 Dec 2026 13:41:07 +1030
Message-ID: <c49225f9897ce4f757799b0c2077ec0973abea97.1797995461.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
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
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

Devid 0 (BTRFS_DEV_REPLACE_DEVID) should never show up in tree blocks,
except dev stat item.

Devid 0 is the replace target device, so old data will be written into
that device and new writes into the source device will also be
duplicated into devid 0.

After replace is finished, the target device will be updated to use the
same devid as the source, so there should be no dedicated items for
devid 0.

Reject such devid 0 from the following items:

- Device item

- Chunk stripes

The only exception is the dev stat item, which can be created if there
is any IO error during replace.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/tree-checker.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 8a5135af2fc5..c588d02a5f82 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -970,6 +970,14 @@ static bool valid_stripes(const struct extent_buffer *leaf,
 			  const struct btrfs_chunk *chunk,
 			  u64 type, u16 num_stripes)
 {
+	/* Make sure no devid 0 is in the chunk map. */
+	for (int i = 0; i < num_stripes; i++) {
+		u64 devid = get_stripe_devid(leaf, chunk, i);
+
+		if (unlikely(devid == BTRFS_DEV_REPLACE_DEVID))
+			return false;
+	}
+
 	/* Dup stripes should be on the same device. */
 	if (type & BTRFS_BLOCK_GROUP_DUP)
 		return get_stripe_devid(leaf, chunk, 0) ==
@@ -1290,6 +1298,14 @@ static int check_dev_item(struct extent_buffer *leaf,
 		return -EUCLEAN;
 	}
 
+	/* Replace target device should never exist in chunk tree. */
+	if (unlikely(key->offset == BTRFS_DEV_REPLACE_DEVID)) {
+		dev_item_err(leaf, slot,
+			     "devid %llu should not exist in any tree",
+			     BTRFS_DEV_REPLACE_DEVID);
+		return -EUCLEAN;
+	}
+
 	/*
 	 * For device total_bytes, we don't have reliable way to check it, as
 	 * it can be 0 for device removal. Device size check can only be done
-- 
2.98.0

