Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365981;
	b=z4MU013rfNH6oJk7qchfzt7l743szUb9BkuXNSr+TGgD0SLC4tPSJ8EqJm5bOrmPfKY0
	 p2KrDlUXU2e7qauos1HUM+GpQbfGQVSVtjGTJ8ax8VuM5MO42hdC+PF26QYTaYyxijV8f
	 p7s1yN0h0MRV3/W9yuB/GiHHg91xARGxL+Yc2LxQ3+GxHZqI4s4B2SRvesn5u5o1ahYgh
	 YDpmHTpkBlYIH1g9X+W2H45EzJQvexChlhvWLfQLRWUEm7Y+7oNZBh5xaL/zQ0W03faH5
	 yC/SMPCNAGQzSwvC77xAfNAHZLl042tzWxfcw60M6rh4TzOVWMkn++UGjAZlJAkLRzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365981;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=Dfmp2Lq0qLb2D5KoKWeKphWtNKIazHknCJNzejTkUAg=;
	b=H+ibCoPTyPYvxHPQCHuVH46YlWlJHufgWJpsxmQ6H4I2QV3CpXlW2uzw47KDmhNxXByc
	 ZD1M3WggxO5G8gEoI264fchqcjxpKjfMNC1wP/KTk8q04aC9c85MN6RP4J/D9VFtVEVuk
	 jLA4Y+iKAmBvOO+FIdFLM3n7vFCe7IUIAdqmymIN7pl3yNOD/6qb0G9ZpEY64lSWDbxPo
	 ADISqYSMrm+JmKUBHMyTv8PCxN9flmGEcIhsFJ+oPb3OOTRsVYEJeZTYZpGZAhCwZKBRI
	 UgfLu0IVkDmkkg+/YMdlINTqqOYAlCfaBjlxXHeotDK+y/MOINihbz/npXDYKRBwqcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AC4606A32C;
	Fri,  4 Dec 2026 06:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6AC4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jghWX0mPTz8v8r;
	Fri, 04 Dec 2026 07:32:56 +0100 (CET)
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
Subject: [PATCH v4 1/2] btrfs: don't dereference a missing folio private on writeback error
Date: Fri,  4 Dec 2026 12:02:34 +0530
Message-ID: <20261204063235.1033893-2-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204063235.1033893-1-listout@listout.xyz>
References: <20261203133059.2193197-1-listout@listout.xyz>
 <20261204063235.1033893-1-listout@listout.xyz>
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
X-Rspamd-Queue-Id: 4jghWX0mPTz8v8r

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

