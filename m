Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480748;
	b=Gg7lDC43tErP7E7TW0fk47+I++Q/UP7mQ1qBYAN+4n8jC3RbtRvvL25RrQpnaj/Jup4f
	 Q+RgbwHKOMd4k4dTH/2ffLTVaL72w3tFF+gXEn9LS0bW7hwll+URSap8X1PnbTXqmRswB
	 ZpxXUi17cBZGh894QAc6ByvpAb28xWMWxC61TD1ZVTFeaIXMBF1D+EdEBr02U3PPCyh2T
	 1AYE02ipYFIlGURzygkk6NyY7aIobbKYJODxL5aDn8AeM/RHvdPP9Blm5ifbORoi4/oxp
	 1be3pi47ici1tO7qxdSgAPFob56FeE8yMQS0Jy7Q2xz6YvD/82ns2Us8EZFHg1CKpLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480748;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=jcl2VW/E1/kY+XxB5LdoZMfCnPugZLiEEA1GKSR7Whg=;
	b=oP2m0a/HRTb3oEj7PQVITX8/W1nULniaIz6HfQwrGNEpmqVey1sfTDdxBCzdQAzEvSde
	 nObl9Vaet+vozzl0ChOhdVaBTedCYXe49OrBX3oegpAEhKFDiGCIEUiif8yyVgJoApxuo
	 G1bLRDhXS7UO7GZGPhhwp/efvmk4sdApH0zHs9B+9f6EakuRLOjW7zogX4K18DxPDfSKI
	 PhCQkD8UYuoqG/ofN65/MxWEaWWWQa9Mql3dcbRv0TG+9LmOfTx8ewACOraVjAhX8FifY
	 cUVEK564qGLWgDzdIY/EbXDwe18CRZ3PngV3xZkDKbod9sGQNElpQ5HRoFnZ13ZmYTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yus1nrEH;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yus1nrEH;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7808C606A327
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7808C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yus1nrEH;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Yus1nrEH
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A76181F7A0
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480745; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jcl2VW/E1/kY+XxB5LdoZMfCnPugZLiEEA1GKSR7Whg=;
	b=Yus1nrEHezeyJ7MEm9LiGhEuroXUEvXyCil8KD8SXLjEa+sw+uX/YQuWk/325Qr8ZFeqA7
	xwW7YMX5Ahf9Mlki2MwSan9h3mydf3PxjMEuWg6GbN3KvZvT3r5Az7UimZPfh3b5UNNs8P
	AthvkqDmlbwerg0lLzGu0DchX8Q+bt8=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Yus1nrEH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480745; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jcl2VW/E1/kY+XxB5LdoZMfCnPugZLiEEA1GKSR7Whg=;
	b=Yus1nrEHezeyJ7MEm9LiGhEuroXUEvXyCil8KD8SXLjEa+sw+uX/YQuWk/325Qr8ZFeqA7
	xwW7YMX5Ahf9Mlki2MwSan9h3mydf3PxjMEuWg6GbN3KvZvT3r5Az7UimZPfh3b5UNNs8P
	AthvkqDmlbwerg0lLzGu0DchX8Q+bt8=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9EBBA1348F
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HNV3Lx9hI2szJQAAD6G6ig:T6
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:24 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 5/5] btrfs-progs: map-logical: handle error of output file opening
Date: Thu, 17 Dec 2026 14:41:57 +1030
Message-ID: <02797af0b2181ae18b0298f87e570209bee49edc.1797480682.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: A76181F7A0
X-Spam-Flag: NO

Return an error code and output an error message.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 btrfs-map-logical.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/btrfs-map-logical.c b/btrfs-map-logical.c
index 944a8a916643..1df424da71c2 100644
--- a/btrfs-map-logical.c
+++ b/btrfs-map-logical.c
@@ -230,8 +230,12 @@ int main(int argc, char **argv)
 			info_file = stderr;
 		} else {
 			out_fd = open(output_file, O_RDWR | O_CREAT, 0600);
-			if (out_fd < 0)
+			if (out_fd < 0) {
+				ret = -errno;
+				error("failed to open output file at %s",
+				      output_file);
 				goto close;
+			}
 			ret = ftruncate(out_fd, 0);
 			if (ret) {
 				ret = 1;
-- 
2.56.1

