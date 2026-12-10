Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861567;
	b=GOOR2nwIJZKosn7IypPLOMQu9zgORMaNzYzmqJbvQyXtU+ymNUKI1vUYhtT71Xl/bejw
	 2GsJZhgJSw+bHhDkp19FYkO9mS92VCl7HOIClyRDaidc+QiuoVh1mrOn6RYAPuME4NbgY
	 mIYDl8YnKAQmtzQFUK37UHFslZInJOw2auo7v8+JU8KXNWAoYyg8dju23ATwoZEAnc6zn
	 uoIBWtIPLyopAvtobDEOYlKSkvG0NBrZMHrdfU3SUYULqNqV2Zf0SuFM05/QsMeboZ/Gj
	 srAXK89XkNw3heoz0yTk69eDDrEc6SYSo9Gkacxxl+Zp/gIAZSmiSarqaDCn90GF8kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861567;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=XsC4D1b4hVOXMc6L8k3ShRNRP7TGTfEdFEZTuid2s/Y=;
	b=oGIet3ryN00qm7++0vlU7/1VOqicySGYYfVlCO5ZtnIcX4ZVeuD3qNy820j/o9DRGFdI
	 SUG5PrtJUfOuDScAlpL6XAa7e6uz8h5j1UJXLNbBkrxfGsTUiE3tFkVAZVWjyN8VZ1kCH
	 kRQEYeubKaj9H6AZNhTyLA5ho/YB7dugaF7u/22sh0+1MKYFGfWHUXdvuzriOsYpOLbB5
	 8BUIeJJtmS0CQTyIhtzGdsTQ2IUaxBdqyNdQexfTrdtNsSXPYK3UxHKq/6pxmgOI9urLQ
	 exswF4IwmgY+f+H8tBZ99sk8j1chraLkk5z/DA4ivpMWjWZB6mMVIi0JEd3TePrYn/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=adOrfNZF;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=adOrfNZF;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F27606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 00:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=adOrfNZF;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=adOrfNZF
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 9BF8E1F79A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 00:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796861564; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=XsC4D1b4hVOXMc6L8k3ShRNRP7TGTfEdFEZTuid2s/Y=;
	b=adOrfNZFZaMPP6aM90SI98B2Rw/kgslIN1ktEeOCxxuoIejAhjCyq68cU/uw1aCb5yjYDW
	ACr7U7u7DzS5JkYoyq6Lx7ncQNAFsV8v3NCoIJfcd5Pf6cvHS7B0G0/pt5fLp+daX1SF7g
	IirucsRrQmQlhStEbKh12SIFQC10iKY=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=adOrfNZF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796861564; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=XsC4D1b4hVOXMc6L8k3ShRNRP7TGTfEdFEZTuid2s/Y=;
	b=adOrfNZFZaMPP6aM90SI98B2Rw/kgslIN1ktEeOCxxuoIejAhjCyq68cU/uw1aCb5yjYDW
	ACr7U7u7DzS5JkYoyq6Lx7ncQNAFsV8v3NCoIJfcd5Pf6cvHS7B0G0/pt5fLp+daX1SF7g
	IirucsRrQmQlhStEbKh12SIFQC10iKY=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5532F134F4
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 00:12:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Lwc5J3ruGWu8cAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 00:12:42 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v4 0/2] btrfs: remove device in a single transaction
Date: Thu, 10 Dec 2026 10:42:22 +1030
Message-ID: <cover.1796861451.git.wqu@suse.com>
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
	FROM_HAS_DN(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 9BF8E1F79A

[CHANGELOG]
v4:
- Clear the space info full flag when adding back the device to
  allocation list

v3:
- Address all the races reported by Sashiko by commit a transaction
  but without the device size set to 0
  The previous transaction commit is required to ensure no running
  transcation can refer to the target device.

  So we still need a transaction before our device item removal
  transaction.
  This time follow chunk relocation to use
  btrfs_commit_current_transaction().

v2:
- Add the fixes tag for the first patch
- Also clear the space info full flag when reverting the device size for
  the first patch
- Scratch the device only after committing the transaction
- Wait for running transaction to wait for possible on-going discard

This is inspired by a recent tree-checker patch, that we have to accept
a device item with 0 total size, just because we have a window where
removing a device will shrink it to size 0, commit transaction, then
start a new trasaction to removel the dev item.

This series tries to resolve the problem by doing the device item
removal in one transaction, without letting btrfs_shrink_device() to
update the device item.


Qu Wenruo (2):
  btrfs: refresh space info after undoing a failed device shrink
  btrfs: remove device in a single transaction

 fs/btrfs/ioctl.c   |  2 +-
 fs/btrfs/volumes.c | 74 +++++++++++++++++++++++++++++++++++++++-------
 fs/btrfs/volumes.h |  3 +-
 3 files changed, 66 insertions(+), 13 deletions(-)

-- 
2.56.1

