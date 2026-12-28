Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427867;
	b=kUWoqVpHuZ+wPY6WOrsfdJG6NOeN9nwF3Yp3eQL9lkk8PyETRwrpNT9zmHRftrIKGiai
	 AlcPRU2fiNJQOjrCZOsAiDIX9mA12UVYhZWc7qyvbPP7kPJjo6H6Aw+x5+nR2cpcYieUS
	 J7kpV3AV7U++R0SH9X9uPORZIiMitslaqkNDscVnhz9ThuLX/qTZ5H9ePvwvEbNscgyW9
	 tpGan3No8c7Y3sVLXBJeXKRn0jUjvH+KpPUpXefmd3M1e+xI7eYNbNd5VvFkytP/ZDbrn
	 zCmCfZoPuzdfRR+IqKTAF2LZp3UpVmN7v1UGmkjjRd5gFacpTQVSP4CwBPfQRaRx1CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427867;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=Upr2rhPJTsvCq+ZMoajpMJJQ0wiAG8Hma53Qa+5Poh0=;
	b=ztq37xDaqv1vLUqp1ek984lHwPIAWlYroD4LNYXP7Y5ZQ7BfV0OITuaEtssRANdkzZvF
	 R+e75MwcoBOeNhu8Y3HT+RA1xAIcz02SKVpbmKr118HQzhXxYD3jJa1muz1tBBlJUbkXD
	 J6GAr9pSvaqffM8OJtAC59AKQRd0yFz0fkUCOeLGD7MP1TwISGHWSPd8b2ma4/3soH0ty
	 CJ30ZhMWYYIzd8ktN8LHPPxk0H8g7hTAJp2ekcYrQYIQ57aSVHKkTNNBDiuRMYOLgVdO1
	 UinVS1URevr+8I+4AL/KPfzti3szZvuIWjG87yVsyXNdcpSRf2b7NqUcQtNW7ELIc4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=VmnDOR0W;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=VmnDOR0W;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14ABF606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 03:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14ABF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=VmnDOR0W;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=VmnDOR0W
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 110501F7C5
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 03:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798427865; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Upr2rhPJTsvCq+ZMoajpMJJQ0wiAG8Hma53Qa+5Poh0=;
	b=VmnDOR0WrCae95WWG3ZK+pZM4Sq+6mu6VI4fnMpqVI1MtHkm0ZW3ZQUKSq8+mjTUs0qOdV
	87mpgzCu6luarJKI/iaAt7ug6LJHP/z+LkR7mJrbMMj4MI4yM8ATMGEZYOmwP03E4epZfn
	8fu1busRGxPF8jBJAtuRPk3e8JcNmjI=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=VmnDOR0W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798427865; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Upr2rhPJTsvCq+ZMoajpMJJQ0wiAG8Hma53Qa+5Poh0=;
	b=VmnDOR0WrCae95WWG3ZK+pZM4Sq+6mu6VI4fnMpqVI1MtHkm0ZW3ZQUKSq8+mjTUs0qOdV
	87mpgzCu6luarJKI/iaAt7ug6LJHP/z+LkR7mJrbMMj4MI4yM8ATMGEZYOmwP03E4epZfn
	8fu1busRGxPF8jBJAtuRPk3e8JcNmjI=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E6E491344F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 03:17:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wDUXD9fUMWs7dAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 03:17:43 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/2] btrfs-progs: experimental csum_unit feature support
Date: Mon, 28 Dec 2026 13:47:23 +1030
Message-ID: <cover.1798426948.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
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
X-Rspamd-Queue-Id: 110501F7C5
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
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
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.com:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -12.01

This adds basic csum_unit feature support, under experimental features.

For now only simple mkfs, btrfs check (including --check-data-csum) are
supported, so that one can use `MKFS_OPTIONS="-s 16k --csum-unit 4K"' for
testing.

mkfs.btrfs --rootdir|-r is not yet supported.

Qu Wenruo (2):
  btrfs-progs: introduce csum_unit for data checksum granularity
  btrfs-progs: add experimental csum_unit incompat feature and mkfs
    support

 check/main.c                    | 12 ++++++------
 check/mode-common.c             |  4 ++--
 cmds/rescue-chunk-recover.c     |  4 ++++
 common/fsfeatures.c             |  9 +++++++++
 kernel-shared/accessors.h       |  2 ++
 kernel-shared/ctree.h           |  4 +++-
 kernel-shared/disk-io.c         | 15 +++++++++++++++
 kernel-shared/file-item.c       | 30 +++++++++++++++---------------
 kernel-shared/print-tree.c      | 11 +++++++----
 kernel-shared/tree-checker.c    |  8 ++++----
 kernel-shared/uapi/btrfs.h      |  6 +++++-
 kernel-shared/uapi/btrfs_tree.h |  3 ++-
 mkfs/common.c                   |  2 ++
 mkfs/common.h                   |  1 +
 mkfs/main.c                     | 31 +++++++++++++++++++++++++++++++
 15 files changed, 108 insertions(+), 34 deletions(-)

--
2.98.0

