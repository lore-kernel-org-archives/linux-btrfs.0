Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859607;
	b=KfzrECcsZhuqZm6WOMBQjzxvvShPjyjvd+cN1QL1lTkwBoBjWPEIOxz7VMFf8SgwvvLv
	 yetPMamE+bZkBhJ+6ekuEMfgGh4WqvT+0G3eABjGUTmx0Xm38zSu4E/fTB86+iqGLQ2ee
	 aVfZ+Ij/ouRjfHF+xfCp3MI5ylsi1FuDAeX90r8dW8bPjiDXrh980aMlX5nZ0SmnmKExE
	 4JGzC8VUnE3CM0UeoduCHRwb6yq+t67R1FccmboTLddF9n8oHtuydRuSQBRRJ8HIa4xBk
	 vJ89q3jGkwdPad6oauSbZz+be4WSm+fQvBUsVw6qEq1zBEPl8YCTffbmfG0RnslOcBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859607;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=w/X4hPVB6fXeftELIb2Z0Qla3aiZTQy7QSNrOIzTuwc=;
	b=wKGOw21ox0BFOHI5s/p0ARMERUryIOCjDG+/h06jZhAvrVroREsxu7mhBpEI7Ifx7zIl
	 Kl4pR5sW+XqGFWvyOMiJjtLUb+JMy85fKnoP0AQKM95dSH6VBJlVNFMKQ4lpqGzBLCQ4+
	 i2Bd/C4Ms+E3JGNl6HrPLTnBXrFUrwMO2eG58bigAVPc6WBxjsuTd2suFPs4bMbUaVqD1
	 nGbC8BNdRBVjGw2FcBNygQDxFimUFsqyrs7MwL3uBh4vxoYDMxMNY2wztBkSQPBx/WQuh
	 KbsZLNpqRxKZNiv3LKtfbGn8OoHGFIs7+DLyRATDxorWevEZ/neuJt7iyMn90LUHfkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=eJhvY924;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=eJhvY924;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A19606A31A
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 23:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=eJhvY924;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=eJhvY924
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A4DAE1F7BB
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 23:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796859604; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=w/X4hPVB6fXeftELIb2Z0Qla3aiZTQy7QSNrOIzTuwc=;
	b=eJhvY924r24nNqozLC7syTp6ar2usgoK7DuHRM13l7ChLLxlgDhFNdwiYHjUdir70nloaT
	zO/oVB1pNm2rbvNTEwHvZm3aQ9PLp/toW7h+LJ406K/9OxRcquKv3cdL1EX5TaaPRfNFq4
	cWDwqY5s54awBR2OL2oluo1KjSTeSgc=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796859604; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=w/X4hPVB6fXeftELIb2Z0Qla3aiZTQy7QSNrOIzTuwc=;
	b=eJhvY924r24nNqozLC7syTp6ar2usgoK7DuHRM13l7ChLLxlgDhFNdwiYHjUdir70nloaT
	zO/oVB1pNm2rbvNTEwHvZm3aQ9PLp/toW7h+LJ406K/9OxRcquKv3cdL1EX5TaaPRfNFq4
	cWDwqY5s54awBR2OL2oluo1KjSTeSgc=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5A45C134AB
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 23:40:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2EP/J9LmGWuxJgAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 23:40:03 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 0/2] btrfs: remove device in a single transaction
Date: Thu, 10 Dec 2026 10:09:42 +1030
Message-ID: <cover.1796859314.git.wqu@suse.com>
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
X-Spam-Level: 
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

[CHANGELOG]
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
 fs/btrfs/volumes.c | 72 +++++++++++++++++++++++++++++++++++++++-------
 fs/btrfs/volumes.h |  3 +-
 3 files changed, 64 insertions(+), 13 deletions(-)

-- 
2.56.1

