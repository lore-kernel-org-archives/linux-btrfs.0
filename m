Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548778;
	b=qeJ09v/XSR0EZRtf2ZvKT2k8fzlKgRIYz0onWCRN+1cR8FQ/70mAEMiN+I9w0KxSDUDg
	 zdyiM0op0xjgOYkwlo68qltjv4FKAeouM/miSMF45vceWnuircSkp9UZ3BjgZo7p6ZlJ6
	 UZ+DzLoEjro65KpqJ8q6+Myzen8hCLPtjjwcbHRxfI8SQvJym2wUoCBntZY152YZyh9LC
	 VZkIMBmdCc7l26OTjjEmhZa0DX5TN4PuKZo/ROmDK0EcLXZ2i2aGY9le/FVD6pF6qdo67
	 5MKmoYEYS5Y38V/dgq78VuzJAmx1LTdGYqLr9k1V1ZemCevgyx6FWuB5JVAXS89+FrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548778;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=5OJL9rk2J77DhJeGk3GH/FwG9Rlrw51CrzEWLnBd9q4=;
	b=UpZtegW5yb5m90lV73t/kJYTtQLpzMzx8eSSLnjb7gtSLGldz1wS7V2rIQQDHnPCG2nH
	 BYgJ/HkYnu1E5bZcvLrD+9DwRw5LJSM3zYEwVxR48Mf2F8Ay6dm+q5QXX5f3VKt0ImFeo
	 3ubzIZVZ4pwK2Vzw+XkdxogpIaNXC6PtfAKwmYE4WLnKo1HXlVseA2X1C1ZvJStcgyWVi
	 +c9e0jaAsP3Couj0O/hhtWv/V2x+ShrWmLg6lMab+WnYr00jmYNy1YcnjCzywhZA2ChK9
	 82KxLSGwALuuiXqM8/vSOwgVcS4DZPBHZBm7IwaDwEmo/AB8AEWAOou0F24DPlTTJMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ArgvJ5Wh;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ArgvJ5Wh;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0870606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0870606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ArgvJ5Wh;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ArgvJ5Wh
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7ACCD2232E
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797548775; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=5OJL9rk2J77DhJeGk3GH/FwG9Rlrw51CrzEWLnBd9q4=;
	b=ArgvJ5Wh5PEDqQrNc4fKMHMX37CXJgSRVVjtSPv2ludybEtofAC+NfEF2l1X/s0o46PrYM
	sAe6wwOSg8EJda2KX5mvQ3DNtAxAT+kcNL9y0mAR4D+wb/cj7nOQ1CdRnzcdzWwJ/VC3F1
	V2LdKSm2Y4f0KoypkVgc3+n7gP+LztA=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=ArgvJ5Wh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797548775; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=5OJL9rk2J77DhJeGk3GH/FwG9Rlrw51CrzEWLnBd9q4=;
	b=ArgvJ5Wh5PEDqQrNc4fKMHMX37CXJgSRVVjtSPv2ludybEtofAC+NfEF2l1X/s0o46PrYM
	sAe6wwOSg8EJda2KX5mvQ3DNtAxAT+kcNL9y0mAR4D+wb/cj7nOQ1CdRnzcdzWwJ/VC3F1
	V2LdKSm2Y4f0KoypkVgc3+n7gP+LztA=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 32E401348F
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Ow2iIOVqJGtHEwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:13 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/2] btrfs-progs: check: detect and repair special files' size and nbytes
Date: Fri, 18 Dec 2026 09:35:53 +1030
Message-ID: <cover.1797548657.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 7ACCD2232E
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
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

Inspired by the tree-checker patch, now add detect and repair ability
for both btrfs-check modes, and a new test case for it.

Unlike the kernel tree-checker, which has to add an exception for log
tree, in progs we can address both size and nbytes.

Qu Wenruo (2):
  btrfs-progs: check: add detect and repair for special files
  btrfs-progs: tests: add check case for special files with non-zero
    size/nbytes

 check/common.h                                |   6 ++++
 check/main.c                                  |   9 +++++-
 check/mode-lowmem.c                           |  26 ++++++++++++++++--
 .../.lowmem_repairable                        |   0
 .../default.img.xz                            | Bin 0 -> 1948 bytes
 5 files changed, 38 insertions(+), 3 deletions(-)
 create mode 100644 tests/fsck-tests/078-special-file-size-nbytes/.lowmem_repairable
 create mode 100644 tests/fsck-tests/078-special-file-size-nbytes/default.img.xz

--
2.56.1

