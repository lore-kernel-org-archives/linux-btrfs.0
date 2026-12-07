Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680437;
	b=FarMJKGc6Iti1E8oquj4yCsJR8UG7bzKjWaZa0vRTHa9hn/Iv3NoywnVhOIXwxm7zyOa
	 Sxao7BMiXkhyluEBtfqbCRFGYMQnM79Tc3a9LQQ5mz4j2K44SFMiWJYx51mqJX5sQaYXR
	 bnHf4gn/i48HCkoW/ejIWegP/UB9Xoe66rvtfBqmc9sdoxdVHr0VbYsskIEj4FMh2BtuH
	 Pkb5c/dEHMNwq5BaDnvKA0xCT/lVDQ9MUyQYgrcXucMspe30mEFGe6E0nHVD//8uubdep
	 MsE4lIcB8KSvLXFtjA3Pk0j6fe1KEJKDCZylwErJ03GoJja9OpAFhEpHQ9uaVbDpz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680437;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=wy911UVgnhDj4wssPLrHEgx3VhJ84FLzyEVFOfT1AOc=;
	b=mY/bKCYALQVGvNBu19H2rNHsfObx5QRG9xHGRZbXh/Lex3hjzz60fjqi6RgT+FMyc4HV
	 E8aJQ+XD7Pu6MZ2jJ6SHIKdnTCaAmrMjfTte5EtcK3K0yk3Kkh9FEeI/MXIKOBEgabpqS
	 sXlzNEOA1bPQ64uvrzr75aV+kKLCkngtiYmiPYUMpu2PnCpOCHEWvWLXCvmmpZ3JMtHqI
	 zZN/ePnfAUurhrsqPc08tX+2QBy9QzKPDxBOziCQLncETmHtJeR57mLmXuPYr68ef3yhw
	 C9BSkd9SypSWOzIWAW4HssNsR1GjF25rh6G2YMyLqeQLnmPVz9dMq+Mm53L6HpBDuXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=bKkYbxoH;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=bKkYbxoH;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5C4606A31C
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 21:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5C4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=bKkYbxoH;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=bKkYbxoH
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 751CF22AC1
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 21:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796680435; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=wy911UVgnhDj4wssPLrHEgx3VhJ84FLzyEVFOfT1AOc=;
	b=bKkYbxoHejVdZ/hO90d4egijWduQr7BW1oCcwxeTJklyWtYloCGyC7iK8ZAFuOMMXxwU6F
	4i7DZSyYeDTVSxxxjtu9rYXnzrKHnHCfCz9G6dTjU5eKGO895QuKcmZF1CaxvsGKMypYGo
	r+wGJdFoVnylqKfNvyv9W2P4kiIUtiA=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=bKkYbxoH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796680435; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=wy911UVgnhDj4wssPLrHEgx3VhJ84FLzyEVFOfT1AOc=;
	b=bKkYbxoHejVdZ/hO90d4egijWduQr7BW1oCcwxeTJklyWtYloCGyC7iK8ZAFuOMMXxwU6F
	4i7DZSyYeDTVSxxxjtu9rYXnzrKHnHCfCz9G6dTjU5eKGO895QuKcmZF1CaxvsGKMypYGo
	r+wGJdFoVnylqKfNvyv9W2P4kiIUtiA=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5466C1352B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 21:53:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id p5YXKfEqF2vKLgAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 21:53:54 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 0/3] btrfs: qgroup: various fixes to complex multi-level qgroup corner cases
Date: Tue,  8 Dec 2026 08:23:28 +1030
Message-ID: <cover.1796680261.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 751CF22AC1

[CHANGELOG]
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

 fs/btrfs/qgroup.c | 148 +++++++++++++++++++++++++++++++++-------------
 1 file changed, 107 insertions(+), 41 deletions(-)

-- 
2.56.1

