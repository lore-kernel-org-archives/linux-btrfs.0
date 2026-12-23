Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046240;
	b=gWUKFbIztFTgKbZ8fuDUfskOs3iJ++c2qVR9UAI6ykX21tOITX3jLIX/rgc7PtIf+p/v
	 Qz3WInONpftCpzOU55q0pEPG9e64QlZPx1DmovDhyZI8eie4Uwc2FscMNrjS/dbs3iIg4
	 pJq87baQpT29j5RjqMFa6HFAKayf3BO4qllV5gSoYUxjt5Kat7KEi9YWnARNZr3VKEQFt
	 PzLB/ds4xua2t6S68KZmPrrwLks6RRayFqHTgo+Jv9zSy1F/5Edxr90ECVDB4/NiTGEYl
	 yNtwzXXxea78+abcdF2a+J5qVJgR3V9s4Kgu/JGh8jQejqR+9UBwlratF9FNErtBb2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rpXrDQnnmWpGTALm508DpJacVe+tK5HYEAarhE6gTI0=;
	b=fFaOq5kNA475+2N1GXis+gyIKA+gp80eBnR+ZVhqRYm3c+YOGTtP29bmqMx5Oewz1Mfb
	 ByjdVQPyZ/d1LDts0nPqgCY4vQP+Nf57Ft8cBm1ML+X6tsXvX5ypk6/2+1k+ROcHRS9xX
	 z0tsem0rqbwWAM+A3CJG56SBUG0h70SY4KM3r1VoABb0631SQ058G8iLheQTzL0Dkx6kF
	 tt3SeEbH72gDNyRkzdDgst9XSN/r7+1WZk5E2N5OG8gHGybPjPXxDBQyHlDMy28neJbBN
	 bk/R5Eacr1fK80Re+09QCyDSgG7hjN+tX6wKFtvWAx2ioXxAO4H3dI1vZBndXiXBbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QRM/MmZZ";
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BC6606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 17:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRM/MmZZ
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f53ed6114dso8826765ad.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 09:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046239; x=1798651039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rpXrDQnnmWpGTALm508DpJacVe+tK5HYEAarhE6gTI0=;
        b=QRM/MmZZ80NhJHdr3wNxmBBicdOlyQk0Emkwn2YVEW8CUHOCLM3hidg5pdUuQfQ3bW
         hXbEKnbIAC9OMaTXMFvwxD7I+vzErCjp6MIRoBXbYx17KNZ6VnQT9mhdURaOgRIFDILK
         z1IMP1R6CGGgzmDAKIEU35ubSmM9+sdZvdneueybaNDM2grIcuzTsysBUxxa6gHDgHY1
         C5FMCAyEYwPGESBLWBlRGq4jn1ApCSvRk27YPYC19owc7pyG3QcXTNtKPOdq6ig8TUPs
         xiIUbtR4neS3YcV5Yxv66zVJ8A/kxkoVaudDX9Pwz9wkhhFrnpLinWZRSNVFGDlJM+ub
         ztQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046239; x=1798651039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rpXrDQnnmWpGTALm508DpJacVe+tK5HYEAarhE6gTI0=;
        b=l0gIJAF3oUlMCFxhw3fKYWvSMx/nkFbLd4jgSgYeZVLvPTFTKkaAzH3bQHKHeQUD8f
         G8VFW0FPyQhX9wtgw5DDmTWxr2soJji9ezO6rsh9Us+E1FbehcyTfQjhiLw8Rg3gbtQR
         GCcMcAMrh+ZfYjJQE7LU+xXmK1WQC1arNdGns/4itUAgxEksOZkz7fY6jujEjjzNQWVL
         mZKTXRmYOXfDPYM8Ty+a1cWhmiWHG6/z7bp4HWt7EiSZmqMrTxq9x3qxZdlf30LhkpgN
         LsJx8bz5bZzh8UmqYmrziJ2u0ZvCYFGerZEtOEnCNFWTgNmvYFKq+Cz98d55IujQ4xt7
         S2oA==
X-Gm-Message-State: AB4q+uH9JQDHfE/J6Wiw5rKXmIvIi6hIQZIgYYdog3Ju249HHlvUlupQ
	VVyz8R7HFlaQv6N8tX2jDbnzPJN+F62mZFgP4Qb6jLpFhS+KrL0C05Ia
X-Gm-Gg: AZFdTZdEe8r/3D6YK8OiXVuyDDMKyCAmOPNRfm+EEkXpECMiJmdLz+V+eS9ytuXDLJW
	P5aOVM7thd+z8ijaUDIBcnr4IHmxkqIEhAzfDUJa3yhY8ebWZxVyksmdxlFERsD/+3PjqQTD2zT
	SZqMc8DEMvW486spW49U7tiAjnEIX54kUoqmvpOOMcUJoUC8fWD6TuSPs/+JkK0OU7qINFolKRz
	lrXfsTtlScT1+9ZM8rHR+Iy4jQwOKJMvER48+oELn3BsPJhDp30jT3WTNwJbAu33FdWyqW4jNlm
	3bkXPx/P+xOz+PAQPfeUwIt8Bu688L8+1PJoI99H3sb+ZU94u1mU/efgJ8H81MyCNWdCvlLpbEP
	y5554WinC0bbWWBxtFPH0QRb2ZJO0/GlpByO+WxVwZhasljgBqeoGoabi5U3bw7z5JEu5/kJk8Z
	0v6rwbHiaF4pW2rUtokt9UvUUpgN7Q573XA0b0mddS3yNydM+ovHCyTHRkr36hIFYm9PsOfrYXe
	PzPOGcqqbJwKw8k+oZK4FrWWp5h5Lv8gBanufXima2Bq9L1eZhjzlD/kUSe5VkM5uuaGmIupz2o
	D8fQYDuEZR9ekj+rsbtN/87GRtRWZWUQwpvBbYcv3XVWEmQl1pmvSXUqUJn6LU8J7rswAk4w9Tl
	gGx/BMzcD4sYKJ5WInS1WABc3OSNb7nmFHAVW9QSQJk99lqMGqD/zQ3eNUlnK9rH4rmc8ctUEY/
	SxYuaHDFotS0OyqUsmYxHNRrPy8lwg
X-Received: by 2002:a17:903:388c:b0:2f7:645d:d0d8 with SMTP id d9443c01a7336-2f772127758mr48389035ad.28.1798046238778;
        Wed, 23 Dec 2026 09:17:18 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm44260625ad.18.2026.12.23.09.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:17:18 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] btrfs: qgroup data reserved space underflow and leak in qgroup_reserve_data() race
Date: Thu, 24 Dec 2026 01:17:14 +0800
Message-Id: <20261223171714.1737730-1-cucdylandeng@gmail.com>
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
race between buffered writes and writeback that triggers both a qgroup
data reserved space underflow warning in qgroup_rsv_release()
(fs/btrfs/qgroup.c:100) and a matching qgroup reserved space leak
warning in close_ctree() (fs/btrfs/disk-io.c:4603), and verified it on
unmodified mainline Linux 7.4.0-rc6-g07aa4b02beee (zero fault
injection, Not tainted; also observed on linux-next-20261211).

Root Cause
----------
In qgroup_reserve_data() (fs/btrfs/qgroup.c:4321-4331),
EXTENT_QGROUP_RESERVED is recorded in inode->io_tree before
qgroup_reserve() increments qgroup->rsv.values[BTRFS_QGROUP_RSV_DATA]:

    ret = btrfs_set_record_extent_bits(&inode->io_tree, start,
                                       start + len - 1, EXTENT_QGROUP_RESERVED,
                                       reserved);
    to_reserve = reserved->bytes_changed - orig_reserved;
    ...
    if (ret < 0)
        goto out;
    ret = qgroup_reserve(root, to_reserve, true, BTRFS_QGROUP_RSV_DATA);

On the buffered write path, copy_one_range() (fs/btrfs/file.c:1212-1257)
calls reserve_space() -> btrfs_qgroup_reserve_data() without holding the
folio lock or the extent lock in inode->io_tree. A concurrent writeback
(e.g. wb_workfn or sync_file_range(SYNC_FILE_RANGE_WRITE)) can therefore
race on the same range:

1. Task A (copy_one_range -> qgroup_reserve_data, fs/btrfs/qgroup.c:4321)
   sets EXTENT_QGROUP_RESERVED for [0, 4095] while
   qgroup->rsv.values[BTRFS_QGROUP_RSV_DATA] is still 0 (for example,
   after a prior writeback cleared EXTENT_QGROUP_RESERVED during the
   unlocked window between reserve_space() and prepare_one_folio(),
   leaving EXTENT_DELALLOC re-dirtied without EXTENT_QGROUP_RESERVED).
2. Before Task A reaches qgroup_reserve() (line 4331), Task B runs
   writeback on the same file: __cow_file_range_inline()
   (fs/btrfs/inode.c:677) -> btrfs_qgroup_free_data() ->
   __btrfs_qgroup_release_data() (fs/btrfs/qgroup.c:4457-4469) clears
   EXTENT_QGROUP_RESERVED (bytes_changed = 4096) and calls
   btrfs_qgroup_free_refroot() -> qgroup_rsv_release(), hitting:
       qgroup 5 data reserved space underflow, have 0 to free 4096
       WARNING: fs/btrfs/qgroup.c:100 at qgroup_rsv_release
3. Task A then resumes at line 4331 and adds 4096 to
   qgroup->rsv.values[BTRFS_QGROUP_RSV_DATA] after EXTENT_QGROUP_RESERVED
   has already been cleared. Those 4096 bytes are never released and
   trigger on unmount:
       BTRFS warning (device loop0 state I): qgroup 0/5 has unreleased space, type 0 rsv 4096
       WARNING: fs/btrfs/disk-io.c:4603 at close_ctree

Suggested Fix Direction
-----------------------
Reserve the qgroup quota counter (or serialize setting
EXTENT_QGROUP_RESERVED and updating qgroup->rsv.values[]) before
exposing EXTENT_QGROUP_RESERVED to concurrent writeback/release paths.
For example, if qgroup_reserve() succeeds before setting
EXTENT_QGROUP_RESERVED (or the state bit update is ordered after the
reservation / synchronized with writeback), concurrent
btrfs_qgroup_free_data() will never observe EXTENT_QGROUP_RESERVED
without the corresponding reservation already accounted in qgroup->rsv.
In addition, the unlocked window between reserve_space() and
prepare_one_folio() / lock_and_cleanup_extent() in copy_one_range()
allows concurrent writeback to clear EXTENT_QGROUP_RESERVED before the
folio is re-dirtied.

Note that on non-CONFIG_BTRFS_DEBUG kernels the underflow WARN_RATELIMIT
is compiled out, but qgroup_rsv_release() still clamps the counter to 0
and the subsequent qgroup_reserve() permanently leaks the reserved
bytes until unmount (or causes premature -EDQUOT errors).

Reproducer (zero fault injection, hits in ~40-180 ms)
-----------------------------------------------------
1. Create and attach a 128 MiB btrfs image:
       truncate -s 128M /tmp/b42.img
       mkfs.btrfs -f /tmp/b42.img
       losetup -f --show /tmp/b42.img
2. Compile and run (gcc -O2 -pthread -o repro_case42 repro_case42.c):
       ./repro_case42 /dev/loop0 /mnt/btrfs_case42 15 0 "ssd,flushoncommit"

repro_case42.c:
---
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/btrfs.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>

static atomic_bool stop_flag = false;
static int g_nfiles = 2;
static int g_fds[8];

static bool kmsg_has_underflow(int kfd)
{
	char buf[8192];
	ssize_t n;

	while ((n = read(kfd, buf, sizeof(buf) - 1)) > 0) {
		buf[n] = '\0';
		if (strstr(buf, "reserved space underflow"))
			return true;
	}
	return false;
}

static void *writer_thread(void *arg)
{
	int id = (int)(uintptr_t)arg;
	int fd = g_fds[id % g_nfiles];
	unsigned long iter = 0;

	while (!atomic_load_explicit(&stop_flag, memory_order_relaxed)) {
		const char *data = (iter & 1) ? "AAAAAAA" : "BBBBBBB";
		loff_t off = (iter & 1) ? 0 : 7;
		pwrite(fd, data, 7, off);
		if ((iter & 0xff) == 0)
			ftruncate(fd, 7);
		iter++;
	}
	return NULL;
}

static void *flusher_thread(void *arg)
{
	int id = (int)(uintptr_t)arg;
	int fd = g_fds[id % g_nfiles];

	while (!atomic_load_explicit(&stop_flag, memory_order_relaxed))
		sync_file_range(fd, 0, 4096, SYNC_FILE_RANGE_WRITE);
	return NULL;
}

int main(int argc, char **argv)
{
	const char *dev = (argc >= 2) ? argv[1] : "/dev/loop0";
	const char *mnt = (argc >= 3) ? argv[2] : "/mnt/btrfs_case42";
	int max_sec = (argc >= 4) ? atoi(argv[3]) : 15;
	int pre_dirty = (argc >= 5) ? atoi(argv[4]) : 0;
	const char *opts = (argc >= 6) ? argv[5] : "ssd,flushoncommit";
	int kfd, mnt_fd;
	struct btrfs_ioctl_quota_ctl_args qargs = {
		.cmd = BTRFS_QUOTA_CTL_ENABLE,
		.status = 0,
	};
	pthread_t wt[2], ft[2];
	bool hit = false;

	mkdir(mnt, 0755);
	if (mount(dev, mnt, "btrfs", 0, opts) != 0) {
		perror("mount");
		return 1;
	}

	for (int i = 0; i < g_nfiles; i++) {
		char path[256];
		snprintf(path, sizeof(path), "%s/f%d", mnt, i);
		g_fds[i] = open(path, O_RDWR | O_CREAT | O_TRUNC, 0644);
		if (g_fds[i] < 0) {
			perror("open file");
			return 1;
		}
		if (pre_dirty)
			pwrite(g_fds[i], "XXXXXXX", 7, 0);
	}

	mnt_fd = open(mnt, O_RDONLY | O_DIRECTORY);
	if (mnt_fd < 0) {
		perror("open mnt");
		return 1;
	}
	if (ioctl(mnt_fd, BTRFS_IOC_QUOTA_CTL, &qargs) != 0) {
		perror("BTRFS_IOC_QUOTA_CTL");
		close(mnt_fd);
		return 1;
	}
	close(mnt_fd);

	kfd = open("/dev/kmsg", O_RDONLY | O_NONBLOCK);
	if (kfd >= 0)
		lseek(kfd, 0, SEEK_END);

	for (int i = 0; i < 2; i++) {
		pthread_create(&wt[i], NULL, writer_thread, (void *)(uintptr_t)i);
		pthread_create(&ft[i], NULL, flusher_thread, (void *)(uintptr_t)i);
	}

	for (int ms = 0; ms < max_sec * 100; ms++) {
		usleep(10000);
		if (kfd >= 0 && kmsg_has_underflow(kfd)) {
			hit = true;
			printf("HIT underflow at ~%d ms\n", (ms + 1) * 10);
			break;
		}
	}

	atomic_store(&stop_flag, true);
	for (int i = 0; i < 2; i++) {
		pthread_join(wt[i], NULL);
		pthread_join(ft[i], NULL);
	}
	if (kfd >= 0)
		close(kfd);
	for (int i = 0; i < g_nfiles; i++)
		close(g_fds[i]);

	if (umount(mnt) != 0)
		perror("umount");

	return hit ? 0 : 2;
}
---

Decoded Dmesg (unmodified mainline 7.4.0-rc6-g07aa4b02beee, 4 vCPUs)
-------------------------------------------------------------------
[   13.644288] BTRFS info (device loop0): enabling free space tree
[   13.682281] BTRFS info (device loop0): qgroup scan completed (inconsistency flag cleared)
[   13.694256] ------------[ cut here ]------------
[   13.694265] qgroup 5 data reserved space underflow, have 0 to free 4096
[   13.694269] WARNING: fs/btrfs/qgroup.c:100 at qgroup_rsv_release+0x1d5/0x260, CPU#3: repro_case42/370
[   13.701417] Modules linked in:
[   13.702575] CPU: 3 UID: 0 PID: 370 Comm: repro_case42 Not tainted 7.4.0-rc6-g07aa4b02beee #12 PREEMPT(full)
[   13.706086] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   13.708833] RIP: 0010:qgroup_rsv_release (fs/btrfs/qgroup.c:100 fs/btrfs/qgroup.c:90)
[   13.735793] Call Trace:
[   13.736686]  <TASK>
[   13.740933]  btrfs_qgroup_free_refroot (fs/btrfs/qgroup.c:3755)
[   13.744122]  __btrfs_qgroup_release_data (fs/btrfs/qgroup.c:4467)
[   13.750171]  __cow_file_range_inline (fs/btrfs/inode.c:677)
[   13.752749]  btrfs_run_delalloc_range (fs/btrfs/inode.c:2354 fs/btrfs/inode.c:2410)
[   13.757583]  writepage_delalloc (fs/btrfs/extent_io.c:1685)
[   13.765202]  extent_write_cache_pages (fs/btrfs/extent_io.c:2081 fs/btrfs/extent_io.c:2834)
[   13.777081]  btrfs_writepages (fs/btrfs/extent_io.c:2965)
[   13.781412]  do_writepages (mm/page-writeback.c:2562)
[   13.787359]  filemap_writeback (mm/filemap.c:386)
[   13.794504]  sync_file_range (fs/sync.c:286)
[   13.795937]  __x64_sys_sync_file_range (fs/sync.c:356 fs/sync.c:362 fs/sync.c:359)
[   13.797560]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   13.798854]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   13.822880]  </TASK>
[   13.823691] ---[ end trace 0000000000000000 ]---
[   13.838144] BTRFS info (device loop0): last unmount of filesystem 7c4c54da-f072-4553-910a-355002217ba8
[   13.838558] BTRFS warning (device loop0 state I): qgroup 0/5 has unreleased space, type 0 rsv 4096
[   13.838586] ------------[ cut here ]------------
[   13.838588] qgroup reserved space leaked
[   13.838590] WARNING: fs/btrfs/disk-io.c:4603 at close_ctree+0xa11/0xbd0, CPU#0: repro_case42/351
[   13.849901] Modules linked in:
[   13.851176] CPU: 0 UID: 0 PID: 351 Comm: repro_case42 Tainted: G        W           7.4.0-rc6-g07aa4b02beee #12 PREEMPT(full)
[   13.855085] Tainted: [W]=WARN
[   13.859295] RIP: 0010:close_ctree (fs/btrfs/disk-io.c:4603 (discriminator 1))
[   13.890727] Call Trace:
[   13.891673]  <TASK>
[   13.900377]  generic_shutdown_super (fs/super.c:723)
[   13.902141]  kill_anon_super (fs/super.c:1315)
[   13.903479]  btrfs_kill_super (fs/btrfs/super.c:2139)
[   13.904860]  deactivate_locked_super (fs/super.c:558)
[   13.906703]  cleanup_mnt (fs/namespace.c:1396)
[   13.908073]  task_work_run (kernel/task_work.c:233)
[   13.911252]  exit_to_user_mode_loop (kernel/entry/common.c:70 kernel/entry/common.c:101)
[   13.914343]  do_syscall_64 (arch/x86/entry/syscall_64.c:107)
[   13.915833]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   13.940401]  </TASK>
[   13.941362] ---[ end trace 0000000000000000 ]---
[   13.942980] BTRFS error (device loop0 state I): qgroup reserved space leaked

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
