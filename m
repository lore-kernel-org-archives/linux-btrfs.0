Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672105;
	b=bOHzq3GmGBI1OVE2fWhwZ8KrmaaUC0v11HioWrFxxlIj3Rk72PRVM307Q594l+skKdFE
	 JxCF1GJD7UUPZsLZbmqrB2qnHWVUXlV4xTQXHVV6wzU4oBlaSXs2kSAdwwQmXQrWNo7q2
	 4UnjG83xFk2ClkDEDXcZX2MQ1NB04xLnNi26Wt13tXeqHBul+THCMcnQaNbKijcZpn/e1
	 O1PDi4tsyLwGF+tpVl4QeCp/bxz4neh61Hj4WWPVZSD3VYmZfYP19QHFSVXrg/reo4f8s
	 PgrQAmZwpP6xq6zjMhkl6phFZ9PuywYiE8JKuFjW6tn1wOwSC1MR/5j5EeLtjQ/PsiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672105;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=fJTpcXAjSXYGgi1oX8HnZYLTNhj4GgH2ak6CgYTKwOA=;
	b=4Or39blZUyEsPwgGcI95dVo9iTVF7QsNjWueaSllLSuFuzX0Hmpip1+9lZWza76Nume5
	 O9rUao+IdkXLUJWIS3oKfUGhhvZbUHs0mu7ki0cZlc5NWSOCM15Tr6/2MdbemWEP0/6jE
	 DvcYqd+aZO4uRe0fDjPi7q7eY6C8UqHMXJDRfVbHbBeydqk+TWZ3+btVtgKFKvTqu3Mqk
	 IPBiYRrZeMZjbW2dirTOMZXMAlDKmpwP8sFMJ4NC630eXVPBgkPMhqcJsTzdASzx3sjfn
	 ymjDKyZUG9FDnsYjqkOhmx7st6BNHvCEwpvMTCc9TY8cE49S01V266PqhDQeQSvYccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qI7K8pFi;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qI7K8pFi;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C35606A338
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C35606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qI7K8pFi;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qI7K8pFi
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 856471FB30
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797672103; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fJTpcXAjSXYGgi1oX8HnZYLTNhj4GgH2ak6CgYTKwOA=;
	b=qI7K8pFiMKVMf6oRh0OY3LzEdu2tGyu25h2sitVQFIy2diBqCHtN1ZNGEAmTH1UgqEUNlV
	pP4cvs0fP/oMIPC5mQCOccT0KpGLQtqKezGS+4IEdDwc72ufOvuuiuGFz9wwb1HsQKXHeW
	wIqHzKgz29qvf8nJGe8rlTlX155A+Bg=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=qI7K8pFi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797672103; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fJTpcXAjSXYGgi1oX8HnZYLTNhj4GgH2ak6CgYTKwOA=;
	b=qI7K8pFiMKVMf6oRh0OY3LzEdu2tGyu25h2sitVQFIy2diBqCHtN1ZNGEAmTH1UgqEUNlV
	pP4cvs0fP/oMIPC5mQCOccT0KpGLQtqKezGS+4IEdDwc72ufOvuuiuGFz9wwb1HsQKXHeW
	wIqHzKgz29qvf8nJGe8rlTlX155A+Bg=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 88638134F4
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id eXr5EKRMJmsXHQAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:21:42 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v5 1/3] btrfs: dev-replace: fix the incorrect error message
Date: Sat, 19 Dec 2026 19:51:20 +1030
Message-ID: <de11a9bb87ed721f2832b7d6bc73cb9a1dae24d5.1797671812.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797671812.git.wqu@suse.com>
References: <cover.1797671812.git.wqu@suse.com>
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_NONE(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 856471FB30
X-Spam-Flag: NO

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

