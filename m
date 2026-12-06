Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593872;
	b=lrgNxNo+8znfyPySQ5UZ80H7jUonxV99dcRzgnu5WMFJ5eIiiB2ilYpAW6MqhzxrEt4X
	 Y3/MOyeCPONuTubomoWqmq1utZaCAu/PoT9NweEeGpkzI3hJHxPWffUmo60hCEkN44Dus
	 lIFNKcWvPhi1y3/8X58JVoquPh+PXZzv+QIPIlisqbtxDOJv6UAVIf8gmYONm2a8C6HpF
	 NRGZdfKx690gPCoTpo4Zpmw6gKfRnk3Tjzzskvz9nraDC9S7t1AqEV8SIRI4klNdcEh88
	 msMvodKDOzy2em65GN3opbCCghuSCVbCJgsfZPHzoY4/jQSeilyZrtpAOqmgH0cUn2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593872;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LtPKVesU4xr7553Tr6yrZA6DoTrHiEPRO8uu2AOtyjI=;
	b=mhElLV1nW2nxPW82fFoc/ksFmM/xD2aWBhGiIfygqFwKgju9WaEQoL+8R++hGng4/qOh
	 gUlc6pVZYHS2Vrjj3a6NiOI0/3VhK+KcUsgs9pf1+Gu0L0ehtqIPwMuhWwie30tmRjPMC
	 ECRBXAOgFzeGRH1Osyc5OwhmzuMaSO5J03pJKzHYjKuEeLJ7cIj0+SsOJ/dt6WC5PYtKG
	 UFdBP/fkCiHMvgC/Is9ZV6Fi6t02r2VHc37TDY8BoogDRhMU8fx7fG9qtJlQbPaLhex2E
	 THh417jS4gaL4mvSJVCC/qB+vRVYC+/51/eJ2Xa61VvnY7Q304ZIpPAqSvwMUQnwOew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIeZOrfq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE3C606A321
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 21:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIeZOrfq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4ADF1F00A11
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 21:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593871;
	bh=LtPKVesU4xr7553Tr6yrZA6DoTrHiEPRO8uu2AOtyjI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jIeZOrfqb3DTmXbPjq6CVakV4v7P/4bEnnfWKA+0HHzrfu3xpYylxHQzrXgYWCd1D
	 SK2BeMScyY3eGFD4x3PdxYWl28fvha4SU+kMon7hNcyrzPe4rZhGbQbvhqCk8u/iQx
	 cuRHeC/TTdxDaUBf985z1bWTzcbbxWgZHRHtihP6qN/9L2pz79X/t581JSyKgzGSpa
	 6jrmZkpYDN/fAglPY2qImLelW1Xc6L/oWQb18siFcLrM9APGydqFapcTJbhfEgn8WM
	 J8ZKWloZnVzSAkVAXgNp9fu7dSuZ8IwHsixXMQVqhRUd5S2XVJKB8rbDNrTC8MV5r9
	 mSzHzwbZTpjDA==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b016e664e2so7362051fa.2
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 13:51:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGJR+G9BydwMkIrwFJPX6Uxy6c6MRawjUpjkb1bLnNFl+OICXns8oSRr+qlDfe/DlFIWmfkkv6tZ4R5xw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXmrs7o/YP99iMVQht/GzBg2l3swSud+YVAOsDPcXElQ3o0Tkq
	csJ6YukOw1LCvO4bVWVfQcbAmmLa++pleHXQZUUL15VjX9kf0qb98F8UBmatE3KySEBomFfjmol
	gn7YjtuKiTKJy9EcL/iI16/goQnBHIZY=
X-Received: by 2002:a05:651c:199f:b0:3ab:d488:2f9a with SMTP id
 38308e7fff4ca-3b0043a4153mr21385871fa.9.1796593870259; Sun, 06 Dec 2026
 13:51:10 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me> <20261206-btrfs-dio-cow-rewrite-v2-1-0cf467e5a845@proton.me>
In-Reply-To: <20261206-btrfs-dio-cow-rewrite-v2-1-0cf467e5a845@proton.me>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 6 Dec 2026 21:50:33 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4mkbaz-RJFpg6SiGb2-Zt_K3yQ=fRiSJC==RS6HO1fVA@mail.gmail.com>
X-Gm-Features: Aa3M54qxNjQkhE5mFGsSVsRY_hIige35MGnShroJW5zcf5ck0DRDysvLUV5xxAI
Message-ID: <CAL3q7H4mkbaz-RJFpg6SiGb2-Zt_K3yQ=fRiSJC==RS6HO1fVA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] btrfs: test that a direct IO rewrite does not keep
 old extent boundaries
To: ernest.borowski.git@proton.me
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	Zorro Lang <zlang@kernel.org>, Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 6:15=E2=80=AFPM Ernest Borowski via B4 Relay
<devnull+ernest.borowski.git.proton.me@kernel.org> wrote:
>
> From: Ernest Borowski <ernest.borowski.git@proton.me>
>
> Test that a sequential direct IO rewrite of a file fragmented by small
> random direct IO writes allocates one extent per write instead of one
> per old extent. Since 7.3, checksummed direct writes no longer fall
> back to buffered IO, so on an unpatched kernel the fragmented file of
> 2048 file extent items still has 2058 after the rewrite.
>
> Also test that a direct write starting in a regular extent still fills
> a following preallocated extent in place. Extent items are counted
> with dump-tree because fiemap merges extents that are adjacent on disk.
>
> This exercises a regression fixed by the following kernel patch:
>
>   btrfs: do not split COW direct writes at old extent boundaries
>
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>  tests/btrfs/366     | 113 ++++++++++++++++++++++++++++++++++++++++++++++=
++++++
>  tests/btrfs/366.out |   7 ++++
>  2 files changed, 120 insertions(+)
>
> diff --git a/tests/btrfs/366 b/tests/btrfs/366
> new file mode 100755
> index 00000000..91031208
> --- /dev/null
> +++ b/tests/btrfs/366
> @@ -0,0 +1,113 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Ernest Borowski.  All Rights Reserved.
> +#
> +# FS QA Test 366
> +#
> +# Test that a sequential direct IO rewrite of a file that small random d=
irect
> +# IO writes have fragmented gets large extents again. Direct IO COW writ=
es
> +# used to end each mapping at the end of the existing extent, so the rew=
rite
> +# allocated one new extent per old one and the file stayed fragmented. A=
lso
> +# test that a direct IO write that starts in a regular extent still fill=
s the
> +# preallocated extent that follows it in place.
> +#
> +. ./common/preamble
> +_begin_fstest auto quick rw prealloc
> +
> +_require_scratch
> +# Zoned btrfs has no preallocation and limits extents to the zone append
> +# size, which can be smaller than the 1M writes.
> +_require_non_zoned_device "$SCRATCH_DEV"
> +_require_btrfs_command inspect-internal dump-tree
> +_require_xfs_io_command "falloc"
> +# Compression would make extents of at most 128K, and with nodatacow the
> +# random writes would not fragment the file at all.
> +_require_btrfs_no_compress
> +_require_btrfs_no_nodatacow

We should also _require_odirect, for the sake of correctness.

> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +       "btrfs: do not split COW direct writes at old extent boundaries"
> +
> +# Count the file extent items of a file. Fiemap is no use here: it merge=
s
> +# extents that are next to each other on disk, and the allocator places =
the
> +# small extents of a split rewrite next to each other.
> +count_file_extent_items()
> +{
> +       local ino
> +
> +       ino=3D$(stat -c "%i" "$1")
> +
> +       # dump-tree reads the tree from the device. Unmount first, so tha=
t it
> +       # sees all of it and no blocks that an earlier dump-tree left in =
the
> +       # page cache of the block device.
> +       _scratch_unmount
> +       $BTRFS_UTIL_PROG inspect-internal dump-tree -t 5 "$SCRATCH_DEV" |=
 \
> +               grep -c "key ($ino EXTENT_DATA "
> +       _scratch_mount
> +}
> +
> +_scratch_mkfs >> "$seqres.full" 2>&1 || _fail "mkfs failed"
> +_scratch_mount
> +
> +blksz=3D$(_get_block_size "$SCRATCH_MNT")
> +nr_blocks=3D2048
> +size=3D$((nr_blocks * blksz))
> +
> +# A file of 2048 blocks written with 1M direct writes.
> +$XFS_IO_PROG -f -d -c "pwrite -S 0xab -b 1M 0 $size" "$SCRATCH_MNT/foo" =
\
> +       >> "$seqres.full"
> +
> +# Overwrite every other block with direct IO. Each write gets a new exte=
nt,
> +# so the file has 2048 file extent items after this.
> +cmds=3D()
> +for ((i =3D 0; i < nr_blocks; i +=3D 2)); do
> +       cmds+=3D(-c "pwrite -S 0xcd -b $blksz $((i * blksz)) $blksz")
> +done
> +{
> +       $XFS_IO_PROG -d "${cmds[@]}" "$SCRATCH_MNT/foo"
> +       echo "Extent items after the random writes:" \
> +               "$(count_file_extent_items "$SCRATCH_MNT/foo")"
> +} >> "$seqres.full"
> +
> +# Rewrite the whole file sequentially with 1M direct writes. Each write =
must
> +# get one extent, not one per extent it replaces.
> +$XFS_IO_PROG -d -c "pwrite -S 0xef -b 1M 0 $size" "$SCRATCH_MNT/foo" \
> +       >> "$seqres.full"
> +nr_extents=3D$(count_file_extent_items "$SCRATCH_MNT/foo")
> +echo "Extent items after the rewrite: $nr_extents" >> "$seqres.full"
> +max_extents=3D$((size / (1024 * 1024)))
> +if [ "$nr_extents" -gt "$max_extents" ]; then
> +       echo "file has $nr_extents extent items after the rewrite, expect=
ed at most $max_extents"
> +fi
> +
> +# A file with a 1M regular extent followed by a 1M preallocated extent.
> +$XFS_IO_PROG -f -d -c "pwrite -S 0xab -b 1M 0 1M" -c "falloc 1M 1M" \
> +       "$SCRATCH_MNT/bar" >> "$seqres.full"
> +# The helper runs dump-tree on the mounted device; unmounting drops what=
 an
> +# earlier dump-tree left in the page cache of the block device.
> +_scratch_unmount
> +_scratch_mount

Use _scratch_cycle_mount instead, it's precisely to do that.

> +prealloc_bytenr=3D$(_btrfs_get_file_extent_item_bytenr "$SCRATCH_MNT/bar=
" 1048576)
> +echo "Preallocated extent at disk bytenr $prealloc_bytenr" >> "$seqres.f=
ull"
> +
> +# One direct write over both extents. It must COW the regular extent and
> +# write into the preallocated one, not allocate new space for it.
> +$XFS_IO_PROG -d -c "pwrite -S 0xcd -b 2M 0 2M" "$SCRATCH_MNT/bar" \
> +       >> "$seqres.full"
> +_scratch_unmount
> +_scratch_mount

Same here.

> +bytenr=3D$(_btrfs_get_file_extent_item_bytenr "$SCRATCH_MNT/bar" 1048576=
)
> +if [ "$bytenr" !=3D "$prealloc_bytenr" ]; then
> +       echo "extent at 1M has disk bytenr ${bytenr:-none}, expected the =
preallocated $prealloc_bytenr"
> +fi
> +
> +# Check the data after reading it back from disk.
> +_scratch_unmount
> +_scratch_mount
> +echo "File foo:"
> +od -A n -t x1 "$SCRATCH_MNT/foo"
> +echo "File bar:"
> +od -A n -t x1 "$SCRATCH_MNT/bar"

Why don't you use _hexdump?
There's no need for this custom od here, it doesn't bring any value
and with _hexdump we get file offsets and the file size - so we end up
testing that the size of the file is correct.

There are also the issues Sashiko pointed out:

https://sashiko.dev/#/patchset/20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5=
a845%40proton.me


> +
> +# success, all done
> +_exit 0
> diff --git a/tests/btrfs/366.out b/tests/btrfs/366.out
> new file mode 100644
> index 00000000..a78c3307
> --- /dev/null
> +++ b/tests/btrfs/366.out
> @@ -0,0 +1,7 @@
> +QA output created by 366
> +File foo:
> + ef ef ef ef ef ef ef ef ef ef ef ef ef ef ef ef
> +*
> +File bar:
> + cd cd cd cd cd cd cd cd cd cd cd cd cd cd cd cd
> +*
>
> --
> 2.56.1
>
>
>
