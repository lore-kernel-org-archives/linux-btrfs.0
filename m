Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480740;
	b=XxZ2IF4d39mEq9Zi3iSAhoR6FdrC4/NTc0K2pK0SiwKvvPvQzwGsEUj7BD8gQCm3FJfR
	 tWam/IvAD3l0lmdHPb2+g0Xr+rOTa56gYr9Rk7YlcmPjDDsA2cV6N+1K7sUJRbJZ14pNf
	 SsRaN+whkD0DtnmcD4rDhhi5BUXrVqYaS2HM+ExHo3qQPpE5r3QSy2LjjPky+hmbpDnRx
	 1DXiqXN/JEiGP5N5S/n9TJwtUpzMiQk3Elkq0M3ERkc2SckKcfBuTwLU4RSAezhesgc8+
	 KSJAn6jzXuRlo5l6D0RvcrRIskQ8lrUQVyxWXKpH5mdJ7hotuTIMb6j7jzq8yvy0JpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480740;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=hT0b8ANxbqF49QUfONBruk0Apm3MLk0v7u/SieEGaWc=;
	b=B3qQGPhtjQzcfw7EEjrKtlS6SiujMWOK1Y2lMmH+VtSq2Tz+oRS3bf5uKOjJ73qr1rIW
	 gKw8HCUwdvdYalVlQ9LDWKvdtrYebSBJNX27aRDXpeY48k5J3mG5E6afhWiwkQoIW8BtK
	 9gb82kQH1B7RgQz6L42acuMFOmFTbEo5GSrkOPkhRFzzcsN2xU6cxI0P7+YiNjfznuPZG
	 6zVj9Bz6zaOkNfGnCeGPJt/P5+oIdRYwOZE31xUV8RDYz9PpmNXkQNiXZBPVUIMbS4Flm
	 BFbK0PD301YXNwsCGnb2yms39skqpvNLkuORBYYsPeRro0OcA0SYNU7hNYKd8fORAjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=uIFzwlca;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=uIFzwlca;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB11606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=uIFzwlca;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=uIFzwlca
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 887661F7A0
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480737; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=hT0b8ANxbqF49QUfONBruk0Apm3MLk0v7u/SieEGaWc=;
	b=uIFzwlcaLWxfv6qAK+THUskdVOu4EF1dTxCXYWLVytwaca3Csf3dgpoZa36bD0yS3LpCb4
	p76kQuTfuJ2Lui8yIUGBFHGTNp90qWtjj0VTehInR3M1U6yh0wKebnRT7p5QRnaFDieiqp
	FKU4zJqYxw0++Jd1MYKOoF+gN9OKh/E=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480737; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=hT0b8ANxbqF49QUfONBruk0Apm3MLk0v7u/SieEGaWc=;
	b=uIFzwlcaLWxfv6qAK+THUskdVOu4EF1dTxCXYWLVytwaca3Csf3dgpoZa36bD0yS3LpCb4
	p76kQuTfuJ2Lui8yIUGBFHGTNp90qWtjj0VTehInR3M1U6yh0wKebnRT7p5QRnaFDieiqp
	FKU4zJqYxw0++Jd1MYKOoF+gN9OKh/E=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 720251348F
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HNV3Lx9hI2szJQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:16 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/4] btrfs-progs: map-logical: remove extent check and minor fixes
Date: Thu, 17 Dec 2026 14:41:52 +1030
Message-ID: <cover.1797480682.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Score: -11.80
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

btrfs-map-logical has a check to make sure only ranges with extent
covered is outputted.

This is overly strict, and can reject a lot of valid use cases.
E.g. try to dump the content of an removed but not yet overwritten data
extents.

The first patch removes such overly strict checks.

The remaining patches are minor bug fixes exposed around the code.

Qu Wenruo (5):
  btrfs-progs: map-logical: remove the extent tree check
  btrfs-progs: map-logical: use sectorsize as default length
  btrfs-progs: map-logical: do more sane validation on the range
  btrfs-progs: map-logical: fix the return value of
    write_extent_content()
  btrfs-progs: map-logical: handle error of output file opening

 Documentation/btrfs-map-logical.rst |   2 +
 btrfs-map-logical.c                 | 174 +++++++---------------------
 2 files changed, 44 insertions(+), 132 deletions(-)

--
2.56.1

