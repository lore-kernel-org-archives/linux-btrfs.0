Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321577;
	b=BqIKZw4a3/vR8h4dvpaIkZqYWFOobURMDSEoVWaMkNjZ2aBDMb3NqczW/1eE6lxWF02n
	 a/gbdBHJ2xqRFksQfx+POOQLad/zN9MXNVjkVxb7oqSEkHD/NwsYi/Delyck0tp1keUed
	 tjxeOriUPU0OOZJ6cHNnCSFCmnR0bAoIr4R3AVjcqgBO0Z8AO4sVtRlYyUHZFy6uKdFWu
	 53FRFXKrFw4J3uFoXUoO9osEyMhRI3Sn5sB/9Ex2jIcB5YyvjWX1ajOxzmNDwG65HCTPC
	 3JlTHJQ8BCSiN6s/YvTMXc6EfLPnEORohTcVPzvNWtHZeQptr8tH3g++eG+Ja0loIKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321577;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=+4M+Eff/4Ak+Gau3TQEfdH+eciRr/vQYnSSL3S7mY4M=;
	b=HuWuN0BebLZ1pVrRw15+5MaW8CS0832Eqb0ys8YE9QyMuvc53WZ3OD/iOvOImoK9YFG1
	 oA7dgAenvnzRacPLXqPuWDmCgLm7M7FLPbhptbd4OzxoZ6vHl3RCZo2GTVBJhItcdP/Qe
	 9Rz2v8Ar1QHH2x8MrO/oIbQ43hx2sBhXk8WkMDLcHWU2RgJzBSvtybXvF3HnHeCfoofcg
	 x0gqmygczwRohgww2sxegPkgU1DJqW8ufBeoXw9NY1YydpHWh3zKLeUcHhP29GbN9xkmV
	 fZ4ewmFvwClx0u2mCEw3B46IpTbok1zYMrLZS2GbPILbMb5a7P7vBzDEQq0sZr41DPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lQPa24QZ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lQPa24QZ;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CC3606A324
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05CC3606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lQPa24QZ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lQPa24QZ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 2E3B41F747
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797321575; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+4M+Eff/4Ak+Gau3TQEfdH+eciRr/vQYnSSL3S7mY4M=;
	b=lQPa24QZkvlpu43ERWFClkbNHPbPddgKBpPZEue9YAkzAWtmdaR9zQtTX2iepd6A+Mj+oy
	1uq/aJLn3uvsc3Rjb2A5LHT5EdIBOaebHivGVMG+KjfLGgkBdKkbuP/B9qKELWGNVp6pg3
	77Mn7C3RoG59nITkZbdsAkzbotsrwhc=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=lQPa24QZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797321575; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+4M+Eff/4Ak+Gau3TQEfdH+eciRr/vQYnSSL3S7mY4M=;
	b=lQPa24QZkvlpu43ERWFClkbNHPbPddgKBpPZEue9YAkzAWtmdaR9zQtTX2iepd6A+Mj+oy
	1uq/aJLn3uvsc3Rjb2A5LHT5EdIBOaebHivGVMG+KjfLGgkBdKkbuP/B9qKELWGNVp6pg3
	77Mn7C3RoG59nITkZbdsAkzbotsrwhc=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 296ED13408
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /IjpLmPzIGsXSQAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 07:59:33 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 1/2] btrfs: always validate the qgroup relationship before assign/delete
Date: Tue, 15 Dec 2026 18:29:08 +1030
Message-ID: <cd9f721191a8cf374a06904021ea2a80e22fad57.1797321482.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797321482.git.wqu@suse.com>
References: <cover.1797321482.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 2E3B41F747
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,sashiko.dev:url,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_TWO(0.00)[2];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

There is a bug report from Sashiko that, due to missing qgroup level
checks, a reverted src/dst pair can be passed into
__del_qgroup_relation().

Which only checks if @src has a parent that is @dst. Since the src/dst
is reverted, that check will not find such relationship.

Then __del_qgroup_relation() will skip the in-memory relationship
deletion.

Fix the bug by introducing a level check for both
btrfs_add_qgroup_relation() and btrfs_del_qgroup_relation() to reject
src/dst when their levels are invalid.

Link: https://sashiko.dev/#/bug/linux-40325aab-54e9-4782-a987-37e49b820a11
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/qgroup.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index f4ee2db1cee0..a3bdd7c9749f 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1582,6 +1582,11 @@ static int quick_update_accounting(struct btrfs_fs_info *fs_info,
 	return ret;
 }
 
+static bool valid_src_dst_level(u64 src, u64 dst)
+{
+	return btrfs_qgroup_level(src) < btrfs_qgroup_level(dst);
+}
+
 /*
  * Add relation between @src and @dst qgroup. The @prealloc is allocated by the
  * callers and transferred here (either used or freed on error).
@@ -1598,7 +1603,7 @@ int btrfs_add_qgroup_relation(struct btrfs_trans_handle *trans, u64 src, u64 dst
 	ASSERT(prealloc);
 
 	/* Check the level of src and dst first */
-	if (btrfs_qgroup_level(src) >= btrfs_qgroup_level(dst)) {
+	if (!valid_src_dst_level(src, dst)) {
 		kfree(prealloc);
 		return -EINVAL;
 	}
@@ -1714,6 +1719,9 @@ int btrfs_del_qgroup_relation(struct btrfs_trans_handle *trans, u64 src,
 	struct btrfs_fs_info *fs_info = trans->fs_info;
 	int ret = 0;
 
+	if (!valid_src_dst_level(src, dst))
+		return -EINVAL;
+
 	mutex_lock(&fs_info->qgroup_ioctl_lock);
 	ret = __del_qgroup_relation(trans, src, dst);
 	mutex_unlock(&fs_info->qgroup_ioctl_lock);
-- 
2.56.1

