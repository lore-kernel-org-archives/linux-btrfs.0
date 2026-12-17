Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546549;
	b=UGLXkqS/SchY+yJHEAHHkXdmqmsyrVu5y2+ZinMSF7CA7TtNJb0TH3KwuyhkTMO8V6v7
	 2y/ZWGQI+BsQCXNNPTzPfa8uuuhlGttA3K3fqT4YndefLx7lCBh9tkqAseeA7nHS5ec/t
	 w1th0vMrHsJM7HKZl2daSuhxS7NdjNnQSU1Qv4onohpCzUPTvOZUWL2FllgOypFr1TOvc
	 TSJli2EvnnzzmkeF3lIwQNHmF06NFEYLRnYg9XA3L7EVbl2xE3zs8L42dfDhSS29kWcJm
	 l2IeIUHMDOYstUMmyLQtRYiNpIp7SDgWzYe2DPpnHdW1G1kdXkmjxlMgU4J2dQlK+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546549;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=P8ej6kyVKrTdrluKHUS1w5Qynm9n0TYoBVVmnVHYuMk=;
	b=hV29934wFKQPIJa013liBGauEbU0UYDdx/oNJdlC2cZeUy6cvMBgFiG6R6aCNql9/k0r
	 d0KX8/c/ePar97oNLo2xhmr91yb9pNgGg662ZikaUUPJSknAIVdyLgi4FHjcndK4umzEH
	 Ivps09lDAQmfsD5qVSzn6Jb2ZIzbwCYQtOb/5hjDeuPESvBJfzh1qoIifQJVPoE0KjBrp
	 Tvy1MBuWnSo71aIbITrAZcfYEUj0tWRVbMrfihRMxAVPd1ey6yrw5TKxHufB5m4xSDc/D
	 X9MnZ8mqaicNOPM49Ygti7gaN1EANjqDHjer5FqDin+/VJwYF+voVp9NYTMKj9WS6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jYIQVa0a;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jYIQVa0a;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22DA606A68A
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22DA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jYIQVa0a;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jYIQVa0a
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C56971FAC9
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797546544; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=P8ej6kyVKrTdrluKHUS1w5Qynm9n0TYoBVVmnVHYuMk=;
	b=jYIQVa0agXRMkKPYRCFD0zHxC10tYIX3i635hvGaOoTYmaCTToV0r5uRnux88l4nGi4iJ+
	0h4JVv0wMfCqJtaKz8cFIYL2c7J2xb7a4DbfJOJJO2Ixv6kQuEPsFiT/5T7fA45JOLNnuJ
	zyLCq3b4bKq7zWDb2NyYKj9wQcFhe4c=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797546544; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=P8ej6kyVKrTdrluKHUS1w5Qynm9n0TYoBVVmnVHYuMk=;
	b=jYIQVa0agXRMkKPYRCFD0zHxC10tYIX3i635hvGaOoTYmaCTToV0r5uRnux88l4nGi4iJ+
	0h4JVv0wMfCqJtaKz8cFIYL2c7J2xb7a4DbfJOJJO2Ixv6kQuEPsFiT/5T7fA45JOLNnuJ
	zyLCq3b4bKq7zWDb2NyYKj9wQcFhe4c=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BA12913408
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:29:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id qndQBi9iJGs7bwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 22:29:03 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: tree-checker: validate char/blk/fifo/sock files' size
Date: Fri, 18 Dec 2026 08:58:37 +1030
Message-ID: <f4d967ed3b8bb33e30cc6bae17e53ab3a42a3294.1797546501.git.wqu@suse.com>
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

For char/blk/fifo/sock files, they should not have any data on-disk,
thus their size should all be zero.

In theory their nbytes should also be zero, but log tree is an
exception, where nbytes is left untouched.
So skip the nbytes check for tree-checker.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
Changelog:
v2:
- Drop the nbytes check
  For log tree the inode's nbytes is not filled intentionally, only size
  is properly set.
  Drop the nbytes check to avoid false alerts for log tree blocks.
---
 fs/btrfs/tree-checker.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 6ad9fbe7bfdd..ed29444147d4 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -1373,6 +1373,15 @@ static int check_inode_item(struct extent_buffer *leaf,
 			return -EUCLEAN;
 		}
 	}
+
+	if (unlikely((S_ISCHR(mode) || S_ISBLK(mode) || S_ISFIFO(mode) || S_ISSOCK(mode)) &&
+		     btrfs_inode_size(leaf, iitem) != 0)) {
+		inode_item_err(leaf, slot,
+	"invalid inode size: size %llu expect 0 for char/blk/fifo/sock files",
+			       btrfs_inode_size(leaf, iitem));
+		return -EUCLEAN;
+	}
+
 	if (unlikely(S_ISDIR(mode) && btrfs_inode_nlink(leaf, iitem) > 1)) {
 		inode_item_err(leaf, slot,
 		       "invalid nlink: has %u expect no more than 1 for dir",
-- 
2.56.1

