Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581023;
	b=oTKGaeuyT+GO7bd9OWgA8X9nKo+XdCwJnHZ9739JEzcSD3Lgnw0WjmNfG+rA67HK/xGl
	 4jpG9SJh8W99UVPzJynKFQz2N7z2lzLxIPSfpfarDi3+3v+EYWU2CPZKZFnoeaDsEKJ2R
	 WHUSTkfpyp8geFMf6ReqkdZpw8KznKlX1TW68wmDgkcOTiH2Esm9JYEmTnQAEYREllela
	 iU+RLux2S/kUL5sPnqlI7VZsPjR8jWRheLOdNV3453Yec1i9eC2aO6VW16/pv9V6xtGsK
	 NzOcMGKxeadHCL49NTzIMpupaMEbTcqiLEd1OHKRvWHgH+uAwsaGb1mFj0kYICfuXbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pEiN7c0dgSDbLbfRWJ4g1pTtGzlDq2OglVtGHNYf1pU=;
	b=lKZoGRZTT3f7hPaQmn5K79pTixKadMiGMTODwMd6sCEWOvYyesgq/SG4bYfe/+UFibjb
	 wdCqEVSQrVJq9nTUq8Bp/jXRf+OdshwYgUhzs3ujIdrIXwi8V72eVmTnZQC/YQ58VkOYs
	 X2pq1Or47ZJJbp7ow5iV/9NyeRQi2DjFu6u7+eIx4v0LF3YAV+zLXX02zdAZAdl7l9Erd
	 z0Rz4veaJVo3XfdOLXx1/NeAq1EYv+js4LtuBbQkmbPWTp7M79pXLP12FFB6/EkCQU0bP
	 jo2PofekqAL+ArVtoPhp1aBTBG4xhAkgFGVxAALTJBmodu9jZ/L/q0KbaqeN7QF3Z/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8EE4mhx;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785F6606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 18:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 785F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8EE4mhx
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso1794125a12.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 10:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581023; x=1797185823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEiN7c0dgSDbLbfRWJ4g1pTtGzlDq2OglVtGHNYf1pU=;
        b=Y8EE4mhxIIS2f1dvO5cFuq94iB6rTZ37xnkw/kgq2P0LYrEJ4auuytCYEefVl7bmy1
         y+UT/pb/J5K+/4pnqgsyuWgHujr3WZnNreyrkXu+QIglC6Rck3vtgaJv+mY/3B5C940g
         rzMcWRV6pxbDFh+WZyEemwznAQ2lopyKHEnJii3ir0dUzLBcKpcsUS8sIkXudnHr+T6z
         2wQ9I5c+lt4m21wSk0GbWe6qobivRuVCZajoLDm62V3mOVemSKrX7prhjNW1xmX3QxtC
         K4J3hWSNFIEQa5pZYAWC+9AxAjJi1sWQ/k1MRettS6/84yEsy26fVHOD4J0ckF6N3MMY
         CH2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581023; x=1797185823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEiN7c0dgSDbLbfRWJ4g1pTtGzlDq2OglVtGHNYf1pU=;
        b=chU1JOtrxoHw8K8/q+bsekLnp0zpNWbLMk2NdxgZsJQaR5E7OPeQCsPgr0+HaH6Mej
         Q6mzzeyxNEFmA4eN3Y7/wuY1uVa4Vnli/rWdF2cqRD30P1zKybemafVpxuiKmNDEWsb+
         LbP1dIyyYRtpQZbh5U6/DmqjdsqqW2JfxedqHwuBW/IBmtgBlQAe1H27+vSbdn+/RAww
         tJtg0upTMvL2LmXeXJeCTCeMBRc2xxk93stUr4a9VPlg5539sdO9PWNblHi+4q6Jhc5s
         ol5ysZ3HC78qZx9WyfFl7Bdy+rID+ds43zk/fC15oFQWfRSAAOs9gCDmSIDCBYrEdNz1
         On7g==
X-Forwarded-Encrypted: i=1; AL+hErGPUwo6lin3WktmGjjUjKBR5qy/g/CfXHhJshT85njCVAVXKKve5Pcx4c+MKMtAbfzm7pzSs1yBbvH2YQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+OqBqdBYL/YNqV4GNbgFVvK3Zj11XNLBJcLNwPfM1cSrGCBDz1
	vSKrU2pY0y8gjAiiZ9PhOlv8jzkpoAVw44PoaBT5cuWf2gV8PFwTgXCbAHLR2Rci650=
X-Gm-Gg: AZFdTZc8qmQz4nUxLCTbcqOTa+5ihtmAF+FEMqyns8+PL6sZ6RRBdFsmZ2rv4eTTChC
	7tvJuJCOLfWslZJydlBQ1Ajy63NubCC9NsdS5mJWiKg6w6G1I7U66yXjxmyENegXUiYeDv4yeVj
	ys3qGV7u7PHASJYUelI57p9hh2amF7TWjXebqDQH6/oAxQxzFefJDLBmfLGjZpC4Yh9Lta781Rg
	+CcfFQqqZnio5SXySszsmaU1UTpxTMh15aWO59nJwEqJ1A3WPOjRtHvqgvri8GRnkvL3pW6sAFM
	0ltVkfDmlmKbZcwsYB2t3fDezfXSi+8YagaQOirmoQsKJTw2Qc371c11Ffq2G7Hp4PVbYlidl6k
	I4Rx9OGU9URkRhBgbMNGLOzfpfEJLTBGEasn1Fpkbb7RGe2QhXIfCDcLjfi0nCELKDUvDlXRgA3
	duI6wBwyp8KUT0ZrWrZ39zYkuKMpaZqLRoOqj/0VT1Y6GRvFn+x4j8BcxrJ4fyKxXUJcDkzuPWG
	qbQXypuSPoCw/3+VgbkcdTGSkx5I+HvLiviG3ykjB4bRGnEf/xw5Brl3hbuKM8CODj0+P+utaTt
	l7xRwgHCZzw8yDgHWvV7UeoJjBIAAZzq9lLmS2wUnw==
X-Received: by 2002:a05:6a21:888e:b0:3eb:aeb4:2c2c with SMTP id adf61e73a8af0-4155f313174mr8048339637.4.1796581022592;
        Sun, 06 Dec 2026 10:17:02 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461bcbsm3982072a12.3.2026.12.06.10.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:17:01 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] btrfs: drop __GFP_NOFAIL for extent buffer allocs under PF_MEMALLOC
Date: Mon,  7 Dec 2026 02:16:53 +0800
Message-ID: <20261206181653.1707485-1-r772577952@gmail.com>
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
if reserves run out:

    current->flags & PF_MEMALLOC
    WARNING: mm/page_alloc.c:4837 at __alloc_pages_slowpath+0x129f/0x12c0 mm/page_alloc.c:4837, CPU#1: kswapd0/94
    CPU: 1 UID: 0 PID: 94 Comm: kswapd0 Not tainted 7.4.0-rc5 #62 PREEMPT(full)
    RIP: 0010:__alloc_pages_slowpath+0x129f/0x12c0 mm/page_alloc.c:4837
    Call Trace:
     <TASK>
     __alloc_frozen_pages_noprof+0x3f8/0x450 mm/page_alloc.c:5523
     __alloc_pages_noprof+0x10/0x100 mm/page_alloc.c:5545
     alloc_pages_bulk_noprof+0x6d5/0x8f0 mm/page_alloc.c:5362
     btrfs_alloc_page_array fs/btrfs/extent_io.c:691 [inline]
     alloc_eb_folio_array+0xfc/0x410 fs/btrfs/extent_io.c:715
     btrfs_init_eb_prealloc+0x1de/0x3c0 fs/btrfs/extent_io.c:3790
     alloc_extent_buffer+0x1538/0x26f0 fs/btrfs/extent_io.c:3863
     btrfs_init_new_buffer fs/btrfs/extent-tree.c:5264 [inline]
     btrfs_alloc_tree_block+0x27c/0x1110 fs/btrfs/extent-tree.c:5377
     btrfs_force_cow_block+0x573/0x1d10 fs/btrfs/ctree.c:501
     btrfs_cow_block+0x3cf/0xa80 fs/btrfs/ctree.c:696
     btrfs_search_slot+0xd49/0x2ca0 fs/btrfs/ctree.c:-1
     btrfs_truncate_inode_items+0x44d/0x1ec0 fs/btrfs/inode-item.c:498
     btrfs_evict_inode+0x91d/0xe50 fs/btrfs/inode.c:5650
     evict+0x66b/0xb90 fs/inode.c:829
     dentry_kill+0x22e/0x9b0 fs/dcache.c:857
     shrink_kill fs/dcache.c:1317 [inline]
     shrink_dentry_list+0x209/0x310 fs/dcache.c:1334
     prune_dcache_sb+0x10e/0x180 fs/dcache.c:1416
     super_cache_scan+0x36f/0x4b0 fs/super.c:225
     do_shrink_slab+0x6e7/0x1100 mm/shrinker.c:452
     shrink_slab_memcg mm/shrinker.c:569 [inline]
     shrink_slab+0x7f4/0x1170 mm/shrinker.c:647
     shrink_one+0x2fa/0x780 mm/vmscan.c:5327
     shrink_many mm/vmscan.c:5388 [inline]
     lru_gen_shrink_node mm/vmscan.c:5466 [inline]
     shrink_node+0x57f4/0x60a0 mm/vmscan.c:6472
     kswapd_shrink_node mm/vmscan.c:7265 [inline]
     balance_pgdat mm/vmscan.c:7436 [inline]
     kswapd+0x1496/0x2eb0 mm/vmscan.c:7712
     kthread+0x38c/0x480 kernel/kthread.c:436
     ret_from_fork+0x509/0xb70 arch/x86/kernel/process.c:158
     ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
     </TASK>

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
Changes in v2:
- Remove the mount/CAP_SYS_ADMIN note from the changelog.
- Include the stack trace in the changelog.
- v1: https://lore.kernel.org/lkml/20261206122013.496614-1-r772577952@gmail.com/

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

