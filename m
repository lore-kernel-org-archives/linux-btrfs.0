Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672104;
	b=ofU4M08gSa7e8zM9mf5n+gUNgJKQhMCa48xN5U9FmRtyVFIJ8B+zOQZbW9RGYiR+GiAk
	 5d9coqi56lA13b2BKhN5XsfEIM2P+h4KzxuEDNGx4YijDdiQjprR1LfJte8SzsKks/59S
	 umYMOJhu1oUvYioVtVWngGnP7kL+8m1uB5OxN5JyY5wJPLG1fZU2GVgWgqP+NrauMxQPj
	 KPk7YzoCSOpZ2Piyv6Ye6WpD52IvaoJncEpqr366wJXAbfxgqYg1nZWzV06yxymWQ8CK3
	 nmV2tJ3dcPk7ycb1pRG0a3OzsXC7hPU6eHWNpKJAxSGgUIHK58syKL+99tWMalkjowQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672104;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=mYfzhvEPMLiI7PR4teaD5twXD7ZAF4QbugB8bqsJmcs=;
	b=Im6XVjuTuWzxpvk5A8U+VWUx+yf598KnYo0V4/zmBmVXNGl9xUa947sWylsUFqLKnKd7
	 qxLsZhP5SMBVUT73wTFA4xd3nuQ0D4wTSq1n9YA/enuaBZ/c4UfLePokcGZ7mpPrbrwrS
	 mOkFRgMucJ27N8WQq/F55agBmFXElpHzC+xovTgH8B80Oea6WboFvb+f8rWHgRJg7p+oo
	 2uj8J8IE32AFyaZObsBkA1Ffr99SA0OFrvlihEnERG7aD4lRZzbDo9C8Javh2Kps5/flp
	 9shlEi9M/c1GZs25HRdiqoAW7g0zzFbrKpg2ZRE+EJbCcKmmQWqLW80XRmrC+fR36qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=O8d0El1c;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=O8d0El1c;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE377606A32F
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE377606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=O8d0El1c;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=O8d0El1c
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 296D622530
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797672102; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=mYfzhvEPMLiI7PR4teaD5twXD7ZAF4QbugB8bqsJmcs=;
	b=O8d0El1cy4oT2/M+IA+opXeiNBfOic9gkudfy6Fcbc3OzMWYELbIPvgN+gnjudVfBFFy9k
	Zs3XAGzdA8hQP3LfkVz07SRHxRK5iyuHy00w6iQJDJY61w11jMPfX/xipBF/Jc90ApPNlP
	/ZiLhHReChLYI5IFH7jzFLV/9x9JoHI=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797672102; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=mYfzhvEPMLiI7PR4teaD5twXD7ZAF4QbugB8bqsJmcs=;
	b=O8d0El1cy4oT2/M+IA+opXeiNBfOic9gkudfy6Fcbc3OzMWYELbIPvgN+gnjudVfBFFy9k
	Zs3XAGzdA8hQP3LfkVz07SRHxRK5iyuHy00w6iQJDJY61w11jMPfX/xipBF/Jc90ApPNlP
	/ZiLhHReChLYI5IFH7jzFLV/9x9JoHI=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E5F05134F4
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id eXr5EKRMJmsXHQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:40 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v5 0/3] btrfs: dev-replace: replace_task related cleanup
Date: Sat, 19 Dec 2026 19:51:19 +1030
Message-ID: <cover.1797671812.git.wqu@suse.com>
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
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

[CHANGELOG]
v5:
- Commit canceled item on error path to avoid problems on the next mount
  Since we will scratch the target device, without the canceled item the
  next mount will fail to find the target device and fail the mount.

- Update the commit message to shut Sashiko up
  Sashiko is reporting an existing bug caused by 8cca35cb29f8 ("btrfs:
  don't take dev_replace rwsem on task already holding it"), not really
  caused by the patch.

  And a proper fix is way more complex and out of the small fix series.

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

 fs/btrfs/dev-replace.c | 36 +++++++++++++++++++++++++++---------
 fs/btrfs/volumes.c     |  7 ++++---
 2 files changed, 31 insertions(+), 12 deletions(-)

-- 
2.56.1

