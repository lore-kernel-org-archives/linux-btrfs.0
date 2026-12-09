Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822700;
	b=eE+n4BzLhOXVXS3aMcfNhmaZF/XacbMoREUzW9FhL4U8MPnEZ5tsYUHgZGB4RPTOQ/uM
	 FHgnB9nUQXyAdRi6ATsEFT+3LYUlouaA8X0YhUoCSJO5weROF4qHGp40+VB2BOoyNBvmt
	 SSReObRzl9FU3ORWhzHzMl+aYN2K6zmezbalet6NQRn5HB3dw/KvvKwYS2VCeBnAEDWOU
	 nzpu9AbwzaDOnCPMSJ2O/nKrTdtk0Wa2CgWfozLhp2fAOP0mlAUTPZYPgRLqTjsXidkn5
	 5X+xMw1T2ZTIYvWAObIqWwwxW9HbSLJvT7Ri9clnTtgE+QBB4m+HT5sj+0iT8ylSEWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822700;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V8i+sigocVfbemB8QzAO5/bY0FqBMjuR7Thovt8fdEw=;
	b=fRPEtrCvCRUdzav4ic9aCOXTArJd8lajMM7Gbt2x2Oj1QdQxD1/om5rhWrC0vYQW9qH1
	 oJWDHsqPOvS17GCVdM75PdMzr/+E7cBnB/pHX3ECfBk94KIXZy6YlVnvJ7Ym9diiZYQUp
	 Ueo+9RAGR4/PFZXyiEgQNh58Okig1LWGtNf87iMzyHwgQPVLC1XoNxlNAx3MNjqGTjjMC
	 UPTUvb84CjnOw8tf2ZITos49iz+mGdnLU9JhmfNGe74IShIaRlGE7zfcP4qXOhLuY7+It
	 tBVdU+jI+bzs950mpfMPSBmjlnpLGIrfvfyFNCn7ypSrZq4o5nxZboqmo5FbFUBWJzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jh+kRhDG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E297B606A32F
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 13:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jh+kRhDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1AF1F00A06
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 13:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822699;
	bh=V8i+sigocVfbemB8QzAO5/bY0FqBMjuR7Thovt8fdEw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jh+kRhDGIyXhqGQZr2e+Y7+qozNLS4Spd1SSpLP6Dri5t0UwRVt8kkwJMoyrjRQ5y
	 CZ1U40LdCjPqsqYOfSxZi/uA8Yt1/Zb6Bg3BVqpEN4pc0FwKQXYUhJI/eNA8oefqHW
	 BDV3M7yct84w15sG4Atm87NbWZCGOtzSHXz6Mj5YJaZ8424U4ko2GRGK8UE3BtcBdw
	 iuPqqxwGZlr4pp7t6oiHdMsxyvWYMYnE9Ske161CS6hL4ac5BiA7CwRHG3X5fPyAdS
	 /iTJM1/r5SqGN1g7PU+sjPh6Z2G9nxKVlWDAmmqkfM2klxg9AMDJFqNE9mdugXxciV
	 9QqvKlSPak/NQ==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso800632e87.0
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 05:24:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEDaUtgGQAc0sbGyB/Z1qZvFZH7kiot1faBZ/4fiUcCoyCrQ8gB01K4WUj3u08R0PKxgd1Gd6i1T2UFNQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbmp/XA+46wJ/IWqoARK1lGKkjuiyUMy3bbDoAaIGnnxqSmCcm
	TalTI9FkkTaUwqTB/k4nJLFz5RyM5DzRQM5RHoSV0l3Brjz++JnZdiFLoal/xTDZs7JMSVKPB4P
	zB8p9O8Uyk4RIE0WlWVrYEpr8lJR4fJc=
X-Received: by 2002:a05:6512:308e:b0:5c3:a38e:cb03 with SMTP id
 2adb3069b0e04-5c3b4bb2d5bmr701445e87.18.1796822697953; Wed, 09 Dec 2026
 05:24:57 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn> <20261208195746503ELuv9mAP0O4BIZSHwMmVi@zte.com.cn>
In-Reply-To: <20261208195746503ELuv9mAP0O4BIZSHwMmVi@zte.com.cn>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 9 Dec 2026 13:24:21 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4c-+=rSWdZCw9pyCA2QZojYLykvSijX1_e9-Dhf6xmbQ@mail.gmail.com>
X-Gm-Features: Aa3M54qrWLW7j3Q-8abInQ1SbbZhCow5FO635_TTV0LYrSlhNZG3hnlKvmhoBeo
Message-ID: <CAL3q7H4c-+=rSWdZCw9pyCA2QZojYLykvSijX1_e9-Dhf6xmbQ@mail.gmail.com>
Subject: Re: [PATCH 4/4] btrfs: return success when the waited subvolume is gone
To: shao.mingyin@zte.com.cn
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, neelx@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:57=E2=80=AFAM <shao.mingyin@zte.com.cn> wrote:
>
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> BTRFS_IOC_SUBVOL_SYNC_WAIT with BTRFS_SUBVOL_SYNC_WAIT_FOR_ONE is meant
> to block until the cleaner drops the deleted subvolume and then report
> success, with the waited subvolume id copied back to user space.  The
> branch that does that checks `wait_for_deletion && refs =3D=3D -1`, which
> can never be true: `refs` is initialized to -1 and only set when the
> root is found in fs_roots_radix, and the `!root` case returns -ENOENT
> before the check is reached.  When the root is found, `refs` holds the
> value from btrfs_root_refs() and a subvolume queued for cleaning has
> refs =3D=3D 0, never -1.
>
> As a result the ioctl returns -ENOENT after the cleaner is done, which
> is indistinguishable from a subvolume id that never existed.  This
> breaks the main use case of the ioctl: backup applications delete a
> subvolume, wait for the cleaning to finish and check the freed space;
> they get an error instead of success and cannot tell a completed wait
> from an invalid id.
>
> Return success when the waited subvolume is gone, and keep returning
> -ENOENT for an id that does not exist when no wait was started.
>
> Fixes: 6c83d153ed86 ("btrfs: add new ioctl to wait for cleaned subvolumes=
")
> Cc: stable@vger.kernel.org # 6.13+
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

I will push this to the for-next branch soon, thanks.

> ---
> Tested on QEMU x86_64 (TCG, 1 GiB, 2 vCPU, panic=3D-1) with a 2 GiB btrfs
> image created by mkfs.btrfs 5.4.1, using a static init as PID 1 that
> creates a subvolume, fills it with 8000 small files so that the cleaner
> has work to do, deletes the subvolume and immediately calls
> BTRFS_IOC_SUBVOL_SYNC_WAIT with BTRFS_SUBVOL_SYNC_WAIT_FOR_ONE:
>
>   base:  waited 32.7 s for the cleaner, then ret=3D-1 errno=3DENOENT
>   fixed: waited 31.7 s for the cleaner, then ret=3D0
>
> The elapsed time is spent inside the ioctl (1 s poll interval), so both
> runs did reach the waited-then-gone path; the subvolume id and the payloa=
d
> were identical in both runs, each run used a fresh image created the same
> way.
>
>  fs/btrfs/ioctl.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
>
> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> index 570f794..8f2a32d 100644
> --- a/fs/btrfs/ioctl.c
> +++ b/fs/btrfs/ioctl.c
> @@ -5177,20 +5177,23 @@ static int btrfs_ioctl_subvol_sync(struct btrfs_f=
s_info *fs_info, void __user *a
>                 up_read(&fs_info->subvol_sem);
>
>                 /* Subvolume does not exist. */
> -               if (!root)
> -                       return -ENOENT;
> -
> -               /* Subvolume not deleted at all. */
> -               if (refs > 0)
> -                       return -EEXIST;
> -               /* We've waited and now the subvolume is gone. */
> -               if (wait_for_deletion && refs =3D=3D -1) {
> -                       /* Return the one we waited for as the last one. =
*/
> +               if (!root) {
> +                       if (!wait_for_deletion)
> +                               return -ENOENT;
> +                       /*
> +                        * We've waited for the cleaner and the subvolume=
 is
> +                        * gone now.  Return the one we waited for as the=
 last
> +                        * one.
> +                        */
>                         if (copy_to_user(argp, &args, sizeof(args)))
>                                 return -EFAULT;
>                         return 0;
>                 }
>
> +               /* Subvolume not deleted at all. */
> +               if (refs > 0)
> +                       return -EEXIST;
> +
>                 /* Subvolume not found on the first try (deleted or never=
 existed). */
>                 if (refs =3D=3D -1)
>                         return -ENOENT;
> --
> 2.27.0
>
