Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333633;
	b=db0uzjxGZqQiyn97QPQJCMetXs/bUYdr8YKmfxpcKkNiQ/yjevyvIExgdoafiurfqPPl
	 zxc3G3WEJcQmCsiBhjIoTCQUEEiI0n46PHETWOinIkiQWwN5BDXOETDvrGP1I7MuTKC6G
	 HWkEIH/f94eowUVV1GZ9JtwkUtKdqjZl+SgR/s6neCN03SXDLA9FcFSvWxV1QVp96g1EH
	 UF2StR6lj39xjgvuNSxa3ghaSQtf0/FdEgWkklOgey77sjXln23zd86Ug10TOj/YxEg+b
	 zP0zUeEYQsia+WhhtvFMhZ7GoIv1Mk4wGoeaeMquqnQ3bWyvH9BiBcbAioyxz9iHGaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333633;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=CqXmLOkIx6SerI4qWraH9htJoWJrFI0iZELfrnsuFFI=;
	b=itFP6f+ox50lbHxkuz1lfCruktESZj8+qfoPPs/5BFtU0WUetUuec/FQzb7yhz+ATcCb
	 xElAbonlLnqU9nHXs0bMTLml7i5KT/PZPSFRCLB0wfPptINDKQ3XyOJ1Qh1783uuAkQoC
	 sUx9DunnZ3ME+ltqGy13BYwDpz7ZDaG9qd8QmThIxUleGy22ZMYrfuyy0o4QofevoGNeD
	 xhg0CGyXrKlV6g/hCCfsRIXGhCXe0n1yOEvEd9zUs4Y7uwu+IoYg9fvCrg5cVmYy4d/6S
	 r9SiveGr+RB/7L+ZBcoQTUSp8dFU+byrfT3qfecsOadCBZ/OW4EETJvP43yX+bt+WWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Q7c4hg+n;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Q7c4hg+n;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE6C606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 21:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE6C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Q7c4hg+n;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Q7c4hg+n
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2765B33F29;
	Thu,  3 Dec 2026 21:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796333631; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=CqXmLOkIx6SerI4qWraH9htJoWJrFI0iZELfrnsuFFI=;
	b=Q7c4hg+n13USY8Dv4vIHst8RqKNaWgLqxfl6L/uk/6gnnHa8ePQIW+X4jvTH12l7Lr3Cj3
	fDSfEvJT4umWOSs8PtH4j4fi/vL52f86sN5p18j+POXqeQeywycb+frPXV9aDZtKiVeiVt
	x6IC3PqY96YmaEbyiroRa3YMnGQXKfc=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Q7c4hg+n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796333631; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=CqXmLOkIx6SerI4qWraH9htJoWJrFI0iZELfrnsuFFI=;
	b=Q7c4hg+n13USY8Dv4vIHst8RqKNaWgLqxfl6L/uk/6gnnHa8ePQIW+X4jvTH12l7Lr3Cj3
	fDSfEvJT4umWOSs8PtH4j4fi/vL52f86sN5p18j+POXqeQeywycb+frPXV9aDZtKiVeiVt
	x6IC3PqY96YmaEbyiroRa3YMnGQXKfc=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AF36E134F6;
	Thu,  3 Dec 2026 21:33:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 3sidAz3gEWsxTwAAD6G6ig
	(envelope-from <wqu@suse.com>); Thu, 03 Dec 2026 21:33:49 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>
Subject: [PATCH] btrfs: make sure all devices are at least 1MiB sized
Date: Fri,  4 Dec 2026 08:03:23 +1030
Message-ID: <dac7054a9a0cf2a45493cce93254127ce26ae752.1796333597.git.wqu@suse.com>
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
	DKIM_TRACE(0.00)[suse.com:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 2765B33F29

There is a report that total_bytes / 1000 can be zero for corrupted
device item, and lead to divided-by-zero error in
btrfs_dev_replace_progress().

However such obviously corrupted device item should be rejected very
early other than some ad-hoc checks.

Add such size check to tree-checker, so we can detect such problem
early.

The tricky part is zero total_bytes case where btrfs_rm_device() calls
btrfs_shrink_device() with size 0, meaning after all chunks relocated,
the device item will have a zero total bytes committed.
So we still need to accept 0 total_bytes case, but other than that the
total_bytes should be larger than the minimal size.

The minimal size here is 1MiB, which is already smaller than any
practical sizes. Other runtime part already has the same or even larger
checks.

E.g. the minimal size for device resize is 256M. For device add it's the
same 1MiB limit, so this new tree-checker should not lead to false
alerts to existing device management code.

Reported-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Link: https://lore.kernel.org/linux-btrfs/179621415210.2663592.7568004661797615598@skku.edu/
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/tree-checker.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 89eaf7e724a5..fccce615fde0 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -1216,6 +1216,7 @@ static int check_dev_item(struct extent_buffer *leaf,
 {
 	struct btrfs_dev_item *ditem;
 	const u32 item_size = btrfs_item_size(leaf, slot);
+	u64 total_bytes;
 
 	if (unlikely(key->objectid != BTRFS_DEV_ITEMS_OBJECTID)) {
 		dev_item_err(leaf, slot,
@@ -1238,17 +1239,24 @@ static int check_dev_item(struct extent_buffer *leaf,
 		return -EUCLEAN;
 	}
 
+	total_bytes = btrfs_device_total_bytes(leaf, ditem);
 	/*
-	 * For device total_bytes, we don't have reliable way to check it, as
-	 * it can be 0 for device removal. Device size check can only be done
-	 * by dev extents check.
+	 * Total bytes can be zero for device removal.
+	 * But other than that case, the device should be able to hold
+	 * at least the 1M reserved range.
 	 */
-	if (unlikely(btrfs_device_bytes_used(leaf, ditem) >
-		     btrfs_device_total_bytes(leaf, ditem))) {
+	if (unlikely(total_bytes && total_bytes < BTRFS_DEVICE_RANGE_RESERVED)) {
+		dev_item_err(leaf, slot,
+			     "invalid total bytes: have %llu too small",
+			     total_bytes);
+		return -EUCLEAN;
+	}
+
+	if (unlikely(btrfs_device_bytes_used(leaf, ditem) > total_bytes)) {
 		dev_item_err(leaf, slot,
 			     "invalid bytes used: have %llu expect [0, %llu]",
 			     btrfs_device_bytes_used(leaf, ditem),
-			     btrfs_device_total_bytes(leaf, ditem));
+			     total_bytes);
 		return -EUCLEAN;
 	}
 	/*
-- 
2.56.1

