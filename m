Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157238;
	b=oOL9xTwPB35XXmuhMi2Pq6r6myOepoYPkEJQ/apXzDF+hIbmZbkv+YjUPjlCMnjBjmP3
	 XzZLVCInXzzCpzcZAMBkFM14mXeDjRt9rsU6LF4OYJL0u6DrhamaJgCWhyIXuZoDo0eQ/
	 uG3y3eZFxgwoVm/C6f1sbYI00pXTxnl2K40dJrWB1kKPF8q3Sz1xh64i2R6YttcsE/TiC
	 H1EpcR13R1IqyrCnNUaX8GNIzhSC0ux9bpwDoNg0O3jVlWTbNHTGDUiG8ID3DwPZSGMIu
	 r3mfEXcyz8f4qg8CfpgKyrWIsDbbo21NsEzOaPE52cKrs85642Oqo/s47ToD5UPhTcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157238;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:
	 X-Spam-Level;
	bh=Erk1EygwKBFYkZ8IAl60zSD0cVvhejH5GFaQEa2KKAM=;
	b=JCq5qdM+2agIPpuRRYPxUpPMcBFoElQXuVtMY9K6QQjgdk2wZ+5xGwniXMwy01uFcn3U
	 ZLkTEpZ5JeIRw6KrXzydXmvjr4Kl/Sm+Po6NdENHrBPiOf39T2ZJvPIscoAEu9GRQ5+mP
	 tyoyN6WdYqDAyyocLTeDwELwz7coDg4llCeCddD8jMp15zQmrc2sS/ompa03b0r2+dcwJ
	 XtXwCbAsGk46MhSJ5ixSYnnf9DjIFl/JkaqnijsgXfZM5YOYui1ZpRiTP3PrdKgcoP2Bh
	 y5PGp+U+wfHOd+OIekGkT5PHADsaM+D7u4oak+0tadqYett08J/6HJsLt+DQDlK7tuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=RkqOIeE1;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=RkqOIeE1;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC4F606A334
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC4F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=RkqOIeE1;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=RkqOIeE1
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 10A381FC04
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:07:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798157230; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Erk1EygwKBFYkZ8IAl60zSD0cVvhejH5GFaQEa2KKAM=;
	b=RkqOIeE165B66Bf6/W6g+jhgqK38Z8VixcMsFvrn7rDGObxBMEJ9wjEpZdOSQUQL/M5Kl+
	lfyKCLSRfPNbVwERsxvpzLp0bD2fl2BzHKZwLhieB1OXiWFRRz57mfOqqz/32p8wbXgYAT
	upzSBdSXx8xQtbfoJPJRo5m/0qeFP2E=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798157230; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Erk1EygwKBFYkZ8IAl60zSD0cVvhejH5GFaQEa2KKAM=;
	b=RkqOIeE165B66Bf6/W6g+jhgqK38Z8VixcMsFvrn7rDGObxBMEJ9wjEpZdOSQUQL/M5Kl+
	lfyKCLSRfPNbVwERsxvpzLp0bD2fl2BzHKZwLhieB1OXiWFRRz57mfOqqz/32p8wbXgYAT
	upzSBdSXx8xQtbfoJPJRo5m/0qeFP2E=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 025E0134F6
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:07:08 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id G14YFayzLWsjGgAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:07:08 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: warn about RAID56 metadata and system block groups
Date: Fri, 25 Dec 2026 10:36:50 +1030
Message-ID: <9e729ee0c077f8856f61c6d582e46ad952b0e131.1798157208.git.wqu@suse.com>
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

Since we're using btrfs_space_info_type_str(), also add an entry for
BTRFS_BLOCK_METADATA_REMAP which is also a special type of metadata.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
Changelog:
v2:
- Also check BTRFS_BLOCK_GROUP_METADATA_REMAP
  Which is the special chunk type which stores the remap tree, just
  like BTRFS_BLOCK_GROUP_SYSTEM which stores the chunk tree.

- Add an entry for BTRFS_BLOCK_GROUP_METADATA_REMAP for
  btrfs_space_info_type_str()
---
 fs/btrfs/space-info.c | 11 +++++++++++
 fs/btrfs/space-info.h |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
index 325908da0c65..dc5e646826f2 100644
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
+	if (first && (block_group->flags & BTRFS_BLOCK_GROUP_RAID56_MASK) &&
+	    (block_group->flags & (BTRFS_BLOCK_GROUP_METADATA |
+				   BTRFS_BLOCK_GROUP_SYSTEM |
+				   BTRFS_BLOCK_GROUP_METADATA_REMAP)))
+		btrfs_warn(block_group->fs_info,
+"%s profile for %s is strongly discouraged, please use raid1/raid1c34 instead",
+			   btrfs_bg_type_to_raid_name(block_group->flags),
+			   btrfs_space_info_type_str(space_info));
 }
 
 struct btrfs_space_info *btrfs_find_space_info(const struct btrfs_fs_info *info,
diff --git a/fs/btrfs/space-info.h b/fs/btrfs/space-info.h
index c4cc380edbc0..cb91e9336418 100644
--- a/fs/btrfs/space-info.h
+++ b/fs/btrfs/space-info.h
@@ -344,6 +344,8 @@ static inline const char *btrfs_space_info_type_str(const struct btrfs_space_inf
 		return "DATA";
 	case BTRFS_BLOCK_GROUP_METADATA:
 		return "METADATA";
+	case BTRFS_BLOCK_GROUP_METADATA_REMAP:
+		return "METADATA_REMAP";
 	default:
 		return "UNKNOWN";
 	}
-- 
2.98.0

