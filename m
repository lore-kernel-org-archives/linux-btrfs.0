Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854737;
	b=LeYMuo6rrPtMAHJCEULls+fGhym4/Yn4yp6YZAVKIbxgPxKvUQf4uXvBp6bUVsImzq6Z
	 tvnT5OO0rknswtqDDh06cTm8TmFrImusehuoGBwznXFOifBTdYWk3Xmu8nfYGuesqeYP7
	 X8I/yj6nk75TetRcJYeTyObnRSVHCinJz9GBq0jhGZQPVXno8s8bVa0+dOVqCnnFWgK3i
	 g43bz2+ppOxmnQtIVAvchX4xmi8JFVMhSoUORAC5U9BbHjrh5HNOMciZ0M8ZJiwdn8PRh
	 98DK3AzMzjQSQmHcGPpDrRyg/g2G0cShdPIC3c8euSk6Fb4peUJZHYHlgUAC4zt2+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854737;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=LMNS9emXyjg7/C4Xzcb+qfFhy8MdZAsbBddDOBRf114=;
	b=QPf6FC0sraZUU5Ycffvyx4/qxg02QdOtCzt796ecF7sPglK2lOfggXZ/uKtqDsXLl7RN
	 nouZKjAciCZQNSYVkbieWcC+T+tvqEDXWGy25conKJ6jXUaNpb6J4OKFbI63OlX3Xje8i
	 V2FPP183NbpYv+aOIoYQ66/5sq+QcrLK5vLfYzr/6ic3N5RbHIEZkWufkaKbeZMws4UE0
	 uwCcVn0izod/wUmR34Goqgc3dlgvvetdjagIpSsBv1DBBtlu4lz9vzjqWfPyfC8N6R+J4
	 0f2lJLTmz4R344mq68LBfLyejtSJPB10MBufbIaNHsxEL0v5RgJXvuYXkc3NfhbT6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qSPn7A2B;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qSPn7A2B;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE84606A31A
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 22:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qSPn7A2B;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qSPn7A2B
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8D3C72208D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 22:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796854734; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=LMNS9emXyjg7/C4Xzcb+qfFhy8MdZAsbBddDOBRf114=;
	b=qSPn7A2BJEbWISQhidh+SzrNvJIF5cJ3XJxtsP0Bj+Cjci9YZdtW33IAzisiDVxvw4zIt3
	/EhUZhIAHVxE7Pw9GrmMReIwQ2rLdTYNhakZsEtDcpHxZNLNg25G14IyqbTUM5o7ucw25F
	psaswPkQxSHIjwcC9Q9RNIIkIvXuyPk=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796854734; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=LMNS9emXyjg7/C4Xzcb+qfFhy8MdZAsbBddDOBRf114=;
	b=qSPn7A2BJEbWISQhidh+SzrNvJIF5cJ3XJxtsP0Bj+Cjci9YZdtW33IAzisiDVxvw4zIt3
	/EhUZhIAHVxE7Pw9GrmMReIwQ2rLdTYNhakZsEtDcpHxZNLNg25G14IyqbTUM5o7ucw25F
	psaswPkQxSHIjwcC9Q9RNIIkIvXuyPk=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6EA11134C6
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 22:18:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Rbx9L8zTGWv5VAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 22:18:53 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 0/2] btrfs: remove device in a single transaction
Date: Thu, 10 Dec 2026 08:48:28 +1030
Message-ID: <cover.1796854438.git.wqu@suse.com>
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
X-Spam-Score: -11.80

[CHANGELOG]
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
 fs/btrfs/volumes.c | 87 +++++++++++++++++++++++++++++++++++++++-------
 fs/btrfs/volumes.h |  3 +-
 3 files changed, 77 insertions(+), 15 deletions(-)

-- 
2.56.1

