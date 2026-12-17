Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480743;
	b=YiPcnasj0bYgUO07VBMm1zdttirW1QBp3wl+c2XCd0Zc4zLg1UL7CqjwoxeEuZ61/3bC
	 Cz2hU56Vi1Gq/mOZVFug23gdK0ggU4d1KfJfw99ibXpCr9x3xkPtuSMepMoCkD9mcJSyd
	 BHx1Ii4BVLn8/4Df9TsBUDrCfaoyfoeQz46siSgOe4HeklwGKAkAnBlXPmL8rZMsC8XLB
	 SchR+BWoGL2XBW7MONbej3MDm2SEC77M7BxYpcmxYP/OBqX7aVbPZZYmbfSCaCM5Ru1gC
	 mwfadLiQwEx3ocL7B3qlSUKjHq4yZT7K7UY+/ueZMtZQTJv5vU+N6Q1skUCtnQczW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480743;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=zMn6FZkWZsi8uYHGUU8DhQpY9N3+g7Mf6nKqxqOas4A=;
	b=YP02b/D7psiTizCr1qppFsHh8hrBEqKVV9CaJjijh8rARiTBRmRslTT4vFJHc3CKCBbw
	 LXGj4Y371rHpe2PT495YHF3aGE0cjlc1KKt0vTBZYjrj9LXcVt5xg8v2bfGHmyDcljuKV
	 KrE2CUTIJgxXPMmOgV+uye5JfQs0wQiE3TK2V9HZ2pBP6ixL3TuUO5CUCC9jlOy4BXBHa
	 b88gXjTnwSrPgoj5CEWQVICH1xESPsyiu8SPMxK1SImVrz5EbHSaAMm615bF2pKuEvjb4
	 BygoEZnWZ2WjWJWDL5qzPflu/Bk32SMsTThNzlD8sceLp+hChfbIGE895wN2h3HwrrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sJNiyPEu;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sJNiyPEu;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E74A606A322
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E74A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sJNiyPEu;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sJNiyPEu
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B9BF41FAA3
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480740; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zMn6FZkWZsi8uYHGUU8DhQpY9N3+g7Mf6nKqxqOas4A=;
	b=sJNiyPEujN9AK5SXJEh/n5yDyd5bxJsbeS5MN1nVMrj/bc68kZCswfkqS4DLZSGyedHT6L
	6728N433KrRaA6wlHluE6rXACQzoL7wHHevidWwtpT9jqhLc4z+oipY1zuLXHwPD1oQQWV
	Gwfq1G3R68oZ8V8qQJchyWY7ifnXugo=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=sJNiyPEu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480740; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zMn6FZkWZsi8uYHGUU8DhQpY9N3+g7Mf6nKqxqOas4A=;
	b=sJNiyPEujN9AK5SXJEh/n5yDyd5bxJsbeS5MN1nVMrj/bc68kZCswfkqS4DLZSGyedHT6L
	6728N433KrRaA6wlHluE6rXACQzoL7wHHevidWwtpT9jqhLc4z+oipY1zuLXHwPD1oQQWV
	Gwfq1G3R68oZ8V8qQJchyWY7ifnXugo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B116B1348F
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:19 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HNV3Lx9hI2szJQAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:19 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 2/5] btrfs-progs: map-logical: use sectorsize as default length
Date: Thu, 17 Dec 2026 14:41:54 +1030
Message-ID: <9be551a81def495c7e8e621cbfa3ab873d9b2754.1797480682.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797480682.git.wqu@suse.com>
References: <cover.1797480682.git.wqu@suse.com>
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
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim,suse.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: B9BF41FAA3
X-Spam-Flag: NO

There is no reason why we should default to the nodesize for chunk
mapping. And for a lot of cases we are just mapping one data block, thus
using nodesize makes no sense.

Change it to sectorsize instead.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 btrfs-map-logical.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/btrfs-map-logical.c b/btrfs-map-logical.c
index ec5eae7dc9ee..db6bc568407c 100644
--- a/btrfs-map-logical.c
+++ b/btrfs-map-logical.c
@@ -236,7 +236,7 @@ int main(int argc, char **argv)
 	}
 
 	if (bytes == 0)
-		bytes = root->fs_info->nodesize;
+		bytes = root->fs_info->sectorsize;
 
 	cur_logical = logical;
 	while (cur_logical < logical + bytes) {
-- 
2.56.1

