Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700584;
	b=N6B6IHXZ3rikaWMR6Eer/NT7okIc02yo1LCZlakKebP5VFKmzxSy3osZoKBvxMt0Q03B
	 ao2p5TKcrm36+cDzVe3oYu6xRLvFDoEL+iBczMCafbawapxMK2yuL4igh28a2CHzYuPzw
	 MvhprNxEq+jb0lc76L4UZWVXHm9hQhdii1a6/wckCZ153i2n4Q6Co2Cyz3G3nMucZEkiV
	 pcV0nIO5XzDgnc5SMbSrc39f16U8WtVfBB8MeJnGkR6m7gejBVEhe3+sJ3GajN0mvr2sQ
	 uNkOSjt7BP8nHrow8x3ghVASmslpB/ib6hY/MBN7qPFE6jD9LO7lJENv599s64s/DnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700584;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=p3q4jjxae3E1CBHV6pj/Xtl1Uvc876Lv91kvNHz8B9g=;
	b=Enh9YFLZsRbHDLKsT6p4G/1p96cfgxEKt7gC7aoWGVM1zeDHj3agvJEZJni0qK3JLDkD
	 96Zm2+PtMKcpqtoGj7JFnb3WGrkjH8Ai64WE27ADqpVyNdWkQtPmD0GqmSKnAzNqzHt0L
	 9nqJ9Xcg67Ft0BtbemizYH91VGass1obL9LQMhV+k8SSub9WRRc+cHBtUySejQ4eAnL34
	 DffS/UEuumgjpCAaRbE74vEeN5mDKKa6onR3miIuv3wAPjoip0NEdNV1rVQ327joDqbeE
	 //NPBJaed1mxR3coFU9MfodCtpKtmKoseJsyfPUQwfL5/T8IM2b9hDZx/xZAbUdYlpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iLzei5sC;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1476606A31D;
	Tue,  8 Dec 2026 03:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1476606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iLzei5sC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=p3
	q4jjxae3E1CBHV6pj/Xtl1Uvc876Lv91kvNHz8B9g=; b=iLzei5sCl6NhsDZsua
	ymn6IdKQsA3PoA4XS8RxJ5u2fX0gWXgHPggnQT7nvPQ+kBLEu2k4q6D8UJDBpRTz
	KtvYWr2t+DEpavjPxYCUaz/W4oQju7WwuNcKpZFMkmZDz71g4hjR6HHqXljV0uC3
	WKW46oJ1+sFgdCEMEj3mDlnpk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3r2GJeRdrz_iKMw--.65274S2;
	Tue, 08 Dec 2026 11:29:14 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: test partial truncation of zoned ordered extents
Date: Tue,  8 Dec 2026 11:29:12 +0800
Message-ID: <20261208032912.50222-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:_____wD3r2GJeRdrz_iKMw--.65274S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Xw1kCrWDCry3tr18urWxZwb_yoWfKry7pa
	13CF15GrW8Ja17ArZ7CF47XF15Wrs29F47Cr97u3W7Z3y3XF9IyayIgFWYqrZrJrWkXw45
	urWDCFWjgFnFyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j_vtZUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QohcWsXeYp34gAA3t

Add a regression test using zloop that races mmap writes,
sync_file_range() writeback, and pwrite()/ftruncate() on a zoned btrfs
filesystem.  This exercises partial truncation of in-flight ordered
extents in btrfs_finish_ordered_zoned() and
btrfs_split_ordered_extent().

This exercises bugs fixed by the following kernel patches:

  btrfs: clear BTRFS_ORDERED_TRUNCATED on non-truncated split head
  btrfs: zoned: split partially truncated ordered extents at endio

Tested in QEMU on both non-zoned and zoned SCRATCH_DEV: fails on
unpatched v7.4-rc2 (97d73c825122) with warnings in
btrfs_drop_extent_map_range() / btrfs_zone_finish_endio() and "Unable
to find block group" errors, and passes with both fixes applied.

Suggested-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 .gitignore              |   1 +
 src/Makefile            |   2 +-
 src/t_mmap_trunc_race.c | 205 ++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/365         |  68 +++++++++++++
 tests/btrfs/365.out     |   2 +
 5 files changed, 277 insertions(+), 1 deletion(-)
 create mode 100644 src/t_mmap_trunc_race.c
 create mode 100755 tests/btrfs/365
 create mode 100644 tests/btrfs/365.out

diff --git a/.gitignore b/.gitignore
index cdcfa06e1119..e9c8a5153909 100644
--- a/.gitignore
+++ b/.gitignore
@@ -161,6 +161,7 @@ tags
 /src/t_mmap_dio
 /src/t_mmap_fallocate
 /src/t_mmap_stale_pmd
+/src/t_mmap_trunc_race
 /src/t_mmap_write_ro
 /src/t_mmap_writev
 /src/t_mmap_writev_overlap
diff --git a/src/Makefile b/src/Makefile
index a1fc38d88b8a..61b849a1bd0f 100644
--- a/src/Makefile
+++ b/src/Makefile
@@ -38,7 +38,7 @@ LINUX_TARGETS = dirstress fill fill2 getpagesize holes lstat64 \
 	detached_mounts_propagation ext4_resize t_readdir_3 splice2pipe \
 	uuid_ioctl t_snapshot_deleted_subvolume fiemap-fault min_dio_alignment \
 	rw_hint btrfs_ioctl refluxfs xfs-exchange-to-eof \
-	xfs-exchange-to-dirty-eof xfs-swapext-reflink
+	xfs-exchange-to-dirty-eof xfs-swapext-reflink t_mmap_trunc_race
 
 EXTRA_EXECS = dmerror fill2attr fill2fs fill2fs_check scaleread.sh \
 	      btrfs_crc32c_forged_name.py popdir.pl popattr.py \
diff --git a/src/t_mmap_trunc_race.c b/src/t_mmap_trunc_race.c
new file mode 100644
index 000000000000..ae5946ee3dae
--- /dev/null
+++ b/src/t_mmap_trunc_race.c
@@ -0,0 +1,205 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Race mmap writes, sync_file_range() writeback, and pwrite()/ftruncate()
+ * to exercise partial truncation of in-flight ordered extents.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <pthread.h>
+#include <setjmp.h>
+#include <signal.h>
+#include <stdatomic.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
+static int g_fd;
+static size_t g_page_size;
+static size_t g_file_size;
+static volatile char *g_map;
+static atomic_int g_stop;
+static atomic_int g_err;
+static __thread sigjmp_buf g_jmp;
+
+static void record_err(const char *op, int err)
+{
+	int expected = 0;
+
+	if (atomic_compare_exchange_strong(&g_err, &expected, err))
+		fprintf(stderr, "%s: %s\n", op, strerror(err));
+	atomic_store_explicit(&g_stop, 1, memory_order_relaxed);
+}
+
+static void sigbus_handler(int sig)
+{
+	(void)sig;
+	siglongjmp(g_jmp, 1);
+}
+
+static void *mmap_writer(void *arg)
+{
+	volatile unsigned char v = 1;
+
+	(void)arg;
+	while (!atomic_load_explicit(&g_stop, memory_order_relaxed)) {
+		if (sigsetjmp(g_jmp, 1) == 0) {
+			for (size_t off = 0; off < g_file_size; off += g_page_size)
+				g_map[off] = (char)v;
+			v++;
+		}
+	}
+	return NULL;
+}
+
+static void *flusher(void *arg)
+{
+	(void)arg;
+	while (!atomic_load_explicit(&g_stop, memory_order_relaxed)) {
+		if (sync_file_range(g_fd, 0, g_file_size,
+				    SYNC_FILE_RANGE_WRITE) < 0 &&
+		    errno != EINTR) {
+			record_err("sync_file_range", errno);
+			break;
+		}
+	}
+	return NULL;
+}
+
+static void *truncator(void *arg)
+{
+	const off_t trunc_sizes[] = {
+		(off_t)g_page_size,
+		(off_t)(g_page_size + 100),
+		(off_t)(3 * g_page_size),
+		0,
+	};
+	unsigned int idx = 0;
+	char *buf;
+
+	(void)arg;
+	buf = malloc(g_file_size);
+	if (!buf) {
+		record_err("malloc", ENOMEM);
+		return NULL;
+	}
+	memset(buf, 0x5a, g_file_size);
+
+	while (!atomic_load_explicit(&g_stop, memory_order_relaxed)) {
+		ssize_t n;
+
+		n = pwrite(g_fd, buf, g_file_size, 0);
+		if (n < 0) {
+			if (errno == EINTR)
+				continue;
+			record_err("pwrite", errno);
+			break;
+		}
+		if (ftruncate(g_fd, trunc_sizes[idx & 3]) < 0) {
+			if (errno == EINTR)
+				continue;
+			record_err("ftruncate", errno);
+			break;
+		}
+		idx++;
+	}
+
+	free(buf);
+	return NULL;
+}
+
+int main(int argc, char **argv)
+{
+	void *(*const workers[4])(void *) = {
+		truncator, mmap_writer, flusher, flusher,
+	};
+	struct sigaction sa = { .sa_handler = sigbus_handler };
+	unsigned int duration = 5;
+	pthread_t t[4];
+	int created = 0;
+	int ret = 0;
+	long ps;
+
+	if (argc < 2 || argc > 3) {
+		fprintf(stderr, "Usage: %s <file> [duration_sec]\n", argv[0]);
+		return 1;
+	}
+	if (argc == 3) {
+		unsigned long val;
+		char *end = NULL;
+
+		if (argv[2][0] == '-' || argv[2][0] == '\0') {
+			fprintf(stderr, "Invalid duration: %s\n", argv[2]);
+			return 1;
+		}
+		errno = 0;
+		val = strtoul(argv[2], &end, 10);
+		if (errno || !end || *end != '\0' || val == 0 || val > UINT_MAX) {
+			fprintf(stderr, "Invalid duration: %s\n", argv[2]);
+			return 1;
+		}
+		duration = (unsigned int)val;
+	}
+
+	ps = sysconf(_SC_PAGESIZE);
+	if (ps <= 0) {
+		perror("sysconf(_SC_PAGESIZE)");
+		return 1;
+	}
+	g_page_size = (size_t)ps;
+	g_file_size = 16 * g_page_size;
+
+	sigemptyset(&sa.sa_mask);
+	if (sigaction(SIGBUS, &sa, NULL) < 0) {
+		perror("sigaction");
+		return 1;
+	}
+
+	g_fd = open(argv[1], O_CREAT | O_RDWR | O_TRUNC, 0644);
+	if (g_fd < 0 || ftruncate(g_fd, (off_t)g_file_size) < 0) {
+		perror("open/ftruncate");
+		if (g_fd >= 0)
+			close(g_fd);
+		return 1;
+	}
+
+	g_map = mmap(NULL, g_file_size, PROT_READ | PROT_WRITE, MAP_SHARED,
+		     g_fd, 0);
+	if (g_map == MAP_FAILED) {
+		perror("mmap");
+		close(g_fd);
+		return 1;
+	}
+
+	for (int i = 0; i < 4; i++) {
+		int err = pthread_create(&t[i], NULL, workers[i], NULL);
+
+		if (err) {
+			fprintf(stderr, "pthread_create[%d]: %s\n", i,
+				strerror(err));
+			atomic_store_explicit(&g_stop, 1, memory_order_relaxed);
+			ret = 1;
+			break;
+		}
+		created++;
+	}
+
+	if (!ret) {
+		for (unsigned int s = 0; s < duration; s++) {
+			if (atomic_load_explicit(&g_stop, memory_order_relaxed))
+				break;
+			sleep(1);
+		}
+		atomic_store_explicit(&g_stop, 1, memory_order_relaxed);
+	}
+
+	for (int i = 0; i < created; i++)
+		pthread_join(t[i], NULL);
+
+	munmap((void *)g_map, g_file_size);
+	close(g_fd);
+	return (ret || atomic_load_explicit(&g_err, memory_order_relaxed)) ? 1 : 0;
+}
diff --git a/tests/btrfs/365 b/tests/btrfs/365
new file mode 100755
index 000000000000..5e26f3177c81
--- /dev/null
+++ b/tests/btrfs/365
@@ -0,0 +1,68 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ziheng Wei.  All Rights Reserved.
+#
+# FS QA Test 365
+#
+# Test racing mmap writes, sync_file_range() writeback, and ftruncate() on a
+# zoned btrfs filesystem backed by zloop.  This exercises partial truncation of
+# in-flight ordered extents in btrfs_finish_ordered_zoned() and
+# btrfs_split_ordered_extent().
+#
+. ./common/preamble
+_begin_fstest auto quick zone
+
+. ./common/zoned
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: clear BTRFS_ORDERED_TRUNCATED on non-truncated split head"
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: zoned: split partially truncated ordered extents at endio"
+
+_cleanup()
+{
+	cd /
+	[ -n "$mnt" ] && _unmount $mnt 2>/dev/null
+	[ -n "$zloop" ] && _destroy_zloop $zloop
+	rm -r -f $tmp.*
+}
+
+_require_scratch_size $((16 * 1024 * 1024)) # kB
+_require_block_device $SCRATCH_DEV
+_require_zloop
+_require_btrfs_mkfs_feature "zoned"
+_require_fs_sysfs_feature_attr "zoned"
+_require_btrfs_command check --check-data-csum
+_require_check_dmesg
+_require_test_program "t_mmap_trunc_race"
+
+_scratch_mkfs >> $seqres.full 2>&1 || _fail "mkfs failed"
+_scratch_mount
+
+mnt="$SCRATCH_MNT/mnt"
+zloopdir="$SCRATCH_MNT/zloop"
+
+mkdir -p $mnt
+zloop=$(_create_zloop $zloopdir 256 0) || _fail "cannot create zloop device"
+[ -b "$zloop" ] || _fail "cannot create zloop device"
+
+$MKFS_BTRFS_PROG -f -O zoned -m single -d single $zloop >> $seqres.full 2>&1 || \
+	_notrun "cannot mkfs zoned filesystem"
+_mount -o commit=1 $zloop $mnt || _fail "cannot mount zoned filesystem"
+
+runtime=$((5 * TIME_FACTOR))
+$here/src/t_mmap_trunc_race "$mnt/testfile" $runtime >> $seqres.full 2>&1 || \
+	_fail "t_mmap_trunc_race failed"
+
+_unmount $mnt || _fail "cannot unmount zoned filesystem"
+mnt=""
+
+$BTRFS_UTIL_PROG check --check-data-csum $zloop >> $seqres.full 2>&1 || \
+	_fail "btrfs check --check-data-csum failed"
+
+if _check_dmesg_for "Unable to find block group"; then
+	_fail "unexpected BTRFS block group error in dmesg"
+fi
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/365.out b/tests/btrfs/365.out
new file mode 100644
index 000000000000..70cc2c64d767
--- /dev/null
+++ b/tests/btrfs/365.out
@@ -0,0 +1,2 @@
+QA output created by 365
+Silence is golden

base-commit: 71641219a506ac62bfa231592394265ca812670e
-- 
2.54.0 (Apple Git-157)

