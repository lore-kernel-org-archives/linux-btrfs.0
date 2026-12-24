Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155221;
	b=fVSKMdkYkRuDnEhJplYeExGBtti8OUr4vocvtztIe60DNlJojJrG8NLgnZCR494/YiD/
	 OWE0hWUr4o0/qMz2obu9K0l2iZl3roCp2IfPhBkmJgdoepYfCZnp7CmkTcbWupoMhXLho
	 JIAV3JjZDYCwT/AoxwQcKW1xM9kMrdBG94JwjD+1M8CdAvhl6MPN3PaxmfO7EruIG+sZO
	 mCyEsxjeFv9Ibp3XDU1GqVjFTDukw7iplPz/8cQytkhhXUxBlQaVEHTE/gETp/w5YNSsB
	 dmx/Yj9l3p1wqIsLdqTbofdk6hQzhJTaossefwrthGqYFSYTdhFyNn6kxqdTiTQrPhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155221;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:
	 X-Spam-Level;
	bh=dnsZhLj1anrZqq0CARJvJX2puCF6VDHeWxZYhOv5ecM=;
	b=EMsOSyLUQ8NU0OJaxRDttb6FVYgSX4nbr5CVkl7CjanACpJj2u4ElFX9luLR9FoWnue1
	 i3swoeO77UZTEyF+wl9isj/oDslDuupJeN4hUTU5jJmiUEl4P4VyZpd16eCqRKR4fQ9WB
	 d0QeJh4Z/ZZaiB70+H2Bhjbf6srb2j2fSKXK4eCithiTljcBl2Zu1Fw8qslVd9ckz7Jof
	 FCRZ1AS07X4ih3Y1O68SxztA8XRD1HD0yTtsiByOQAqb5Ni/d+JLqaXMNmc+QBd3wX1Tl
	 1szzGtzNp2Djalm4Wrs2o75PEaSjIZGnns82WBPIH6uy/3trc04rZpWAN0f2HWzTWfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tK3UuUJZ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tK3UuUJZ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF87606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 23:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tK3UuUJZ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tK3UuUJZ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 84920222FC
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 23:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798155218; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=dnsZhLj1anrZqq0CARJvJX2puCF6VDHeWxZYhOv5ecM=;
	b=tK3UuUJZ4sYpe627RvFg2ptRqt6RY9L6MkKlFoWX7prSP96QTvmihfPRg/rYU7oTvYe3ld
	QwgjFklCXBuoMxaVixzKJFZFxpECX5oM0YZTk6mK9VOMrSfL+q/piaLw1RISqlaawNue6z
	8IKk+mbOtyCcV7hNSwtFlfvj+yBFtSk=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798155218; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=dnsZhLj1anrZqq0CARJvJX2puCF6VDHeWxZYhOv5ecM=;
	b=tK3UuUJZ4sYpe627RvFg2ptRqt6RY9L6MkKlFoWX7prSP96QTvmihfPRg/rYU7oTvYe3ld
	QwgjFklCXBuoMxaVixzKJFZFxpECX5oM0YZTk6mK9VOMrSfL+q/piaLw1RISqlaawNue6z
	8IKk+mbOtyCcV7hNSwtFlfvj+yBFtSk=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 47FF8134F6
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 23:33:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id a4QZJdCrLWu2dwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 23:33:36 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: warn about RAID56 metadata and system block groups
Date: Fri, 25 Dec 2026 10:03:18 +1030
Message-ID: <b7a821517c9367a74da6d15123218f9575a42d37.1798155187.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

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

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/space-info.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
index 325908da0c65..2f3ab4c4fc58 100644
--- a/fs/btrfs/space-info.c
+++ b/fs/btrfs/space-info.c
@@ -382,6 +382,7 @@ int btrfs_init_space_info(struct btrfs_fs_info *fs_info)
 void btrfs_add_bg_to_space_info(struct btrfs_block_group *block_group)
 {
 	struct btrfs_space_info *space_info = block_group->space_info;
+	bool first;
 	int factor, index;
 
 	factor = btrfs_bg_type_to_factor(block_group->flags);
@@ -405,8 +406,17 @@ void btrfs_add_bg_to_space_info(struct btrfs_block_group *block_group)
 
 	index = btrfs_bg_flags_to_raid_index(block_group->flags);
 	down_write(&space_info->groups_sem);
+	first = list_empty(&space_info->block_groups[index]);
 	list_add_tail(&block_group->list, &space_info->block_groups[index]);
 	up_write(&space_info->groups_sem);
+
+	if (first && (block_group->flags & BTRFS_BLOCK_GROUP_RAID56_MASK) &&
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

