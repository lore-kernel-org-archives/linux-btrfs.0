Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854738;
	b=htRsc4UylcozskAt9kIRLuxSYedcNb7PkJclOf3mrCJDaeSMKXmcWu23X8hscGpXItLo
	 1e6c8apmuWmOl4eeorlgEeBaeVT1K+PFD/b9Hx3sSNATNhsr+QkRCbQtdDhV+wuX0Bkhz
	 ecWrNH77ZHqx9eVqP8bhT4d1ohPA/ad0dJyAyWzyuC7yrlpZF0pgD6XB+xidqqw4OqE0I
	 SKeIMoJol9XW5CPx77TmBhllNZ4o36lkqg4Ff+92MxehI4Chcp6Z8orUXUxVRyFtklptO
	 nURzG06fPJ87Y4UETBrIKfjikT2LCEzPVjKbUGKySAd7BjBUsDpSx7Zo971oQuX2OdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854738;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=liPH/37GVvJEJUmAgO9P2YJj4HOOPVqiNFy5ZCqOxIL0OTaqNjJmDld6HAhbOXbsfsTn
	 6kNQOOr+Q8i+HSZOlEyx9NPFAzhoXm4HBIMbxl2utZ5sFXO6XtyA37WbPb2Uk8wx/pAag
	 C35zDqk3IF1QjwcjBJ1hcYrvrnQpWJ7EQU9aUzHiEDflcIV+2KsENenxeicvAJHdPczk3
	 k/RxCGBDMtESi68WHdcIT61Q4GU/h81UsNfZL44P/bwWidkjAb4LJOM8Xmp/AxwMAmcXF
	 K4//Ru5buxA8/B9t4PhwgLLMIb1EtakmkxEwutgQKUrZspscEHq8yUV2zgBiH/c7srw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="Y8fAM3J/";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="Y8fAM3J/";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0C7606A32E
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 22:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0C7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Y8fAM3J/;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Y8fAM3J/
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 296331F78D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 22:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796854736; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=Y8fAM3J/ED2aTTdY3ybF3036DdJmlJHf/0MUPgaC76qKySssdBeB2hW6+zmqNZ1LFsFd0a
	Os9MaZFJ6PxoNX0WEYymVtzo3anYsQuRoWhqI08vDxlg05qeSUzxKvge/JbRd0/+Ift0m4
	0nxak+hX5PApdg0XDcGdbG4/nQVZMmg=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796854736; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2sg/nBd1FJKcJgZ8grRvUbugQXKjyX+bnfByVaxG6Cc=;
	b=Y8fAM3J/ED2aTTdY3ybF3036DdJmlJHf/0MUPgaC76qKySssdBeB2hW6+zmqNZ1LFsFd0a
	Os9MaZFJ6PxoNX0WEYymVtzo3anYsQuRoWhqI08vDxlg05qeSUzxKvge/JbRd0/+Ift0m4
	0nxak+hX5PApdg0XDcGdbG4/nQVZMmg=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1417A134C6
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 22:18:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Rbx9L8zTGWv5VAAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 22:18:54 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 1/2] btrfs: refresh space info after undoing a failed device shrink
Date: Thu, 10 Dec 2026 08:48:29 +1030
Message-ID: <dd2443eb5bc88450704abee179aa03964a8bd719.1796854438.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796854438.git.wqu@suse.com>
References: <cover.1796854438.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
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

