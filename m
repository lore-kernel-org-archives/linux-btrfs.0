Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960531;
	b=VZpvWeruERoU+2d2mP4Ng+rMC1i3WujnOElVP8Fbgx1gLwQFLl5SaGk6IkTJBZzDzqSA
	 3Vd0CJNr0H1Sb3IBqUWsXLkQ6qDz8OTD+CWg6YGTNXUjFje/6EWq56i8132OIdPD6+TaV
	 +Qh5FLbQaH8qg4MiPRnnxymJfqrRNJvVNafqetwZXCajqTxmx7S6L/3mPjafg20y+MbnA
	 CorlkS3QdbFj1UvCUMIul+WjckH7za+I6d8H0EfaABPzDd7c28J8Q2rftQvfXvmaregfn
	 2WzZLT+pLEzk9TzS0D43oVjgBhusv91Yh3inJbFHCtT5gEpaYLtXnVh2EJaDon5JgHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960531;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=Sx6zO3HsEr3fyS332sC4I8dNysg4sxS79H2XOMTd3wU=;
	b=OV29aLyTv9FMDIzyZn8jafP5on9CD9EQIYNwx1Gdml5egg1UTlBzs7iJ/O/XunTA4v3M
	 KVOKYw5AHBfuhk9rLCZAK4+mYAo/h/NBZmL2UekTdWwEOVVRQhGjrqfCmE7rGMZpkm8Tl
	 Q7qOwTCBeRhpa9arboHFeOcQURQcG1xfh793FtgxUYWtJLrTbAMwAhtpwU6r30IHYDvyx
	 IX86LjdD2wz8/DEZQfwE8LS2Wy6EjW4qgzscL8gbNxH+BcG64ouEyuLz5wROiwrULnVmc
	 oLxiFHDrc+0zXh9bRI8/YIcQvakXStb7Kxn/mH9kNOVSR2fU65cJi1siK6Hh21F1zgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F260606A334
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 17:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F260606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c55ba309c2so1078473b6e.1
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 09:28:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960530; x=1798565330;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Sx6zO3HsEr3fyS332sC4I8dNysg4sxS79H2XOMTd3wU=;
        b=alYaL2O0VpV+43239wYXOudR2td8tuGwtcm+MyQldb8R7/aIUgUl/rpJZone1aSb3a
         hnot+3A26Wo0fhKNjl0RoRegaiRm3ooQZw6ioSRkp1euqr3EAZkVtbu74JPrK15j1H9w
         RgwNefzHFcVIzN9bMHY9K+FyGdNNdMXxCn3BPLvE6Kr5Ix4fLsZ5NY7UAMaWQQ2qAMkV
         oihxhkUUlydkHgT7uNqFX7A7gL+GXpqangKkHM2r38DGhB+LK/s+fchcy9QobgzmFRB2
         eXToMWO3KkLe1wQjGwmMtN5Jp9lw6i6uqDoVhGh2zhKGw1PC/0lzssE2xGoylhp2EIrH
         T+8w==
X-Forwarded-Encrypted: i=1; AL+hErGYMHq3SVEWhA0xiKV6HehtYeHPgcFgVxRvDz52Fr+ZKaJ2WSmNwjMuwU5n9JNdSKorOfghLR7qQSuzOg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLjxQT0M1A7vdZ8wJCDJJZBPu0PlNaZ8eeRpj3EeBW/FvHG/C1
	FfjLJQsxFJLT3LRHNJe32+xJ9yYFAAMKTYF8YI9rF1a6xJXYz0fqYwV285HGEEYyJzyJFW7VC07
	MvviPMzMUOiFvrrHIfkQTaaL8IevpvA4HEFYstRPlrvbbv/bzLYqKjJcPHc4=
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:508c:b0:572:86c8:6b4c with SMTP id
 5614622812f47-5899a08c5f8mr2305145b6e.6.1797960530073; Tue, 22 Dec 2026
 09:28:50 -0800 (PST)
Date: Tue, 22 Dec 2026 09:28:50 -0800
In-Reply-To: <6af131f2.44d55313.247daf.0001.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2ab352.eb87b31e.378437.000b.GAE@google.com>
Subject: Re: [syzbot] [btrfs?] WARNING in btrfs_put_root
From: syzbot <syzbot+55d1814e49f1fc0ba542@syzkaller.appspotmail.com>
To: dsterba@suse.com, fdmanana@suse.com, josef@toxicpanda.com, 
	linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org, mason@kernel.org, 
	pavankumaryalagada@gmail.com, quwenruo.btrfs@gmx.com, 
	skhan@linuxfoundation.org, syzkaller-bugs@googlegroups.com, wqu@suse.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    c912c0c963de Merge tag 'for-linus' of git://git.kernel.org..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=122ce365580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=fb118c1d1ca887f8
dashboard link: https://syzkaller.appspot.com/bug?extid=55d1814e49f1fc0ba542
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=10bbdfd9580000

AI-generated root cause summary:
When a Btrfs filesystem encounters a transaction abort (reported in state EA),
inodes being evicted during unmount (particularly via delayed iputs in
close_ctree(), which runs after btrfs_error_commit_super()) fail to persist
their delayed inode updates in btrfs_commit_inode_delayed_inode() because
transaction joining fails. In btrfs_evict_inode(), this error causes execution
to jump directly to the out label, bypassing btrfs_kill_delayed_inode_items().
Because the delayed items remain uncleaned, __btrfs_release_delayed_node()
re-queues the delayed node into delayed_root->node_list and retains a reference,
preventing refcount_dec_and_test() from hitting zero and skipping
xa_erase(&root->delayed_nodes, ...). When the root is finally freed in
btrfs_put_root(), root->delayed_nodes is still non-empty, triggering
WARN_ON(!xa_empty(&root->delayed_nodes)).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=55d1814e49f1fc0ba542

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+55d1814e49f1fc0ba542@syzkaller.appspotmail.com

BTRFS info (device loop0): enabling ssd optimizations
BTRFS info (device loop0): turning on async discard
BTRFS info (device loop0): last unmount of filesystem 395ef67a-297e-477c-816d-cd80a5b93e5d
------------[ cut here ]------------
!xa_empty(&root->delayed_nodes)
WARNING: fs/btrfs/disk-io.c:1912 at btrfs_put_root+0x1f9/0x250 fs/btrfs/disk-io.c:1912, CPU#1: syz-executor108/6072
Modules linked in:
CPU: 1 UID: 0 PID: 6072 Comm: syz-executor108 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:btrfs_put_root+0x1f9/0x250 fs/btrfs/disk-io.c:1912
Code: 28 0b fe e8 09 91 9e fd 48 8d bb 40 05 00 00 90 0f 0b 90 e8 29 df e5 07 e9 9b fe ff ff e8 ef 90 9e fd 48 8d bb 90 05 00 00 90 <0f> 0b 90 e8 0f df e5 07 e9 ad fe ff ff e8 d5 90 9e fd 90 0f 0b 90
RSP: 0018:ffffc90002eafd18 EFLAGS: 00010293
RAX: ffffffff842bd091 RBX: ffff88803096e000 RCX: ffff88803097ddc0
RDX: 0000000000000000 RSI: 0000000000000001 RDI: ffff88803096e590
RBP: 0000000000000001 R08: ffff88803096e62b R09: 1ffff1100612dcc5
R10: dffffc0000000000 R11: ffffed100612dcc6 R12: dffffc0000000000
R13: ffff88802b90d1d8 R14: ffff88803096e5d8 R15: dffffc0000000000
FS:  000055556caa9400(0000) GS:ffff8881234c1000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f0556f80340 CR3: 000000007a7a3000 CR4: 0000000000350ef0
Call Trace:
 <TASK>
 btrfs_free_fs_info+0x252/0x360 fs/btrfs/disk-io.c:1272
 deactivate_locked_super+0xbe/0x110 fs/super.c:655
 cleanup_mnt+0x204/0x2a0 fs/namespace.c:1420
 task_work_run+0x1d9/0x260 kernel/task_work.c:233
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
 exit_to_user_mode_loop+0x204/0x770 kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [inline]
 syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
 do_syscall_64+0x336/0x540 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fb93707e3a7
Code: bf 41 4d 56 53 b8 9d 00 00 00 0f 05 83 f8 ea 75 a2 c7 05 c4 7c 08 00 00 00 00 00 eb 96 e8 71 08 00 00 90 b8 a6 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 c7 c2 d8 ff ff ff f7 d8 64 89 02 b8
RSP: 002b:00007ffc5cec88e8 EFLAGS: 00000246 ORIG_RAX: 00000000000000a6
RAX: 0000000000000000 RBX: 0000000000000001 RCX: 00007fb93707e3a7
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 00007fb9370d50d7
RBP: 00007fb9370d55b6 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffc5cec8960
R13: 00000000ffffffff R14: 00007fb9370d50d7 R15: 000055556caa93d8
 </TASK>
