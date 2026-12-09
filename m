Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792519;
	b=dWjOY2EQUhz21xNj8XS+/cvB1qsn/v9Xof47GKBgBdltpGEMkeAvd6aGdm/8CFl0vRQZ
	 oFKrs8nz+NVX1G24Qo/cogPq61ksxnLIO4bi2n0b4/3IT210Yh+nzO1f3vXDSiQ9uFvV1
	 P0M//HXKFiaB4KA1wXEVpQdGAGmc2dczBClV+FRoMfXi9L6Zf/A4ZumiU5hEpPsEdTReS
	 HYbHTO5VN6wk8OiT7ncMSHODGJz2RtMYMYQQridR0zUE4jW5B0nAEBx9D4N/+C1GDUen/
	 qv/Y4e+Hsln9sdeI5ilHN9+JUNxQcp1QU/lrWIlYneSXcx2oTANR7XnAf0Pn1tZJ5Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792519;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=/TsRHt0E4m2pt57Pq+aQpoV3xpiWOAZ9xatM7CR6hUU=;
	b=TtDHL/ambA0wxKExjFliZyHsv/cOEghTCBrpkECtUvHt084WFqPjItR55f819/e2oOUq
	 yiYMsP8XDW2Orll+mK+w1tfEUeYLiKi89gugH2Azwhq1V0A4GCAGbS17fSLATvMAF7pWn
	 vrY38iW6b41F7eJ5xfdP0fFoe1Lyjfn28dcd6TypDgQs1I3+DKF9BbHq1Qwktj9/PZren
	 tYtsNAtBCTZPaqr6C5ELjH9lSsWWI/NNgdEuMRq8vGIO+X09qcxFjAgvE+MpsHPjU4IhU
	 ZAS18LbHS+rqZHca8N9BCt6GQ0jkXFg2eTbziXhRIEA6jzEoePGEhQZI8abJqSnWJlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sKbWdKBC;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sKbWdKBC;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30220606A31D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 05:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30220606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sKbWdKBC;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=sKbWdKBC
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 572DD228EF
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 05:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796792517; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/TsRHt0E4m2pt57Pq+aQpoV3xpiWOAZ9xatM7CR6hUU=;
	b=sKbWdKBCGSUTkc+6xa6WkJNiHDYtaIXne2Mv/+qs2IJpJshShDqFWUh9EjIy1tMuM6VMMR
	CYsH0Va0zTtk8vPPLpYtc9fKioPq8+KEWUDg0Co9OQjUep09pox+FpfLB7JGNQ9Rx2I13E
	6vWUE3xkQKMVNHAehifnZS/vRrt+8OY=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796792517; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/TsRHt0E4m2pt57Pq+aQpoV3xpiWOAZ9xatM7CR6hUU=;
	b=sKbWdKBCGSUTkc+6xa6WkJNiHDYtaIXne2Mv/+qs2IJpJshShDqFWUh9EjIy1tMuM6VMMR
	CYsH0Va0zTtk8vPPLpYtc9fKioPq8+KEWUDg0Co9OQjUep09pox+FpfLB7JGNQ9Rx2I13E
	6vWUE3xkQKMVNHAehifnZS/vRrt+8OY=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 282E8134C6
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 05:01:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4UEkHcPgGGvuSAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 05:01:55 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/2] btrfs: remove device in a single transaction
Date: Wed,  9 Dec 2026 15:31:31 +1030
Message-ID: <cover.1796789882.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

This is inspired by a recent tree-checker patch, that we have to accept
a device item with 0 total size, just because we have a window where
removing a device will shrink it to size 0, commit transaction, then
start a new trasaction to removel the dev item.

This series tries to resolve the problem by doing the device item
removal in one transaction, without letting btrfs_shrink_device() to
update the device item.

Qu Wenruo (2):
  btrfs: update per-profile available space when undoing a failed shrink
  btrfs: remove device in a single transaction

 fs/btrfs/ioctl.c   |  2 +-
 fs/btrfs/volumes.c | 75 ++++++++++++++++++++++++++++++++++++++--------
 fs/btrfs/volumes.h |  3 +-
 3 files changed, 66 insertions(+), 14 deletions(-)

-- 
2.56.1

