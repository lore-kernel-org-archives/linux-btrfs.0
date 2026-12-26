Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267449;
	b=G/Py6nXhenGslDiEwVcsEIINxMMzKdK1wZxUrQ48AkAZUpjAGvGiiZNcLiPuUVG+2Q3S
	 YgAwHmSoNK9WMTuh21DZH/QO5Fjfd8rdwkdMuuUC9ujNTTcuw0OA1EQBiCw4lVdjYObCx
	 P9w7x8GYCuhSsz5m767GlFdh2dp7NvHLxJcoW2yW35e25U4B3mm+jh8wNmuhVDHf75p+g
	 hIz7pWLzuYTnENbdeXFWrwSiSrfoQteZJaFvuCyDt1uluRYPkE4WkPnyPZJQh7TLvC+Ib
	 M+48Ch6oR6ruj8xKYEYQ4vRAsISa8SH/9V9o5azIlP04EGn+AjTZcIEL2JUf9dOo4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WHMPo1Qb4VcKSqafdvcy73xJIdLlRi+RRZCLmSdnyws=;
	b=b2kwd+dpp9bdtRzMhYfLCHKyR/0DuPAzT4MlEDM/4DeaYeKSphWDJc4u+D3kXsOUmsLv
	 +NSQSgs91l5qKmQZj/+G2YVdI1gNDS94ctk/qyiOO77/XUyXlp5KStAbuKXJslwMiqfj9
	 KgIUqIGW6mpI6zypan9yF2jcD9PQpajpRFhoF4SINY1mZEV1mhg3wDXWwqtEc60blfOkU
	 d+ewCASQ+AB+jEdtyKqgrkSCmMmPUHbgf94+N8J7r38D+K91VJBMQtMXG7zgb9DovbSW0
	 IM+Dara2PlYaFcjXQ+x4NzoYZpwstBguqAaMoc+Xc//0AIK6VHwM2I99cQZ7Es5jSpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvTjnmLA;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366E0606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 06:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 366E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvTjnmLA
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f5333128f7so7305595ad.1
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 22:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267448; x=1798872248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WHMPo1Qb4VcKSqafdvcy73xJIdLlRi+RRZCLmSdnyws=;
        b=rvTjnmLAHiRHT22ckPBs6IhbzF14LNT0yXMk7ILqBAC8SddvItgkIJOMvIqKVk0C79
         GgsCxVoQEyUyPD6WbR6meylWeYB1Mx0YYliAhh5/G7DZU3/WVtsIVS0iZCKLeJLWzZrX
         qAP2FqbCgihqkmcTke7LKQ2WzYo9xXBXu9qFfwMPgO2twsc72qJoitTDVeshP27AznQa
         yVuCdzEPJTf/2Z/LIfQJMlduT1w6msXD8QHjzGs137+824YFlGDUbRwUkjr9hCwQ5qby
         InjzjonIj06ah6k2oxcycYwPmBAQQBnTSQ/0Gz8RJq0c2BZNLj796+XTSPHaxOps2Zyl
         XYqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267448; x=1798872248;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WHMPo1Qb4VcKSqafdvcy73xJIdLlRi+RRZCLmSdnyws=;
        b=Rp6c+azyzf0uSDrwcuxRQfnA/TCk5f/R8zMNEzQTOMd0NYTZXrUb61AFScotdcIxDa
         BKLvIjAUhRHEJcJdjIeyygZV6e5NmF2hHSdQTtgr0M5EE/c6olbfWz6GDXbbUiow73ms
         YUEGMrgxcU3LAGYyCua1hysTFZwhc7mXELa10mbqtoEumaDE76TeIevHA7i9e+FVxSMQ
         YXNMeLT6C+RdC2qBCkdfR9Vitw3v/vW/cpHo5mFFwyGkznkODJ1tiK8z9khb4SNMVtyX
         JshnXksU2CR/9Vo0ZENLp+evFYZC5pMLLnX1L2RoaVATvxmopvSv7HhsN2nFPMAEwPzb
         dchg==
X-Gm-Message-State: AB4q+uG5MNZZrKLlJjMPybQCKma6ypOvZzMuy04rlO/CCkdEZcn7z547
	u4ucLkH8sKXqwrr44n6aibNGmHeb3yPAmQu60ac/FYuY9jBb3Ybi527j
X-Gm-Gg: AZFdTZfYEeP4IPfVp9dT/NmZC4PYHVUTd1kzKxW/MFx6Mo7yEAZoVEHsvg0meT8jdC4
	tHQiw7p8FXqlAmZfzRoOS3Nkz22cX9yQnoshXb+g6v5EPULa/LAjTRy3Ls5ADt3QfBAke/rCrGr
	7ZXhm4ISu0sbIoX0bXWWtj01FT+XtB1ae2AJJADECHvzzx6so02lu9i0j5FTqZv9N+g+iDN25pR
	m2t8DDy+Xu31tmtiN8a3dcSLFuTB7qUJ7xawvP0thDpEFN+j1xiqdqABNsXnkfOe5dJVaODRdZF
	hmrdw4adLImhYpd6ye2EzCgl2Z43XpLwQkQhevtgAv/OhLP132Esq/3dgWb9JYQJh4yPLePkjZ4
	KFN8cCuGTokmAQZNhTc1BFA6nPXX8wsOPt4/7K8cKN82FI2Z/VE6TWSzPld+dLro7Xyh2YEfJ/G
	3GVZRGroirI8GsNGTW2yjnoc/cYkoB8xzpKOtxUidNbEF4JFUhTFn3fgupRR5X7QQ/MJdO/a4G/
	tz/9wtRbKLw4126mBk1lj5ydavccOgan7Uuj7JetbvOMeh1BdmYgR1W0jddA70+Jh8TrsmZzM8O
	g1SNdE3CrlGBfXWIAnYZ379ThqqeI157G7EiLWBTV3ECXPttZWaABMRfzXIWBQLqHreSUlHzkY2
	8NN6yXxWCu7ztRjx3r8ZAhh+dYkIAhL/ubpp1db9Kw8KKoFz3I+/YkDb0VOFvxSLQYbHTLUTLkf
	LOjfRC3M7X225/Ou1RBUoDaxf3ruGi
X-Received: by 2002:a17:902:cec3:b0:2f5:3a4b:e059 with SMTP id d9443c01a7336-2f7722e8adamr124862395ad.19.1798267448032;
        Fri, 25 Dec 2026 22:44:08 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm110617815ad.8.2026.12.25.22.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:44:07 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] btrfs: BUG_ON(ret == -EEXIST) in btrfs_balance() after failed insert_balance_item() transaction commit
Date: Sat, 26 Dec 2026 14:44:02 +0800
Message-Id: <20261226064402.564867-1-cucdylandeng@gmail.com>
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
kernel BUG in btrfs_balance() (fs/btrfs/volumes.c:5080) triggered when
insert_balance_item() fails to commit the transaction without aborting
it, leaving a stale BTRFS_BALANCE_OBJECTID item in tree_root. We
verified this on unmodified mainline Linux 7.4.0-rc6-g07aa4b02beee
(failslab fail-nth=32 on a clean mkfs.btrfs image, Not tainted; also
observed on linux-next-20261211).

Root Cause
----------
1. btrfs_balance() (fs/btrfs/volumes.c:5075) calls
   insert_balance_item(fs_info, bctl) (fs/btrfs/volumes.c:3965-4016),
   which inserts (BTRFS_BALANCE_OBJECTID, BTRFS_TEMPORARY_ITEM_KEY, 0)
   into fs_info->tree_root and then calls btrfs_commit_transaction(trans)
   at line 4011.
2. Early in btrfs_commit_transaction() (fs/btrfs/transaction.c:2308),
   btrfs_start_dirty_block_groups(trans) is called. If
   btrfs_alloc_path() fails with -ENOMEM at
   fs/btrfs/block-group.c:3399-3403:

	path = btrfs_alloc_path();
	if (!path) {
		ret = -ENOMEM;
		goto out;
	}

   it returns -ENOMEM without calling btrfs_abort_transaction().
   btrfs_commit_transaction() then jumps to
   lockdep_trans_commit_start_release (fs/btrfs/transaction.c:2310,
   2691-2694) and calls btrfs_end_transaction(trans), returning -ENOMEM
   while leaving the filesystem read-write and leaving the newly
   inserted balance item in tree_root.
3. Back in btrfs_balance() (fs/btrfs/volumes.c:5076-5077), the -ENOMEM
   error causes an immediate "goto out;" without deleting the balance
   item or setting fs_info->balance_ctl.
4. On the next BTRFS_IOC_BALANCE_V2 ioctl (without
   BTRFS_BALANCE_RESUME), insert_balance_item() finds the leftover
   balance item and returns -EEXIST, hitting the unconditional
   BUG_ON(ret == -EEXIST) at fs/btrfs/volumes.c:5080:

	if (!(bctl->flags & BTRFS_BALANCE_RESUME)) {
		BUG_ON(ret == -EEXIST);

Suggested Fix Direction
-----------------------
1. Ensure a failed btrfs_commit_transaction() after inserting the
   balance item cannot leave a stale BTRFS_BALANCE_OBJECTID item on a
   live read-write filesystem (for example, delete the item or abort
   the transaction on failure in insert_balance_item(), and/or abort
   the transaction on -ENOMEM from btrfs_alloc_path() in
   btrfs_start_dirty_block_groups()).
2. Consider replacing BUG_ON(ret == -EEXIST) in btrfs_balance() with an
   error return (e.g., -EEXIST / -EINVAL with a warning) so a stale
   on-disk balance item cannot panic the kernel.

Reproducer (failslab fail-nth=32 on clean image)
------------------------------------------------
1. Create a clean image:
   truncate -s 128M btrfs_clean.img
   mkfs.btrfs -f btrfs_clean.img

2. Compile and run (with debugfs mounted at /sys/kernel/debug):
   gcc -O2 -Wall -static -o repro_case50 repro_btrfs_balance_eexist.c
   LOOP=$(losetup -f --show btrfs_clean.img)
   ./repro_case50 "$LOOP" /mnt/btrfs_case50 32

   The first BTRFS_IOC_BALANCE_V2 fails with -ENOMEM in
   btrfs_start_dirty_block_groups() -> btrfs_alloc_path() during
   insert_balance_item(), and the second BTRFS_IOC_BALANCE_V2 hits
   kernel BUG at fs/btrfs/volumes.c:5080!.

repro_btrfs_balance_eexist.c:
---
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/btrfs.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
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
		fprintf(stderr, "write %s=%s failed: %s\n",
			path, val, strerror(errno));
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

static int run_once(const char *dev, const char *mnt, int fail_nth)
{
	struct btrfs_ioctl_balance_args args;
	char buf[32], fpath[256];
	int mnt_fd, fd, ret1, ret2, err1, err2;

	if (mount(dev, mnt, "btrfs", 0, NULL) != 0) {
		fprintf(stderr, "mount failed: %s\n", strerror(errno));
		return -1;
	}

	snprintf(fpath, sizeof(fpath), "%s/dirty", mnt);
	fd = open(fpath, O_CREAT | O_RDWR | O_TRUNC, 0644);
	if (fd < 0) {
		perror("open dirty");
		umount(mnt);
		return -1;
	}
	if (fallocate(fd, 0, 0, 65536) != 0) {
		perror("fallocate dirty");
		close(fd);
		umount(mnt);
		return -1;
	}
	close(fd);

	mnt_fd = open(mnt, O_RDONLY | O_DIRECTORY);
	if (mnt_fd < 0) {
		perror("open mnt");
		umount(mnt);
		return -1;
	}

	memset(&args, 0, sizeof(args));
	args.flags = BTRFS_BALANCE_DATA;

	if (fail_nth > 0) {
		write_str("/proc/self/make-it-fail", "1");
		snprintf(buf, sizeof(buf), "%d", fail_nth);
		write_str("/proc/self/fail-nth", buf);
	}

	ret1 = ioctl(mnt_fd, BTRFS_IOC_BALANCE_V2, &args);
	err1 = errno;

	if (fail_nth > 0) {
		write_str("/proc/self/fail-nth", "0");
		write_str("/proc/self/make-it-fail", "0");
	}

	printf("fail-nth=%d: balance1 ret=%d errno=%d (%s)\n",
	       fail_nth, ret1, err1, ret1 ? strerror(err1) : "OK");
	fflush(stdout);

	if (ret1 < 0 && err1 == ENOMEM) {
		memset(&args, 0, sizeof(args));
		args.flags = BTRFS_BALANCE_DATA;
		ret2 = ioctl(mnt_fd, BTRFS_IOC_BALANCE_V2, &args);
		err2 = errno;
		printf("fail-nth=%d: balance2 ret=%d errno=%d (%s)\n",
		       fail_nth, ret2, err2, ret2 ? strerror(err2) : "OK");
		fflush(stdout);
	}

	close(mnt_fd);
	if (umount(mnt) != 0)
		fprintf(stderr, "umount failed: %s\n", strerror(errno));
	return ret1;
}

int main(int argc, char **argv)
{
	const char *dev = "/dev/loop0";
	const char *mnt = "/mnt/btrfs_case50";
	int fail_nth = 0;

	if (argc >= 2)
		dev = argv[1];
	if (argc >= 3)
		mnt = argv[2];
	if (argc >= 4)
		fail_nth = atoi(argv[3]);

	mkdir(mnt, 0755);
	if (fail_nth > 0)
		setup_failslab();
	run_once(dev, mnt, fail_nth);
	return 0;
}
---

Decoded Dmesg (unmodified mainline 7.4.0-rc6-g07aa4b02beee, Not tainted)
------------------------------------------------------------------------
[   13.616684] BTRFS: device fsid 8b67ad78-c126-4308-9cae-cbae87a9374b devid 1 transid 6 /dev/loop0 (7:0) scanned by repro_case50 (358)
[   13.619143] BTRFS info (device loop0): first mount of filesystem 8b67ad78-c126-4308-9cae-cbae87a9374b
[   13.619205] BTRFS info (device loop0): using crc32c checksum algorithm
[   13.629708] BTRFS info (device loop0): deleted orphan free space tree entries
[   13.629941] BTRFS info (device loop0): checking UUID tree
[   13.630288] BTRFS info (device loop0): turning on async discard
[   13.630293] BTRFS info (device loop0): enabling free space tree
[   13.635634] ------------[ cut here ]------------
[   13.635638] kernel BUG at fs/btrfs/volumes.c:5080!
[   13.635716] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
[   13.648506] CPU: 3 UID: 0 PID: 358 Comm: repro_case50 Not tainted 7.4.0-rc6-g07aa4b02beee #12 PREEMPT(full)
[   13.650385] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   13.653210] RIP: 0010:btrfs_balance (fs/btrfs/volumes.c:5080 (discriminator 1))
[   13.661217] RSP: 0018:ff11000003fa7960 EFLAGS: 00010246
[   13.661217] RAX: dffffc0000000000 RBX: ff1100000c240800 RCX: ff1100009f9b2a00
[   13.665276] RDX: 1fe220000158fbb3 RSI: ff11000002ea1bb0 RDI: ff110000029d9900
[   13.665276] RBP: ff1100000ac7dc00 R08: 0000000002de00a9 R09: ff1100000ac7dc40
[   13.670329] R10: ff1100000ac7dd98 R11: ff1100000ac7dcc8 R12: 00000000ffffffef
[   13.672290] R13: ff1100000c240000 R14: ff1100000c240010 R15: 1fe22000007f4f53
[   13.681203] Call Trace:
[   13.681203]  <TASK>
[   13.688290]  ? __pfx_btrfs_balance (fs/btrfs/volumes.c:3733)
[   13.694202]  ? btrfs_ioctl (include/linux/slab.h:991 include/linux/slab.h:1312 fs/btrfs/ioctl.c:3492 fs/btrfs/ioctl.c:5640)
[   13.696188]  btrfs_ioctl (fs/btrfs/ioctl.c:3512 fs/btrfs/ioctl.c:5640)
[   13.709185]  __x64_sys_ioctl (fs/ioctl.c:52 fs/ioctl.c:598 fs/ioctl.c:584 fs/ioctl.c:584)
[   13.712253]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   13.713219]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   13.733177] Modules linked in:
[   13.736283] ---[ end trace 0000000000000000 ]---

With failslab verbose=2, the injected failure site on the first ioctl is:
  should_failslab -> kmem_cache_alloc_noprof ->
  btrfs_start_dirty_block_groups -> btrfs_commit_transaction ->
  insert_balance_item -> btrfs_balance

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
