Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365981;
	b=3GI6gGC75RjsPI7PNA85z19SEoRsZQ+DjtSekBYSS2eW7P/Qrd7BYKqjjL0NTo4cx/NU
	 SXfF2EN5a480nPBWcxqgAXjFd3qKCdFNJHXBTwmXRk456in+Fl6EHGnq4PKnTyclVsJrR
	 grkiEd8RDHzjadd+p6PxNffs6pkrYA/26Bs9XIHTAJGvPEX9RzCfRJ6i7/FQ3+mIbxg9C
	 /sY6Q7DFKnO5OF9jddlkqQsUTw0/iMLxkkmDdR+PlPJLHS6xmlsdNgKb+CkfpRaYu1F7/
	 DzkonddKqBovcQEOhpwszuhiYhH/1R6IQE8epbWs16yj3oD22LcQbXL4W8iyYpHEYBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365981;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=w/KA9kSLwEtXfkerAjv9TGd/5bIbEUKJKpDSDIaAPsA=;
	b=5VNpAWldnBEvVgaX96uveepT4t1B6Q606+KANiqqP8h3UUqxgJIPaSxsqx5kqdG7iSDw
	 dUIPRAjUgTZHwcndedvQ5LmDC298KlsejMtIHNQTBEntyPNzX0ghiQlGd3445LaOtiZ20
	 MHfiYGYea6vLDMisdf/F5vc3FwhhUlZIPN6oe9Fz7Gnk6GCkxrQHLMrUNVwqBnMGc/lGZ
	 gsLaDrTjKOTuj7Hfj5o1AdcJc0hsK11SRw6uNsdbC0Cg7xQkAMBZJLdP5vv8n5sbjiw6C
	 l639Dk0eHf+hcWjPER+wfMUJDHzlEdOBG9VWxx4oOyI+5DbgnhbMrc50ZNA0+0/X5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53CA606A322;
	Fri,  4 Dec 2026 06:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C53CA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jghWP5b4CzMlGb;
	Fri, 04 Dec 2026 07:32:49 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: listout@listout.xyz
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <quwenruo.btrfs@gmx.com>,
	Chris Mason <mason@kernel.org>,
	clm@fb.com,
	david@kernel.org,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH v4 0/2] btrfs: fix dirtying of folios that lost their private
Date: Fri,  4 Dec 2026 12:02:33 +0530
Message-ID: <20261204063235.1033893-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203133059.2193197-1-listout@listout.xyz>
References: <20261203133059.2193197-1-listout@listout.xyz>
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
X-Rspamd-Queue-Id: 4jghWP5b4CzMlGb

From: Brahmajit Das <bdas@suse.de>

syzbot hit an ASSERT() in wait_subpage_spinlock() when writeback
invalidates a beyond-EOF folio that has no folio::private.  The folio
lost its private while it stayed in the page cache, pinned by an
O_DIRECT read, from btrfs_release_folio() during a partial invalidation
or a failed large folio split.  When the read completed, the folio was
dirtied again through btrfs_data_dirty_folio(), still without private.

Patch 2 is the fix.  btrfs_data_dirty_folio() now re-attaches the
private with GFP_NOFS | __GFP_NOFAIL, the same way iomap_dirty_folio()
allocates its per-folio state, and syncs the uptodate bitmap with the
folio flag.

Patch 1 fixes a NULL dereference in the -EUCLEAN path of
extent_writepage() for a dirty folio without private, which predates
this series.  It is unchanged from v3.

Both patches are build tested only.  syzbot has no reproducer.

The series was written with the help of an AI coding assistant (Claude).

v4:
- Use GFP_NOFS | __GFP_NOFAIL like iomap, and drop the GFP_NOWAIT
  failure handling and the extent_writepage() fallback (Qu).  This also
  resolves the v3 open question about losing fixup ranges when the
  allocation fails.
- Drop v3 patch 2 and sync the uptodate bitmap only in
  btrfs_data_dirty_folio() (Qu)

v3: https://lore.kernel.org/linux-btrfs/20261203133059.2193197-1-listout@listout.xyz/
v2: https://lore.kernel.org/linux-btrfs/20261202041853.4184717-1-listout@listout.xyz/
v1: https://lore.kernel.org/linux-btrfs/20261130182637.468143-1-listout@listout.xyz/

Brahmajit Das (2):
  btrfs: don't dereference a missing folio private on writeback error
  btrfs: re-attach folio private when a released folio gets dirtied

 fs/btrfs/extent_io.c | 24 +++++++++++++++++++-----
 fs/btrfs/extent_io.h |  1 +
 fs/btrfs/inode.c     | 23 +++++++++++++++++++++++
 fs/btrfs/subpage.c   |  5 +++--
 fs/btrfs/subpage.h   |  3 ++-
 5 files changed, 48 insertions(+), 8 deletions(-)


base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1

