Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594784;
	b=JWSCtRuorRaop/6orfS97RCw3zmaNNJT+TewcHm2iklKmyL0oJvFOAoVufpYtVhTALEu
	 OWDgnB9BUqfXm9EGZ6biLEzv8fx0K29FCBAhfjYAXOMZqX0eNKgqS9cuR7VtJJuin4vAT
	 R31XJdGy/kadYCwVgtcJ72KbWUevLwqT1Bc7HuOmrhLG780LhiuQCYFZYZ+TpfBpfgEen
	 /yxZyBiOLIyQdlyEw1EnZrXZhUVpNMaB6wd0yGiSzRp0vlOX+CLR92dvKhZ9pqsBzsoCd
	 k+cCLnuNhfNTtrl7OV5MMlznLujR0prBTTrNWmzfrmZqqYnlxXaNruJqEVQXo989Taw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594784;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wUH4+tHokADv/JF5jfZwSlijJ0qzFcSLX27s800uXJ4=;
	b=kADZ3eA4egn94m/QBMllCcz38/WIIdgGrsu1LtmiiJEpGM850QXUVXXhsQ5Mkda1x8ZG
	 KImTh+eVD1vpoXOnIzF/lcwG/cwqyb00P/3+QMcB23vna6mhtE85HALG/GiVNuNxNNBQp
	 qu2y/6az/wuQwN9MKzROdxWM3+y3x0KCQkwFrfTyngjhoUAKr4EhzhgSNI+vd2aiE7YbN
	 Nz2mXlNcbu9SQUXbzJiFeC6iMPGwfuX0r8blb1ti7fOrS7VHWMs2BN52SMmho6Hxx+pzk
	 b6P8oO358U5bK7Tg9tntaDdW4cT+EnAljA8qvp0WIFXILYEnGZ7rORqLHHyGfeebf2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fc4aOroL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E0B606A321
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 22:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fc4aOroL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7FA1F0092B
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 22:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594783;
	bh=wUH4+tHokADv/JF5jfZwSlijJ0qzFcSLX27s800uXJ4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fc4aOroLyPm/gkFPpzBr0K2ysTre1Hy+ihbTd4zNbwZw09Cck/H5u9kpGdWbMZ87Q
	 ks6Wji4D/ezKvfaF48fJafU0nzYqVNAHHKAADBMhg3jZTNHibBdruDPArv8zyWIUkY
	 1fvo2M5Gbzb5zhWgosK3licOHJRaxaNjx6d2QN/uXBpKpK/MzeElQAnc6YGVuzroFG
	 i9EFH7KZE7ioav42XQ8UA8FM6VdaIDwKAsUrruOsxlfJXYy6qNFcaEcqedYRLQzgO9
	 uVv+TKwF27vkrVe6jvf85c+ftaO5F9XvkUDsX0NZh+WdADDHCH/8F13+Ye1u1cLuCT
	 gH3SGDCngGwFQ==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b01deb6c53so5996791fa.0
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 14:06:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG1qwdpt9s340eighbdQt6r1MvYvjKHxSyADjmcXl9JYdXX48M6PLSNAhcjRmfg64G8E84qMEyqor/L0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGHl6nBEFJgdMiD267Hli2jejkBYWfS7z03puSCwupDM+EnzMhW
	cZfT0fbt81jK8063BjvohUfIm4Ntz9PTF9Kr4tj03mop/yHlaygjG5zaTq3RaaTpVsOj8HFU/yj
	+3RxqdJ+dpRnUyJQs9aSFoic9W/KM69s=
X-Received: by 2002:a05:6512:31d3:b0:5be:41da:5c68 with SMTP id
 2adb3069b0e04-5c379a20fe8mr2615436e87.39.1796594782028; Sun, 06 Dec 2026
 14:06:22 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-btrfs-nocompress-race-v1-1-347927b91ad0@gmail.com>
In-Reply-To: <20261201-btrfs-nocompress-race-v1-1-347927b91ad0@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 6 Dec 2026 22:05:45 +0000
X-Gmail-Original-Message-ID: <CAL3q7H66Rne8QYxWyJgZgC-XiovuK7zUS_xr7R=gBChBkwrBGQ@mail.gmail.com>
X-Gm-Features: Aa3M54ojSb5uW-HLMhht03dzWgU65R6NfA8tR49p6KqcRfpgCVuL2eifttgeLKE
Message-ID: <CAL3q7H66Rne8QYxWyJgZgC-XiovuK7zUS_xr7R=gBChBkwrBGQ@mail.gmail.com>
Subject: Re: [PATCH fstests] btrfs: test lost inode flag updates between
 writeback and fileattr_set
To: karthickkumaran.asv@gmail.com
Cc: fstests@vger.kernel.org, linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:18=E2=80=AFAM Karthick Kumaran via B4 Relay
<devnull+karthickkumaran.asv.gmail.com@kernel.org> wrote:
>
> From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
>
> Race FS_IOC_FSSETXATTR (toggling FS_XFLAG_NODUMP) against compressed
> writeback of data that passes the btrfs compression heuristic but does
> not compress, so writeback marks the inode NOCOMPRESS from a worker.
>
> Before the kernel fix, btrfs_fileattr_set() wrote back a stale copy of
> the inode flags and the NOCOMPRESS bit was lost in about 20% of the
> iterations on a 4 CPU VM.  The test checks that the file ends up with
> FS_NOCOMP_FL set and with the NODUMP value last set by the ioctl.
>
> Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>

Please always CC the btrfs list for btrfs tests, otherwise we may miss them=
.

> ---
>  .gitignore                  |   1 +
>  src/Makefile                |   2 +-
>  src/btrfs_nocompress_race.c | 135 ++++++++++++++++++++++++++++++++++++++=
++++++
>  tests/btrfs/365             |  34 +++++++++++
>  tests/btrfs/365.out         |   2 +
>  5 files changed, 173 insertions(+), 1 deletion(-)
>
> diff --git a/.gitignore b/.gitignore
> index cdcfa06e1119..1dd67d1f9204 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -219,6 +219,7 @@ tags
>  /src/truncate
>  /src/t_btrfs_received_uuid_ioctl
>  /src/btrfs_ioctl
> +/src/btrfs_nocompress_race
>  /src/dio-read-into-mmap
>
>  # Symlinked files
> diff --git a/src/Makefile b/src/Makefile
> index a1fc38d88b8a..cb2356933137 100644
> --- a/src/Makefile
> +++ b/src/Makefile
> @@ -37,7 +37,7 @@ LINUX_TARGETS =3D dirstress fill fill2 getpagesize hole=
s lstat64 \
>         fscrypt-crypt-util bulkstat_null_ocount splice-test chprojid_fail=
 \
>         detached_mounts_propagation ext4_resize t_readdir_3 splice2pipe \
>         uuid_ioctl t_snapshot_deleted_subvolume fiemap-fault min_dio_alig=
nment \
> -       rw_hint btrfs_ioctl refluxfs xfs-exchange-to-eof \
> +       rw_hint btrfs_ioctl refluxfs xfs-exchange-to-eof btrfs_nocompress=
_race \
>         xfs-exchange-to-dirty-eof xfs-swapext-reflink
>
>  EXTRA_EXECS =3D dmerror fill2attr fill2fs fill2fs_check scaleread.sh \
> diff --git a/src/btrfs_nocompress_race.c b/src/btrfs_nocompress_race.c
> new file mode 100644
> index 000000000000..7307b278ce62
> --- /dev/null
> +++ b/src/btrfs_nocompress_race.c
> @@ -0,0 +1,135 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2026 Karthick Kumaran
> + *
> + * Race FS_IOC_FSSETXATTR against compressed writeback that marks the in=
ode
> + * NOCOMPRESS, and check that neither update of the inode flags is lost.
> + *
> + * usage: btrfs_nocompress_race <dir> [iterations] [file_kb]
> + * exit: 0 no lost update, 1 lost update detected, 2 setup error
> + */
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <linux/fs.h>
> +#include <pthread.h>
> +#include <stdatomic.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <sys/ioctl.h>
> +#include <unistd.h>
> +
> +/*
> + * Random data alone is rejected by btrfs_compress_heuristic() and never
> + * reaches mark_incompressible.  The heuristic samples 16 bytes every 25=
6
> + * bytes of each 128K chunk and says "compress" if the second half of th=
e
> + * sample equals the first half.  So copy each sampled 16-byte block of =
the
> + * first 64K into the matching position of the second 64K: the heuristic
> + * passes, but zstd can save only ~3K per 128K (less than one 4K block),
> + * so compress_file_range() takes the mark_incompressible path.
> + */
> +#define CHUNK (128 * 1024)
> +static void make_heuristic_bait(char *buf, size_t size)
> +{
> +       for (size_t c =3D 0; c + CHUNK <=3D size; c +=3D CHUNK)
> +               for (size_t off =3D 0; off < CHUNK / 2; off +=3D 256)
> +                       memcpy(buf + c + CHUNK / 2 + off, buf + c + off, =
16);
> +}
> +
> +static atomic_int stop;
> +static int cur_fd;
> +static int last_nodump;                /* last NODUMP value successfully=
 set */
> +static unsigned long toggles;
> +
> +static void *attr_thread(void *arg)
> +{
> +       (void)arg;

Why do we need this?

> +       while (!atomic_load(&stop)) {
> +               struct fsxattr fa;
> +
> +               if (ioctl(cur_fd, FS_IOC_FSGETXATTR, &fa)) {
> +                       perror("FSGETXATTR");
> +                       exit(2);
> +               }
> +               fa.fsx_xflags ^=3D FS_XFLAG_NODUMP;
> +               if (ioctl(cur_fd, FS_IOC_FSSETXATTR, &fa)) {
> +                       perror("FSSETXATTR");
> +                       exit(2);
> +               }
> +               last_nodump =3D !!(fa.fsx_xflags & FS_XFLAG_NODUMP);
> +               toggles++;
> +       }
> +       return NULL;
> +}
> +
> +int main(int argc, char **argv)
> +{
> +       if (argc < 2) {
> +               fprintf(stderr, "usage: %s <dir> [iterations] [file_kb]\n=
", argv[0]);
> +               return 2;
> +       }

Don't mix code with variable declarations please.
Code should always follow variable declarations.

> +       const char *dir =3D argv[1];
> +       int iters =3D argc > 2 ? atoi(argv[2]) : 1000;
> +       size_t size =3D (argc > 3 ? atoi(argv[3]) : 256) * 1024UL;
> +       char *buf =3D malloc(size), path[4096];
> +       int lost_nocomp =3D 0, lost_user =3D 0;
> +
> +       int ur =3D open("/dev/urandom", O_RDONLY);
> +
> +       if (ur < 0 || read(ur, buf, size) !=3D (ssize_t)size) {
> +               perror("urandom");
> +               return 2;
> +       }
> +       close(ur);
> +       make_heuristic_bait(buf, size);
> +
> +       for (int i =3D 0; i < iters; i++) {
> +               pthread_t t;
> +               unsigned int flags;
> +
> +               snprintf(path, sizeof(path), "%s/f%06d", dir, i);
> +               cur_fd =3D open(path, O_CREAT | O_TRUNC | O_RDWR, 0644);
> +               if (cur_fd < 0) {
> +                       perror(path);
> +                       return 2;
> +               }
> +               /* different data per file (not a sampled byte) */
> +               memcpy(buf + 32, &i, sizeof(i));
> +               if (pwrite(cur_fd, buf, size, 0) !=3D (ssize_t)size) {
> +                       perror("pwrite");
> +                       return 2;
> +               }
> +
> +               last_nodump =3D 0;
> +               atomic_store(&stop, 0);
> +               pthread_create(&t, NULL, attr_thread, NULL);
> +               /* compress + mark NOCOMPRESS */
> +               if (fsync(cur_fd)) {
> +                       perror("fsync");
> +                       return 2;
> +               }
> +               atomic_store(&stop, 1);
> +               pthread_join(t, NULL);
> +
> +               if (ioctl(cur_fd, FS_IOC_GETFLAGS, &flags)) {
> +                       perror("GETFLAGS");
> +                       return 2;
> +               }
> +               if (!(flags & FS_NOCOMP_FL)) {
> +                       if (lost_nocomp++ < 5)
> +                               printf("iter %d: NOCOMPRESS lost (flags=
=3D0x%x)  <- ioctl overwrote writeback's update\n",
> +                                      i, flags);
> +               }
> +               if (!!(flags & FS_NODUMP_FL) !=3D last_nodump) {
> +                       if (lost_user++ < 5)
> +                               printf("iter %d: NODUMP=3D%d but user las=
t set %d  <- writeback overwrote the ioctl's update\n",
> +                                      i, !!(flags & FS_NODUMP_FL), last_=
nodump);
> +               }
> +               close(cur_fd);
> +               unlink(path);
> +       }
> +       printf("nocomp_race: iterations=3D%d ioctl_toggles=3D%lu lost_NOC=
OMPRESS=3D%d lost_user_update=3D%d =3D> %s\n",
> +              iters, toggles, lost_nocomp, lost_user,
> +              (lost_nocomp || lost_user) ? "RACE REPRODUCED" : "no lost =
updates");
> +       return (lost_nocomp || lost_user) ? 1 : 0;
> +}
> diff --git a/tests/btrfs/365 b/tests/btrfs/365
> new file mode 100755
> index 000000000000..ec3d48e9abe8
> --- /dev/null
> +++ b/tests/btrfs/365
> @@ -0,0 +1,34 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Karthick Kumaran
> +#
> +# FS QA Test No. 365
> +#
> +# Race an inode attribute change (FS_IOC_FSSETXATTR toggling NODUMP) aga=
inst
> +# compressed writeback of data that passes the compression heuristic but=
 does
> +# not compress.  Writeback marks such inodes NOCOMPRESS from a worker th=
read,
> +# without the inode lock, while btrfs_fileattr_set() used to write back =
a stale
> +# copy of the inode flags, so one of the two updates could be lost.
> +#
> +. ./common/preamble
> +_begin_fstest auto compress attr
> +
> +_require_scratch
> +_require_test_program "btrfs_nocompress_race"
> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +       "btrfs: fix lost inode flag updates between writeback and fileatt=
r_set"

As you found out later, we already had another fix in for-next for this iss=
ue.

> +
> +_scratch_mkfs >> $seqres.full 2>&1
> +# Plain "compress" (not compress-force), so failed compression sets NOCO=
MPRESS.
> +_scratch_mount -o compress
> +
> +iterations=3D$((500 * TIME_FACTOR))
> +$here/src/btrfs_nocompress_race $SCRATCH_MNT $iterations 256 >> $seqres.=
full 2>&1
> +ret=3D$?
> +[ $ret -eq 1 ] && echo "lost inode flag update detected, see $seqres.ful=
l"

So here echo, which makes the test fail.

> +[ $ret -eq 2 ] && _fail "test helper setup error, see $seqres.full"

But here we call _fail... why? _fail is for scenarios where the test
can not really continue, and echo would be just fine here.

Anyway this approach is unnecessarily complicated.

Just call the test program without redirecting stdout and stderr.
If the program finds an error, just let it print something to stderr
that will cause a mismatch with the golden output.
If it needs to print something when the test passes, just add that
something to the golden output.
For this case I don't think we need that, just be silent on success
and on error print something to stderr.

That's how we usually do things in fstests.

Thanks.

> +
> +echo "Silence is golden"
> +status=3D0
> +exit
> diff --git a/tests/btrfs/365.out b/tests/btrfs/365.out
> new file mode 100644
> index 000000000000..70cc2c64d767
> --- /dev/null
> +++ b/tests/btrfs/365.out
> @@ -0,0 +1,2 @@
> +QA output created by 365
> +Silence is golden
>
> ---
> base-commit: 71641219a506ac62bfa231592394265ca812670e
> change-id: 20261201-btrfs-nocompress-race-3da8e3ce685c
>
> Best regards,
> --
> Karthick Kumaran <karthickkumaran.asv@gmail.com>
>
>
>
