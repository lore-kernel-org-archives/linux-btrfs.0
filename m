Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176490;
	b=ZjFLsBAeyzPqjDSn9md692xcycRfU0ohDrC16+tl7r9cWLYA2eAB6M8kOj81wIuovJG9
	 Tp2MAEnlAtPgm1+8z3c36awlkrEEzXWpkL/3CT+cmh/9Fu0/3NKfpH5br5n0TL/ct+eY2
	 ueXVir3hd8k0zmQ1iOyVpwaWumTSIYS4g2m7xzcsjeny0Ybyao3n2NkKX6d/MLg2t4gye
	 z8OBZ7BYC/8PH4NO7V/Q5CBUk7REWt3E+PP1kXk3bGPvhNpTT6740T34z02C7D9wx+9pP
	 owTjjp1vTYlzr1h9FmVn5Gi8Fq6oJzsAYf9f4oAx7vZdra8SQMk/Iv6zS8tZzFLMl9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176490;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=gFECQzOjVpZpNIqIgLQqclKTsyT57/Tt0bbu3QLR0Sc=;
	b=f0U7c53KUvtSvIx7Ppq5e0BbC6GdBuE3ciosRSHADQpDqZndmJjAWuyY4ZX5Q7vNaAJW
	 7VDpkvr9n+9s+qcAkWuBj5evueERVGeYMIf3Bgj1QZGziyDbZtXtGQjRFHdvHb5Aea3dK
	 osCd12lK1z4KwEqr2G709brECIRLXkoX2Q/Of7StYyiD+PVCVnKTkuMsv9ijmMJroUVas
	 M5ucjnjqjdQkbs0JRHHf2XqU6JrjTeCjxu8GoWgvk8LbA7S9+9bsbUBQrK6FRP7mJIywH
	 cA//OH3Md874JWIxRKZCCe2Esd+J5uQOSgtpTO4XRtgO/X5KOyZTbnRoTDW/R/Iq91Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Rm3pb+n8;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qsMluKD3;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C890606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C890606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Rm3pb+n8;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qsMluKD3
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id CD367222AD
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798176487; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=gFECQzOjVpZpNIqIgLQqclKTsyT57/Tt0bbu3QLR0Sc=;
	b=Rm3pb+n8QR8zVCRAfKWgABNhIm9Kj5WxslKA4mgXf5ScAGdYm9pbd3m5vpRfJamhjzp/r7
	20J6HgdfhBfZRzY4Tplve3JqGAw45+BCWpQcSYE/t95r0vMurtvL7ys0DJrCOpUOCfguYu
	H9dpfrb4MNPX8ObeqrRVaMkF241bgF8=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=qsMluKD3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798176485; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=gFECQzOjVpZpNIqIgLQqclKTsyT57/Tt0bbu3QLR0Sc=;
	b=qsMluKD34JhJemaolNmPpkpumllF6GwX8Ot7fP7NRczvJa1PXaN1ltqK7BXU0RbrzbX3uH
	4WVDWA16c90DbzWIaVwVyv6P5PduRiDZe69iBY1Du8zHhirJDeCW+/GFIdjodVtld7XL4E
	oiNqhH7gRuYNoAnmxMpw/VLI8Z7nVmo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 868681342D
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:04 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xrdcM+P+LWsCPwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:28:04 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 0/2] btrfs: reject the mount if multiple replace target devices are scanned
Date: Fri, 25 Dec 2026 15:57:43 +1030
Message-ID: <cover.1798176362.git.wqu@suse.com>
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
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: CD367222AD
X-Spam-Flag: NO

Changelog:
v3:
- Update the commit message and error message to address degraded mount
  As the missing device will prevent the whole fs_devices from being
  freed.
  Requires `btrfs dev scan -u` without device path to free every
  unmounted fs_devices

- Add a fixes: tag for the first patch

v2:
- Add a new patch to address a possible race where the path may
  change to a different block device

- Address a race where a mount is in progress

- Add IOC_DEVICES_READ handling for such duplicated replace target

- Handle metadata_uuid case

This series will reject btrfs from mounting a fs with mutliple different
replace target devices.

Such case is already rare enough, so there is no recovery plan other
than forget every device in the array, and only add back the correct
ones.

Qu Wenruo (2):
  btrfs: pass the scanned device's devt into device_list_add()
  btrfs: reject the mount if multiple replace target devices are scanned

 fs/btrfs/super.c   |  7 ++++--
 fs/btrfs/volumes.c | 59 +++++++++++++++++++++++++++++++++++++---------
 fs/btrfs/volumes.h |  2 ++
 3 files changed, 55 insertions(+), 13 deletions(-)

-- 
2.98.0

