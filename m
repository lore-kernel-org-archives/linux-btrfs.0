Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820678;
	b=UtzlF/EKgik93wJCEIkaaUxy6X+1v2huwg5doCeXnpqihcG3GraKa7XO2US1V6vFnrt1
	 g+YZ5Vnw7y9g64m4i1M3DHGO+yPlWsFeK+AhgTtWsM0FoJLBQ6crnG7DpdIsSZw5wSCsO
	 U37WBPNXcMbNFvUbhfzW6f+JbxLC/fcH0RIC7m1X9eBNefq1TmIbxeEuBnvYllQQnMfIf
	 jQRYm0i+mgq+XADWFnGRgvEeM/dO+AtKh3meJoP5Q7aKuVzf8HI9fPYFyzFCpLOkP7qyc
	 SXeqtkddFHnoyvNr43GLtbsA0su/Slkwjh1UU5dPQ51dgaLnA+H/28wm5SzApQ9VQ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820678;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=2wfBdEC+vOrITXXMfX9ofzQqugdP+il4R/XgQyMduqM=;
	b=TT0m+lvLrGJhmOnVd4Nt0Wfjmknl8UCBzjthg0g62xN/q6hwy3RNcfTSWkxi/49FzeXY
	 tUgnRxaucFA+P5lH74JemiZHant+GHF/vsHNJuEaSPWMls3UOAh05zb4yo68VGtedb+hX
	 vhOU5k+KagFvKZdHCqRAky8CR6GVla2oXPhOC1/foAyA3B+lwwR/CAELhakcq9adsUpIl
	 pcKX7DM7kpA7Iwg4Ff6UaCPRNF1wif8pvCYVXU737xsrWbuEvoqCgNt6TT8ouhxQgk+lP
	 ZrMBEXCcJ5hQ4Lh98EVzHluEIsCJXldL/nP09Y+EF8btif/5rKewAB6VQy9wvTs92eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DE8606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 02:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86667bee548so605912a34.1
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 18:37:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820676; x=1798425476;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2wfBdEC+vOrITXXMfX9ofzQqugdP+il4R/XgQyMduqM=;
        b=Qc5Ry0bA/9oB3RD8Heaf6Xh+IVJ+zbaAWLMlSvDlyz4eREBe/r3NrSg+yUGZwMbiaR
         aFdU7M1o5HMr4+9/s4eaupN8DtJrQ7iEjwOVsswLGpGGEGZlDUpI+fxVjYEe28fkEBpZ
         rNebN98L9/oexEzZ6y/5PzNwXHLFIEsrI53ZAP2BQ63d8oJscbVOjpPMuMY1CzAiIh8K
         IdisYTjiEWhovofCYgvqi9ZkK4GJI37+WKSHl1vE2jKqPsLM9nt9IAUcKpewYwO8j/j3
         X4HGSdPz0uTWoXqG7Lwd7G9ofAwpiaNUrSUHx3GEIbmkt3rAE9z3SQhzaJpKqHObHdED
         cvJQ==
X-Forwarded-Encrypted: i=1; AL+hErEz5jCmSvhwEmKa95suqsXZA74ilCnrsEsx/9CDXAuwCzbJvWOsx3LObLlieJtih1EXdfo8KfdUMqrgTQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeN5+qTz3x7FZ6U7dNwkRaLFmwApHPKDxr2FoFDmqk6emO5c7A
	ZP7M7+m4ZS/qe4+jyCB/1OuMOo+7rHLXsLu0w3m23BpTFCLhZStPZK1qyXa8jOYHQNrDMm1HN7k
	RSJGg1i0QxpxSPj+4TWSTHVdH7/TQuanBjnh5JHJbHalXCt4jh+GsTEOJVT0=
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c1d3:b0:4d6:92d4:c804 with SMTP id
 5614622812f47-58542d00b00mr4744637b6e.60.1797820676711; Sun, 20 Dec 2026
 18:37:56 -0800 (PST)
Date: Sun, 20 Dec 2026 18:37:56 -0800
In-Reply-To: <6ae88b9e.64e51036.15cf6a.0027.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b289104.17e21be8.380889.020b.GAE@google.com>
Subject: Re: [syzbot] [btrfs?] WARNING in btrfs_release_global_block_rsv (3)
From: syzbot <syzbot+7ec60f4482abeecb0fd8@syzkaller.appspotmail.com>
To: dsterba@suse.com, fdmanana@kernel.org, jbacik@fb.com, 
	linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org, mason@kernel.org, 
	shishunbo@cmss.chinamobile.com, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    1e61db4fe7c3 Merge tag 'i2c-fixes-7.4-rc8' of git://git.ke..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=11382687580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=2948e4914ba7b703
dashboard link: https://syzkaller.appspot.com/bug?extid=7ec60f4482abeecb0fd8
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=110e19e9580000

The issue was bisected by AI to:

commit ba2c4d4e3bda7d6de2bc616ae6715e0a0725b294
Author: Josef Bacik <jbacik@fb.com>
Date:   Mon Dec 3 15:20:33 2018 +0000

    btrfs: introduce delayed_refs_rsv

reasoning:      https://syzkaller.appspot.com/ai_job?id=14f1907a-5858-4ee5-a912-04b861fe10e0

AI-generated root cause summary:
In Btrfs, when an extent is freed and reallocated with a smaller size before its
delayed refs are processed, update_existing_head_ref() overwrites
existing->num_bytes with the new size before adjusting checksum deletion
accounting. When existing->total_ref_mod transitions from negative to
non-negative, btrfs_delayed_refs_rsv_release() calculates and releases fewer
csum leaves than were originally accounted in add_delayed_ref_head(). This
permanently leaks delayed_refs_rsv size and reserved space, leading to metadata
space exhaustion (premature -ENOSPC) during runtime and triggering a WARNING on
unmount in btrfs_release_global_block_rsv().

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=7ec60f4482abeecb0fd8

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+7ec60f4482abeecb0fd8@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: ba2c4d4e3bda ("btrfs: introduce delayed_refs_rsv")

BTRFS error (device loop0): pending csums is 4190208
BTRFS info (device loop0): last unmount of filesystem 5a5a5a5a-5a5a-5a5a-5a5a-5a5a5a5a5a5a
------------[ cut here ]------------
fs_info->delayed_refs_rsv.reserved > 0
WARNING: fs/btrfs/block-rsv.c:481 at btrfs_release_global_block_rsv+0x2e4/0x300 fs/btrfs/block-rsv.c:481, CPU#0: syz-executor253/6003
Modules linked in:
CPU: 0 UID: 0 PID: 6003 Comm: syz-executor253 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
RIP: 0010:btrfs_release_global_block_rsv+0x2e4/0x300 fs/btrfs/block-rsv.c:481
Code: 0f 0b 90 e9 c1 fe ff ff e8 09 5a 81 fd 90 0f 0b 90 e9 eb fe ff ff e8 fb 59 81 fd 90 0f 0b 90 e9 15 ff ff ff e8 ed 59 81 fd 90 <0f> 0b 90 e9 46 ff ff ff e8 df 59 81 fd 90 0f 0b 90 e9 69 ff ff ff
RSP: 0018:ffffc900043dfaf0 EFLAGS: 00010293
RAX: ffffffff8446c713 RBX: ffff888056210768 RCX: ffff888041c7be80
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffff8880562102b0 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffffbfff21ec038 R12: ffff888056210000
R13: 0000000000000000 R14: 0000000000008000 R15: dffffc0000000000
FS:  000055558e735400(0000) GS:ffff8881244ee000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00005632db07f5f8 CR3: 00000000376b0000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 btrfs_free_block_groups+0xdc2/0x1040 fs/btrfs/block-group.c:4447
 close_ctree+0x7ab/0x10c0 fs/btrfs/disk-io.c:4652
 generic_shutdown_super+0x140/0x2d0 fs/super.c:723
 kill_anon_super+0x3b/0x70 fs/super.c:1315
 btrfs_kill_super+0x41/0x50 fs/btrfs/super.c:2139
 deactivate_locked_super+0xbe/0x110 fs/super.c:558
 cleanup_mnt+0x204/0x2a0 fs/namespace.c:1396
 task_work_run+0x1d9/0x260 kernel/task_work.c:233
 resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
 __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
 exit_to_user_mode_loop+0x204/0x770 kernel/entry/common.c:101
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [inline]
 syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
 do_syscall_64+0x336/0x540 arch/x86/entry/syscall_64.c:107
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f3af8b39617
Code: a2 c7 05 64 9a 08 00 00 00 00 00 eb 96 e8 71 08 00 00 90 31 f6 e9 09 00 00 00 66 0f 1f 84 00 00 00 00 00 b8 a6 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 c7 c2 d8 ff ff ff f7 d8 64 89 02 b8
RSP: 002b:00007ffcfbc93c68 EFLAGS: 00000246 ORIG_RAX: 00000000000000a6
RAX: 0000000000000000 RBX: 00007ffcfbc951a0 RCX: 00007f3af8b39617
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 00007f3af8b96081
RBP: 00007ffcfbc93f40 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007f3af8b96081
R13: 00007ffcfbc941a0 R14: 0000000000000003 R15: 0000000000000004
 </TASK>
