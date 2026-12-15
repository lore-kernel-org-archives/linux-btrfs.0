Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307951;
	b=HJKCGGoHp+I1UYtYksYO6i1OL5hen92N5cS6TUY1cgNZvNMFQ3WDSxzooPWuYxTApSCb
	 ZZIACqZrEB0oKVymQlpR460SwBU/7ZafksCwYpjz4o14QOgnU4qqt3GuI4ae9VVP21EW9
	 YjINlFwVLmKGp/m0TELexVlKtylNrbRrynJlAHj7yUvqM6jPF7cmaHBQ5+mQVWkTGm9zu
	 oJVCxz4p5Zl8WtQit8yejZvhJwSPAS6yLFefIpySjt+x1wIcU/O/ev8kMoihvrMhZYH6J
	 9Y9TFQN4c0GHfAIqUWTma4AJ5WrBmyxP5tLwylmbmVbdFOyQ9XbH+3DQYqmKzH0ovOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307951;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=nnd77RVWxbiXIvUB/5LnBjr+HRzQaAKmK2SI75gcI3c=;
	b=AY62x2VvejZUd+8chosY251RunIESWWpjCzossq/0XhTmEwLUaiycbGHyKzZyrfDUNIl
	 X864zQhpWWghUfxYxEW6rtoNo6hs0QUjDGj8q8aa6gXF0abJn5SCzJffMgKnOpHHa6wQx
	 BLaeSrPeV9wxvMhf4vPFA3gr1eMSIzkfAl4GcgcJrZmyWAp5y0eSBGNwDGOQc7EotCt5x
	 AU8J/ulKxl4UNrRYN9bvyZsHp5UVsQUkTHoNndEYRdPl651jOfsZHtJoJ+KgSYoXA022T
	 EbVNQfbHhvZzZ8lGKFghDZb6tLGxZpIcLatB5b3tULqBU2xTCeWOGmGljaiN+WyNL3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Y0kPfuxz;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Y0kPfuxz;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1CF606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Y0kPfuxz;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Y0kPfuxz
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AEEDF1F38C
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797307948; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=nnd77RVWxbiXIvUB/5LnBjr+HRzQaAKmK2SI75gcI3c=;
	b=Y0kPfuxz4etko7KtQfYIQBwmNyWPkUGxKSLD17xlKVt3kLJu6utjeqt7BZ+Z3KGrn6Tth9
	D3156UxcMfWBrW7clOB6+4vuCeb1Inqs5U1DwyvsWkimTdkOOINMgX66CF0cKt9kDxzfvY
	Z/5Us+7BsWdIHRAB/9FDnpNfYfDDNe0=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797307948; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=nnd77RVWxbiXIvUB/5LnBjr+HRzQaAKmK2SI75gcI3c=;
	b=Y0kPfuxz4etko7KtQfYIQBwmNyWPkUGxKSLD17xlKVt3kLJu6utjeqt7BZ+Z3KGrn6Tth9
	D3156UxcMfWBrW7clOB6+4vuCeb1Inqs5U1DwyvsWkimTdkOOINMgX66CF0cKt9kDxzfvY
	Z/5Us+7BsWdIHRAB/9FDnpNfYfDDNe0=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A57AB1344F
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6AFBASu+IGvscQAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 04:12:27 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2 0/3] btrfs: falloc ZERO_RANGE fixes for partial successful extents replacement
Date: Tue, 15 Dec 2026 14:42:05 +1030
Message-ID: <cover.1797307802.git.wqu@suse.com>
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

[CHANGELOG]
v2:
- Drop the full sync optimization
  As the @extent_consumed is reset on every loop, previous successful
  will not get that value set to true.

This is originally reported by Sashiko as a double releasing for such
partial extents replacement.

But it turns out there are 3 different problems:

- Fsync can miss the new preallcoated file extent
  We have inserted the new file extent, but without corresponding
  new extent map. So fast fsync will miss the new file extent.

- Double realeaing
  The original report from Sashiko

- Missing BTRFS_INODE_PREALLOC flag after a partial success

Fix them one by one.

Qu Wenruo (3):
  btrfs: force full fsync when prealloc replace fails midway
  btrfs: fix double free of reserved extent when prealloc replace fails
    midway
  btrfs: set BTRFS_INODE_PREALLOC flag with the inserted prealloc extent

 fs/btrfs/file.c  | 10 +++++++++-
 fs/btrfs/inode.c | 33 +++++++++++++++++++++++++++------
 2 files changed, 36 insertions(+), 7 deletions(-)

-- 
2.56.1

