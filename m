Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877009;
	b=HZhyP/jIZBxablkjMMKQAkNGYZcQba3Rt/nRwEIAdKiqhEmtpl5VJDrf32xO2Vj3jZ14
	 4vHhaqfJAfj3ecluufG+QJDi1M7gVKf759kY0p80kg065R6DoNTiSguNNL+2QhLc2nRG/
	 If5tnxHwHxOUf+xMuVgKZqCppHMrpHyj6smCyDWqIV4yxGeymcn8jBYwKtGN5jqkIAqID
	 aEcL/U/QQjT7CqNPBce+IeDxJ9u+czsHRgjh6nRUyNfX5WjHNXO6xwJ7/dyR3vnFQnieo
	 urpiSRgCq3pO2s00q2Xs3bC3YHXeUnfCBA17pRHkWqRi4KRx2k99kUd1qDNN7DgFP/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877009;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=n6sj1KaZxOZsgiy2RliSarTGvzu3W/EvXepFacdhKobahrKVUtoiFIXtEfO6wboVlDQt
	 LQMSljlBYUfDWolNlDwXpy1ij0dQPkS351IknS7C0mNjqXbLRRbleblUacduYQjFILfmy
	 Siy7R/0OiWwWtbWcoEq4nPMaIdWtew/gfCq4K5taFtIYmzmMJjO3JgEjh94w+VvNry63n
	 gfr5TBWsAftB6sqEAf/leya7mQ5rNqn55wYlPXXoQlGJQVRWG7d5q0bo1YTQYDEtLEa1u
	 UPbxH0Kjb/McnliKcCyGdWYxsFE6GhZBTa7pqoQEFEgxqV+p6kSkfTZXOXSRK2eqcCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=licNwr1B;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lrq88w+l;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB919606A331
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 04:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB919606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=licNwr1B;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=lrq88w+l
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E59531F7CF
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 04:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796877007; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=licNwr1BE+eKSOXVsAUq4UL/DiNNghVKgKHFCEfyQo8kmNVzqiWDhC0k7JNWMZjBTutC/8
	DQ9mXA3OprRh7CuzO08yjozR+zI3U+1hWKni3QXqSgsEfcbUOAEOvkaM90qOU7dljbQ6dV
	2QYvp7ynEIOt3kDkE64KHsHGxIV09cQ=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=lrq88w+l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796877006; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=lrq88w+lIu3uHk3/1dIx+4QYh/7wqhWXwtWCnZ0rnvmYFL0Sqz/foaHwzR3bjo8S/MyV0e
	JHAB3obAh3y3OvqAI1wO/JC+vSYIGIezQJM1TXjtAALzVXVEx9WhzytNm+tmMuFF4Rr+mx
	CDMPUXgjCUt1BUfGEl9ctKA4QaXYMAs=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D01D313527
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 04:30:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id kFmfIcsqGmuJcQAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 04:30:05 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v5 1/2] btrfs: refresh space info after undoing a failed device shrink
Date: Thu, 10 Dec 2026 14:59:44 +1030
Message-ID: <dd2443eb5bc88450704abee179aa03964a8bd719.1796876784.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796876784.git.wqu@suse.com>
References: <cover.1796876784.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: E59531F7CF
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_NONE(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.com:+]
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

