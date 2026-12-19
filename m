Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714887;
	b=03NTWQMh126yKaN36Nhw5/Y4WkRoWl/zh5UR5OuUpy6UxK7dJleCaFOUWy2XO6kBkPgI
	 ILaICxm8K3aZqEYscMx3yPOEDLQxxsr3Ls1axMIoycovPwl5ZV+UOFm9wEri+aQdFkpPH
	 R8sI6BQ0kZp8YigvnRrpwC+lVBnXfAjPk0a/5n2UzdfkuvAGjVpF2oYfkAEiCmymyM4WR
	 zMbjpbnT5/VlKKuypj2ElrqqLeBBjcfDuZZvXJ2gUi1Py+qnP9QhfFPlBZ50XXr1w0gTa
	 5G5Rd7UKdIKtaqwhtu8RIxO7ActjpspD2uY2FX/4ewBRbQM5U4dUKxq3crKHZ3L1n7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714887;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=qMyA8u+K5emRrpOYrmUu0pQssH56xN7e4ldBBUITaiE=;
	b=JhWG1CNVdoytlnzV6LXCwoOiAo2qNJYvphuJBSukdp9jcR3FNDCEBfgaIJeGpkPT1RAJ
	 v892tPdCQxdxiF5Zq50B00Zh62GV5ylauxG9rBS0MkhAGBcpSU4JDql6Fygjl7w1qyfCe
	 E5V7S9bgBf+3oUdTUHC0R85fzkInBsG8+hJZUkfxqFhbja9EyWhXIoI1Abp6heYGaRPkG
	 OLinoFVIky8E40mLpjkOLIegdjpXtqNaHlL+FxVUqL7+pONmHKNoFO/2xq68Pxv4z8FOY
	 RQXFqFz2Es//UKudpYymCkGsQjrqbfNYwju1ARyR0GAcGpSx6L9X5Al88RRsq2fsAoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ruf8YY6J;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ruf8YY6J;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD12606A333
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD12606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ruf8YY6J;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ruf8YY6J
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 054381FB4F
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797714879; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=qMyA8u+K5emRrpOYrmUu0pQssH56xN7e4ldBBUITaiE=;
	b=Ruf8YY6JXt5qGiS7CjyctlBIomx+bDKUjFDMcKtrLKF8G/PJvbcS9XZhnrCzsUhm2rNU8c
	8CGr7zbEncMHuISWANsaxI3P3Sd9ixlQEaO34gGrzpeFhakEdvNRaledOUhojpdI7ki0x/
	9IShH3px4cocuXJC7HTyWUTLWn6kG+M=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797714879; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=qMyA8u+K5emRrpOYrmUu0pQssH56xN7e4ldBBUITaiE=;
	b=Ruf8YY6JXt5qGiS7CjyctlBIomx+bDKUjFDMcKtrLKF8G/PJvbcS9XZhnrCzsUhm2rNU8c
	8CGr7zbEncMHuISWANsaxI3P3Sd9ixlQEaO34gGrzpeFhakEdvNRaledOUhojpdI7ki0x/
	9IShH3px4cocuXJC7HTyWUTLWn6kG+M=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EC55F1363A
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lu9fEr3zJmuSKwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:37 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v6 0/3] btrfs: dev-replace: replace_task related cleanup
Date: Sun, 20 Dec 2026 07:44:12 +1030
Message-ID: <cover.1797714618.git.wqu@suse.com>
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

[CHANGELOG]
v6:
- Only wipe the target device if we can commit the canceled state
  This is to avoid a situation where we have wiped the super block of
  target device but the replace status is still RUNNING.
  Although Sashiko is complaining about this, it's really a pre-existing
  problem, and my previous patch is not making it any worse.

- Drop the cleanup of using a single @skip_rwsem in btrfs_map_block()
  With or without it, Sashiko will complain about the pre-existing bugs
  in commit 8cca35cb29f8 ("btrfs: don't take dev_replace rwsem on task
  already holding it").

  Then it's better not to touch it until we have a better solution to
  replace that commit.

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

 fs/btrfs/dev-replace.c | 46 +++++++++++++++++++++++++++++++++---------
 1 file changed, 36 insertions(+), 10 deletions(-)

-- 
2.56.1

