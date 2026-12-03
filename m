Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304677;
	b=t4B4BDKCrhB8XPNp2SvSqyOxHRqss50ZNGmjF5FMDTK9rPzCgp+L3nb4MAeQME8aOyks
	 FNZ/msBMZcRmLPveUuubuD+snHjL946Pa3C1TxXTU/bCkCYNyxYa0GdFBvp06tsgTnLip
	 whDwKNeiI1mNXl0HU+QXkSgXYThVmc+dCAcwuqsxpgwcKr08phfzMjC5pY2kdZ38uT6S0
	 kfx4n7+U+f3IaULCQ5fzWC6LHMC2SYbWc78fNSfopfTh0mybME/tNaUgZ0xRSaRIWzURv
	 7a3MXSE3xTqcEdC4zl9r0PZymTk+M8S/o7aMkYOuf9MfhLPgnROHU4+YvG2I3dY++6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304677;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=cSplIuQNWgvw/Bh6UOt6Gd2MhGpsepIfcdPRUdZ5y0A=;
	b=UBvY+OIaNODUBrPfU15iX7S4UD0b6HRqv3aPuhLKOFGfdIQsAScyvSikzS0nAmkUnENk
	 0qisdsMJH7vv8r6+94v+ZTCY76KEFrYAxqJ2edTSRCvVmWtdB+NqlUBG705yIYwcNjXFv
	 NTQNFfPaIw+QusFGlHhePcEFGRktL5pve3fzdyhHNNCNMKPQ/lFhEMa/60dO61pK9qySO
	 GSqPOMdCBX0Kx5Jbn5qwD5sCFDZ/UYlA49GVW2ZsrqwbIu0AmJ2KyRdcGicfQgjk42qcp
	 wN3LtvtAE/tk4ReyFPWo+Nz+/mgzxcz57VXfcwQVW+pcNqhadL831b6n3dBJ/pEKgMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DA7606A322;
	Thu,  3 Dec 2026 13:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jgFrc3C2Lz8vZQ;
	Thu, 03 Dec 2026 14:31:12 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <quwenruo.btrfs@gmx.com>,
	Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH v3 0/3] btrfs: fix dirtying of folios that lost their private
Date: Thu,  3 Dec 2026 19:00:56 +0530
Message-ID: <20261203133059.2193197-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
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
X-Rspamd-Queue-Id: 4jgFrc3C2Lz8vZQ

From: Brahmajit Das <bdas@suse.de>

syzbot hit an ASSERT() in wait_subpage_spinlock() when writeback
invalidates a beyond-EOF folio that has no folio::private.  The folio
lost its private while it stayed in the page cache, pinned by an
O_DIRECT read, from btrfs_release_folio() during a partial invalidation
or a failed large folio split.  When the read completed, the folio was
dirtied again through btrfs_data_dirty_folio(), still without private.

Patch 3 is the fix: it re-attaches the private in
btrfs_data_dirty_folio() with GFP_NOWAIT, and as a fallback in the
beyond-EOF branch of extent_writepage().

Patches 1 and 2 fix problems that already exist and that patch 3 relies
on.  Both were found by Sashiko AI review of v2:

- Patch 1: the -EUCLEAN path of extent_writepage() for a dirty folio
  without private dereferences the NULL private for the bs < folio
  size case.  After patch 3, this path is reached if the GFP_NOWAIT
  allocation fails for a folio inside EOF.

- Patch 2: attaching a new folio state to a released folio that is still
  uptodate leaves its uptodate bitmap empty.  This is now synced in
  btrfs_attach_folio_state() for all callers instead of only in
  btrfs_data_dirty_folio().

Open question: if the GFP_NOWAIT allocation fails for a folio inside
EOF, and some other path such as btrfs_page_mkwrite() attaches the
private before writeback, the folio passes the -EUCLEAN check but only
the caller's range is marked dirty.  The rest of the data written by
the O_DIRECT read is then silently not written back.  This was already
the case before this series for any folio dirtied without private.  I
can mark the in-EOF range for fixup in btrfs_attach_folio_state() if
the folio is already dirty, if that is wanted.

The series is build tested only.  syzbot has no reproducer.

It was written with the help of an AI coding assistant (Claude).

v3:
- Split into a series, adding patches 1 and 2 (Sashiko AI review)
- Drop the explicit uptodate bitmap sync from btrfs_data_dirty_folio(),
  now done by patch 2

v2: https://lore.kernel.org/linux-btrfs/20261202041853.4184717-1-listout@listout.xyz/
v1: https://lore.kernel.org/linux-btrfs/20261130182637.468143-1-listout@listout.xyz/

Brahmajit Das (3):
  btrfs: don't dereference a missing folio private on writeback error
  btrfs: sync the uptodate bitmap when attaching a data folio state
  btrfs: re-attach folio private when a released folio gets dirtied

 fs/btrfs/extent_io.c | 35 ++++++++++++++++++++++++++++++-----
 fs/btrfs/extent_io.h |  1 +
 fs/btrfs/inode.c     | 16 +++++++++++++++-
 fs/btrfs/subpage.c   | 18 ++++++++++++++++--
 fs/btrfs/subpage.h   |  3 ++-
 5 files changed, 64 insertions(+), 9 deletions(-)


base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1

