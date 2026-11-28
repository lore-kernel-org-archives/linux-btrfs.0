Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905997;
	b=u4beTF69LjBpaT+MlZ+YxeWFKdrBQFNibGzVL4aqxwBAnSpPywh7eAQKRHjDh7yNHFjP
	 uwKLPg+aufjwX2V0po9D22ot19HoOjngAlQLF8oS9FA8GiseZCsd6nhx25tia2qYKgaaZ
	 bOZAfODX1XJ/vZYmMPYE0FjIDkaq/vbGUz92dTA9Qie7WOFoKEu15cfMACulkqubaFK8a
	 PtxrdSTZ6CDod8/kq8SJYeRDWTerHIms455scCgp9+tzPP8zUJfQpZVXt/OPJl6uUkOMs
	 8DAx28a6emBk7hao/wnj4faj1vhf55VTsVYKWglSE+FghAQ6x4x0G9eaqJdioZF80Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905997;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=/IdIdkSqTXicZGtZ0Z533SjqLJ0B0vttTcqcBpC/sj4=;
	b=2cUEtu+W6wz0w3QvriWJD6+UezzaEf+vVqNjJRacK/S3sEmNoSpuPF08Fy5w78cXFbGm
	 Z1VW9WVQ4DPZbq5S6lBtqTchJsL22A9T2FQVA3d6EcwtQ23Pdj7aWJbeGWuCqQ0WlhQF7
	 66JpksKtjHHciKN4G4GS/J+F9atfXNvsxtYvkSmbrXmA+TnJz4gDbNYZzgIB3K2eHf3xa
	 R4c1OoaHGVcm2ZjTWY8ga4V2i8paSRwxE9b2mbtJgUfhaeuAB8TSQzwKaBOYyEEKy0gCm
	 zFXntBC8Mx3A2LJSyBD+Rz63yu54iOdTKEnHv5p5p4hBmiigoJyfGy8zSMsWFSDOfdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dZZW79d+;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dZZW79d+;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5769606A32A
	for <linux-btrfs@vger.kernel.org>; Sat, 28 Nov 2026 22:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5769606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dZZW79d+;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dZZW79d+
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AAE011F791
	for <linux-btrfs@vger.kernel.org>; Sat, 28 Nov 2026 22:46:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1795905988; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/IdIdkSqTXicZGtZ0Z533SjqLJ0B0vttTcqcBpC/sj4=;
	b=dZZW79d+zCEGcm+Ep5QZqip4j6fxuuIBW7WDEQ7qHfpircyUsgJDiESeu1aBynjrV4pNT6
	9VlliR9sefbYgmCDMyHdq0uqravi2U45HCJXGSSBCfvNXuuz/Nfpr7xILgJBdAzpJJMfQX
	guyBl3CAH4wPhL5OMJiQ6ZfD5jA/lKc=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1795905988; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/IdIdkSqTXicZGtZ0Z533SjqLJ0B0vttTcqcBpC/sj4=;
	b=dZZW79d+zCEGcm+Ep5QZqip4j6fxuuIBW7WDEQ7qHfpircyUsgJDiESeu1aBynjrV4pNT6
	9VlliR9sefbYgmCDMyHdq0uqravi2U45HCJXGSSBCfvNXuuz/Nfpr7xILgJBdAzpJJMfQX
	guyBl3CAH4wPhL5OMJiQ6ZfD5jA/lKc=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 942A813485
	for <linux-btrfs@vger.kernel.org>; Sat, 28 Nov 2026 22:46:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xu9MEMFZC2teUQAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 28 Nov 2026 22:46:27 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 1/2] btrfs: scrub: reset write_error_bitmap for a new stripe
Date: Sun, 29 Nov 2026 09:16:06 +1030
Message-ID: <29304e3f381a1c9879cfe1eb9c605f0378b73d0c.1795905947.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795905947.git.wqu@suse.com>
References: <cover.1795905947.git.wqu@suse.com>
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
	NEURAL_HAM_SHORT(-0.20)[-0.998];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

The member scrub_stripe::write_error_bitmap is set when a writeback
error happened.
But it never get cleared when we move to a new stripe.
Thankfully this only affects zoned write failure for now.

Clear it to avoid inheriting the previous write error.

Fixes: 058e09e6fe7c ("btrfs: scrub: introduce a writeback helper for scrub_stripe")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/scrub.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index c8da03e14094..9ce22c069a96 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1662,6 +1662,7 @@ static void scrub_stripe_reset_bitmaps(struct scrub_stripe *stripe)
 {
 	ASSERT(stripe->nr_sectors);
 	bitmap_zero(stripe->bitmaps, scrub_bitmap_nr_last * stripe->nr_sectors);
+	stripe->write_error_bitmap = 0;
 }
 
 /*
-- 
2.56.1

