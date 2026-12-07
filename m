Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635670;
	b=w7Urt4++CansEpN98+EI6UyVhYQTyH5tboJ0LfYIiOhMxmy3nxEkYcGcF87pMxLj40PB
	 boZ3s3702AndoK9xUW7xI2qXm1LLHLHJ93Kspi+spJvrVo8FKfUYONwSbm1KzufV/NVBV
	 6p1lvGCwZ7Nw3QbPj5a/qHVoyHTsuUnrQKSaxvprl3/CzNVlGoWKkJyZtAdjWOo3gRnN+
	 AqVFw1gfDDE78J3r3KOBi26N6QHyH4fPhDS9nPOn4nQuIEDJsXQMoy7dgZAtHq0x1Cmz0
	 HJOoGsZGQunxhhs8fE5outhd5om7v1yM+l3tu/SGKAaKurKSvfAcP5l3hf6kBk1ByVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635670;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=FpiXvzEcPLCL3tg62ttkJnh5CVplMG1kKmPnHDcFTjs=;
	b=kiDNmfpXxfsvZx8eSHPXvEOZLJDrZW/0UKxxROof1wx30QjIbfUZIUkMGDgu29gva8rN
	 CqK2SOjNrc7Q3EOqT6EfL+BqyiYEcTK8D4VltFKhpIkygcr6ptJ919rWUmVoPprU90Vls
	 90ZMlMdLu5F5pKpbP+/pQvN018fBspI8Y70GljA/DI9wg2SIUhSvnuZJ9RTp1MDmRygUr
	 WMXUxnFSDp0w6pNH28jeWK4lB8XZeb8Es3+0CkoSBzauvrYm4VM2xJNg7TQanfj1oZhGg
	 2aQ/wmGb+dRDc8r+ZIVui8g8ufHt27m5gCPSioGtgfXF29jXP3Pxerd6gSmiMvUCvgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EpeBeoNS;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EpeBeoNS;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E38606A31F
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 09:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EpeBeoNS;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EpeBeoNS
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id CE8006AC37
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 09:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796635271; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=FpiXvzEcPLCL3tg62ttkJnh5CVplMG1kKmPnHDcFTjs=;
	b=EpeBeoNSs7usViB5G6Y5Sy/QMR1ox6oLTCIk9N8roTnOb5m5q6vOmWOLQFaD/6/HyKbSF5
	WkCkFNN8h2Afiy9hbnmZ0NcbLoItig5gXQEFFystSxJuhamWkZkgOks6bpCmU5LuSL+f5m
	ZJxnctKv4Rt+nxk6vOG9FEAb2DPt9qk=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796635271; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=FpiXvzEcPLCL3tg62ttkJnh5CVplMG1kKmPnHDcFTjs=;
	b=EpeBeoNSs7usViB5G6Y5Sy/QMR1ox6oLTCIk9N8roTnOb5m5q6vOmWOLQFaD/6/HyKbSF5
	WkCkFNN8h2Afiy9hbnmZ0NcbLoItig5gXQEFFystSxJuhamWkZkgOks6bpCmU5LuSL+f5m
	ZJxnctKv4Rt+nxk6vOG9FEAb2DPt9qk=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id ABB041352B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 09:21:10 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oZrbAoZ6FmtnKQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 09:21:10 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 0/3] btrfs: qgroup: various fixes to complex multi-level qgroup corner cases
Date: Mon,  7 Dec 2026 19:50:45 +1030
Message-ID: <cover.1796634429.git.wqu@suse.com>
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
	NEURAL_HAM_SHORT(-0.20)[-1.000];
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

 fs/btrfs/qgroup.c | 145 +++++++++++++++++++++++++++++++++-------------
 1 file changed, 104 insertions(+), 41 deletions(-)

-- 
2.56.1

