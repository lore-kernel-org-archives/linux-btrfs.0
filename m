Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065323;
	b=FvDx8XSyTtsXLcoJThOi6w61VcFRoR2wFmEVy8dlhakz5lBbNjxuf+zQHLdNrkGC1oMa
	 ia+TXoYOk5xvE+le7z/ng6m2Ouse//pJRsybjSZFdwPtfxfLpxvz8Suwe6bTdLYUPdlm+
	 Re5RapPqcLlWkitB+sr1qTKXPUoJtbpSEKD76d2M/rwZuHCZi8su8h+bBMnwi/WQu5CuL
	 t3ybCiTTfJ6hbKR+KylLEAClElTcU6SCLkZq5wcqtpb8oCqp/TicsEwuatYiPCVkWyycK
	 LgRyfBtGG4VJvteMMXzzs/tPYro/HDfWe6M2iZs6Gc4RVSdpeFz3KNZfc7pmO8zzXkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065323;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PSXNeoduLp7z/tie0AJ+1wxgFLl+3mrcTfNyb1bW8AE=;
	b=xn3vfFT9yceSG9LGmWENbM6Oakkhq2wHG0VpSdmCiC6e6qxQI2yshJPcqgwF7XYqqZt7
	 wzX/6GF4HLoAl/Ik4rvOE+1XW/Sv2TfQGY3zwG+WuXfw01bNr41iuTxQWc6Kg1LswQA1j
	 gAAC7WkhSQSfAl5xyXG+IBdCWvc66385M+q5utwvXT4P4mtapQrj2ARkYWj8tOXLWE7H8
	 BWxro6l3HBTDemSvXY4jWSc8qpYvLwLNtrUppbUG9ZTon28xd8u9m1gAdEQnb/+XcHjuz
	 rjv6MsHn1xzRoTGeBm5Uc0eJH2jb/3D6LRMQOICEKWP/1a9lwajcs6YvfMSro9BtmoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="DlRuw+/h";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EE6606A686;
	Sat, 12 Dec 2026 08:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27EE6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DlRuw+/h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=PS
	XNeoduLp7z/tie0AJ+1wxgFLl+3mrcTfNyb1bW8AE=; b=DlRuw+/hwg+qnc5Y3m
	d8wfoZy8/DgsSCXBiDbnnL52oQvQLPwl+p8LcT6/c28F5kTrX6FZAgE5x1COruQa
	F3Aj483GtgeDZ6XLEtiMCVkdtz+QQQ+IeFsK3/AhdCYvhXs3nMHfNVKue9BmusMU
	mlGrTs+v+avFN6AwIaOhJVMzg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3F_xGCh1rgA9NNQ--.24548S2;
	Sat, 12 Dec 2026 16:48:07 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] btrfs: zoned: fix partial truncation in btrfs_finish_ordered_zoned()
Date: Sat, 12 Dec 2026 16:48:04 +0800
Message-ID: <20261212084806.58876-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3F_xGCh1rgA9NNQ--.24548S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKF1kKrW3GF4DGr4rArW8JFb_yoWxJF48pF
	Z0kF93Jr48JFyDCrW7Aay0qr1Sqrs7Xay7Ar1vg3sFvw45Jr4FvrWIya4Y9FWUGrZ2kF1U
	urWDWrW3ur4DAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jAuciUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Qe1BmsdCkdSywAA37

On Fri, Dec 04, 2026 at 02:20:49PM +0000, Johannes Thumshirn wrote:
> This is quite a tricky part. As you already used an LLM to do this, can
> you write a reproducer to test your fix?

Thank you for pushing for a reproducer -- running it in QEMU
(KASAN + LOCKDEP + BTRFS_DEBUG + BTRFS_ASSERT) on a zoned null_blk
device turned out to be essential:

1. It reproduced the v1 bug within < 0.1s on unpatched v7.4-rc2
   (97d73c825122): WARN_ON_ONCE(!block_group) in
   btrfs_zone_finish_endio(), WARN_ON(end < start) at
   fs/btrfs/extent_map.c:820 (via existing non-contiguous zoned splits),
   and repeated "Unable to find block group for 3" / "for 4" errors from
   reading past the end of ordered->csum_list.
2. It empirically confirmed that v1 (stopping at list_is_last() without
   splitting the written prefix) hangs by leaving
   ordered->disk_num_bytes oversized, as noted in v1 review.
3. After switching to splitting the written prefix with
   btrfs_zoned_split_ordered(), the reproducer caught a second bug in
   btrfs_split_ordered_extent() (patch 1/2): when
   ordered->truncated_len >= len, BTRFS_ORDERED_TRUNCATED was left set
   on the non-truncated head, triggering WARN_ON(end < start) in
   btrfs_drop_extent_map_range() (when == len) and leaving
   new->truncated_len == (u64)-1 (when > len).

Reproducer
==========

Kernel cmdline (32 x 32 MiB sequential zones on null_blk):
  null_blk.nr_devices=1 null_blk.zoned=1 null_blk.zone_size=32 \
  null_blk.zone_nr_conv=0 null_blk.gb=1 null_blk.memory_backed=1 \
  null_blk.bs=4096

Setup (-o commit=1 only shortens the default 30s commit interval so
active zones finish quickly; default mount also reproduces on unpatched
and passes on v2; v3 code is identical to v2):
  mkfs.btrfs -f -O zoned -m single -d single /dev/nullb0
  mount -o commit=1 /dev/nullb0 /mnt
  gcc -O2 -Wall -Wextra -pthread -o repro repro.c
  ./repro /mnt/testfile
  umount /mnt
  btrfs check --check-data-csum /dev/nullb0

repro.c:

  #define _GNU_SOURCE
  #include <fcntl.h>
  #include <pthread.h>
  #include <setjmp.h>
  #include <signal.h>
  #include <stdatomic.h>
  #include <stdio.h>
  #include <string.h>
  #include <sys/mman.h>
  #include <unistd.h>

  static int g_fd;
  static volatile char *g_map;
  static atomic_int g_stop;
  static __thread sigjmp_buf g_jmp;

  static void sigbus_handler(int sig)
  {
          (void)sig;
          siglongjmp(g_jmp, 1);
  }

  static void *mmap_writer(void *arg)
  {
          volatile unsigned char v = 1;

          (void)arg;
          while (!atomic_load(&g_stop)) {
                  if (sigsetjmp(g_jmp, 1) == 0) {
                          for (int i = 0; i < 16; i++)
                                  g_map[i * 4096] = v;
                          v++;
                  }
          }
          return NULL;
  }

  static void *flusher(void *arg)
  {
          (void)arg;
          while (!atomic_load(&g_stop))
                  sync_file_range(g_fd, 0, 65536, SYNC_FILE_RANGE_WRITE);
          return NULL;
  }

  static void *truncator(void *arg)
  {
          char buf[65536];

          (void)arg;
          memset(buf, 0x5a, sizeof(buf));
          while (!atomic_load(&g_stop)) {
                  if (pwrite(g_fd, buf, sizeof(buf), 0) < 0)
                          continue;
                  if (ftruncate(g_fd, 4096) < 0)
                          continue;
          }
          return NULL;
  }

  int main(int argc, char **argv)
  {
          const char *path = argc > 1 ? argv[1] : "/mnt/testfile";
          struct sigaction sa = { .sa_handler = sigbus_handler };
          pthread_t t1, t2, t3, t4;

          sigaction(SIGBUS, &sa, NULL);
          g_fd = open(path, O_CREAT | O_RDWR | O_TRUNC, 0644);
          if (g_fd < 0 || ftruncate(g_fd, 65536) < 0) {
                  perror("open/ftruncate");
                  return 1;
          }
          g_map = mmap(NULL, 65536, PROT_READ | PROT_WRITE, MAP_SHARED,
                       g_fd, 0);
          if (g_map == MAP_FAILED) {
                  perror("mmap");
                  return 1;
          }
          pthread_create(&t1, NULL, truncator, NULL);
          pthread_create(&t2, NULL, mmap_writer, NULL);
          pthread_create(&t3, NULL, flusher, NULL);
          pthread_create(&t4, NULL, flusher, NULL);
          sleep(8); /* adjust duration as needed */
          atomic_store(&g_stop, 1);
          pthread_join(t1, NULL);
          pthread_join(t2, NULL);
          pthread_join(t3, NULL);
          pthread_join(t4, NULL);
          munmap((void *)g_map, 65536);
          close(g_fd);
          printf("repro: done\n");
          return 0;
  }

Verification Results (QEMU x86_64, KASAN + LOCKDEP + BTRFS_DEBUG)
=================================================================
- Unpatched 97d73c825122:
    Fails in < 0.1s with WARN at extent_map.c:820, WARN at
    btrfs_zone_finish_endio(), and repeated
    "BTRFS error (device nullb0): Unable to find block group for 3/4".
- v1 patch (list_is_last only):
    Hangs until timeout.
- Patch 2/2 alone (without patch 1/2):
    No block-group errors or hangs, btrfs check passes, but hits
    WARN_ON(end < start) at fs/btrfs/extent_map.c:820.
- Patch 1/2 + 2/2 (v3; code identical to v2, results recorded on v2):
    0 warnings, 0 KASAN/LOCKDEP/BTRFS errors, clean ro remount readback,
    and btrfs check --check-data-csum reports 0 errors across:
      * default mount (45s run across default 30s commit) and -o commit=1
      * -o commit=1,nodatasum
      * multi-file concurrent writer + 8K sliced sync_file_range +
        aligned and unaligned ftruncate sizes {0, 100, 4097, 12345,
        28672, 4096} (covering out-of-order zone appends and all split
        truncation branches)
      * qgroups enabled (btrfs quota enable + quota check [7/7] clean)
- Note on compress=zstd:
    Under -o commit=1,compress=zstd, the multi-file stress variant hit
    "root 5 inode 257 errors 400, nbytes wrong" identically on both
    unpatched 97d73c825122 and the patched kernel (a separate
    pre-existing issue).

Changes in v3:
- Reword the unclear sentence in patch 1/2 commit message per Johannes
  Thumshirn. No code changes.
- Posted the requested fstests test case separately ("btrfs: test
  partial truncation of zoned ordered extents").

v2: https://lore.kernel.org/r/20261205071730.77541-1-zihengw03@163.com
v1: https://lore.kernel.org/r/20261204031023.1758536-1-zihengw03@163.com

Ziheng Wei (2):
  btrfs: clear BTRFS_ORDERED_TRUNCATED on non-truncated split head
  btrfs: zoned: split partially truncated ordered extents at endio

 fs/btrfs/ordered-data.c |  3 ++-
 fs/btrfs/zoned.c        | 50 ++++++++++++++++++++++++++++++++++---------------
 2 files changed, 37 insertions(+), 16 deletions(-)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

