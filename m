Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796429586;
	b=i32sF/7mkUc5BXEbdtiAccKG3s785kWe+1ijzG7IqiyDG2DnK7t//5FA8LBCZhOIyqXy
	 mGvLtJQJuCuiztxQMpTu/LHHe/9+NrmHzGK4xeejgMiWdEMLECBhv5IPucmce/qkDsmlY
	 7UDpPsWpiiMNgYZT5SjEPyPvxhWbTkPDx8AJO8kiekiGvJSz2HC1uzBIETi8Lfu/NDbV6
	 GBY0TDFNNJPX+TSK//881CpgkvD41/W1b1w1xbPk8ZwuVIv/CGk/k4wT7iU0+N4/hUDn7
	 4tEgFqj2Q/nJEC6Z4XoJfYHfG5OstlyVm8TnYoIzWCrw7f2pgI0ONZYTFSZi/BPkGIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429586;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=MWGRU6wPqBNd0prTl1OJTGyIHarlpRojlsVS6gahd6A=;
	b=WRwmd0OOt3Qhw0s/p3PL7hQ3b2J/ivNKqeLic4zeCWaigdnBkR34QuXFt3uLL7V1jaIS
	 AOK6fUxfemZ0QB0SALe+bNmEOSBy9CA58VqVUTTzlSzi4TUYSUhzU5TGsZM41mqCi9n+p
	 skZeaBXScYRHQSs1Z/sjPOLsAZrpjDqmamNvEePfBfuSVkWfI6fToKCJOvEnrSKZNVKr3
	 1uXZ4LpIB4OUQ1Fz2f4NZ2pfqmMLRqrYnsudxQhQa/MFo+PDk/yqXX+inI3KKTnN8eCrR
	 sZUpSwTfqIRUd6b4lKkVYMNIa20XcKAjy7m2LaFymbfiu2uA5hsESf7wlcSZRaZwwAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=PWZ9wJgQ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=PWZ9wJgQ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E82606A322;
	Sat,  5 Dec 2026 00:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E82606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=PWZ9wJgQ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=PWZ9wJgQ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8316734989;
	Sat,  5 Dec 2026 00:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796429583; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=MWGRU6wPqBNd0prTl1OJTGyIHarlpRojlsVS6gahd6A=;
	b=PWZ9wJgQJ9ftDCo7MsXf0Z4HFq3tJ+7SCy+RBJAVinO+25U7P3xeOQ06TX+spZK4X8+Z0f
	QACR2rlUCdeBZOGcDtoawMouX3f3DHhHK3LRcEIB+BDWeylfEVmnQkoBC3MrzpHvgXHi60
	aHCMZEiZ7J3eGBFAvI229PpmygIQhy0=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=PWZ9wJgQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796429583; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=MWGRU6wPqBNd0prTl1OJTGyIHarlpRojlsVS6gahd6A=;
	b=PWZ9wJgQJ9ftDCo7MsXf0Z4HFq3tJ+7SCy+RBJAVinO+25U7P3xeOQ06TX+spZK4X8+Z0f
	QACR2rlUCdeBZOGcDtoawMouX3f3DHhHK3LRcEIB+BDWeylfEVmnQkoBC3MrzpHvgXHi60
	aHCMZEiZ7J3eGBFAvI229PpmygIQhy0=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5A80A1352B;
	Sat,  5 Dec 2026 00:13:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Tbg1Dg9XE2u6AwAAD6G6ig
	(envelope-from <dsterba@suse.com>); Sat, 05 Dec 2026 00:13:03 +0000
From: David Sterba <dsterba@suse.com>
To: torvalds@linux-foundation.org
Cc: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Btrfs fixes for 7.5-rc6
Date: Sat,  5 Dec 2026 01:13:01 +0100
Message-ID: <cover.1796316282.git.dsterba@suse.com>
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
X-Rspamd-Queue-Id: 8316734989
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.com:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim]
X-Spam-Score: -12.01

Hi,

please pull the following fixes. Thanks.

- zoned mode fixes:
  - properly finish the relocated block group's zone
  - distinguish overreserved metadata space and free zones
  - don't release active zone reservations for conventional zones
  - handle transient delayed reserve refill errors during forced commit
  - skip missing devices when releasing active zone reservations

- validate properties after reading them from device

- fix defrag extent lookup on inode item boundary

- fix returned value for partial direct IO writes

- fix tracepoint print of extent type map field

- error handling and resource management fixes (qgroups, subvolume anon
  device, device freeze status)

----------------------------------------------------------------
The following changes since commit 3100f46985fd14148e79a0e79912180934ef7231:

  btrfs: fix delayed inode count leak after failure to delete inode ref (2026-11-23 19:53:01 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/kdave/linux.git tags/for-7.4-rc5-tag

for you to fetch changes up to 71d71bd5f9d025dca5c885cb0044b20a9c70f6e3:

  btrfs: fix double release of data space on failed direct IO COW write (2026-11-27 03:24:39 +0100)

----------------------------------------------------------------
Boris Burkov (1):
      btrfs: fix double release of data space on failed direct IO COW write

Filipe Manana (3):
      btrfs: tracepoints: fix wrong order when printing extent map type
      btrfs: fix return value to report partial success for direct IO writes
      btrfs: fix missing device freeze allow on btrfs_rm_device() failure

Johannes Thumshirn (2):
      btrfs: zoned: don't release active zone reservations for conventional zones
      btrfs: zoned: don't fail start_transaction() after a forced commit

Mark Korenberg (2):
      btrfs: zoned: finish the zones of a relocated block group
      btrfs: zoned: don't treat a negative zone reservation as free zones

Miroslav Cimerman (1):
      btrfs: zoned: skip missing devices when releasing active zone reservations

Qu Wenruo (5):
      btrfs: fix anon_dev leak when snapshot creation races with a root read
      btrfs: fix double free of anon_dev in btrfs_get_root_ref() on -EEXIST
      btrfs: relocation: release path on copy failure in move_existing_remap()
      btrfs: props: validate property values loaded from disk
      btrfs: defrag: fix missed extent when the lookup lands on the next inode

Yifan Feng (1):
      btrfs: tests: zoned: fix NULL check of the active bitmap

 fs/btrfs/defrag.c            | 10 +++++--
 fs/btrfs/direct-io.c         | 37 ++++++++++++++++++-----
 fs/btrfs/disk-io.c           | 13 ++++++++
 fs/btrfs/ioctl.c             |  8 +----
 fs/btrfs/props.c             | 15 ++++++++++
 fs/btrfs/relocation.c        |  4 ++-
 fs/btrfs/tests/zoned-tests.c |  2 +-
 fs/btrfs/transaction.c       |  2 ++
 fs/btrfs/volumes.c           |  3 ++
 fs/btrfs/zoned.c             | 70 +++++++++++++++++++++++++++++++++++++++-----
 fs/btrfs/zoned.h             |  9 +++++-
 include/trace/events/btrfs.h |  2 +-
 12 files changed, 148 insertions(+), 27 deletions(-)
