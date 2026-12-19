Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714883;
	b=lQntpFYgAR/GVJ9ehx4r61uC6PaVp3vl3ryz7ve0scgbhyLiWq/R075NvSR0K/J/nB6c
	 afXOijp5pB3dyw3IjIykxXOgomM1T1iEVlnEQzjEvHcOL2RRrADMR/fpodEGLXC+4gB1i
	 ItPs7lqUBRQNf4/M8XMo0r2K1r6Eju6o+h4C6EmhPADSrOfec+jOIW/jk/Jzcdo/MDR7F
	 Onw8T1JFTvie9yTXkM4Q1joNY4/rVqT3e5Zs3GisiaCJ4MBOL631LFezuYPVTvYJ0KrL6
	 FBpbUHL0/c07crcgOs9iR/gVaT5iH+DQJdl5J392ZcAU2/X1tVyoLK/QRUg6tXj1IuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714883;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=fJTpcXAjSXYGgi1oX8HnZYLTNhj4GgH2ak6CgYTKwOA=;
	b=gxjshSPOai5GbA94JrHJ57Rxr+7Y4eQJv7NCxTfPuAih9H2sZjVW3j+37RDtNeCJjohE
	 c6DrVq6MI4KhE7VvJ+tTL0F6teQjDyzWadHpU8HFryYtutzvFvk0dzFad68xZo0wiRiFk
	 AszRuT6q7jTcS87OXDY15GbJsWL9VhXYq8cmsp3Xf/LbhO9NfukpuctViEbz/Mj5AG0nu
	 3IGbhijrKNc/Pa0XO0M53uaRRJ3fcEA6mr2Mk1ww6YaQMxlYnhS+nN8b+YtxiD0JiiOpG
	 SGJ2hvqVNIdGguIoy7fbd7iRiCvOXpYm/oL8cFKLZi5FgbTd4dmUbThwFebVBIsD+Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ctuAMQWZ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ctuAMQWZ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC796606A32F
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC796606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ctuAMQWZ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ctuAMQWZ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C662F22360
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797714880; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fJTpcXAjSXYGgi1oX8HnZYLTNhj4GgH2ak6CgYTKwOA=;
	b=ctuAMQWZtlqIDY/4Ohlohg4DfZ0JlyN8fuv7CA5e1F8zts9Yl0qRVmDe3g1IKjqfkhyDSr
	u+XQK8YjrcIPDEf2j8F4rebfDlNeCL6SWse+zBtUXrSiN7gqLF1H4g4N9uCIkdrNT9Wooz
	w5dlobnzr104mqmQrA0kAdDsRIWxRMg=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797714880; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fJTpcXAjSXYGgi1oX8HnZYLTNhj4GgH2ak6CgYTKwOA=;
	b=ctuAMQWZtlqIDY/4Ohlohg4DfZ0JlyN8fuv7CA5e1F8zts9Yl0qRVmDe3g1IKjqfkhyDSr
	u+XQK8YjrcIPDEf2j8F4rebfDlNeCL6SWse+zBtUXrSiN7gqLF1H4g4N9uCIkdrNT9Wooz
	w5dlobnzr104mqmQrA0kAdDsRIWxRMg=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9401C1363A
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lu9fEr3zJmuSKwAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 21:14:39 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v6 1/3] btrfs: dev-replace: fix the incorrect error message
Date: Sun, 20 Dec 2026 07:44:13 +1030
Message-ID: <de11a9bb87ed721f2832b7d6bc73cb9a1dae24d5.1797714618.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797714618.git.wqu@suse.com>
References: <cover.1797714618.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

The error message for a failed dev-replace is:

 "btrfs_scrub_dev(%s, %llu, %s) failed %d"

Which is not showing if this is dev-replace or a regular scrub, and not
consistent with the finished or canceled dev-replace messages:

 "dev_replace from %s (devid %llu) to %s finished"
 "dev_replace from %s (devid %llu) to %s canceled"

To reduce confusion, change the error message to be more consistent with
the remaining two.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/dev-replace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 8516227c01fe..5d20a98f2446 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -962,7 +962,7 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 	} else {
 		if (scrub_ret != -ECANCELED)
 			btrfs_err(fs_info,
-				 "btrfs_scrub_dev(%s, %llu, %s) failed %d",
+				 "dev_replace from %s (devid %llu) to %s failed %d",
 				 btrfs_dev_name(src_device),
 				 src_device->devid,
 				 btrfs_dev_name(tgt_device), scrub_ret);
-- 
2.56.1

