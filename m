Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158963;
	b=J5GpypmUKVxgee6S7C/nW7fdErjCGA7Ni3CVk5mDAhMjIVDgq6hPASpPj0KzgZQWOvUg
	 tqeE3QyG/+KvMU7z/IqU8PhhLbrDDVz2zSCIOMVrEJu2jU/forlIOMgyet9F/AcQi8MMs
	 1JiAdg4u2Gz5j36v3vU934WA/W8JE+vM6JvDkdJYBYog8IqsDzP/OnHkY5QwvLXxcPWvQ
	 5awqJKMRDZXhyq6liwnBozhPThd5943BV9AjFiZ0aOao3JO2vuPOt90pNAblY9+cotl9p
	 JSo2oB2nAQdIhMWMuyF0Jh+rKLCeJoRLfYpI5TkVSy1rWKx4cNMJ66mZZggBxmHHuIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158963;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=4rlMWy2fsAgivGmKNV8CiBW05IkbwBJyQiUIqAgQ7FQ=;
	b=ZqQX2Ays6cPxqvcQI4xaNq63JfPwKqRfScE07hMRXqmaHVTt7ME2uAmu1U7hbZJipfS8
	 8305PY6MclF16ApFYdp/24sn9mu3ZCj+/DX6rPMNcH8TwkMuFzbNL+7hwwY0XMe+WvBg9
	 wkqoFPbtidDno50ViVV8mhrBpqj5WqNX830jgiyGc4Y60A9bg5AIhW1gEU8zAvg4ylVb7
	 rF8pYl993lr+XKAH0AoMnoM2VrV+52+8XccHcIjRZzaDdGp/e4KrHxtQ801zY2vyAl8kx
	 Br/C/gXnE+WjdpDdRx0c3P/NUqpPpsqNFGrahrcvpc6kFecHqXrHYSjKUZLwm9G6h0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cyzu8wn3;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cyzu8wn3;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF5A606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cyzu8wn3;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=cyzu8wn3
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2648A21D9D
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798158960; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4rlMWy2fsAgivGmKNV8CiBW05IkbwBJyQiUIqAgQ7FQ=;
	b=cyzu8wn3VTlJq4QAEqxl7oZtKEcs9flGB1hhlcg38cgrKkhWLmhyqF+rWWqyLdX10APYhg
	3Kbat39TqhIeZRWuLUUoNKf9PAc1cKFo/EPCV5Wja6Th7OYIZOMlHJa4wbjHNgTKc2KFlh
	6cI2G6hgwWqXpnsFyD6KwE6kNxhc6JE=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=cyzu8wn3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798158960; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4rlMWy2fsAgivGmKNV8CiBW05IkbwBJyQiUIqAgQ7FQ=;
	b=cyzu8wn3VTlJq4QAEqxl7oZtKEcs9flGB1hhlcg38cgrKkhWLmhyqF+rWWqyLdX10APYhg
	3Kbat39TqhIeZRWuLUUoNKf9PAc1cKFo/EPCV5Wja6Th7OYIZOMlHJa4wbjHNgTKc2KFlh
	6cI2G6hgwWqXpnsFyD6KwE6kNxhc6JE=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E349D133F6
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:35:58 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wMqSD266LWsZNAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:35:58 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3] btrfs: warn about RAID56 metadata and system block groups
Date: Fri, 25 Dec 2026 11:05:36 +1030
Message-ID: <0c31f2b567ea58d02d1f22d81f66440ad499f194.1798158927.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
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
X-Rspamd-Queue-Id: 2648A21D9D
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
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
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.01

Btrfs RAID56 has never been considered stable. Although there were some
enhancements in the past, the newer RMW protection only works for data
with checksum.

E.g. commit 7a3150723061 ("btrfs: raid56: do data csum verification
during RMW cycle") avoids calculating P/Q from corrupted data during a
sub-stripe write, which would make the corruption unrecoverable.

Metadata is never verified at RMW, and future RAID56 enhancements
(variable raid stripe length or raid stripe tree support for RAID56)
won't support metadata either.

Finally there is nothing RAID56 metadata can do that RAID1C34 cannot.
RAID1C3 has the same tolerance as RAID6 and RAID1C4 has a better one,
and the extra cost of duplication is not a huge deal as metadata is
normally way smaller than data.

Warn when the first RAID56 block group is added to the metadata, system
or mixed space info, to discourage future RAID56 metadata usage.

Skip the warning for filesystems with the experimental REMAP_TREE
feature. I think users exploring experimental features should have
enough knowledge to avoid RAID56 in the first place.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
Changelog:
v3:
- Skip the warning for REMAP_TREE filesystems

- Drop the BTRFS_BLOCK_GROUP_METADATA_REMAP check and its
  btrfs_space_info_type_str() entry

v2:
- Also check BTRFS_BLOCK_GROUP_METADATA_REMAP
  Which is the special chunk type which stores the remap tree, just
  like BTRFS_BLOCK_GROUP_SYSTEM which stores the chunk tree.

- Add an entry for BTRFS_BLOCK_GROUP_METADATA_REMAP for
  btrfs_space_info_type_str()
---
 fs/btrfs/space-info.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
index 325908da0c65..decb66e0e0b2 100644
--- a/fs/btrfs/space-info.c
+++ b/fs/btrfs/space-info.c
@@ -382,6 +382,7 @@ int btrfs_init_space_info(struct btrfs_fs_info *fs_info)
 void btrfs_add_bg_to_space_info(struct btrfs_block_group *block_group)
 {
 	struct btrfs_space_info *space_info = block_group->space_info;
+	bool first;
 	int factor, index;
 
 	factor = btrfs_bg_type_to_factor(block_group->flags);
@@ -405,8 +406,18 @@ void btrfs_add_bg_to_space_info(struct btrfs_block_group *block_group)
 
 	index = btrfs_bg_flags_to_raid_index(block_group->flags);
 	down_write(&space_info->groups_sem);
+	first = list_empty(&space_info->block_groups[index]);
 	list_add_tail(&block_group->list, &space_info->block_groups[index]);
 	up_write(&space_info->groups_sem);
+
+	if (first && !btrfs_fs_incompat(block_group->fs_info, REMAP_TREE) &&
+	    (block_group->flags & BTRFS_BLOCK_GROUP_RAID56_MASK) &&
+	    (block_group->flags & (BTRFS_BLOCK_GROUP_METADATA |
+				   BTRFS_BLOCK_GROUP_SYSTEM)))
+		btrfs_warn(block_group->fs_info,
+"%s profile for %s is strongly discouraged, please use raid1/raid1c34 instead",
+			   btrfs_bg_type_to_raid_name(block_group->flags),
+			   btrfs_space_info_type_str(space_info));
 }
 
 struct btrfs_space_info *btrfs_find_space_info(const struct btrfs_fs_info *info,
-- 
2.98.0

