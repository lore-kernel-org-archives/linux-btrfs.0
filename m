Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884013;
	b=d1VLt02mYBpWtFR7bv7hFYTGriEmSe+jqEk0czn4g0o15O0s1hzFYseqIrAlGHQnG+J8
	 PIaxCXwF8QgnqhrdLTode0BIGZsaKmW9u0dSIcC6UxXZ8x9bL4KDQ9rFkXQBGwzhweDuM
	 3ABFz7eVL6EuDvQfiRAInimFNZ071D2c90AFwkryGQjJyE8SOAkNYUlyRba+AbbILcnPL
	 FLT/qIhMJOZ2i91xZKDBNrOI9F7UXLikvrIj/RpbvkVKlcte3D2c8LSH2QpAxQOyIVD/J
	 DusbzEtwgLCK7v6kdMaeO4opD59VY1RVa8XezHtBhQHELCXT86MAUeXeUKGxZJv7Cag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884013;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=+vyuydwDpAnG/NXomVHin0TCwGJ84PkYPPcFBUS47AY=;
	b=MdI2mEq9TxRmWY9Rz8Jqw8iv5+PKMYj294GxevmxSZd4gfEb8ADPE2SSB07ik4aHmoEr
	 soBMqfPgpdRg2I/Fw6y8oiPA6uDkfYEvSimu75h8OYIEMIPoh7blJN0K4NyL1uf50W6sy
	 F9ANslX6tM0q2Pfl3+4OQ+PurmlZi+naqQJ2O0Yee5RaNI9+fbraY/jBfSGcFliXUSpvo
	 n3hTZ4O5T1wP0FiuYr7lwq+EJzYE+15leG7It/eyra1S2+qc6P1/VxXDUhAKR5YjQa2V1
	 g6grNPkaY5WOouyb20cqRBS4pzZkfPcM+6eK4Jslg1dFcSZBKiM4mHQlcatpWyjmo8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ghWVi4EU;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Tabmpqq3;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2A1606A325
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 06:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2A1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ghWVi4EU;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Tabmpqq3
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 03B211F804
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 06:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796884010; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=+vyuydwDpAnG/NXomVHin0TCwGJ84PkYPPcFBUS47AY=;
	b=ghWVi4EUYrEfaafOxwJTx9dINOKNvxLuIC6dO5OMhqqmKcyhWMxWIj9VkHb4IAu7l+tLnQ
	kJBshZ//NsoMEf+wfgmzkaeMr126VEtW2MvOsnoC3tfvUw/0Jw92OsMXZUqVCwlyQS2ufs
	bYtVQM2tdI+3njV/+pFZIITxHNhSaBg=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Tabmpqq3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796884009; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=+vyuydwDpAnG/NXomVHin0TCwGJ84PkYPPcFBUS47AY=;
	b=Tabmpqq3jIaGNY5k8zvEdaAYcMJiCo8EdISIWoZtS/cegAs1WRcX6fGqQ3hHbp2bkpWZ6U
	riKffhzGZ1LSz/Hqurn7hpQmHnq7ZTZcFR57A16k+1fbvb1PtyymzSyQX+F61crqmZgWJd
	G9r3PSkGUKPyDyKMhiL0nIXvKYQVFao=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D8A7E13527
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 06:26:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wf+wDSdGGmtdZwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 06:26:47 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v6 0/2] btrfs: remove device in a single transaction
Date: Thu, 10 Dec 2026 16:56:27 +1030
Message-ID: <cover.1796883795.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 03B211F804

[CHANGELOG]
v6:
- Fix another race with fsync writting the superblock
  This time for a possible error path that unlock device_list_mutex
  without waiting for the submitted write to finish.

  This means the endio can execute after the device is freed.

  Fix it by waiting for all submitted super block writes, for that error
  path, before unlocking device_list_mutex.

  This behavior is only needed after the new behavior.

v5:
- Fix a possible race with fsync writing the superblock
  Without the previous transaction commit done in btrfs_shrink_device(),
  which reduces the device size to 0, and later fsync won't be able
  to write super blocks of that device.

  But in our new behavior, device size will stay the same, so we have to
  rely on BTRFS_DEV_STATE_IN_FS_METADATA to prevent the fsync to write
  super blocks to the device.
  That must be done with device_list_mutex held.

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

 fs/btrfs/disk-io.c | 39 ++++++++++++++-------
 fs/btrfs/ioctl.c   |  2 +-
 fs/btrfs/volumes.c | 85 ++++++++++++++++++++++++++++++++++++++++------
 fs/btrfs/volumes.h |  3 +-
 4 files changed, 104 insertions(+), 25 deletions(-)

-- 
2.56.1

