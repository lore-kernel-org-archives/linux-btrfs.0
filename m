Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426809;
	b=fwE1uBWs2dHqWehRnP2fUgRguNf8n+ZA32wMlKjuPGjRPhCEVrpYx5gMeQmeDqOapiNQ
	 cc2l2zToeHwlEergFuqWh2i5i94qR8UBaPHy822eaf5MdO/256caXBwiDgbJ1DpRVAaev
	 r9oxrXhzRMWNcgs+rUAEMTofJqZV4w4q2fjkyNd1bAAGWnhvsS53KamufBhTWuH1fpxSd
	 6JphDw4weQHnIT+Hta3CFUwcqKx6ym15As6gT1KbodgNOuFCmnIYfSc1c39G56N3YeV4/
	 0R/FeGBLsFgpp0zf2UXEfSdfHw9QUey9wKdDgtnaF4jQcgJ19oSgKnOnhXBvUaETDFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426809;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=WSr01ciVBbYZjYV5PE2L1EpJr4MBBiayYzpzFL4ojzw=;
	b=aZcKKQfsM0glsoQcw0eMwQ426xv2inYWzRtIgbAhxkxV9bW+ZlNmnF/yGf7xMmBttLBk
	 Tn3iiPqxbta9rnmFnYIbFpcHPWsxX9Gxu+LQide/t8GFUGNMd3y6Nt+YVn6nY5bznyRx6
	 YziRqMQcf8d89XjOqI6hz+JevDgSWyG4YhDSFk16LP7oJeEgZuVWjdhxJlae4ObUAFEF8
	 7pcldPxWJSQTQI6EeYKbQjxydLxw9S0YJzQJJu4SzHl1w4kSxZRUHZpuiQzsDhq3F+xHS
	 9wJAWaymgD/0H598XXhTsPqYQpqUuixrTaTmhtNgmc/xv8guCgcOCQa9FqrcRJlZhOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zliang.me;
	spf=pass smtp.mailfrom=zliang.me;
	dkim=pass header.d=zliang.me header.i=@zliang.me header.a=rsa-sha256 header.s=protonmail3 header.b=5ZWEX5bx;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F91606A682
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 03:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F91606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zliang.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zliang.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zliang.me header.i=@zliang.me header.a=rsa-sha256 header.s=protonmail3 header.b=5ZWEX5bx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zliang.me;
	s=protonmail3; t=1798426806; x=1798686006;
	bh=WSr01ciVBbYZjYV5PE2L1EpJr4MBBiayYzpzFL4ojzw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=5ZWEX5bxaAy4Ac4AnoqBT6RFL9JjWLWVV9MjDKZ31bcmGuJQHCyL93t6/LS/D9k+J
	 yCSYiWBmOde61qZvme5JO6urr3gfp4CWNyNpUc04Jr4y6AUDik93inK7S7RofC6GAH
	 Sa/W72rhMTgMchVNL6bCBdq0Gy39sb8+tpLj7sJ7SNp2OuIPVEg1oS4XMrS0Wjv0CL
	 4qpNpZOyzcIOxzhYyILzWWN1PQJM3mIQ9xyW2xlnZk77mbr9rG+c3n7YMDfqEy49it
	 wllc3u07vpEQCcrsxo0pqBtC/hicWTpfG/gfhvVZnQs+H/WmvBHL4BGZ0W9mP5DT2E
	 9y00kIbERPwKQ==
Date: Mon, 28 Dec 2026 03:00:01 +0000
To: Luca Stefani <luca.stefani.ge1@gmail.com>
From: zhiwei.liang@zliang.me
Cc: Qu Wenruo <quwenruo.btrfs@gmx.com>, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Robbie Ko <robbieko@synology.com>, Filipe Manana <fdmanana@suse.com>, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org, Qu Wenruo <wqu@suse.com>
Subject: Re: [PATCH 2/2] btrfs: don't report failure when trim is interrupted
Message-ID: <OQk6Lyui0gZ7h6OaPDCGHBSsbM0emXnjGz-mXA0WBZtxGxi0LCKHRxSfyGg-rlhi91iGdjpqWOg1g2PpkFADtAWqJ5fKE_E4DnebOXnsg88=@zliang.me>
In-Reply-To: <CAO0HQ0WMy0zAgSTJMVMLexv00YqJQp1K4e3tu47cSb=et4WkUw@mail.gmail.com>
References: <20261028-b4-btrfs-fitrim-interruption-v1-0-bf5c53738b3a@gmail.com> <20261028-b4-btrfs-fitrim-interruption-v1-2-bf5c53738b3a@gmail.com> <b00f8fc5-89f1-4483-8986-947392837a6b@gmx.com> <CAO0HQ0VfHczGkTb0OOxXf38Cnu3sOufi24652UR0AJ5a7wzoSw@mail.gmail.com> <CAO0HQ0WMy0zAgSTJMVMLexv00YqJQp1K4e3tu47cSb=et4WkUw@mail.gmail.com>
Feedback-ID: 165418692:user:proton
X-Pm-Message-ID: 43eccba1a546bee9aeb4c9b4d4d75603737d86c2
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------66050793edb52c0929d663892119cca53605d6a78cd71dcb5b7e53af99e19da3"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------66050793edb52c0929d663892119cca53605d6a78cd71dcb5b7e53af99e19da3
Content-Type: multipart/mixed;
	boundary="18f4e56ff18e3026_acf750545041fdce_4b9d2f1069ff0416"


--18f4e56ff18e3026_acf750545041fdce_4b9d2f1069ff0416
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi team, I still wish we can get a fix of this issue into kernel. Any plan? =
Thanks!

-------- Original Message --------
On Thursday, 11/26/26 at 06:18 Luca Stefani <luca.stefani.ge1@gmail.com> wro=
te:
Sorry to ping, is this getting tracked somewhere?
It's not an important fix, but one nonetheless :)

On Thu, 29 Oct 2026 at 09:56, Luca Stefani <luca.stefani.ge1@gmail.com> wrot=
e:
>
> On Wed, 28 Oct 2026 at 22:07, Qu Wenruo <quwenruo.btrfs@gmx.com> wrote:
> >
> >
> >
> > =E5=9C=A8 2026/10/29 04:25, Luca Stefani via B4 Relay =E5=86=99=E9=81=93=
:
> > > From: Luca Stefani <luca.stefani.ge1@gmail.com>
> > >
> > > Treat cancellation as a successful partial trim as ext4 and XFS do.
> > >
> > > Reported-by: Zhiwei Liang <zhiwei.liang@zliang.me>
> > > Closes: https://lore.kernel.org/20261028-btrfs-fitrim-freezer-v1-1-0ad=
1d58aa94d@zliang.me/
> >
> > In fact you should use Link tag here, for the original patch as a
> > report. Not Closes tag.
> I think that was my original intention, but I mixed up the patches.
> >
> > Otherwise looks good to me.
> >
> > I can change the tags at merge time, so you don't need to resend the
> > series, unless there are other reviews that requires code changes.
> Thanks! Will fix them up in case.
> >
> > Thanks,
> > Qu
> >
> > > Suggested-by: Qu Wenruo <wqu@suse.com>
> > > Signed-off-by: Luca Stefani <luca.stefani.ge1@gmail.com>
> > > ---
> > >   fs/btrfs/extent-tree.c | 5 ++---
> > >   1 file changed, 2 insertions(+), 3 deletions(-)
> > >
> > > diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
> > > index 242db255cf1c..90e581c29609 100644
> > > --- a/fs/btrfs/extent-tree.c
> > > +++ b/fs/btrfs/extent-tree.c
> > > @@ -6926,7 +6926,7 @@ int btrfs_trim_fs(struct btrfs_fs_info *fs_info,=
 struct fstrim_range *range)
> > >                       bg_failed, ERR_PTR(bg_ret));
> > >
> > >       if (ret =3D=3D -ERESTARTSYS || ret =3D=3D -EINTR)
> > > -             return ret;
> > > +             goto out;
> > >
> > >       ret =3D btrfs_trim_free_extents(fs_info, &group_trimmed, &dev_fa=
iled, &dev_ret);
> > >       trimmed +=3D group_trimmed;
> > > @@ -6935,9 +6935,8 @@ int btrfs_trim_fs(struct btrfs_fs_info *fs_info,=
 struct fstrim_range *range)
> > >               btrfs_warn(fs_info,
> > >                       "failed to trim %llu device(s), first error %pe"=
,
> > >                       dev_failed, ERR_PTR(dev_ret));
> > > +out:
> > >       range->len =3D trimmed;
> > > -     if (ret =3D=3D -ERESTARTSYS || ret =3D=3D -EINTR)
> > > -             return ret;
> > >       if (bg_ret)
> > >               return bg_ret;
> > >       return dev_ret;
> > >
> >

--18f4e56ff18e3026_acf750545041fdce_4b9d2f1069ff0416--

--------66050793edb52c0929d663892119cca53605d6a78cd71dcb5b7e53af99e19da3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmswGbQJEDHcSF0sTuj3RRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmcV/Mj/90SJ6KZvkzm11GX2z//px1I1V46jTxX7
z8+erxYhBB7SH24V93YjvuO90THcSF0sTuj3AACh8AEAkS58B9aQnsBHKJgc
Zsz3psBoz8D4lxtVAjjtg5HPERQA/3S/caBs0fS/9x5bmYMbTe/afarScvXy
/kLivvXd1OcL
=Z6+v
-----END PGP SIGNATURE-----


--------66050793edb52c0929d663892119cca53605d6a78cd71dcb5b7e53af99e19da3--

