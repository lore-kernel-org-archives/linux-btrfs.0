Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796538042;
	b=T009QIjxvizNFc6MYJffn0om/PW77WR6/PtOtg7M5j5djt+XvI/Ah/4r4AvxckDqG6lg
	 nhh0UCv/xMurWfhGUGNyvIGzVyugqYeVuoCs3+oilB5e0ocXVA+mX5pF3ZfHjd95OaeDG
	 ySS2T7FYca+4+TIh0eVC65HbXhQFPkShIYiT00KNoWDcJGV1FWkNFcKDafJSz7XQ5zCHY
	 AcBstv2OIzwLjZ1nNrCJCsoXW+7hp15zCFGJpX/zZ3vAazbrY6OjdaHt2O0hZssE4+aM8
	 a+bJ3Vx2J1O8UrDn25dGxfvSZDzNrPYO6kjK/fmjf0qRxWxCroaqobKb5d1v1mC4NqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2a5eZBm8ziPfFiFhhydQe+vlXrqBvOKWfXpZsCyK8Bo=;
	b=lkoHdFva5sM/x+KqVCnEqnFdN+w2pTPlEBv0PLYhO6xbQfXeRBju/JONbFVpyFlqAw4m
	 FhT8eog29bqZPCNyzLB58D4bcWRiTcNSnKUOO6Lvvd1AhjRFx+XVpDw2P4ugkZwYm2iJP
	 wxKRCuPHnlAC7YQkOXfaF6PF6A93GcY4NgrRIYJTvx9JSkZvwzYrIUJ72QHKTB6sfK37k
	 sWYy4Uejzblj3idIWMTEKgEKVsgSL3x1ZX6/E/RjTQPBJUM7CbyP0eWO3J8HzTVnvb0Kw
	 m5QYu44ZUp0aghDKNip4Hw8Np5z1Mv4Vy6YSf2W9Y3/1tqFbd6Fk/m6wXOqU7brqQnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zn1BfUtf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EB4606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 06:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zn1BfUtf
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c52640e8b95so291072166b.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 22:20:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796538040; cv=none;
        d=google.com; s=arc-20260327;
        b=JEFhXPW1AIr9i3bFIz++BMW34DZhQvoNI8FRV4yMfH4HIhGWLWF3RQ5Zzz2PxrzXQw
         mF2PykeZesBkItW0k1MKn6E2LX2DCvc7jEsH+gUUX1/JbtqpJut1Wkilr65KYTyiAUpt
         lmVPR1CxzdAeYGELsrXzqvzf9a8ik1DTNKl8D7voJSVOTCQjXbLUtcitqG8bqbnqF1dz
         O7uoi6tyfhF1WqkLdfffFP495BNKegxJLuhWqZJU8mTqjCCeNG3Fw2Rql1MUUhRvV7Qg
         omxQ8F+eHZXcjLdQtpDJRoCeNqFAt+z9HZ1M3XKImaImIzSG2dmjBv9nED31vDuzYUhW
         YrcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=2a5eZBm8ziPfFiFhhydQe+vlXrqBvOKWfXpZsCyK8Bo=;
        fh=q3UYbTa5L9xWHxsJEl68zmFkAY/N+9igHMPhkDBJ86E=;
        b=bnBaGi6qlslXRQuHmsD9+SF+IaPtBQg0b4iYvWahE/Vo5lDMC1tlA+IwpqklUvrjfc
         1bmlWluJyIPWP13z/ohsLS+VXa86p8Ibmrg6UltNnx0pNdMzNY4zNYzO6pErbDMSmxyT
         YpTOC/1lzWJ5Nng18qOO4AmeScQHsZTtsukEwTCiWCQQy60cobChOH84Ukbqo01YE967
         M7q3AnmUcGZFWWNz5+Ymijo4Llh+ubdRyhaRrJ1HqWA0dn3OcbFcO+uRm7Kt1VLjh1V2
         elK0S48DiSm2arlvv1UcNQQ4VrUQRJ7+KBoeTYtxvGI/2NOhB3J8NcpOYLaMDyFpf7Yf
         ug9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796538040; x=1797142840; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2a5eZBm8ziPfFiFhhydQe+vlXrqBvOKWfXpZsCyK8Bo=;
        b=zn1BfUtfeq6wdLLCtHjIvjwQM+5wn7s+HeYPPufFDFXlzq1rinXN9pNyrpxSQb4Owp
         oQ3vA+d0KRSdOtj3Cif+vTOpNzv6H5gKcwDDhhGCWzlHaVcZGj6TmKMX0F45+RCxMWVQ
         NeUJvJzrg6Mr1VKHgb6KHxxqIH65mdys1K5oHwWRskS4NB10iuEGR6rz7DCNhLjTezHH
         H06SUNBamAAZp6f6f0UtEFaq65vn1YpxgvPNuGMbJsBAoZczY90JT4r5vSmMZSiWsoHO
         2OlDGcPBs7i9j9HpOLRS+VbuY2zc8A09mHvyvP2E5ryg5TxowIrktbD0vg8Nxurw9I06
         F+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538040; x=1797142840;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2a5eZBm8ziPfFiFhhydQe+vlXrqBvOKWfXpZsCyK8Bo=;
        b=m3aVQyvsC/IMIH64pOTzYMJXTDdWHoJLki69S4V+cyc1RLQ66kz5Mn6dtVCMih/oGA
         1sX6SRzfmQWnerUkfZlEg4/fA0IkbluLaeiSE/POoO1UqAhArs0cwK7LSGCtr6HFXtuf
         aLAFjH3WZrp8TL440H4NftNjOzxYAgWQcp9qU/GFvOTydzuZaRxCDbdabmv1SSdmEmzK
         itCJv8qwcbcQraaX1cufPYvgK18oiQbFtRhv50rHoTQY7+CAiaz8bC2iYmvppF4dvT15
         gksBqHLdtP0WHZN2+PWdA4tQr5qlh5aOQ6SVbv8UXl3pHcO0TOQ78gy4oNiGlmRliOor
         0yHQ==
X-Forwarded-Encrypted: i=1; AL+hErE408FGrjkfICgacB7eYmJbcMiVrRwaxJeNErQtecteC+PQJTPgwVMZK40+Iu+WcqyiCJOaqezER9YKDA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8gzM7cx5rE/S7mbxC8KDz4HvDu9JDvZKJ3NgYC3MSoJ4NwzLq2
	anMAWfWVdj7L5YKd8E553VSTpkP5BMXpTHJCIfNzdX7N9pDx4J1W+ruruK0gTa7vkNxzlOQHEUm
	i/ksBzzniQFneH9kLhhsy0L6lskewQq/nJFtoWfxHZauy
X-Gm-Gg: AZFdTZeTv+yo9UKpQAXRZIqgdyILjgWFhc76TVacFvc1RKEsZLmh2BcXx1k4cefsma/
	PVz/6KbEt3TcnmSh6oUO20Svwk4c+4nC/vF08PpQax/I0FOW+FeCrfzjpZzKe4BVbRmBflW12gu
	oUIAcFt7spL2MThOgWdjyUkZoiRfZQD2dqgz/neih1qpjOBNB/u+qgjDZ4JGrfuqpOwTkBisWiP
	z7Ud3/3nQRdB8R/6hfOznCwkYdC27Q8Be1RsqJ2HKkIfcxMFcqytQ4Gzt3/PIc0QPCyPKCIZnjc
	8MBcoCCt0V5uIZYezlKI+aDqBiGFR4efK7XJQ8Sydjgw1h7VKAGaCiGE3f0xvv7Fe57q9oY90Dn
	0hT6zrg2DqYVKKGIxAqzRQ2sFxl5ej1PriwNp2w==
X-Received: by 2002:a17:907:8e08:b0:c52:7182:a6ed with SMTP id
 a640c23a62f3a-c527182a749mr366172966b.30.1796538040250; Sat, 05 Dec 2026
 22:20:40 -0800 (PST)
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
Date: Sun, 6 Dec 2026 14:20:04 +0800
X-Gm-Features: Aa3M54oQ9OfGhmYXJ1M5EhqsXGLAeDrORg0Sh6q5eJPkBz0XFPxL1UlZUEg5xas
Message-ID: <CANypQFZOAxbWH+p6CmeNDX0pX9MYhNqfQ7AqVpxJZuvA=3s52A@mail.gmail.com>
Subject: [Linux Kernel Bug] INFO: task hung in btrfs_writepages
To: David Sterba <dsterba@suse.com>, Nick Terrell <terrelln@fb.com>, linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a hung-task issue in the Btrfs subsystem,
reproducible on the latest version of Linux (v7.4-rc5, commit
fe6ff8d5d675).

It is triggered by mounting a Btrfs image with zstd compression
(requiring CAP_SYS_ADMIN to mount) when memory pressure causes workspace
preallocation to fail, then writing and syncing a file while workspace
allocation fails again.  Below is the kernel report:

INFO: task kworker/u10:0:28 blocked in I/O wait for more than 5 seconds.
      Not tainted 7.4.0-rc5 #62
Workqueue: writeback wb_workfn (flush-btrfs-78)
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 io_schedule+0x80/0xd0 kernel/sched/core.c:8201
 folio_wait_bit_common+0x6cf/0xce0 mm/filemap.c:1327
 folio_lock include/linux/pagemap.h:1216 [inline]
 extent_write_cache_pages fs/btrfs/extent_io.c:2786 [inline]
 btrfs_writepages+0x96f/0x2540 fs/btrfs/extent_io.c:2965
 do_writepages+0x32e/0x550 mm/page-writeback.c:2562
 __writeback_single_inode+0x130/0x1210 fs/fs-writeback.c:1809
 writeback_sb_inodes+0x93f/0x1860 fs/fs-writeback.c:2120
 __writeback_inodes_wb+0x111/0x240 fs/fs-writeback.c:2196
 wb_writeback+0x43f/0xae0 fs/fs-writeback.c:2307
 wb_check_start_all fs/fs-writeback.c:2433 [inline]
 wb_do_writeback fs/fs-writeback.c:2480 [inline]
 wb_workfn+0x983/0x1060 fs/fs-writeback.c:2518
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0xca5/0x1900 kernel/workqueue.c:3580
 worker_thread+0x8a3/0xda0 kernel/workqueue.c:3661
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x509/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
INFO: task repro.out:9443 blocked for more than 5 seconds.
      Not tainted 7.4.0-rc5 #62
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 zstd_get_workspace+0x25a/0x3a0 fs/btrfs/zstd.c:317
 get_workspace fs/btrfs/compression.c:876 [inline]
 btrfs_compress_bio+0x2de/0x470 fs/btrfs/compression.c:1021
 run_delalloc_inline fs/btrfs/inode.c:2323 [inline]
 btrfs_run_delalloc_range+0x198f/0x2080 fs/btrfs/inode.c:2410
 writepage_delalloc+0xeee/0x1990 fs/btrfs/extent_io.c:1685
 extent_writepage fs/btrfs/extent_io.c:2081 [inline]
 extent_write_cache_pages fs/btrfs/extent_io.c:2834 [inline]
 btrfs_writepages+0x1363/0x2540 fs/btrfs/extent_io.c:2965
 do_writepages+0x32e/0x550 mm/page-writeback.c:2562
 filemap_writeback mm/filemap.c:386 [inline]
 filemap_fdatawrite_range+0x1a5/0x250 mm/filemap.c:411
 btrfs_fdatawrite_range fs/btrfs/file.c:3872 [inline]
 start_ordered_ops fs/btrfs/file.c:1492 [inline]
 btrfs_sync_file+0x377/0x1240 fs/btrfs/file.c:1574
 vfs_fsync_range fs/sync.c:186 [inline]
 vfs_fsync fs/sync.c:200 [inline]
 do_fsync fs/sync.c:211 [inline]
 __do_sys_fsync fs/sync.c:216 [inline]
 __se_sys_fsync fs/sync.c:214 [inline]
 __x64_sys_fsync+0x12a/0x180 fs/sync.c:214
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>
INFO: task repro.out:10074 blocked for more than 5 seconds.
      Not tainted 7.4.0-rc5 #62
Call Trace:
 <TASK>
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 wb_wait_for_completion+0x405/0x7b0 fs/fs-writeback.c:227
 sync_inodes_sb+0x224/0xbc0 fs/fs-writeback.c:3072
 __iterate_supers+0x24e/0x3d0 fs/super.c:953
 ksys_sync fs/sync.c:102 [inline]
 __ia32_sys_sync+0x94/0x100 fs/sync.c:111
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Showing all locks held in the system:
locks held by kworker/u10:0/28: 3, last CPU#1:
 #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
process_one_work kernel/workqueue.c:3462 [inline]
 #0: ffff8880422a6148 ((wq_completion)writeback){+.+.}-{0:0}, at:
process_scheduled_works+0x95e/0x1900 kernel/workqueue.c:3580
 #1: ffffc900004ffc40
((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #1: ffffc900004ffc40
((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #1: ffffc900004ffc40
((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
process_one_work kernel/workqueue.c:3462 [inline]
 #1: ffffc900004ffc40
((work_completion)(&(&wb->dwork)->work)){+.+.}-{0:0}, at:
process_scheduled_works+0x95e/0x1900 kernel/workqueue.c:3580
 #2: ffff888020f60100 (&type->s_umount_key#56){++++}-{4:4}, at:
super_trylock_shared+0x23/0xf0 fs/super.c:642
locks held by repro.out/10074: 2, last CPU#1:
 #0: ffff888020f60100 (&type->s_umount_key#56){++++}-{4:4}, at:
__super_lock fs/super.c:62 [inline]
 #0: ffff888020f60100 (&type->s_umount_key#56){++++}-{4:4}, at:
super_lock+0x2a7/0x3a0 fs/super.c:124
 #1: ffff888020f66870 (&bdi->wb_switch_rwsem){++++}-{4:4}, at:
bdi_down_write_wb_switch_rwsem fs/fs-writeback.c:397 [inline]
 #1: ffff888020f66870 (&bdi->wb_switch_rwsem){++++}-{4:4}, at:
sync_inodes_sb+0x208/0xbc0 fs/fs-writeback.c:3070

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The hung-task report triggers because a writeback worker in
btrfs_writepages() waits forever for a folio lock held by an fsync()
task.  That fsync() task sleeps permanently in zstd_get_workspace()
waiting for a zstd compression workspace, while a concurrent sync() task
blocks waiting for writeback to complete.

In Btrfs, zstd compression uses scratch memory buffers called workspaces
managed per filesystem by zstd_workspace_manager.  Higher compression
levels require larger buffers, so Btrfs protects a single maximum-level
workspace from reclaim as a fallback that any lower-level request can
reuse when allocating a new workspace fails.

Since commit 330f02b136a8 ("btrfs: add workspace manager initialization
for zstd"), zstd_alloc_workspace_manager() preallocates that fallback
workspace at mount time, but if allocation fails it only logs a warning
and still returns 0.  The filesystem then mounts with no maximum-level
workspace in the pool.

Later, when zstd_get_workspace() cannot allocate a workspace during
compressed writeback, it puts the task to sleep in TASK_UNINTERRUPTIBLE
on zwsm->wait to wait for the fallback workspace.  Because
zstd_put_workspace() only wakes zwsm->wait when a maximum-level
workspace is returned, and none exists, nothing ever wakes the task.

The fsync() task remains asleep forever while holding the folio lock,
even after memory pressure clears.  This permanently blocks background
writeback in btrfs_writepages(), sync(), and unmount on that filesystem,
and triggers a hung-task report.

To fix this issue, we can fail zstd_alloc_workspace_manager() and return
the error when preallocating the maximum-level fallback workspace fails,
ensuring every mounted Btrfs filesystem has the fallback workspace that
zstd_get_workspace() relies on:

diff --git a/fs/btrfs/zstd.c b/fs/btrfs/zstd.c
index 588d7af2953f..fe0fe3d79ba4 100644
--- a/fs/btrfs/zstd.c
+++ b/fs/btrfs/zstd.c
@@ -196,15 +196,16 @@ int zstd_alloc_workspace_manager(struct
btrfs_fs_info *fs_info)
  INIT_LIST_HEAD(&zwsm->lru_list);
  for (int i = 0; i < ZSTD_BTRFS_MAX_LEVEL; i++)
  INIT_LIST_HEAD(&zwsm->idle_ws[i]);
- fs_info->compr_wsm[BTRFS_COMPRESS_ZSTD] = zwsm;

  ws = zstd_alloc_workspace(fs_info, ZSTD_BTRFS_MAX_LEVEL);
  if (IS_ERR(ws)) {
- btrfs_warn(NULL, "cannot preallocate zstd compression workspace");
- } else {
- set_bit(ZSTD_BTRFS_MAX_LEVEL - 1, &zwsm->active_map);
- list_add(ws, &zwsm->idle_ws[ZSTD_BTRFS_MAX_LEVEL - 1]);
+ btrfs_err(fs_info, "cannot preallocate zstd compression workspace");
+ kfree(zwsm);
+ return PTR_ERR(ws);
  }
+ set_bit(ZSTD_BTRFS_MAX_LEVEL - 1, &zwsm->active_map);
+ list_add(ws, &zwsm->idle_ws[ZSTD_BTRFS_MAX_LEVEL - 1]);
+ fs_info->compr_wsm[BTRFS_COMPRESS_ZSTD] = zwsm;
  return 0;
 }


The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1Rzi0mqFJKhABYjizpImIgFy182RRwk1T?usp=sharing

Best regards,
Jiaming Zhang
