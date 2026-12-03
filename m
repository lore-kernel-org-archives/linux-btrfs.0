Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304683;
	b=mY3JdR/haVoEpZ40Rb2fytRqJAul/AQ4+sWK2q3C1s674Nga5qbG7j2myMrZdbkE5CRv
	 yyw1JYTrKkxqFKgUR1VCA/C7b+XX3K7Sq9vtknzwEss5PuaGyhGIpmf8sFUm8cgWJ1QJX
	 l+F3Mm8QfixLjWypC6N4Fi8mSYpZQjK8MeCbGAfz6Y3O2rfC83iaBCNOGP5jZhBoTfpoZ
	 yoQxJFYX74SthpM6BAnBgZ0MtWgod/fjAHyGuL1nhkhmhOtgxaapgGlGyBmdmbw/uWy4D
	 DYILuzWGP44fzqDWd647N0zP+DbtSC23mn75l16ss29v15PAeLTenkV5zL9og4F9g/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304683;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=XkNzsDWXJOiAbR5PT9PB0z5YMsEhmwlJRI0T6lX+JJU=;
	b=NmAbhLIEjh3XwEUtia62IQ6VF7Wd7ylHzDMOCNA4PriYeGegSrx8TO5RDsKqR30gbMsi
	 q9yzZsgE0JTmuPjR+/HHoPvmdgB05eB9UJPLtkGcL+F+uWNhctAlU+5xXwij0ZIgvi11R
	 zdy9Qi9m0pHUDCvjFm/dXzafboRuIx1J9KRC3X++dza1l/KqKpYtUd3RUt8/1cs1dMYKf
	 qefHm9rZ4MrgxggTRfA92NZZW08Bk0Bfqs0yhvNzkrI4qHAB8Ib2d4TMO7iP8KzNdE0HJ
	 LsClgrIH0JCPhkN321CeqoPLXqJA9wa3DjqoxaiaS7AYlArBAayjU4gblTA6oTigI7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BAF606A339;
	Thu,  3 Dec 2026 13:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BAF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jgFrl3Cv7zMlng;
	Thu, 03 Dec 2026 14:31:19 +0100 (CET)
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
Subject: [PATCH v3 2/3] btrfs: sync the uptodate bitmap when attaching a data folio state
Date: Thu,  3 Dec 2026 19:00:58 +0530
Message-ID: <20261203133059.2193197-3-listout@listout.xyz>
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
X-Rspamd-Queue-Id: 4jgFrl3Cv7zMlng

From: Brahmajit Das <bdas@suse.de>

A data folio can lose its private while it stays in the page cache, e.g.
btrfs_release_folio() from a partial invalidation, or from a large folio
split that then fails.  Such a folio was only released, not invalidated,
so it can still be uptodate.

When something calls set_folio_extent_mapped() on it again, such as
prepare_one_folio(), btrfs_page_mkwrite() or btrfs_truncate_block(), a
new btrfs_folio_state is attached with empty bitmaps, while PG_uptodate
is still set on the folio.  Those callers see an uptodate folio, skip
reading it, and only update the uptodate bits of their own range.  The
other blocks are left marked not uptodate in the subpage bitmap.

That can trip the ASSERT() in can_skip_one_ordered_range(), which
expects the whole range up to the ordered extent end or folio end to be
uptodate if its first block is.

Fix it by setting the uptodate bitmap in btrfs_attach_folio_state() if
the data folio is uptodate.  On the read path, private is attached
before the folio is uptodate, so nothing changes there.

Note: this was only build tested.

This patch was written with the help of an AI coding assistant (Claude),
following a review comment from Sashiko AI review.

Signed-off-by: Brahmajit Das <bdas@suse.de>
---
 fs/btrfs/subpage.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/btrfs/subpage.c b/fs/btrfs/subpage.c
index ebf18efe1ea3..97d4824ae623 100644
--- a/fs/btrfs/subpage.c
+++ b/fs/btrfs/subpage.c
@@ -63,6 +63,19 @@ int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
 	if (IS_ERR(bfs))
 		return PTR_ERR(bfs);
 
+	/*
+	 * A data folio can lose its private while staying uptodate in the
+	 * page cache, e.g. btrfs_release_folio() on a folio that then fails
+	 * to be removed or split.  The new state starts with empty bitmaps,
+	 * so sync the uptodate bitmap with the folio flag, or the blocks not
+	 * touched by the caller would be considered not uptodate.
+	 */
+	if (type == BTRFS_SUBPAGE_DATA && folio_test_uptodate(folio)) {
+		const unsigned int bpf = btrfs_blocks_per_folio(fs_info, folio);
+
+		bitmap_set(bfs->bitmaps, bpf * btrfs_bitmap_nr_uptodate, bpf);
+	}
+
 	folio_attach_private(folio, bfs);
 	return 0;
 }
-- 
2.56.1

