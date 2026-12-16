Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456368;
	b=d1gOjCqY8IzOiByNmnMj6f+kjuCz1ishSsbSHPsO/oZCfzwc4Qe4BhHZcX/+/Ue/yEPV
	 +aFKCGcX2zxTndLBwqWFGQqgElfpfdsuXC9BvgeMN90fRGVVXJOswrG0weETdn56t+aXP
	 Vsv51lGfldUbhZJR/buN6zg8YBSP0C3Ccdo57lMg461voUovxkLByN3CzrAz1WmWf6u1i
	 INgM++fsXw6EGmIWRs8ck9+kkjcMtSXR9A6fY97Yn3B3LL7e72hqQTY/Cef9z1kr27E0B
	 9NwZQ8v5MwK4G3RKWO/WoL4FiRDqeOlcgj1C3S/TLnwHRteq8W2AJGTddx87ITa2mNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456368;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ml0du0GvmskfWsokHgKkkZl1LV84Ha13zf4RnuTaoBA=;
	b=Fi8nQIwxR7CPjcXIBOOdeeTiVHRMSzKWZPrdH4gdWOYuSYIWcNE6rrLrcv8HCfoRYU5F
	 ZBRbHTgCYuNXtxYfCNb/WltSGKmIA/ngrLj2KEMisRnWGNvH+LUvQvpyriyw6+zelDGPt
	 VR3TWi30Go94YIVXuqquCTIrN10yRzPgVgfgMOeAHnnqm6zOSDjM4fZawRgvD0fdvMRT8
	 B29SxZvlMlmd0rqDnUiMXDCrCxFWtG32lb77IwJ/yO1YpxdKuwHYJLfVFpCyTSElfoIVx
	 3+wjZmstjaO47pcvo8b7D67k+eNWMgskpagq8sJsQ9B79YpwI6veezLqNqBxf3dY1Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRImatob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8AE2606A338
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 21:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRImatob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C55E1F0156B
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 21:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456368;
	bh=ml0du0GvmskfWsokHgKkkZl1LV84Ha13zf4RnuTaoBA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TRImatobV3ao0VvooLiLVeHccR1349OOb5gfNRDVP3pYJrcuZu8itLsp7M4FWmv8t
	 B3AC9z84uh+Ptz060cQQXx3kRMxbM6OPXCXajeobfZcQgCj61IJ25HAk2GUwTAtLrh
	 mOGwzYrv41GOODREjTSVrrCvoQQhdF5S53YffW8d9YkXx7kNWvW7gFrb86vifaRwEd
	 U9dlDFrm9evpr4/Nprw3w1QLFi6LiNwqAo4vrZg5T9ySboCpzZoY55awZZ95+4Ps2m
	 Gtm/aAHOhWzI2NFMyW3aQz5UWB9/bv5VDPxpl46zVuG7Uk4mH5up/jXu+diW4WZ3a8
	 3yczw4utXLcMQ==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso1058481fa.1
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 13:26:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHsMzq+DEUZvE08qKyM9/cKray9I08HD7EsMdANVGevKuJmZSHZZfmgIXJNzYYQXsxDlHHJUBj+/qeoow==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCgKfubCbqUmSm8fB4BUDSxD5J7FpoQa0grvaZgwSRwdototeO
	fUS6pEYfc6/w0TfIuNqZcwKkARmFCSEBbzXpy62jnv3U2GLpS8S5EVHOhos6G5hg6PTlxtlSTQp
	2C1TvUaVBIwPiDYqJGm5JmDHfrRt3wXw=
X-Received: by 2002:a05:651c:b10:b0:3b0:40af:b701 with SMTP id
 38308e7fff4ca-3ba052847demr10684501fa.1.1797456366752; Wed, 16 Dec 2026
 13:26:06 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216141343.1552280-1-usama.arif@linux.dev> <8857bf29-0d34-4e87-9b63-53f4941a1700@suse.com>
In-Reply-To: <8857bf29-0d34-4e87-9b63-53f4941a1700@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 16 Dec 2026 21:25:30 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4_ACeiWNVP5n8egJKSXjdowB+ZzdH4JQep7gmuvKkVSA@mail.gmail.com>
X-Gm-Features: Aa3M54ov5DikYgYmQqyV5JkqMRxiF9HJMgFQTjL5ZLppbAmZXy-9DfYCotndJEc
Message-ID: <CAL3q7H4_ACeiWNVP5n8egJKSXjdowB+ZzdH4JQep7gmuvKkVSA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: keep the blkcg association of mirrored write clones
To: Qu Wenruo <wqu@suse.com>
Cc: Usama Arif <usama.arif@linux.dev>, dsterba@suse.com, linux-btrfs@vger.kernel.org, 
	mason@kernel.org, johannes.thumshirn@wdc.com, boris@bur.io, 
	josef@toxicpanda.com, tj@kernel.org, loemra.dev@gmail.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:21=E2=80=AFPM Qu Wenruo <wqu@suse.com> wrote:
>
>
>
> =E5=9C=A8 2026/12/17 00:43, Usama Arif =E5=86=99=E9=81=93:
> > btrfs_submit_mirrored_bio() writes the last mirror with the original bi=
o
> > and every other mirror with a clone from bio_alloc_clone(NULL, ...).
> > __bio_clone() copies the blkcg association only to a clone that has a
> > bdev, so bio_set_dev() later associates these clones with the blkcg of
> > the submitting task instead of the one wbc_init_bio() gave the original=
.
> >
> > The copies of one write are thus charged to different cgroups whenever
> > the data is written back from outside the cgroup that owns it.  When th=
e
> > flusher writes back a cgroup's data on DUP, RAID1* or RAID10, only the
> > last copy is charged to that cgroup and the others go to the root
> > cgroup.  On DUP the cgroup pays for half of its writes, and io.max,
> > io.latency and iocost on a device holding one of the other copies of a
> > RAID1* or RAID10 chunk do not see them at all.  Data submitted by the
> > async compression workers is not affected, as they attach themselves to
> > the owner's blkcg.
> >
> > Tree blocks are split the other way round: they belong to the root
> > cgroup, but when a task writes them from fsync or a transaction commit,
> > the copies other than the last are charged to that task.
> >
> > Pass the bdev of the target device, as was done before the clone lost
> > it, so that every copy inherits the association of the original bio.
> > stripes[].dev is never NULL, and btrfs_submit_dev_bio() still fails the
> > clone when the device is missing.  All copies of a tree block now go to
> > the root cgroup, as with single-copy metadata: 2000 4 KiB fsyncs from
> > one cgroup on -m dup were charged 151 MiB before and 16 MiB after.
> >
> > In a VM with mkfs.btrfs -d dup and io.max wbps=3D32MiB/s on the writer'=
s
> > cgroup, syncing 64 MiB of its dirty data from the root cgroup (128 MiB
> > on the device) took 2.0 s before and 4.0 s after.
> >
> > Fixes: c3a62baf21ad ("btrfs: use chained bios when cloning")
> > CC: stable@vger.kernel.org
> > Signed-off-by: Usama Arif <usama.arif@linux.dev>
> > ---
> >   fs/btrfs/bio.c | 9 ++++++---
> >   1 file changed, 6 insertions(+), 3 deletions(-)
> >
> > diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
> > index afff5811c8fc58..9928d203772f68 100644
> > --- a/fs/btrfs/bio.c
> > +++ b/fs/btrfs/bio.c
> > @@ -507,6 +507,7 @@ static void btrfs_submit_mirrored_bio(struct btrfs_=
io_context *bioc, int dev_nr)
> >   {
> >       struct bio *orig_bio =3D bioc->orig_bio, *bio;
> >       struct btrfs_bio *orig_bbio =3D btrfs_bio(orig_bio);
> > +     struct btrfs_device *dev =3D bioc->stripes[dev_nr].dev;
> >
> >       ASSERT(bio_op(orig_bio) !=3D REQ_OP_READ);
> >
> > @@ -515,11 +516,13 @@ static void btrfs_submit_mirrored_bio(struct btrf=
s_io_context *bioc, int dev_nr)
> >               bio =3D orig_bio;
> >               bio->bi_end_io =3D btrfs_orig_write_end_io;
> >       } else {
> > -             /* We need to use endio_work to run end_io in task contex=
t. */
> > -             bio =3D bio_alloc_clone(NULL, orig_bio, GFP_NOFS, &btrfs_=
bioset);
> > +             /* Only a clone with a bdev inherits the blkcg of orig_bi=
o. */
> > +             bio =3D bio_alloc_clone(dev->bdev, orig_bio, GFP_NOFS,
> > +                                   &btrfs_bioset);
> >               bio_inc_remaining(orig_bio);
> >               btrfs_bio_init(btrfs_bio(bio), orig_bbio->inode,
> >                              orig_bbio->file_offset, NULL, NULL);
> > +             /* We need to use endio_work to run end_io in task contex=
t. */
>
> Is this new comment related?

The comment was just moved to a better place. It was right above
bio_alloc_clone(), but it's related to where the patch is placing it.

>
> Otherwise looks good to me.
>
> Reviewed-by: Qu Wenruo <wqu@suse.com>
>
> I can remove the unrelated comment during merge.
>
> Thanks,
> Qu
>
> >               bio->bi_end_io =3D btrfs_clone_write_end_io;
> >       }
> >
> > @@ -527,7 +530,7 @@ static void btrfs_submit_mirrored_bio(struct btrfs_=
io_context *bioc, int dev_nr)
> >       bio->bi_iter.bi_sector =3D bioc->stripes[dev_nr].physical >> SECT=
OR_SHIFT;
> >       bioc->stripes[dev_nr].bioc =3D bioc;
> >       bioc->size =3D bio->bi_iter.bi_size;
> > -     btrfs_submit_dev_bio(bioc->stripes[dev_nr].dev, bio);
> > +     btrfs_submit_dev_bio(dev, bio);
> >   }
> >
> >   static void btrfs_submit_bio(struct bio *bio, struct btrfs_io_context=
 *bioc,
>
>
