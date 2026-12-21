Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832410;
	b=agQXP31FbQklUa5xsH7Mh6USB2kfGz+WYrQV6UUsejPdKGepT1ZG2EX6ksXquAAds1P9
	 y5apies/3nP0GRu7IK6JinPJlATFIJxm1Qy/+4fp7Nl2ou2y8kDttV+BDcyo4w30gXXEW
	 i6KcUBxvbCoGGft8uMZ1E/qDWNovw88CMEAFfloMQPMH8DryzVTTyTO9+58aF+4uVA5ZU
	 aJagd0uTNpzOe0X0eDehBsDzUZkjk8+zBo/1TfTC18+KkMiVhpvBMtkcftMrZGPMG48sa
	 oE4yCNTKVdfLZekW+WIbKycJckf7vw8I96yCrjLESr5llPeMBAXQEO3zvVsUfmA+4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832410;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=hp6HzVrUW7ecm80Pui8+YV6ln79zECL7sfRIpTYXA1k=;
	b=KfVnP0g+6PFRH2bzdFwSieQAgErUD12QPBrUAy4/EUk/W8Jpzfb4wx8pmZ8+e+aZM1Lx
	 SYcYKSZa6jUlRym2YkB+SXyyBf11uw4D/pN+u0vCc6QJ5hun9DICSUJhxjdLO0EQKMipA
	 +PY8KmTBK9/cv3q4z3DkpEEolOKbTRfm3xBjXMNgwcZzz83rnKiHCVIctCrBePsqEOItM
	 Op//8Oiu/blesjA0SWJO3EVg11EMTLmjXNXQ3Yg7G5XjH0g8KJ0bbCMcAWGsU6y78Q7xK
	 n426p4xW7K43+0ayoxtuXrEZ7YtOfmZ79dQ3RJ+taRfV9dUYwvVqZAWJJ0ofBlj0OkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sWUNnshw;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NOGsY+vx;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630F2606A333
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 630F2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sWUNnshw;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NOGsY+vx
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id F120622602
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797832403; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hp6HzVrUW7ecm80Pui8+YV6ln79zECL7sfRIpTYXA1k=;
	b=sWUNnshwPXxp6xIh7HvqKut6tq1F4BxzqDjAmVLPT1Qgy2rkSbMfBz5VpKqCMcLsyD23cW
	UwnXicNanO+Oxj5pjwzDSpwUWlJIn96Yf0t+ZCkh1K/Z+uNjKdo3SJntrllBZs0Wy1Y0k+
	z6Hk9RNog+Uaqp8IQFeCeiSzcMlzp2U=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797832402; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hp6HzVrUW7ecm80Pui8+YV6ln79zECL7sfRIpTYXA1k=;
	b=NOGsY+vxG2C92ae9hp0KsNnqPzR9x01YSoKNfjGXWCzVgOcLDHiDJFyBWBLXIoU0fxkWw3
	doY4n0Pkf5U1rcDP8kj3DPxWtSDm9rDyWmdJhkpQkF/KJXPsgUGIgVMYrrp+Kchf9y8bG/
	szHvrdqnhDtQ+VxUej0yvu1EMoqw3fQ=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B851F1363A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:21 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id DFs5G8++KGuqLgAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:53:21 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 1/3] btrfs: mark the fs error if btrfs_dev_replace_finishing() failed
Date: Mon, 21 Dec 2026 16:22:55 +1030
Message-ID: <7d7a7eb41156ecdde1e895ffeb1e926591045b21.1797832239.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797832239.git.wqu@suse.com>
References: <cover.1797832239.git.wqu@suse.com>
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

There are several error paths that are not properly handled in
btrfs_dev_replace_finishing():

- btrfs_start_delalloc_roots() failure
- btrfs_start_transaction() failure
  When those failed, the fs will refuse to cancel the replace nor start
  a new one.

- btrfs_commit_transaction() failure
  This is less problematic, as normally btrfs_commit_transaction()
  failure means the fs is already aborted.

Thankfully all those situations are very rare, should not be easily hit
without error injection.

Address them in one go, if any of the above path failed, mark the fs
error.
This is a little overkilled, but it should be the safest solution for
now.

There are already problems in the error handling of
btrfs_dev_replace_finishing(), e.g. wiping the target device before
committing the replace item's status update, which leaves a window where
power loss can make the next RW mount fail (unable to find the replace
target).

So at least this abort method would avoid wiping the target device and
the replace item still shows a STARTED status, the next RW mount can
resume the replace if there is no other problems.

Fixes: 3edb2a68cb23 ("Btrfs: check the return value of btrfs_start_delalloc_inodes()"),
Fixes: debd1c065d20 ("btrfs: Ensure replaced device doesn't have pending chunk allocation").
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/dev-replace.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 8516227c01fe..42a2df9b1556 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -905,9 +905,8 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 	 */
 	ret = btrfs_start_delalloc_roots(fs_info, LONG_MAX, false);
 	if (ret) {
-		/* Stays started/resumable; keep both denied. */
 		mutex_unlock(&dev_replace->lock_finishing_cancel_unmount);
-		return ret;
+		goto fs_error;
 	}
 	btrfs_wait_ordered_roots(fs_info, U64_MAX, NULL);
 
@@ -919,12 +918,15 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 	while (1) {
 		trans = btrfs_start_transaction(root, 0);
 		if (IS_ERR(trans)) {
-			/* Stays started/resumable; keep both denied. */
+			ret = PTR_ERR(trans);
 			mutex_unlock(&dev_replace->lock_finishing_cancel_unmount);
-			return PTR_ERR(trans);
+			goto fs_error;
 		}
 		ret = btrfs_commit_transaction(trans);
-		WARN_ON(ret);
+		if (unlikely(ret < 0)) {
+			mutex_unlock(&dev_replace->lock_finishing_cancel_unmount);
+			goto fs_error;
+		}
 
 		/* Prevent write_all_supers() during the finishing procedure */
 		mutex_lock(&fs_devices->device_list_mutex);
@@ -1053,6 +1055,10 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 	btrfs_rm_dev_replace_free_srcdev(src_device);
 
 	return 0;
+fs_error:
+	if (!BTRFS_FS_ERROR(fs_info))
+		btrfs_handle_fs_error(fs_info, ret, "failed to finish dev_replace");
+	return ret;
 }
 
 /*
-- 
2.56.1

