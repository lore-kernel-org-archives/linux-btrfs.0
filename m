Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796567471;
	b=PV0Em+2sHqJ7+BA+tZIox9IrX9xsQ4q3zo6lvQLpjHDZj8unR/ND0DV00kSDb7p8WNSm
	 wP/fx3ecgVmcBjcQKMHCWPukr6C8Uw/TOOXVT3ZQ8GrHA8uF7lyDAFq+A0XcXSuNFxa29
	 M3jh8hheDQEDsJcZ5Og/V2K3GWibT7BrxGARHr2SVk9CyGl5lEehpQanZZ8LJ+S0dlAt1
	 B86JpjAP3SjSGFQH1ixe45hnGg7yg3uL/h+iFbhl+2BuXKv1B0ZX/rUVJcTo/kXHnZ8zq
	 9rJLsmfbxjLj354ZatlduHXDTOMC+bvZ07SS157wjNpqKjr8bjgjOmpSk0YLlNzk1bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=6podlROxonXq11nQB/2QnzWUN5UF9TjR7rg5qrKTv4E=;
	b=3ywb/jiaXIV2lbrvQ0rgbjpb7a0+NXt0d1OksUruCu5Wu16q9QmbWTdAm+HZSLQPxg1C
	 DMSrowkjToQ9PrAt+J6IhWk2iy6LusUlDOm2fahDVhcqMox1Lb3kKwBRDZWuJEKHspKVy
	 4qetS0kDjk9T5CuYph6BqGi203LDC2W0eZu96FmkhRWdxNOVJ3DEgcD8ZTSdFDSg8BX79
	 g9FckCdU+y1MiPxDXmEGTmCCGcJ3O3e+G7LNxLy8BCQeVM2simOUzjsyMYvC0HOiknT/e
	 bN0zsqDzszqV5BNuEtM3l9utEVQu20xE5jvBXpDPaI+zTLOB8SqXNoXiG84G1optK1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWntDouX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14E4606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 14:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D14E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWntDouX
Received: by mail-yx2-f3.google.com with SMTP id 956f58d0204a3-67ead2904edso784908d50.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 06:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796567470; cv=none;
        d=google.com; s=arc-20260327;
        b=Yoq/wekp9Zb4pawHMCWNSBR9oMPrGGH+tFKhxhocDl4HIWWoajym/ALCww+vIYZJUZ
         7iDvRBq2V+ZwlQgSk/usOO/0QFvtYNdXURQiTu4jlO1CXDIXnMOUo+fClRH7F/KRM40L
         E6pXsZmAjTp1pDqUP5Geo52msO+1ffvu2aqpLj6tLPCaLZZHK9wf3jSrOnf8BdKfv9xi
         OpSGhBwTKH0FzvZ/FxB3EkX214f1cEAn/fZkuTxVIcSFyreI4CmDiG9WruqDopig5sLv
         CIyAzbQ2S4+m1IT0qhJJTymFbTCg/ahCnzxWfCP92quI2K7Swq/YAryDnqRF3D2VJXI+
         mCYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6podlROxonXq11nQB/2QnzWUN5UF9TjR7rg5qrKTv4E=;
        fh=A6qWuQDhQREJhSxckjRN6OVverw7sd8SCeeveNhe96o=;
        b=cAkkJ1AVj7agMLpVW0HPDoqbO+ClEoh0uAqxCP5cUsubN2Lemf3wX7425/p85Ok3UB
         Wm9FsemhqnnFQa3VdDKTPF1zF0MxfhnBnF0iIAdsuqaUy1VSk0sDPkvdEk64McXGWJbN
         ufU9sEWTc0El7UBRX9l59MMp3EEp0xHwOJklFqsEv1YT6vZiOoJPgjVkFuMcnG4GRaMy
         qhtIKqi6Xlp2RcDmVGduzltmDa1QlziG0BF3jP4Tv5661jSsMhUVUH0g4QYDYxMjHFLK
         wOJj/nVlIMh/DnrDVWklxWpLAkCbMyNMT0hUnDRy6Wun0Xy2IKjVTgiuujSlbAPXmd9z
         jDGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796567470; x=1797172270; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6podlROxonXq11nQB/2QnzWUN5UF9TjR7rg5qrKTv4E=;
        b=XWntDouX4yzJQV0aUJDu6hEDau1+SSmB9yIhbtDcTgMR4tWkSwS3300ixi6oxzZMzB
         pgRnt5phj09IOsAmV1sC2tbdv47SZFe7X61B/sFpdUBrCyL8g8O8D+jhv3AadBDzyyfO
         dQ+1S7uAKSanx+RZ9M+10gaI7smTc6/v6D5A4OQBIqkAM63LjCFih0Ss2vIGRataVN3s
         VEKfRqE+bwnSovCPR7ufZwunURQ8gKpGBZ7rPQeSNsowc466qyR25haX0SPyDKNwot6R
         UuWpc//BDAThsvMXgQBvZTkiwAhgxI8oA+hF9R1XwmcTcT2ppe6pvazp2VUB6W0Bbg7H
         DTKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567470; x=1797172270;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6podlROxonXq11nQB/2QnzWUN5UF9TjR7rg5qrKTv4E=;
        b=f3OxRxiqsXa+UyTHmhxb02BepBaCitqoOweUS53cK8cJkrelmfFrs3TFX+pOBHrGCm
         Ho5fszu/P3o86i1JwVkHx0mcvXi3cPY+Uo9v2iI1hbXuwOZ2eB6Rur22coul5gwb4Sy/
         AtkO659QtKQP8M638ZujmW+V5VpUopt4/6d94D60m5RdBKw+5etkq5y3eaod0A0Nnkb9
         YbTfbVpeAXJ4T3X4RqfCqJ/r85yqCruSle9JcSRp70lpsXtUlImOAikXDdNSFrbPbQKQ
         YbEyeAZcxmyIiXmILElmCNvvQoHylOSxS2sWJmSSwv9gRr9foCxr6NT92ng7fvd4akcp
         GMWQ==
X-Gm-Message-State: AB4q+uEsWtUeBFQ8H6Y9+VDmZSP9lcefQRPsuNfiIUc5/Un6l9tVO47B
	33CAdWb41D8daMglM1Uor/WoMNY781xxGcv5LAcyCAoj7zp5XdZ4OTt73eh6zmddOigmHp6BHCw
	Nyym/yGqRgLTVdQXjUKec21OzBC1WpK0=
X-Gm-Gg: AZFdTZdiUVu9Iwraj+6E2ema16DdE/3gsugRtsNa/xJMLxBC9fGyrAQNNegi9H4ZlXG
	d6m6SLrrkkwUQRmg1ojkHZtZd0hWOLZaUEiSJR0u4io8c09SgHxWJ5+R6g8btuuA95xVPLNBDUR
	zNczecUugU9oXHGQ/gZd8KFM1i/KAZUU9CUrxHLSrTA5Uc/3TyHJbgBKz4H1s4wMkHlIFHayMGw
	TiS9NPlneF/FWzHCTj3UPk9hHvlCnTEn1feLhyfwdzH35/99ewE8jGoRPd+2dHfV7Kl7MVHqOBT
	PYQW7Bo8RqAFn2r7hsjllo+aDt2LsUtSSW8Th5dR6mfP8unqXunU36ykDOJV+foWbRZv24Mzgib
	InAYu2aNCVUObdr2iHm85z4LRQ2u4NUrLUaPCtkAQTmnKgiZxIeTQh6A82UO77Vs1X/suDU+ZCX
	oojKnOoH79b+5Ut1PTHtTglOeqiAjXEgu5mOcf+OUR29/tQloGAb3X5wHM71QhRCbHiTtY4OWBR
	JP+wwebZ3wKCw==
X-Received: by 2002:a05:690e:4011:b0:67d:b1e1:f76f with SMTP id
 956f58d0204a3-67f7241870bmr3974038d50.66.1796567469502; Sun, 06 Dec 2026
 06:31:09 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Dylan Deng <cucdylandeng@gmail.com>
Date: Sun, 6 Dec 2026 22:30:58 +0800
X-Gm-Features: Aa3M54pVRu2M4UuaQMfKZLA3xWRT7BQoSV4_OgykDK5jgjXcAED8fRXYK3kSYws
Message-ID: <CAK7HTm+kmxvEK+KAjJ1hA-KHPAP4PncWQ4BMDcsFeZ0wC6ALcg@mail.gmail.com>
Subject: [BUG] btrfs: qgroup: reservation leak and underflow in
 quick_update_accounting() when excl != rfer
To: wqu@suse.com, dsterba@suse.com, fdmanana@suse.com, mason@kernel.org
Cc: linux-btrfs@vger.kernel.org, aisec@cuc.edu.cn
Content-Type: text/plain; charset="UTF-8"

Hi Qu, David, Filipe, and linux-btrfs developers,

We found a qgroup space reservation leak and symmetric reservation
underflow bug in quick_update_accounting() using our customized fuzzer
based on syzkaller, and minimized it to a standalone C reproducer on a
clean mkfs.btrfs image.

1. Affected Versions
====================
- Mainline HEAD: 7.4.0-rc5-gd14d00a5fea1
  (torvalds/linux commit d14d00a5fea1ee2540be6a2238314b7ba1e41f86)
- Also verified present in kdave/btrfs-devel for-next
  (commit 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f)
- Likely introduced / left incomplete by:
  429d6275d501 ("btrfs: qgroup: Fix wrong qgroup reservation update for
  relationship modification")

2. Root Cause Analysis
======================
Commit 429d6275d501 added qgroup_rsv_add_by_qgroup() and
qgroup_rsv_release_by_qgroup() inside __qgroup_excl_accounting() so that
modifying a parent-child qgroup relationship carries any in-flight
reservations (src->rsv) to or from ancestor qgroups.

However, quick_update_accounting() (fs/btrfs/qgroup.c:1560-1582) only
calls __qgroup_excl_accounting() when (qgroup->excl == qgroup->rfer):

    static int quick_update_accounting(struct btrfs_fs_info *fs_info,
                                       u64 src, u64 dst, int sign)
    {
        ...
        if (qgroup->excl == qgroup->rfer) {
            ret = __qgroup_excl_accounting(fs_info, dst, qgroup, sign);
            if (ret < 0)
                goto out;
            ret = 0;
        }
    out:
        if (ret)
            qgroup_mark_inconsistent(fs_info, ...);
        return ret;
    }

Whenever the source subvolume qgroup has any shared extents (for example,
after creating a snapshot or reflink, so excl != rfer),
quick_update_accounting() skips __qgroup_excl_accounting() and marks
qgroups inconsistent for a subsequent rescan. While a quota rescan can
reconstruct on-disk rfer/excl numbers, it never repairs in-memory
qgroup->rsv counters.

Consequently, if the child subvolume (e.g., 0/5) holds pending delalloc
reservations (DATA / META_PREALLOC) while excl != rfer:

(a) Removing a relation via BTRFS_IOC_QGROUP_ASSIGN(assign=0, 0/5, 1/1):
    __del_qgroup_relation() unlinks 0/5 -> 1/1 via del_relation_rb(), and
    quick_update_accounting() skips qgroup_rsv_release_by_qgroup(). When
    0/5 later flushes/frees its reservations via
    btrfs_qgroup_free_refroot(), it walks only 0/5's remaining ancestors.
    Detached ancestors (1/1, 2/1, ...) permanently leak type 0 (DATA) and
    type 2 (META_PREALLOC) reservations:
    - With CONFIG_BTRFS_DEBUG=y, unmount triggers DEBUG_WARN("qgroup
      reserved space leaked") in close_ctree().
    - On non-debug kernels, qgroup_check_limits() includes
      qgroup_rsv_total(qg) in limit checks, permanently inflating usage on
      the parent qgroup and causing false -EDQUOT until unmount (which
      'btrfs quota rescan' cannot clear).

(b) Adding a relation via BTRFS_IOC_QGROUP_ASSIGN(assign=1, 0/5, 1/1):
    quick_update_accounting() skips qgroup_rsv_add_by_qgroup(). When
    delalloc later finishes on 0/5, btrfs_qgroup_convert_reserved_meta()
    and btrfs_qgroup_free_refroot() release reservations along the newly
    attached ancestors (1/1, 2/1), triggering WARN_RATELIMIT("... reserved
    space underflow") in qgroup_rsv_release() and zeroing out any valid
    concurrent reservations held on those parent qgroups.

3. Decoded Kernel Warnings (7.4.0-rc5-gd14d00a5fea1)
====================================================
Kernel config (x86_64 defconfig plus):
  CONFIG_BTRFS_FS=y
  CONFIG_BTRFS_DEBUG=y
  CONFIG_BTRFS_ASSERT=y
  CONFIG_KASAN=y

--- Case A: Reservation leak on relation removal ---
[   14.700157] BTRFS info (device loop0): last unmount of filesystem
deab24a1-183f-4b83-890a-00ce977a6bab
[   14.700309] BTRFS warning (device loop0 state I): qgroup 2/1 has
unreleased space, type 0 rsv 8192
[   14.700314] BTRFS warning (device loop0 state I): qgroup 2/1 has
unreleased space, type 2 rsv 16384
[   14.700316] BTRFS warning (device loop0 state I): qgroup 1/1 has
unreleased space, type 0 rsv 8192
[   14.700319] BTRFS warning (device loop0 state I): qgroup 1/1 has
unreleased space, type 2 rsv 16384
[   14.700414] ------------[ cut here ]------------
[   14.700416] qgroup reserved space leaked
[   14.700417] WARNING: fs/btrfs/disk-io.c:4603 at
close_ctree+0xa11/0xbd0, CPU#0: umount/362
[   14.714298] CPU: 0 UID: 0 PID: 362 Comm: umount Not tainted
7.4.0-rc5-gd14d00a5fea1 #2 PREEMPT(lazy)
[   14.732138] RIP: 0010:close_ctree (fs/btrfs/disk-io.c:4603 (discriminator 1))
[   14.749963] Call Trace:
[   14.750494]  <TASK>
[   14.766255]  generic_shutdown_super (fs/super.c:723)
[   14.767420]  kill_anon_super (fs/super.c:1315)
[   14.768219]  btrfs_kill_super (fs/btrfs/super.c:2139)
[   14.769038]  deactivate_locked_super (fs/super.c:558)
[   14.769992]  cleanup_mnt (fs/namespace.c:1396)
[   14.770759]  task_work_run (kernel/task_work.c:233 (discriminator 1))
[   14.772546]  exit_to_user_mode_loop+0x151/0x570
[   14.774747]  do_syscall_64+0x3b5/0x500
[   14.775701]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   14.799761]  </TASK>
[   14.801000] BTRFS error (device loop0 state I): qgroup reserved space leaked

--- Case B: Reservation underflow on relation addition ---
[   14.813354] BTRFS warning (device loop0): qgroup marked
inconsistent, unable to do quick excl updating for qgroup 0/5, ret=1
[   14.822192] ------------[ cut here ]------------
[   14.822213] qgroup 281474976710657 meta_prealloc reserved space
underflow, have 0 to free 16384
[   14.822216] WARNING: fs/btrfs/qgroup.c:100 at
qgroup_rsv_release+0x1d5/0x260, CPU#0: 3/57
[   14.828579] CPU: 0 UID: 0 PID: 57 Comm: kworker/u8:3 Not tainted
7.4.0-rc5-gd14d00a5fea1 #2 PREEMPT(lazy)
[   14.832430] Workqueue: btrfs-endio-write btrfs_work_helper
[   14.833655] RIP: 0010:qgroup_rsv_release (fs/btrfs/qgroup.c:100
fs/btrfs/qgroup.c:90)
[   14.853496] Call Trace:
[   14.854068]  <TASK>
[   14.855879]  btrfs_qgroup_convert_reserved_meta
(fs/btrfs/qgroup.c:4661 fs/btrfs/qgroup.c:4692)
[   14.862786]  btrfs_inode_rsv_release (fs/btrfs/delalloc-space.c:244)
[   14.866108]  btrfs_remove_ordered_extent (fs/btrfs/ordered-data.c:670)
[   14.868599]  btrfs_finish_one_ordered (fs/btrfs/inode.c:3402)
[   14.873597]  btrfs_work_helper (fs/btrfs/async-thread.c:312)
[   14.875596]  process_one_work (kernel/workqueue.c:3507)
[   14.880713]  worker_thread (kernel/workqueue.c:3590 kernel/workqueue.c:3671)
[   14.882634]  kthread (kernel/kthread.c:436)
[   14.884333]  ret_from_fork (arch/x86/kernel/process.c:158)
[   14.887990]  </TASK>

4. Standalone Reproducer (100% deterministic on clean mkfs.btrfs)
=================================================================
Steps to reproduce:
  # gcc -O2 -Wall -o repro repro.c
  # truncate -s 128M /tmp/btest.img
  # mkfs.btrfs -f /tmp/btest.img
  # mkdir -p /mnt/btest
  # losetup /dev/loop0 /tmp/btest.img
  # mount -t btrfs /dev/loop0 /mnt/btest
  # ./repro /mnt/btest leak        # or: ./repro /mnt/btest underflow
  # umount /mnt/btest
  # losetup -d /dev/loop0
  # dmesg | tail -n 50

--- repro.c ---
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/btrfs.h>
#include <linux/btrfs_tree.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <unistd.h>

static void die(const char *msg) {
    perror(msg);
    exit(1);
}

static void qgroup_assign(int mntfd, uint64_t assign,
                          uint64_t src, uint64_t dst)
{
    struct btrfs_ioctl_qgroup_assign_args qa = {
        .assign = assign, .src = src, .dst = dst,
    };
    if (ioctl(mntfd, BTRFS_IOC_QGROUP_ASSIGN, &qa) < 0)
        die("BTRFS_IOC_QGROUP_ASSIGN");
}

int main(int argc, char **argv)
{
    int is_leak;

    if (argc < 3 || (strcmp(argv[2], "leak") != 0 &&
                     strcmp(argv[2], "underflow") != 0)) {
        fprintf(stderr, "Usage: %s <mnt> <leak|underflow>\n", argv[0]);
        return 2;
    }
    is_leak = (strcmp(argv[2], "leak") == 0);
    int mntfd = open(argv[1], O_RDONLY | O_DIRECTORY);
    if (mntfd < 0)
        die("open mountpoint");

    uint64_t qg_1_1 = (1ULL << 48) | 1ULL;
    uint64_t qg_2_1 = (2ULL << 48) | 1ULL;

    struct btrfs_ioctl_quota_ctl_args qctl = {
        .cmd = BTRFS_QUOTA_CTL_ENABLE,
    };
    if (ioctl(mntfd, BTRFS_IOC_QUOTA_CTL, &qctl) < 0)
        die("BTRFS_IOC_QUOTA_CTL");

    struct btrfs_ioctl_qgroup_create_args qc1 = {
        .create = 1, .qgroupid = qg_1_1,
    };
    struct btrfs_ioctl_qgroup_create_args qc2 = {
        .create = 1, .qgroupid = qg_2_1,
    };
    if (ioctl(mntfd, BTRFS_IOC_QGROUP_CREATE, &qc1) < 0 ||
        ioctl(mntfd, BTRFS_IOC_QGROUP_CREATE, &qc2) < 0)
        die("BTRFS_IOC_QGROUP_CREATE");

    if (is_leak)
        qgroup_assign(mntfd, 1, 5, qg_1_1);
    qgroup_assign(mntfd, 1, qg_1_1, qg_2_1);

    /* Write 16K + snapshot so subvol 0/5 has excl != rfer. */
    int fd = openat(mntfd, "f0", O_RDWR | O_CREAT | O_TRUNC, 0644);
    if (fd < 0)
        die("openat f0");
    char buf[16384];
    memset(buf, 'A', sizeof(buf));
    if (write(fd, buf, sizeof(buf)) != (ssize_t)sizeof(buf))
        die("write initial");
    if (fsync(fd) < 0)
        die("fsync initial");

    struct btrfs_ioctl_vol_args va;
    memset(&va, 0, sizeof(va));
    va.fd = mntfd;
    strcpy(va.name, "snap0");
    if (ioctl(mntfd, BTRFS_IOC_SNAP_CREATE, &va) < 0)
        die("BTRFS_IOC_SNAP_CREATE");
    if (syncfs(mntfd) < 0)
        die("syncfs");

    /* Buffered write without fsync holds DATA + META_PREALLOC rsv. */
    memset(buf, 'B', 8192);
    if (pwrite(fd, buf, 8192, 0) != 8192)
        die("pwrite 8KB");

    /* Modify relation 0/5 <-> 1/1 while excl != rfer and rsv > 0. */
    qgroup_assign(mntfd, is_leak ? 0 : 1, 5, qg_1_1);

    close(fd);
    close(mntfd);
    return 0;
}

5. Discussion on Fix Direction
==============================
At first glance, propagating src->rsv via qgroup_rsv_add_by_qgroup() /
qgroup_rsv_release_by_qgroup() across dst and its ancestors should happen
unconditionally in quick_update_accounting() even when excl != rfer (since
rescan never touches rsv). One subtlety in general multi-level qgroup DAGs
is avoiding double-adding/releasing on a higher ancestor (e.g., 2/1) if
src can still reach 2/1 through an alternate parent (e.g., 1/2), or
alternatively syncing/flushing delalloc and pending reservations before
mutating qgroup relations in btrfs_ioctl_qgroup_assign(). We would be
happy to test a patch or prepare one based on your preferred approach.

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
