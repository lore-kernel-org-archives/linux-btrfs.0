Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861568;
	b=qmG2GR772RhGVFVfMtxtMidjEmLDP5WSCS6sAjSoU/w52reYOZycOj3yHk7py8ZozKWP
	 RGUSvlfEg9ao5Ixxr/E8/50k/Qy5+SVY5KXJ9uox6F6LSFW/enFtrHw2xvh70pqBneIaP
	 XfJ3Z3zPuUHj3wkOZj10lPMjKuBn7n7IjE3tEI0VtH0q/rCHIdg5EbzQP1RHTRR+f8pkX
	 vP6wNRU018WWLr5JbrJc27sTuWXptQPihU8HOHbrvacoHZSlFUWwJbbornRyO1fwApYIb
	 bCrlxDffJDt0N4xZL8alyxWTRQBI9JXjC6pcKpcqH7PJM92fhzW5lU3/DQKusQHcBvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861568;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=ydRhQicxZYJebxVsIDq1ZtbMZxqo8uw7YkRE6W/GKABRk36AgSFgvQItJbvwAz2449h+
	 4JEj5KzdOPaRXUd/WzThi4WYToROpmQXtdW6ciVZ3P06JcMm/XULBuPU4eEtR/FPBUp/s
	 mK8sHsO2uu+zV+0pq7Fi0vV9vSbBMkKWNdt1T2c7t/lX9cXXJynRs7Y1tCA1+HkqVBfns
	 eaeFMkF5rbxJD4UXwHrJDpV9d/xIsZTOd5rC5b8Sr4K/CTxPIXShqzcCDhpl2CcxdM+mh
	 zy1cEDYHdetE4UFEWEztq7LCDe1FlH6WJO9ZTqOBN/Y6dU3eWkJ1f7fDkDxqQQ3DB4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iUAe+R92;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iUAe+R92;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F08606A329
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 00:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F08606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iUAe+R92;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=iUAe+R92
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1E2AC1F7A4
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 00:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796861566; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=iUAe+R92qjOHZMWKo1e5k9XWamfVI3149GkbpjEjHTOh08lthVgnl3jsIDJL636WM9XqyH
	TDl4rnD2NhQo9mEqcOsZ2ERiJ+vKIII/QGHHgrmMHNfdBRgvAkPQa/vI2GVkkQ83uK60Jj
	YRx3ZFTQUn7XrMcNWHJ6hCjgM+QYPx8=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=iUAe+R92
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796861566; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=iUAe+R92qjOHZMWKo1e5k9XWamfVI3149GkbpjEjHTOh08lthVgnl3jsIDJL636WM9XqyH
	TDl4rnD2NhQo9mEqcOsZ2ERiJ+vKIII/QGHHgrmMHNfdBRgvAkPQa/vI2GVkkQ83uK60Jj
	YRx3ZFTQUn7XrMcNWHJ6hCjgM+QYPx8=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 03A85134F4
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 00:12:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Lwc5J3ruGWu8cAAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 00:12:44 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v4 1/2] btrfs: refresh space info after undoing a failed device shrink
Date: Thu, 10 Dec 2026 10:42:23 +1030
Message-ID: <dd2443eb5bc88450704abee179aa03964a8bd719.1796861451.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796861451.git.wqu@suse.com>
References: <cover.1796861451.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 1E2AC1F7A4
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	FROM_HAS_DN(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim,suse.com:email]
X-Spam-Score: -12.01

When btrfs_shrink_device() shrinks the in-memory size of a device, it
calls btrfs_update_per_profile_avail() so that the per-profile available
space reflects the smaller device.

But if the shrink fails (e.g. -ENOSPC when relocating chunks), the undo
path only restores the device total_bytes, fs_devices->total_rw_bytes and
fs_info->free_chunk_space, leaving the per-profile available space
calculated from the shrunk device until the next update.

Furthermore, a chunk allocation hitting the shrunk device during the
relocation can set space_info->full.  The old device size is restored,
so the unallocated space is back, but the flag keeps btrfs_chunk_alloc()
failing with -ENOSPC until something else clears it.

Update the per-profile available space and clear the full flag (as
btrfs_grow_device() does) in the undo path too.

Fixes: c84053d9f7f7 ("btrfs: update per-profile available estimation")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/volumes.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 88a337e3d38e..e7d3f7dd18a6 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -5567,6 +5567,8 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
 			device->fs_devices->total_rw_bytes += diff;
 			atomic64_add(free_diff, &fs_info->free_chunk_space);
 		}
+		btrfs_clear_space_info_full(fs_info);
+		btrfs_update_per_profile_avail(fs_info);
 		mutex_unlock(&fs_info->chunk_mutex);
 	}
 	return ret;
-- 
2.56.1

