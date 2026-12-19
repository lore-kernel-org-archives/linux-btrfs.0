Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660862;
	b=Qxc0Sr6SlrWbyJOkOfo4usbenCg4fSEVhM63n8OQhKavxxHG5VuOkeEu0UTS8ZftxQxa
	 U66S35CwFjNQYa3lsSFngwDscctsY4yuJwZUHJk9Tt+kpW1xsXH2U876riafGHF4Z8naT
	 YYGMH6/bL9yQe3vFttvlqJgZgk//5gGuu4a4cB0K9+Kxsm6dTKlTJVt1C1plgY2faFA2m
	 MG31o4etHysnAHvmpjSa1+1Pp76r/vOydUo4Kh4Jj2/vDFUJ/7uf3UPpA5fWG5ivFMg/M
	 BbQ195uWupT7pRA8/FaQCYXRUq3Cbf+PT+kzAZIv0lFucx7XZKjjbYzH08V2eJjHVaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Qxe43DEl5hGYFcoa03NMwZCXwV+xfa03CvJQoyoYRro=;
	b=IKXXu5Qr39QOMDxU1H1DRF4ez/AckqYL3eTksE877yRvF+wUOYTxV96cohOC0r86C2uW
	 FZ9glcwUqip0XHMLON8c5aNMtywcehE8Zbq8tQLLNFseBbEuI1Y5UckNViRxDDz/d8eHT
	 +DhGYvXsJmaI7sPKW7TNQy9VoYzfEZEfYy/1EgOhO0g98DMgWFyAvUuDhwev9Ppiat301
	 Hpyevd8VTQcqe8nOExqCCrqzvVxySAsQ2OhJtKofZSZEuXXwlaECXcm3CPDuE2MaDstFk
	 s2mMAfuFVjoCjnqI/Awby4CWHzfwuXrlEJ+tyJ67LwtibdTSA5YDWW6ynp3X8mbq37g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kb1kTelr;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7ED606A32D
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 06:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kb1kTelr
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b997ce4123so737330a91.1
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 22:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797660862; x=1798265662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qxe43DEl5hGYFcoa03NMwZCXwV+xfa03CvJQoyoYRro=;
        b=Kb1kTelrUElLlUc7ZWQae1IFtdGxvczNdqIqsm4AeVMsjU+Bu3Ibgx6mbD0S8xWuZy
         Jy02P9HXMzhpwyVuypcG4qhgS39XZzA1KnSabiGuaAwIiLxd0qlAtjRZvwg41ogJGnt4
         zNdHCmdxZQNcWpKeQgzYNgLIKyH3kT/bJUyZjUc67lclEb1h6MUXUTzBTESqoFxRNC5B
         nP/uO29GZfuEM4A9kvicJ/VAbqwWwfPTaUwnPoj/Pkzvrv4iRe5M+kIZODn4CupP9RVv
         eWLsOBoqQZpLIguUKpeIrNhdRRI4bvG0fpi11hBWrrZGo462N+kWgT6Jn5CTI9/o8Hf9
         jqTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660862; x=1798265662;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qxe43DEl5hGYFcoa03NMwZCXwV+xfa03CvJQoyoYRro=;
        b=uEh1NrvggbBGDxnPyiGFAa+mZGr1bfdUPiCP5xfcuFMFZuZgMmcwmJwI/gUZZLd1Wo
         AFkzPquEQVSaUvRm2sqZiBj3N2wR0usXjniYCDc+sP3w7a49WW3HI9Y1M2/XQPPalmzC
         oI7O+PhP0RO0SxzZ2LBq10+qd1i5Tuz0Do30AZstKsx9kgtEF3847FPCsx5/Mps4hn/t
         7mCynKAAauAX9tyierqM11T2gjEOB55Igf/DzKnFb+uNT5/rSzqENEa1E7O8QPn0iV2O
         BHX6NxaGrwVORXeZ3PLGuVI6HALAfk+nnPgTXucO+iWSHfqOG/liY+X5oGAG06ppQdFM
         MniQ==
X-Gm-Message-State: AB4q+uHgV66CKPmjI/NWcy4IN5PbpVGjaoUqj3XnkYOA72lJPWnjA3FQ
	Z6fcn/K8fKbz4xvTSngLu+m963Z+nnfIBcN+QUm+51U4LDQbIrQn2lgT+nrcx1oxl4A=
X-Gm-Gg: AZFdTZeZdsdaq6gMCfTreqeGTcDTsUUi9jImnQKgQXE1l3/JSziTT9kEssTKXMEG1dK
	xJX5dB8UQXj1DTn5cQaszTh6DtsjPnr2rXLJXnShBJTs0kG/0pqZWnX3gzveSOGaM3Qp+9IKgFe
	6gKLfDv80q9jRz6uxu8srXlEzubaNGhRl4Ur3mrMVOvUG7NeSjeMRCXrTpNqS2zScwzRVYWXPA6
	pE6Q7rTfeSmyS8YFMHmIcvwh9QyIeuFpxRxVxlUCxGZfUFvWxbkLcKUPhuJcXopNX678blwH4hQ
	NbFVj0JdgPhhmcyg9K9tVDyrxUfyDJM0ppjxmVrURj8JkEtVbcGSzLyY+1+CizHmxGxWdHY5dEc
	BQZXwme6f08jUCDxxnmNV+5cxmq6HKZSqOZRymyTl1Adp+ozQyi5Mf73f3bME7KLvedIfPOd6cv
	inTLNrVIcZuSMHLw9GxteiuVvoruV8PgukaCRRw+a5zMOQbB1QITtVDsNUWsUyxov7vDf9laZ5l
	RyDyViY5IIXtqxJTg2CePEpIvn/1Jy15PSu9NudInr8C4yy7IAnKspjoh+efw20qDqDfx0We2jU
	EckSnflNkEhcQGjjnNBev9J7+a/wDw0R8LZxqEIZv6ZQ2atVrrZDcYg0wP9xMn320MU+ovth40D
	Fn+MgGtZWqWVgOvI9fVW4gvV5hAZ2GlkS+uiFg8U/dV+6btUWBOguVrdmIutYdlextJAhVltn2X
	QhpyZAXTKlO8DyoYB3sUSgEnp+N2tC
X-Received: by 2002:a17:90b:2e0f:b0:3b9:4b17:bee1 with SMTP id 98e67ed59e1d1-3b9b421cf1bmr674864a91.25.1797660861506;
        Fri, 18 Dec 2026 22:14:21 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm1365829a91.16.2026.12.18.22.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:14:21 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] btrfs: KASAN slab-use-after-free read of info->trim_state in btrfs_remove_free_space()
Date: Sat, 19 Dec 2026 14:14:16 +0800
Message-Id: <20261219061416.3847724-1-cucdylandeng@gmail.com>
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

Hi Filipe, David, Chris, Qu, and linux-btrfs developers,

We found a reproducible slab-use-after-free read in
btrfs_remove_free_space() (fs/btrfs/free-space-cache.c:1615-1641 on
mainline 7.4.0-rc6-g07aa4b02beee, also present in btrfs-devel/for-next).

When removing a middle range from a non-bitmap free space entry
(info->offset < offset and offset + bytes < old_end), btrfs_remove_free_space()
shrinks `info` to the prefix, re-inserts it into `ctl` via
link_free_space(ctl, info) (line 1619), and unlocks `ctl->tree_lock`
(line 1633) before passing `info->trim_state` (line 1638) to
__btrfs_add_free_space():

    info->bytes = offset - info->offset;
    ret = link_free_space(ctl, info);
    ...
    spin_unlock(&ctl->tree_lock);

    ret = __btrfs_add_free_space(block_group,
                                 offset + bytes,
                                 old_end - (offset + bytes),
                                 info->trim_state);

Once `ctl->tree_lock` is dropped, a concurrent btrfs_find_space_for_alloc()
(fs/btrfs/free-space-cache.c:1873) can allocate that exact `info` extent
and free it with kmem_cache_free() before `info->trim_state` is read.
Saving `enum btrfs_trim_state trim_state = info->trim_state;` before
link_free_space() / spin_unlock(&ctl->tree_lock) prevents the UAF.

We reproduced this cleanly on unmodified mainline 7.4.0-rc6-g07aa4b02beee
(Not tainted) on a clean mkfs.btrfs image with -o nossd,fragment=data
while running concurrent writes/fallocate (caching_thread() sets
block_group->cached = BTRFS_CACHE_FINISHED before calling
fragment_free_space()). Note that btrfs_remove_free_space() is also
used in non-debug kernels via log replay (btrfs_pin_extent_for_log_replay()
and __exclude_logged_extent()).

==================================================================
BUG: KASAN: slab-use-after-free in btrfs_remove_free_space (fs/btrfs/free-space-cache.c:1635)
Read of size 4 at addr ff11000004a35e28 by task kworker/u16:5/361

CPU: 3 UID: 0 PID: 361 Comm: kworker/u16:5 Not tainted 7.4.0-rc6-g07aa4b02beee #12 PREEMPT(full)
Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
Workqueue: btrfs-cache btrfs_work_helper
Call Trace:
 <TASK>
 dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
 print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
 ? btrfs_remove_free_space (fs/btrfs/free-space-cache.c:1635)
 kasan_report (mm/kasan/report.c:595)
 ? btrfs_remove_free_space (fs/btrfs/free-space-cache.c:1635)
 btrfs_remove_free_space (fs/btrfs/free-space-cache.c:1635)
 fragment_free_space (fs/btrfs/block-group.c:535)
 caching_thread (fs/btrfs/block-group.c:936)
 btrfs_work_helper (fs/btrfs/async-thread.c:312)
 process_one_work (kernel/workqueue.c:3512)
 worker_thread (kernel/workqueue.c:3595 kernel/workqueue.c:3676)
 kthread (kernel/kthread.c:436)
 ret_from_fork (arch/x86/kernel/process.c:158)
 ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
 </TASK>

Allocated by task 361:
 kasan_save_stack (mm/kasan/common.c:57)
 kasan_save_track (mm/kasan/common.c:79)
 __kasan_slab_alloc (mm/kasan/common.c:354 mm/kasan/common.c:380)
 kmem_cache_alloc_noprof (include/linux/kasan.h:257 mm/slub.c:4720 mm/slub.c:5033 mm/slub.c:5047)
 __btrfs_add_free_space (fs/btrfs/free-space-cache.c:1375)
 btrfs_add_new_free_space (fs/btrfs/block-group.c:592)
 btrfs_load_free_space_tree (fs/btrfs/free-space-tree.c:1625 fs/btrfs/free-space-tree.c:1752)
 caching_thread (fs/btrfs/block-group.c:917)

Freed by task 554:
 kasan_save_stack (mm/kasan/common.c:57)
 kasan_save_track (mm/kasan/common.c:79)
 kasan_save_free_info (mm/kasan/generic.c:599)
 __kasan_slab_free (mm/kasan/common.c:267 mm/kasan/common.c:299)
 kmem_cache_free (include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:6637 mm/slub.c:6764)
 btrfs_find_space_for_alloc (fs/btrfs/free-space-cache.c:1873)
 find_free_extent (fs/btrfs/extent-tree.c:3979 fs/btrfs/extent-tree.c:4002 fs/btrfs/extent-tree.c:4200 fs/btrfs/extent-tree.c:4745)
 btrfs_reserve_extent (fs/btrfs/extent-tree.c:4900 (discriminator 3))
 cow_file_range (fs/btrfs/inode.c:1204 fs/btrfs/inode.c:1391)
 btrfs_run_delalloc_range (fs/btrfs/inode.c:2432)
 writepage_delalloc (fs/btrfs/extent_io.c:1685)
 extent_write_cache_pages (fs/btrfs/extent_io.c:2081 fs/btrfs/extent_io.c:2834)
 btrfs_writepages (fs/btrfs/extent_io.c:2965)
 do_writepages (mm/page-writeback.c:2562)
 filemap_writeback (mm/filemap.c:386)
 start_delalloc_inodes (fs/btrfs/inode.c:8917)
 btrfs_start_delalloc_roots (fs/btrfs/inode.c:8977)
 flush_space (fs/btrfs/space-info.c:773 fs/btrfs/space-info.c:883)
 do_async_reclaim_metadata_space (fs/btrfs/space-info.c:1211)
 btrfs_async_reclaim_metadata_space (fs/btrfs/space-info.c:1278)

The buggy address belongs to the object at ff11000004a35dc8
which belongs to the cache btrfs_free_space of size 104
The buggy address is located 96 bytes inside of
freed 104-byte region [ff11000004a35dc8, ff11000004a35e30)
==================================================================

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
