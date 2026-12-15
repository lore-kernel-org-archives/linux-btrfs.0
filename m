Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325163;
	b=RaU3OQvIua3YAoCcN2kM+sCrWpL61BFziZ2lfwL3SCq8Qv6JAs8m5u/d95gAvmA+Jfde
	 hOpdJhd+NKLgByOrY2bDkQsIC3F+Opk5u1/4RH8w4r6ruJPLDZO47K9e5AFrf2uKPOvX1
	 XhXftqXzmopDJjWuafy29rvZe6YJyGjNUOLRmOxPd85lv2f4fkdLW2aopWYVb35Huu9s0
	 yANjJFXC1aEItAOPkiYv4dDs4Gmhz5yuc1vd1URXt/k5DWRrv3Q8Dd/ypkC5/R70Zo8gZ
	 C/QFsJMeX6T72ODydgiRkdSJPla7BBNDRjyYIwUDYUn0ervCil+gbO1/sE4G0NXOp/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325163;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=Twc+ivXi2gVkCzBrvQjuglTh7TloRFbgl8Y4u2FDsaA=;
	b=RWEthgnPBuBVD8A6jMI+arxOL3aQ7HBO/woras/dJXF9lFUQEDEGLQGuqQ48ZuDhrrDB
	 fcL7JQif15gsd7mgiHbQIONL6BiN95XodLNJv2WfI2JZ1viTWU9QvTXvxHqMT3uzWwHfa
	 QWHh8SsaI2IgM3Vf3PtFUGmHIOX7mXe2m4lSdncxb6AFMtBgMz1hH5S6uLqUnu2+M33lX
	 K1P9LOK69vdtQXzEI8ZMJms/tyDozV3mDdoov4JfYFvRVeF1Dw46UkvXjL2TDzdLO9uMw
	 6sBPMh+B+q9K5WsgZnai8WPZJASETYTx7+bxIOsrTqADfHj85UCocx2/xVlKyv0v3og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=q9yuZ5Vz;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=QwF1FAiU;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82665606A31F
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82665606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=q9yuZ5Vz;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=QwF1FAiU
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2D2E82260B
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797325160; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Twc+ivXi2gVkCzBrvQjuglTh7TloRFbgl8Y4u2FDsaA=;
	b=q9yuZ5VzS1+WdLvLrpCnJVkRTSj8xq/F5uaeG8dYvwCkUt95ZEF1jcQBhwir//FmaL/BRQ
	kQMMp612TALOhbN9eHIJHgAUx1Dg6pdlozrjnRpI1ueg/jvDJ3oUyLpsjnJYWjlNIpBgSP
	wwFceAR4+xx3LSZL+xTN0506yOzjHik=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=QwF1FAiU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797325159; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Twc+ivXi2gVkCzBrvQjuglTh7TloRFbgl8Y4u2FDsaA=;
	b=QwF1FAiUkDWto79Z9T+R0DqHydQr6neFra7fcC/yejMzBTwc9ph79zAmebCd1ob0IHSwnR
	g2/s5HKCFq3EkYZ4zlMfMXJFZTCJuHpHDJ7nZ+EjGPAsWl3sUIMGgRsdw6xPa+8YrRqVbm
	0F6BpmlFeko7RzGWoqGB8pwwrVGkaIA=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0EEC81344F
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:17 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id osKcK2MBIWstBQAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:59:17 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 1/2] btrfs: always validate the qgroup relationship before assign/delete
Date: Tue, 15 Dec 2026 19:28:52 +1030
Message-ID: <c98ea51ec38bf258747d564e4e641b9e65eb32f7.1797325049.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797325049.git.wqu@suse.com>
References: <cover.1797325049.git.wqu@suse.com>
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
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[sashiko.dev:url,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim,suse.com:email];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 2D2E82260B
X-Spam-Flag: NO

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
Fixes: 73798c465b66 ("btrfs: qgroup: Try our best to delete qgroup relations")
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

