Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907965;
	b=wC4zEKaq39/jwDiBiutuiFCFBQr+iMMZFVavw90SslM3HRg1FMI5zQU488h25bUb43s5
	 N9FBdfDSXTRovrA7QBr+m3CbPBF9Iep2rbABHX/cU53GFfO/MvGOGC+LDhShQVOziP71t
	 0iUZXeb15B2NQkbRBjDKMcJrwwJMBEzTYX1g7iA4Q94jmVw54WrQVL0CCYNbBjGKf5mu3
	 PKg2nZI2RVA2dpogglG2FSTSRNUCy+k+W1Jq6cDQlNeFzY8gJCFkDUAHxQZYQLbOzPT7Z
	 u0+65k5r2hzAdNR4zkfTN8KP7Ubtjl2JS8psgENPiVuf1TFX+VNrgsPGvAZiy1NvAEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907965;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=kLhTIAv3KV2w+gbIXdzV2bu4EKusn8WGsQMvjvoiBiw=;
	b=hCS7tysVS5IsSFS54o/sXNleddjEnOFWBxsAOv2Ddp79uqx2Ho+2iGa9HWJz1xR/oV3j
	 Ohtae9L2PSjejxFmwBmMU1rvW2thPXUZ8943zbtHdOmkL5oh80RViWpH9hXjWkQkhy5V6
	 Dmlzn509ePOgy0FX8YFArKTFyYOYoTwibiMXdGi2hlMmbDbh9jC56/tE+bC8YwfeH1quZ
	 U6Nb1n2Fl/NSDUii/rhy6faF62KN2V+zmXwgU42YB1OhQ2SNRQi45LW16nsQ2CNgLU0aP
	 77nYYNFMguL4CoFTJgrdVhW5HiI1SUWJGqiaHP3cUojjtL2a6SooDPxt2PStDsx/juw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2871606A333
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 02:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2871606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-51972b23235so183487fac.1
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 18:52:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907963; x=1798512763;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLhTIAv3KV2w+gbIXdzV2bu4EKusn8WGsQMvjvoiBiw=;
        b=qX07eylJvC6mBfvtvQg5JBU+QIUmub5j0L7TyR60ZlQmqpu+qjFrasJQ51fpUcnD3h
         ORQPJ3dAoReJBNd5bCyoK7HClvNrHSRJxF9GAVydMIgwIDUEADMNtgKL20qiGNYsPDZV
         oTNE+abArJIKMAoiLf89I0cFlzZsN0+fEWBzTnOyiu1RHT3zjkqMa1Hpq0WCjVRT8m42
         hOZV9AksDER3oNnIpc+1IAtb2TBVN4oE/MqHpnshxD5j57HGs/XNhyZ7VUU2CAWHGpAW
         V0mbDsRKwRL4aPwmCZ6xfUZRyGOTz8eGiWs83Tz8XTbGrJlddUSrgPcpG6AmljXKprGg
         9Fdw==
X-Forwarded-Encrypted: i=1; AL+hErEyXs6Y01TOu/OgxaMfZ4DvQ2nA23YaQLT0z+heLvd2wqFFgBIoAWuYyMIjykg/9DDoCpBXj9cggd0IiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcnu7eM3CMwhs5bLKMFROhZjdcacwIm1TuGOFTDVI31N688Io8
	fhymJAJUuoQiZZMV99Osa49lnC6f1hBkYcZ8oWn7pEUnOyE/T6oMOJW61RVVLTsE8K9p1btR7HA
	Qk25j93ZgH9Wh5Iqz5R9beauqtVua1vN6gIRksoO+udLEeZmWTDvJd1XMbpQ=
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1524:b0:588:2622:1181 with SMTP id
 5614622812f47-589a3ea53ccmr658185b6e.59.1797907963637; Mon, 21 Dec 2026
 18:52:43 -0800 (PST)
Date: Mon, 21 Dec 2026 18:52:43 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b29e5fb.7cdf59f4.3936dd.0001.GAE@google.com>
Subject: [syzbot] [btrfs?] KASAN: slab-use-after-free Read in
 replace_file_extents (2)
From: syzbot <syzbot+c435d32981ccbda358da@syzkaller.appspotmail.com>
To: dsterba@suse.com, fdmanana@suse.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mason@kernel.org, 
	syzkaller-bugs@googlegroups.com, wqu@suse.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    d36794e01533 nospec: hide the resulting array index mask f..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=13e7ca6b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d4caaca205c5490b
dashboard link: https://syzkaller.appspot.com/bug?extid=c435d32981ccbda358da
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-d36794e0.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/8b496903b432/vmlinux-d36794e0.xz
kernel image: https://storage.googleapis.com/syzbot-assets/25b7069377a6/bzImage-d36794e0.xz

The issue was bisected by AI to:

commit ae2eb64bfd9762536f60b690840adcdf622cdcce
Author: Filipe Manana <fdmanana@suse.com>
Date:   Fri Jun 5 15:15:37 2026 +0000

    btrfs: fix use-after-free after relocation failure with concurrent COW

reasoning:      https://syzkaller.appspot.com/ai_job?id=6848afc5-f33d-4c99-96d1-2a12ceb85dc3

AI-generated root cause summary:
In btrfs, `btrfs_relocate_block_group()` allocates `rc->data_inode` and
`prepare_to_relocate()` publishes `rc` via `fs_info->reloc_ctl`, allowing
concurrent tree COW paths such as `btrfs_reloc_cow_block()` to borrow `rc` by
incrementing `rc->refs` via `get_reloc_control()`. However, `rc->data_inode` is
not tied to `rc->refs` and is not released in `put_reloc_control()`; instead,
`btrfs_relocate_block_group()` unconditionally calls `iput(rc->data_inode)`
before `put_reloc_control(rc)` without ensuring all borrowed `rc` references
have been dropped. While `relocate_block_group()` calls
`unset_reloc_control(rc)` followed by `btrfs_commit_current_transaction()`, an
aborted transaction or early error causes `btrfs_commit_current_transaction()`
(and `prepare_to_relocate()` error paths) to return without waiting for active
transaction writers to finish. Consequently, `iput(rc->data_inode)` evicts and
RCU-frees the orphan `btrfs_inode` while a `btrfs-endio-write` worker inside
`btrfs_finish_one_ordered()` -> `btrfs_reloc_cow_block()` ->
`replace_file_extents()` -> `get_new_location()` still holds a reference to `rc`
and dereferences `BTRFS_I(reloc_inode)->root`, triggering a slab-use-after-free.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=c435d32981ccbda358da

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+c435d32981ccbda358da@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: ae2eb64bfd97 ("btrfs: fix use-after-free after relocation failure with concurrent COW")

==================================================================
BUG: KASAN: slab-use-after-free in get_new_location fs/btrfs/relocation.c:873 [inline]
BUG: KASAN: slab-use-after-free in replace_file_extents+0x871/0x15e0 fs/btrfs/relocation.c:1019
Read of size 8 at addr ffff8880471210a0 by task kworker/u4:0/13

CPU: 0 UID: 0 PID: 13 Comm: kworker/u4:0 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Workqueue: btrfs-endio-write btrfs_work_helper
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 get_new_location fs/btrfs/relocation.c:873 [inline]
 replace_file_extents+0x871/0x15e0 fs/btrfs/relocation.c:1019
 btrfs_reloc_cow_block+0x504/0xe00 fs/btrfs/relocation.c:5914
 btrfs_force_cow_block+0x9ea/0x1bf0 fs/btrfs/ctree.c:529
 btrfs_cow_block+0x3f1/0xaf0 fs/btrfs/ctree.c:696
 btrfs_search_slot+0xd6b/0x2d20 fs/btrfs/ctree.c:-1
 btrfs_lookup_file_extent+0xe6/0x140 fs/btrfs/file-item.c:265
 btrfs_drop_extents+0x444/0x29b0 fs/btrfs/file.c:170
 insert_reserved_file_extent fs/btrfs/inode.c:3068 [inline]
 insert_ordered_extent_file_extent fs/btrfs/inode.c:3168 [inline]
 btrfs_finish_one_ordered+0x123b/0x2530 fs/btrfs/inode.c:3291
 btrfs_work_helper+0x3a2/0xc50 fs/btrfs/async-thread.c:312
 process_one_work kernel/workqueue.c:3512 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

Allocated by task 5355:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 unpoison_slab_object mm/kasan/common.c:354 [inline]
 __kasan_slab_alloc+0x6c/0x80 mm/kasan/common.c:380
 kasan_slab_alloc include/linux/kasan.h:257 [inline]
 slab_post_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5033 [inline]
 kmem_cache_alloc_lru_noprof+0x29e/0x5f0 mm/slub.c:5066
 btrfs_alloc_inode+0x58/0x370 fs/btrfs/inode.c:8028
 alloc_inode+0x6a/0x1b0 fs/inode.c:338
 iget5_locked_rcu+0x17f/0x220 fs/inode.c:1449
 btrfs_iget_locked fs/btrfs/inode.c:5901 [inline]
 btrfs_iget+0x12e/0x340 fs/btrfs/inode.c:5943
 create_reloc_inode+0x455/0x790 fs/btrfs/relocation.c:3870
 btrfs_relocate_block_group+0x44d/0xaf0 fs/btrfs/relocation.c:5523
 btrfs_relocate_chunk+0x114/0x820 fs/btrfs/volumes.c:3771
 __btrfs_balance+0x1b5f/0x29d0 fs/btrfs/volumes.c:4710
 btrfs_balance+0xaa6/0x1180 fs/btrfs/volumes.c:5097
 btrfs_ioctl_balance+0x3da/0x640 fs/btrfs/ioctl.c:3521
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:584
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 13:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:239 [inline]
 slab_free_hook mm/slub.c:2780 [inline]
 slab_free mm/slub.c:6637 [inline]
 kmem_cache_free+0x184/0x660 mm/slub.c:6764
 rcu_do_batch kernel/rcu/tree.c:2650 [inline]
 rcu_core+0x92e/0x1230 kernel/rcu/tree.c:2919
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 __do_softirq kernel/softirq.c:703 [inline]
 invoke_softirq kernel/softirq.c:542 [inline]
 __irq_exit_rcu+0xc6/0x220 kernel/softirq.c:786
 irq_exit_rcu+0x9/0x30 kernel/softirq.c:809
 instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [inline]
 sysvec_apic_timer_interrupt+0xa6/0xc0 arch/x86/kernel/apic/apic.c:1062
 asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674

Last potentially related work creation:
 kasan_save_stack+0x3e/0x60 mm/kasan/common.c:57
 __kasan_record_aux_stack+0xc5/0xe0 mm/kasan/generic.c:561
 __call_rcu_common kernel/rcu/tree.c:3287 [inline]
 call_rcu+0x86/0x300 kernel/rcu/tree.c:3395
 destroy_inode fs/inode.c:392 [inline]
 evict+0xa27/0xc20 fs/inode.c:853
 btrfs_relocate_block_group+0x7b2/0xaf0 fs/btrfs/relocation.c:5564
 btrfs_relocate_chunk+0x114/0x820 fs/btrfs/volumes.c:3771
 __btrfs_balance+0x1b5f/0x29d0 fs/btrfs/volumes.c:4710
 btrfs_balance+0xaa6/0x1180 fs/btrfs/volumes.c:5097
 btrfs_ioctl_balance+0x3da/0x640 fs/btrfs/ioctl.c:3521
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:584
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff8880471210a0
 which belongs to the cache btrfs_inode of size 2000
The buggy address is located 0 bytes inside of
 freed 2000-byte region [ffff8880471210a0, ffff888047121870)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffff8880471263c0 pfn:0x47120
head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
memcg:ffff888047127cb1
flags: 0x4fff00000000240(workingset|head|node=1|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 04fff00000000240 ffff8880416c4a00 ffff8880416cdb88 ffff8880416cdb88
raw: ffff8880471263c0 00000002000f000c 00000000f5000000 ffff888047127cb1
head: 04fff00000000240 ffff8880416c4a00 ffff8880416cdb88 ffff8880416cdb88
head: ffff8880471263c0 00000002000f000c 00000000f5000000 ffff888047127cb1
head: 04fff00000000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000008
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 3, migratetype Reclaimable, gfp_mask 0xd20d0(__GFP_RECLAIMABLE|__GFP_IO|__GFP_FS|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 5355, tgid 5354 (syz.0.0), ts 87468169214
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1873
 prep_new_page+0x22/0xb0 mm/page_alloc.c:1881
 get_page_from_freelist+0x22a1/0x22e0 mm/page_alloc.c:3963
 __alloc_frozen_pages_noprof+0x211/0x450 mm/page_alloc.c:5505
 alloc_slab_page mm/slub.c:3384 [inline]
 allocate_slab+0x7d/0x5e0 mm/slub.c:3499
 new_slab mm/slub.c:3550 [inline]
 refill_objects+0x2d5/0x350 mm/slub.c:7554
 refill_sheaf mm/slub.c:2917 [inline]
 __pcs_replace_empty_main+0x2c8/0x6c0 mm/slub.c:4811
 alloc_from_pcs mm/slub.c:4887 [inline]
 slab_alloc_node mm/slub.c:5021 [inline]
 kmem_cache_alloc_lru_noprof+0x37e/0x5f0 mm/slub.c:5066
 btrfs_alloc_inode+0x58/0x370 fs/btrfs/inode.c:8028
 alloc_inode+0x6a/0x1b0 fs/inode.c:338
 new_inode+0x1f/0x170 fs/inode.c:1192
 btrfs_init_btree_inode fs/btrfs/disk-io.c:2003 [inline]
 open_ctree+0x5e3/0x4140 fs/btrfs/disk-io.c:3462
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
page_owner free stack trace missing

Memory state around the buggy address:
 ffff888047120f80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff888047121000: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>ffff888047121080: fc fc fc fc fa fb fb fb fb fb fb fb fb fb fb fb
                               ^
 ffff888047121100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff888047121180: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
