Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174306;
	b=XyT/P5KI99ZHeNmH7nxym/4zlPcmy4oDT+g/TJdEuzGBlReHl6RUNXsMR8bmjS7i+uyJ
	 Mm22wODeukkc5ww0F22XjfWuNzYgc0Gk3+KCJkioVpr/IXWQaLRUKzjc3vIkMAP3mPi8b
	 uWo233HaM4PM3lT0XgkIWKkoGuJbKDtaXfc0OtSyov97Q75NFgJ5itJEtiE4Jw6dmSUzW
	 PIT/nn6+JMEUVqPYPDYvvRmiLgGNyELuPdOSHCQH8XXlW3jdyvXWiHGrH3m04YtSKB9Wp
	 //pn5Ch0rmbo9PQIOwyWui68ChHbnV4AaND7pyWxKwdaV7hAovko4QG32OWZaxCC9HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174306;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=NApnNFa1Ne2wcWQc8HuopvotwG+INCFPCMzEWkBcsBc=;
	b=vhLTc12CS8zDP6s+F0ulwApe6kwpxhQjotbWCa+aTqkeJBfUim4+VCCRyOcQH4zX1XTS
	 gRqLNbIO0acz+otdVq81A3DeDxuGtDfDDIWjYDyDmC8NG0fwt7/8g13CuvD/f4egKxI+I
	 rMch8UpmoKzeOFH1nCK7L0wXGDH9kRuPHnatmTOcBnTilUfjRr3a4u2UzmLoxm8d0vioP
	 QFHJF5leNE0GrYeL2zfpBLHzDcDJ4lmFisAfyZn2yhPttA38YiLCoXSL/Y8Z6nfdNfwmK
	 aebrAUl2Hl0cPlIYo5+kQbd5vY3igsHy9RZ4l2rZpUl97mn02WBkx2mNn4aNVR3hHMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ez5zvJdR;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ez5zvJdR;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10899606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10899606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ez5zvJdR;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Ez5zvJdR
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 37D331FCF2
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798174304; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=NApnNFa1Ne2wcWQc8HuopvotwG+INCFPCMzEWkBcsBc=;
	b=Ez5zvJdRmA8NO8d6RwulSb4Jh3s6f1ppwkOrX2uWEz7ZdJqo/e9jDB7slJU5dIn2XJoRbZ
	B4oUmUaZDa4DFJ8A0VIxA6Ya17syOT3bSFLDKYmThQBxM6olCyveBMgBpXXzMFA2ub2VT4
	nkgCoZ5U6grwHsoU535/8gUZd/u5/0A=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798174304; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=NApnNFa1Ne2wcWQc8HuopvotwG+INCFPCMzEWkBcsBc=;
	b=Ez5zvJdRmA8NO8d6RwulSb4Jh3s6f1ppwkOrX2uWEz7ZdJqo/e9jDB7slJU5dIn2XJoRbZ
	B4oUmUaZDa4DFJ8A0VIxA6Ya17syOT3bSFLDKYmThQBxM6olCyveBMgBpXXzMFA2ub2VT4
	nkgCoZ5U6grwHsoU535/8gUZd/u5/0A=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 376721342D
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EUjwIV72LWssHgAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:51:42 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 0/2] btrfs: reject the mount if multiple replace target devices are scanned
Date: Fri, 25 Dec 2026 15:21:18 +1030
Message-ID: <cover.1798174260.git.wqu@suse.com>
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
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

Changelog:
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

