Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305940;
	b=YjlTcXjYlZnQXXNTKMM8KwxJTTeT1DYBTytr/073Ubat+N3olRtvb/fjFhIBJOGK8VqC
	 hK4Cr/4je2Y8xFKs8Unkp3QORMyIdv71aD+HmN6O9etMldrGNDKYe99cHyv7J2e9ZIUV/
	 /IMHmAOPcrfkMkr5PkMKNMyog5aZmuxsdP4qNz1iJTBkxOCQKXQOH6/wQSQ/NP2NC+h/N
	 /ehXaaqADS37ruEC6M64NpcAX3ePS40v0T2EcSBJ1miTiWZkykW0qRCBpo7fmNzr66Jgs
	 mAdQmwUC6NqfvT1aqY3PvSCDSmkhqwh/ujKGSrcJZXHn301Pka+S9RokobJ7DCxYCKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305940;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=+oU9VeFe5shlMjH1slQmEP1wZiVcXSwbmBkiN/87k1w=;
	b=m+Gbr3kaPOX7NBI33eU7E5vaQcFii8zdsc9TUUT2atrWLyWCrj+ZSzRirf8sPE5VqLEF
	 522yknMWdXpceJxgPj03vMMYLKEWurZNpyibzu16lljspTqvGNFoVje4LiQyxs1uNTBnM
	 +H5nvsd3sm4gD+5K6OrSngvlWPBD359/n98sA0cmwhQMw2pYvdRNdv2UW7BGdWw4wupEG
	 UzbvlEDEMaYvd4jOBQ5EEiGvvjhgTI3WTeJz8D1ESnBGZRsC+ibt9/saD0kfEeSRch/8j
	 Kga7lyfqOipICt98A0VC2fvLhs91iwLF8SBihMl9KFbTU8EoKG6YStyqNuEHLRTp14w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DYQrNyEZ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DYQrNyEZ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74E9606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DYQrNyEZ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DYQrNyEZ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5FEC722051
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797305937; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=+oU9VeFe5shlMjH1slQmEP1wZiVcXSwbmBkiN/87k1w=;
	b=DYQrNyEZfb4W+OfPoOoJpMLyztPup2emf0RwOidQA0c8zvGuM/X/QlmC8ZCjXPAQpEZfu+
	zTF3l3xf1T9qYzL1z3Xlr22yfvFHNAnVoBIDroU4A8VGpOQ+z1q52rSS7UTqFaMzko3EPW
	J8lK2gza2D30ybDrTh4skRMEr397vOw=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=DYQrNyEZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797305937; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=+oU9VeFe5shlMjH1slQmEP1wZiVcXSwbmBkiN/87k1w=;
	b=DYQrNyEZfb4W+OfPoOoJpMLyztPup2emf0RwOidQA0c8zvGuM/X/QlmC8ZCjXPAQpEZfu+
	zTF3l3xf1T9qYzL1z3Xlr22yfvFHNAnVoBIDroU4A8VGpOQ+z1q52rSS7UTqFaMzko3EPW
	J8lK2gza2D30ybDrTh4skRMEr397vOw=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4718613408
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:38:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1NGWJU+2IGt3UwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 03:38:55 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/3] btrfs: falloc ZERO_RANGE fixes for partial successful extents replacement
Date: Tue, 15 Dec 2026 14:08:30 +1030
Message-ID: <cover.1797305729.git.wqu@suse.com>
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_TLS_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 5FEC722051
X-Spam-Flag: NO

This is originally reported by Sashiko as a double releasing for such
partial extents replacement.

But it turns out there are 3 different problems:

- Fsync can miss the new preallcoated file extent
  We have inserted the new file extent, but without corresponding
  new extent map. So fast fsync will miss the new file extent.

- Double realeaing
  The original report from Sashiko

- Missing BTRFS_INODE_PREALLOC flag after a partial success

Fix them one by one.

Qu Wenruo (3):
  btrfs: force full fsync when prealloc replace fails midway
  btrfs: fix double free of reserved extent when prealloc replace fails
    midway
  btrfs: set BTRFS_INODE_PREALLOC flag with the inserted prealloc extent

 fs/btrfs/file.c  | 10 +++++++++-
 fs/btrfs/inode.c | 34 ++++++++++++++++++++++++++++------
 2 files changed, 37 insertions(+), 7 deletions(-)

-- 
2.56.1

