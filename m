Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559524;
	b=dh2kq9gVHVzAqlwdxgPWlAYRjnijhZK7jZeiGbdmOPEUwa3FLooJOm54U+ANjuG7z4VW
	 IOGacOWv73SXs3oNUDB8+IEJtxBP8OyALj/BZ6TVlgchjxaPKuDwfNfaINDx31USy2yeu
	 hoHPB8BGLS/w7EqhOgpqqzsiHl5YszMfjMgU6emuAGCR4GxrrEG9yvC0Dwy83XCMdLKaq
	 ELYbXIAOoY7PmyMzaT27bPoBsvLUoKGX6JAkocsLbtz6nH0eBl+jAUlWdWqBBuZJusHn7
	 8xzkvPuD+lceiOGW/lDs0uj0QsLdADgJHiFDyWwC4TaqU8Z6s4//XzRJPCoVjcE4iaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=o2wxbvdtzq2FKd3KdY6MfR+iW4cAc1aSBhaDkvdj5qE=;
	b=xh1lEx26NMIf3gaAUBn3YxYtBzOWmLxmbXmQ9Qu4EsJGbkSrpKZbOyugOOP3KHdufkjZ
	 sphQ/eTnf3jzfOlGpRxkSuNq9xaFjrrr1g9u8uDVOgawSCb/ATXtX/aCwGHqokwf/XyuJ
	 CMcDi7/Hi9szOI7xJV0siULW0Yld0EnA5SCNl1H+3kBowLy1vhgZFcejXneqfmLGQp1Xf
	 0zS6ebi2YyMtMqs0CySTEgbvWb9W1SJrwiEGMnYXoFIkQCr10sq/9tnuqGNekyldnLIDQ
	 RP3dl+YWFNcOJQyXJ9mfjXktSZycRS894dQvS391LlruJEeJMiSztkzraeOBaB8HhUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+AfVmpN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A243606A333
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 12:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A243606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+AfVmpN
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c54f99933e8so122654566b.0
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 04:18:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559523; cv=none;
        d=google.com; s=arc-20260327;
        b=TDEPYw7nqdJt3lDQ7KVMgX/d4LhlTNQ0LdgsR5RHZBQUGTeA8GHVzpS+4kl8/M/RQr
         xP4VFK59bjoqlV7BxvwTtI3UrkIi/5+wK/VKuttZ9x5FR3teV0L5aMVS1o2rJOMt92bT
         48rlIJPe3Is4lZ4nByRbqVectvAQa67zugxGwzFPffZSWKznvdYoaOosPdz2zQbrXO+d
         K4KKMdB5Y9bJo1DbVwI8qTBbFWIJT5lNQfMqC55s+7jmg2DRNMIwjF04hK/KJeV7vn6G
         n1W0ZvkKwEJEv2JlP64ucinbfOY5yCpqx+5JiPvYMWcAfl2Oy1gTDqU0QCY4+iErys+7
         3+aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=o2wxbvdtzq2FKd3KdY6MfR+iW4cAc1aSBhaDkvdj5qE=;
        fh=LNKepEH+wHgJ1m5fa6jIJCd/vU+YxDJ2dHtWynqbHxk=;
        b=Xr8M4P29/0vfnNjyx4bOUSsy4x5cvRxOSM2dad3IdwsuknHP7Tt4U8d0zHTSfxUFsB
         Z56JlOy4EmkrQhA1mT/MOF7GbmpK45FbOrtiDLCpvMVHJd26OpfeJ6Ixn/PLvD99+EF9
         fW4ngLV+2xuDR80o7/M9AAeqAWEmCkpfEPx4tTXeHg6e9UhYIFf9bl1WmlpAMsscMcfM
         y0LkX8f6PvfGHdFxsDeCs0dqJjeuEZkw435pkzpRKTsIoWm8ltz0/ZZ4zvyI1SxP4Z18
         9xn/Z0Y82gbL3JYChdfl+OHeCHM3QgZ9TsZjKTKyDNGO8XymvDtq25j08p3tabKofJVw
         okHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559522; x=1797164322; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o2wxbvdtzq2FKd3KdY6MfR+iW4cAc1aSBhaDkvdj5qE=;
        b=v+AfVmpN1GBicUNflhpiZS0AqWG+P3mgudrGnzM0vZWnNOl5Gw/sHCUo1VXIMeJn47
         4FEx8uVbY239lEuwpj8ipw2fiIOYPaAqRg2gjJ+oN/7m8UX9cFiMcsKiyEsWa5BlXulA
         wVLqoeLG5iYo+lRa1GCi9JxVwtIGRouShA+AlXlZnT3rMPYDrs0Jf5FpLCMP5TmcpY9X
         jhWxjKzV5+HAxgeMmYRwZ8AYXn++vnUFa5YHOB2H/OJPEp20OOaKWvRGvSXu+hUKN5cB
         Fy7Pnlwpd/1nMuBhFuZyGk9HcL5ysrCgnD85WQ277j91pv66LrvSf3hhQ38wHI9Gks/a
         IRQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559523; x=1797164323;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o2wxbvdtzq2FKd3KdY6MfR+iW4cAc1aSBhaDkvdj5qE=;
        b=ThcvMjc/rUO0uCrf7tDXOZn5LR6ISQb10UCQ5FkWrpPKbuNVMvL8R3vRkf3nV9EgOu
         qp6MNle2dGxT1LPTWwk/qSV+FwAuMvbB1tBo6KBDXWxjeWhaAnfejSCa4Fut2KMtUmPl
         RQf/VbNF810cuWAjGKib/lVVVFv0+koO2Kw54g40Okl1EGDkosFF0ig07kKGVfY0rOym
         ueVXYrGzYYoPAnO04DNGBuEDEi/NA8Zdk2AR0+6ol6UHbPxCfcNXIO3Byz2/9LHXqxn5
         fAyUE3pYXnZ6PLsNIfyXtXjsJFptcci977aWA7m8C3q8+FkNJyVBKKxVYZQbwtgztqEd
         spNA==
X-Forwarded-Encrypted: i=1; AL+hErHFzFMpW+p0BFtcYbu2wNG2XMfedLPsGQSOvoWfN3nm26c403BryDeqahaasFg/hpQyH/M6kwnz/e4LIA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+FavB0vt7RNxr4lfkIIxGB8ql18pRsQ8o8IMAHr2RNztzdWioj
	BoAoKrlh3KmeAua2kC9go1priQ6EbbllMiwMLn/3mMeaPJIws3Rsn88i1t7REyeufwpxnd2oDeB
	xleHDtoTJAna+Np8AaMJ2li95NreLznI=
X-Gm-Gg: AZFdTZd1E9h2RHUU3MEiUslLcWVf8fINdkG3CrSLEhhwKZe1flIN1MnpxNE5AhKFtjy
	zzROBUMxD5BDm2lTijGVaBF1+slsJ+g4+JqHQRggT9dDZ4x6Y2ffA/tmZOMwSeUlfzMW0mRD481
	EDvFNCE7W9DQoVhRn4SZvFVhTUed5x3iQt2e7XozsZIxLJLaZbVZVTlTZCewb8cS5wmJF7mBDpy
	ZETsrfQp/4Vf32//Hwtm+AtnqscF9lJuzo8V4kZjCb53+HdXdeEGyQHOcuku8JEi/PHDC7CLLQn
	TNxwmxHALVfkfZOuUvb5OaTzASRb1TWhnOIMLBZxgjNCeLoYNc/anDINuBp3ZdTPTFsJo19L8aJ
	pH0ALV6mxTOv8isnoGMkKKCLsaqqrd0GSh+/l4g==
X-Received: by 2002:a17:907:d24:b0:c52:7560:ba91 with SMTP id
 a640c23a62f3a-c527560beddmr403755366b.44.1796559522367; Sun, 06 Dec 2026
 04:18:42 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sun, 6 Dec 2026 20:18:05 +0800
X-Gm-Features: Aa3M54qXPC8DYAAjg2CQb6XUw3Qwcsc7TtsIlwupZwZEhV0DNfEquJUkV5Qlwas
Message-ID: <CANypQFaT-R48PR04tTZRETT+QHN2T4rUD2vfg2Si5gb4_W2eCg@mail.gmail.com>
Subject: [Linux Kernel Bug] WARNING in alloc_eb_folio_array
To: David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a warning issue in the Btrfs subsystem,
reproducible on the latest version of Linux (v7.4-rc5, commit
fe6ff8d5d675) and btrfs/linux for-next branch (commit dd710377456a).

It is triggered by mounting a crafted Btrfs image containing directory
entries whose inodes have link count zero (requiring CAP_SYS_ADMIN to
mount), caching those dentries via lookup, and driving memory pressure
so kswapd shrinks the dentry cache.  Below is the kernel report:

current->flags & PF_MEMALLOC
WARNING: mm/page_alloc.c:4837 at __alloc_pages_slowpath+0x129f/0x12c0
mm/page_alloc.c:4837, CPU#1: kswapd0/94
Modules linked in:
CPU: 1 UID: 0 PID: 94 Comm: kswapd0 Not tainted 7.4.0-rc5 #62 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix,
1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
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

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The warning triggers in __alloc_pages_slowpath() because Btrfs allocates
folios for a B-tree metadata buffer with __GFP_NOFAIL while kswapd is
performing memory reclaim (PF_MEMALLOC set), and low free memory forces
that allocation into the page-allocator slow path.

During memory reclaim, kswapd (or a direct-reclaim task) runs with
PF_MEMALLOC set and shrinks cached dentries via shrink_dentry_list(),
dropping their inodes and entering btrfs_evict_inode().  When an evicted
inode has link count zero, btrfs_evict_inode() truncates its B-tree
items via btrfs_truncate_inode_items().

Truncating items modifies the B-tree through copy-on-write, which
creates a new metadata buffer in btrfs_init_new_buffer() and
alloc_extent_buffer().  Since commit d1b5c5671d01 ("btrfs: Prevent from
early transaction abort"), extent buffer allocation and page-cache
insertion have passed __GFP_NOFAIL without checking PF_MEMALLOC.

Because btrfs_init_new_buffer() leaves supports_nowait false,
alloc_extent_buffer() calls btrfs_init_eb_prealloc() with nowait false,
which sets __GFP_NOFAIL when calling alloc_eb_folio_array().
attach_eb_folio_to_filemap() likewise passes __GFP_NOFAIL to
filemap_add_folio().

A PF_MEMALLOC task cannot enter direct reclaim to free pages for itself,
so a __GFP_NOFAIL request under PF_MEMALLOC can loop indefinitely in
__alloc_pages_slowpath() once emergency reserves are exhausted,
triggering the page-allocator warning.

To fix this issue, we can omit __GFP_NOFAIL in btrfs_init_eb_prealloc()
and attach_eb_folio_to_filemap() when PF_MEMALLOC is set, and return
errors other than -EEXIST from filemap_add_folio() so reclaim-context
eviction fails cleanly instead of issuing __GFP_NOFAIL allocations:

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index b2739838c646..12918ecd331f 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -3646,6 +3646,7 @@ static int attach_eb_folio_to_filemap(struct
extent_buffer *eb, int i,
  struct address_space *mapping = fs_info->btree_inode->i_mapping;
  const pgoff_t index = eb->start >> PAGE_SHIFT;
  struct folio *existing_folio;
+ gfp_t gfp = GFP_NOFS;
  int ret;

  ASSERT(found_eb_ret);
@@ -3653,12 +3654,16 @@ static int attach_eb_folio_to_filemap(struct
extent_buffer *eb, int i,
  /* Caller should ensure the folio exists. */
  ASSERT(eb->folios[i]);

+ if (!(current->flags & PF_MEMALLOC))
+ gfp |= __GFP_NOFAIL;
+
 retry:
  existing_folio = NULL;
- ret = filemap_add_folio(mapping, eb->folios[i], index + i,
- GFP_NOFS | __GFP_NOFAIL);
+ ret = filemap_add_folio(mapping, eb->folios[i], index + i, gfp);
  if (!ret)
  goto finish;
+ if (ret != -EEXIST)
+ return ret;

  /* ret == -EEXIST: a folio already lives at this index. */
  existing_folio = filemap_lock_folio(mapping, index + i);
@@ -3751,9 +3756,12 @@ static int attach_eb_folio_to_filemap(struct
extent_buffer *eb, int i,
 int btrfs_init_eb_prealloc(struct btrfs_fs_info *fs_info,
    struct btrfs_eb_prealloc *pa, bool nowait)
 {
- gfp_t gfp = nowait ? GFP_NOWAIT : GFP_NOFS | __GFP_NOFAIL;
+ gfp_t gfp = nowait ? GFP_NOWAIT : GFP_NOFS;
  int ret;

+ if (!nowait && !(current->flags & PF_MEMALLOC))
+ gfp |= __GFP_NOFAIL;
+
  ASSERT(!pa->eb, "unexpected non-null eb: %p", pa->eb);
  ASSERT(!pa->bfs, "unexpected non-null bfs: %p", pa->bfs);
  pa->needs_prealloc = false;

The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1eHY4rw7P-2EZz0WdlDfZterVglLdY2bU?usp=sharing

Best regards,
Jiaming Zhang
