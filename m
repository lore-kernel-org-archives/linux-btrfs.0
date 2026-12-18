Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598116;
	b=DiJiiOR4ZMIDuSI3EQPgnE1+ESotN2UC67153YA+D6onEcHCOIJWXPlG8ZWHvceka5Zl
	 TPGPwII1hkvWJ2uNDUfgXpEbowWmqMxFKyigFdVguodXQoEEtqHhveENNmEL6tCNjdFx7
	 84pzUJFjKrNSjmipwn/p509qncfslSJjGMLaU8+cEd+QRhnlwsrWrlVt312aiYDXaF0Ww
	 vQxfcYALn+cxdnjmz9s5Wlh9uTQiGOZOO6dx5qNfjSx5IbKbTLlKtnNKNZ1vrPaeNHVUg
	 EjFBSQokqB/qaIU4QkUhn+4waDJRjvsXOE9b4MSLMotxB8CUCA/czjU9JzVbSEJsWYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598116;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=xkyjFCb41Q1WaybC8Ab0SyPVSD2Fu5pplR7IOX2wqWQ=;
	b=MdwUm4018C2OCGEKQzkdRsiRGItKiDO+CBax8nHELtKZkQgUG+ifhI8AcdyUQeLejIZR
	 EtFIqH9m19rwIyjAaQdjuxaGop0O6Xchrt+poiZPXI5aqpimobHhc+6xxGzvQ211uUjz1
	 /LPmIUKw8ZEsjOWvsTsHdtXwSXgtfvtoek9UkPfqxK/QwRujy5FFJk6T+Jq0Lf2g7FzVe
	 sVIT0s9iNcaNiKmORKf+RBV/A6zjroxSAGBJUuPqpiA1yhvH87oFLqTAV/wtz1KrcJ/XW
	 i6L9+jk1bFbFkM0dv85H1NQLXnh2U8KlhYP6J121L5eWzka0mO4bijvsYRZ1k6J1H3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07E1606A6A6
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 12:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07E1606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5804db92640so2850522b6e.2
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 04:48:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598115; x=1798202915;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkyjFCb41Q1WaybC8Ab0SyPVSD2Fu5pplR7IOX2wqWQ=;
        b=jnk2FEFywCZZmkayz5nlgLOxScC06b8hK9x6sCySKASdaTloHxMI9HkRy5FmrSPV7J
         R/0nxJEQPbKw+MDZGgVmcmJtC3uQRy5hX42Tno79/C+ysa/ieng0EwyDf9kh9ap7gsFR
         RafGE+WqpTo3ZjCsIi7Ulh5iAv5bHDKitTDu1/UZVosI5c9OXlF7acKqqaFHNt3zwi1+
         RFRfgG1XEnW/sh1PXFMmISKQ1c7MaJv17mjjm1h1z++Xy58oQpFcJDynNIhzv4nUViXB
         RQB0UsOr/Ei2LGubJqpYpC2AKGFImC4EGxb8DNLY7jPn1bBWS3J+aK5/w3vn2IhOhdJv
         cxrA==
X-Forwarded-Encrypted: i=1; AL+hErHzCbSO3oDKt08J+a7VZI9osr6qicEcB8ZnDjtMXMEfSv6aQEQSVVhw18bGhHySPmZS/FpQELkz+ShsDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFblY55nS0KHrheVarq9uiw3qM6vkHN67vO/Pxk356r2WdpBCq2
	+/T8Dp/g7GovpTOqkaa/HPTJgJ/Ya5Vf6+ksbFBTP2JVNQfgjdI2Rws49/Gxnm3iAnI1FecCeVZ
	ImiY2levH0AjnOKdBQ3nnLN7K8+et/BVqoLSct7zVmvs44ViAPJa4KpRqvDc=
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:179b:b0:573:b76a:32c8 with SMTP id
 5614622812f47-583c07be36amr1538252b6e.42.1797598114904; Fri, 18 Dec 2026
 04:48:34 -0800 (PST)
Date: Fri, 18 Dec 2026 04:48:34 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b252ba2.aecb4db3.1d7cd8.0003.GAE@google.com>
Subject: [syzbot] [btrfs?] WARNING in btrfs_symlink
From: syzbot <syzbot+595c12acaed63f756832@syzkaller.appspotmail.com>
To: dsterba@suse.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mason@kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    14f0bcf3021b Merge tag 'hardening-v7.4-rc8' of git://git.k..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=13db6b9b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d4caaca205c5490b
dashboard link: https://syzkaller.appspot.com/bug?extid=595c12acaed63f756832
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=17db6b9b580000

AI-generated root cause summary:
During btrfs_symlink(), btrfs_start_transaction() only reserves virtual metadata
bytes in btrfs_space_info (which can succeed via existing space accounting or
calc_available_free_space() overcommit while ignoring non-forced chunk
allocation failures) without guaranteeing a physical nodesize extent is
available on disk. After btrfs_create_new_inode() succeeds and dirties the
subvolume B-tree, the subsequent btrfs_insert_empty_item() call to insert the
symlink's inline BTRFS_EXTENT_DATA_KEY item triggers a B-tree COW or split in
btrfs_alloc_tree_block(), where btrfs_reserve_extent() / find_free_extent() (and
forced chunk allocation) or btrfs_use_block_rsv() fails with -ENOSPC
(0xffffffe4). Because the transaction has already modified the B-tree,
btrfs_symlink() cannot roll back and calls btrfs_abort_transaction(trans,
-ENOSPC) at fs/btrfs/inode.c:9084, hitting
WARN_ON(btrfs_abort_should_print_stack(__error)).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=595c12acaed63f756832

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+595c12acaed63f756832@syzkaller.appspotmail.com

BTRFS info (device loop0): turning on async discard
------------[ cut here ]------------
btrfs_abort_should_print_stack(__error)
WARNING: fs/btrfs/inode.c:9084 at btrfs_symlink+0x908/0x920 fs/btrfs/inode.c:9084, CPU#0: syz-executor231/5672
Modules linked in:
CPU: 0 UID: 0 PID: 5672 Comm: syz-executor231 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:btrfs_symlink+0x908/0x920 fs/btrfs/inode.c:9084
Code: 1c 83 7c 24 10 fb 74 0e 83 7c 24 10 f4 75 15 e8 5e 1e 99 fd eb 17 e8 57 1e 99 fd eb 10 e8 50 1e 99 fd eb 09 e8 49 1e 99 fd 90 <0f> 0b 90 48 8b 44 24 10 89 c1 f7 d9 e9 0d ff ff ff 0f 1f 80 00 00
RSP: 0018:ffffc90001cc7ba0 EFLAGS: 00010293
RAX: ffffffff84304a07 RBX: 00000000ffffffe4 RCX: ffff888037cf0000
RDX: 0000000000000000 RSI: ffffffff907f4990 RDI: 00000000ffffffe4
RBP: ffffc90001cc7d88 R08: ffff888037cf0000 R09: 0000000000000003
R10: 00000000fffffffb R11: 0000000000000000 R12: 1ffff92000398f80
R13: 00000000ffffffe4 R14: ffff888041bdd370 R15: ffff8880443c4e60
FS:  0000555560dab400(0000) GS:ffff88808a9d9000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007fd8da5ff000 CR3: 000000004592f000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 vfs_symlink+0x18e/0x370 fs/namei.c:5812
 filename_symlinkat+0x1a5/0x430 fs/namei.c:5837
 __do_sys_symlink fs/namei.c:5864 [inline]
 __se_sys_symlink+0x4d/0x2b0 fs/namei.c:5860
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7efd67c2c987
Code: 77 01 c3 48 c7 c2 d8 ff ff ff f7 d8 64 89 02 b8 ff ff ff ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 b8 58 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 c7 c2 d8 ff ff ff f7 d8 64 89 02 b8
RSP: 002b:00007ffdc8550958 EFLAGS: 00000202 ORIG_RAX: 0000000000000058
RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 00007efd67c2c987
RDX: 0000000000000000 RSI: 00007efd67c89fe2 RDI: 00007ffdc8550a70
RBP: 0000000000000004 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 00007efd67cb7ae0
R13: 00007ffdc8553950 R14: 0000000000000001 R15: 000000000050f000
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
