Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232683;
	b=3ACdaWNU8AGAPGyQT35tDb9vPFV12np+nbCYSCQ2rJnRRmzNT7kuNxUQrAdgHLXZJsaP
	 Bu4GwAHzUmyg3VslqfCGPHnAcpfUvSvw3vRQCwFvyDVA9TdxpDeB6Vn+nTxkEdoa5soMf
	 10XAvLT7HdkUo8vkChvEVvZ0hiPcMBYVsoitDxctntyiDjpc9xnNtArP/b8NhMzpdvrGt
	 CRwT1LlQm8vV+VPvo7moLAkUIZR0S2eMbCp3ae2DYOhvmsef4xX/d31mP1UzQu4YqB6Bv
	 N0s/DicyI2KSPDuqlkzhFfmBgup75ubXdk4kR2j3x2CBzAD1YXmyYo1bAU6CzamCGfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232683;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=7Kb+o8WQ0tDidYJpd5qXV2cBAShjpUvZthi87i3Gogk=;
	b=Wl/0mNjceGaVW2IMPW0dYemwPBXmSKnUGXh7qg67bIzSeoyRjQCvD5f/VSaCxaeOPkdN
	 TgsLUi5LT7/A6b4PKU29oj5XQFU0QnH6CQOOD4kUFgiHfcCqQ4AUHMrSLSLaL+XOxeyqN
	 rXLjlHCPv5+lG1DruaPLfgi/wQ+oH19mkJtu/OxDUBmvjygWiptHBN2shLvffIV5XrVBz
	 vXEivDy/V/rDXrfIn32LiZO2WfTyY/QZm29QBJG4BzWZYx6vwGmzC3d9ZwkTuzid0QZsU
	 HFigubhf9qHDWHIv+QYSJs4hPPY9++W80v/VcE7TvVC5pGSSbxP3+AbFEnvx3g/sHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GYBA5Olz;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GYBA5Olz;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E545E606A33B
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 07:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E545E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GYBA5Olz;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GYBA5Olz
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9A13E22213;
	Mon, 14 Dec 2026 07:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797232680; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=7Kb+o8WQ0tDidYJpd5qXV2cBAShjpUvZthi87i3Gogk=;
	b=GYBA5OlzYRNf/EFvQDNOajKA+uGwVVv3ex0Z4o1DwIpWmm2nPyKDrzpeIo1fQ47WoTn5eu
	bT/b1JjcgCIk36evUVcAiruiEICTraHAd/nC9PKOePyDVgsIicdKVJP+NxImOnHVVh4vGc
	Feg3YYNSKzm07rxEq17GKFKUdpSgduM=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797232680; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=7Kb+o8WQ0tDidYJpd5qXV2cBAShjpUvZthi87i3Gogk=;
	b=GYBA5OlzYRNf/EFvQDNOajKA+uGwVVv3ex0Z4o1DwIpWmm2nPyKDrzpeIo1fQ47WoTn5eu
	bT/b1JjcgCIk36evUVcAiruiEICTraHAd/nC9PKOePyDVgsIicdKVJP+NxImOnHVVh4vGc
	Feg3YYNSKzm07rxEq17GKFKUdpSgduM=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B736B13353;
	Mon, 14 Dec 2026 07:17:58 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id g4nHNSWYH2s7UgAAD6G6ig
	(envelope-from <wqu@suse.com>); Mon, 14 Dec 2026 07:17:58 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Yifan Deng <cucdylandeng@gmail.com>
Subject: [PATCH] btrfs: cleanup the transaction if btrfs_commit_super() failed
Date: Mon, 14 Dec 2026 17:47:31 +1030
Message-ID: <3be084435a724c5da3e82d75e6538bae8086e13a.1797232629.git.wqu@suse.com>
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
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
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
X-Spam-Level: 

In btrfs_commit_super() we call btrfs_commit_current_transaction() to
current the running transaction.

But we can hit the following case, where we fail before trying to commit
the transaction:

  btrfs_commit_super()
  \-btrfs_commit_current_transaction()
    \-btrfs_attach_transaction_barrier()
      \-start_transaction()
        \-kmem_cache_zalloc()
	  Failed, very unlikely, mostly error injected.

Then we return ENOMEM, leaving the fs with a possibly running
transaction.

Then later warn_about_uncommitted_trans() will be triggered for the
running transaction. This is not a big deal, but the ASSERT() will not
make a lot of test bots happy.

Do cleanup the transaction and mark the fs error inside
btrfs_commit_super().

This will affect 3 call sites:

- remount RO
  Now the fs will be immediately marked as error at remount time.

- unmount
- log replay
  No behavior change, just a proper error message instead of triggering
  warn_about_uncommitted_trans().

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261213092517.3942363-1-cucdylandeng@gmail.com/
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/disk-io.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 833fb43a2962..37c6f8b0e181 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4324,6 +4324,8 @@ void btrfs_drop_and_free_fs_root(struct btrfs_fs_info *fs_info,
 
 int btrfs_commit_super(struct btrfs_fs_info *fs_info)
 {
+	int ret;
+
 	mutex_lock(&fs_info->cleaner_mutex);
 	btrfs_run_delayed_iputs(fs_info);
 	mutex_unlock(&fs_info->cleaner_mutex);
@@ -4333,7 +4335,19 @@ int btrfs_commit_super(struct btrfs_fs_info *fs_info)
 	down_write(&fs_info->cleanup_work_sem);
 	up_write(&fs_info->cleanup_work_sem);
 
-	return btrfs_commit_current_transaction(fs_info->tree_root);
+	ret = btrfs_commit_current_transaction(fs_info->tree_root);
+	/*
+	 * We may failed before calling btrfs_commit_transaction().
+	 * In that case we need to mark the fs as error and cleanup the
+	 * transaction.
+	 */
+	if (unlikely(ret < 0)) {
+		btrfs_handle_fs_error(fs_info, ret,
+				"failed to commit the current transaction: %d",
+				      ret);
+		btrfs_cleanup_transaction(fs_info);
+	}
+	return ret;
 }
 
 static void warn_about_uncommitted_trans(struct btrfs_fs_info *fs_info)
-- 
2.56.1

