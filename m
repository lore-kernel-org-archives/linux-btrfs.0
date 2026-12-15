Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321576;
	b=2ExAxf1RiV1wON/lk7TrfTPymH3ZJbxZ6tplvUS/o7H+zPF7va2bI6dJkS7F96JpvWkA
	 F9g2q3agpq4eEhAltUPrMDNQc4Fn1DjCur4hE5r/l2cejP6lW/SFwpL3bTNyDoxrXL07y
	 f7eVQj65EI72Mut5Egioyw9HYDoqVhRyJZyKSyEbMWXMvC05elzdeMd5WGgMpTpRVXNrZ
	 fax4io4/gWB8rTN+04HJ3e11s/BFeEhwcSDWWh7hQB8ULdlqSyKQj/RVHc82Y+YDXGNFG
	 uZxR8ZFRXAH2NNk5jGj2I57Cap0D24pihQKxQZH6F4XHztNwXOc0QUnE1rKc6stQScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321576;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=RkWlsF4OcK18TsClNGkeRTwtD42p99YLcSfM5A6JDAE=;
	b=GhKzePWcADf0itAv/sgbd5VYRgHi93ArW+5Acd0cVkOt36b6CVMznJ8EZivvq/vnJ4pt
	 eW36mSego83U4V4Rk4L1zKN+aAoUe2UvGWPlobbBZHf2oN9Ulj5YKKddXr3tUD9Q3vGLr
	 oNNcimY//sIcPjCetvK83SCtbsfzhRvVWfKeAAji6VmcBW+4Lb0oFLUm9X0HRxipF3CPN
	 dJu7xYDca2gnDYGV0bTARpO3yjjwrsWUl59LPbtnasQ3Oiib5g4wZpd0bKywXQGHMwD+o
	 O8wKJWFR3ItM1G/uI8SSxZRu6Vh64J3h2zE1npJuucKsumMs/lKNnNX4qcANHx7pPcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=TQKmtgFT;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=TQKmtgFT;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AFE606A33A
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AFE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=TQKmtgFT;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=TQKmtgFT
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 886F41F385
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797321573; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=RkWlsF4OcK18TsClNGkeRTwtD42p99YLcSfM5A6JDAE=;
	b=TQKmtgFTQTgA9cOcKpp9RjIQ6mnHiAm+RNA1fKFL6c3s+Y3HKD9xulDePZ5+yRsPKzjLXp
	q5NiloBqGipi9r5P7LZOcQD7ZNnFmT1OgU1JWdldkaQEXn2H1x0u6W4vOfxtsGc1k/fZRJ
	WJZCwlCq02/wJ9dfaLVvqk0KQrbWRUM=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=TQKmtgFT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797321573; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=RkWlsF4OcK18TsClNGkeRTwtD42p99YLcSfM5A6JDAE=;
	b=TQKmtgFTQTgA9cOcKpp9RjIQ6mnHiAm+RNA1fKFL6c3s+Y3HKD9xulDePZ5+yRsPKzjLXp
	q5NiloBqGipi9r5P7LZOcQD7ZNnFmT1OgU1JWdldkaQEXn2H1x0u6W4vOfxtsGc1k/fZRJ
	WJZCwlCq02/wJ9dfaLVvqk0KQrbWRUM=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7019E13408
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /IjpLmPzIGsXSQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:32 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/2] btrfs: validate qgroup levels
Date: Tue, 15 Dec 2026 18:29:07 +1030
Message-ID: <cover.1797321482.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 886F41F385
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
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_TWO(0.00)[2];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

The first one is a low priority bug report from Sashiko, where unchecked
src/dst pair can lead to incorrect in-memory relationship.

The second one is to reject invalid relationships in tree-checker.

Qu Wenruo (2):
  btrfs: always validate the qgroup relationship before assign/delete
  btrfs: tree-checker: validate btrfs qgroup relation key

 fs/btrfs/qgroup.c       | 10 +++++++++-
 fs/btrfs/tree-checker.c | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+), 1 deletion(-)

-- 
2.56.1

