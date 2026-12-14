Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226032;
	b=W1dFyVLK7hm+/L1HBPCd2PkhELnc88wuWp+tiqBPDhoKT7jIIGf5yiGgdv1KqqVVy1uD
	 2MmwiTrqGq01bfmA2vjdmyA7MrI39If7Ge+Df+pfWL22Dqzn7OvmxuBaqzei4h4jwb1Lc
	 4wEP4VGj/HbDLNhpLQglMjdXjTuTEqw91OqKLUHRdDyyTvP8fTqWZc+f4DxOqdfCymNTa
	 B8CJMAD/1p9SjR6WFHiuYfeM7i0aZuli4zSdSoMv/26qslvxo0AuplaiEqLPpm786wubP
	 T4MCp3c0xsY3wS6rC9QErXRNCLAbGUt/jd8wZuVtJo4Ywn+4h8o8VpJIwGBT9xnO0BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226032;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=mhG5CmnWeHPz/OZ+XxEVTx2D/kw43fA0840KTryfhKo=;
	b=KdbDHo4UYAV/2vEwPwOWIouzm/Xi6/4waE6M6A+vHBcipGt9YTajXTjPvAaBNcd972/+
	 e6bg+fpDXLyJc+CqhXDJSealGDY9Gukl//PNdBCR4++l/cznSJKlQOrzK/9ra5LCGKzAR
	 UconbjqrgASxdoiIloYcZuOTxPkQ08jP7qM4H8Z3Z9zLujIAUDcWP3mzmYLW7gBGFKCaO
	 ESOt1xzv/6y9wzBq+15FvT0r0ZKEXSI/lS6jeqgFfdkcpM2ivHiWQaEYj5HhsAiSNyOjE
	 X3naCbwwpfFYBpfh0Y4eGcoEJhg7ZiQbTVZo2+voclwM4yvluyAPxEsIFxEmwr8BNuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="R8/Et2ep";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="R8/Et2ep";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C31606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 05:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=R8/Et2ep;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=R8/Et2ep
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 06B52224BE;
	Mon, 14 Dec 2026 05:27:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797226030; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mhG5CmnWeHPz/OZ+XxEVTx2D/kw43fA0840KTryfhKo=;
	b=R8/Et2epddry5DmcTkxW7y3xwgxziAg9HyzwThJZNOl5OdeFPyDVu+aaAf4106wPk16Vq8
	HI6KTBowio90hbGOPyEq6Ln61z7tbaQsSaNKCpfkTr9AAjqF0RM9jkIS7+g/gqEIFNmuQT
	yb/i5lRjLmhHu+J9DptdXaKAPF2t4cU=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797226030; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mhG5CmnWeHPz/OZ+XxEVTx2D/kw43fA0840KTryfhKo=;
	b=R8/Et2epddry5DmcTkxW7y3xwgxziAg9HyzwThJZNOl5OdeFPyDVu+aaAf4106wPk16Vq8
	HI6KTBowio90hbGOPyEq6Ln61z7tbaQsSaNKCpfkTr9AAjqF0RM9jkIS7+g/gqEIFNmuQT
	yb/i5lRjLmhHu+J9DptdXaKAPF2t4cU=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2269B13353;
	Mon, 14 Dec 2026 05:27:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id veqAJyZ+H2uIZQAAD6G6ig:T3
	(envelope-from <wqu@suse.com>); Mon, 14 Dec 2026 05:27:07 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH 2/2] btrfs: qgroup: free data reservation when account_extents fails on a record
Date: Mon, 14 Dec 2026 15:56:43 +1030
Message-ID: <907146acc8c217535ebaa1dc9a8efa30482d819d.1797225828.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797225828.git.wqu@suse.com>
References: <cover.1797225828.git.wqu@suse.com>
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
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_CC(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

In btrfs_qgroup_account_extents(), if btrfs_find_all_roots() fails for a
record, the code jumps to the cleanup label. That skips the
btrfs_qgroup_free_refroot() call releasing record->data_rsv, so the
reservation of that record is leaked.

The transaction is aborted after the failure, but nothing else frees the
reservation any more as the record is erased from the dirty_extents
xarray right here, and close_ctree() then reports:

  BTRFS warning (device loop0 state EAI): qgroup 0/5 has unreleased space, type 0 rsv ...
  BTRFS error (device loop0 state EAI): qgroup reserved space leaked

Move the free below the cleanup label so every erased record releases its
data reservation, no matter whether the accounting succeeded.

Fixes: 1418bae1c229 ("btrfs: qgroup: Move reserved data accounting from btrfs_delayed_ref_head to btrfs_qgroup_extent_record")
Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261213082653.3761628-1-cucdylandeng@gmail.com/
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/qgroup.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index d8b95c8e0a61..f4ee2db1cee0 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -3144,12 +3144,12 @@ int btrfs_qgroup_account_extents(struct btrfs_trans_handle *trans)
 			record->old_roots = NULL;
 			new_roots = NULL;
 		}
+cleanup:
 		/* Free the reserved data space */
 		btrfs_qgroup_free_refroot(fs_info,
 				record->data_rsv_refroot,
 				record->data_rsv,
 				BTRFS_QGROUP_RSV_DATA);
-cleanup:
 		ulist_free(record->old_roots);
 		ulist_free(new_roots);
 		new_roots = NULL;
-- 
2.56.1

