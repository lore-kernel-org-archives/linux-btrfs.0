Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859608;
	b=RoYJZuXO1ibKf4gE6ytnXS8QOtO4OjSLmWfHCB1SKzuNpaoTfwKayiZ0loYzRW7XMLqc
	 XNAYMRJhvXM71NhPCx319D+M793J0VNSuTUpA+Q+gSurJkKP0lYIpntK3OXcuw1YBKVp7
	 v0b6nERbBpRygKuD4MT7zEeecaUGpgJP+GKigjJVXkFBfa0YqdVBipaEoLZJvsxI4n9aa
	 x25C1rSul85DDGIz2BglRlN6tQKA2JTpfak+nItH2/K82T1gdC8O6nrxoVvNLrPwg6JHc
	 iBy3+GM9gKR/jNcewcaoVQHfqbr87b3GiNrak7BFf+zOaylHsl2wRKtg/zrcm4zALkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859608;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=2wNUFB9YowWtaY6DanSJAPQsgQms7UcsDG4rjsncPnstRrFH3blAPt5CzL/xrHo8VFBN
	 klp4AeYQsmsBN80XbFbU59DHrL+EjbZQ9RVXHX+bJbwH8VrcYAG8MJjFp/37Vad+C/OMe
	 Y6WGYwCdKoHTtbW1GtxAofvlZLMCid4H+yTjUhtyjD4HaNNGRztd53jgmdJVQ40rkikAf
	 5tDqplSULJiTqXPy4rBlbol1ChPlscszMWCXCSksJrv9DCEoxLuvlWuwFawKcGQolhcJO
	 sjey+47b6Yw/OXQ/ZL8Ozr2l2W9yHjloPTJcXTTpFVj6zDRj15c2HBECoucao/Y9Mcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="sODRT/kv";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="sODRT/kv";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF1A606A32D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 23:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sODRT/kv;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sODRT/kv
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 33CA5221D7
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 23:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796859606; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=sODRT/kvtvGoXznhaByAxTrm+bg2LaTUk9X5JU6RTE8Who4bwk31v2W1Cige9284AvVyLS
	eTFD/Cq6TxAKWKYqOG/6i9nifIIL5XvMvYomxoXZLIOO6YJYv/nv0m3resWNlD61ju7aRb
	cqiqBgx6XqZ/skvSA57mwDRDelP9TZE=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796859606; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=sODRT/kvtvGoXznhaByAxTrm+bg2LaTUk9X5JU6RTE8Who4bwk31v2W1Cige9284AvVyLS
	eTFD/Cq6TxAKWKYqOG/6i9nifIIL5XvMvYomxoXZLIOO6YJYv/nv0m3resWNlD61ju7aRb
	cqiqBgx6XqZ/skvSA57mwDRDelP9TZE=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 10176134AB
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 23:40:04 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2EP/J9LmGWuxJgAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 23:40:04 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 1/2] btrfs: refresh space info after undoing a failed device shrink
Date: Thu, 10 Dec 2026 10:09:43 +1030
Message-ID: <dd2443eb5bc88450704abee179aa03964a8bd719.1796859314.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796859314.git.wqu@suse.com>
References: <cover.1796859314.git.wqu@suse.com>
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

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

