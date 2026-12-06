Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559623;
	b=UKhmDhOJvOgoD8QZaYx8jAZ7C/j23e990o2zFd5d+/I1GcSR9k/TzdNzvfDwWclqlkf2
	 d4UB5tQu9keGAYg9deRPPIs0ntIZUVJRqkgYH1EazBZeHyvLRwAmGD4mqy4Ibf4tlOrcR
	 y91lu5AEttaV2LHUeJt38k8Oe1rhleX8MawsMVXgNExsBE7wwpYkSj9W67kdnZao7O2Fn
	 WVPpHnqOwBwvMUQ9LnIN9kqeO0y0O3swgWCL+h3+bjDbZv7KeYpcI+noo2co8RDfxNOb8
	 bHsspA0El/I+UX00KRfNXz4seLU5Tb01UrjAjucRvuvTu1z9vLuOV3Iexc9FucIhWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tJidGOReTvjkDMP09JH1r2n/v3RdO8gMKdc44hZFQOQ=;
	b=3RAn5UDJGNjv1ocdAa6xeQ8sTYrCSedFM7Z7otParEEkpnecNR5Tuic3PjlSPjFcZy29
	 BGD4sUBwUym8ClM64ep7CC50FU9aXgbqazwXu/wfoWBWUzbq5BZRU17YEMV7pZu0v6ZY3
	 MewoRfJ87LC+6uAafdJtXLtWD4yTi2NBiP+fy8DnPuKKHxiP0ZySzFDmz/f2T18Etqlpc
	 Xh0UOZCZZe8XyUDU2pWSFCB4epk0THBSRj2M78kfOPQjvSVT45++P4w2nfG3yHqEa0BGV
	 HDAh4dUf3VwoUl0UlonkZ8MGYsLe68HeKxeUY9P6E+uJVkQjUqDzPY2uuQOp9xZYpOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTRS5qnz;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB95606A321
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 12:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB95606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KTRS5qnz
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso337079b3a.3
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 04:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559622; x=1797164422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJidGOReTvjkDMP09JH1r2n/v3RdO8gMKdc44hZFQOQ=;
        b=KTRS5qnzKv0lu84nlSZFjyGmXJLP+GvZdFluTfJ7E5I5pPDYq9n8i2+tRNyIPSJv6R
         2w86jKGCrtYLSN67hfwGt/idrfzO4JX0GugzllRDvIVATlW1Jn6merOzb7voEfA7B/EB
         mVDJGv4uSuo/k7R6GL0eLwaOLTv3QKFbp95QlqlNIjdsWg64aGsV05wju73+VMUZ3i0y
         Qgw9dRRVXBqJPConVihsxVZFKvSLZt6SDz3DKODpIuv+gXi5AVQmiNY5Etz81uwTnxwH
         swhu726XsJSmMjOVq0DnedZUcpHecj8XzmxaOHOnAbQ76VpJGVUygwt6Dlvyu3SnG6sk
         6/Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559622; x=1797164422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJidGOReTvjkDMP09JH1r2n/v3RdO8gMKdc44hZFQOQ=;
        b=SINDv5JP96RQpVsUN2Tx/glKn8dvsl72jN7dI6l/RVf2ajJjoBBsfP9i/AY2tx+UA+
         5ftaWMOJ4yi6FCzYFb5IY6+lTK2GMTHGz0S+xoUCEDbXblGqUmU7mbPUv8bg2e1mGGjH
         0hAQe8K1Xy/pE43QBXUyk2wcg3lU4tXpGQwkXNwyZNJI9oX3Dnbrbngme2SuwzUVT3A2
         gMlnq7J1+3kWiR1y8nZQ1h8LKe8cS7NbCCt3qiH/6SvMUda14KsBRvolStv0bIj4/r1C
         mW5RSQBAgZ1agXqUb7naMhb86/DVyN1kr5BlGakPlhNkxN5B0Jusovg2R3Lkjkue1GCG
         OBOA==
X-Forwarded-Encrypted: i=1; AL+hErEhPY+Rgqj4DroqjyZqGfy9ORHc1Yt6wPDKVjGPbUJr/0c6GzYG0CQQlzcodF0gXu4IDQ9aL1IDjcwDzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEv+Gd38z3pRWpnGyxbWOeIDZvT1Il5HtgKdyEsnnHemvIN2Dwx
	qYO4Di/L/RHc3W+AjEAOzUpMUiiqO+wAqg5pbtN4N1azbqMuNjhkhMPC
X-Gm-Gg: AZFdTZec3d+2djbFF/EQipKU2CTLs3GHVDxc3Ybp8Q4vckMLhsdgsoDmx87BtIDNTjC
	lQ/IIpsLnfcETLmMhHRDsmLkgIOezvI/EkHLvNNIwgADeBtoZ28AOEHsTjvAzHOzV7f1huFusmH
	BVtLEKr+5zvUj4eD3KwjnTvxqODTuQ2LloFYh8Z10qFQPt6nzFLySula0egnvnXhDjal/dd9tLK
	nqZ8TJ2saFpW7KP1GVgNEmzgdmZH0Ng0JtNibHwz094Kbn07wg5POj1f9w82OGCWBlYmmC+4ADd
	qFrhCwa7iFJnPjyW7OZ16fAEtJb9w6iOoeuVxav4PCDJGlkefspRkDOpKbKQlKfiKz9PiH1saQa
	CvoMNwilk2YAD0BVNR+QmRMOMsWHScI0VXxjhVT0I4DSMmZgWtP2fAH83Z1XF6bulSwNm362s83
	KwzRuXQl/gJsCuiponXmuHbK1ElpxILs2ZKBCKxwobf40RUrnckZQS20nWzNcFhg+ASbY8e/YZM
	5QugOoAxPI3zWLPNlR79hOY6BqVLvI7xLUOB3+agLg3jxOUkqBkYd18b9ghUkvW4qjfor5KDikH
	VWI3dy63CIvFqrvQsasfjrnLHx5K0lzJQZ50MVzyqw==
X-Received: by 2002:a17:90b:53c3:b0:3b0:9a1b:b709 with SMTP id 98e67ed59e1d1-3b5e06de08bmr7000461a91.54.1796559622405;
        Sun, 06 Dec 2026 04:20:22 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm17950307a91.0.2026.12.06.04.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:20:21 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: drop __GFP_NOFAIL for extent buffer allocs under PF_MEMALLOC
Date: Sun,  6 Dec 2026 20:20:13 +0800
Message-ID: <20261206122013.496614-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

To prevent early transaction aborts under low memory, Btrfs allocates
extent buffers in btrfs_init_eb_prealloc() and inserts their folios into
the btree mapping using __GFP_NOFAIL whenever blocking allocation is
allowed, assuming the caller is not running memory reclaim:

	gfp_t gfp = nowait ? GFP_NOWAIT : GFP_NOFS | __GFP_NOFAIL;

Since commit d1b5c5671d01 ("btrfs: Prevent from early transaction
abort"), extent buffer allocation and page-cache attachment have passed
__GFP_NOFAIL unconditionally (now in btrfs_init_eb_prealloc() and
attach_eb_folio_to_filemap()).  However, kswapd and direct-reclaim tasks
run with PF_MEMALLOC set while shrinking dentries in shrink_dentry_list().

When dcache reclaim evicts an unlinked inode (i_nlink == 0),
btrfs_evict_inode() truncates its B-tree items, triggering copy-on-write
via btrfs_init_new_buffer() and alloc_extent_buffer().  Because
btrfs_init_new_buffer() sets supports_nowait to false, both
btrfs_init_eb_prealloc() and attach_eb_folio_to_filemap() use __GFP_NOFAIL.

A PF_MEMALLOC task cannot run direct reclaim for itself, so low free
memory sends that __GFP_NOFAIL request into __alloc_pages_slowpath(),
hitting WARN_ON_ONCE(current->flags & PF_MEMALLOC) and risking a lockup
if reserves run out.  Triggering this requires memory pressure while
reclaiming unlinked Btrfs dentries (CAP_SYS_ADMIN to mount an image).

Omit __GFP_NOFAIL in btrfs_init_eb_prealloc() and
attach_eb_folio_to_filemap() when PF_MEMALLOC is set on current->flags,
and propagate non--EEXIST errors from filemap_add_folio().  Callers
already handle -ENOMEM, and btrfs_evict_inode() stops truncation cleanly
so mount-time orphan cleanup handles the inode later.

Fixes: d1b5c5671d01 ("btrfs: Prevent from early transaction abort")
Closes: https://lore.kernel.org/lkml/CANypQFaT-R48PR04tTZRETT+QHN2T4rUD2vfg2Si5gb4_W2eCg@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/btrfs/extent_io.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index b2739838c646..12918ecd331f 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -3646,6 +3646,7 @@ static int attach_eb_folio_to_filemap(struct extent_buffer *eb, int i,
 	struct address_space *mapping = fs_info->btree_inode->i_mapping;
 	const pgoff_t index = eb->start >> PAGE_SHIFT;
 	struct folio *existing_folio;
+	gfp_t gfp = GFP_NOFS;
 	int ret;
 
 	ASSERT(found_eb_ret);
@@ -3653,12 +3654,16 @@ static int attach_eb_folio_to_filemap(struct extent_buffer *eb, int i,
 	/* Caller should ensure the folio exists. */
 	ASSERT(eb->folios[i]);
 
+	if (!(current->flags & PF_MEMALLOC))
+		gfp |= __GFP_NOFAIL;
+
 retry:
 	existing_folio = NULL;
-	ret = filemap_add_folio(mapping, eb->folios[i], index + i,
-				GFP_NOFS | __GFP_NOFAIL);
+	ret = filemap_add_folio(mapping, eb->folios[i], index + i, gfp);
 	if (!ret)
 		goto finish;
+	if (ret != -EEXIST)
+		return ret;
 
 	/* ret == -EEXIST: a folio already lives at this index. */
 	existing_folio = filemap_lock_folio(mapping, index + i);
@@ -3751,9 +3756,12 @@ static int attach_eb_folio_to_filemap(struct extent_buffer *eb, int i,
 int btrfs_init_eb_prealloc(struct btrfs_fs_info *fs_info,
 			   struct btrfs_eb_prealloc *pa, bool nowait)
 {
-	gfp_t gfp = nowait ? GFP_NOWAIT : GFP_NOFS | __GFP_NOFAIL;
+	gfp_t gfp = nowait ? GFP_NOWAIT : GFP_NOFS;
 	int ret;
 
+	if (!nowait && !(current->flags & PF_MEMALLOC))
+		gfp |= __GFP_NOFAIL;
+
 	ASSERT(!pa->eb, "unexpected non-null eb: %p", pa->eb);
 	ASSERT(!pa->bfs, "unexpected non-null bfs: %p", pa->bfs);
 	pa->needs_prealloc = false;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

