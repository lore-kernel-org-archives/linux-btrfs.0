Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792521;
	b=06dSRTv7gSGX0I2sPYtXn+dnn6fzrBJp4r9LehK1fT268uHIhjcXElnnhMK9F4dG+b7L
	 zVn45lPQxs0S+Xl6cktPdU2Xa8w8G7Olxj5CxIu7D18qRbjaGu1EYPKy38vouHOzCce71
	 YpcmLAIOJA1iYoZDZQzPRlor6rjMeRG8lB28oLxd3I1jVbkT1RQS/6bv2E2abYL8e0iQM
	 EmDvJ7uSU8U6Bu3EJE2tYJOzf8Fqq394bgCO+y+sQFlKh6JPbO1Mm/2DCphpogIlvMobF
	 lJVEGlGUX+nRc6DVvLUXzMeP/NHroncKyHeoNUASqG6V6l6T7mjCZ/ab8ze+75cixLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792521;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=GEY/XVrweA1kQnEIg4aKWBJrKPg0yjAyA3E2ZmZkfoQ=;
	b=RG7do1FWIRZs4eo14PjH2olSCea/8ZgN4KwkR2O1K4wsLTU9AfSscx47B+SEUvQVPV5u
	 zv9JBwfqxoGcpC1oQS6Zlv1710r3PkAbtGzN+liPhhQM+tl3zBl5DDpDxCc8jtQKcEkj9
	 7NNXli3sr79lReO7CindcwTZttRVvAKGtCkdbWlyItY5z1pmGQdZKd70S8rgwSi3jeNju
	 r9NLM1zfrlvGDSGyvXJnBGQ+OtquAmW6+JJHveX9Yi9la8Sbfe/Ba7uxfCbjhKdE5vdg+
	 4DhUhLscYM3zUYjOQ7z973RTDBMcFedCNEHdGfakYF7niylwv2J8ULd8ZzzvSEfVKzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZPhsjnC3;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZPhsjnC3;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0189606A334
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 05:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0189606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZPhsjnC3;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZPhsjnC3
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0121022904
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 05:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796792519; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GEY/XVrweA1kQnEIg4aKWBJrKPg0yjAyA3E2ZmZkfoQ=;
	b=ZPhsjnC3kp+DY7mAXNVXnokp5ivfcxS3lurhlSPnZc+FOZT/y8luztzAPIIZcGe9XkYDtX
	L/D5RQmC9fDgXVzGpQXDjbNheVudRwPh1OIu+SnRwYP+sDyH7dGTb/XJdGi2gEOIKxDiWR
	9h2Nd18p8uGdA4MMg389k/hQpBDhU1Y=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796792519; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GEY/XVrweA1kQnEIg4aKWBJrKPg0yjAyA3E2ZmZkfoQ=;
	b=ZPhsjnC3kp+DY7mAXNVXnokp5ivfcxS3lurhlSPnZc+FOZT/y8luztzAPIIZcGe9XkYDtX
	L/D5RQmC9fDgXVzGpQXDjbNheVudRwPh1OIu+SnRwYP+sDyH7dGTb/XJdGi2gEOIKxDiWR
	9h2Nd18p8uGdA4MMg389k/hQpBDhU1Y=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D744D134C6
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 05:01:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4UEkHcPgGGvuSAAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 05:01:57 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 1/2] btrfs: update per-profile available space when undoing a failed shrink
Date: Wed,  9 Dec 2026 15:31:32 +1030
Message-ID: <5bb1740c017ee7a30a5d540fbc1657cfc44ef885.1796789882.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796789882.git.wqu@suse.com>
References: <cover.1796789882.git.wqu@suse.com>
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
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.998];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

When btrfs_shrink_device() shrinks the in-memory size of a device, it
calls btrfs_update_per_profile_avail() so that the per-profile available
space reflects the smaller device.

But if the shrink fails (e.g. -ENOSPC when relocating chunks), the undo
path only restores the device total_bytes, fs_devices->total_rw_bytes and
fs_info->free_chunk_space, leaving the per-profile available space
calculated from the shrunk device until the next update.

Update it in the undo path too.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/volumes.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 88a337e3d38e..5cf870e95aac 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -5567,6 +5567,7 @@ int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
 			device->fs_devices->total_rw_bytes += diff;
 			atomic64_add(free_diff, &fs_info->free_chunk_space);
 		}
+		btrfs_update_per_profile_avail(fs_info);
 		mutex_unlock(&fs_info->chunk_mutex);
 	}
 	return ret;
-- 
2.56.1

