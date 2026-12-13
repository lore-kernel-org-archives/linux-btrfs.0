Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128019;
	b=EhSflwVP0MUDiZcPRFkiB50MvH2YbTRxymdIeUpWpiU4wMz/q/hEYDCEQ1xNubvtkG18
	 gy2brBWWYL9NaBPLXb4msBzP42M4jfFYbMG/XeQTw0DwzNIytwGcdL75swmHtZmrSrrs/
	 Pr2B5LzxjWaZIws2qRgIINfdsMcyBjvZO86k9W9/K+Fg0sg0VrdQfXM01MmG6XfLkNKDW
	 W3XK/4KqJ8j46yy0puNNzcaTQ+q3k+NV7NLQ+g8cGkdY0Ieiy3lnKb4z4KMHLpJyJcSe2
	 +BVwWQC4XQqlJKRH4UPuydC4dTrGff/kXvFmz+vorcp9QO+A32SowYxwky7CgfYY6Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128019;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=Ke83t+aIb5bVqb00YeGRTqAHXqjeUNhdm4LGYMIc6K0=;
	b=4E3InnvLONESPztLgfaouvs6A4t3Kt6l2mRaxWD7AjEk/ROWLrMm0PT9Wb0IV7W2imm/
	 a5jtLWqgsLlwiJuqKk12zCI7a79a0yHhcoPjcXwqLYx5BouQZgKVgwLoaf+EP2bKw9jGf
	 +YnP+u9f+VeK6ztdbvDqWFHJyQqFDdpKS2i5rNu+4KQLuJV96O2lcHX48lh6K69R7Bv5h
	 eCZhOcYAlKlJcvhzyYyj1+hIFjB1ak5F/f08r6zpad9IB3nCjdZ79NObXRCtvcq3/Q8ep
	 6BQ8UKTxVHvQkzbk566HK3RQgG8bsOuK3Ku9NLgNi9GTXkYsRFgs9u5mDfG4B/UaMJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fPMnwfCb;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fPMnwfCb;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB45C606A31A;
	Sun, 13 Dec 2026 02:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB45C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fPMnwfCb;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fPMnwfCb
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A03AB225E5;
	Sun, 13 Dec 2026 02:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797128016; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Ke83t+aIb5bVqb00YeGRTqAHXqjeUNhdm4LGYMIc6K0=;
	b=fPMnwfCbZG3umFohYx/7eK+lSelB5xGEj/KwyRq87YORkPsl+Tq/SE5ReplY4Tz/KMlSBS
	hVWjVYQ0Cwm6dpwkrNCe0Ac6YWx1t+sKsBiG+XliPqVGwYZYPbiA2KZEIDw/RemKus0+8s
	/Ot5EpCHR4p4B0mo5P/XhueNWy+3e3A=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=fPMnwfCb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797128016; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Ke83t+aIb5bVqb00YeGRTqAHXqjeUNhdm4LGYMIc6K0=;
	b=fPMnwfCbZG3umFohYx/7eK+lSelB5xGEj/KwyRq87YORkPsl+Tq/SE5ReplY4Tz/KMlSBS
	hVWjVYQ0Cwm6dpwkrNCe0Ac6YWx1t+sKsBiG+XliPqVGwYZYPbiA2KZEIDw/RemKus0+8s
	/Ot5EpCHR4p4B0mo5P/XhueNWy+3e3A=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4123A13326;
	Sun, 13 Dec 2026 02:13:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id mtavBlD/HWuVeQAAD6G6ig
	(envelope-from <dsterba@suse.com>); Sun, 13 Dec 2026 02:13:36 +0000
From: David Sterba <dsterba@suse.com>
To: torvalds@linux-foundation.org
Cc: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Btrfs fixes for 7.4-rc7
Date: Sun, 13 Dec 2026 03:13:23 +0100
Message-ID: <cover.1797126778.git.dsterba@suse.com>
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
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: A03AB225E5
X-Spam-Flag: NO

Hi,

please pull a selection of fixes related to fsync, memory or error
handling. Thanks.

- fix loss of fsynced file after link into new dir and unlink

- fix potential direct io and truncation race when increasing inode size

- avoid copying unfilled buffer of logical offset -> inode number ioctl

- properly clear tail range of reflinked inline extent (block size <
  page size, large folios)

- in zoned mode, protect active zone accounting update

- distinguish errors when forcibly shutting down filesystem

----------------------------------------------------------------
The following changes since commit 71d71bd5f9d025dca5c885cb0044b20a9c70f6e3:

  btrfs: fix double release of data space on failed direct IO COW write (2026-11-27 03:24:39 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/kdave/linux.git tags/for-7.4-rc6-tag

for you to fetch changes up to e5e5a4c1981ec44ede25fa2eb79d0d4cf5893bbe:

  btrfs: return -EIO when attempting to start/join transaction after shutdown (2026-12-10 18:45:21 +0100)

----------------------------------------------------------------
Filipe Manana (4):
      btrfs: wait for async dio before dirtying folio in btrfs_truncate_block()
      btrfs: fix zeroing tail of copied inline extent when reflinking
      btrfs: avoid copying too much memory in the logical to ino ioctl
      btrfs: return -EIO when attempting to start/join transaction after shutdown

Johannes Thumshirn (1):
      btrfs: zoned: fix possible race for reserved_active_zones

Mani Tofigh (1):
      btrfs: fix loss of fsynced file after link into new dir and unlink

 fs/btrfs/inode.c       | 16 ++++++++++++++++
 fs/btrfs/ioctl.c       |  9 +++++++++
 fs/btrfs/reflink.c     |  8 ++++++--
 fs/btrfs/transaction.c | 10 +++++-----
 fs/btrfs/tree-log.c    | 11 +++++++++--
 fs/btrfs/zoned.c       |  3 +++
 6 files changed, 48 insertions(+), 9 deletions(-)
