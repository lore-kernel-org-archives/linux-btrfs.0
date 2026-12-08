Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705754;
	b=ApJHk33zQXkeCtW2tHOng0m+wnITI6ne1AP+Mf519A+f/PmAAToUFuYvht9zKPNVKASL
	 wGOqA/9zGQDyIOaK9YGIXA6ctC/AJxhQj3DnHsz0deV4ms4tVexDYRc2f9n0VwPEiJSS2
	 /L2usHXxkhJFHtHzDdvaVUbMbV88UDfmkrXhm7bZZ2wGjBihcCjbAsp/rz4AQ71ZbhJiH
	 6IZn3StCrCWVX/r/9YMNlw9X7KS3wL0Qmo5TlA71X7NT5nszsGn+OS7HqaaH1iEluKFR+
	 NU231UtOCeeQ+3RVYOxUKF/odP7RYy2P8+1/04mpSZ/uLTiXUZLlTvyrhp+IyU2Qo3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705754;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=Izb6jvRz3BZwD2dXKAYrV8pijnM+hsdnPAi1MwuW0aQ=;
	b=5J/7ypca6yCP9T4oekpqqyO/9D6gx1JZlzigDoIJc+DjFU95WXHJtFUgLTxbF7b9ccBr
	 Vu195SEDLGQ6ADNGjFDE2yjEGJD7ygOTjAjKZKqTzcw44DdzCApBOKwTxBKD55T7e2XWV
	 dFNyOPrVT11tYS0rd8Au3Aoq2sWzXkf2M3BGe136vduAwTjAQNJMeZm5b9wQUuNo8y1sW
	 vNuc00KI9EIvKNiNLxf9WhBAdXcX/osVscAIARF7euF6KMYL/uKxwp7wzitZNXtVGLjAC
	 wIN1FGCsLc2W8exyN6Iqi8eH8NujTXHupzCF1wL1V1klrjVRYxBe+1qo6cU2lic1y9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=i8JXSDa2;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=i8JXSDa2;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B17606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 04:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=i8JXSDa2;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=i8JXSDa2
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 29E0133A1D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 04:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796705752; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Izb6jvRz3BZwD2dXKAYrV8pijnM+hsdnPAi1MwuW0aQ=;
	b=i8JXSDa21SUdvOiZ/1F15OBPtL+L1N09wmg9oSrE6g16bFO5tJt/OWkEhblfK+UrETE426
	l5NkWUnhCS2ItdqNG9ZiWuGx8WtLN3zSVt7SUp5K7u6Uao4Q+p3/m4N9e32H+jUaYdXtG+
	8EZ4qaZu6PX83hMriauvKQjkN7Bzy4A=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796705752; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Izb6jvRz3BZwD2dXKAYrV8pijnM+hsdnPAi1MwuW0aQ=;
	b=i8JXSDa21SUdvOiZ/1F15OBPtL+L1N09wmg9oSrE6g16bFO5tJt/OWkEhblfK+UrETE426
	l5NkWUnhCS2ItdqNG9ZiWuGx8WtLN3zSVt7SUp5K7u6Uao4Q+p3/m4N9e32H+jUaYdXtG+
	8EZ4qaZu6PX83hMriauvKQjkN7Bzy4A=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 08E0F1339F
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 04:55:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id FQLbFdaNF2tATQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 08 Dec 2026 04:55:50 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: tree-checker: validate num_stripes for partially remapped chunk
Date: Tue,  8 Dec 2026 15:25:32 +1030
Message-ID: <ca9475d084b3e258101a8eb199368dfd0e495121.1796705730.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,sashiko.dev:url];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

During Sashiko review of enhanced stripe layout validation, it found an
existing bug related to partially remapped chunk.

A partially remapped chunk has BTRFS_BLOCK_GROUP_REMAPPED flag set, but
unlike fully remapped chunk which has no stripe, partially remapped
chunks still have proper stripes, thus its num_stripes and sub_stripes
should be validated.

Call valid_stripe_count() based on @num_stripes other than whether the
stripe is remapped.

By this, a partial remapped DUP chunk with more than 2 stripes will be
properly rejected now.

Link: https://sashiko.dev/#/map/288120
Fixes: c3d6dda60c9d ("btrfs: allow remapped chunks to have zero stripes")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/tree-checker.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index eee3c089129d..16437b7c9965 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -1176,7 +1176,7 @@ int btrfs_check_chunk_valid(const struct btrfs_fs_info *fs_info,
 		return -EUCLEAN;
 	}
 
-	if (unlikely(!remapped &&
+	if (unlikely(num_stripes &&
 		     !valid_stripe_count(type & BTRFS_BLOCK_GROUP_PROFILE_MASK,
 					 num_stripes, sub_stripes))) {
 		chunk_err(fs_info, leaf, chunk, logical,
-- 
2.56.1

