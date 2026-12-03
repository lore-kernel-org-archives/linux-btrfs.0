Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304679;
	b=GOWQDgqxDlDSiiMUQTA95qfGUhK3xiuT+CkwnMLJNUEjurLLUoZ2PySNJeRO1s7mY7Ud
	 7gEUeOpU4g59MjHqQK0VCYiXZqs45fQGZ2iGzL3ABSk9H9+eMOHKG/DitzccKDxf3ITeK
	 2ZoW91NNd3yz6uQzURSICNCpkspFyA0PRekwdBflqpKKoXu2PgEsT6TJqRihBdvsb2+tW
	 H8vQ8deBvUz6eDlzpdsb370fZmUWf+netbM5qSzPpDz5IP8w0f1i27bBB2l5mhdj5T9eZ
	 sROnzyhlVQlX4qEEsoYLfE62/6xX+I9n1nQW2C8Pv9FimtprvTLNQeNnfANcnEkK8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304679;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=Dfmp2Lq0qLb2D5KoKWeKphWtNKIazHknCJNzejTkUAg=;
	b=asNTSKgHJh1nFfoQggEFl1N6Y1m/VDTh0phcaGgxofCsZXakfgSpCbUhiHdGzTkSa+m1
	 xmFItHVpIaplwR6rSVeR5sJerHYt4YnxXbEvlYPP/wexeaRx8a8uVOfMhNNirFASW8tVU
	 UqwRWVbmm+APx5tyY2FwRXzbT/pgflB+58hvUTdY8UPGOiTo+F/wp3caJhBptWusJTfAw
	 H52x4hPLUUVdFlClp3Mub0t2TmIz/ra+e3K2+JDyuom7zLV14HvozyTYSqcSJx1GU9dZO
	 wotzPZMwb/YL5n9UJXD0aMUGVeP6su1FOEv6XllnhAsGF8K1wHCTwAUYUi+f4eBevuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34766606A334;
	Thu,  3 Dec 2026 13:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34766606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jgFrh0dprz8vZR;
	Thu, 03 Dec 2026 14:31:16 +0100 (CET)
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
Subject: [PATCH v3 1/3] btrfs: don't dereference a missing folio private on writeback error
Date: Thu,  3 Dec 2026 19:00:57 +0530
Message-ID: <20261203133059.2193197-2-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203133059.2193197-1-listout@listout.xyz>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
 <20261203133059.2193197-1-listout@listout.xyz>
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
X-Rspamd-Queue-Id: 4jgFrh0dprz8vZR

From: Brahmajit Das <bdas@suse.de>

extent_writepage() rejects a dirty folio without folio::private with
-EUCLEAN, then jumps to the common exit path, which calls
btrfs_folio_end_lock_bitmap().  For the bs < folio size case, that
function dereferences the folio private:

  btrfs_folio_end_lock_bitmap()
    bfs = folio_get_private(folio);	/* NULL */
    ...
    if (atomic_read(&bfs->nr_locked) == 0)	/* NULL dereference */

so the error path meant to catch such a folio crashes instead.

No subpage lock can be held on a folio without private, so just set the
mapping error and unlock the folio directly.

Note: this was only build tested.

This patch was written with the help of an AI coding assistant (Claude).

Fixes: 7ca3e84980ef ("btrfs: reject out-of-band dirty folios during writeback")
Signed-off-by: Brahmajit Das <bdas@suse.de>
---
 fs/btrfs/extent_io.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index b2739838c646..9dded5c670de 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -2070,8 +2070,15 @@ static int extent_writepage(struct folio *folio, struct btrfs_bio_ctrl *bio_ctrl
 	"root %lld ino %llu folio %llu is marked dirty without notifying the fs",
 			     btrfs_root_id(inode->root),
 			     btrfs_ino(inode), folio_pos(folio));
-		ret = -EUCLEAN;
-		goto done;
+		/*
+		 * Don't go through btrfs_folio_end_lock_bitmap(), which
+		 * dereferences the missing folio private for the
+		 * bs < folio size case.  No subpage lock can be held on a
+		 * folio without private, so a plain unlock is enough.
+		 */
+		mapping_set_error(folio->mapping, -EUCLEAN);
+		folio_unlock(folio);
+		return -EUCLEAN;
 	}
 
 	ret = set_folio_extent_mapped(folio);
-- 
2.56.1

