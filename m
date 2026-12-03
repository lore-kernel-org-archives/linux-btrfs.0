Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338740;
	b=JjVQrbetHpOqJbeFQAApAaDruadIns3xmVg7Zmibe84C/hb0BOrh7jcYnRUpnTocABq6
	 TrTiWk+KDLC4FCZMT3qyMay6w/e6o2icVGYgSILpzQQRpWfILksBGq0zoBG9cQuJXmRcF
	 l3+9oFsAOic3PxUUg1hQRfHAtCXco7rGW9lIJHMclzqAiWrCrPU1mdaZNwZOZsGeYxDRg
	 BOhIWuTv8VcQgeWn4kutkMX/Y9aqLzW5cuKasnHcohQuEnFmvUSsb7iyaooYoYiSW35KQ
	 Cg7jJxteFDE6jqOC73UboNXYRiecooxX7OYotVne0RgVb/h9YcC3slw3FDvHZkOaJrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338740;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=QPrAz1D8th7Szp0xCepT/A6krrEj2pTfuU2o/qi47qQ=;
	b=Rn3ko2ufAvuQpWuVkXQQIm3hyBAc62cMVTrtZEI89/pJYx0J++qMlVMrxjK3o0BucxKD
	 v5DXJqaWBInRyDsJF6YPuT6e70ER6YLZrWZsn8IpVebUpa0YYNNtFId2CW5c4XYxHXutd
	 ofpP01YuSdCRiDlhhnpleefPVX/6Bfq6B0aeEwuMFCPNby8Urf6GCFRg8coW7tSPEhNyR
	 gwkZ+RvGVsfAmk8oEwFIuASWyxXFrOI1lAjs0DOpFSQdsA5dYkxkyrUoVA06TCXuBRkSj
	 ahv4Ajehqm0bM3UzcWY5VZ+ai7qMGspfWvBYWI2+Y8LrXGK5xs0lDCUXJC2p5ll+9qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sE3sNoN4;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sE3sNoN4;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4757E606A32D
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4757E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sE3sNoN4;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sE3sNoN4
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3CD7833B68
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796338738; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=QPrAz1D8th7Szp0xCepT/A6krrEj2pTfuU2o/qi47qQ=;
	b=sE3sNoN4FjMsYm9br+dvb51bKfKpDK2INBnYzXI7MWyn0IwIzKPp3SwhKdgX16MWOWMBkC
	PxEx5KLeFoP7e+U8YWhmC8RLNP8BjjuxiaieTtlRRjrq3MtGB68c23l/9oQOBFG6QX4P+M
	ffwqQu7ApAxUqUFCjPDlCrq7xPLplig=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796338738; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=QPrAz1D8th7Szp0xCepT/A6krrEj2pTfuU2o/qi47qQ=;
	b=sE3sNoN4FjMsYm9br+dvb51bKfKpDK2INBnYzXI7MWyn0IwIzKPp3SwhKdgX16MWOWMBkC
	PxEx5KLeFoP7e+U8YWhmC8RLNP8BjjuxiaieTtlRRjrq3MtGB68c23l/9oQOBFG6QX4P+M
	ffwqQu7ApAxUqUFCjPDlCrq7xPLplig=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id ED7151348F
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:58:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id w6AgEjD0EWu0IwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 22:58:56 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: warn about interrupted device removal at mount time
Date: Fri,  4 Dec 2026 09:28:34 +1030
Message-ID: <a45f65e97fcb1638ded93415a2ee773ffff2a15f.1796338712.git.wqu@suse.com>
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
	NEURAL_HAM_SHORT(-0.20)[-0.998];
	MIME_GOOD(-0.10)[text/plain];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	ARC_NA(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

There is a small window during device removal:

  btrfs_rm_device()
  |-btrfs_shrin_device(device, 0);
    |-btrfs_start_transaction()
    |-btrfs_dev_set_disk_total_bytes(device, newsize);
    | Now @newsize is zero, so the device item size will
    | be zero.
    |
    |-btrfs_commit_transaction()
      Now the on-disk dev item has zero total bytes.

That before the next transaction which removes the zero sized device item,
a power loss happened.

Then at the next mount, btrfs sees the zero sized device item, and won't
remove it.

Just give a warning about such case, it's very rare thus I do not think
we should even bother an auto-removal.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/volumes.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index ecd814e3363d..c1d124277696 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -8088,6 +8088,12 @@ static int read_one_dev(struct extent_buffer *leaf,
 	}
 
 	fill_device_from_item(leaf, dev_item, device);
+
+	if (unlikely(btrfs_device_get_total_bytes(device) == 0))
+		btrfs_warn(fs_info,
+"Interrupted device removal for devid %llu. Please remove it by \"btrfs device remove\"",
+			   device->devid);
+
 	if (device->bdev) {
 		u64 max_total_bytes = bdev_nr_bytes(device->bdev);
 
-- 
2.56.1

