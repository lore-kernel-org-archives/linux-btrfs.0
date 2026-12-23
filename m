Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046235;
	b=vgfJLSed1OarLJpgItLxziy3cysC19oi3ukok3kHpanGQHWDSOweY+vuO0rAfyTLUjFJ
	 vAwzNXoSlziwblB0a9v0vTUG3wRRBdViZVu9WaVK0rRuF6Zn91A0SuLzvN/iE1OCY+efU
	 3T0NxfTxy01OAiujFEA+7O7L+AqoKVW5A5KF2DINptK2p2ZPQNJB5AvUjo/im01EhQVoY
	 70XAdaL36LUQMSYf4+9TgDKcMiNH5W29wivfw5KNN+TpAsceSd4T7oyTx9xcB+uZJeDpL
	 6u33oc57qphD1aE/MONTy673ncwvrUlIi/0V0119X8zlq1pmBxZxSjHURT3zOCE2AkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WvhQ7X+T2GqqHarL4SIklFl+cDWa7kYPDomezJaRpFo=;
	b=eh6cEvXf/CLASnCAsF4O4x+7zCF/0ZaHT7RzhlS9VrePQ+vtW35/r+fFRUroDEpBlVCg
	 HcyS0J3zt86VA0vWO2qirkTvz/AG2iX0v9QTbPLr8HMwEXoSurTb9hdROU6vdpRVKWqVr
	 1HDXpOW1d1foTrDgxbs1RfuzibzTR86FXQgrygOV3wxHkIYYaf22d5AqHpLsK9BE8vY6M
	 6C1uf4B22SpdOpnIZhCV7tMz9QCFjeBf/F8sHMBsSWnmg9139JtZEiWgU2IUik1e/8CEu
	 G0ccYoOoZzItIF5J0vlTsmEPv0jN+ZOgVId63i/WU3C6TOb3hmOfJvGGd4Q+DmmBQHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MaAJeeI4;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE575606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 17:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE575606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MaAJeeI4
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1babedddaso894365a12.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 09:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046234; x=1798651034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WvhQ7X+T2GqqHarL4SIklFl+cDWa7kYPDomezJaRpFo=;
        b=MaAJeeI4S4ktW3K+PMXE/Yhi5At1Unroezg+e3XkebA4uLfCKPXeq+Bj/Wyzw8Z62S
         8l/6MNqqHjWLgSLcyhB7UWLxMUPtK/OeteOPbrVj6KLWAGf1NhZkN8xvLjvsrWgpFXwr
         D5Oi9BP9iAPOURu+ksCMYuaVrB/UdNqFI0a7iL/vrMvuFT3z0yXJPyhTJMr6RijlxHul
         oF7U/ViclX5uheCkGbgnR4UFqp9/3F19TAUrQnwhrKVPtu7lSj22ShlWCXnFiXTs/c7d
         PyhGYqt8xxwYsx5N4WPBpnNgMlEMogRKnBPHcCpexp2kOzfj1/d5fQ6ScNLf1jDeK3UG
         k/LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046234; x=1798651034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WvhQ7X+T2GqqHarL4SIklFl+cDWa7kYPDomezJaRpFo=;
        b=UTEa7zpSbpt/skgsIybKJUv+MjY/SoX4xjs1q0VQ337bu3MVtamkHRW05+AqncgbN1
         8yxC6PX7burmgqv3r+P7bZq0RHp2zfLMfxSDNSo6o+rkpbep4o79No7Ldap/crY2SZ1O
         PCQJalppMF9ozRoB7HPY/M/3scOj+ZOo3TG0S8jjpSNXbCBelM5FOyJkXIteDCgCLg7K
         /xjjBEVFA0Q1EmzPQHlK5AxY+9uqYnQ4+rCVIxc8mR27g5uSfXmoIFoWeuk+DlTyK68o
         9tegQTd/5NgYphh0WOj8b0GvKIEJWRM15To3w58UVduw9C8NPKsLQlIx1R4ddRFCgeZ/
         kf9A==
X-Gm-Message-State: AB4q+uEW8kNEXhQaGJcD4FpHM6jozWWPDWmSsIu8SAYkuvPSqzithC+2
	HtsA4fRXd4+431HtfLGqG6qPzIUaIr8QYXxa95W70UQvFjY0Hd39dMBf
X-Gm-Gg: AZFdTZes7LxPqrydjbplpcDPyeRlySwUbfWvfpA8Byn1/N6EEl4aIOALyhrmsPMgbSz
	Spelt709sLDoJEtfJia/JVi2GB0AQi3hwmjsUSfJtw6cpqI0kRE1NiWCw49hrJKTynsd6KPuzaT
	7A+l6SGAufEUTTX9S4aUr0q+9CVhEof4KCEHMf71WjyspH5/Ok0xJPQHwyraOojL9V7xOXpVTxk
	YK9BMLOyRWrN+s0KDmPUicVnsZf4esmc/++rybtOkPMK8/eChIJOFYOsIUJNlsnB1N1R9UUFwx8
	Z8zfYoqTAd0RPCiH5JnHIViY12jO419UGbmFbXPZz4KRyc676CfiDnT7NiY0hsrCDzFmc3tMQ0F
	Mr/NXDeU4eurO/XeIhS2qe46RokzBKDz9bt1XdOQNrOTc4lxb8/9b1Plu9r/l+9VZ/qBlkiAQwz
	xd23X/16j4HoVqqkyzEupx3MnXVm3pZCa+R0CNJmWZRPUzvBflY+GcBh4Y5bonpBfNGUU5zXJqz
	GmupgIg6Um6T26ZJOQ85h51GygM9DEXfC4HwY3n2jzL/9MA9kjLMa3U2waGr7yKwHxt0+qYoJ1K
	Vp/Z2YB5vZ/aT6JshH9Kkmn9dRKsbMeKvDhPEaN0uPiT1ITggGhskGrs/izvFitl4EWRA6YNwu7
	9trK7npxqfvddgNm4+eu3BMh1y5BlgyuNI1hvmS/jJ/k3rpwvV6kU0E8+1qnCMr3WGVPitKt/nK
	nIjnx0D7/KjkJ09mCQj+0fyOacuqGisEmRLbD9uPut7L3iszizBw==
X-Received: by 2002:a05:6a00:2e94:b0:8f1:ef04:548f with SMTP id d2e1a72fcca58-8f274df6fe3mr5470580b3a.60.1798046233778;
        Wed, 23 Dec 2026 09:17:13 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm11502100b3a.38.2026.12.23.09.17.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:17:13 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] btrfs: delayed_refs_rsv.size leak when RO->RW remount fails to enable space_cache=v2
Date: Thu, 24 Dec 2026 01:17:08 +0800
Message-Id: <20261223171708.1737658-1-cucdylandeng@gmail.com>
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

Hi David, Chris, Filipe, Qu, and linux-btrfs developers,

Using our customized syzkaller-based fuzzer, we found a reproducible
fs_info->delayed_refs_rsv.size leak triggering
WARN_ON(fs_info->delayed_refs_rsv.size > 0) in
btrfs_release_global_block_rsv() (fs/btrfs/block-rsv.c:482), and
verified it on unmodified mainline Linux 7.4.0-rc6-g07aa4b02beee (Not
tainted; also observed on linux-next-20261211).

Note that this has a different root cause from the earlier syzbot
btrfs_release_global_block_rsv report in update_existing_head_ref()
(csum leaf leak when reallocating a freed extent with a smaller size):
here delayed_refs_rsv.reserved is 0 and only delayed_refs_rsv.size is
leaked (exactly half of the delayed ref bytes added during remount).

Root Cause
----------
btrfs_calc_delayed_ref_bytes() (fs/btrfs/delayed-ref.h:309-328) doubles
the calculated reservation size when btrfs_test_opt(fs_info,
FREE_SPACE_TREE) is true:

    num_bytes = btrfs_calc_insert_metadata_size(fs_info, num_delayed_refs);
    if (btrfs_test_opt(fs_info, FREE_SPACE_TREE))
        num_bytes *= 2;

During an RO->RW remount that enables space_cache=v2 (FREE_SPACE_TREE):

1. btrfs_reconfigure() (fs/btrfs/super.c:1514) calls
   btrfs_ctx_to_info(fs_info, ctx), setting FREE_SPACE_TREE in
   fs_info->mount_opt before calling btrfs_remount_rw() (line 1535) ->
   btrfs_start_pre_rw_mount() (fs/btrfs/disk-io.c:3229) ->
   btrfs_create_free_space_tree() (fs/btrfs/free-space-tree.c:1170).
2. Inside btrfs_create_free_space_tree(), btrfs_create_tree() /
   btrfs_force_cow_block() adds delayed tree refs.
   btrfs_update_delayed_refs_rsv() (fs/btrfs/delayed-ref.c:88-129)
   calls btrfs_calc_delayed_ref_bytes(), sees FREE_SPACE_TREE set, and
   adds 2 * btrfs_calc_insert_metadata_size() per ref to
   fs_info->delayed_refs_rsv.size.
3. btrfs_create_free_space_tree() then fails (here -ENOMEM in
   btrfs_force_cow_block:555; also reproducible via -ENOMEM in
   btrfs_insert_item() or populate_free_space_tree() at line 1207),
   calls btrfs_abort_transaction(trans, ret) (line 1189), and returns
   the error with the aborted transaction's delayed refs still queued.
4. btrfs_reconfigure() jumps to restore: (fs/btrfs/super.c:1554-1555)
   and calls btrfs_ctx_to_info(fs_info, &old_ctx), clearing
   FREE_SPACE_TREE from fs_info->mount_opt.
5. On unmount, close_ctree() -> btrfs_cleanup_transaction() ->
   btrfs_cleanup_one_transaction() -> btrfs_destroy_delayed_refs()
   (fs/btrfs/delayed-ref.c:1304-1328) -> drop_delayed_ref() (line 409)
   -> btrfs_delayed_refs_rsv_release(fs_info, 1, 0) (line 66-79) calls
   btrfs_calc_delayed_ref_bytes() again. Because FREE_SPACE_TREE is now
   cleared, it subtracts only 1 * btrfs_calc_insert_metadata_size()
   instead of 2x, permanently leaking the remaining half into
   delayed_refs_rsv.size (e.g., 0x40000 for 16 KiB nodesize per ref)
   until unmount hits WARN_ON(fs_info->delayed_refs_rsv.size > 0) at
   fs/btrfs/block-rsv.c:482.

While our minimal reproducer uses failslab to fail inside
btrfs_create_free_space_tree(), the same leak happens on any real error
(such as -ENOSPC or I/O error) that aborts the transaction during an
RO->RW remount enabling space_cache=v2.

Suggested Fix Direction
-----------------------
Ensure the FREE_SPACE_TREE multiplier used in
btrfs_update_delayed_refs_rsv() and btrfs_delayed_refs_rsv_release()
matches for the lifetime of a delayed ref / transaction -- for example:
- keep the effective delayed-ref sizing flag/multiplier consistent
  across transaction abort cleanup (e.g., tracking it per transaction or
  avoiding clearing FREE_SPACE_TREE before aborted-transaction cleanup
  completes when btrfs_start_pre_rw_mount() fails), or
- account/subtract the exact byte count stored in delayed_refs_rsv
  rather than recomputing it from live fs_info->mount_opt.

Reproducer (failslab on clean mkfs.btrfs -R ^free-space-tree image)
------------------------------------------------------------------
1. Create and attach a 128 MiB btrfs image without free-space-tree:
       truncate -s 128M /tmp/base_nofst.img
       mkfs.btrfs -f -R ^free-space-tree /tmp/base_nofst.img
       losetup -f --show /tmp/base_nofst.img
2. Compile and run (gcc -O2 -o repro_case41 repro_case41.c):
       ./repro_case41 /dev/loop0 /mnt/btrfs_case41 30
   (The exact fail-nth value may vary slightly by kernel config/boot;
   in our clean 4-vCPU 7.4.0-rc6-g07aa4b02beee boot, fail-nth=30 hits
   btrfs_release_global_block_rsv() directly as the first warning with
   Not tainted.)

repro_case41.c:
---
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <unistd.h>

static void write_str(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY);
	if (fd < 0) {
		perror(path);
		exit(1);
	}
	if (write(fd, val, strlen(val)) < 0) {
		perror(path);
		close(fd);
		exit(1);
	}
	close(fd);
}

static void setup_failslab(void)
{
	write_str("/sys/kernel/debug/failslab/ignore-gfp-wait", "0");
	write_str("/sys/kernel/debug/failslab/space", "0");
	write_str("/sys/kernel/debug/failslab/probability", "0");
	write_str("/sys/kernel/debug/failslab/interval", "1");
	write_str("/sys/kernel/debug/failslab/times", "0");
	write_str("/sys/kernel/debug/failslab/task-filter", "1");
	write_str("/sys/kernel/debug/failslab/verbose", "0");
}

int main(int argc, char **argv)
{
	const char *dev = (argc >= 2) ? argv[1] : "/dev/loop0";
	const char *mnt = (argc >= 3) ? argv[2] : "/mnt/btrfs_case41";
	const char *fail_nth = (argc >= 4) ? argv[3] : "30";
	int ret, saved_errno;

	mkdir(mnt, 0755);
	setup_failslab();

	if (mount(dev, mnt, "btrfs", MS_RDONLY, "nospace_cache") != 0) {
		perror("mount ro");
		return 1;
	}

	write_str("/proc/self/make-it-fail", "1");
	write_str("/proc/self/fail-nth", fail_nth);

	ret = mount(NULL, mnt, NULL, MS_REMOUNT, "rw,space_cache=v2");
	saved_errno = errno;

	write_str("/proc/self/fail-nth", "0");
	write_str("/proc/self/make-it-fail", "0");

	printf("fail-nth=%s: remount ret=%d errno=%d (%s)\n",
	       fail_nth, ret, saved_errno, ret ? strerror(saved_errno) : "OK");

	if (umount(mnt) != 0) {
		perror("umount");
		return 1;
	}
	return 0;
}
---

Decoded Dmesg (unmodified mainline 7.4.0-rc6-g07aa4b02beee, Not tainted)
----------------------------------------------------------------------
[   13.710185] BTRFS: device fsid bbb74e49-3dfe-44d0-a14f-4c2d68040204 devid 1 transid 6 /dev/loop0 (7:0) scanned by repro_case41 (361)
[   13.716366] BTRFS info (device loop0): first mount of filesystem bbb74e49-3dfe-44d0-a14f-4c2d68040204
[   13.716389] BTRFS info (device loop0): using crc32c checksum algorithm
[   13.727086] BTRFS info (device loop0): turning on async discard
[   13.727967] BTRFS info (device loop0 state M): creating free space tree
[   13.729195] BTRFS error (device loop0 state MA): Transaction 7 aborted (-ENOMEM)
[   13.729205] BTRFS: error (device loop0 state MA) in btrfs_force_cow_block:555: errno=-12 Out of memory
[   13.729242] BTRFS: error (device loop0 state EMA) in btrfs_create_free_space_tree:1189: errno=-12 Out of memory
[   13.729280] BTRFS warning (device loop0 state EMA): failed to create free space tree: -ENOMEM
[   13.732939] BTRFS info (device loop0 state EA): last unmount of filesystem bbb74e49-3dfe-44d0-a14f-4c2d68040204
[   13.735399] ------------[ cut here ]------------
[   13.735404] WARNING: fs/btrfs/block-rsv.c:482 at btrfs_release_global_block_rsv+0x1fc/0x2c0, CPU#0: repro_case41/361
[   13.758837] Modules linked in:
[   13.760043] CPU: 0 UID: 0 PID: 361 Comm: repro_case41 Not tainted 7.4.0-rc6-g07aa4b02beee #12 PREEMPT(full)
[   13.763522] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   13.766799] RIP: 0010:btrfs_release_global_block_rsv (fs/btrfs/block-rsv.c:482 (discriminator 1))
[   13.800298] Call Trace:
[   13.801222]  <TASK>
[   13.802160]  btrfs_free_block_groups (fs/btrfs/block-group.c:4447)
[   13.804611]  close_ctree (fs/btrfs/disk-io.c:4652)
[   13.809610]  generic_shutdown_super (fs/super.c:723)
[   13.811438]  kill_anon_super (fs/super.c:1315)
[   13.813414]  btrfs_kill_super (fs/btrfs/super.c:2139)
[   13.815417]  deactivate_locked_super (fs/super.c:558)
[   13.816922]  cleanup_mnt (fs/namespace.c:1396)
[   13.818242]  task_work_run (kernel/task_work.c:233 (discriminator 1))
[   13.821287]  exit_to_user_mode_loop (kernel/entry/common.c:70 kernel/entry/common.c:101)
[   13.825351]  do_syscall_64 (arch/x86/entry/syscall_64.c:107)
[   13.827084]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   13.855783]  </TASK>
[   13.856732] ---[ end trace 0000000000000000 ]---

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
