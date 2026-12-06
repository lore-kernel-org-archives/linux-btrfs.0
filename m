Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594026;
	b=wzOKzmexXBzzZbwyC9tOGOLYJvpXuSJLgiH6Sg70itY8Pw+HBipgAOr5eVMDUjQIX/in
	 MWyj+pluVUT+OB+2kGIPoeOS22L2wD03bTvcupUZOGPDJXtVjBfBO7KaLVEKdE5uiffXr
	 D39Mib+juD+19wtJhmTtJG7LfTojzyf1upwNvf5iuhubO4fUlrudH/vaS7cc40BxEYlfU
	 6gKgO6n2TXjvC/Op2dFD8j7zhjqmh3uvu38/Bv5ejVL9VSOpY8Z7c9Pzlw7O+w48+Sh/S
	 9E8aCtItT7Oic82dK0xXmG8UmuKgTj1e6cwIFOeW6E6Qx63XMql3prTL9+QY4u6EM9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594026;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V8PlJLGGA+bRrsJTmwPhkwI7ZbKLZZad74VkAM+hwOg=;
	b=tnScNx9ZOTN7i3DPVezUUHuqhDX/9nYYZIex0YpY+KB9d+Dp22tsl/oneYroSEcuAIKu
	 RoU15/fps0/W7rajRliGAJFBpt3FtJN80D3zY6L2gNBhVmQ/OnjzF9WXt//Y9pQUSflpg
	 Tt8GNql474ifcsWas5cXv1BmkvooA3agOfqYdBtLqWPNI54jsmjshOvtR3gYQLIXmk27H
	 3pRcGKgnrG+4Fl/i+4gBZINVu2xJMh5CY7i6eTzu2ZqIYJCrg6zhBgmkxMFHkF1480Jdu
	 ucfI5qpAsYQ2M6eyLBT4ADPPUHGHnNmnx3c2xk0Zu0WQeAVQtf4YkZ6rWTR2eJ3hgrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZwbiOtA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC35606A321
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 21:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZwbiOtA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64C621F00A10
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 21:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594026;
	bh=V8PlJLGGA+bRrsJTmwPhkwI7ZbKLZZad74VkAM+hwOg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GZwbiOtAdBj/JAlCuIaeEMrPPmHvMXKtUCRPyojq8DjY/n8auSUCbYXMNpNncrPbO
	 4KIQDxNCTVRK13tI8kpB6mKLJ6GFOpmhzMXe+Rv3mZSW0KzVQuZJ42OxgfVZSC6NkN
	 b93RhkkdyeyIyYdc/4x+dQqrtugWHwO5OWtsHFCusO5iTFxv0rp1n5Mnmnd4gTMojF
	 aAIiv5OdhQ2XzxWYs1XcJqrO3janVzqtsbHdGcyAyD7pE7psb0JusGn6loGr5uQi8+
	 lv9Ld8TuxoZbekcZG4a11b/Bp2cuFOE+/5Sr7E+xoxv9E7l5HTf1mqFfEwX6Qw6hqK
	 6WNNfILy2qJuQ==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so22747381fa.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 13:53:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGT2ttzgtFzS8uS8m/1fro/hR1M4oXRkYQQNVn+g0Dwjm9uZpBcmcFN8u7q1HFxRXhXql2rCdm8gnwPaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+yH4TxLADvaAcazUkSm+k18E44lfg5DjLLY1q4EFt81o3o0zx
	rqYUuWFK9ZCun5dNiK9C3+ywi/QTEX+cLkSRFsZw6M9kp6i0jykzoKqAigh1SbHZuR+n5Mc1coZ
	WDw0vWs+xnAYSU3A7i7BwOewEE75ntuA=
X-Received: by 2002:a2e:ac0c:0:b0:3aa:fd7d:6164 with SMTP id
 38308e7fff4ca-3b0044d0072mr21579491fa.25.1796594024845; Sun, 06 Dec 2026
 13:53:44 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me> <20261206-btrfs-dio-cow-rewrite-v2-2-0cf467e5a845@proton.me>
In-Reply-To: <20261206-btrfs-dio-cow-rewrite-v2-2-0cf467e5a845@proton.me>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 6 Dec 2026 21:53:07 +0000
X-Gmail-Original-Message-ID: <CAL3q7H7SZEH2k-ye0YBiHtDj3AZ_Q=foPn=ag9Hnwam++Y3qAw@mail.gmail.com>
X-Gm-Features: Aa3M54rqLYNLsSpLVZpNG8dhPQ8Wwv7UGMEuHE8Bk0FCERG8wUTFyV99477jTDg
Message-ID: <CAL3q7H7SZEH2k-ye0YBiHtDj3AZ_Q=foPn=ag9Hnwam++Y3qAw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] btrfs: test that a reflink starting with a hole
 keeps nbytes right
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
> A reflink whose source range starts with a hole drops the destination's
> extents under that hole in several transactions when there are many.
> The bytes dropped in a transaction that inserts no extent stayed in the
> destination's byte count, so stat() reported too many blocks and btrfs
> check reported "nbytes wrong". The test reflinks such a source over a
> file with 8000 small extents and checks the block count before and
> after a mount cycle; the fsck at the end checks it too.
>
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>  tests/btrfs/367     | 58 +++++++++++++++++++++++++++++++++++++++++++++++=
++++++
>  tests/btrfs/367.out |  3 +++
>  2 files changed, 61 insertions(+)
>
> diff --git a/tests/btrfs/367 b/tests/btrfs/367
> new file mode 100755
> index 00000000..39d96091
> --- /dev/null
> +++ b/tests/btrfs/367
> @@ -0,0 +1,58 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Ernest Borowski.  All Rights Reserved.
> +#
> +# FS QA Test 367
> +#
> +# Test that a reflink whose source range starts with a hole keeps the nu=
mber
> +# of bytes used by the destination file right when it drops many extents=
 of
> +# the destination. The extents under the hole are dropped in several
> +# transactions when the block reserve of one runs out, and the bytes dro=
pped
> +# in a transaction that inserted no extent used to stay counted, so stat=
()
> +# reported too many blocks and "btrfs check" reported "nbytes wrong".
> +#
> +. ./common/preamble
> +_begin_fstest auto quick clone
> +
> +. ./common/filter
> +. ./common/reflink
> +
> +_require_scratch_reflink
> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +       "btrfs: update nbytes for every round of btrfs_replace_file_exten=
ts()"
> +
> +# Enough file extent items to fill several dozen leaves, so that droppin=
g
> +# them takes more than one transaction.
> +nr_extents=3D8000
> +
> +_scratch_mkfs >> "$seqres.full" 2>&1 || _fail "mkfs failed"
> +_scratch_mount
> +blksz=3D$(_get_block_size "$SCRATCH_MNT")
> +_require_fs_space "$SCRATCH_MNT" $((nr_extents * 2 * blksz / 1024 + 1024=
))
> +len=3D$((nr_extents * 2 * blksz))
> +
> +# The destination has nr_extents separate extents: every other block is
> +# written.
> +cmds=3D()
> +for ((i =3D 0; i < nr_extents * 2; i +=3D 2)); do
> +       cmds+=3D(-c "pwrite -S 0xcd -b $blksz $((i * blksz)) $blksz")
> +done
> +{
> +       $XFS_IO_PROG -f "${cmds[@]}" -c fsync "$SCRATCH_MNT/dst"
> +       # The source is a hole over the destination's extents, then one b=
lock.
> +       $XFS_IO_PROG -f -c "pwrite -S 0xab -b $blksz $len $blksz" -c fsyn=
c \
> +               "$SCRATCH_MNT/src"
> +       $XFS_IO_PROG -c "reflink $SCRATCH_MNT/src 0 0 $((len + blksz))" \
> +               "$SCRATCH_MNT/dst"
> +} >> "$seqres.full"
> +
> +# The destination now has only the cloned block.
> +echo "blocks after reflink: $(($(stat -c %b "$SCRATCH_MNT/dst") * 512 / =
blksz))"
> +_scratch_unmount
> +_scratch_mount

_scratch_cycle_mount

Also, why is this test btrfs specific? I don't see why this test
cannot be in the generic group instead.

Don't forget Sashiko's review points, either.

> +echo "blocks after mount cycle: $(($(stat -c %b "$SCRATCH_MNT/dst") * 51=
2 / blksz))"
> +
> +# The fsck at the end of the test checks the inode's byte count too.
> +status=3D0
> +exit
> diff --git a/tests/btrfs/367.out b/tests/btrfs/367.out
> new file mode 100644
> index 00000000..90847750
> --- /dev/null
> +++ b/tests/btrfs/367.out
> @@ -0,0 +1,3 @@
> +QA output created by 367
> +blocks after reflink: 1
> +blocks after mount cycle: 1
>
> --
> 2.56.1
>
>
>
