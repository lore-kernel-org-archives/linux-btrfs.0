Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063230;
	b=O/kMO+WmxRGIIKjMlS8bNsItusU1AX8XBntyT7m0k6hMwDtrqysd1vIAsB7kiIcsiar0
	 BFqyYreY800DF0hZwlqxaCkGQgLd6lGFLaEYUbRzAZJAkOxvCZ/yY5NzjYHMbYXGgd6r1
	 mq95guS1X02oxq062RStfFGi+6ppW0wPtN21lI/R5kXhcguAzODg3CRT/ItlbEDF46K82
	 UonvqPVbebdFrIzbIwYSwiIoU+9qR9ngSJgDuck8v5wIPjMIQzQ3wupmgdqQ9dXBOf+eS
	 8QzmQYWTlHOLOQAaccPWqQ7YKfHdd5LjvQifLbc5N5dan0MZTs4ewi4/ok/9SftDVIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063230;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=VE+LtEvmhEniRMtKOzcKiPYqTb3uiY0f0P+ONxgUKO0=;
	b=QhxwS+VyAV7VDqqCFHxrGJFTtzZ8PS5r5oCFZYks9pVZpADSKvrOSZXrjwR2YcECfL5X
	 7XF1MzQSJpm+7VBcg2Ae/R6JfPrX3vxUijd+xa99VqhlvhM6ccok9zKsP+u3rJddhGhgP
	 1SYN9yjD0bal/vZDNHDMfi54inJW3Dzuv1KcFCcsugVvtAjTi5WdS3ikpfkKYR8KJocgb
	 v/I5lQ6MlvFq4Buv0S8u7lDxYJgtSM62XP5u3q2MaY2m1WsLzXoDj5GptTFrVY8NxDU3r
	 SIpJVSTZJXBx6emzIJr9yo8R41imzVUFMovq1fjzJvQ0bid4F5ukYtp7PZwPDWo1uPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BB7606A334;
	Mon, 30 Nov 2026 18:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BB7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jdXYC2pj5zKnsH;
	Mon, 30 Nov 2026 19:26:55 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: dsterba@suse.com,
	linux-btrfs@vger.kernel.org
Cc: clm@fb.com,
	mason@kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH] btrfs: don't invalidate beyond-EOF folios without private in extent_writepage()
Date: Mon, 30 Nov 2026 23:56:37 +0530
Message-ID: <20261130182637.468143-1-listout@listout.xyz>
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
X-Rspamd-Queue-Id: 4jdXYC2pj5zKnsH

syzbot reported an assertion failure in wait_subpage_spinlock():

  assertion failed: folio_test_private(folio) && folio_get_private(folio),
  in fs/btrfs/inode.c:7616
  kernel BUG at fs/btrfs/inode.c:7616!
  Call Trace:
   btrfs_invalidate_folio+0x26e/0xc50
   extent_writepage fs/btrfs/extent_io.c:2058 [inline]
   extent_write_cache_pages fs/btrfs/extent_io.c:2843 [inline]
   btrfs_writepages+0x129f/0x28c0
   do_writepages+0x338/0x560
   filemap_fdatawrite_range+0x1ef/0x2f0
   btrfs_start_ordered_extent_nowriteback+0x305/0x6e0
   btrfs_page_mkwrite+0x856/0x1a40
   ...
   __gup_longterm_locked+0x1032/0x15c0
   ...
   blkdev_direct_IO+0x121d/0x17b0
   aio_read+0x33a/0x4d0

The program does an O_DIRECT read into a MAP_SHARED mapping of a btrfs
file, while the same file is being truncated (creat() with O_TRUNC).

extent_writepage() unconditionally calls folio_invalidate() on a dirty
folio that is fully beyond EOF.  However such a folio can be dirty
without folio::private: a pinned folio can lose its private once it is
clean, and then be re-dirtied through btrfs_data_dirty_folio(), which
intentionally does not touch any btrfs state for blocks beyond EOF.

For the bs < folio size case (which includes large folios),
btrfs_invalidate_folio() requires folio::private, both in
wait_subpage_spinlock() and in the subpage bitmap helpers, so we hit the
above ASSERT() (or a NULL pointer dereference without
CONFIG_BTRFS_ASSERT).

The MM layer never calls ->invalidate_folio() for such folios, as
truncate_cleanup_folio() only does so if folio_needs_release().  A folio
without private has no btrfs per-folio state to tear down, and since
try_release_extent_mapping() must have succeeded to detach it, there is
no delalloc range for it either.

So follow the same rule in extent_writepage(): only invalidate the
beyond-EOF folio if it has private, otherwise just clear its dirty flag
and dirty tag.

Note: syzbot has no reproducer for this issue.  The fix was only build
tested, the race has not been reproduced locally.

This patch was written with the help of an AI coding assistant (Claude),
from the syzbot report and console log.

Reported-by: syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d6f123d4060990f0f3ff
Fixes: cc38d178ff33 ("btrfs: enable large data folio support under CONFIG_BTRFS_EXPERIMENTAL")
Signed-off-by: Brahmajit Das <bdas@suse.de>
---
 fs/btrfs/extent_io.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index b2739838c646..166034ec0c3b 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -2046,7 +2046,24 @@ static int extent_writepage(struct folio *folio, struct btrfs_bio_ctrl *bio_ctrl
 	pg_offset = offset_in_folio(folio, i_size);
 	if (folio->index > end_index ||
 	   (folio->index == end_index && !pg_offset)) {
-		folio_invalidate(folio, 0, folio_size(folio));
+		/*
+		 * A folio beyond EOF can be dirtied without folio::private,
+		 * e.g. a pinned folio that lost its private and was then
+		 * re-dirtied by btrfs_data_dirty_folio(), which leaves blocks
+		 * beyond EOF alone.
+		 *
+		 * Such a folio has no btrfs state to tear down, and
+		 * btrfs_invalidate_folio() requires folio::private for the
+		 * bs < folio size case.  So just like truncate_cleanup_folio()
+		 * only invalidate the folio if it has private, otherwise just
+		 * clear the dirty flag and tag.
+		 */
+		if (folio_test_private(folio)) {
+			folio_invalidate(folio, 0, folio_size(folio));
+		} else {
+			folio_clear_dirty_for_io(folio);
+			btrfs_clear_folio_dirty_tag(folio);
+		}
 		folio_unlock(folio);
 		return 0;
 	}
-- 
2.56.1

