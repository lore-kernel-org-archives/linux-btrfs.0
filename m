Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832410;
	b=PyfIWosuWJg6LNrLoVDDkhFrXfxf8SfFix6Hyq7IaT1c8M7sUf+zinHvHXTrGdhAkpMk
	 A1Z1XcuMZdp08O86dn/ysLt1gHe7gdMIt2Zdl6J16Am1bLSPb3Df1S+94kiatCkNg4aKL
	 9Be6DmT8NNZm1VO3SNphuccR6wAPzRDdV/pYLjaQ3B7Rq9nK7KuqaMrAsnUZrjYDGMrzU
	 Gi8ErUdUvJU0rngeZN832y7DBSWmLT+k1mSH71SvLfdZTK+M70Ji8rQUo36oBXxEZjY2i
	 xI/1vhVbssRPttz4o+S+zFFrFkP9vEy+tmq+DPTnWynwxiM1tgu9iDc6CelYYF03BrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832410;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=MwAnm6LCuYiWgbnWj6/EF/jbz7wI6ZJH5Eyk8Bl258Y=;
	b=4rXT5RmhFn6DEq77w8R84BQ33aZYfMToHiy22zVUGIXQ4E/C5EIqFgVGpvZ5e0P0U7C9
	 0ovFBraRIt/NBFNqgPLuDNvQ5LbmH8luvewD5PubZds80+X943vVq+OZ/q3zzunvnQMbn
	 W1DsjbT9YEmS+FXvv1pavVKAxf1Qpq83y7Ajtj+UO4FkDiQvQT8cu7XEL2IKdXNMJTuYW
	 j4h+DTOfvzmKm/GkcCaR7jCZVVfCMVrfz6Mt3k8GGaLmxswGKrfWNCPFevvU+9/+wgf4m
	 8K3p1P4vG25sxkM1lzVhvLaKfIcN/VNsxIXtiTA+YhA+29BTlm27iOuv4V8PoBbUmgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fKPbwwvK;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=P2rI8f3A;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6642606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6642606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fKPbwwvK;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=P2rI8f3A
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6284A2219E
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797832402; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=MwAnm6LCuYiWgbnWj6/EF/jbz7wI6ZJH5Eyk8Bl258Y=;
	b=fKPbwwvKjF6C5cIm2/1c2j4M5pf39IG/GVPGr1SDcw8wcD725EvMk79AXnWWeHEPIJP4/E
	RatfQ62RmNB8LrQ49JtIlz5UMdOD47evT0C1P6lvxz+boKrhNkMSXe7r3FBLbXsVDmLBR2
	4Y8wSKsaUifdyI2QK2c7kpG9Md+it3g=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797832401; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=MwAnm6LCuYiWgbnWj6/EF/jbz7wI6ZJH5Eyk8Bl258Y=;
	b=P2rI8f3AwS7EswmYZaT+kpDslDh2j6jEYjs0CtDfZT8XFTYvkvxx2nWJZ57gwLcWx9yOpU
	1P9enf93TZqtkh4oJ4binPSXzsMRDR9vQBSJfWeHxGjX3jAB5p8CVF2dmSgvAZxcIC07HN
	BXP+OSpTIzSNnvgw5vk6skZ5GzC3tZ0=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1F3CB1339F
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:19 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id DFs5G8++KGuqLgAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:19 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/3] btrfs: dev-replace: fix btrfs_dev_replace_finishing() error handling
Date: Mon, 21 Dec 2026 16:22:54 +1030
Message-ID: <cover.1797832239.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

Sashiko is not happy with any patch touhcing the error handling of
btrfs_dev_replace_finishing(), because it's a total mess.

We have several pre-existing problems already, but this time I am only 
going to address one problem a time, and it's mostly the canceled case.

Firstly, if btrfs_start_delalloc_roots() and btrfs_start_transaction()
failed in btrfs_dev_replace_finishing(), we error out without canceling
the replace, so new new replace can be started or canceled.
This is fixed by the first patch, by marking the fs error.

Then the main problem is a window where replace target device can be
wiped before committing the CANCELED replace item, so that if a power
loss happen in that window, the next mount will fail due to unable to
find the replace target device to resume the replace.

The second patch is to enhance btrfs kernel handling of
canceled/finished replace item but with a replace target item.
So that we will remove and scratch the target device, without requiring
user intervention.

With that addressed, now we can commit the CANCELED replace item first,
then if the commit succeeded, wipe the target device.

Please note there are tons of existing bugs, from the replace_task
problem to others, so Sashiko may still report errors even if those
patches are not touching those paths.

One will need to re-check the sashiko complaints to determine if it's
really new or not.

Qu Wenruo (3):
  btrfs: mark the fs error if btrfs_dev_replace_finishing() failed
  btrfs: dev-replace: remove stale replace target at mount time
  btrfs: dev-replace: commit the canceled state before wiping the target
    device

 fs/btrfs/dev-replace.c | 60 ++++++++++++++++++++---------
 fs/btrfs/volumes.c     | 87 +++++++++++++++++++++++++++++++++---------
 fs/btrfs/volumes.h     |  3 ++
 3 files changed, 115 insertions(+), 35 deletions(-)

-- 
2.56.1

