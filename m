Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376510;
	b=rlyGeADUomZ2Szou/bjySzIpMRoQiE1P4X30182J0MLP2jOYdbN0rcOCMKQBdGt+0WiY
	 7sc1HBaglr0LfTsLmqV4yrja9cmLTCXhszGc3ulqxSSyu8/4oD5jiB0qGAJ7t0dpZ0GIx
	 aPi5X5VUs563QaheD99S0JC17F5hPyBYInELYgxv3kqzWwfFc9gzGbWcnucUVXOJy0mN6
	 DQ2tCVb90gWSjDiKdrNK4Oa3SApH1m5HIuBZ9Z3XMahP9JEKTzX0/uZgyWKLpGQranN33
	 lGBnc3ahoT9omO2w0U1Xg5wzJaIqVirDtIj7I5++3DVws8Bjh9/tLSQM2kkzBubuFMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xXkEHNg7PQbal4KAQg3rt3H2cd25DwiJguetwOZs1nc=;
	b=3PmIy223GO5KyWMeLmL3pOtetzSjRNWa1hVFgThdZO2G40yWuMFXF05Zw5+vAGkrsK0W
	 yIoLyqFY1IUDdm0ZqfKdtQBz3Qw8NNKxR0eDK/75eMwigk903kaIJRyAfT71DMtxWzfev
	 6Tl3ZEsWjQ0hKnz8ezyJrHcPDBMMASHVTVpcyU6rgxozteObSosZ39CcK9qhOCCtTvByg
	 SWR6qaJkQlh3SUDDIPedQpkUXN4mU/CpKq55LSiHRz/5xIGcPFvZpqm32LuXgg9yWOgpW
	 x/8THv9I5PtJq3Yoo2okm3LMuVHTPX2a0KfOD+8eBQaCVqKiGyZDlzAf5i6O9w+tokA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiSCEdKH;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C27B606A31F
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 13:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C27B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TiSCEdKH
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f7376b1b29so41300145ad.1
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 05:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376509; x=1798981309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xXkEHNg7PQbal4KAQg3rt3H2cd25DwiJguetwOZs1nc=;
        b=TiSCEdKH8IO87QU/1sHYadZuiUeVEhHsEKrHrKqBdK2fV2gS+AFylpwlXuF43OnJ7N
         smyGNjfdDEqWE0/IBGqgheGYiLO9QuFt4hA3Fl1owFuSsPi8av+6uZfLCHQn/VmHJs9n
         7gpg1Es6LlgaBTbT7wGI8BYwZsZ4p33q+50kiObcn8fEoPndwTZSa026vKR+tFv+Civm
         sQgZGTTkCw1Cp3tJu+EGEO5YRJZf3x1KH5aXHkLNfK4cOipH+vCk7vRelTjSVTnNMxls
         jEuo12ceZwYsYw9jM0emdir3M0D0akaVRWxEY3vn3vYQcKWBQju0dOvU2as8bXxFnT+D
         6yCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376509; x=1798981309;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xXkEHNg7PQbal4KAQg3rt3H2cd25DwiJguetwOZs1nc=;
        b=z2az8LyzKEJhHxXA672Vj8REug1CINDn6P63N/VhEWuuwL4shfMAxTIeghjyMiCYcs
         Wea0t0gXY+W3UJpVDF/n7/rkf1mx7IAfmkaqKPmNGegh+1l+Ml8fXeLy3uszQnKY9hAJ
         1aumUlaZyl5aBJeExFwwzTUAUnZIb53FucsHr7N18rcgann01BJeQetZvwr8s/GXiTou
         L5S77FRklzoAMigannpvRA06iTo8QUGFnUtX1mW83P0TTrOaGew0+3Xpj+eRHntHRn7F
         pIhQDTyNG+VZbid3nscXBz4Me/Ko0H8w88h7jAGZGEF4unlIW0jHQKyjDlutM++k1Mxz
         dFoQ==
X-Gm-Message-State: AB4q+uGDu8m5kD9JxnoXERoE/T+kopfKK27tDy/uFy6gMp7X/hf3HVa6
	Z3pQobZ43hPDm+2FQE4V6eRfnfozz78vQQM8tAcSIfTPY85oMgdoajE7GmU4SjpY1+Z9Sg==
X-Gm-Gg: AZFdTZfHvarcPMC3p5T24yBKidh6218si5SHmEL7evTAbOOqlY+UUmVapp4v+2vU3E0
	6lpIs7jFScTNpBoagNbs7vMfN8FgrNzdmUaHG2F+4RNb24wbpLpq41MUbqlOc+g8PNnMPxe5wMq
	qHuhyhg49feXqw9UttsHrGfv81EwxtJc02h6+kMCJcu0gw9mHQAz8+cKLugcOLfGCqQ5b1I3Mw9
	tN5G0iGW44QOKclp4BGG9Fj9LgmgyCsJ+i7jhnhR7VuvoYATDt6TDbdmoEpfsqOQfBl5zxUmO/2
	p86nFFCNK1bSbamdLVenPPm0KD/vhRjBPYREcDjvB0Vy+h+XPDlfYpHKOFHLCvHHNTGCbHqw8YB
	3AGHtNPs0dKOOieY9czT3JLoX7ZovHuCYu/R7qNfuAodUiT3Ugoi9rhLZGH4BQZdRTWEoRF49HB
	hElWpcezbZj08DpBm2NkL1tL/BigAgEQ+7qPQerTl98BfQspK9WfHvrhSp9Z1+3MseOH0i8lLNi
	3Uk+b0YKJ0R0E9XA+OuV5hwA88mWyZ+BiV3k6G2BSsEClwjB+6sUkBTCCR8Gs21N/T+1lD89MXS
	rwhoLEp/boyvQZjbEXjtuR/Sc6HPT7rBuDLu51ewcj0TQZ5C7zqpXq2RJ83Sfz4ZhGwVHhlLBDG
	Q2rev7qB45Wj94bdLJfPVwjT+ISLtbjlyxEXXOHIEUfDpA5nJqJ75tyV96v3Y+7OchEXZMtf3IG
	wY/mPUp2tAFkRXyvsGl00PzLvGW//F
X-Received: by 2002:a17:903:22c1:b0:2f5:4c9b:7041 with SMTP id d9443c01a7336-2f77238d778mr163329395ad.50.1798376508294;
        Sun, 27 Dec 2026 05:01:48 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm163719185ad.52.2026.12.27.05.01.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:01:47 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] btrfs: do_trimming() races with btrfs_relocate_block_group(), triggering WARN_ON(rc->block_group->reserved > 0)
Date: Sun, 27 Dec 2026 21:01:42 +0800
Message-Id: <20261227130142.1151202-1-cucdylandeng@gmail.com>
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

Hi David, Chris, Filipe, Qu, and btrfs developers,

Using our customized syzkaller-based fuzzer, we found a reproducible
race between free-space trimming (do_trimming()) and block group
relocation (btrfs_relocate_block_group() / do_nonremap_reloc()),
triggering WARN_ON(rc->block_group->reserved > 0) at
fs/btrfs/relocation.c:5426. We verified it on unmodified mainline Linux
7.4.0-rc6-g07aa4b02beee (clean image, zero fault injection, Not tainted;
also observed on linux-next-20261211 at fs/btrfs/relocation.c:5440 under
discard=async).

Root Cause
----------
do_trimming() (fs/btrfs/free-space-cache.c:2391-2446) is called by both
FITRIM (btrfs_trim_fs() -> btrfs_trim_block_group() at
fs/btrfs/extent-tree.c:6904) and async discard (btrfs_discard_workfn()
-> btrfs_trim_block_group_bitmaps() / btrfs_trim_block_group_extents()
at fs/btrfs/discard.c:566, 580). It reserves the free range while
checking block_group->ro, drops all locks, and sleeps in
btrfs_discard_extent():

    spin_lock(&space_info->lock);
    spin_lock(&block_group->lock);
    bg_ro = block_group->ro;
    if (!bg_ro) {
        block_group->reserved += reserved_bytes;
        spin_unlock(&block_group->lock);
        space_info->bytes_reserved += reserved_bytes;
    } else {
        spin_unlock(&block_group->lock);
    }
    spin_unlock(&space_info->lock);

    ret = btrfs_discard_extent(fs_info, start, bytes, &trimmed, false);

However, do_trimming() does not hold space_info->groups_sem and does not
increment block_group->reservations. Concurrently:

1. btrfs_relocate_block_group() (fs/btrfs/relocation.c:5500-5558) marks
   the block group read-only via btrfs_inc_block_group_ro(bg, true).
2. It calls btrfs_wait_block_group_reservations()
   (fs/btrfs/block-group.c:418-441, which only waits on
   space_info->groups_sem and bg->reservations),
   btrfs_wait_nocow_writers(), and btrfs_wait_ordered_roots() -- none
   of which wait for an in-flight do_trimming() call.
3. For an empty data block group (rc->extents_found == 0),
   do_nonremap_reloc() exits immediately while do_trimming() is still
   inside btrfs_discard_extent() with block_group->reserved > 0, and
   hits WARN_ON(rc->block_group->reserved > 0) at
   fs/btrfs/relocation.c:5426.
4. do_nonremap_reloc() still returns 0, so btrfs_relocate_chunk() can
   proceed toward removing the chunk while discard I/O is still in
   flight on that block group (and btrfs_put_block_group() later risks
   WARN_ON(cache->reserved > 0) at fs/btrfs/block-group.c:200).

Note that btrfs_trim_block_group() freezes the block group via
btrfs_freeze_block_group(), which prevents btrfs_delete_unused_bgs()
from removing it, yet btrfs_relocate_block_group() does not wait for
in-flight trimming. In our reproducer, FITRIM and BTRFS_IOC_BALANCE_V2
collide on empty data block groups, and the warning triggers directly
on a clean mkfs.btrfs image with zero fault injection.

Suggested Fix Direction
-----------------------
Synchronize do_trimming() with btrfs_relocate_block_group(): for
example, take a read lock on space_info->groups_sem (or increment a
dedicated in-flight trim/reservation counter on the block group) while
checking block_group->ro and adding to block_group->reserved in
do_trimming(), release it only after btrfs_discard_extent() completes
and block_group->reserved is decremented, and wait for it in
btrfs_relocate_block_group() after btrfs_inc_block_group_ro().

Reproducer (zero fault injection, clean image)
----------------------------------------------
1. Create a clean 1 GiB single-metadata btrfs image on tmpfs so
   btrfs_commit_transaction() completes quickly while FALLOC_FL_PUNCH_HOLE
   discard spans tens of milliseconds:
   mkdir -p /mnt/ram /mnt/btrfs_c53
   mount -t tmpfs -o size=2G tmpfs /mnt/ram
   truncate -s 1G /mnt/ram/btrfs.img
   mkfs.btrfs -f -m single /mnt/ram/btrfs.img
   losetup /dev/loop0 /mnt/ram/btrfs.img
   mount -o nodiscard /dev/loop0 /mnt/btrfs_c53

2. Compile and run as root (triggers on round 12 in ~20s on a 4-vCPU VM):
   gcc -O2 -Wall -static -pthread -o repro_btrfs_reloc_trim_reserved repro_btrfs_reloc_trim_reserved.c
   ./repro_btrfs_reloc_trim_reserved /mnt/btrfs_c53 30 300 0 16

repro_btrfs_reloc_trim_reserved.c:
---
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/btrfs.h>
#include <linux/fs.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

static int g_mnt_fd = -1;
static int g_delay_us = 0;
static int g_keep_4k = 0;
static uint64_t g_trim_start = 0;
static int g_trim_ret = 0, g_trim_err = 0;
static int g_bal_ret = 0, g_bal_err = 0;
static long g_trim_ms = 0, g_bal_ms = 0;
static pthread_barrier_t g_barrier;

static long now_ms(void)
{
	struct timespec ts;
	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec * 1000L + ts.tv_nsec / 1000000L;
}

static int read_tainted(void)
{
	char buf[32] = {0};
	int fd = open("/proc/sys/kernel/tainted", O_RDONLY);
	if (fd < 0)
		return 0;
	if (read(fd, buf, sizeof(buf) - 1) <= 0) {
		close(fd);
		return 0;
	}
	close(fd);
	return atoi(buf);
}

static void *trim_worker(void *arg)
{
	struct fstrim_range range = {
		.start = g_trim_start,
		.len = UINT64_MAX,
		.minlen = 0,
	};
	long t0;
	(void)arg;

	pthread_barrier_wait(&g_barrier);
	if (g_delay_us < 0)
		usleep((useconds_t)(-g_delay_us));
	t0 = now_ms();
	g_trim_ret = ioctl(g_mnt_fd, FITRIM, &range);
	g_trim_err = g_trim_ret < 0 ? errno : 0;
	g_trim_ms = now_ms() - t0;
	return NULL;
}

static void *bal_worker(void *arg)
{
	struct btrfs_ioctl_balance_args args;
	long t0;
	(void)arg;

	memset(&args, 0, sizeof(args));
	args.flags = BTRFS_BALANCE_DATA;
	args.data.flags = BTRFS_BALANCE_ARGS_USAGE_RANGE;
	args.data.usage_min = 0;
	args.data.usage_max = g_keep_4k ? 10 : 1;

	pthread_barrier_wait(&g_barrier);
	if (g_delay_us > 0)
		usleep((useconds_t)g_delay_us);
	t0 = now_ms();
	g_bal_ret = ioctl(g_mnt_fd, BTRFS_IOC_BALANCE_V2, &args);
	g_bal_err = g_bal_ret < 0 ? errno : 0;
	g_bal_ms = now_ms() - t0;
	return NULL;
}

int main(int argc, char **argv)
{
	const char *mnt;
	int rounds = 30;
	int fill_mb = 300;
	char big_path[256], keep_path[256];
	char *buf;
	int r, i, fd, init_tainted, cur_tainted;

	if (argc < 2) {
		fprintf(stderr,
			"Usage: %s <btrfs_mount_dir> [rounds] [fill_mb] [keep_4k] [trim_start_mb]\n",
			argv[0]);
		return 1;
	}
	mnt = argv[1];
	if (argc >= 3)
		rounds = atoi(argv[2]);
	if (argc >= 4)
		fill_mb = atoi(argv[3]);
	if (argc >= 5)
		g_keep_4k = atoi(argv[4]);
	if (argc >= 6)
		g_trim_start = (uint64_t)strtoull(argv[5], NULL, 0) * 1024ULL * 1024ULL;

	init_tainted = read_tainted();
	g_mnt_fd = open(mnt, O_RDONLY | O_DIRECTORY);
	if (g_mnt_fd < 0) {
		perror("open mount dir");
		return 1;
	}

	buf = malloc(1024 * 1024);
	if (!buf) {
		perror("malloc");
		return 1;
	}
	memset(buf, 0x42, 1024 * 1024);

	snprintf(big_path, sizeof(big_path), "%s/big", mnt);
	snprintf(keep_path, sizeof(keep_path), "%s/keep", mnt);

	for (r = 0; r < rounds; r++) {
		static const int delays[] = {
			-500, -1000, -1500, -2000, -2500,
			-3000, -3500, -4000, -5000, -6000,
			0, 500, 1000, 1500, 2000
		};
		pthread_t t_trim, t_bal;

		if (g_keep_4k) {
			fd = open(keep_path, O_CREAT | O_WRONLY | O_TRUNC, 0644);
			if (fd >= 0) {
				if (write(fd, buf, 4096) < 0)
					perror("write keep");
				fsync(fd);
				close(fd);
			}
		} else {
			unlink(keep_path);
		}

		fd = open(big_path, O_CREAT | O_WRONLY | O_TRUNC, 0644);
		if (fd < 0) {
			perror("open big");
			break;
		}
		for (i = 0; i < fill_mb; i++) {
			if (write(fd, buf, 1024 * 1024) < 0)
				break;
		}
		fsync(fd);
		close(fd);

		unlink(big_path);
		syncfs(g_mnt_fd);

		g_delay_us = delays[r % (int)(sizeof(delays) / sizeof(delays[0]))];
		pthread_barrier_init(&g_barrier, NULL, 2);
		pthread_create(&t_trim, NULL, trim_worker, NULL);
		pthread_create(&t_bal, NULL, bal_worker, NULL);
		pthread_join(t_trim, NULL);
		pthread_join(t_bal, NULL);
		pthread_barrier_destroy(&g_barrier);

		cur_tainted = read_tainted();
		printf("round=%d delay_us=%d trim_ret=%d(%d) trim_ms=%ld bal_ret=%d(%d) bal_ms=%ld tainted=%d\n",
		       r, g_delay_us, g_trim_ret, g_trim_err, g_trim_ms,
		       g_bal_ret, g_bal_err, g_bal_ms, cur_tainted);
		fflush(stdout);

		if (cur_tainted != init_tainted) {
			printf("HIT on round %d! tainted=%d\n", r, cur_tainted);
			break;
		}
	}

	free(buf);
	close(g_mnt_fd);
	return 0;
}
---

Decoded Dmesg (unmodified mainline 7.4.0-rc6-g07aa4b02beee, Not tainted)
-----------------------------------------------------------------------
[ 1024.221046] BTRFS info (device loop0): balance: start -dusage=0..1
[ 1024.221797] BTRFS info (device loop0): relocating block group 7420772352 flags data
[ 1024.245758] BTRFS info (device loop0): relocating block group 7303331840 flags data
[ 1024.248467] ------------[ cut here ]------------
[ 1024.248474] WARNING: fs/btrfs/relocation.c:5426 at btrfs_relocate_block_group+0x307b/0x4ce0, CPU#0: repro_btrfs_rel/1548
[ 1024.256587] Modules linked in:
[ 1024.257764] CPU: 0 UID: 0 PID: 1548 Comm: repro_btrfs_rel Not tainted 7.4.0-rc6-g07aa4b02beee #12 PREEMPT(full)
[ 1024.260779] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[ 1024.263114] RIP: 0010:btrfs_relocate_block_group (fs/btrfs/relocation.c:5426 fs/btrfs/relocation.c:5557)
[ 1024.289613] Call Trace:
[ 1024.290469]  <TASK>
[ 1024.313821]  btrfs_relocate_chunk (fs/btrfs/volumes.c:3771)
[ 1024.315748]  btrfs_balance (fs/btrfs/volumes.c:4710 fs/btrfs/volumes.c:5097)
[ 1024.327941]  btrfs_ioctl (fs/btrfs/ioctl.c:3512 fs/btrfs/ioctl.c:5640)
[ 1024.354840]  __x64_sys_ioctl (fs/ioctl.c:52 fs/ioctl.c:598 fs/ioctl.c:584 fs/ioctl.c:584)
[ 1024.356493]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[ 1024.358033]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[ 1024.388775] ---[ end trace 0000000000000000 ]---
[ 1024.390813] BTRFS info (device loop0): relocating block group 7185891328 flags data
[ 1024.393379] BTRFS info (device loop0): relocating block group 7068450816 flags data
[ 1024.396052] BTRFS info (device loop0): relocating block group 6951010304 flags data
[ 1024.398860] BTRFS info (device loop0): balance: ended with status: 0

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
