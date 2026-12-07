Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677715;
	b=iuRAhWZz4J1TY1P8oYpl2wXj4f7UjkGvQs+zxiRm24CJ0mvJM9xnuOVHeSoLznlV5jhx
	 WxvbFM9P0ntMNbKkS/mYXVn+vWVJp0SyiUaYTQ5A/jODy29xQk1NY1WJVZHwisSq77ZSv
	 T6n1Jw1HS/AATvN07X/yJOykAV5Z8BnhWieqIvi6C45CJbW8NyArl91NL76ICfrb2vri+
	 8P9SjRFFPTSl4dt6t426h3qqlsVMEO8MF1/oliX4XZLCLhXSOJvbHMhNqyvU+p11k8SSv
	 ll6+8Z0do9RZFGGk9mg1w0YcTb2NVnD/bZGfl3cCQl3W9VlycDH/kHnFWwOYJfmLT+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677715;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=Xo6YxpqvsfS6Szme21Kb5IDshIXdTlfw/SUnLdsQ01g=;
	b=wqTtfwQF7JOAPOC/o1zmrWK4FoRndaK+yoUvkK694VeXRVtHXgdWbl+1/GMGhzMsT1M4
	 PBgcBVWu+mdD9l5oWaLaUr9giSBaGn4dZbdx+wgbsGL2TrijZAj0iHUNDIVR9zye0C2Ds
	 t4eHo2h8GgJrgu5OomSN13AKXF151Bjd3vXhpUNXwLJQDMp9i2feHI1+PKxurYCyNBsfV
	 P0QNii+uAJfqHjlrGoh3batTaXEgZCk2NDUzVSQkWeyvgMKRu0gDmkh4km7wINUN5QW9h
	 snufHxoWaia7JFxhB0rP6GF3uX+T9nNsh8DwOq5a0j71unI3NILoiGFw25KfKX24I/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F40E606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 21:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F40E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e4dso4784253b6e.2
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 13:08:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677714; x=1797282514;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Xo6YxpqvsfS6Szme21Kb5IDshIXdTlfw/SUnLdsQ01g=;
        b=j/1jdZ1dE2Y81zgrRsKa+rUTdwj68+68xJVBMlmwAajCrCuGIkRcJtrb6iWyWdxp7x
         lHCvXiaxrCos9YegGTtW9imlhU7EGi2w4Ffr/l80L/ZlMLDuKLHj/+qBrPJYp8nSTDXb
         qHbR6cwUImk6bdhDMPv+KlpWMe1UFXZB5CjMQKjaT9eTMWS4p0cu6Nzn/azQ2rIyOH7z
         7ozRglqf/mRVPfroq0dECS3kv4xCqgZRF8IAQ4vVIn7E0s6MdWJ6uCXlWO+tLrPXJJ3n
         E6lXK0f1TS0WxAbRzFfJ6FwcrGdPrnL3OU63Tav1A8Cx4Dyv5bZ3cBZA0bGuiH+5Qldk
         FSiw==
X-Forwarded-Encrypted: i=1; AL+hErF/aresbChctuiAaH2jsnB7enguzvsuFedWa+BLxZMoTfrcX6U8vijM6H/JYmsQKvjmuI8+DQikHelytw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+9ZH12uGV4DHPwX1rDZ3+tvyc69eutjlPtt0NxAgSnm6CeNt3L
	A0cz3aMmpKrWbOWONxGzd2laiMcDKX2fiehSk8G4nvC1IEAttR1X8ChksSWdXHeevNQ7UFzjkdp
	4tt5jn/Ru/trWjGeSGS08/gs2IxM+zLfIlD1RCRVtUHp7v2zsProlCiTdU/M=
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:124a:b0:4f6:5279:5c89 with SMTP id
 5614622812f47-57f20849a35mr9604915b6e.47.1796677714394; Mon, 07 Dec 2026
 13:08:34 -0800 (PST)
Date: Mon, 07 Dec 2026 13:08:34 -0800
In-Reply-To: <6aa84f4a.a211d2ce.1a5198.029a.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b172052.7375a9b9.1d867b.1505.GAE@google.com>
Subject: Re: [syzbot] [btrfs?] possible deadlock in join_transaction (4)
From: syzbot <syzbot+e394e20544a6531e8243@syzkaller.appspotmail.com>
To: bigeasy@linutronix.de, clm@fb.com, dsterba@suse.com, 
	gregkh@linuxfoundation.org, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mason@kernel.org, 
	syzkaller-bugs@googlegroups.com, tj@kernel.org
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    292ac9b693fa Linux 7.4-rc6
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1205b089580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d07b2352498f5906
dashboard link: https://syzkaller.appspot.com/bug?extid=e394e20544a6531e8243
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=12fa3fbd580000

The issue was bisected by AI to:

commit 9aab10a0249eab4ec77c6a5e4f66442610c12a09
Author: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Date:   Thu Feb 13 14:50:21 2025 +0000

    kernfs: Don't re-lock kernfs_root::kernfs_rwsem in kernfs_fop_readdir().

reasoning:      https://syzkaller.appspot.com/ai_job?id=0c7efaf1-9b75-4c7e-ba84-5a0fc5db3f2b

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+e394e20544a6531e8243@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9aab10a0249e ("kernfs: Don't re-lock kernfs_root::kernfs_rwsem in kernfs_fop_readdir().")

BTRFS info (device loop32): use zstd compression, level 3
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor563/6038 is trying to acquire lock:
ffff88802f1fe4a0 (btrfs-tree-01){.+.+}-{4:4}, at: btrfs_tree_read_lock_nested+0x45/0x250 fs/btrfs/locking.c:146

but task is already holding lock:
ffff88805c4966a0 (btrfs_trans_num_extwriters){.+.+}-{0:0}, at: join_transaction+0xc4d/0x1030 fs/btrfs/transaction.c:327

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #10 (btrfs_trans_num_extwriters){.+.+}-{0:0}:
       join_transaction+0x180/0x1030 fs/btrfs/transaction.c:346
       start_transaction+0x7a6/0x1870 fs/btrfs/transaction.c:755
       btrfs_dirty_inode+0x9f/0x190 fs/btrfs/inode.c:6386
       touch_atime+0x2f8/0x670 fs/inode.c:2347
       file_accessed include/linux/fs.h:2288 [inline]
       btrfs_file_mmap_prepare+0x172/0x1f0 fs/btrfs/file.c:2010
       vfs_mmap_prepare include/linux/fs.h:2078 [inline]
       call_mmap_prepare mm/vma.c:2986 [inline]
       __mmap_region mm/vma.c:3103 [inline]
       mmap_region+0x1191/0x2820 mm/vma.c:3201
       do_mmap+0xe0a/0x1300 mm/mmap.c:573
       vm_mmap_pgoff+0x27a/0x520 mm/util.c:581
       ksys_mmap_pgoff+0x4dc/0x760 mm/mmap.c:619
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #9 (btrfs_trans_num_writers){.+.+}-{0:0}:
       __lock_release kernel/locking/lockdep.c:5627 [inline]
       lock_release+0x1a3/0x3c0 kernel/locking/lockdep.c:5964
       percpu_up_read include/linux/percpu-rwsem.h:114 [inline]
       __sb_end_write include/linux/fs/super.h:14 [inline]
       sb_end_intwrite+0x26/0x190 include/linux/fs/super.h:101
       __btrfs_end_transaction+0x237/0x640 fs/btrfs/transaction.c:1126
       btrfs_dirty_inode+0x14c/0x190 fs/btrfs/inode.c:6400
       touch_atime+0x2f8/0x670 fs/inode.c:2347
       file_accessed include/linux/fs.h:2288 [inline]
       btrfs_file_mmap_prepare+0x172/0x1f0 fs/btrfs/file.c:2010
       vfs_mmap_prepare include/linux/fs.h:2078 [inline]
       call_mmap_prepare mm/vma.c:2986 [inline]
       __mmap_region mm/vma.c:3103 [inline]
       mmap_region+0x1191/0x2820 mm/vma.c:3201
       do_mmap+0xe0a/0x1300 mm/mmap.c:573
       vm_mmap_pgoff+0x27a/0x520 mm/util.c:581
       ksys_mmap_pgoff+0x4dc/0x760 mm/mmap.c:619
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #8 (&mm->mmap_lock){++++}-{4:4}:
       __might_fault+0xcb/0x130 mm/memory.c:7602
       _copy_from_iter+0x100/0x1680 lib/iov_iter.c:271
       copy_from_iter include/linux/uio.h:236 [inline]
       copy_from_iter_full include/linux/uio.h:253 [inline]
       skb_do_copy_data_nocache include/net/sock.h:2346 [inline]
       skb_copy_to_page_nocache include/net/sock.h:2372 [inline]
       tcp_sendmsg_locked+0x244e/0x57c0 net/ipv4/tcp.c:1324
       tcp_sendmsg+0x2f/0x50 net/ipv4/tcp.c:1467
       sock_sendmsg_nosec+0x10f/0x190 net/socket.c:801
       __sock_sendmsg net/socket.c:818 [inline]
       sock_write_iter+0x2de/0x3e0 net/socket.c:1269
       new_sync_write fs/read_write.c:575 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:667
       ksys_write+0x150/0x270 fs/read_write.c:719
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #7 (sk_lock-AF_INET){+.+.}-{0:0}:
       lock_sock_nested+0x41/0x100 net/core/sock.c:3914
       lock_sock include/net/sock.h:1717 [inline]
       tcp_sendmsg+0x21/0x50 net/ipv4/tcp.c:1466
       sock_sendmsg_nosec+0x10f/0x190 net/socket.c:801
       __sock_sendmsg net/socket.c:818 [inline]
       sock_sendmsg+0x1ca/0x2d0 net/socket.c:841
       __sock_xmit+0x233/0x510 drivers/block/nbd.c:585
       sock_xmit drivers/block/nbd.c:614 [inline]
       nbd_send_cmd+0x87a/0x1cc0 drivers/block/nbd.c:724
       nbd_handle_cmd drivers/block/nbd.c:1177 [inline]
       nbd_queue_rq+0xe25/0xff0 drivers/block/nbd.c:1207
       blk_mq_dispatch_rq_list+0x499/0x1990 block/blk-mq.c:2141
       __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
       blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
       __blk_mq_sched_dispatch_requests+0xd36/0x1580 block/blk-mq-sched.c:307
       blk_mq_sched_dispatch_requests+0xd7/0x190 block/blk-mq-sched.c:329
       blk_mq_run_work_fn+0x167/0x2f0 block/blk-mq.c:2556
       process_one_work kernel/workqueue.c:3507 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3590
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3671
       kthread+0x38b/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #6 (&nsock->tx_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       nbd_handle_cmd drivers/block/nbd.c:1143 [inline]
       nbd_queue_rq+0x373/0xff0 drivers/block/nbd.c:1207
       blk_mq_dispatch_rq_list+0x499/0x1990 block/blk-mq.c:2141
       __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
       blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
       __blk_mq_sched_dispatch_requests+0xd36/0x1580 block/blk-mq-sched.c:307
       blk_mq_sched_dispatch_requests+0xd7/0x190 block/blk-mq-sched.c:329
       blk_mq_run_work_fn+0x167/0x2f0 block/blk-mq.c:2556
       process_one_work kernel/workqueue.c:3507 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3590
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3671
       kthread+0x38b/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #5 (&cmd->lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       nbd_queue_rq+0xc1/0xff0 drivers/block/nbd.c:1199
       blk_mq_dispatch_rq_list+0x499/0x1990 block/blk-mq.c:2141
       __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
       blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
       __blk_mq_sched_dispatch_requests+0xd36/0x1580 block/blk-mq-sched.c:307
       blk_mq_sched_dispatch_requests+0xd7/0x190 block/blk-mq-sched.c:329
       blk_mq_run_work_fn+0x167/0x2f0 block/blk-mq.c:2556
       process_one_work kernel/workqueue.c:3507 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3590
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3671
       kthread+0x38b/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #4 (set->srcu){.+.+}-{0:0}:
       srcu_lock_sync include/linux/srcu.h:261 [inline]
       __synchronize_srcu+0xca/0x2f0 kernel/rcu/srcutree.c:1662
       elevator_switch+0x1e8/0x7b0 block/elevator.c:576
       elevator_change+0x2fa/0x480 block/elevator.c:681
       elevator_set_default+0x375/0x440 block/elevator.c:754
       blk_register_queue+0x404/0x4f0 block/blk-sysfs.c:992
       __add_disk+0x6b8/0xdb0 block/genhd.c:531
       add_disk_fwnode+0x100/0x3a0 block/genhd.c:600
       add_disk include/linux/blkdev.h:799 [inline]
       nbd_dev_add+0x733/0xb60 drivers/block/nbd.c:2027
       nbd_init+0x168/0x1f0 drivers/block/nbd.c:2744
       do_one_initcall+0x250/0x870 init/main.c:1432
       do_initcall_level+0x10a/0x1a0 init/main.c:1494
       do_initcalls+0x59/0xa0 init/main.c:1510
       kernel_init_freeable+0x29d/0x3e0 init/main.c:1745
       kernel_init+0x22/0x1d0 init/main.c:1635
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #3 (&q->elevator_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       elevator_change+0x1af/0x480 block/elevator.c:679
       elv_iosched_store+0x50e/0x630 block/elevator.c:831
       queue_attr_store+0x207/0x2b0 block/blk-sysfs.c:906
       kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
       new_sync_write fs/read_write.c:575 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:667
       ksys_write+0x150/0x270 fs/read_write.c:719
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (&q->q_usage_counter(io)#69){++++}-{0:0}:
       bio_queue_enter block/blk.h:95 [inline]
       blk_mq_submit_bio+0x7c6/0x2eb0 block/blk-mq.c:3149
       __submit_bio_noacct_mq block/blk-core.c:755 [inline]
       submit_bio_noacct_nocheck+0x2fe/0xb80 block/blk-core.c:789
       btrfs_submit_chunk fs/btrfs/bio.c:823 [inline]
       btrfs_submit_bbio+0x132d/0x1ee0 fs/btrfs/bio.c:882
       read_extent_buffer_pages_nowait+0x747/0x860 fs/btrfs/extent_io.c:4381
       read_extent_buffer_pages+0x22/0x100 fs/btrfs/extent_io.c:4390
       btrfs_read_extent_buffer+0x9d/0x730 fs/btrfs/disk-io.c:236
       read_block_for_search+0x67e/0xa40 fs/btrfs/ctree.c:1569
       btrfs_search_slot+0x147a/0x2d20 fs/btrfs/ctree.c:2198
       btrfs_init_root_free_objectid+0xf5/0x290 fs/btrfs/disk-io.c:5071
       btrfs_init_fs_root+0x204/0x3b0 fs/btrfs/disk-io.c:1114
       btrfs_get_root_ref+0x3d2/0x980 fs/btrfs/disk-io.c:1367
       btrfs_get_fs_root fs/btrfs/disk-io.c:1428 [inline]
       open_ctree+0x2d07/0x4140 fs/btrfs/disk-io.c:3818
       btrfs_fill_super fs/btrfs/super.c:971 [inline]
       btrfs_get_tree_super fs/btrfs/super.c:1956 [inline]
       btrfs_get_tree_subvol fs/btrfs/super.c:2099 [inline]
       btrfs_get_tree+0x10cf/0x1a00 fs/btrfs/super.c:2133
       vfs_get_tree+0x92/0x2a0 fs/super.c:1881
       fc_mount fs/namespace.c:1282 [inline]
       do_new_mount_fc fs/namespace.c:3941 [inline]
       do_new_mount+0x325/0xb00 fs/namespace.c:4017
       do_mount fs/namespace.c:4381 [inline]
       __do_sys_mount fs/namespace.c:4608 [inline]
       __se_sys_mount+0x31d/0x420 fs/namespace.c:4585
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (btrfs-tree-00){.+.+}-{4:4}:
       down_read_nested+0x47/0x320 kernel/locking/rwsem.c:1709
       btrfs_tree_read_lock_nested+0x45/0x250 fs/btrfs/locking.c:146
       btrfs_tree_read_lock fs/btrfs/locking.h:188 [inline]
       read_block_for_search+0x617/0xa40 fs/btrfs/ctree.c:1563
       btrfs_search_slot+0x147a/0x2d20 fs/btrfs/ctree.c:2198
       btrfs_init_root_free_objectid+0xf5/0x290 fs/btrfs/disk-io.c:5071
       btrfs_init_fs_root+0x204/0x3b0 fs/btrfs/disk-io.c:1114
       btrfs_get_root_ref+0x3d2/0x980 fs/btrfs/disk-io.c:1367
       btrfs_get_fs_root fs/btrfs/disk-io.c:1428 [inline]
       open_ctree+0x2d07/0x4140 fs/btrfs/disk-io.c:3818
       btrfs_fill_super fs/btrfs/super.c:971 [inline]
       btrfs_get_tree_super fs/btrfs/super.c:1956 [inline]
       btrfs_get_tree_subvol fs/btrfs/super.c:2099 [inline]
       btrfs_get_tree+0x10cf/0x1a00 fs/btrfs/super.c:2133
       vfs_get_tree+0x92/0x2a0 fs/super.c:1881
       fc_mount fs/namespace.c:1282 [inline]
       do_new_mount_fc fs/namespace.c:3941 [inline]
       do_new_mount+0x325/0xb00 fs/namespace.c:4017
       do_mount fs/namespace.c:4381 [inline]
       __do_sys_mount fs/namespace.c:4608 [inline]
       __se_sys_mount+0x31d/0x420 fs/namespace.c:4585
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (btrfs-tree-01){.+.+}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
       down_read_nested+0x47/0x320 kernel/locking/rwsem.c:1709
       btrfs_tree_read_lock_nested+0x45/0x250 fs/btrfs/locking.c:146
       btrfs_tree_read_lock fs/btrfs/locking.h:188 [inline]
       btrfs_read_lock_root_node+0x3f/0xd0 fs/btrfs/locking.c:267
       btrfs_search_slot_get_root fs/btrfs/ctree.c:1740 [inline]
       btrfs_search_slot+0x66c/0x2d20 fs/btrfs/ctree.c:2070
       btrfs_lookup_file_extent+0xe6/0x140 fs/btrfs/file-item.c:265
       btrfs_drop_extents+0x444/0x29b0 fs/btrfs/file.c:170
       __cow_file_range_inline+0x270/0x1000 fs/btrfs/inode.c:638
       run_delalloc_inline fs/btrfs/inode.c:2354 [inline]
       btrfs_run_delalloc_range+0x1932/0x1e80 fs/btrfs/inode.c:2410
       writepage_delalloc+0x10a4/0x1c60 fs/btrfs/extent_io.c:1685
       extent_writepage fs/btrfs/extent_io.c:2081 [inline]
       extent_write_cache_pages fs/btrfs/extent_io.c:2834 [inline]
       btrfs_writepages+0x15df/0x2830 fs/btrfs/extent_io.c:2965
       do_writepages+0x338/0x560 mm/page-writeback.c:2562
       filemap_writeback mm/filemap.c:386 [inline]
       filemap_fdatawrite_range+0x1ef/0x2f0 mm/filemap.c:411
       btrfs_fdatawrite_range+0x54/0xf0 fs/btrfs/file.c:3872
       btrfs_wait_ordered_range+0x59/0x260 fs/btrfs/ordered-data.c:910
       btrfs_fallocate+0xbc8/0x1df0 fs/btrfs/file.c:3162
       vfs_fallocate+0x65a/0x7e0 fs/open.c:338
       ksys_fallocate fs/open.c:362 [inline]
       __do_sys_fallocate fs/open.c:367 [inline]
       __se_sys_fallocate fs/open.c:365 [inline]
       __x64_sys_fallocate+0xbf/0x110 fs/open.c:365
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  btrfs-tree-01 --> btrfs_trans_num_writers --> btrfs_trans_num_extwriters

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(btrfs_trans_num_extwriters);
                               lock(btrfs_trans_num_writers);
                               lock(btrfs_trans_num_extwriters);
  rlock(btrfs-tree-01);

 *** DEADLOCK ***

locks held by syz-executor563/6038: 6, on CPU#0:
 #0: ffff88802b5a0478 (sb_writers#12){.+.+}-{0:0}, at: file_start_write include/linux/fs.h:2767 [inline]
 #0: ffff88802b5a0478 (sb_writers#12){.+.+}-{0:0}, at: vfs_fallocate+0x5e0/0x7e0 fs/open.c:337
 #1: ffff888072234fa0 (&sb->s_type->i_mutex_key#24){+.+.}-{4:4}, at: inode_lock include/linux/fs.h:1029 [inline]
 #1: ffff888072234fa0 (&sb->s_type->i_mutex_key#24){+.+.}-{4:4}, at: btrfs_inode_lock+0x51/0xe0 fs/btrfs/inode.c:365
 #2: ffff888072234e38 (&ei->i_mmap_lock){+.+.}-{4:4}, at: btrfs_inode_lock+0xcb/0xe0 fs/btrfs/inode.c:368
 #3: ffff88802b5a0668 (sb_internal#2){.+.+}-{0:0}, at: __cow_file_range_inline+0x161/0x1000 fs/btrfs/inode.c:624
 #4: ffff88805c496678 (btrfs_trans_num_writers){.+.+}-{0:0}, at: join_transaction+0xc4d/0x1030 fs/btrfs/transaction.c:327
 #5: ffff88805c4966a0 (btrfs_trans_num_extwriters){.+.+}-{0:0}, at: join_transaction+0xc4d/0x1030 fs/btrfs/transaction.c:327

stack backtrace:
CPU: 0 UID: 0 PID: 6038 Comm: syz-executor563 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
 down_read_nested+0x47/0x320 kernel/locking/rwsem.c:1709
 btrfs_tree_read_lock_nested+0x45/0x250 fs/btrfs/locking.c:146
 btrfs_tree_read_lock fs/btrfs/locking.h:188 [inline]
 btrfs_read_lock_root_node+0x3f/0xd0 fs/btrfs/locking.c:267
 btrfs_search_slot_get_root fs/btrfs/ctree.c:1740 [inline]
 btrfs_search_slot+0x66c/0x2d20 fs/btrfs/ctree.c:2070
 btrfs_lookup_file_extent+0xe6/0x140 fs/btrfs/file-item.c:265
 btrfs_drop_extents+0x444/0x29b0 fs/btrfs/file.c:170
 __cow_file_range_inline+0x270/0x1000 fs/btrfs/inode.c:638
 run_delalloc_inline fs/btrfs/inode.c:2354 [inline]
 btrfs_run_delalloc_range+0x1932/0x1e80 fs/btrfs/inode.c:2410
 writepage_delalloc+0x10a4/0x1c60 fs/btrfs/extent_io.c:1685
 extent_writepage fs/btrfs/extent_io.c:2081 [inline]
 extent_write_cache_pages fs/btrfs/extent_io.c:2834 [inline]
 btrfs_writepages+0x15df/0x2830 fs/btrfs/extent_io.c:2965
 do_writepages+0x338/0x560 mm/page-writeback.c:2562
 filemap_writeback mm/filemap.c:386 [inline]
 filemap_fdatawrite_range+0x1ef/0x2f0 mm/filemap.c:411
 btrfs_fdatawrite_range+0x54/0xf0 fs/btrfs/file.c:3872
 btrfs_wait_ordered_range+0x59/0x260 fs/btrfs/ordered-data.c:910
 btrfs_fallocate+0xbc8/0x1df0 fs/btrfs/file.c:3162
 vfs_fallocate+0x65a/0x7e0 fs/open.c:338
 ksys_fallocate fs/open.c:362 [inline]
 __do_sys_fallocate fs/open.c:367 [inline]
 __se_sys_fallocate fs/open.c:365 [inline]
 __x64_sys_fallocate+0xbf/0x110 fs/open.c:365
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f3619e2a59e
Code: 08 0f 85 f5 e2 ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 90 41 57 41 56 4d 89 c6 41 55 4d 89 cd 41 54 55 53 48 83 ec 08
RSP: 002b:00007ffc94521a68 EFLAGS: 00000246 ORIG_RAX: 000000000000011d
RAX: ffffffffffffffda RBX: 00005555801d5400 RCX: 00007f3619e2a59e
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000003
RBP: 00007f3619db9000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000001000 R11: 0000000000000246 R12: 00007ffc94521dc0
R13: 0000000000000020 R14: 00007ffc94521d40 R15: 0000000000000004
 </TASK>
