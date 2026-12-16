Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447134;
	b=JBENsHY+YnlZpneArfs9DMoN65Rgjyg5Iphjnul0uZOUtg3zIGIQE7S9edD53GHhH2b3
	 rQEIshq3waLCytRY3qs4yQFDwVqhorNwRU6OSKFqxDf20P+QnEdLLISGM1aP/Kt/+qecB
	 29NsUhm9Hdzaj1LgJ9W3d6y/CITNIvtNtnzpryxVMxU3/IIILGFWGXJq7Zrv4bckiSiPT
	 +7OwFw7MAYVlnMy/q7H/8ih2ujSBhS2VyNzUnWaGrXLz8eKyuPMbTCCZF2GvpfnQxjzg+
	 ZhT+kMmAQZXltawDqUvz4hcx2ww6GW2XkGYiaEklEeo6m2QU4zHpdHp0i2K/XN0cy0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447134;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uQONaEOYL+6yXRDELs4coYXCiU/uq4H5tl3IaLLN6sY=;
	b=cD+Wch5gdvGSrjIprN9KIFbmQ8S8OwrUZ/CRQLHsypGZRxIEqqth9lUTZmJyuxl66h+w
	 FiT6BZLPm2QiB5y7Fwx4Njkk9/FYGbK7LdUNRZFmVEasMV+FfpeIxVcGE5/B0s060Ptk8
	 PT3n10YvOVtIDpq+zZEBYAINm+YMAHBhH0x5AaGcCMucHhZo9+Lhv5Evi6Y0NFTlilHMH
	 e4gJ1g5tdOGTmBSl0gYWuY6nS5/YHrIk8jAxyrsDlB3X4iE5RSs/SB9mFfitz8CwgLsO8
	 irzkizehKQvzvGxKdjFpbFC49p0ci1/UMp0qtWagRYBOqhA36fC/DS178sLGco3KVUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuoiUQ+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F5E606A321
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 18:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuoiUQ+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5E51F0156D
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 18:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447133;
	bh=uQONaEOYL+6yXRDELs4coYXCiU/uq4H5tl3IaLLN6sY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nuoiUQ+NvRWs6WQgw5PTEphhpWzIPhh1gCJl+Oug18C5d6hiLA+/Sw6zSxzUHhINY
	 DvHEb+M7tXK7Hkms4FCrWkoEJqbmqG18s026L8L++f3600RjkDVeVtlsetvf3eJp3K
	 K2Xnj75ANagJcuo6ulI6aQS5r5Ad0HVW6flvJkl2qlHnF7nyPTNskV5wMMyzGcYDT2
	 bhcwl5rCioj4fZ+Iwm9W9LPLbR9Tum7IgbgRxoDuEvRvGz9T/f9SYq4QOphZdEtOLq
	 vCqwAsVBFcRnIfYtw8QwPTXbn1QpUxGn2sz01NSD/0xwbEM8OhPkiW/aXWgbzclpX3
	 DvNo6jVXct8aA==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c54aa00e9bso1324926e87.0
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 10:52:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEd/++tvreIlGSM6lUCKS8lhhtEclGESpV7Pynfewj/QXUCQScvci8QpV9il9W5LgVHi1R4nz/2ZOxjbg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3iIltT35UrW88iLXeJr9RyoGX9b26sECREHapAePOKHCLAsZh
	M0iytVLr5VUVycWzJVrx3JGg2BNzvyM3aEsyqBM+eDbcn+fdrvT8d6eou2OSpvh4dBGOxZ2XDFZ
	7TCgMk7BJ0GOo7Y1d9q+0FDaWcQTXHJc=
X-Received: by 2002:a05:6512:b84:b0:5c3:9d88:4745 with SMTP id
 2adb3069b0e04-5c54c00704amr1110203e87.67.1797447132035; Wed, 16 Dec 2026
 10:52:12 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216141343.1552280-1-usama.arif@linux.dev>
In-Reply-To: <20261216141343.1552280-1-usama.arif@linux.dev>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 16 Dec 2026 18:51:35 +0000
X-Gmail-Original-Message-ID: <CAL3q7H7+8LTP3bXUW4KJcto3CuQaYxVL-zZHwYV8Kt5nG0LX2Q@mail.gmail.com>
X-Gm-Features: Aa3M54pe_RQyfcgeucZFRecmXAhczFb6Gp93GR4kl670FQmsgiOBFpuHcORUpnU
Message-ID: <CAL3q7H7+8LTP3bXUW4KJcto3CuQaYxVL-zZHwYV8Kt5nG0LX2Q@mail.gmail.com>
Subject: Re: [PATCH] btrfs: keep the blkcg association of mirrored write clones
To: Usama Arif <usama.arif@linux.dev>
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, mason@kernel.org, 
	wqu@suse.com, johannes.thumshirn@wdc.com, boris@bur.io, josef@toxicpanda.com, 
	tj@kernel.org, loemra.dev@gmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:16=E2=80=AFPM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> btrfs_submit_mirrored_bio() writes the last mirror with the original bio
> and every other mirror with a clone from bio_alloc_clone(NULL, ...).
> __bio_clone() copies the blkcg association only to a clone that has a
> bdev, so bio_set_dev() later associates these clones with the blkcg of
> the submitting task instead of the one wbc_init_bio() gave the original.
>
> The copies of one write are thus charged to different cgroups whenever
> the data is written back from outside the cgroup that owns it.  When the
> flusher writes back a cgroup's data on DUP, RAID1* or RAID10, only the
> last copy is charged to that cgroup and the others go to the root
> cgroup.  On DUP the cgroup pays for half of its writes, and io.max,
> io.latency and iocost on a device holding one of the other copies of a
> RAID1* or RAID10 chunk do not see them at all.  Data submitted by the
> async compression workers is not affected, as they attach themselves to
> the owner's blkcg.
>
> Tree blocks are split the other way round: they belong to the root
> cgroup, but when a task writes them from fsync or a transaction commit,
> the copies other than the last are charged to that task.
>
> Pass the bdev of the target device, as was done before the clone lost
> it, so that every copy inherits the association of the original bio.
> stripes[].dev is never NULL, and btrfs_submit_dev_bio() still fails the
> clone when the device is missing.  All copies of a tree block now go to
> the root cgroup, as with single-copy metadata: 2000 4 KiB fsyncs from
> one cgroup on -m dup were charged 151 MiB before and 16 MiB after.
>
> In a VM with mkfs.btrfs -d dup and io.max wbps=3D32MiB/s on the writer's
> cgroup, syncing 64 MiB of its dirty data from the root cgroup (128 MiB
> on the device) took 2.0 s before and 4.0 s after.
>
> Fixes: c3a62baf21ad ("btrfs: use chained bios when cloning")
> CC: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Looks good.
I will push it to the for-next branch on github, thanks.

> ---
>  fs/btrfs/bio.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
> index afff5811c8fc58..9928d203772f68 100644
> --- a/fs/btrfs/bio.c
> +++ b/fs/btrfs/bio.c
> @@ -507,6 +507,7 @@ static void btrfs_submit_mirrored_bio(struct btrfs_io=
_context *bioc, int dev_nr)
>  {
>         struct bio *orig_bio =3D bioc->orig_bio, *bio;
>         struct btrfs_bio *orig_bbio =3D btrfs_bio(orig_bio);
> +       struct btrfs_device *dev =3D bioc->stripes[dev_nr].dev;
>
>         ASSERT(bio_op(orig_bio) !=3D REQ_OP_READ);
>
> @@ -515,11 +516,13 @@ static void btrfs_submit_mirrored_bio(struct btrfs_=
io_context *bioc, int dev_nr)
>                 bio =3D orig_bio;
>                 bio->bi_end_io =3D btrfs_orig_write_end_io;
>         } else {
> -               /* We need to use endio_work to run end_io in task contex=
t. */
> -               bio =3D bio_alloc_clone(NULL, orig_bio, GFP_NOFS, &btrfs_=
bioset);
> +               /* Only a clone with a bdev inherits the blkcg of orig_bi=
o. */
> +               bio =3D bio_alloc_clone(dev->bdev, orig_bio, GFP_NOFS,
> +                                     &btrfs_bioset);
>                 bio_inc_remaining(orig_bio);
>                 btrfs_bio_init(btrfs_bio(bio), orig_bbio->inode,
>                                orig_bbio->file_offset, NULL, NULL);
> +               /* We need to use endio_work to run end_io in task contex=
t. */
>                 bio->bi_end_io =3D btrfs_clone_write_end_io;
>         }
>
> @@ -527,7 +530,7 @@ static void btrfs_submit_mirrored_bio(struct btrfs_io=
_context *bioc, int dev_nr)
>         bio->bi_iter.bi_sector =3D bioc->stripes[dev_nr].physical >> SECT=
OR_SHIFT;
>         bioc->stripes[dev_nr].bioc =3D bioc;
>         bioc->size =3D bio->bi_iter.bi_size;
> -       btrfs_submit_dev_bio(bioc->stripes[dev_nr].dev, bio);
> +       btrfs_submit_dev_bio(dev, bio);
>  }
>
>  static void btrfs_submit_bio(struct bio *bio, struct btrfs_io_context *b=
ioc,
> --
> 2.53.1-Meta
>
>
