Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594151;
	b=nl63B/mVcI8AsMx5jFjqpPmwoCo59DUOeXA6YOJYTMon+3j+ty4YVQqyYFqHv+03LjF1
	 b2yqjh/qdnXgAhh/6Azdp3kCdmB6ESs1xgDIaegdB5aH8Ap1CJpw0XNGEdfQ55K3DCYev
	 TS5LiVyD0NLOdUx5mbpc5lLc1V43pUPzpMRnR+NDs3hrWTCg7H24yDI76y3G8/wS29hNf
	 zknmJU9Njd/Q/7Awy1D1fW3u9XzAl5xZGFPwQxDcdgh0g3XxfBOCGwW1HmhkQod+xHuJB
	 WTn2WYNRBC2Zm/KmrTUonI1m+N0rrb5q9OKOYInwv171MqH28ZwHEHiXRP+tlLDg92w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594151;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ytmngqyWiuXVzP/YLHI+Sxv5dP+izu3qR4CraDuRrXo=;
	b=KPAYO1KIcZQXdpSrSl899bRIlaCAeGSFQAo5w2AKz8j8QiXlHreaeE9or3KOJRRzbYc2
	 lJbcOXrgSe0WjodwGYou+t/xwp27KFsxNBLLIY67wik7DDm4cNz3RLJoku/ZpIdChMKbG
	 Tm+9LSjknuie9qrGdMapsIGNG/WEZMZhwdHiIOQHbKZTyo+ZaKz9khvpnyk3GQ97JQuVA
	 5f7eKg7+chYhxHNRZ1XP4g+7hP4+LGkt6uBPrZA3XpmcLsHuiJvUX3tDdNfHy/SGLYlBN
	 qVX2dx2dbCNGylNBJtLsgrUTLNyVbxLOstvneC3+3Psl+ebmrpiD6T5kOcMReV3ScSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAI+ayJO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D729C606A321
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 21:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAI+ayJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73F611F00A13
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 21:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594151;
	bh=ytmngqyWiuXVzP/YLHI+Sxv5dP+izu3qR4CraDuRrXo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RAI+ayJOOkeMZST9F2k4Tpd8wV1Rdfb1s//rEDY73XCmibeNdzabVTRbC+RWAQ1NA
	 GaNwP+LSddii/ZKROFmPxWQp8YOy/DOnaf4Ui6tgSB7HUvmqN2RCq+AujiFokaKjSa
	 9F3g6HWJoVETvE3DrPO+6mFRRR0SU5dAgawnW/qqq3pIxaZmi64rTmREyeXNMIq8kq
	 o7WZntVQ54LY9CBBQ34z80V2af6kiAfR9IMClgfP3JcBb0lDTpZyE+nXt4HIE60cjQ
	 CfXBEQlT12md1FXwBbq3Qot91SeXIwsxCLcnH9S3zTCDEEs64HhmcCssAebY0RF5qD
	 4hydDKj1jgl0w==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c1a3374400so2070700e87.2
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 13:55:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFTWxPmcsFAv1SOh5qnaSJMYUt3a3itMGpFpKmriEELrz9u+xOF4467W9DTbFrz30BDjr+BxtiLM2Cqkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE47p4TUtBbKzTXkrQgA/8S2VQX/40AA6X7pz5bVwgNbEpb1b8H
	0f15ZCv68sEUvoWBkmH98H7+zXIqW+CmjquVYQPXvauSksoLzrWH4HPzF5A03uUChhHG0gTja1u
	sWUK7u+EhUcIB2hGVZxiGiwbKqiQdMJc=
X-Received: by 2002:a05:6512:2381:b0:5c3:9ff8:3eb4 with SMTP id
 2adb3069b0e04-5c39ff83fb8mr162078e87.41.1796594149890; Sun, 06 Dec 2026
 13:55:49 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me> <20261206-btrfs-dio-cow-rewrite-v2-3-0cf467e5a845@proton.me>
In-Reply-To: <20261206-btrfs-dio-cow-rewrite-v2-3-0cf467e5a845@proton.me>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 6 Dec 2026 21:55:13 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4k_f1S5rgiUhv1TGX2eQuM=pii9yBAtu-cpbObqvgkmQ@mail.gmail.com>
X-Gm-Features: Aa3M54rKpTOECJRmTJ_4nl63Qa61du4LieJbWVjePUHmjocPzzYHZoxe6GLA55k
Message-ID: <CAL3q7H4k_f1S5rgiUhv1TGX2eQuM=pii9yBAtu-cpbObqvgkmQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] btrfs: test a shrinking truncate close to the
 qgroup limit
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
> If a shrinking truncate fails with EDQUOT after the ordered extent of
> the dirty block at the new EOF has lowered disk_i_size, file extent
> items past the new EOF stay in place. A later write past EOF then makes
> btrfs check report "nbytes wrong". The test truncates one file per
> qgroup headroom from 0 to 192 KiB, writes past the new EOF, and lets
> the fsck at the end check the byte counts.
>
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>  tests/btrfs/368     | 65 +++++++++++++++++++++++++++++++++++++++++++++++=
++++++
>  tests/btrfs/368.out |  2 ++
>  2 files changed, 67 insertions(+)
>
> diff --git a/tests/btrfs/368 b/tests/btrfs/368
> new file mode 100755
> index 00000000..2356d4f4
> --- /dev/null
> +++ b/tests/btrfs/368
> @@ -0,0 +1,65 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Ernest Borowski.  All Rights Reserved.
> +#
> +# FS QA Test 368
> +#
> +# Test that a shrinking truncate close to the qgroup limit keeps the num=
ber
> +# of bytes used by the file right. The truncate used to fail with EDQUOT
> +# after the ordered extent of the dirty block at the new EOF had lowered
> +# disk_i_size to the new size, which left the file extent items past the
> +# new EOF in place. A later write past EOF then added its length to the
> +# inode's byte count without subtracting the extents it replaced, and
> +# "btrfs check" reported "nbytes wrong".
> +#
> +. ./common/preamble
> +_begin_fstest auto quick qgroup limit
> +
> +. ./common/filter
> +
> +_require_scratch
> +_require_qgroup_rescan
> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +       "btrfs: do not enforce qgroup limits on truncate transactions"
> +
> +_scratch_mkfs >> "$seqres.full" 2>&1 || _fail "mkfs failed"
> +_scratch_mount
> +blksz=3D$(_get_block_size "$SCRATCH_MNT")
> +$BTRFS_UTIL_PROG quota enable "$SCRATCH_MNT" >> "$seqres.full"
> +_qgroup_rescan "$SCRATCH_MNT" >> "$seqres.full"
> +
> +old_size=3D$((64 * blksz))
> +# Inside a block, so that the truncate writes that block back first.
> +new_size=3D$((24 * blksz + 2160))
> +
> +# The truncate fails only when the qgroup headroom fits the write of the
> +# block at the new EOF but not the truncate's transaction, a window that
> +# depends on the node size: try every headroom up to 192 KiB, each on it=
s
> +# own file.
> +for ((headroom =3D 0; headroom <=3D 196608; headroom +=3D 4096)); do
> +       f=3D$SCRATCH_MNT/file.$headroom
> +       $XFS_IO_PROG -f -c "pwrite -S 0xcd 0 $old_size" -c fsync "$f" \
> +               >> "$seqres.full"
> +       sync
> +       rfer=3D$($BTRFS_UTIL_PROG qgroup show --raw "$SCRATCH_MNT" |
> +               awk '$1 =3D=3D "0/5" { print $2 }')

Use $AWK_PROG instead of calling awk directly please.

And Sashiko has review comment too.


> +       $BTRFS_UTIL_PROG qgroup limit $((rfer + headroom)) 0/5 "$SCRATCH_=
MNT"
> +       # Errors are expected here: either step can hit the limit.
> +       {
> +               $XFS_IO_PROG -c "pwrite -S 0xef $((new_size / blksz * blk=
sz)) $blksz" "$f"
> +               $XFS_IO_PROG -c "truncate $new_size" "$f"
> +       } >> "$seqres.full" 2>&1
> +       echo "headroom $headroom: size $(stat -c %s "$f")" >> "$seqres.fu=
ll"
> +       $BTRFS_UTIL_PROG qgroup limit none 0/5 "$SCRATCH_MNT"
> +       # A write past the new EOF, over the old extents if they are stil=
l
> +       # there.
> +       size=3D$(stat -c %s "$f")
> +       $XFS_IO_PROG -c "pwrite -S 0x11 $(((size + blksz - 1) / blksz * b=
lksz)) 1M" \
> +               -c fsync "$f" >> "$seqres.full"
> +done
> +
> +# The fsck at the end of the test checks the files' byte counts.
> +echo "Silence is golden"
> +status=3D0
> +exit
> diff --git a/tests/btrfs/368.out b/tests/btrfs/368.out
> new file mode 100644
> index 00000000..57f74658
> --- /dev/null
> +++ b/tests/btrfs/368.out
> @@ -0,0 +1,2 @@
> +QA output created by 368
> +Silence is golden
>
> --
> 2.56.1
>
>
>
