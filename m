Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325159;
	b=GZMtHZfHInSYEfRtM0EfM05lsg02iwY3tgEK1OoSa3lYt+o7ScAzwMDU6B6Z0GRXQG9z
	 yEBC57YhQbNnIys5pB2hW/OpSGK/23QcSVKllrWriqBQRVupzs2y+z3famZAgy5DnaUP/
	 0Lndif67+5S2opKDDWGurMOwmjFLm3/SMhOcZjpKnDkxawnjYya4jRElJxE1NHuQPTUtO
	 r3G0qNgv1UcSQDFWjMGerGEJcYlK1M7utVxe4Gc8IrlSO1mVN3NRm8oMHmwfVIGlYQccx
	 XPSe3C1PiN4UaZ8zcnGlN0MngYjEOI5nilIxNFQNfKs3Im8pkQOBNPkvTqSocabXCbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325159;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=zAKOnbC5BEx1NmCgSqqDaGSAspm7TZKe8kXNVs9Rr3o=;
	b=VLbJH1krsFJ1iL7xLRfHr+rbRXAMR3o5cq9vynLfqagHn7tU7r4tShDK2FuucHPw7jNn
	 zQfPQ+7kuZYbT2FYd+vhn1iiB16L4Y72UFf8PmyRWIfeTTp5r4ARWCyHsybD9D0eAHWNd
	 TzdhU+GHX0AJfEXUho2DT7HDk4QYGh5cdFKq+JimsR5GZudxICmHsVybGDJvWZWw0qhVr
	 3+eklyTD3WBVSis6/X9M7pwQNN+OJEanKE1ksYp0hhlCt5C1ofjdKbrjUbwZ3zb6ENTdy
	 aPlZlWWcypRoM65NebXv2Hrip6XaBS10TmwbZcBKLOOF2tL4zmH+sdkOCOr2DViu4Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="Iq8ag/s6";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="Iq8ag/s6";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B7A606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Iq8ag/s6;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Iq8ag/s6
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 67A051F78D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797325157; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=zAKOnbC5BEx1NmCgSqqDaGSAspm7TZKe8kXNVs9Rr3o=;
	b=Iq8ag/s61fTI4cLYHC3hWiIMzV56s7xhau1JTpnM/FsPS0GTmGrZVOQK33nLoJrSZgApEu
	ekOh/i9CpZmYBoRufrD1x3dPuakG+wLKWuuzMHG1AJfP/i2oGNzv21lFEpJ7PgpKmxAK9a
	0cHb/TWJZId39Vdn92FG3Ol9jM8lRhE=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797325157; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=zAKOnbC5BEx1NmCgSqqDaGSAspm7TZKe8kXNVs9Rr3o=;
	b=Iq8ag/s61fTI4cLYHC3hWiIMzV56s7xhau1JTpnM/FsPS0GTmGrZVOQK33nLoJrSZgApEu
	ekOh/i9CpZmYBoRufrD1x3dPuakG+wLKWuuzMHG1AJfP/i2oGNzv21lFEpJ7PgpKmxAK9a
	0cHb/TWJZId39Vdn92FG3Ol9jM8lRhE=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5F1FE13505
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id osKcK2MBIWstBQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:16 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 0/2] btrfs: validate qgroup levels
Date: Tue, 15 Dec 2026 19:28:51 +1030
Message-ID: <cover.1797325049.git.wqu@suse.com>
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
X-Spam-Score: -11.80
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
X-Spam-Level: 

[CHANGELOG]
v2:
- Add fixes tag for the first patch

- Fix the incorrect qgroup level check condition in the second patch

The first one is a low priority bug report from Sashiko, where unchecked
src/dst pair can lead to incorrect in-memory relationship.

The second one is to reject invalid relationships in tree-checker.

Qu Wenruo (2):
  btrfs: always validate the qgroup relationship before assign/delete
  btrfs: tree-checker: validate btrfs qgroup relation key

 fs/btrfs/qgroup.c       | 10 +++++++++-
 fs/btrfs/tree-checker.c | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+), 1 deletion(-)

-- 
2.56.1

