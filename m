Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797749451;
	b=t7OrKyqEGbBiDTV8HBCkLv8DvRgNRBIvpL8o7dQj9Yk9dbLsM7jzzDrIii4y+u3xXWfY
	 ffNKM6Z2JJsJRg6dWQCfNEglc5YKOS8hFuiHL0YLHbN5ojF3g1sqiD82ZM01iPlZKwdfz
	 OPyk46/zMw6zwaXhx0m4R5uwggO0GlbjAJgB3D6YyKgGGi//rCqjz1fEbe9vhmIR/wWti
	 G9THDF3oJnhXyYc5N3KmGo1DUhvdScjEO92DYpdmDeqVTkDqtNOLlhyv0GP0ZOIA3JuSQ
	 lVKw5G1pb+1JLrFYJOZUF/TrsRHn4nHzLL4wwjiPJ5PFIP/F3nd6HnWOrBszw+kpX5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797749451;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:
	 X-Spam-Level;
	bh=l4/3Ehd2o8pVECD1pSU32Kuq7YM4cU99MhE3kEC9kTM=;
	b=OEJgHrbK5APMMwtfkb6OjMh/Waj4xn23n7X/QFeUe00PjC+VD592/xgx5tG/FEnT93kz
	 hBbmibSJOEdJtskEndnEO1SdqxtYIpYq+IWBUm9SUDHSnpIdsgHX1gHZFpVXW2mZOmdvV
	 q9e47on1UTnrYHdDXCryBqKguoyS5XAUsQ86Y/wZTKRotka14M6cTKKPAinAmRKN+go5r
	 CDI43GuhrQO7dP6TghDmhNJlwp7TE6e/P8ANEy9cnXlEIkBk98zQUuCz0hhpBcgvWfRIl
	 6pyoxMFAON/GvvSQ5rZMpCpGsWOYQw42KpJEqjxzAcHgRVhjLehnJrkD/4UhZWxvGjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=AchMH4go;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=AchMH4go;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F9A606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 06:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=AchMH4go;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=AchMH4go
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 498631FAB6
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 06:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797749449; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=l4/3Ehd2o8pVECD1pSU32Kuq7YM4cU99MhE3kEC9kTM=;
	b=AchMH4goqXJTenvA/SKv4VXfBTQ5JbYOabR7D3Fw3Utd0GFyFKJzFaORIRa2L3anc0jvZA
	trP2CwJQoXYLtBuIEWKPokGXasIcQPBQJ4Et715PWD3HGiwLXMdO59E8fBLW/4zItpssAY
	mPcAu2gmCJzSIotzbN5j99WYQ+bsA6I=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797749449; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=l4/3Ehd2o8pVECD1pSU32Kuq7YM4cU99MhE3kEC9kTM=;
	b=AchMH4goqXJTenvA/SKv4VXfBTQ5JbYOabR7D3Fw3Utd0GFyFKJzFaORIRa2L3anc0jvZA
	trP2CwJQoXYLtBuIEWKPokGXasIcQPBQJ4Et715PWD3HGiwLXMdO59E8fBLW/4zItpssAY
	mPcAu2gmCJzSIotzbN5j99WYQ+bsA6I=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2D1AE13533
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 06:50:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id UgdQHcd6J2vMOgAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 06:50:47 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: dev-replace: fix the incorrect error message
Date: Sun, 20 Dec 2026 17:20:25 +1030
Message-ID: <de11a9bb87ed721f2832b7d6bc73cb9a1dae24d5.1797749184.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email];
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
v1:
- Split out from a previous patchset
  It was the first patch in "v6: btrfs: dev-replace: replace_task related cleanup"

  This patch is pretty simple and small, passed Sashiko review,
  shouldn't be delayed by other patches in that series.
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

