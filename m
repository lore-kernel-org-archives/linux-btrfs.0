Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427880;
	b=rOt8daIaW5pCTtA6gNNUTHkfeNo4+GWfOBK16go6P6ZG8oWScnTb8bguhj3o1tyG5Tz5
	 fhUnLk7gYVNGSku2mLarAjqxXbGSo7MLQKJaLKb6dXowu1WBzEgyeXEEgFJOZOCnM8cpn
	 gi2gqi0m6qf8VA3Se0PSEL/xH2NuQT2ml6+5PLd1un8sAFH35dRBUJJzJuvbAV7ajG9iB
	 J1nmT6gRGm5PR80QTa/zNe81kBoEk8Lii60Tf8MEoewbywG+9P/b37Gi2g1JWMKuNVK7h
	 d7lakPtB3WoqG3YMCHwgvc5fzbNNs514uCNHAwZGmLatf6Gb6+zwkyYhF7u7jQ2zR1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427880;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=HdZWXZnLHwrM4qDC7j06wUwqtzVkqiyoIZ6331WGXkc=;
	b=Umphk31iTfgtbcXs4cOOxfihQoJ71kU9QqgYZqTKoxnV29kRtA87759gMk9TvcfjswC9
	 jtPPXVdIxiMbNEwOmMA/FQgEZ8ui1Bq/OwHCVHD3tO8kSltCykH5ei/fqRgQt+Iy8AKkA
	 w1b6V0/OvBzEgcUfBmtElah9ZGAYZdB0LeFe7gu720spE1WeM4a7T85VT0U2blgvVYLN/
	 mkbCCP8tjZjIV44Au9BmUV/3p5zCXYP2Vw53dDA/thAlF9khR9MdjR0qlHT2NYfa9RbUY
	 Rj2QOhhQAP0Ap5d2wkCSCu+3gVHHcomD5MF95nt2LjQ17X8ToYoTrBzF6U7i5zpOM+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=a0ExS+fC;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=a0ExS+fC;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC805606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 03:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC805606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=a0ExS+fC;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=a0ExS+fC
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0720F1F7DD
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 03:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798427878; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=HdZWXZnLHwrM4qDC7j06wUwqtzVkqiyoIZ6331WGXkc=;
	b=a0ExS+fCfP6yJGcWGQXfgj1AY4NK0u0P5KlAgndCtRhpoxgFp5rdeypMDcTsghZTa7e49r
	O8m0LRt6d4w511EtntN6hwxT77YN3pRO7v4Idf3hgBhZ6uLm5jP5Fc/Qbw3x7fTj9oYXS2
	InMH9bJUmS1dHyiyPJwOZBziM/1hXpE=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=a0ExS+fC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798427878; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=HdZWXZnLHwrM4qDC7j06wUwqtzVkqiyoIZ6331WGXkc=;
	b=a0ExS+fCfP6yJGcWGQXfgj1AY4NK0u0P5KlAgndCtRhpoxgFp5rdeypMDcTsghZTa7e49r
	O8m0LRt6d4w511EtntN6hwxT77YN3pRO7v4Idf3hgBhZ6uLm5jP5Fc/Qbw3x7fTj9oYXS2
	InMH9bJUmS1dHyiyPJwOZBziM/1hXpE=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F2E8D1344F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 03:17:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ayn6E+TUMWtEdAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 03:17:56 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/2] btrfs: introduce csum_unit feature, preparing for RAID56 VSL
Date: Mon, 28 Dec 2026 13:47:32 +1030
Message-ID: <cover.1798425537.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 0720F1F7DD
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

This series introduces a new feature, csum_unit, which allows the fs to
do data checksum validation in smaller granularity than sectorsize.

E.g. with sectorsize 16K, and csum_unit 4K, buffered/direct IOs are
done in 16K unit, but if there is some corruption during read, the
repair is done in 4K unit other than 16K.

With csum_unit feature enabled, there are some obvious draw backs:

- One must use larger block size
  Meanwhile ps > bs support is still experimental, and has known
  problems (mentioned below for the fstests result).

  So currently the best way to test it is with larger page size.

- Larger write amplification
  Since the IO size is much larger.

- More metadata usage for data checksum
  For the above 16K sectorsize, 4K csum_unit case, the data checksum
  size is 4x compared to plain 16K sectorsize.

All those draw backs are for the incoming RAID56 VSL, to address the
write hole and all kinds of RAID56 problems related to mixing different
csum status in a vertical stripe.

This is a new approach than previous data_size feature, this version
has less modification to the existing code.
Previously we need to change all sectorsize users except data csum, to
use the new data_size, which causes more LoC than this approach.

And to make testing easier, this csum_unit feature is separate from the
future RAID56 VSL feature, so one can immediately test this series.

For fstests, there are some known failures mostly related to bs > ps
support, all using 16K secetorsize 4K csum unit size:

- x86_64 4K page size
  * bs > ps support for btrfs send, same failure without csum_unit
    btrfs/007
    btrfs/025
    btrfs/189
    btrfs/281
    btrfs/284
    btrfs/319
    btrfs/322

  * Test case passing `-s 4K`, failing the new `--csum-unit 4K` option
    btrfs/192
    btrfs/304
    btrfs/305
    btrfs/306
    btrfs/321

  * Test case not supporting smaller csum granularity
    btrfs/267
    btrfs/215
    btrfs/304
    btrfs/305
    btrfs/306
    btrfs/308

- arm64 64K page size
  * Test case passing `-s 4K`, failing the new `--csum-unit 4K` option
    btrfs/192
    btrfs/304
    btrfs/305
    btrfs/306
    btrfs/321

Qu Wenruo (2):
  btrfs: introduce csum_unit for data checksum granularity
  btrfs: add experimental csum_unit incompat feature

 fs/btrfs/accessors.h            |   2 +
 fs/btrfs/bio.c                  |  74 +++++++++++++--------
 fs/btrfs/btrfs_inode.h          |   4 +-
 fs/btrfs/direct-io.c            |   2 +-
 fs/btrfs/disk-io.c              |  20 ++++++
 fs/btrfs/file-item.c            | 112 +++++++++++++++++---------------
 fs/btrfs/fs.h                   |   7 +-
 fs/btrfs/inode.c                |  54 +++++++--------
 fs/btrfs/ioctl.c                |  17 +++--
 fs/btrfs/print-tree.c           |   2 +-
 fs/btrfs/raid56.c               |  94 +++++++++++++--------------
 fs/btrfs/scrub.c                |  94 +++++++++++++--------------
 fs/btrfs/sysfs.c                |  14 ++++
 fs/btrfs/tests/btrfs-tests.c    |   2 +
 fs/btrfs/tree-checker.c         |   8 +--
 include/uapi/linux/btrfs.h      |  17 ++++-
 include/uapi/linux/btrfs_tree.h |   3 +-
 17 files changed, 310 insertions(+), 216 deletions(-)

-- 
2.98.0

