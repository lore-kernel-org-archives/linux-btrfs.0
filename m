Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471676;
	b=ibVxb/g79Wn49gRxLQ991+NZQ2NuURfe6gD08hzXwhPauft5ryuWvMZ/dbsaKPWyowHp
	 VK2TzGvy82ZVBmzZC0234eVZWfEDviSMDlGBdQS5MU+hrS1N8u48BmLd9Vz82vCaBLwI9
	 O4PnSVenHJq+l40O4AjwEJf5tsLk/eBQSKtq+0qiTCJkLMTdUMWBD5frMp5PAAS/nbyE7
	 Z3LBP2IdY8KpZOEOplHauKhN2GY23Db/T2VyPfdkFCeOYGCyt4zmO6B6RVwaPc9Rd14le
	 lZyZ7bUrcsBSYhMdprN2/iEM92SvX3REWZNjT1sUWkU3GPlsgG40ZrcbsrLTZ9Hw15A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471676;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=xaSdGqcJ+kuMs7uQAbMtuLwyiCQ0okHpUNBSqIjCr3U=;
	b=wPK3Z2HnIyTloCKegTMN7tvGuFqXTPaQ+ml0+srm40MpnTIosjPkPGpGyJlT3P0cliye
	 sst1LKhQjd5Upm0hCR0YaZqLjyTf9pHEvVikxUxNoOB6qDs/+6RyZSmS15VabppP9hYOb
	 CZmE6Ss8g5NgHp4j0jB9MA4z2osZ472LonfPygUdGbf9T3tjYSwJwE5vf5VUolfckmJ5F
	 W/S80mmO0tSgLJPuZ0X4iC0lbUE0CUax0rk75rQIhZX/rR8l4XuyF8UuiUPc4lvg+QVVx
	 qBhW5TgVwnM1PG+dPSp5l4jiDHt+VQ3i/GbLWsdqzK5IsuP8gn3TqvniOXezMXUOfjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flaviutamas.com;
	spf=pass smtp.mailfrom=flaviutamas.com;
	dkim=pass header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=jbNd+cLN;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=SN7qPnor;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD40606A321
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 01:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD40606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=jbNd+cLN;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=SN7qPnor
DKIM-Signature: a=rsa-sha256; b=jbNd+cLNzkhw2rpKRHDDD0E81vAMGG3nmEiBT4A8RzGVpO0iGZKMRKFtBn1THGUczWRepT3wJx6/+aaWYvgqoGDS/Zf/WoK7IlifaUjZYroIbXesFHmzX3eGf8+1b1CREdFWOznTB+3UOAzLNgt/qTgmsS+FGqdtPwOSDuYcIdLJrYf8xktyguHF2YEpGexOILESKJqaa9nyDEmW8i+Odmen8TKQoVzPhNULgzwc8Rc4nvDfem7zs3KfG4zqbBjYDrXP5vKq372vLAGOXuLpBrBq2F0il44HAPwVcODhkLylkHZ0nnTie5K9/PH5G2x3dwDrrR4Al49g4aDJvoNvLQ==; s=purelymail2; d=flaviutamas.com; v=1; bh=usC0CmgxSHMUJuAULNUlvicLaRzrqC1kzcqysWW17j4=; h=Received:Received:From:Date:Message-ID:Subject:To;
DKIM-Signature: a=rsa-sha256; b=SN7qPnor8u5CHChJoFe4F9uBQEOKaMv0JPG1ve9QV/ahscZmzktC44XQcBm9szGpf+dA4jQRGbtQZ7hvqs5UrmQNYR0deULINmhlGJH6O6EsxrGhbyobTvqVoRoSyo1+WL0DFUpGcQxZhAVuIS4hKaj8Wy4/AVfH9L8/Xy4Z/5ofH1vfL4ugmgjygMj+X2WQw3w0UQTTHL96lTBFkNQmYk2vtEsVgnf/JPpJKpaz8KzIkFFYhfSTsCCGOg76eOtRgVnGQETmWeXIyeVFfsaTApqAJMGSXa6y3koYwaAui8qirIsVGq2Bg+SStlLevZT7yGI+JrixnYXR9gl9rLSc2A==; s=purelymail2; d=purelymail.com; v=1; bh=usC0CmgxSHMUJuAULNUlvicLaRzrqC1kzcqysWW17j4=; h=Feedback-ID:Received:Received:From:Date:Message-ID:Subject:To;
Feedback-ID: 10499:2367:null:purelymail
X-Pm-Original-To: linux-btrfs@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2077457463
          for <linux-btrfs@vger.kernel.org>
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 17 Dec 2026 01:41:12 +0000 (UTC)
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8644e5ad2cfso26422a34.0
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 17:41:12 -0800 (PST)
X-Gm-Message-State: AB4q+uF0Bq0Pnx2/SoqWL+2ybR1QaR9PNvM+yTS5STScf8Z91tBp5Vj1
	3In7rHW9ICX+1pbODGpFmdtVfj3Ml8M0b4ofTwCqW0PwGiR2X36R2tZ55Mv5IhoangrnjEz5v/z
	+q054xa7q8d77EUoUV08Jpy5omFvuWjU=
X-Received: by 2002:a05:6808:8504:b0:4c5:90f1:b9c3 with SMTP id
 5614622812f47-5826f9ae1b7mr283326b6e.2.1797471672218; Wed, 16 Dec 2026
 17:41:12 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Flaviu Tamas <me@flaviutamas.com>
Date: Wed, 16 Dec 2026 20:40:36 -0500
X-Gmail-Original-Message-ID: <CAKCn7JH3Y58T5ZdqVR9k1qAPhJLqkRnxaTnYrU0zF_FMU7kijg@mail.gmail.com>
X-Gm-Features: Aa3M54rf55PKiHYgGP9Br0FGU4ti8roH5kQcpYOfjA2d-hPp_gfWrx6518yINak
Message-ID: <CAKCn7JH3Y58T5ZdqVR9k1qAPhJLqkRnxaTnYrU0zF_FMU7kijg@mail.gmail.com>
Subject: [BUG] btrfs: false checksum errors when O_DIRECT reads share a buffer
To: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello, I've come across a bug in btrfs while running a Windows qemu virtual
machine on a qemu disk configured as cache=none. These showed up as IO errors
to the guests, and as errors in the system logs. A brief snippet:

    BTRFS error (device dm-0): bdev /dev/mapper/cryptroot errs: wr 0,
rd 0, flush 0, corrupt 249, gen 0
    BTRFS error (device dm-0): bdev /dev/mapper/cryptroot errs: wr 0,
rd 0, flush 0, corrupt 248, gen 0
    BTRFS warning (device dm-0): direct IO failed ino 37279132 op
0x8800 offset 0x1464cf000 len 4096 err no 10
    BTRFS warning (device dm-0): direct IO failed ino 37279132 op
0x8800 offset 0x1464b0000 len 4096 err no 10
    BTRFS warning (device dm-0): direct IO failed ino 37279132 op
0x8800 offset 0x1464cf000 len 4096 err no 10
    BTRFS warning (device dm-0): direct IO failed ino 37279132 op
0x8800 offset 0x1464b0000 len 4096 err no 10
    btrfs_print_data_csum_error: 2 callbacks suppressed
    BTRFS warning (device dm-0): csum failed root 258 ino 37279132 off
5474414592 csum 0x8bc96c50 expected csum 0x9af5e1b1 mirror 1
    btrfs_dev_stat_inc_and_print: 2 callbacks suppressed
    BTRFS error (device dm-0): bdev /dev/mapper/cryptroot errs: wr 0,
rd 0, flush 0, corrupt 252, gen 0

Unfortunately, I am not very familiar with the Linux kernel code, so I've
relied on an AI tool to identify a root cause and create a minimal reproducer,
which follows. I also have a patch which I can provide if requested, but I do
not understand it well enough to submit.

---


I reproduced this without QEMU on v7.4-rc7 (b484b0d628dd) and also saw
it on 6.18.67. The program below runs two threads. One reads even
blocks and the other reads odd blocks. Both use O_DIRECT and pass the
same 4 KiB buffer to pread().

  truncate -s 1G img
  mkfs.btrfs -q img
  mount -o loop img /mnt
  cc -O2 -pthread -o repro repro.c
  ./repro /mnt/file

On a fresh filesystem, one of the reads failed:

  pread at 8192: Input/output error

  BTRFS warning (device loop0): csum failed root 5 ino 257 off 8192
csum 0xf43dfbfd expected csum 0xdca6ddaf mirror 1

Between device completion and checksum verification, another read can
overwrite the user buffer. Btrfs then computes the checksum of the
second block and compares it with the stored checksum of the first.
Reading the failed block again succeeds.

The application can't rely on the contents of a shared buffer, but the
race shouldn't cause EIO or increment the device's corruption counter.

With mkfs.btrfs -d dup, I still got EIO. In one run, Btrfs also rewrote
a good copy five times. It used the same user buffer for the repair,
so another read could change the data written back to disk.

--- repro.c ---
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#define BLOCK 4096
#define BLOCKS 16384 // 64 MiB
#define ROUNDS 100000

static int fd;
static void *page;

static void *reader(void *arg)
{
    long first = (long)arg;

    for (long i = 0; i < ROUNDS; i++) {
        off_t off = (first + 2 * i) % BLOCKS * BLOCK;
        if (pread(fd, page, BLOCK, off) < 0) {
            printf("pread at %lld: %s\n", (long long)off, strerror(errno));
            return (void *)1;
        }
    }
    return NULL;
}

int main(int argc, char **argv)
{
    if (argc != 2) {
        fprintf(stderr, "usage: %s FILE\n", argv[0]);
        return 2;
    }

    // Incompressible data, so the extents are not compressed (which
    // would turn direct reads into buffered ones).
    int out = open(argv[1], O_WRONLY | O_CREAT | O_TRUNC, 0600);
    char *data = malloc(BLOCK);
    srandom(1);
    for (int b = 0; b < BLOCKS; b++) {
        for (int i = 0; i < BLOCK; i++)
            data[i] = random();
        if (write(out, data, BLOCK) != BLOCK)
            return perror("write"), 1;
    }
    fsync(out);
    close(out);

    fd = open(argv[1], O_RDONLY | O_DIRECT);
    if (fd < 0 || posix_memalign(&page, BLOCK, BLOCK))
        return perror("open"), 1;

    pthread_t t[2];
    void *failed[2];
    for (long n = 0; n < 2; n++)
        pthread_create(&t[n], NULL, reader, (void *)n);
    for (int n = 0; n < 2; n++)
        pthread_join(t[n], &failed[n]);

    if (failed[0] || failed[1])
        return 1;
    puts("no errors");
    return 0;
}
