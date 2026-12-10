Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874035;
	b=kGyu4n3+qSsFzFu0hfFT/NfmUQck7y82BxXVEuzbxEz9LG9xfgev8PSWneCFxPFb/gNh
	 4Qkj+150JrbEWIsz7vbef5ysFj6rh52BI5L9xFiQscXxNlsm+tmJGSg6zZrRupXlUCzLD
	 pE/16+3BLj5s/nU5+dUPW3DWToLGL2gvIrgrSoFq2UQqXH9vBUgkoLqqd0DGt5Rd9MmDv
	 HLsmsQz03tvpFehp89NX8exxawMHSHB3+J/OjEFliudUX23I9ch1Seic16Ci1OZmhrT1e
	 Mck6dSW0Bzxdx+eAUSsvvqC+fA+w2uTNhe5H9q2DBe6IMrwpqLxVr8btm/j5v5rEq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IECQ+1Tp9udlPMRq3ubnb0eoX4hhZIIfl15OIjd8vEs=;
	b=vvZkVMSx1DH05BfC80IWRnpTKDxsjfHks7bWTT5nkH4O18QH4PuWlf4l77vpMZ0e1UT5
	 leiGM2u2b4mpF9Zh39qHYOo85FmFfuZ8D0wjh5KABZA8tioQNJE9Ta8Q3fzmDw68m90Ht
	 nB664DTD+8VVjE9WjELuiXw6QjUjtJvpaTh94jDMRyP2CIrKONDO0WHLnAZN5aXyjHDJq
	 7Bt5OMDBMeaxsy1NPlelmCODDbtHBB6wVAOlSx5VixYOBlWc0/iSF6bE1MBBEQekXTSqq
	 0SLxnHm+nAUPhUnk2p00CfY68ldjMWG2M4EQ607+ry8aC5YGbWEy0GYH4MQvwpmjpiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w2aDfanR;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CAD606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 03:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w2aDfanR
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17b134a03so308188a12.0
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 19:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796874034; x=1797478834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IECQ+1Tp9udlPMRq3ubnb0eoX4hhZIIfl15OIjd8vEs=;
        b=w2aDfanRW6pYo5AXMDeSKAzuyoQOokJfQPTi+lPtrm0nwDZJa1a+nfF1J3GDqrxJjO
         tqqzoDWaRUE/YnbDaTlB79AYK4mm5ztc70F97UvOnb0t/qlg1rDaFE7ugi6SqbdvtKdn
         5YO4yLK8M621f8xmPabSgoO1IH0vcAfVi0GFTDwxiw9nn2j2ilNnD5DkXwFRJrqSEWUP
         SOCa/EVGtdkYxWSuWOHhDNtXYAgMeCDlN6NXbSkh/06S2Eokonnv8Gj2s8UZqxhQnq11
         gEv2Ykyp1jFmeu7EJfke+hglfH/WXiAOPuaRkyYgX1jDChe7SdUJxdbXyp0y1pHunue0
         yxAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874034; x=1797478834;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IECQ+1Tp9udlPMRq3ubnb0eoX4hhZIIfl15OIjd8vEs=;
        b=0daLeK8TTrtlIR1k4o+KuyuVGHh/DRKDzMfuv3SG0QVEZVUA0IQXMUKsTloQWPGyd3
         nKtWjhxtPuGNLMAAPRWuvVgn1gNys23UjJATNe2CEoLXGThpyDDyYrTU1PbBhQR6X0zK
         SmOpugsbCmtaxVRZi6RvcqOgK2/JkWa1iVnlBRH5aJ8kSTNoUTgtQv+UJLbGvQsaXYBo
         yU8L4sEGtCdgAaqHYqRQXNiMqkr21El7cdJxw12/aSn72x9/cSq+sDS4TmlRLOe1oGTn
         3ySglwOFP+nrl+O6xhFk+QFu4W7y5bs/8joxfhp89I6wsiYTgrz/Y90Wo+BD0bUSo9Mo
         aXCA==
X-Gm-Message-State: AB4q+uHW2SP54f2QtFE8J0KLIpD7Yk1JwgiyWc4qalL2P+x0Q4nPfSCn
	HNxD+i8kUZjDIhtyklxmGR6+14dHYLe5LcQChBwi1Q6mU+zT8MTDsaZE
X-Gm-Gg: AZFdTZdNFYfamyUhLVHIyUdcGRuuDT70+2iLsAU1ntBVHMcynRBAA60L0tOT3H1bOO8
	h8p9jiJqqRrGew1gtqXIKsbhgp7kUsuyRxjaF3icONJkJiV1myHdcxJIJIOp+/eMzq8CxQyw0Dc
	VCTWwbC4t7IAGfbYOCcIcVq9HlYXHsTYow73Cue57aSsOnZbs64j+CwXUYkeLd8Jm7P5SnyXOsy
	0Sf+/sVXgcb4YSFy9zdQlzNePImxGJzXpCtfRhfhvMd2Vgs6tG3oGo+pT5PSmhYl2l/142HMXCz
	YZIkknBbEQtte+AP67clQEBTRqGG/X30tnkWs3BCO0TGXXP+JumMvNzu4nAeMTAeGd6oobvDYAE
	nv0J35UTkwXlKm9w17Eq412TQ7qvLV1kWPeKbdnqXRHgQo7ing49PXWm+ieMajssK1zJW2YAPD6
	02q/hzjetjLCez6y736ly6vcopba648K+EBjYEBKZxs7s+pBiY+nn7kTiEoLuEShJghC+kl2FGM
	36a1JYvwMATlrgh0zy9iR8BdkXLGxnCSROlq6g6t3R3e8HfuOToK5QFYqaREpvkdXCDnHyTGpD3
	YTbrQ6yKpy1GwIEOfs8QIrWS4TT4nchNxa04M2cQCdQ5IXzFJJs/EvfyXURAi3Nv44DSARypOiw
	HSxE/JP8OCPvFbSqe3QQa4vlnwr2zMpo+GhFFvthDQQj4slYjMU4=
X-Received: by 2002:a05:6a00:44c5:b0:881:9f52:ca00 with SMTP id d2e1a72fcca58-8e5000a2999mr4697452b3a.42.1796874033217;
        Wed, 09 Dec 2026 19:40:33 -0800 (PST)
Received: from r2fuzz.b903.lab ([36.112.162.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm2887525b3a.1.2026.12.09.19.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:40:32 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] btrfs: NULL pointer dereference and teardown race in btrfs_label_store() via fs_info->transaction_kthread
Date: Thu, 10 Dec 2026 11:40:16 +0800
Message-Id: <20261210034016.1491072-1-cucdylandeng@gmail.com>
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

We found a NULL pointer dereference and thread-lifetime race in
btrfs_label_store() when racing writes to /sys/fs/btrfs/<uuid>/label
against mount (and unmount / mount-failure teardown). The mount-window
NULL pointer dereference was originally spotted by our customized
syzkaller-based fuzzer and is 100% reproducible on the first mount with
a standalone C reproducer on a clean mkfs.btrfs image.

1. Affected Versions
====================
- Mainline HEAD: 7.4.0-rc6-g07aa4b02beee
  (torvalds/linux commit 07aa4b02beee4a457f4d96b3a26d1a51faa2538f)
- Also verified present by inspection in kdave/linux for-next
  (commit d175eb4783a29f9582e17f1a3031f1ac1dd3ccd7)
- Introduced by:
  a6f69dc8018d ("btrfs: move commit out of sysfs when changing label")

2. Root Cause Analysis
======================
In fs/btrfs/sysfs.c:973-1007, btrfs_label_store() updates
fs_info->super_copy->label and unconditionally calls
wake_up_process(fs_info->transaction_kthread):

    static ssize_t btrfs_label_store(struct kobject *kobj,
                                     struct kobj_attribute *a,
                                     const char *buf, size_t len)
    {
        ...
        spin_lock(&fs_info->super_lock);
        memset(fs_info->super_copy->label, 0, BTRFS_LABEL_SIZE);
        memcpy(fs_info->super_copy->label, buf, p_len);
        spin_unlock(&fs_info->super_lock);

        /*
         * We don't want to do full transaction commit from inside sysfs
         */
        set_bit(BTRFS_FS_NEED_TRANS_COMMIT, &fs_info->flags);
        wake_up_process(fs_info->transaction_kthread);

        return len;
    }

However, the lifetime of the sysfs attribute /sys/fs/btrfs/<uuid>/label
strictly encloses the lifetime of fs_info->transaction_kthread in
fs/btrfs/disk-io.c, leaving two race windows:

(a) Mount window -> NULL / ERR_PTR dereference (reproduced):
    In open_ctree() (fs/btrfs/disk-io.c:3735-3794):
    - Line 3735: btrfs_sysfs_add_mounted(fs_info) creates
      /sys/fs/btrfs/<uuid>/label while fs_info->transaction_kthread is
      still NULL.
    - Lines 3741-3786: open_ctree() runs btrfs_init_space_info(),
      btrfs_read_block_groups(), btrfs_init_writeback_bio_size(), zone
      checks, and kthread_run(cleaner_kthread, ...).
    - Line 3788: fs_info->transaction_kthread is finally created via
      kthread_run(transaction_kthread, ...).

    Any write to /sys/fs/btrfs/<uuid>/label during lines 3735-3788
    invokes wake_up_process(NULL) -> try_to_wake_up(NULL) ->
    _raw_spin_lock_irqsave(&p->pi_lock), triggering an immediate kernel
    NULL pointer dereference Oops at address 0x8ec (task_struct->pi_lock).
    In addition, if kthread_run(transaction_kthread, ...) fails at line
    3791, fs_info->transaction_kthread holds an ERR_PTR() value while
    sysfs remains exposed until fail_sysfs (line 3872).

(b) Unmount / mount-error teardown windows -> wakeup of exited task /
    potential UAF (confirmed by inspection):
    In close_ctree() (fs/btrfs/disk-io.c:4596-4619) and open_ctree()'s
    fail_trans_kthread error path (fs/btrfs/disk-io.c:3859-3872):
    - close_ctree() calls kthread_stop(fs_info->transaction_kthread) at
      line 4596 without clearing fs_info->transaction_kthread, and only
      calls btrfs_sysfs_remove_mounted(fs_info) at line 4619 (after
      kthread_stop(cleaner_kthread), btrfs_free_qgroup_config(), etc.).
    - Similarly, fail_trans_kthread stops transaction_kthread at line
      3859, then runs btrfs_cleanup_transaction(), btrfs_free_fs_roots(),
      kthread_stop(cleaner_kthread), and filemap_write_and_wait() before
      calling btrfs_sysfs_remove_mounted() at line 3872.

    During the window between kthread_stop(transaction_kthread) and
    btrfs_sysfs_remove_mounted(), an open fd on label can still enter
    btrfs_label_store() and call wake_up_process() on an exited
    task_struct without holding a task reference or RCU read lock. Note
    that because kthread_stop() drops its reference via
    put_task_struct() -> call_rcu(__put_task_struct_rcu_cb), 500 unmount
    iterations on an empty filesystem did not span an RCU grace period
    or trigger a KASAN UAF in our unmount test, whereas if teardown work
    (e.g., cleaner_kthread / transaction cleanup) spans an RCU grace
    period, try_to_wake_up() will dereference a freed task_struct.

3. Decoded Kernel Crash (7.4.0-rc6-g07aa4b02beee)
=================================================
Kernel config (x86_64 defconfig plus):
  CONFIG_BTRFS_FS=y
  CONFIG_BTRFS_DEBUG=y
  CONFIG_BTRFS_ASSERT=y
  CONFIG_KASAN=y

[   19.854287] BTRFS: device fsid 11111111-2222-3333-4444-555555555555 devid 1 transid 6 /dev/loop0 (7:0) scanned by repro_btrfs_lab (324)
[   19.868836] BTRFS info (device loop0): first mount of filesystem 11111111-2222-3333-4444-555555555555
[   19.868939] BTRFS info (device loop0): using crc32c checksum algorithm
[   19.909531] ==================================================================
[   19.909602] BUG: KASAN: null-ptr-deref in _raw_spin_lock_irqsave (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:1300 include/asm-generic/qspinlock.h:112 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:156 kernel/locking/spinlock.c:181)
[   19.909957] Write of size 4 at addr 00000000000008ec by task repro_btrfs_lab/325
[   19.909957] 
[   19.909957] CPU: 1 UID: 0 PID: 325 Comm: repro_btrfs_lab Not tainted 7.4.0-rc6-g07aa4b02beee #1 PREEMPT(lazy) 
[   19.909957] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   19.909957] Call Trace:
[   19.909957]  <TASK>
[   19.909957]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
[   19.909957]  kasan_report (mm/kasan/report.c:595)
[   19.909957]  ? _raw_spin_lock_irqsave (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:1300 include/asm-generic/qspinlock.h:112 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:156 kernel/locking/spinlock.c:181)
[   19.909957]  kasan_check_range (mm/kasan/generic.c:194 mm/kasan/generic.c:200)
[   19.909957]  _raw_spin_lock_irqsave (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:1300 include/asm-generic/qspinlock.h:112 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:156 kernel/locking/spinlock.c:181)
[   19.909957]  ? __pfx__raw_spin_lock_irqsave (??:?)
[   19.909957]  ? __pfx_path_openat (fs/namei.c:4958)
[   19.909957]  ? __cgroup_account_cputime (kernel/cgroup/rstat.c:627 kernel/cgroup/rstat.c:638)
[   19.909957]  ? __pfx___resched_curr (include/trace/events/sched.h:890)
[   19.909957]  ? update_se (include/linux/cgroup.h:885 kernel/sched/fair.c:1374)
[   19.909957]  ? __pfx__raw_spin_lock_irqsave (??:?)
[   19.909957]  try_to_wake_up (include/linux/spinlock.h:594 kernel/sched/core.c:4390)
[   19.909957]  ? do_file_open (fs/namei.c:5045)
[   19.909957]  ? __pfx_try_to_wake_up (kernel/sched/core.c:2722)
[   19.909957]  ? __pfx_do_file_open (fs/namei.c:4846)
[   19.909957]  ? _raw_spin_lock (include/linux/instrumented.h:55 include/linux/atomic/atomic-instrumented.h:1301 include/asm-generic/qspinlock.h:112 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:191 kernel/locking/spinlock.c:173)
[   19.909957]  ? __pfx__raw_spin_lock (??:?)
[   19.909957]  ? __pfx_sysfs_kf_write (fs/sysfs/file.c:173)
[   19.909957]  btrfs_label_store (fs/btrfs/sysfs.c:1004)
[   19.909957]  kernfs_fop_write_iter (fs/kernfs/file.c:351)
[   19.909957]  ? __pfx_kernfs_fop_write_iter (fs/kernfs/file.c:778)
[   19.909957]  vfs_write (fs/read_write.c:575 fs/read_write.c:667)
[   19.909957]  ? do_sys_openat2 (include/linux/fs.h:2598 (discriminator 8) include/linux/fs.h:2600 (discriminator 8) fs/open.c:1442 (discriminator 8))
[   19.909957]  ? kmem_cache_free (include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:6637 mm/slub.c:6764)
[   19.909957]  ? __pfx_vfs_write (include/linux/fs.h:2767)
[   19.909957]  ? __pfx_mutex_lock (??:?)
[   19.909957]  ? fdget_pos (fs/file.c:1413)
[   19.909957]  ksys_write (fs/read_write.c:719)
[   19.909957]  ? __pfx_ksys_write (fs/read_write.c:703)
[   19.909957]  ? restore_fpregs_from_fpstate (arch/x86/kernel/fpu/xstate.h:242 arch/x86/kernel/fpu/core.c:207)
[   19.909957]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   19.909957]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   19.909957] RIP: 0033:0x44ba0f
[   19.909957] Code: 89 54 24 18 48 89 74 24 10 89 7c 24 08 e8 d9 ae 02 00 48 8b 54 24 18 48 8b 74 24 10 41 89 c0 8b 7c 24 08 b8 01 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 31 44 89 c7 48 89 44 24 08 e8 1c af 02 00 48
[   19.909957] All code
[   19.909957] ========
[   19.909957]    0:	89 54 24 18          	mov    %edx,0x18(%rsp)
[   19.909957]    4:	48 89 74 24 10       	mov    %rsi,0x10(%rsp)
[   19.909957]    9:	89 7c 24 08          	mov    %edi,0x8(%rsp)
[   19.909957]    d:	e8 d9 ae 02 00       	call   0x2aeeb
[   19.909957]   12:	48 8b 54 24 18       	mov    0x18(%rsp),%rdx
[   19.909957]   17:	48 8b 74 24 10       	mov    0x10(%rsp),%rsi
[   19.909957]   1c:	41 89 c0             	mov    %eax,%r8d
[   19.909957]   1f:	8b 7c 24 08          	mov    0x8(%rsp),%edi
[   19.909957]   23:	b8 01 00 00 00       	mov    $0x1,%eax
[   19.909957]   28:	0f 05                	syscall 
[   19.909957]   2a:*	48 3d 00 f0 ff ff    	cmp    $0xfffffffffffff000,%rax		<-- trapping instruction
[   19.909957]   30:	77 31                	ja     0x63
[   19.909957]   32:	44 89 c7             	mov    %r8d,%edi
[   19.909957]   35:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
[   19.909957]   3a:	e8 1c af 02 00       	call   0x2af5b
[   19.909957]   3f:	48                   	rex.W
[   19.909957] 
[   19.909957] Code starting with the faulting instruction
[   19.909957] ===========================================
[   19.909957]    0:	48 3d 00 f0 ff ff    	cmp    $0xfffffffffffff000,%rax
[   19.909957]    6:	77 31                	ja     0x39
[   19.909957]    8:	44 89 c7             	mov    %r8d,%edi
[   19.909957]    b:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
[   19.909957]   10:	e8 1c af 02 00       	call   0x2af31
[   19.909957]   15:	48                   	rex.W
[   19.909957] RSP: 002b:00007f294e770190 EFLAGS: 00000293 ORIG_RAX: 0000000000000001
[   19.909957] RAX: ffffffffffffffda RBX: 00000000004e3340 RCX: 000000000044ba0f
[   19.909957] RDX: 0000000000000001 RSI: 00000000004b5af4 RDI: 0000000000000003
[   19.909957] RBP: 0000000000000003 R08: 0000000000000000 R09: 00007ffd2466562f
[   19.909957] R10: 0000000000000000 R11: 0000000000000293 R12: 00000000004b5af4
[   19.909957] R13: 0000000000000000 R14: 0000000000415580 R15: 00007f294df70000
[   19.909957]  </TASK>
[   19.909957] ==================================================================
[   19.909957] Disabling lock debugging due to kernel taint
[   19.909957] BUG: kernel NULL pointer dereference, address: 00000000000008ec

4. Standalone Reproducer (triggers on first mount on clean mkfs.btrfs)
=======================================================================
Steps to reproduce:
  # gcc -O2 -pthread -Wall -o repro repro.c
  # truncate -s 256M /tmp/btest.img
  # mkfs.btrfs -f -U 11111111-2222-3333-4444-555555555555 /tmp/btest.img
  # losetup -f --show /tmp/btest.img   # e.g., /dev/loop0
  # ./repro /dev/loop0 /tmp/mnt 11111111-2222-3333-4444-555555555555 500
  # losetup -d /dev/loop0
  # dmesg | tail -n 60

--- repro.c ---
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <unistd.h>

static char sysfs_path[256];
static int phase; /* 0 = idle, 1 = race, -1 = exit */
static int worker_busy;

static void *writer_fn(void *arg)
{
	(void)arg;
	for (;;) {
		int p = __atomic_load_n(&phase, __ATOMIC_ACQUIRE);

		if (p < 0)
			break;
		if (p == 0) {
			usleep(50);
			continue;
		}
		__atomic_store_n(&worker_busy, 1, __ATOMIC_RELEASE);
		while (__atomic_load_n(&phase, __ATOMIC_ACQUIRE) == 1) {
			int fd = open(sysfs_path, O_WRONLY | O_CLOEXEC);

			if (fd >= 0) {
				if (write(fd, "a", 1) < 0) {
					/* expected during open/teardown races */
				}
				close(fd);
			}
		}
		__atomic_store_n(&worker_busy, 0, __ATOMIC_RELEASE);
	}
	return NULL;
}

static int wait_worker_idle(void)
{
	for (int i = 0; i < 5000; i++) {
		if (__atomic_load_n(&worker_busy, __ATOMIC_ACQUIRE) == 0)
			return 0;
		usleep(100);
	}
	return -1;
}

static void safe_umount(const char *mnt)
{
	for (int i = 0; i < 50; i++) {
		if (umount2(mnt, 0) == 0 || errno != EBUSY)
			return;
		usleep(1000);
	}
	umount2(mnt, MNT_DETACH);
}

int main(int argc, char **argv)
{
	if (argc < 4) {
		fprintf(stderr, "Usage: %s <dev> <mnt> <uuid> [iters]\n", argv[0]);
		return 2;
	}
	const char *dev = argv[1];
	const char *mnt = argv[2];
	const char *uuid = argv[3];
	int iters = (argc >= 5) ? atoi(argv[4]) : 500;
	pthread_t th;

	snprintf(sysfs_path, sizeof(sysfs_path), "/sys/fs/btrfs/%s/label", uuid);
	mkdir(mnt, 0755);
	if (pthread_create(&th, NULL, writer_fn, NULL) != 0) {
		perror("pthread_create");
		return 1;
	}

	for (int iter = 0; iter < iters; iter++) {
		__atomic_store_n(&phase, 1, __ATOMIC_RELEASE);
		int mret = mount(dev, mnt, "btrfs", 0, NULL);
		__atomic_store_n(&phase, 0, __ATOMIC_RELEASE);
		if (wait_worker_idle() < 0) {
			printf("worker died in kernel on iter %d\n", iter);
			if (mret == 0)
				safe_umount(mnt);
			return 0;
		}
		if (mret == 0) {
			usleep(2000);
			safe_umount(mnt);
		} else if (iter == 0) {
			perror("mount");
			break;
		}
	}

	__atomic_store_n(&phase, -1, __ATOMIC_RELEASE);
	pthread_join(th, NULL);
	return 0;
}

5. Discussion on Fix Direction
==============================
Note that simply moving the entire btrfs_sysfs_add_mounted() call after
kthread_run(transaction_kthread, ...) in open_ctree() is constrained by
btrfs_init_space_info() (line 3741), which calls
btrfs_sysfs_add_space_info_type() and requires fs_info->space_info_kobj
created by btrfs_sysfs_add_mounted() (line 3735). Also note that
BTRFS_FS_OPEN is cleared at disk-io.c:4627 after kthread_stop(), so
checking BTRFS_FS_OPEN alone would not protect teardown.

Two complementary changes would close all windows cleanly:
1. For teardown (close_ctree() and open_ctree()'s fail_trans_kthread /
   fail_cleaner error paths): remove the mounted sysfs attributes
   (calling btrfs_sysfs_remove_mounted(fs_info), or at least removing
   btrfs_attrs) before calling kthread_stop(fs_info->transaction_kthread),
   so kernfs drains any active btrfs_label_store() callers before
   transaction_kthread stops and exits; or alternatively synchronize and
   clear fs_info->transaction_kthread = NULL (e.g., under super_lock)
   before kthread_stop().
2. For the mount window: assign the kthread_run() return value through a
   local struct task_struct * so an ERR_PTR() is never published to
   fs_info->transaction_kthread, and either defer publishing btrfs_attrs
   (or the label attribute) until after transaction_kthread is started
   (decoupling it from space_info_kobj), or guard access in
   btrfs_label_store() (e.g., returning -EBUSY / -EAGAIN if
   transaction_kthread is not yet initialized or under the same lock).

We would be happy to test a patch or prepare one based on your preferred
approach.

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
