Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724689;
	b=bFF6tjHWjzrdF+oAC11c/0gEUitX4jATAaBunxYXbOzwnS2VYKZxID/+h+8/V0rrkFyt
	 iUk7fBXs/YAIa01haw8AAZ5tze3Broq1vVrnC5PwjOefx5jS+L6As45T/Gc+sHgv1vxhs
	 nCZGf1UP2yybPzoDNvoDsCKxWcPXh1jokeP0TNun0hbuFL8q7u7ugMVl/EFzewihISldH
	 OeARkTjYnr7vKI/gqU0aH/cresQXSLfOFPvBaBEzngZ8VKwH1q9Xn+Wuoz8fIXb9nWAPx
	 BDlW+lFlY3CVAig4rOJ2CzUt+DTlIj5OH4JXWHfAqLHEgVq/NfytzHqcQ49MwSsMf3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724689;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=iZiAyUeArgN/E3E1ROrmaYKUyHcoPbYPnF/zDtcIdUg=;
	b=zXlu1CUJYMP+LVr0tGPEHozMPutY9hlcYNiiuyHD7qb+wJXDgUn4cFghvlT+ya9BIftt
	 feXw0UwgBPqrWPr8eaY2cPj/lQ8FjbdLD53vlrlEUvopzYn9aApku6dgEfkh6XrMztLlM
	 62XG24a7oB1udOZDU9FTj8QoSqM2zzicfSbGMhKeUrMocPcSc2p+vlBx33oHtLOo6qPdz
	 TxC2IGgSIeXL2m8UM7VpUTI1Dg+fcVceOBpe/5tsHO8jQSpyDYY8ijCbU1/eQV55DNSI4
	 zi+aW9uB7C0uMg0CHE+i3b0VfDz64xvY90RsqZtUu05x2ED3UDcnjtWpsdQjJ8lFGMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/CTDZrA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED4F606A31D;
	Tue,  8 Dec 2026 10:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/CTDZrA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6831F0092B;
	Tue,  8 Dec 2026 10:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724688;
	bh=iZiAyUeArgN/E3E1ROrmaYKUyHcoPbYPnF/zDtcIdUg=;
	h=Date:From:To:Cc:Subject;
	b=W/CTDZrAiPXz3QzNWpcc+Q1cy02vMZXfWOT2qfa/b42NAlcZ2RC+fW4uyjDf0IX+O
	 jg16tewhARqskXvBxbLm/vFuxj8SGQok6wZXMUsA0/98o5kc80GLK6PDzu6aDa9G2U
	 3xqdhl1BkJgA+QP9HJFsIMG728p5iCsaWbPlHIirPBFB30o5LBfokATK930hZ3bVaa
	 qkHCqrKYCZpm7xMpvrrxd2ogrXcoKTpuAhY3GjlWaQLBmfdQOJ87DvGrZo24AV+fAw
	 kHK9PQIppTLwCQzoeRAyLeYecufHGWe0EVrwSSl4PPEa/CuCcjJ5e09ocNdICaWrj3
	 HPQzQ3xTsDImw==
Date: Tue, 8 Dec 2026 11:11:24 +0100
From: Christian Brauner <brauner@kernel.org>
To: David Sterba <dsterba@suse.com>, Qu Wenruo <wqu@suse.com>, 
	Filipe Manana <fdmanana@suse.com>, Boris Burkov <boris@bur.io>, Josef Bacik <josef@toxicpanda.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Subject: btrfs: random 4k overwrites stall on tickets with order-0 folios
Message-ID: <20261208-busspur-umzog-exhumieren-44e90db1101f@brauner>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

Hey everyone,

I've been chasing a slowdown I encountered while getting libuapi16 ready
for 0.2.0 release. Essentially, it is a tool to generate uapi16
filesystem or image manifests:

https://uapi-group.org/specifications/specs/file_manifest/

It's a Rust library with a C shared library and a tool called fsmanifest
that can be used to write, sign, and verify uapi16 manifests. See

https://asciinema.org/a/1275864

which illustrates how I'm currently integrating this into mkfs.erofs so
that mkfs.erofs can generate erofs images from uapi16 manifests.

Or a quick demo using the command line tool appended below.

Basically the library was written so these manifests can be as large as
they want and perform linearly. So I have a external merge sort
algorithm, a hardlink table, all in an O_TMPFILE scratchfile.

/* End of Preface */

Part of that pattern is random 4k buffered overwrites of a large NOCOW
file that has been written back once. This is v7.4-rc6 with HZ=100 on a
fresh 16G btrfs.

What makes the difference is the folio size in the page cache. Same
file, same extents, same writes: if the overwrites land in the 256k
folios left behind by the 1M writes that wrote the file, a million of
them take 7.6s. If the page cache is dropped first, so that the
overwrites create order-0 folios, they take 51s to 78s. Nearly all of
that is spent waiting on reservations (77.8s of 81s in a traced run).
Reproducer below.

As far as I can tell every overwrite becomes a delalloc range of its
own and holds btrfs_calc_insert_metadata_size(fs_info, 1) (so 256k with
16k nodes) until its ordered extent completes. On a 16G filesystem a
couple thousand of those use up what we may overcommit and the writer
starts waiting on reservations. That's the same for both folio sizes.
What differs is how much the ticket reclaim writes back per round.

shrink_delalloc() asks btrfs_start_delalloc_roots() for
(delalloc_bytes >> 3) >> PAGE_SHIFT pages per loop. extent_writepage()
charges nr_to_write one per folio:

	bio_ctrl->wbc->nr_to_write--;

whereas writeback_iter() charges folio_nr_pages(). And
writepage_delalloc() raises nr_to_write to the number of pages from the
start of the folio to the end of the last delalloc range in it:

	delalloc_to_write +=
		DIV_ROUND_UP(delalloc_end + 1 - page_start, PAGE_SIZE);
	[...]
	if (wbc->nr_to_write < delalloc_to_write) {
		[...]
		wbc->nr_to_write = min_t(u64, delalloc_to_write, thresh);
	}

So with 256k folios a single dirty block near the end of a folio lifts
nr_to_write back up to almost 64 and the flush keeps going: about 8200
ordered extents per flush round in my traces. With order-0 folios the
flush writes back what it asked for, an eighth of the outstanding
ranges, and sleeps a jiffy before the next loop: about 740 ordered
extents per round.

IOW, the large folio case only does better because the accounting
overshoots. And the order-0 case is slow because the budget is computed
from data bytes while each of those 4k ranges holds 256k of metadata.

On a fresh 1T btrfs both take about 3s (2.6s vs 3.0s) because the
writer practically never waits on a ticket there.

I'm not sure what the right fix is. Boris reworked the pacing of
shrink_delalloc() in [2] and reverted it again after generic/027 and
generic/224 broke, so I'm hesitant to suggest anything there.

For now I can work around this in userspace by writing zeroes over a
block in one go before the random overwrites start, so btrfs keeps it
in 256k folios. But that relies on two implementation details I'd
rather not depend on.

Is this known? Am I misreading something?

Thanks!
Christian

[1]: https://github.com/systemd/uapi16
[2]: https://lore.kernel.org/r/cover.1775756789.git.boris@bur.io

Demo:

    $ PATH=~/src/git/uapi16/target/release:$PATH
    $ cd "$(mktemp -d)"
    $ openssl req -x509 -new -newkey ML-DSA-65 -nodes \
          -keyout mldsa.key -out mldsa.crt -subj "/CN=fsmanifest demo" \
          -days 365 -addext keyUsage=critical,digitalSignature \
          -addext extendedKeyUsage=codeSigning
    -----
    $ PATH=~/src/git/uapi16/target/release:$PATH
    $ cd "$(mktemp -d)"
    $ openssl req -x509 -new -newkey ML-DSA-65 -nodes \
          -keyout mldsa.key -out mldsa.crt -subj "/CN=fsmanifest demo" \
          -days 365 -addext keyUsage=critical,digitalSignature \
          -addext extendedKeyUsage=codeSigning
    -----
    $ mkdir -p tree/sub
    $ echo hello > tree/hello.txt
    $ echo world > tree/sub/world.txt
    $ ln -s hello.txt tree/link
    $ fsmanifest generate --private-key=mldsa.key --certificate=mldsa.crt \
          tree tree.manifest
    $ fsmanifest check --verify=mldsa.crt tree.manifest && echo verified
    verified
    $ jq --seq -c 'if .data then .data |= .[:40] + "..." else . end' tree.manifest
    {"gid":1002,"mediaType":"application/vnd.uapi.16.manifest","mode":509,"order":"codepoint","uid":1002}
    {"gid":1002,"mode":436,"name":"hello.txt","sha256":"5891b5b522d5df086d0ff0b110fbd9d21bb4fc7163af34d08286a2e846f6be03","size":6,"uid":1002}
    {"contents":[{"literal":"aGVsbG8udHh0"}],"gid":1002,"name":"link","size":9,"type":"lnk","uid":1002}
    {"gid":1002,"mode":509,"name":"sub","type":"dir","uid":1002}
    {"gid":1002,"mode":436,"name":"sub/world.txt","sha256":"e258d248fda94c63753607f7c4494ee0fcbe92f1a76bfdac795c9d84101eb317","size":6,"uid":1002}
    {"data":"MIIjwwYJKoZIhvcNAQcCoIIjtDCCI7ACAQExDTAL...","key":"259b6064ae89a041391dc0d969348aae67e710b8c7b830ad8e41ab1258a3b17f","mechanism":"pkcs7","mediaType":"application/vnd.uapi.16.sign
  ature"}
    {"mediaType":"application/vnd.uapi.16.trailer"}
    $ jq --seq -r 'select(.data).data' tree.manifest | base64 -d |
          openssl cms -cmsout -print -inform DER | grep -A1 signatureAlgorithm
            signatureAlgorithm:
              algorithm: ML-DSA-65 (2.16.840.1.101.3.4.3.18)
    $ sed 's/"size":6/"size":7/' tree.manifest > bad.manifest
    $ fsmanifest check --verify=mldsa.crt bad.manifest || echo refused
    fsmanifest: bad.manifest: no pkcs7 signature verifies against the keys of mldsa.crt
    refused

Reproducer:

  # truncate -s 16G /var/tmp/btrfs.img
  # mkfs.btrfs -q /var/tmp/btrfs.img
  # mount -o loop /var/tmp/btrfs.img /mnt
  # gcc -O2 -o rw4k rw4k.c
  # ./rw4k /mnt/f keep
  # ./rw4k /mnt/f drop

// SPDX-License-Identifier: GPL-2.0
/*
 * Random 4k overwrites of a 1G NOCOW file. The file is written with 1M
 * writes and fdatasync()ed first. With "keep" the overwrites land in the
 * large folios those writes left in the page cache. With "drop" the page
 * cache is dropped first, so the overwrites create order-0 folios over
 * the very same extents.
 */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/fs.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <time.h>
#include <unistd.h>

#define FILE_SIZE (1ULL << 30)
#define NR_WRITES 1000000

static void die(const char *what)
{
	perror(what);
	exit(EXIT_FAILURE);
}

static double now(void)
{
	struct timespec ts;

	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec + ts.tv_nsec / 1e9;
}

int main(int argc, char *argv[])
{
	static char buf[1 << 20];
	uint64_t x = 1;
	int fd, flags = 0;
	double start;

	if (argc != 3 || (strcmp(argv[2], "keep") && strcmp(argv[2], "drop"))) {
		fprintf(stderr, "usage: %s FILE keep|drop\n", argv[0]);
		return EXIT_FAILURE;
	}

	fd = open(argv[1], O_RDWR | O_CREAT | O_TRUNC, 0600);
	if (fd < 0)
		die("open");
	if (ioctl(fd, FS_IOC_GETFLAGS, &flags))
		die("FS_IOC_GETFLAGS");
	flags |= FS_NOCOW_FL;
	if (ioctl(fd, FS_IOC_SETFLAGS, &flags))
		die("FS_IOC_SETFLAGS");

	for (uint64_t pos = 0; pos < FILE_SIZE; pos += sizeof(buf))
		if (pwrite(fd, buf, sizeof(buf), pos) != sizeof(buf))
			die("pwrite");
	if (fdatasync(fd))
		die("fdatasync");
	if (!strcmp(argv[2], "drop")) {
		errno = posix_fadvise(fd, 0, FILE_SIZE, POSIX_FADV_DONTNEED);
		if (errno)
			die("posix_fadvise");
	}

	start = now();
	for (int i = 0; i < NR_WRITES; i++) {
		off_t pos;

		x = x * 6364136223846793005ULL + 1442695040888963407ULL;
		pos = (x >> 33) % (FILE_SIZE / 4096) * 4096;
		if (pwrite(fd, buf, 4096, pos) != 4096)
			die("pwrite");
	}
	printf("%s: %d random 4k overwrites in %.1fs\n", argv[2], NR_WRITES,
	       now() - start);
	return EXIT_SUCCESS;
}

-- 
