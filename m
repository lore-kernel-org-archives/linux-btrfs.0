Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692945;
	b=jcLNfuXbAlEzByNjTZ9Bq50/E5wq/uxI0kmoxGTNjdOuKlHVPHOw/8Pq3o0RhhFy8BFS
	 JWZNbrmyinkVX9e1o96uIgAPL6H+BePDHbL8HBuevmdiaFcnuRHvfb3b44jhMvfeedh46
	 wJ33Ce+8DyeHFO5s9fgCMGRNxEGnQPRp+NHanBEx3iUJ3NJ64JcbdwQNSgFiHIoO5Ti8J
	 6YyLloeUlYn6LZUxW3ROMOr/ONZ/QSOtOp8gwS4Cl1m6Sp1bZQjqU/vlS5svXJv6dgY2O
	 VYIhZO78FtqrrnImt3eN381SOTJjxWwYL0SCuEMoNsP1kWbEBprQLhReZaifCdpNtWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692945;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=8wOJxpBlxk4J2uTNVgSBYPTjrKWOK0cjI+ks7nJBjzU=;
	b=OxA+M6NSPAcVDSW/S91MJhLBOyLWASYNsVbtjeiKzTqeUQQjODw2WY/d/SKMpzqyuX1h
	 kUjprKBvRhGLOzvW8PuySHsy01dVDhd1YIWbK57Ltt0kHstZYeprn8KdcqfWTq6WnSEsA
	 oQj8miMwO/PMzkJG0L8GfWOrJAH7W9roONrNiNFwaJULNTf/kuPYps1GqoBPivXjcMj3h
	 9WFmxsDz3M2TMTE6W8GOXrhkv5AcwMjnebeiaY2iXO56Ax/eERwPHw79jIs9NDgTDGmN7
	 36THVjrNkEz0nv2d6B46VjfbvzlA3yZHGtVKmRngGQZbTNwNYRdT0SjVvXrox4UOn/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mcRXzqM2;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mcRXzqM2;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8362D606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8362D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mcRXzqM2;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mcRXzqM2
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6CDB022575
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796692942; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=8wOJxpBlxk4J2uTNVgSBYPTjrKWOK0cjI+ks7nJBjzU=;
	b=mcRXzqM2OwBj5LgZRN8Qmrr9vR4zyXisbVW333lG41z6WDO3I8DHNgjyuGFzcZh9H9m+HN
	raLK6bE9MhxLrgKzFKGZMrLWSHJBOY3fI4sBfMYT6I+8XexKIkVd7SXRNTq3KleQH6+XLh
	Gvyc+4A0sC9uWdFWEpBDXMBOVfe/XA8=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=mcRXzqM2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796692942; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=8wOJxpBlxk4J2uTNVgSBYPTjrKWOK0cjI+ks7nJBjzU=;
	b=mcRXzqM2OwBj5LgZRN8Qmrr9vR4zyXisbVW333lG41z6WDO3I8DHNgjyuGFzcZh9H9m+HN
	raLK6bE9MhxLrgKzFKGZMrLWSHJBOY3fI4sBfMYT6I+8XexKIkVd7SXRNTq3KleQH6+XLh
	Gvyc+4A0sC9uWdFWEpBDXMBOVfe/XA8=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 570DF134C6
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:22:21 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id vm2HKcxbF2sdfQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 08 Dec 2026 01:22:21 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v4 0/3] btrfs: qgroup: various fixes to complex multi-level qgroup corner cases
Date: Tue,  8 Dec 2026 11:51:55 +1030
Message-ID: <cover.1796692866.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 6CDB022575

[CHANGELOG]
v4:
- Fix a race between quick accounting and qgroup marked inconsistent
  There is a tiny window between the two duplicated checks.
  Fix it by calculating @fully_owne once and pass it to
  qgroup_try_excl_accounting().

- Check BTRFS_QGROUP_RUNTIME_BIT_NOACCOUNTING instead of INCONSISTENT
  To avoid aborting the running rescan.

- Update the commit message of the second path to explicit show this
  series only fixes fully accounting mode
  Squota has its own problems, but not the target for this series.

- Still won't address the Sashiko's review on non-childless rejection
  Sashiko doesn't really want to accept the fact that, qgroups more than
  one level is rarely utilized in the real world, the extra cost is
  definitely not worthy.

v3:
- Skip excl/rfer update when qgroup is already inconsistent
  Since qgroup is already inconsistent, normally we should be fine
  updating the number as later rescan will fix it.

  But when removing qgroup relationships with inconsistent qgroups,
  this can lead to underflow and cause warning.

- Add missing reported-by tags for the 2nd patch

v2:
- Two new patches handling more corner cases
  The last patch will even introduce a new rejection to handle cases
  where we can not easily handle.

  The second and third patches will address the review from Sashiko and
  the reporter.

- Update the reporter's name in the first patch

v1:
https://lore.kernel.org/linux-btrfs/ec6d89c8443c906939f472483bfb17027803f39b.1796621784.git.wqu@suse.com/

Multi-level qgroups are never really proper tested, nor even evaluated
for its usefulness in the real world.

For most users, the only higher level qgroup usage is from snapper's
default 1/0 qgroup, which accounts all snapshots, and easily mark qgroup
inconsistent.

However btrfs can support more complex layout, especially when more
qgroup levels.

One example is:

        1/1 -\
0/5 -         - 2/1
     \- 1/2 -/

Then assgined 0/5 to 1/1 will cause all kinds of problems related to
qgroup rsv.

Patch 1/2 are going to fix problems involved in the above example.

Another example:

     /- 1/1
0/5 -         - 2/1
     \- 1/2 -/

Then assigned 1/1 to 2/1 is also going to cause problem.
But this time it's more rare, and we can afford to reject such
assigning.

So the third patch completely rejects such assign to make my mind a
little more peaceful.

Qu Wenruo (3):
  btrfs: qgroup: do not leak reserved space for
    quick_update_accounting()
  btrfs: qgroup: do not account twice for qgroups already reachable from
    the child
  btrfs: qgroup: only allow assigning or removing a childless qgroup

 fs/btrfs/qgroup.c | 149 +++++++++++++++++++++++++++++++++-------------
 1 file changed, 109 insertions(+), 40 deletions(-)

-- 
2.56.1

