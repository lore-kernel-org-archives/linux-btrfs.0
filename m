Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545126;
	b=Y/S1jy9a9gF6OvczTYWC6YbR/rLzzjrk8N2jnYL7xTu5KSpT1su22VIKVwHp4YQE6GdM
	 TJlSN8NJq635/u+b9/1++RZB3D2zEZ/MRosG+D1QZjjC1hZaYLvNxTiPVC+oJirTldymt
	 B2lkrpf1TxRUJcM40VORyKg75kWblrhk9GoSb8NNQYfTAxhpRRs/NIAWeyRSa/F0P7e/r
	 VjQS3fscnzqXHw5GCgn0+GNu8px4eILkAI8ASVWTBr8ZV3dlz9tmbLKCfsJxTfjfJg3iy
	 soQAGBHSmsYeMlzyaw/UYRk6B1F2y79vEGGyVNVKQtffYwiZ7xSyxt1dbuvgfSOfXIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545126;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=3B2YmhZFVbV+ViS5pZxPE3+PvBYoVx02U9bcY+ZipS4=;
	b=Jz9y3r2zZSQvtHvqQJDREnJJyD9qiyamDaL4JnkJjEl8NjlKWTlS+2yoBkfg5769yLWC
	 3ufQ/1emJd88jsNHMybyqEoNaKpt40P1VluW1N0SPD2k0eNlI4g5cPmpXXP9Escz2oYIt
	 yWyj0qBPuygmoZZva2o/qRKOo1dkVNNoA/vm/gV7uTamta2mUwHDIA0lkOg+vnBFC7Zbv
	 ywXF7n2nLi2AQjIS6PCWulfhB2zILJXy0KNZx/aUcZQT7Zju5aE0lUMFx1d49rR/UCgbw
	 cpID/VQYAznm3AdUPUtOoR/ebGGu1tThCb6k6O255un0h+n8tcTvLJj685s9/t65V1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=skZ9ToVb;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=skZ9ToVb;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B582E606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B582E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=skZ9ToVb;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=skZ9ToVb
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A6A3C1F863
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797545123; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3B2YmhZFVbV+ViS5pZxPE3+PvBYoVx02U9bcY+ZipS4=;
	b=skZ9ToVbG+FJxFfaIefiS89SF8259xkEDKBax129+rJkiHgf4wJP9S+5kNJhxkXFPlqO4I
	bEzdHiLn6VXRfTT1XqkbbRFuIGbG0SjWcE9aOh7AUdRJnd7idl+2XEHXCU3SEwYvjTaowX
	Q9DUjcb5J5P2gpwEuXJLAlagVuW2cv0=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=skZ9ToVb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797545123; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3B2YmhZFVbV+ViS5pZxPE3+PvBYoVx02U9bcY+ZipS4=;
	b=skZ9ToVbG+FJxFfaIefiS89SF8259xkEDKBax129+rJkiHgf4wJP9S+5kNJhxkXFPlqO4I
	bEzdHiLn6VXRfTT1XqkbbRFuIGbG0SjWcE9aOh7AUdRJnd7idl+2XEHXCU3SEwYvjTaowX
	Q9DUjcb5J5P2gpwEuXJLAlagVuW2cv0=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 98B5B13408
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:05:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id mYiIOaFcJGumWAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:05:22 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: tree-checker: validate char/blk/fifo/sock files' size
Date: Fri, 18 Dec 2026 08:35:03 +1030
Message-ID: <73144e398669557d0dcc21c415c8d20615ed1db1.1797545101.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: A6A3C1F863
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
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
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

For char/blk/fifo/sock files, they should not have any on-disk file
extents, thus their size and nbytes should all be zero.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/tree-checker.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 6ad9fbe7bfdd..bc7dd624f4d3 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -1373,6 +1373,17 @@ static int check_inode_item(struct extent_buffer *leaf,
 			return -EUCLEAN;
 		}
 	}
+
+	if (unlikely((S_ISCHR(mode) || S_ISBLK(mode) || S_ISFIFO(mode) || S_ISSOCK(mode)) &&
+		     (btrfs_inode_size(leaf, iitem) != 0 ||
+		      btrfs_inode_nbytes(leaf, iitem) != 0))) {
+		inode_item_err(leaf, slot,
+"invalid inode size and nbytes: size %llu nbytes %llu expect 0 for char/blk/fifo/sock files",
+			       btrfs_inode_size(leaf, iitem),
+			       btrfs_inode_nbytes(leaf, iitem));
+		return -EUCLEAN;
+	}
+
 	if (unlikely(S_ISDIR(mode) && btrfs_inode_nlink(leaf, iitem) > 1)) {
 		inode_item_err(leaf, slot,
 		       "invalid nlink: has %u expect no more than 1 for dir",
-- 
2.56.1

