Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150421;
	b=Va80DvUWGQ7oIMIgmdZJgQEvnjWj+xDcmRklQ0Zjrh7zX1jIx8chqM/4dDiCHOdaGrx2
	 2hbompC53ergRl9tjtTdEREFTocCDlSc4sWydtMwQ8vpWXWPHcNxusk22nmdfhLSZz2p+
	 U4D8AX3j+ffdDhI0oijrkwBqWjvCLM1WBAaUFcdPhrMUTo3wNH8fjFtyQ9hJEhVxzsWlk
	 rmWYyCq4J9oxQAa6p159jXfKMkRX2wvy+DWFuOPATvouUFX2FRWB8Qu22JCd6vCnJIdv8
	 Uk7exf9qd687rTHslyXhq4rvADSxh2HLDUOsN3rwtgi0lgIWcZ4LD2ZZYrVh8jEcLrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kVrlXCBSSv3dXDPYlVc+S39bQ90kWm/OFXvGes25ZT4=;
	b=XKRlhQ62kwSpmCEeeL+kkqxPJjSTmFxw27TbyRx/8LRtIQUKzrJXohEANXqBk5h1SK06
	 BW86Nuob2EuKms0FzTcpI8Gz8LgQTa5aK+jq2ebUfEPN7SkrwPvmPvgFIfoHMjR1KkjMa
	 PIOuKMzC/+d41mOfuX+EgA86PhJWfW8rBi5A4mpVn2mYLHNlFuoftrXm2ZVZD66DgQ5v7
	 mbmEXOt0DKjhlEv6lyQ7wBD/XVJgUu9Ce/RaL80QBaNgfxSk8dOxThJOqVK2obVhIzYs/
	 rrOvCfv5LDG5UP16QUBxOirE45LFPi0Zfbudko7tQ75GJDkQPBG/M4OzK6/xSLbh7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTfTtHv2;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D153606A31D
	for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 08:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D153606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTfTtHv2
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso10063925ad.1
        for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 00:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797150420; x=1797755220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kVrlXCBSSv3dXDPYlVc+S39bQ90kWm/OFXvGes25ZT4=;
        b=xTfTtHv2Jq/xoI/2/3XYLkLQlkez5jDM264bT3/W42/MBWnIV4K2mzRx/DsuE2x6p8
         PRJxsPAUBI1scjYkjfqSjoOHLUKX76W4iOLXMC+SKQnFLE5k9KSiQJ/Ym/DqjdmM9SWK
         A9EqydS0xsdHbuitgoWhG16fc9NDIunrm8H6YDinhHVzF3KnWjBrhePawDe9CpDLh3Y3
         7oPlQnnsyQnPQ+98c5mLzxMC7ImkyTMFmjYrzoUgyvfj3tXP0LnVL68NWk3Jv0LvNbVp
         FgcQIv8A52O5hreLfVmWVN5w9fB02YByfzIMT2i3QN99ZguZUjFmZchbVcOdkIdO1mCX
         aOxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797150420; x=1797755220;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kVrlXCBSSv3dXDPYlVc+S39bQ90kWm/OFXvGes25ZT4=;
        b=i4k82uSIoxuywb4T+uYniqSuaLPYgNrXU7GJYPerL/8r0DVnFtcvxS+FT1/pJQvt5t
         W6eI+JbNILLbNUDzzJrJ/6KeEBqeJjCiz0d3BYyBj7DGuQTFKyMLV8XDsJVtKGEZhDrS
         0zYvNaLuuFV21lnRbN79AickcabQs/jOdlGm05zAK1SycvNOfiUuiqEGlcn3RBZ5X4QT
         f7KMICz26/IWKpemRPxmyEBbmFBetHwiXSVQ08wp0FRXP1PEnXQznDyn7HDU0SAaJRnB
         HFMgx4YR8IY8QM1jCnsifW8c96hxZ+PT67VzJQpNQlWvV48XjAH1ousphAgdoXX90opY
         Yd7A==
X-Gm-Message-State: APuU4Z/+pG83t7VxTjGO2Or4PKSSJBHCw+dh6YC89Cg2C9FtoskX0Ljb
	PWJrgErtfzi5b1GXmVY04Sv8Dy1QFMqowh8f4KG+I6aVxvPv7AW2Y7Lx
X-Gm-Gg: AZFdTZexL3jgveOhcOGJCCb5p0tjJVHwAAoZvtaBhMWOpQs59Q2eaxt3Isk5ztH31xt
	DesDXjBSbVu1kbGLOtBnA4EoaMPR2SE1DNDafXGr7xvqjAo+JwbrraQhIafjTFZVrBw1xSBeWxM
	4TmOlMORMXJ4tKoVm/Ad8pW5PV6ZRVtwchVHds5lcaVKcxRy6bS4MYh01ch+yeah6jVm6IPMbHd
	rHxZegFkmYHFuHf1GMBzVE+OOyOYlICA0vXj8oaukCwiEDoDDkz6qtDo9+PUOOPk/MA3gTdiE4O
	cHUpVHDarnWnC5ftW4JwPmQhMbdagit2UAeSuB/O85M4MjvxiZWhHrwbgP3SFjcUVnFQ/9VHfNw
	64e4RGfQDgN+NlZrOXKglxzMWgC48E3LHObfNUbd9Bk/fzWqfRtClvR+9FDWaEakHbwRhzyf+og
	QF+sZr2hWrWhEv1VdtgZ5x3soeLqtpYZeCaEtb6PGxAajiowp1UC3UEY2KmdBtAsxxXeJJ9Zx6+
	NKQ/+UAMJKGFWYF8eQt7s6AQ/lV4eJwj5qYiqncFmU01qxWLuGSAooqTZ01OSDuFEqG9Ed2ZiFA
	fUXSgOLsXEmVlU5FD2hON+d/N9+8VGxiRkxh76NGsxhR4BOCeT3AF+XdfR3ng3h7CHs97wA7VFC
	lA5/uvyI82DLEe0WKMKBfIqZP7LSr52ANft9m02FZt7kk5fScpuxES7lnciLEDsWA367XbkYuHa
	4IRCdLUcI=
X-Received: by 2002:a05:6a20:d805:b0:423:c8f1:6563 with SMTP id adf61e73a8af0-423c8f1c624mr1142226637.66.1797150419765;
        Sun, 13 Dec 2026 00:26:59 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45646ac4sm1208513b3a.45.2026.12.13.00.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:26:59 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] btrfs: qgroup data reservation leak on transaction abort in btrfs_qgroup_destroy_extent_records()
Date: Sun, 13 Dec 2026 16:26:53 +0800
Message-Id: <20261213082653.3761628-1-cucdylandeng@gmail.com>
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

Our customized syzkaller-based fuzzer hit a WARNING in close_ctree()
reporting an unreleased level-0 qgroup data reservation:

  BTRFS warning (device loop0 state EAI): qgroup 0/5 has unreleased space, type 0 rsv 36864
  WARNING: fs/btrfs/disk-io.c:4603 at close_ctree+0xa11/0xbd0
  BTRFS error (device loop0 state EAI): qgroup reserved space leaked

We reproduced this deterministically with a standalone C reproducer on
both unmodified torvalds/linux mainline 7.4.0-rc6 (07aa4b02beee, Not
tainted before the warning) and kdave/btrfs-devel for-next
(7.4.0-rc6-gd175eb4783a2).

Note that this bug is completely distinct from the multi-level qgroup
relation reservation leak in quick_update_accounting() recently
addressed by Qu Wenruo's series ("btrfs: qgroup: fix reserved space
leaks..."). This leak reproduces with a single level-0 qgroup (0/5)
and no qgroup hierarchy when a transaction aborts before
btrfs_qgroup_account_extents() runs.

1. Affected Versions
====================
- Reproduced deterministically on:
  - torvalds/linux mainline 7.4.0-rc6-g07aa4b02beee
    (commit 07aa4b02beee4a457f4d96b3a26d1a51faa2538f)
  - kdave/btrfs-devel for-next 7.4.0-rc6-gd175eb4783a2
    (commit d175eb4783a29f9582e17f1a3031f1ac1dd3ccd7)

2. Root Cause Analysis
======================
When data reservations are released from an inode's io_tree during
preallocation or buffered writeback completion, ownership of
BTRFS_QGROUP_RSV_DATA is transferred to per-transaction
btrfs_qgroup_extent_record entries and is normally freed only during
transaction commit:

1. In insert_prealloc_file_extent() (fs/btrfs/inode.c:9126 on mainline
   07aa4b02beee; :9196 on for-next d175eb4783a2) -- and similarly on
   normal buffered COW writeback -- btrfs_qgroup_release_data() clears
   EXTENT_QGROUP_RESERVED from inode->io_tree without decrementing
   qgroup->rsv.values[BTRFS_QGROUP_RSV_DATA], and returns the released
   byte count in qgroup_released.

2. That byte count is passed down through btrfs_replace_file_extents()
   -> btrfs_insert_replace_extent() (fs/btrfs/file.c:2336) ->
   btrfs_alloc_reserved_file_extent() (fs/btrfs/extent-tree.c:5175) ->
   btrfs_add_delayed_data_ref() -> add_delayed_ref() ->
   init_delayed_ref_head() (fs/btrfs/delayed-ref.c:821-828), which
   records:

       if (qrecord) {
           if (generic_ref->ref_root && reserved) {
               qrecord->data_rsv = reserved;
               qrecord->data_rsv_refroot = generic_ref->ref_root;
           }
           qrecord->num_bytes = generic_ref->num_bytes;
           qrecord->old_roots = NULL;
       }

   in trans->delayed_refs.dirty_extents. From this point onward,
   qgroup->rsv.values[BTRFS_QGROUP_RSV_DATA] is owned by that record and
   can no longer be released via inode->io_tree.

3. On normal commit, btrfs_qgroup_account_extents()
   (fs/btrfs/qgroup.c:3146-3150) releases each record's data
   reservation via:

       btrfs_qgroup_free_refroot(fs_info,
               record->data_rsv_refroot,
               record->data_rsv,
               BTRFS_QGROUP_RSV_DATA);

4. Primary leak (triggered here): if a subsequent operation in the same
   transaction fails and aborts the transaction (e.g., an -ENOMEM in
   add_delayed_ref() inside btrfs_replace_file_extents()),
   btrfs_cleanup_transaction() -> btrfs_cleanup_one_transaction()
   (fs/btrfs/disk-io.c:4985 on mainline; :4988 on for-next) ->
   btrfs_destroy_delayed_refs() (fs/btrfs/delayed-ref.c:1375-1378) calls
   btrfs_qgroup_destroy_extent_records(trans) (fs/btrfs/qgroup.c:
   4966-4976 on mainline; :4976-4986 on for-next):

       void btrfs_qgroup_destroy_extent_records(struct btrfs_transaction *trans)
       {
           struct btrfs_qgroup_extent_record *entry;
           unsigned long index;

           xa_for_each(&trans->delayed_refs.dirty_extents, index, entry) {
               ulist_free(entry->old_roots);
               kfree(entry);
           }
           xa_destroy(&trans->delayed_refs.dirty_extents);
       }

   Notice that btrfs_qgroup_destroy_extent_records() frees every
   entry->old_roots and entry without calling btrfs_qgroup_free_refroot()
   for BTRFS_QGROUP_RSV_DATA. By contrast, btrfs_cleanup_transaction()
   explicitly cleans up BTRFS_QGROUP_RSV_META_PERTRANS via
   btrfs_free_all_qgroup_pertrans(fs_info) (fs/btrfs/disk-io.c:5049 on
   mainline; :5052 on for-next), while dirty_extents's data
   reservations remain permanently leaked until unmount triggers the
   WARNING in close_ctree().

5. Secondary leak in btrfs_qgroup_account_extents(): by inspection of
   fs/btrfs/qgroup.c:3114-3156, if btrfs_find_all_roots() returns an
   error at line 3117-3118 or line 3131-3132, it jumps to the cleanup:
   label and erases/frees record while skipping
   btrfs_qgroup_free_refroot() at lines 3147-3150.

3. Decoded Kernel Log (Mainline 7.4.0-rc6, commit 07aa4b02beee)
================================================================
Captured on unmodified torvalds/linux 7.4.0-rc6-g07aa4b02beee
(PREEMPT(full), CONFIG_BTRFS_DEBUG=y, CONFIG_FAILSLAB=y). After
earlier fallocate() calls accumulated dirty_extents records, injecting
one slab failure at fail_nth=14 in add_delayed_ref() aborted transaction
9 and triggered the unmount warning:

[   14.230469] FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 0
[   14.230481] CPU: 1 UID: 0 PID: 336 Comm: repro_case16 Not tainted 7.4.0-rc6-g07aa4b02beee #6 PREEMPT(full)
[   14.230487] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   14.230490] Call Trace:
[   14.230493]  <TASK>
[   14.230495]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
[   14.230505]  should_fail_ex (lib/fault-inject.c:80 lib/fault-inject.c:181)
[   14.230513]  should_failslab (mm/failslab.c:46)
[   14.230518]  kmem_cache_alloc_noprof (mm/slub.c:4675 mm/slub.c:5011 mm/slub.c:5047)
[   14.230524]  ? add_delayed_ref (fs/btrfs/delayed-ref.c:1048)
[   14.230532]  add_delayed_ref (fs/btrfs/delayed-ref.c:1048)
...
[   14.230561]  btrfs_alloc_reserved_file_extent (fs/btrfs/extent-tree.c:5175)
...
[   14.230584]  btrfs_insert_replace_extent (fs/btrfs/file.c:2336)
...
[   14.230610]  btrfs_replace_file_extents (fs/btrfs/file.c:2604)
...
[   14.230644]  insert_prealloc_file_extent (fs/btrfs/inode.c:9147)
...
[   14.230671]  btrfs_prealloc_file_range (fs/btrfs/inode.c:9211)
...
[   14.230682]  btrfs_fallocate (fs/btrfs/file.c:3230)
...
[   14.230730]  __x64_sys_fallocate (fs/open.c:362 fs/open.c:367 fs/open.c:365 fs/open.c:365)
...
[   14.230776] BTRFS error (device loop0 state A): Transaction 9 aborted (-ENOMEM)
[   14.230781] BTRFS: error (device loop0 state A) in btrfs_replace_file_extents:2608: errno=-12 Out of memory
[   14.230786] BTRFS info (device loop0 state EA): forced readonly
[   14.260395] BTRFS info (device loop0 state EA): last unmount of filesystem 22222222-3333-4444-5555-666666666616
[   14.269101] BTRFS warning (device loop0 state EAI): qgroup 0/5 has unreleased space, type 0 rsv 36864
[   14.269137] ------------[ cut here ]------------
[   14.269139] qgroup reserved space leaked
[   14.269140] WARNING: fs/btrfs/disk-io.c:4603 at close_ctree+0xa11/0xbd0, CPU#1: repro_case16/336
[   15.457130] Modules linked in:
[   15.458455] CPU: 1 UID: 0 PID: 336 Comm: repro_case16 Not tainted 7.4.0-rc6-g07aa4b02beee #6 PREEMPT(full)
[   15.462992] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   15.465688] RIP: 0010:close_ctree (fs/btrfs/disk-io.c:4603 (discriminator 1))
...
[   15.490849] Call Trace:
[   15.491786]  <TASK>
[   15.492949]  ? __pfx__btrfs_printk (fs/btrfs/messages.c:105)
[   15.494682]  ? __pfx_close_ctree (arch/x86/include/asm/atomic.h:23)
[   15.495813]  ? __pfx_evict_inodes (include/linux/list.h:1015)
[   15.496914]  generic_shutdown_super (fs/super.c:723)
[   15.498388]  kill_anon_super (fs/super.c:1315)
[   15.499439]  btrfs_kill_super (fs/btrfs/super.c:2139)
[   15.500462]  deactivate_locked_super (fs/super.c:558)
[   15.502012]  cleanup_mnt (fs/namespace.c:1396)
[   15.503369]  task_work_run (kernel/task_work.c:233 (discriminator 1))
[   15.504778]  ? __pfx_task_work_run (kernel/task_work.c:190)
[   15.506059]  exit_to_user_mode_loop (include/linux/resume_user_mode.h:50 kernel/entry/common.c:70 kernel/entry/common.c:101)
[   15.507922]  do_syscall_64 (include/linux/irq-entry-common.h:207 include/linux/irq-entry-common.h:230 include/linux/entry-common.h:343 arch/x86/entry/syscall_64.c:107)
[   15.509178]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   15.531080]  </TASK>
[   15.531747] ---[ end trace 0000000000000000 ]---
[   15.534064] BTRFS error (device loop0 state EAI): qgroup reserved space leaked

The same reproducer also triggers identically on kdave/btrfs-devel
for-next (7.4.0-rc6-gd175eb4783a2) at fail_nth=14:

  BTRFS error (device loop0 state A): Transaction 9 aborted (-ENOMEM)
  BTRFS: error (device loop0 state A) in btrfs_replace_file_extents:2663: errno=-12 Out of memory
  BTRFS warning (device loop0 state EAI): qgroup 0/5 has unreleased space, type 0 rsv 32768
  WARNING: fs/btrfs/disk-io.c:4592 at close_ctree+0x970/0xbf0

4. Standalone C Reproducer
==========================
Requires CONFIG_FAULT_INJECTION=y, CONFIG_FAILSLAB=y,
CONFIG_FAULT_INJECTION_DEBUG_FS=y, and CONFIG_BTRFS_DEBUG=y.

Build and run on a clean 128 MiB btrfs image:

  gcc -O2 -Wall -Wextra -o repro_case16 repro_btrfs_qgroup_abort_rsv_leak.c
  truncate -s 128M img16.raw && mkfs.btrfs -q img16.raw
  DEV=$(losetup -f --show img16.raw)
  ./repro_case16 "$DEV" /mnt/test16
  # Prints: triggered transaction abort (EROFS) at fail_nth=14
  losetup -d "$DEV"

Source (repro_btrfs_qgroup_abort_rsv_leak.c):

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <unistd.h>

#define BTRFS_IOCTL_MAGIC 0x94
#define BTRFS_QUOTA_CTL_ENABLE 1

struct btrfs_ioctl_quota_ctl_args {
	uint64_t cmd;
	uint64_t status;
};

#define BTRFS_IOC_QUOTA_CTL \
	_IOWR(BTRFS_IOCTL_MAGIC, 40, struct btrfs_ioctl_quota_ctl_args)
#define BTRFS_IOC_QUOTA_RESCAN_WAIT _IO(BTRFS_IOCTL_MAGIC, 46)

static int write_str_file(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY | O_CLOEXEC);

	if (fd < 0)
		return -errno;
	ssize_t len = (ssize_t)strlen(val);
	ssize_t n = write(fd, val, (size_t)len);
	int saved = errno;

	close(fd);
	return (n == len) ? 0 : -(saved ? saved : EIO);
}

static int fail_nth_fd = -1;

static void set_fail_nth(int val)
{
	char buf[32];
	int n = snprintf(buf, sizeof(buf), "%d\n", val);

	if (fail_nth_fd < 0)
		return;
	/*
	 * Retry clearing to 0 if an unconsumed fail-nth trips fail_usercopy
	 * inside kstrtouint_from_user().
	 */
	for (int i = 0; i < 16; i++) {
		ssize_t w = write(fail_nth_fd, buf, (size_t)n);

		if (w == n)
			return;
		if (errno != EFAULT && errno != ENOMEM) {
			perror("write /proc/self/fail-nth");
			return;
		}
	}
}

static void setup_failslab_debugfs(void)
{
	if (mount("debugfs", "/sys/kernel/debug", "debugfs", 0, NULL) < 0 &&
	    errno != EBUSY)
		perror("mount debugfs");

	if (write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "N") < 0)
		perror("disable failslab ignore-gfp-wait");

	fail_nth_fd = open("/proc/self/fail-nth", O_WRONLY | O_CLOEXEC);
	if (fail_nth_fd < 0)
		perror("open /proc/self/fail-nth");
}

static void safe_umount(const char *mnt)
{
	for (int i = 0; i < 50; i++) {
		if (umount2(mnt, 0) == 0)
			return;
		if (errno != EBUSY) {
			perror("umount2");
			return;
		}
		usleep(20000);
	}
	umount2(mnt, MNT_DETACH);
}

int main(int argc, char **argv)
{
	if (argc != 3) {
		fprintf(stderr, "Usage: %s <dev> <mnt>\n", argv[0]);
		return 2;
	}

	const char *dev = argv[1];
	const char *mnt = argv[2];
	char test_path[512];
	char probe_path[512];
	int aborted = 0;

	setup_failslab_debugfs();
	mkdir(mnt, 0755);

	if (mount(dev, mnt, "btrfs", 0, NULL) < 0) {
		perror("mount btrfs");
		write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "Y");
		return 1;
	}

	int mntfd = open(mnt, O_RDONLY | O_DIRECTORY | O_CLOEXEC);

	if (mntfd < 0) {
		perror("open mnt");
		goto out_umount;
	}

	struct btrfs_ioctl_quota_ctl_args qargs = {
		.cmd = BTRFS_QUOTA_CTL_ENABLE,
		.status = 0,
	};
	if (ioctl(mntfd, BTRFS_IOC_QUOTA_CTL, &qargs) < 0) {
		perror("BTRFS_IOC_QUOTA_CTL enable");
		goto out_close_mnt;
	}

	if (ioctl(mntfd, BTRFS_IOC_QUOTA_RESCAN_WAIT, 0) < 0 && errno != ENOTCONN)
		perror("BTRFS_IOC_QUOTA_RESCAN_WAIT");

	snprintf(test_path, sizeof(test_path), "%s/testfile", mnt);
	snprintf(probe_path, sizeof(probe_path), "%s/probe", mnt);

	int fd = open(test_path, O_CREAT | O_RDWR | O_TRUNC | O_CLOEXEC, 0644);

	if (fd < 0) {
		perror("open testfile");
		goto out_close_mnt;
	}

	/*
	 * First fallocate populates trans->delayed_refs.dirty_extents with a
	 * btrfs_qgroup_extent_record carrying data_rsv=4096 and
	 * data_rsv_refroot=5 in the running transaction.
	 */
	if (fallocate(fd, 0, 0, 4096) < 0) {
		perror("initial fallocate");
		goto out_close_fd;
	}

	/*
	 * Inject slab allocation failure during a subsequent fallocate in the
	 * same transaction so add_delayed_ref() fails and aborts the
	 * transaction before commit runs btrfs_qgroup_account_extents().
	 */
	for (int nth = 1; nth <= 80; nth++) {
		set_fail_nth(nth);
		int ret = fallocate(fd, 0, (off_t)nth * 4096, 4096);
		int saved = errno;

		set_fail_nth(0);
		if (ret < 0)
			printf("fail_nth=%d fallocate failed: %s\n",
			       nth, strerror(saved));

		int pfd = open(probe_path,
			       O_CREAT | O_WRONLY | O_TRUNC | O_CLOEXEC, 0644);
		if (pfd < 0 && errno == EROFS) {
			printf("triggered transaction abort (EROFS) at fail_nth=%d\n",
			       nth);
			aborted = 1;
			break;
		}
		if (pfd >= 0) {
			close(pfd);
			unlink(probe_path);
		}
	}

	if (!aborted)
		fprintf(stderr, "warning: transaction did not abort in fail_nth sweep\n");

out_close_fd:
	close(fd);
out_close_mnt:
	close(mntfd);
out_umount:
	set_fail_nth(0);
	if (fail_nth_fd >= 0)
		close(fail_nth_fd);
	write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "Y");
	safe_umount(mnt);
	return aborted ? 0 : 1;
}

5. Discussion on Fix Direction
==============================
1. In btrfs_qgroup_destroy_extent_records() (fs/btrfs/qgroup.c:4966-4976
   on mainline; :4976-4986 on for-next), free each entry's reserved
   data space before freeing the entry:

       btrfs_qgroup_free_refroot(trans->fs_info,
                                 entry->data_rsv_refroot,
                                 entry->data_rsv,
                                 BTRFS_QGROUP_RSV_DATA);

   (btrfs_qgroup_free_refroot() already returns early when
   !btrfs_is_fstree(ref_root) or num_bytes == 0.)

2. Locking note in btrfs_destroy_delayed_refs()
   (fs/btrfs/delayed-ref.c:1375-1378):
   btrfs_qgroup_destroy_extent_records(trans) is currently called while
   holding spin_lock(&delayed_refs->lock), whereas
   btrfs_qgroup_free_refroot() acquires spin_lock(&fs_info->qgroup_lock)
   (fs/btrfs/qgroup.c:3735). Calling
   btrfs_qgroup_destroy_extent_records(trans) immediately after
   spin_unlock(&delayed_refs->lock) avoids introducing a
   delayed_refs->lock -> qgroup_lock lock nesting. This is safe because
   the only non-selftest caller is btrfs_cleanup_one_transaction()
   (fs/btrfs/disk-io.c:4985), which runs after
   atomic_read(&t->num_writers) == 0 (disk-io.c:5032-5033) and after all
   delayed refs on that transaction have been torn down.

3. In btrfs_qgroup_account_extents() (fs/btrfs/qgroup.c:3146-3156),
   moving btrfs_qgroup_free_refroot() below the cleanup: label also
   prevents record->data_rsv from leaking when btrfs_find_all_roots()
   fails with an error.

We would be happy to test a patch or prepare one based on your preferred
approach.

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
