Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669468;
	b=EYOAKyflcaPbmEJga5wLkDLlgFZ2HTucLsbizeYKtrZHn/05q9ivTcdm7W36KuiQnoQP
	 IHCySEETT0mwb0Wua8ZXYbwkWTmCMvPjSyJbc8mgiE2IVRgulc2l5WloWVG8cvAKil0rj
	 NKKxRv1aQx9QLrQ/QytfwRAMKpEyhWfveOV5Mk9qUXis35FplSSwr5DHARk5Qe2TPJOg7
	 4kchweFUM25cZkZqWkF2ciU2P50R/slUQ3qpWQiO9pZqLhZdkQIVkVf2YllBn6amgqsD+
	 oq2FN0SvGQIWeWOPckcm6WZdmvEmo3xcNp55zZQX3t6jf3VSV2FQWiNYu9NrrRivPnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669468;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=6LTa7AyG8zu8b78/xwVagjm110qIXnqPuH2+XtAOW6Q=;
	b=ihtBi213kFU1stzHI3kPSSRheiIVrg4lcso3iLG65d3ZChiLfG5UyAGH/7ZFcsd9FZQM
	 X3bH+nAsO4DwpBl1l1m9qgtDIU1YeohG1O3MOIEETeGdATVVbfA39YK9nE4Pqg/jBqCAm
	 8NxrWi1FBHQrgi21SDViiZq9eg9fJDzGw5Hbjy1QgrrBmYoOYj/hbdFbyTpWJkkQwGPzY
	 cABi9VMI8S13C96BC9E7NtGy0JPJAI5h2dIS5pkk4Hm60KQXhY684fO1YRcL8UFMAPylA
	 gE54xLN5tdub7SZK5t9fifmeD9OWG3+HxD1fFKal0NinZQG0W9MJI7OWCpRjfQBpWXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="Z/TBQaZT";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GZ0M5M39;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3DB606A32F
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3DB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Z/TBQaZT;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GZ0M5M39
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C85612232C
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797669466; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=6LTa7AyG8zu8b78/xwVagjm110qIXnqPuH2+XtAOW6Q=;
	b=Z/TBQaZTSLElYzW48zrmqG2NEs2ZgzcR5ZyoGvwL9mS9FHvZ39mHPAVVkL7N8CKfBbrfA/
	Mtdn4fZazfjR48D1f2UJAyWCEN0viMTFiZpQBon1noARmESR9rcHzZ30Ujz+5EP+lhItEI
	fQxN35LXzj5Epgr81UODSA8YtRAOoMQ=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=GZ0M5M39
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797669465; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=6LTa7AyG8zu8b78/xwVagjm110qIXnqPuH2+XtAOW6Q=;
	b=GZ0M5M397f4EyFEpap2SPDsZJBuFxtHTTY4IS6kIUQ1J1kh9iFeb5XqbiX0pznYjx3n+gO
	tf/bmgvQ1PzdIQb0YtODG0vj0/AnkRuBMyfU8mRbvH0XRCIEwBHNfsHR6B0ZQh5dMCnz/i
	nKrCoP4WAlghJttETXKgafbdV7QRr98=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9E4EC1363A
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id qII6O1dCJmusdAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:37:44 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v4 0/3] btrfs: dev-replace: replace_task related cleanup
Date: Sat, 19 Dec 2026 19:07:08 +1030
Message-ID: <cover.1797668939.git.wqu@suse.com>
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
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: C85612232C
X-Spam-Flag: NO

[CHANGELOG]
v4:
- Rebased to the latest for-next branch

- Drop a cosmetic change that only moves the timing of error message

- Change the replace_task fix by reducing the lifespan of it
  The original fix is still fragile, meanwhile the replace_task ==
  current check on makes sense for the scrub process.

  Other processes will never see a replace_task matching current,
  and the the scrub process will never see it changing.

  So change reducing the lifespan of replace task seems to be the
  simplest solution.

- Simplify the error handling of btrfs_dev_replace_finishing()
  Instead of replying on both @scrub_ret and @ret, completely rely
  on @scrub_ret only.
  This makes the 2nd patch a little simpler.

v3:
- More cleanup patches for dev-replace
  Most newer ones are minor, e.g. changing the message and its timing.
  But the error handling inside btrfs_dev_replace_finishing() is
  important for later replace_task cleanup.

- Directly modify replace_task when the replace is suspended
  We do not need any extra lock, since the only reader is accessing
  replace_task without lock anyway.

We have 4 errors paths that do not properly reset replace_task to NULL
after the replace is cancelled/finished/suspended.

This is reported by Sashiko.

And since we're here, also do extra cleanup related to dev-replace error
message.

Qu Wenruo (3):
  btrfs: dev-replace: fix the incorrect error message
  btrfs: dev-replace: fix the error handling in
    btrfs_dev_replace_finishing()
  btrfs: dev-replace: shorten the lifespan of replace_task

 fs/btrfs/dev-replace.c | 26 +++++++++++++++++---------
 fs/btrfs/volumes.c     |  7 ++++---
 2 files changed, 21 insertions(+), 12 deletions(-)

-- 
2.56.1

