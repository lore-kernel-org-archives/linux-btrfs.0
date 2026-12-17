Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548782;
	b=C87HWiWQdJTdeRaQPCsoM7ev2VyrCjWOhmdEV2W1Q/8j6iwTJuNdbS7vklZyCwHTIKqN
	 PEuEYoTl0QN6xIBRm1q6I5oXyfowHFxGO+t8WfjjtVU3xj+7ZNMK3DtXnRVKtXxsU8xT4
	 VqZ4rFv+6scIaikIzZCkILCXDTs6B94WuVIwoHqDIfjOLYutweZtB1Byko0HqNh1HM8Qh
	 AYz0x8OnrcDaihaG/giGxIwpWcGh0jfxGF3X/h8p0CnaoJ9KMKssmBtSA2zXKi+K/KsIS
	 b7rgPcI8SHNcWWQo+6Lt/h0W8Rvr8rxSKvjnlPdkN8xQhCW8oXOkJObzxbJrsVtrJ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548782;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=ewwIvBgmceyDdSAo53mKxDGQ4HFt8Bw7Sr9hms0zmxk=;
	b=2GP0UUXYnmG5uaD6DxS+MMRCbJuAxy/FGdJ3nER9wGP4yDHWeCfWWK/M/GeccrB6Y0pp
	 Wqeme9LzQwxNbpfsEPl9W9OLRPFAVZB6Hfz+ehwCyPA6cXJnHK9MLfPy2wuCzZWjJ7ZZC
	 85y9appOvT6oOpZ1RsK8MgicAu3K4gI2KjMqZuTscfLfpWBAyTeCKn5seBlX13IbUqbG5
	 4jimFqRIFrpnsWNsIOdWHslXAUoOD100RnfmDRUbmESR6wdGff0GAbhVUs8TP0eSbsF65
	 DcYtJLgIOkGoP9BXQ45w50ebod9xH0q7U1NleuSkQ5RQv85QFhdDJVYP/GloCAgWFPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=J0pgEvsQ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=O26OWSMi;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF71606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=J0pgEvsQ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=O26OWSMi
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B4D5021F6C
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797548780; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ewwIvBgmceyDdSAo53mKxDGQ4HFt8Bw7Sr9hms0zmxk=;
	b=J0pgEvsQjXYVx3O2afRLZzPkkqVaMIBJ1PMUj29hpcA/y1/VGxqZUbN8v6T4ju318+72jy
	804X9DRM/2vfKTlC96E3PzZXl9yErtrFKCU5AmZYCazKYrXa0oxfleIb4+LZW1abF+iBy2
	A18bCtjn9Qk95aCHafkTr7lyhvijI+Q=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797548778; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ewwIvBgmceyDdSAo53mKxDGQ4HFt8Bw7Sr9hms0zmxk=;
	b=O26OWSMiXm38sbTr6T9gRG9JN+xTIDy8nTaMvBTv9q/WJxP60f6O2xZxmJR8/5Ym177FLM
	TCTHoT9e87LEvJ7WBwLUmuTGeQYyR00X9bpsWh+5+8gqWdpfD2mcKrw8YuMQkdo2uC86O7
	KUCBd49jMZXXXIW6S8vEWS1uvEve6RM=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7773B1348F
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:17 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Ow2iIOVqJGtHEwAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:06:17 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 2/2] btrfs-progs: tests: add check case for special files with non-zero size/nbytes
Date: Fri, 18 Dec 2026 09:35:55 +1030
Message-ID: <1022cd6c2d71c7e7da8ff264696f34d81b91ea29.1797548657.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797548657.git.wqu@suse.com>
References: <cover.1797548657.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[vozlz:email,imap1.dmz-prg2.suse.org:helo,yilq:email,suse.com:email,0qsq:email,q4jrjma_4:email,x3k3_f:email,pxo:email,m:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

The image is created by mkfs.btrfs with ^no-holes and --rootdir, containing
a block device, a char device and a fifo, then corrupted by
btrfs-corrupt-block:

- block (ino 257): size 8192 nbytes 4096
- char  (ino 258): size 0    nbytes 4096
- fifo  (ino 259): size 4096 nbytes 0

All of them should have zero size and nbytes.

The case is lowmem repairable, so both modes are tested for detection
and repair.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 .../.lowmem_repairable                           |   0
 .../078-special-file-size-nbytes/default.img.xz  | Bin 0 -> 1948 bytes
 2 files changed, 0 insertions(+), 0 deletions(-)
 create mode 100644 tests/fsck-tests/078-special-file-size-nbytes/.lowmem_repairable
 create mode 100644 tests/fsck-tests/078-special-file-size-nbytes/default.img.xz

diff --git a/tests/fsck-tests/078-special-file-size-nbytes/.lowmem_repairable b/tests/fsck-tests/078-special-file-size-nbytes/.lowmem_repairable
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/tests/fsck-tests/078-special-file-size-nbytes/default.img.xz b/tests/fsck-tests/078-special-file-size-nbytes/default.img.xz
new file mode 100644
index 0000000000000000000000000000000000000000..7e1790a52856294a1f65f52f0953e1552b390d36
GIT binary patch
literal 1948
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

literal 0
HcmV?d00001

-- 
2.56.1

