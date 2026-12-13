Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150435;
	b=CV7CaXXqpjW9S38tGVcHOgiw2HdTE1snjZxsQqOrMoY61DfvvQmw/NNKHVmwtkzlAbIu
	 PvPSH99rNRwIEV6XnunWOdCifD9TMgRAp8uuLUnZK8Hap8L1PSIDFz36o6V4Gno8wcWj7
	 zH9KkpkffqdbHmwfLmsYTsvGRxP8eG7RPSucfBMJ4DrBnuDK2o0Krvcb1SNOpzSshPhsm
	 +dRCI2AAfi9Q2+XvW3/+PEMpE7L2gR8Si9nhM+8I80QYny9EDXguLYzIKnlU3HMhZz/m8
	 R3OcDvfLluebucFhNT7fdKCUTzZvQHXoWf6zSU6UnAXZH6kaU5DrYXOGTgPKdx6CWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KJHvKQ/YCsGA2MwFpkem2pUXtLD6eNyWYSCZE4bl7KM=;
	b=YW1+5ui3jW0sBVYGF2593aUnnOZHiX/yQ7GUvhAnb+eQdW7IZx7BN19H9C3UymXfHLM3
	 6tIsAP/Ztw3XiJkbqTNHpYoKfaM/o0VFq6AgVMEzUxQx8Zm+p0qE/d0Eb97ldrIqpt3ly
	 wvlmkcw4unc/hkyuUnsUek134p4o9pZvaGk05UvjsijC+G4V3F0nBlrxTikBPLAhL6OVT
	 m5dcIZgfdWMCPMII/M3rEWwnJIB+MBaKFfZZf/Pl9XW5yWAQYDcWLTpvrygqem+8AiVUQ
	 fLPc783zevi/UroJ65kH/1Plx2ssyRmgMMclWyJXdTLe9cAghkv6C4AwIdgeCpzGwJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dP/0PszF";
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79371606A31D
	for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 08:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79371606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dP/0PszF
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso762393a91.1
        for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 00:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797150434; x=1797755234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJHvKQ/YCsGA2MwFpkem2pUXtLD6eNyWYSCZE4bl7KM=;
        b=dP/0PszF4O4mrGtKBlo+gBWJR9MlSYUwfwOZDW3w35GSEAxH2VGZ6wMf5jVfEWgHC9
         b6KoUx7VoxMxaDCf5TayHdJI13FXBmwgHs9O9gR+LudV/YjynCrVhcDfHKChmka149dD
         DifTnxYD2PTFK6sZoezHdudbI1disQxAwRTjaVTjX1z4AJ0PbqPtV6W/ghyr7k7AOPVE
         sbEikYtg3zJ/NFfyCBWrksBXPwNRBICxHCzigZoNPB4CAZVHpVPQZ2ROdBLYbEZliswH
         iT6eVILwL6mQpHeOjz/u8P+Pprq55tAxsC4zV3N93qe40yuIy3y6pltze7boi2tQea4p
         QtEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797150434; x=1797755234;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJHvKQ/YCsGA2MwFpkem2pUXtLD6eNyWYSCZE4bl7KM=;
        b=cKihIyWuBtZSgqvYb3FQeQX8XFoDe4ihnHNcO3I4QJS7bHLclBX5QouAWPH6GNF0QA
         Gutz1If2di8tpIcCsEaRGevjs3vgcz+g8J/Pd+daMLAvjaSrH16fp/g9ldCP89eLhbPz
         NL1GO3erdI+B/a5x18LrQanuk+wJTZNxCndny48t3EoYJhQ+/CPE2Dfv10t9vi547Obx
         EKpC5sfEWtjlfDlbRZQ1t6p/qTRbBG18Zsg4XIQ5igMJj6mOzAasgZTIzgoRDxlHbTZb
         yCl/9KGxN+BNp8TENxybK7XkpCIHGz5rJEyc4vfI2eGz5Vo1A45SgZGlRmkPKGbNMFPk
         4Nlg==
X-Gm-Message-State: AB4q+uHnFw75LZR14dsRbijiJc96F6MDCrqdFgXWljVOeZ/GO4gPzC+g
	NeGrnY2bXsZOaPeMla8r6pQO+ejbYYmjaDM5+MgP4YgVBpXSrVVOpM8AwuR+F8WMqreO4nlS
X-Gm-Gg: AZFdTZeJmI8lrXz5oMXD71DGb1S4OaudfYO2yN+tgrFpM3EU99bMnGc+mMzor787/JB
	NwXvTpvGqT/hfvKc2B1nrw+nzgulRnFTcLU8cqPtkqVsR4WdErSL6riCgNbhZGeWsc0K0DB1ZrR
	5dJLokmEIQFUm0LSxzRsQ3RjT3ki4qmfuO2Pd364TmSCiyJkAqKkWAzjTVVgUmbBkp9v6HE44X7
	sjRaSsqH8xm0Pq6GBX6U63kkPCvUym7eUAGgGHy19DiKpcNKgROyOoPTUC1c8XkzaswlEgWZkh6
	RCmB+RSOClz73yA0iXXMQ0QWxV0oGmA1B4/HSsxOfxmSlagzfc3IH9fw49k7btwwfWYgKODj2sF
	wg7h3RrAGgxNGai+32UMRMh9TF1rdlc7YClCIVobGyqiZqBdYA7q5QvReditCZD6FWS7aquwFtQ
	tUDvcpNbfGGMrritVTovbz8JX6VN8sOGdIYC6VxZb39NBKod2PeJzSMIa5n8YkggxE8X0MQOuAS
	LxAAOyVtmQukU2qywrzZLHlXTrHsIPTjMC5R1p5EDJHqAsRUWYt9HcqPDt9epIIp5ORPkT+QwFh
	sCNqPgh95otia3UatJUTUt7TQvIShLL2p+NukYz/ukscvlT1r6xBIkRZtGG1wQfRR3uDOJYSPfy
	l9ZxFHwMoWCqOO4W7bVxId5vKilPB42dE3rSAsXondNEHVvDiNcaCzcM8WLKtJmOyW+vwu68+hn
	IQFO34+Yo=
X-Received: by 2002:a05:6a00:8009:b0:8e0:d480:816 with SMTP id d2e1a72fcca58-8e983f2efbamr2612581b3a.37.1797150433160;
        Sun, 13 Dec 2026 00:27:13 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e53dsm1206389b3a.28.2026.12.13.00.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:27:12 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] btrfs: inode block reserve leak in nocow_one_range() when ordered extent allocation fails
Date: Sun, 13 Dec 2026 16:27:08 +0800
Message-Id: <20261213082708.3761726-1-cucdylandeng@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi David, Chris, Qu, Filipe, and linux-btrfs developers,

Our customized syzkaller-based fuzzer hit WARNINGs in btrfs_destroy_inode()
(non-zero inode->block_rsv.reserved and inode->block_rsv.size) followed by
WARNING in check_removing_space_info() (space_info->bytes_may_use > 0)
during unmount on kdave/btrfs-devel for-next (7.4.0-rc6-gd175eb4783a2),
even though that tree already includes commit ccd58750bc96 ("btrfs: fix
error path in nocow_one_range() that leads to inode block reserve leak").

We reproduced all three warnings deterministically with a standalone C
reproducer on both kdave/btrfs-devel for-next (d175eb4783a2, with
ccd58750bc96 merged) and unmodified torvalds/linux mainline 7.4.0-rc6
(07aa4b02beee, Not tainted before the first warning).

1. Affected Versions
====================
- Reproduced deterministically on:
  - kdave/btrfs-devel for-next 7.4.0-rc6-gd175eb4783a2
    (commit d175eb4783a29f9582e17f1a3031f1ac1dd3ccd7, including
    ccd58750bc96)
  - torvalds/linux mainline 7.4.0-rc6-g07aa4b02beee
    (commit 07aa4b02beee4a457f4d96b3a26d1a51faa2538f)
- Related commits:
  - Introduced by 13141df705b7 ("btrfs: make nocow_one_range() to do
    cleanup on error").
  - Partially addressed by ccd58750bc96 ("btrfs: fix error path in
    nocow_one_range() that leads to inode block reserve leak"), which
    fixes the race when btrfs_alloc_ordered_extent() succeeded and
    btrfs_reloc_clone_csums() failed, while leaving the
    IS_ERR_OR_NULL(ordered) failure paths leaking.

2. Root Cause Analysis
======================
In kdave/btrfs-devel for-next (fs/btrfs/inode.c:1910-1987 on
d175eb4783a2; lines 1883-1946 on mainline 07aa4b02beee),
nocow_one_range() reads:

    static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio,
                               struct extent_state **cached,
                               struct can_nocow_file_extent_args *nocow_args,
                               u64 file_pos, bool is_prealloc)
    {
        struct btrfs_ordered_extent *ordered = NULL;
        const u64 len = nocow_args->file_extent.num_bytes;
        const u64 end = file_pos + len - 1;
        int ret = 0;

        btrfs_lock_extent(&inode->io_tree, file_pos, end, cached);

        if (is_prealloc) {
            struct extent_map *em;

            em = btrfs_create_io_em(inode, file_pos, &nocow_args->file_extent,
                                    BTRFS_ORDERED_PREALLOC);
            if (IS_ERR(em)) {
                ret = PTR_ERR(em);
                goto error;
            }
            btrfs_free_extent_map(em);
        }

        ordered = btrfs_alloc_ordered_extent(inode, file_pos, &nocow_args->file_extent,
                                             is_prealloc
                                             ? (1U << BTRFS_ORDERED_PREALLOC)
                                             : (1U << BTRFS_ORDERED_NOCOW));
        if (IS_ERR(ordered)) {
            if (is_prealloc)
                btrfs_drop_extent_map_range(inode, file_pos, end, false);
            ret = PTR_ERR(ordered);
            goto error;
        }

        if (btrfs_is_data_reloc_root(inode->root)) {
            ret = btrfs_reloc_clone_csums(ordered);
            if (ret < 0)
                goto error;
        }

        btrfs_put_ordered_extent(ordered);
        extent_clear_unlock_delalloc(inode, file_pos, end, locked_folio, cached,
                                     EXTENT_LOCKED | EXTENT_DELALLOC |
                                     EXTENT_CLEAR_DATA_RESV, 0);
        return ret;

    error:
        extent_clear_unlock_delalloc(inode, file_pos, end, locked_folio, cached,
                                     EXTENT_LOCKED | EXTENT_DELALLOC |
                                     EXTENT_CLEAR_DATA_RESV,
                                     PAGE_UNLOCK | PAGE_START_WRITEBACK |
                                     PAGE_END_WRITEBACK);
        if (!IS_ERR_OR_NULL(ordered)) {
            btrfs_finish_ordered_extent(ordered, file_pos, len, false);
            btrfs_put_ordered_extent(ordered);
        }

        btrfs_err(inode->root->fs_info, ...);
        return ret;
    }

Here is the accounting mismatch on the error paths:

1. Before nocow_one_range() runs, EXTENT_DELALLOC holds an
   inode->outstanding_extents count and the corresponding metadata
   reservation in inode->block_rsv (size, reserved) and METADATA
   space_info->bytes_may_use (393216 bytes / 0x60000 for one 4 KiB
   extent).

2. Normally, btrfs_alloc_ordered_extent() -> alloc_ordered_extent()
   (fs/btrfs/ordered-data.c:189, 226-228) calls
   btrfs_mod_outstanding_extents(inode, 1), transferring metadata-release
   responsibility to the ordered extent (released on finish via
   btrfs_remove_ordered_extent() -> btrfs_delalloc_release_metadata()).
   That is why commit ccd58750bc96 intentionally omits EXTENT_CLEAR_META_RESV
   before calling btrfs_finish_ordered_extent() when ordered succeeded
   and btrfs_reloc_clone_csums() failed.

3. However, when btrfs_create_io_em() fails (ordered == NULL) or
   btrfs_alloc_ordered_extent() fails (IS_ERR(ordered), e.g.,
   kmem_cache_zalloc(btrfs_ordered_extent_cache, GFP_NOFS) returning NULL
   -> -ENOMEM at fs/btrfs/ordered-data.c:189):
   - alloc_ordered_extent() never reaches
     btrfs_mod_outstanding_extents(inode, 1).
   - At nocow_one_range()'s error: label, if (!IS_ERR_OR_NULL(ordered)) is
     false, so btrfs_finish_ordered_extent() and
     btrfs_delalloc_release_metadata() never run.
   - Yet extent_clear_unlock_delalloc() is called with only
     EXTENT_LOCKED | EXTENT_DELALLOC | EXTENT_CLEAR_DATA_RESV --
     omitting EXTENT_CLEAR_META_RESV (and EXTENT_DELALLOC_NEW |
     EXTENT_DEFRAG). Inside btrfs_clear_delalloc_extent()
     (fs/btrfs/inode.c:2707-2716 on for-next; :2655-2664 on mainline),
     EXTENT_DELALLOC is cleared and inode->outstanding_extents is
     decremented to 0, while btrfs_delalloc_release_metadata(inode, len,
     true) is skipped.
   - Back in run_delalloc_nocow() (fs/btrfs/inode.c:2191-2194,
     2241-2253 on for-next), nocow_end causes the error handler to skip
     [cur_offset, nocow_end] because nocow_one_range() already cleaned
     its range.
   - In addition, when btrfs_create_io_em() fails on prealloc (before
     btrfs_alloc_ordered_extent() runs), btrfs_qgroup_free_data() is not
     called on the error path either.

4. As a result, 0x60000 (393216) bytes remain permanently leaked in
   inode->block_rsv.size, inode->block_rsv.reserved, and
   space_info->bytes_may_use until unmount triggers WARN_ON() in
   btrfs_destroy_inode() (twice) and check_removing_space_info().

3. Decoded Kernel Logs
======================
Part A -- Unmodified torvalds/linux mainline 7.4.0-rc6-g07aa4b02beee
(PREEMPT(full), CONFIG_BTRFS_DEBUG=y, CONFIG_FAILSLAB=y), fail_nth=7:

[   17.994194] FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
[   17.994201] CPU: 0 UID: 0 PID: 331 Comm: repro_case17 Not tainted 7.4.0-rc6-g07aa4b02beee #6 PREEMPT(full)
[   17.994205] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   17.994208] Call Trace:
[   17.994209]  <TASK>
[   17.994211]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
[   17.994216]  should_fail_ex (lib/fault-inject.c:80 lib/fault-inject.c:181)
[   17.994221]  should_failslab (mm/failslab.c:46)
[   17.994230]  kmem_cache_alloc_noprof (mm/slub.c:4675 mm/slub.c:5011 mm/slub.c:5047)
[   17.994235]  ? alloc_ordered_extent (fs/btrfs/ordered-data.c:189 (discriminator 2))
[   17.994242]  alloc_ordered_extent (fs/btrfs/ordered-data.c:189 (discriminator 2))
...
[   17.994299]  btrfs_alloc_ordered_extent (fs/btrfs/ordered-data.c:321)
...
[   17.994310]  run_delalloc_nocow (fs/btrfs/inode.c:1907 fs/btrfs/inode.c:2146)
...
[   17.994336]  btrfs_run_delalloc_range (fs/btrfs/inode.c:2422)
...
[   17.994372]  writepage_delalloc (fs/btrfs/extent_io.c:1685)
...
[   17.994381]  btrfs_writepages (fs/btrfs/extent_io.c:2965)
...
[   17.994381]  do_writepages (mm/page-writeback.c:2562)
...
[   17.994381]  filemap_writeback (mm/filemap.c:386)
...
[   17.994381]  sync_file_range (fs/sync.c:286)
[   17.994381]  __x64_sys_sync_file_range (fs/sync.c:356 fs/sync.c:362 fs/sync.c:359 fs/sync.c:359)
...
[   17.994650] BTRFS error (device loop0): nocow_one_range failed, root=5 inode=263 start=0 len=4096: -ENOMEM
[   17.994661] BTRFS error (device loop0): run_delalloc_nocow failed, root=5 inode=263 start=0 len=4096 cur_offset=0 oe_cleanup=0 oe_cleanup_len=0 untouched_start=4096 untouched_len=0: -ENOMEM
[   17.994669] BTRFS error (device loop0): failed to run delalloc range, root=5 ino=263 folio=0 submit_bitmap=0 start=0 len=4096: -ENOMEM
...
[   18.075023] ------------[ cut here ]------------
[   18.075031] WARNING: fs/btrfs/inode.c:8096 at btrfs_destroy_inode+0x575/0x6c0, CPU#0: repro_case17/331
[   19.122340] Modules linked in:
[   19.123556] CPU: 0 UID: 0 PID: 331 Comm: repro_case17 Not tainted 7.4.0-rc6-g07aa4b02beee #6 PREEMPT(full)
[   19.126815] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   19.129724] RIP: 0010:btrfs_destroy_inode (fs/btrfs/inode.c:8096 (discriminator 1))
...
[   19.205898] ------------[ cut here ]------------
[   19.205902] WARNING: fs/btrfs/inode.c:8097 at btrfs_destroy_inode+0x57e/0x6c0, CPU#1: repro_case17/331
...
[   19.303970] BTRFS info (device loop0): last unmount of filesystem 22222222-3333-4444-5555-666666666617
[   19.308812] ------------[ cut here ]------------
[   19.308818] WARNING: fs/btrfs/block-group.c:4329 at check_removing_space_info+0x1a4/0x2a0, CPU#0: repro_case17/331
...
[   19.388957] BTRFS info (device loop0 state I): space_info METADATA (sub-group id 0) has 32931840 free, is not full
[   19.388999] BTRFS info (device loop0 state I): space_info total=33554432, used=163840, pinned=0, reserved=0, may_use=393216, readonly=65536 zone_unusable=0

Part B -- Confirmation on kdave/btrfs-devel for-next (7.4.0-rc6-gd175eb4783a2,
with commit ccd58750bc96 already merged), fail_nth=7:

[   49.486001]  alloc_ordered_extent (fs/btrfs/ordered-data.c:189 (discriminator 21))
...
[   49.486021]  btrfs_alloc_ordered_extent (fs/btrfs/ordered-data.c:321)
[   49.486045]  run_delalloc_nocow (fs/btrfs/inode.c:1934 (discriminator 257) fs/btrfs/inode.c:2187 (discriminator 257))
...
[   49.486348] BTRFS error (device loop1): nocow_one_range failed, root=5 inode=263 start=0 len=4096: -ENOMEM
[   49.486360] BTRFS error (device loop1): run_delalloc_nocow failed, root=5 inode=263 start=0 len=4096 cur_offset=0 oe_cleanup=0 oe_cleanup_len=0 untouched_start=4096 untouched_len=0: -ENOMEM
[   49.486372] BTRFS error (device loop1): failed to run delalloc range, root=5 ino=263 folio=0 submit_bitmap=0 start=0 len=4096: -ENOMEM
...
[   49.551053] inode->block_rsv.reserved
[   49.551058] WARNING: fs/btrfs/inode.c:8158 at btrfs_destroy_inode+0x686/0x7d0, CPU#0: repro_case17/9340
...
[   50.890969] inode->block_rsv.size
[   50.890974] WARNING: fs/btrfs/inode.c:8159 at btrfs_destroy_inode+0x694/0x7d0, CPU#0: repro_case17/9340
...
[   51.028579] BTRFS info (device loop1): last unmount of filesystem 22222222-3333-4444-5555-666666666617
[   51.034287] space_info->bytes_pinned > 0 || space_info->bytes_may_use > 0
[   51.034290] WARNING: fs/btrfs/block-group.c:4331 at check_removing_space_info+0x110/0x2c0, CPU#1: repro_case17/9340
...
[   51.186924] BTRFS info (device loop1 state I): space_info total=33554432, used=163840, pinned=0, reserved=0, may_use=393216, readonly=65536 zone_unusable=0

4. Standalone C Reproducer
==========================
Requires CONFIG_FAULT_INJECTION=y, CONFIG_FAILSLAB=y,
CONFIG_FAULT_INJECTION_DEBUG_FS=y, and CONFIG_BTRFS_DEBUG=y.

Build and run on a clean 128 MiB btrfs image:

  gcc -O2 -Wall -Wextra -o repro_case17 repro_btrfs_nocow_block_rsv_leak.c
  truncate -s 128M img17.raw && mkfs.btrfs -q img17.raw
  DEV=$(losetup -f --show img17.raw)
  ./repro_case17 "$DEV" /mnt/test17
  # Prints:
  #   fail_nth=3 sync_file_range failed: Cannot allocate memory
  #   fail_nth=4 sync_file_range failed: Cannot allocate memory
  #   fail_nth=7 sync_file_range failed: Cannot allocate memory
  losetup -d "$DEV"

Source (repro_btrfs_nocow_block_rsv_leak.c):

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <unistd.h>

#ifndef SYNC_FILE_RANGE_WRITE
#define SYNC_FILE_RANGE_WRITE 2
#endif

#define NUM_FILES 40

static int write_str_file(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY | O_CLOEXEC);

	if (fd < 0)
		return -errno;
	ssize_t len = (ssize_t)strlen(val);
	ssize_t n = write(fd, val, (size_t)len);
	int saved = errno;

	close(fd);
	return (n == len) ? 0 : -(saved ? saved : EIO);
}

static int fail_nth_fd = -1;

static void set_fail_nth(int val)
{
	char buf[32];
	int n = snprintf(buf, sizeof(buf), "%d\n", val);

	if (fail_nth_fd < 0)
		return;
	/*
	 * Retry clearing to 0 if an unconsumed fail-nth trips fail_usercopy
	 * inside kstrtouint_from_user().
	 */
	for (int i = 0; i < 16; i++) {
		ssize_t w = write(fail_nth_fd, buf, (size_t)n);

		if (w == n)
			return;
		if (errno != EFAULT && errno != ENOMEM) {
			perror("write /proc/self/fail-nth");
			return;
		}
	}
}

static void setup_failslab_debugfs(void)
{
	if (mount("debugfs", "/sys/kernel/debug", "debugfs", 0, NULL) < 0 &&
	    errno != EBUSY)
		perror("mount debugfs");

	if (write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "N") < 0)
		perror("disable failslab ignore-gfp-wait");

	fail_nth_fd = open("/proc/self/fail-nth", O_WRONLY | O_CLOEXEC);
	if (fail_nth_fd < 0)
		perror("open /proc/self/fail-nth");
}

static void safe_umount(const char *mnt)
{
	for (int i = 0; i < 50; i++) {
		if (umount2(mnt, 0) == 0)
			return;
		if (errno != EBUSY) {
			perror("umount2");
			return;
		}
		usleep(20000);
	}
	umount2(mnt, MNT_DETACH);
}

int main(int argc, char **argv)
{
	if (argc != 3) {
		fprintf(stderr, "Usage: %s <dev> <mnt>\n", argv[0]);
		return 2;
	}

	const char *dev = argv[1];
	const char *mnt = argv[2];
	char path[512];
	char buf_a[4096];
	char buf_b[4096];

	memset(buf_a, 'A', sizeof(buf_a));
	memset(buf_b, 'B', sizeof(buf_b));

	setup_failslab_debugfs();
	mkdir(mnt, 0755);

	if (mount(dev, mnt, "btrfs", 0, "nodatacow") < 0) {
		perror("mount btrfs nodatacow");
		write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "Y");
		return 1;
	}

	/*
	 * Create files with committed 4 KiB extents on disk so later
	 * overwrites take the run_delalloc_nocow() -> nocow_one_range() path.
	 */
	for (int n = 1; n <= NUM_FILES; n++) {
		snprintf(path, sizeof(path), "%s/f_%d", mnt, n);
		int fd = open(path, O_CREAT | O_RDWR | O_TRUNC | O_CLOEXEC, 0644);

		if (fd < 0) {
			perror("open prep file");
			goto out_umount;
		}
		if (pwrite(fd, buf_a, sizeof(buf_a), 0) != sizeof(buf_a)) {
			perror("pwrite prep");
			close(fd);
			goto out_umount;
		}
		if (fsync(fd) < 0) {
			perror("fsync prep");
			close(fd);
			goto out_umount;
		}
		close(fd);
	}

	/*
	 * Overwrite each file (creating delalloc + inode->block_rsv metadata
	 * reservation), then inject a slab failure at increasing nth depths
	 * during writeback so btrfs_alloc_ordered_extent() fails in
	 * nocow_one_range() and leaks inode->block_rsv / bytes_may_use.
	 */
	for (int n = 1; n <= NUM_FILES; n++) {
		snprintf(path, sizeof(path), "%s/f_%d", mnt, n);
		int fd = open(path, O_RDWR | O_CLOEXEC);

		if (fd < 0) {
			perror("open overwrite file");
			continue;
		}
		if (pwrite(fd, buf_b, sizeof(buf_b), 0) != sizeof(buf_b)) {
			perror("pwrite overwrite");
			close(fd);
			continue;
		}

		set_fail_nth(n);
		int ret = sync_file_range(fd, 0, sizeof(buf_b),
					  SYNC_FILE_RANGE_WRITE);
		int saved = errno;

		set_fail_nth(0);
		if (ret < 0)
			printf("fail_nth=%d sync_file_range failed: %s\n",
			       n, strerror(saved));

		close(fd);
	}

out_umount:
	set_fail_nth(0);
	if (fail_nth_fd >= 0)
		close(fail_nth_fd);
	write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "Y");
	safe_umount(mnt);
	return 0;
}

5. Discussion on Fix Direction
==============================
At nocow_one_range()'s error: label (fs/btrfs/inode.c:1962-1986 on
for-next d175eb4783a2), ownership of the metadata reservation depends on
whether btrfs_alloc_ordered_extent() succeeded:

1. Preserve commit ccd58750bc96 when !IS_ERR_OR_NULL(ordered)
   (alloc_ordered_extent() already incremented inode->outstanding_extents
   and transferred metadata-release responsibility to the ordered
   extent): keep clear_bits as EXTENT_LOCKED | EXTENT_DELALLOC |
   EXTENT_CLEAR_DATA_RESV before calling btrfs_finish_ordered_extent() and
   btrfs_put_ordered_extent().

2. When IS_ERR_OR_NULL(ordered) (either btrfs_create_io_em() or
   btrfs_alloc_ordered_extent() failed, so no ordered extent owns the
   reservation), pass EXTENT_LOCKED | EXTENT_DELALLOC |
   EXTENT_DELALLOC_NEW | EXTENT_DEFRAG | EXTENT_DO_ACCOUNTING to
   extent_clear_unlock_delalloc() (note that EXTENT_DO_ACCOUNTING in
   fs/btrfs/extent-io-tree.h:70-71 expands to EXTENT_CLEAR_META_RESV |
   EXTENT_CLEAR_DATA_RESV), and call btrfs_qgroup_free_data(inode, NULL,
   file_pos, len, NULL); -- matching cow_one_range()'s free_reserved: path
   (inode.c:1307-1313) and run_delalloc_nocow()'s untouched cleanup
   (inode.c:2307-2314). (btrfs_qgroup_free_data() is a no-op if
   alloc_ordered_extent() already cleared EXTENT_QGROUP_RESERVED, while
   avoiding a qgroup leak if btrfs_create_io_em() failed earlier.)

We would be happy to test a patch or prepare one based on your preferred
approach.

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
