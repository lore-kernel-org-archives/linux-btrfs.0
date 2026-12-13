Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153925;
	b=wOqakQXy5vzZgdIzsdIr6zMelP81248BYSaGQd08qvYpOmjzvoXyerMdcypPTFXboljg
	 2ITJ6hlFodYHulPsiYj63DpH5FZ+VZ0TsdXo5RDzDOhhFq8mk5gHuBACVsbGrX45b20uS
	 QNM6z3hscrI/rwQgzdEHAPaZNcedETTskQPp5SOLNCVWmbporZmZc7kA7K/NqHd3pddYR
	 3uiMDRWCbuYI/W90mQhocOVibHd4/BEK8rjleM3zqLTN/8Y2Wq1l2px8EQoX8GPtdx8yT
	 2iuvRECz9vpcIOZKMz9U2AMyn/Kcj9+Xp3rWg08aCYpysM32zfzQWO02+R1omnEYz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2s2ysNY+n5dxzZWF4RDJsvfp32sPf0Hg+R5eDejznNU=;
	b=SqC6pUItVqyh240Q2TJwppIzSVt4yhTEAYWtpycbdJc1EG89aL7sAuUORv5BBrzj4URS
	 JY/N4O7/baXHo4xCKIkfDJKI4Cc0cgG72gXxYP03x/mb+LEUKfJd4UJFbSEP4OnbRp4Bx
	 z3DcH9n9rb5BFkhPA2ciRgsZ0yLgHaM1O++OCDVj5FJDznyFl4xfNm2GgFqWJqoE5kQPe
	 /am+UnPOX0udGSUxpbj0oacQgqP4+xkOClg6GXLVF5SYnL/krvZ6QgX4xtOBmzlASKdKl
	 Ol1L/jKOZDP3kUjYurV11Zsz8yX9/Y6OpEuS6w6UZu0abViotObFRfktkrQ5QG9VQ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2g0VmcL;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3008606A31D
	for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 09:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3008606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2g0VmcL
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso10216815ad.1
        for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 01:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797153924; x=1797758724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2s2ysNY+n5dxzZWF4RDJsvfp32sPf0Hg+R5eDejznNU=;
        b=E2g0VmcLhYlbDSWzuhbg8ZFA9qPFiWtVSB49NMSZ5wO0Y0g8s74ymLJq2V17y2PLvB
         tuVbCU46VpzGt0LCzxNl4XmYvArKOEFvFNanbR1IV6oirSzaKajP2OHBeVyksipVFdy7
         +v0vCjfbCnDurIQjyMTUgDnXW2sRENhxqForEAidkxFGqdyTizKXqIaXyhjkOAkkc+9j
         jHa+H830NPILCioXtUQ92hD8Xg9+TXMeZTEah/xAGF91lYEgCeOeBmKlQYp8YFhRPeHe
         xYo5lDfqlqc2Y5H/eeFA/e2/O2RSoVqTuw6E84Ys5vygDB7UYzrtUov2MfRgKgq2yfhO
         DpNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797153924; x=1797758724;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2s2ysNY+n5dxzZWF4RDJsvfp32sPf0Hg+R5eDejznNU=;
        b=ruoQueEsRivL5kyyMDDf5uTzYN0Q/9vSJfOsLTekKRY6v9fbCyPsayYMy0EfuDy9A3
         PcinyT7mf0oELXgMQMDjSMw1Pu66KZlxbPrZSvXaY8CWtuxzJxMZ9xD742Dvj1QgWO3U
         r1oI8aWvFsxDqYFBKamH7VH3MsFQmhKFGynWL+inWR8QOaRrvzDJojXS2oeqHBR9ghVn
         +62vQh7sLSf530fnIF8d1a6YvdHvgFEancsLbTrzOTU5/JIj8qepA8cOCxQOJtL4U1BC
         qB37ndWdgv03vwQ0imrezZ4ClMlDfA0hE81OcDIbfUSvcskW3LVBG4yNyMwNAj7Nwy5s
         DZeQ==
X-Gm-Message-State: AB4q+uGTaCVo3nxDeokZqq4ofFzoc0z/S18B4WHvIg8AKs83OM2yNExK
	FXaXYa7N2EwXk49Z9C2fN7sQkETL6z+UJ6TYjwaJ3kN3KAAnpnSZRyN2
X-Gm-Gg: AZFdTZe39UzcXXBgB2r2eK3+GuY1aXfgdLNfEtPhP83sT2mug6MxxvaeqnW6abpq2QP
	U4KhC7/YPujwTSjjEg/2qDxSVha9uuUfdM7T/uME+kFcvdyH75ZHHY/4yrkvZd6zflvILG062Co
	SS9MWgtB9Njo9QRlfjmrFktLMI4f5fHCKYCTo+BiTqJb5Y9ANPlcNWwEfjiTH28MHq+veSi+ZXw
	jWkOvtvsM3wGv5Zl7v1b2ojD0JRMzYfctaIV33ocZZWMXWW+AcUzmFrNOxPgYq2L+7RiA+4lra1
	4h/yIhENbz91Zm+7WP4ApUfl+0mPHZ1U7YHNm/HJLFoczOgxkkd8kpc0JyjbRzPXLuoOV3furEu
	xX2CIMfBPLub2gjL9e+P1FNxkZqUA8tydlIOt31Q5AHlUPf4tQcIin8GZ0kKYVdQAEHNoa3aQl4
	zNrEGgEwR59n3nGUzKIH/zKuCmXBB4QcOvAk3vZyDMP50IPLTcysncYIKXD6iehRknfFr/yrvYy
	49F5tLgpGq33FynLmUtq1qb7OuCrm5gqBxfeRA7VNm13r48o9MEzZ+zwDie2b7Fc+MX9TJ7Ws70
	DXx1HqJI50ooULmMrYjwt6e1j/dEXlwAD6e7qiQ93Ekt0op9Z0rjTq2TCMUIK3XV47s1VAMfbD0
	ru+nN2aj4dPbI2C2QpTP2tcZsK37930ArNgLt0ArXxUf895Uid+HhU3p1HClFHX1tCx5lfz/V4U
	6/EixeIsdccaggNEyMGJzboHg5Tl3j
X-Received: by 2002:a17:902:f609:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f49f38930fmr27064445ad.2.1797153923452;
        Sun, 13 Dec 2026 01:25:23 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f91sm15554585ad.14.2026.12.13.01.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:25:23 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] btrfs: uncommitted transaction left in close_ctree() when btrfs_commit_super() fails
Date: Sun, 13 Dec 2026 17:25:17 +0800
Message-Id: <20261213092517.3942363-1-cucdylandeng@gmail.com>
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

Hi btrfs maintainers,

We found a reproducible kernel BUG in close_ctree() ->
warn_about_uncommitted_trans() when btrfs_commit_super() fails (for instance
with -ENOMEM under slab fault injection), leaving an uncommitted dirty
transaction in fs_info->trans_list until unmount hits ASSERT(!found).

This was initially hit during fuzzing on kdave/btrfs-devel for-next
(7.4.0-rc6-gd175eb4783a2), and we have reproduced it deterministically with a
standalone C reproducer (without syzkaller) on both:
  - unmodified torvalds/linux mainline 7.4.0-rc6-g07aa4b02beee (Not tainted)
  - kdave/btrfs-devel for-next 7.4.0-rc6-gd175eb4783a2

========================================================================
1. Root Cause Analysis
========================================================================

In close_ctree() (fs/btrfs/disk-io.c), btrfs_error_commit_super() is only called
early at line 4470 (mainline) / line 4456 (for-next):

    if (unlikely(BTRFS_FS_ERROR(fs_info)))
        btrfs_error_commit_super(fs_info);

After qgroup rescan work (btrfs_qgroup_wait_for_completion() at line 4417 (mainline) / line 4403 (for-next)) or
other activity leaves an uncommitted dirty running transaction on
fs_info->trans_list, close_ctree() later calls btrfs_commit_super(fs_info) at
line 4590 (mainline) / line 4579 (for-next):

    if (!btrfs_is_shutdown(fs_info)) {
        ret = btrfs_commit_super(fs_info);
        if (ret)
            btrfs_err(fs_info, "commit super block returned %pe", ERR_PTR(ret));
    }

    kthread_stop(fs_info->transaction_kthread);
    kthread_stop(fs_info->cleaner_kthread);
    ...
    warn_about_uncommitted_trans(fs_info);

When btrfs_commit_super() fails, there are two failure paths that leave the
open dirty transaction in fs_info->trans_list through kthread_stop() and trigger
ASSERT(!found) inside warn_about_uncommitted_trans():

Path A (reproduced directly by our standalone C reproducer on mainline & for-next):
  btrfs_commit_super()
    -> btrfs_commit_current_transaction()      (fs/btrfs/transaction.c:2074 mainline / 2075 for-next)
      -> btrfs_attach_transaction_barrier()    (fs/btrfs/transaction.c:928 mainline / 929 for-next)
        -> start_transaction(..., TRANS_ATTACH) (fs/btrfs/transaction.c:736 mainline / 737 for-next)
           kmem_cache_zalloc(btrfs_trans_handle_cachep, GFP_NOFS) returns NULL

  Because allocation failed before joining/aborting the transaction,
  BTRFS_FS_ERROR(fs_info) is NOT even set (device remains in state I [BTRFS_FS_STATE_NO_DELAYED_IPUT], not EAI).
  btrfs_commit_super() returns -ENOMEM, close_ctree() only logs
  "commit super block returned -ENOMEM", stops transaction_kthread, and leaves
  fs_info->running_transaction dirty on fs_info->trans_list.

Path B (observed in our original SyzCompass crash on for-next):
  btrfs_attach_transaction_barrier() succeeds and enters btrfs_commit_transaction(),
  which then aborts on -ENOMEM during early commit stages before setting
  TRANS_STATE_COMMIT_PREP (fs/btrfs/transaction.c:2281-2283 btrfs_run_delayed_refs(),
  or 2309-2311 btrfs_start_dirty_block_groups(), for-next). Those error exits jump
  to lockdep_trans_commit_start_release: (transaction.c:2692-2695), calling
  btrfs_end_transaction(trans) instead of cleanup_transaction(trans, ret).
  Although __btrfs_end_transaction() (1154-1160) wakes transaction_kthread when
  TRANS_ABORTED(trans) || BTRFS_FS_ERROR(info), close_ctree() immediately calls
  kthread_stop(fs_info->transaction_kthread). Since transaction_kthread()
  (disk-io.c:1662-1668) checks BTRFS_FS_ERROR(fs_info) before
  schedule_timeout_interruptible(delay) and '} while (!kthread_should_stop());',
  if it is sleeping there when kthread_stop() sets kthread_should_stop() and
  wakes it up, it exits immediately without running btrfs_cleanup_transaction(fs_info).

In both paths, fs_info->trans_list is still non-empty when close_ctree() calls
warn_about_uncommitted_trans() (disk-io.c:4625 mainline / 4614 for-next), logging
dirty metadata bytes and hitting ASSERT(!found) at disk-io.c:4378 (mainline) /
4364 (for-next).

========================================================================
2. Decoded Kernel Logs & Reproducer Output
========================================================================

2.1 Unmodified mainline 7.4.0-rc6-g07aa4b02beee (Not tainted, fail-nth=4):

Reproducer stdout:
  Sweeping fail-nth=1..50 on /dev/loop0 (up to 5 attempts each)...
  TRIGGERED at fail-nth=4 (attempt 1): child killed by signal 11

Decoded dmesg:
[   20.215968] BTRFS: device fsid 22222222-3333-4444-5555-666666666618 devid 1 transid 65 /dev/loop0 (7:0) scanned by repro_case18 (568)
[   20.218731] BTRFS info (device loop0): first mount of filesystem 22222222-3333-4444-5555-666666666618
[   20.218742] BTRFS info (device loop0): using crc32c checksum algorithm
[   20.225155] BTRFS info (device loop0): turning on async discard
[   20.225213] BTRFS info (device loop0): enabling free space tree
[   20.290161] BTRFS info (device loop0): last unmount of filesystem 22222222-3333-4444-5555-666666666618
[   20.290350] BTRFS info (device loop0): qgroup scan completed (inconsistency flag cleared)
[   20.290391] FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
[   20.290399] CPU: 0 UID: 0 PID: 568 Comm: repro_case18 Not tainted 7.4.0-rc6-g07aa4b02beee #6 PREEMPT(full)
[   20.290405] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   20.290407] Call Trace:
[   20.290409]  <TASK>
[   20.290411]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
[   20.290423]  should_fail_ex (lib/fault-inject.c:80 lib/fault-inject.c:181)
[   20.290431]  ? __pfx__raw_spin_lock_irqsave (??:?)
[   20.290438]  should_failslab (mm/failslab.c:46)
[   20.290445]  kmem_cache_alloc_noprof (mm/slub.c:4675 mm/slub.c:5011 mm/slub.c:5047)
[   20.290451]  ? start_transaction (fs/btrfs/transaction.c:736)
[   20.290457]  start_transaction (fs/btrfs/transaction.c:736)
[   20.290460]  btrfs_commit_current_transaction (fs/btrfs/transaction.c:928 fs/btrfs/transaction.c:2074)
[   20.290464]  close_ctree (fs/btrfs/disk-io.c:4343 fs/btrfs/disk-io.c:4590)
[   20.290495]  ? __pfx__btrfs_printk (fs/btrfs/messages.c:105)
[   20.290499]  ? __pfx_close_ctree (arch/x86/include/asm/atomic.h:23)
[   20.290503]  ? evict_inodes (fs/inode.c:900)
[   20.290509]  ? __pfx_evict_inodes (include/linux/list.h:1015)
[   20.290512]  ? btrfs_sync_fs (include/linux/instrumented.h:82 include/asm-generic/bitops/instrumented-non-atomic.h:141 fs/btrfs/super.c:1023)
[   20.290520]  generic_shutdown_super (fs/super.c:723)
[   20.290526]  kill_anon_super (fs/super.c:1315)
[   20.290529]  btrfs_kill_super (fs/btrfs/super.c:2139)
[   20.290532]  deactivate_locked_super (fs/super.c:558)
[   20.290534]  cleanup_mnt (fs/namespace.c:1396)
[   20.290539]  task_work_run (kernel/task_work.c:233 (discriminator 1))
[   20.290545]  ? __pfx_task_work_run (kernel/task_work.c:190)
[   20.290549]  exit_to_user_mode_loop (include/linux/resume_user_mode.h:50 kernel/entry/common.c:70 kernel/entry/common.c:101)
[   20.290556]  do_syscall_64 (include/linux/irq-entry-common.h:207 include/linux/irq-entry-common.h:230 include/linux/entry-common.h:343 arch/x86/entry/syscall_64.c:107)
[   20.290561]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
...
[   20.290646] BTRFS error (device loop0 state I): commit super block returned -ENOMEM
[   20.291431] BTRFS warning (device loop0 state I): transaction 69 (with 16384 dirty metadata bytes) is not committed
[   20.291489] assertion failed: !found, in fs/btrfs/disk-io.c:4378
[   20.292342] ------------[ cut here ]------------
[   20.292345] kernel BUG at fs/btrfs/disk-io.c:4378!
[   20.292359] Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
[   20.292915] CPU: 0 UID: 0 PID: 568 Comm: repro_case18 Not tainted 7.4.0-rc6-g07aa4b02beee #6 PREEMPT(full)
[   20.479960] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   20.479960] RIP: 0010:close_ctree (fs/btrfs/disk-io.c:4378 fs/btrfs/disk-io.c:4625)
...
[   20.479960] Call Trace:
[   20.479960]  <TASK>
[   20.479960]  ? __pfx_close_ctree (arch/x86/include/asm/atomic.h:23)
[   20.479960]  ? evict_inodes (fs/inode.c:900)
[   20.479960]  ? __pfx_evict_inodes (include/linux/list.h:1015)
[   20.479960]  ? btrfs_sync_fs (include/linux/instrumented.h:82 include/asm-generic/bitops/instrumented-non-atomic.h:141 fs/btrfs/super.c:1023)
[   20.479960]  generic_shutdown_super (fs/super.c:723)
[   20.479960]  kill_anon_super (fs/super.c:1315)
[   20.479960]  btrfs_kill_super (fs/btrfs/super.c:2139)
[   20.479960]  deactivate_locked_super (fs/super.c:558)
[   20.479960]  cleanup_mnt (fs/namespace.c:1396)
[   20.479960]  task_work_run (kernel/task_work.c:233 (discriminator 1))
[   20.479960]  ? __pfx_task_work_run (kernel/task_work.c:190)
[   20.479960]  exit_to_user_mode_loop (include/linux/resume_user_mode.h:50 kernel/entry/common.c:70 kernel/entry/common.c:101)
[   20.479960]  do_syscall_64 (include/linux/irq-entry-common.h:207 include/linux/irq-entry-common.h:230 include/linux/entry-common.h:343 arch/x86/entry/syscall_64.c:107)
[   20.479960]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   20.479960]  </TASK>
[   20.570762] ---[ end trace 0000000000000000 ]---

2.2 kdave/btrfs-devel for-next 7.4.0-rc6-gd175eb4783a2-dirty (fail-nth=8):

Reproducer triggered at fail-nth=8 (attempt 1):
[   41.666335] BTRFS info (device loop0): last unmount of filesystem 22222222-3333-4444-5555-666666666618
[   41.666361] BTRFS info (device loop0): qgroup scan completed (inconsistency flag cleared)
[   41.666406] FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
[   41.666422] CPU: 3 UID: 0 PID: 9965 Comm: repro_case18 Tainted: G        W           7.4.0-rc6-gd175eb4783a2-dirty #1 PREEMPT(full)
...
[   41.666507]  start_transaction (fs/btrfs/transaction.c:737 (discriminator 21))
[   41.666513]  btrfs_commit_current_transaction (fs/btrfs/transaction.c:929 fs/btrfs/transaction.c:2075)
[   41.666519]  close_ctree (fs/btrfs/disk-io.c:4579)
...
[   41.666716] BTRFS error (device loop0 state I): commit super block returned -ENOMEM
[   41.667612] BTRFS warning (device loop0 state I): transaction 149 (with 16384 dirty metadata bytes) is not committed
[   41.667708] assertion failed: !found, in fs/btrfs/disk-io.c:4364
[   41.668523] ------------[ cut here ]------------
[   41.668529] kernel BUG at fs/btrfs/disk-io.c:4364!
[   41.668767] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
[   41.783608] CPU: 3 UID: 0 PID: 9965 Comm: repro_case18 Tainted: G        W           7.4.0-rc6-gd175eb4783a2-dirty #1 PREEMPT(full)
[   41.783608] RIP: 0010:close_ctree (fs/btrfs/disk-io.c:4364 (discriminator 6) fs/btrfs/disk-io.c:4614 (discriminator 6))

(Original fuzzing report on the same for-next commit also hit the identical
ASSERT(!found) at fs/btrfs/disk-io.c:4364 with
"transaction 11 (with 32768 dirty metadata bytes) is not committed" after an
-ENOMEM failure in add_delayed_ref() <- btrfs_free_tree_block() <-
btrfs_force_cow_block() <- btrfs_run_delayed_refs() <-
btrfs_commit_transaction() <- close_ctree().)

========================================================================
3. Standalone C Reproducer
========================================================================

Tested with CONFIG_FAILSLAB=y, CONFIG_FAULT_INJECTION_DEBUG_FS=y,
CONFIG_BTRFS_DEBUG=y, CONFIG_BTRFS_ASSERT=y, and panic_on_oops=0:

  truncate -s 128M disk.img
  mkfs.btrfs -f -U 22222222-3333-4444-5555-666666666618 disk.img
  DEV=$(losetup -f --show disk.img)
  mkdir -p /mnt/test18
  gcc -O2 -Wall -Wextra -static -o repro_case18 repro_btrfs_close_ctree_uncommitted_trans.c
  ./repro_case18 "$DEV" /mnt/test18 1 50

--- repro_btrfs_close_ctree_uncommitted_trans.c ---
// SPDX-License-Identifier: GPL-2.0
/*
 * Standalone reproducer for btrfs uncommitted transaction BUG() in close_ctree()
 * when btrfs_commit_super() aborts under memory allocation failure.
 *
 * Usage:
 *   ./repro_case18 <block_device> <mountpoint> [start_nth [end_nth]]
 */

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/ioctl.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

#ifndef BTRFS_IOCTL_MAGIC
#define BTRFS_IOCTL_MAGIC 0x94
#endif

#ifndef BTRFS_QUOTA_CTL_ENABLE
#define BTRFS_QUOTA_CTL_ENABLE 1
#endif

#ifndef BTRFS_QUOTA_CTL_DISABLE
#define BTRFS_QUOTA_CTL_DISABLE 2
#endif

struct btrfs_ioctl_quota_ctl_args {
	uint64_t cmd;
	uint64_t status;
};

#ifndef BTRFS_IOC_QUOTA_CTL
#define BTRFS_IOC_QUOTA_CTL \
	_IOWR(BTRFS_IOCTL_MAGIC, 40, struct btrfs_ioctl_quota_ctl_args)
#endif

static int write_str_file(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY | O_CLOEXEC);
	ssize_t len;
	ssize_t n;
	int saved;

	if (fd < 0)
		return -errno;
	len = (ssize_t)strlen(val);
	n = write(fd, val, (size_t)len);
	saved = errno;
	close(fd);
	return (n == len) ? 0 : -(saved ? saved : EIO);
}

static void setup_failslab_debugfs(void)
{
	if (mount("debugfs", "/sys/kernel/debug", "debugfs", 0, NULL) < 0 &&
	    errno != EBUSY)
		perror("mount debugfs");

	if (write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "N") < 0)
		perror("disable failslab ignore-gfp-wait");
}

static void restore_failslab_debugfs(void)
{
	(void)write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "Y");
}

static int write_fail_nth(int fd, int nth)
{
	char buf[32];
	int len;
	int i;

	if (fd < 0)
		return -1;
	len = snprintf(buf, sizeof(buf), "%d\n", nth);
	if (len <= 0)
		return -1;

	/*
	 * Retry clearing to 0 if an unconsumed fail-nth trips fail_usercopy
	 * or slab allocation inside kstrtouint_from_user().
	 */
	for (i = 0; i < 16; i++) {
		ssize_t n;

		if (lseek(fd, 0, SEEK_SET) < 0 && errno != ESPIPE)
			return -1;
		n = write(fd, buf, (size_t)len);
		if (n == len)
			return 0;
		if (errno != EFAULT && errno != ENOMEM)
			return -1;
	}
	return -1;
}

static void safe_umount(const char *mnt)
{
	int i;

	for (i = 0; i < 20; i++) {
		if (umount(mnt) == 0)
			return;
		if (errno == EINVAL)
			return;
		usleep(50000);
	}
	umount2(mnt, MNT_DETACH);
}

static int quota_ctl(int fd, uint64_t cmd)
{
	struct btrfs_ioctl_quota_ctl_args args;

	memset(&args, 0, sizeof(args));
	args.cmd = cmd;
	return ioctl(fd, BTRFS_IOC_QUOTA_CTL, &args);
}

static void run_child_attempt(const char *dev, const char *mnt, int nth)
{
	int fail_fd;
	int mnt_fd;
	int ret;
	int saved_errno;

	fail_fd = open("/proc/self/fail-nth", O_WRONLY | O_CLOEXEC);
	if (fail_fd < 0) {
		perror("open /proc/self/fail-nth");
		_exit(2);
	}

	if (mount(dev, mnt, "btrfs", 0, NULL) < 0) {
		perror("mount");
		close(fail_fd);
		_exit(1);
	}

	mnt_fd = open(mnt, O_RDONLY | O_DIRECTORY);
	if (mnt_fd < 0) {
		perror("open mountpoint");
		close(fail_fd);
		safe_umount(mnt);
		_exit(1);
	}

	/* Best-effort reset so ENABLE starts a fresh quota setup and rescan. */
	(void)quota_ctl(mnt_fd, BTRFS_QUOTA_CTL_DISABLE);
	if (quota_ctl(mnt_fd, BTRFS_QUOTA_CTL_ENABLE) < 0) {
		fprintf(stderr, "quota enable failed (nth=%d): %s\n",
			nth, strerror(errno));
	}

	close(mnt_fd);

	if (write_fail_nth(fail_fd, nth) < 0) {
		perror("write fail-nth");
		close(fail_fd);
		safe_umount(mnt);
		_exit(2);
	}

	ret = umount2(mnt, 0);
	saved_errno = errno;

	(void)write_fail_nth(fail_fd, 0);
	close(fail_fd);

	if (ret < 0) {
		safe_umount(mnt);
		if (saved_errno != ENOMEM) {
			fprintf(stderr, "umount2(nth=%d) errno=%d (%s)\n",
				nth, saved_errno, strerror(saved_errno));
		}
	}

	_exit(0);
}

int main(int argc, char **argv)
{
	const char *dev;
	const char *mnt;
	int start_nth = 1;
	int end_nth = 50;
	int nth;
	int attempt;
	int triggered = 0;

	if (argc < 3) {
		fprintf(stderr,
			"Usage: %s <block_device> <mountpoint> [start_nth [end_nth]]\n",
			argv[0]);
		return 1;
	}

	dev = argv[1];
	mnt = argv[2];
	if (argc >= 4)
		start_nth = atoi(argv[3]);
	if (argc >= 5)
		end_nth = atoi(argv[4]);

	if (start_nth < 1)
		start_nth = 1;
	if (end_nth < start_nth)
		end_nth = start_nth;

	if (mkdir(mnt, 0755) < 0 && errno != EEXIST) {
		perror("mkdir");
		return 1;
	}

	safe_umount(mnt);
	setup_failslab_debugfs();

	printf("Sweeping fail-nth=%d..%d on %s (up to 5 attempts each)...\n",
	       start_nth, end_nth, dev);
	fflush(stdout);

	for (nth = start_nth; nth <= end_nth && !triggered; nth++) {
		for (attempt = 1; attempt <= 5 && !triggered; attempt++) {
			pid_t pid;
			int status = 0;

			pid = fork();
			if (pid < 0) {
				perror("fork");
				restore_failslab_debugfs();
				return 1;
			}
			if (pid == 0)
				run_child_attempt(dev, mnt, nth);

			if (waitpid(pid, &status, 0) < 0) {
				perror("waitpid");
				restore_failslab_debugfs();
				return 1;
			}

			if (WIFSIGNALED(status)) {
				printf("TRIGGERED at fail-nth=%d (attempt %d): child killed by signal %d\n",
				       nth, attempt, WTERMSIG(status));
				fflush(stdout);
				triggered = 1;
			} else if (WIFEXITED(status) && WEXITSTATUS(status) == 2) {
				fprintf(stderr, "fail-nth interface unavailable, aborting.\n");
				restore_failslab_debugfs();
				return 1;
			}
		}
	}

	restore_failslab_debugfs();

	if (!triggered)
		printf("Completed sweep without child signal (check dmesg).\n");

	return triggered ? 0 : 1;
}
---

========================================================================
4. Fix Discussion
========================================================================

In close_ctree(), if btrfs_commit_super() fails (ret != 0) or if
BTRFS_FS_ERROR(fs_info) becomes set during btrfs_commit_super(),
fs_info->trans_list can still contain an uncommitted running transaction once
kthread_stop(fs_info->transaction_kthread) returns:

  - When start_transaction(..., TRANS_ATTACH) fails with -ENOMEM before
    acquiring a handle (Path A), BTRFS_FS_ERROR(fs_info) is not even set, so
    calling btrfs_error_commit_super() or btrfs_cleanup_transaction() only
    under BTRFS_FS_ERROR(fs_info) would still miss the open transaction unless
    btrfs_handle_fs_error() / btrfs_cleanup_transaction() is triggered on
    btrfs_commit_super() failure as well (or !list_empty(&fs_info->trans_list)).
  - When btrfs_commit_transaction() aborts cleanly via
    lockdep_trans_commit_start_release: (Path B), mirroring open_ctree()'s
    fail_trans_kthread: path -- calling btrfs_cleanup_transaction(fs_info)
    after kthread_stop(fs_info->transaction_kthread) whenever ret != 0 or
    BTRFS_FS_ERROR(fs_info) is set (and optionally running a final
    BTRFS_FS_ERROR(fs_info) cleanup pass after the while loop in
    transaction_kthread()) -- ensures any remaining aborted or uncommitted
    transaction in fs_info->trans_list is cleaned up before
    btrfs_check_quota_leak() / warn_about_uncommitted_trans().

Thanks,
Yifan Deng
