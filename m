Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877007;
	b=mKq27U8eEAaSwG7tBw/Nt3RDIo8OcD6XBTbhi3Y+WAvsw1OxBUnWMjray5B4JaEhmCUB
	 mn/gOg6zi4iGW8rpDbiLe1QnsgN04QyhiVyU7RF2jUt9Pk39BYAz2XhwMfr/3UQNC9cwa
	 k0se8cRyUv3s9iJq4Vc6n6utqNgKUZhrGLjkdE0WXvijsUAOZ/JcnDAaa8gVUYQ69ZNwT
	 8FqT2oqHU5abXJ2nmPGnVJAGTjZbCIkqlt4T3O/bXIWpGSzICoDSJf18RJiMMsjZ4wF+/
	 yp4PpOiA4pJmqHqhOzFPTMQnFpBUV375lB6YvT2fvoaXsRxVHrbHSENrmPLABv50Inw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877007;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=h6itKV+NZLoWd6wFlNj7ZIc0tRbNlHK1ZV1a1shnh70=;
	b=C5lHlC/bSMQcPRGuY373jwirv67GrRRdlmPbMo3xdmkafYT+F9zCCCpcWvzHjeNgQXR/
	 AIQgPyn3/fCt+t7IAglViFhQ8zIiKe4IkHC2IV0VBgQw2JVobasiu/OI3xeGbORuPZ4B6
	 xXV1GqyYnpR0BzuSuvl9l7d9TxPQXPYgKsldQzNJq+XZmHDmTyeZHiLYLS6j/uHM9FRZn
	 NNzGYPlr2dfq7iJITtD/VrmroRxGa+Ff8M7a3BXN9zB3T+XyE02XnNWXIDNwLYXjB0etg
	 AqVOOy7aGg9taP5qG9T7vYBqEreUR9YD9bu9/WcZmOXsFO8AqawcrAth+IS6SKf03Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mEARx2jX;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mEARx2jX;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B32606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 04:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mEARx2jX;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mEARx2jX
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 54592223BD
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 04:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796877005; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=h6itKV+NZLoWd6wFlNj7ZIc0tRbNlHK1ZV1a1shnh70=;
	b=mEARx2jXmKbB+u2bQz+JvoNZAIb5FI9Nu3xMAnq5dKOBD+p0fdtpspuMklnWW0qSxQTAv5
	hOuh2zDcW2stIilK1xYBGFs+oi0ewv/4AwgU/oHklkJTm1KhGNQbvscxJNSVOB8HmZlwC+
	O3Mf6KcD2lz64GTBF2Q7cY4sWJfSb88=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796877005; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=h6itKV+NZLoWd6wFlNj7ZIc0tRbNlHK1ZV1a1shnh70=;
	b=mEARx2jXmKbB+u2bQz+JvoNZAIb5FI9Nu3xMAnq5dKOBD+p0fdtpspuMklnWW0qSxQTAv5
	hOuh2zDcW2stIilK1xYBGFs+oi0ewv/4AwgU/oHklkJTm1KhGNQbvscxJNSVOB8HmZlwC+
	O3Mf6KcD2lz64GTBF2Q7cY4sWJfSb88=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 35FBE13527
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 04:30:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id kFmfIcsqGmuJcQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 04:30:03 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v5 0/2] btrfs: remove device in a single transaction
Date: Thu, 10 Dec 2026 14:59:43 +1030
Message-ID: <cover.1796876784.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.998];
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
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

[CHANGELOG]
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

 fs/btrfs/ioctl.c   |  2 +-
 fs/btrfs/volumes.c | 85 ++++++++++++++++++++++++++++++++++++++++------
 fs/btrfs/volumes.h |  3 +-
 3 files changed, 77 insertions(+), 13 deletions(-)

-- 
2.56.1

