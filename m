Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226027;
	b=2bA2HGwIJK846+Wvc0uLZ+aryq1wqX0WizV2fuCmlZ9GwKRbiML+aJ4NRPxXOaKVRE86
	 3X5ErZ7oRpsWzQtPS5p7DEDscyA/9PHpDIEc+T0TWUNCNvIOg2QqVH+APUBcvnQdgePzS
	 XG+pWgfvNo9d5YtQl+kVDzw0yWhnRmxoBhNam6fjd8/qlAaZJkLqSYKWUkBs1daatqmXa
	 DDfJneo3m2EucZ4Rn6daYTjxX9sslGsPGs7qG+8lO5dV/+edfKBky5Ao7xlu9zrORfNY7
	 8gduef/2QkKd0vccNrKZ3HtpEminJtj73qrgH+UR/wnMsQizqd7u73VuiQA05qXztfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226027;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=85iDO140GA2pqdwtduZ+h+6ONeOO+NpJVrp5rmt520s=;
	b=IT1dXJBGzWb1cLYSend/xdpuedFsBG/HcMwQPxBmIYDs/N+zTxDL2yGf5ALsgqnNlCiS
	 GhTI4PWIBgqtW3XVTOTZQRhnyJitvZ6bty2z9Q9uu+Vb0hASLoGOwZt2BYxD3fqJak9bE
	 aEpFqB9BRhxMlJ7h1pQDbsn3DnUNOZ5StRgQlH/dy/go1z66nw60WGd9UK0qbPCCK94vq
	 6Ick7Y7+oLlAnecVq7pN1PrV7SSx/hAxVEOjF3jWWRTJNzgR3CJx9BEdZlnW5Upbksx9Z
	 q0BOSYtZHIq8xfoGR31X6CW9L64aVCH8b09v9vRp6UhXcoPvdKYyUFsjqUZWNNmIzAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SuMJbqAa;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SuMJbqAa;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FE7606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 05:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SuMJbqAa;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SuMJbqAa
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 195E41F391
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 05:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797226025; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=85iDO140GA2pqdwtduZ+h+6ONeOO+NpJVrp5rmt520s=;
	b=SuMJbqAac+l9p0yEFf2I1dPSdzt2XxRruKYLRwqanFs7C8cWs4LZKxoFZpqGFpOBxth1W7
	GoZDoThwKDCro+lVS+IOG+q3ixwSgIK+LQCMS6QimAURhvQfUeKbBn3U7SpobBWbx4Fv2e
	QUh6NNegXbk8XnMk5cvbB7Q1lyTCPmU=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797226025; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=85iDO140GA2pqdwtduZ+h+6ONeOO+NpJVrp5rmt520s=;
	b=SuMJbqAac+l9p0yEFf2I1dPSdzt2XxRruKYLRwqanFs7C8cWs4LZKxoFZpqGFpOBxth1W7
	GoZDoThwKDCro+lVS+IOG+q3ixwSgIK+LQCMS6QimAURhvQfUeKbBn3U7SpobBWbx4Fv2e
	QUh6NNegXbk8XnMk5cvbB7Q1lyTCPmU=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7E90013353
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 05:27:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id veqAJyZ+H2uIZQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 05:27:03 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/2] btrfs: fix two qgroup data reserved space leak when a transaction is aborted
Date: Mon, 14 Dec 2026 15:56:41 +1030
Message-ID: <cover.1797225828.git.wqu@suse.com>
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

The first one is to release the qgroup reserved data space attached to
delayed_refs->dirty_extents after a transaction is aborted.

The second one is to release the qgroup reserved space during
btrfs_qgroup_account_extents(), where btrfs_qgroup_account_extent() can
fail, and later abort the transaction.

Qu Wenruo (2):
  btrfs: qgroup: free data reservation of dirty extent records on abort
  btrfs: qgroup: free data reservation when account_extents fails on a
    record

 fs/btrfs/delayed-ref.c | 4 ++--
 fs/btrfs/qgroup.c      | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

-- 
2.56.1

