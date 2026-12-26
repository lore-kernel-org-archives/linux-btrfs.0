Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798282577;
	b=PSRRqNcUG89P5dgOzrqWKo+D1qvaC96reg2mXnRK5yZIz7oE2oV5zxngmOBRz8X/TzNl
	 Fapix1qpTonaNUxbOSYOIz4WALUg9xZ+AxflgVn+YgKRHk0lKBwg1KLcKs7aKptbvyiYe
	 fQ+b61wjgLkchChTTfLI21bnPL5axBYmDXkaYW/ZG+HRCDXW6Ydb+V7MjJPSMYH0/uClP
	 IDxzA32EbRe7IWYXHMPS81GFLUJ2iZ0CZDAQFYw09y+a3U8UTJ15YYVHTpZ4x5lB76XYF
	 ikx4vBichttPauLMJpfaXWyU29nLhe5D7NyIW4TodZ4XdhO49Z2StAxW9ZlGk+qmXRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YAiRjYx7mkOvWMEFkOe5FIdkCF8rOKL1eAPGBygqG38=;
	b=xWAicf3PVrFrvshRfvMejpIRrV5WABy855sGLdCwpJuh/KFEJryc++tcNQJDmF/Kh4Vd
	 JfzEIbx3fFru4eigFykOd0vGq5U09qviYMF9CxgTAvTAJ4YLcnhj0oSDAqjd/EpZQk3Wc
	 FEXFklV+O5XDtO29+ZGlPeitcbCKTHSCgtV38EbLYoTqFYOgQO8IyxMtW9xVuQ0S86rj6
	 0iNmtfQxIpwSmv37sEI8Q9p16Gq/Ht+80aFWonM3c1J2XOY6+7A2M+SH80x8ZZ/H3iFBI
	 44rWnK9JOSrTcjq6uUP9ABd7Lr/OXg7aJdgCqoN0GEZ9qC6SuYlJo3f7vpWEBUzFmiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrWkt9wl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31F3606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 10:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrWkt9wl
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c598f0c533fso557053666b.0
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 02:56:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798282575; cv=none;
        d=google.com; s=arc-20260327;
        b=LwjErmD7SAYFb1L/2H3wq9ZLmhLzqFdIL+P1RnFfGSSWRUZH4hj/FWSiS5a3MNnRrO
         vq74IU2nJGZom8jcSTaY1qkCtcoEtdESaFIo43+43s+SQzm0IrfjRCy0BmSG7QS5GYmI
         LC5+VBB8nkBL+3+QMIlhqw9NOGrt3w+ftg0flfQEfN7vkrNjstLf5jSzYlXKXmydK5Da
         LD1BPi5vvEgbKu9FWgTZuK5hNORbKjcec8Iq7VEqc1ANzZo9DeKLXqmBFPx8qccW3zGY
         Io1F0gQ2TMZm1IneKpzfQk63CJjlYelud+dzbXCL7D3XVOIV+rL6q0DZKq7hkJqUMtg0
         lj1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YAiRjYx7mkOvWMEFkOe5FIdkCF8rOKL1eAPGBygqG38=;
        fh=CEMCdZ54YsJo7Lxn89KfbwfrDuha7noETKGxvhctie4=;
        b=g5fHWAeyfAyWzRfqHnEIzz8ue8pVtX0ArZ3GEkMpvg7Bs9HOFJb+UwkgrRFg8zR0Oa
         5hN+hogHKtE9doHmuBYFj88BvWXCFUuRPFQJSRLSjIVZytqaP9PAZnqER0Te2WRZgodD
         fuMJy6r4Spy9U/1XQGnxvAoY1RmxM8fJ0HUf5TCn1zCvE8xDFgwsPibGjRXFa5/1ddZE
         gt5T84yyhaZPT6VIDTQP3wmtwsiGS8lH7Ghs6+6hQZuOO9ThvCanWBvi5U6YfnQf+xj7
         nUHTWDNgH6oK9CoQc+6ydkA11rMwCr7Fm8jsvilNFwURO347yo1DZmNyCNIb2Exl+yXq
         CEmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798282575; x=1798887375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YAiRjYx7mkOvWMEFkOe5FIdkCF8rOKL1eAPGBygqG38=;
        b=CrWkt9wlUquoWOUZn3cptdQNREJNASCnx+ia7ycDeunu6WBeMbXHM9hzqBIQwj1TSI
         YSeRrwIuv/bgPNrTdKBk4tOKQQmFA4dPa7KmxUOUFB058GCLBcYKH8haEsuXRcRnItwp
         14eRYwm0Jhhp/9Vz+cL0qGP7y/+ZuZmVPHfXFABGrluMRUsxNAlhQRciIcvGka8vVhEx
         p0OM08a0P0awh/d8ZJX0f82DFR/T0iYUykU/IEnH6HbNThz7S2ADU9pDKEQdHol36Fbu
         kpZEy3G89ur00421sDSCqSHp1k/LxKCGTJq5LiviBbUXaebGrEltqUDvu2L8X+aOb9zu
         gvew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282575; x=1798887375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAiRjYx7mkOvWMEFkOe5FIdkCF8rOKL1eAPGBygqG38=;
        b=YpG52CpDwM79M9IXWh9iwfhu0Pvme0/lRyLTEcM+Sgh0eccj4QLx9nwslp2ZNZ+Wpe
         bjhlH9e+Va4QlVqw4Kb2xQimQPT22e3NsOnc9qaFpZPpuevSXkrI1YsltOyrW4aaG1p9
         04N+tx62RBt7unG5/TEPxScZ6FOgbzdlRNZSJFyVPL29P03F4i6cVCRopGd88eYUx9Nd
         FvN6Bkrhw9D3goowhww/r+NFRuWHMr3SSuBA36mRYYWdmGW+WBsSg9vjG9RvZl24uMQi
         aoberu5hc5FHhsGQn/gZ7ftSQlumSPPfqwV6l9rPZOWqr1DGuI/q0uEQeVR9TrKVXuWl
         6ggQ==
X-Forwarded-Encrypted: i=1; AL+hErGyFfplO5GItWFac7vTK0LEOwbSP/tnXHD9PfIT7Ib9gPbHPDZvNXXUSc3p+ojQuBSxW8TQG2hGYU4DAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbIDDCmFLm2LsfcHEmLREH/9vG16DMOXOLS3Lqb4FHMwTwOTKM
	K0SADaiouigf+pac4godLQSBpRRoJWFxzDxNfZZCQdn0US05VfXFpTNtIAv/ol3uSN5exg145GB
	UDB91y0H6dDJ9YdgRjCGUmUGRjOjkoG4=
X-Gm-Gg: AZFdTZf9BDzFo+8NvcrsNE8YxrseIjEj94og8R7OYbQ8YiLpc1CWWZqhDFgT1QtJFHd
	A0Ey9Q55ngSzEOJk74BBXYfqHkiZYXTfGAp6zE2WwaBZJHxnS8buCIqr1ezYxglHE9ByJjU8mj/
	vtB9PYkfQg1Ub2ijXzYD5herX04hxCTBFz4uff0LqcouJgfbLJQXGj2LmCEgaqfXwGL7kBzCtHB
	yeESnZ2Qr/xrgUJDlIHR2G1X1ycrQUpxdWDRbzMB5kQewbBLdFQNigxUI53uyZAMkg4405dJ8Lo
	HQL51sNbMRJ6S65B9yLzhSN1WvQoEDtXR/nUCFvQI8R4hBxfsmRxaAN1WTHQ9/QGSP866Ri75Wu
	W8OZXVQXs0gcx1/CuLLuEu5UYO9LPpQboCKMSzK6F18Q7D5SZQSWCPRiMIjrH3bTlbyJ/ePXivM
	O7rQ==
X-Received: by 2002:a17:907:3e1e:b0:c59:90be:18a4 with SMTP id
 a640c23a62f3a-c59ea5fbdf1mr815120566b.7.1798282574896; Sat, 26 Dec 2026
 02:56:14 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261225010157.404767-1-mizo@atmark-techno.com> <20261225010157.404767-4-mizo@atmark-techno.com>
 <9383fd74-5adc-4c6e-98f2-63a3c26a9856@suse.com>
In-Reply-To: <9383fd74-5adc-4c6e-98f2-63a3c26a9856@suse.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sat, 26 Dec 2026 11:56:03 +0100
X-Gm-Features: Aa3M54oYkqUvTO4w7yrRQMriVJx2HInaGCDjBXEGdWFHjffpJpJOxEo7Beto9Zo
Message-ID: <CAC928HZdR7xCwqp3S8tgttG=DG=5MPHcHZA8W=WFf0C2e5E1AQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] fs: btrfs: limit the total number of symlinks per
 path lookup
To: Qu Wenruo <wqu@suse.com>, Daisuke Mizobuchi <mizo@atmark-techno.com>
Cc: u-boot@lists.u-boot-project.org, kabel@kernel.org, trini@konsulko.com, 
	linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Il giorno ven 25 dic 2026 alle ore 02:17 Qu Wenruo ha scritto:
> =E5=9C=A8 2026/12/25 11:31, Daisuke Mizobuchi =E5=86=99=E9=81=93:
> > U-Boot can resolve a path that Linux rejects with ELOOP when several
> > path components are symlinks. btrfs_lookup_path() passes the remaining
> > limit by value, so each component can use the full allowance again
> > once the previous recursive lookup returns.
> >
> > Share a single counter across all components and recursive calls in
> > each lookup. Decrement it for every symlink followed. This matches
> > how Linux applies MAXSYMLINKS and bounds the work spent following
> > symlinks even when the recursion stays shallow.
> >
> > Suggested-by: Qu Wenruo <wqu@suse.com>
> > Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
> > ---
> > Changes in v2:
> > - New patch to count symlinks across all path components.
> >
> >   fs/btrfs/inode.c | 35 ++++++++++++++++++++++-------------
> >   1 file changed, 22 insertions(+), 13 deletions(-)
> >
> > diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> > index e08c51a534d..345f442dec4 100644
> > --- a/fs/btrfs/inode.c
> > +++ b/fs/btrfs/inode.c
> > @@ -236,14 +236,9 @@ out:
> >       return ret;
> >   }
> >
> > -/*
> > - * Resolve a full path @filename. The start point is @ino of @root.
> > - *
> > - * The result will be filled into @root_ret, @ino_ret and @type_ret.
> > - */
> > -int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *fi=
lename,
> > -                     struct btrfs_root **root_ret, u64 *ino_ret,
> > -                     u8 *type_ret, int symlink_limit)
> > +static int __btrfs_lookup_path(struct btrfs_root *root, u64 ino,
> > +                            const char *filename, struct btrfs_root **=
root_ret,
> > +                            u64 *ino_ret, u8 *type_ret, int *symlink_l=
imit)
> >   {
> >       struct btrfs_fs_info *fs_info =3D root->fs_info;
> >       struct btrfs_root *next_root;
> > @@ -300,12 +295,12 @@ int btrfs_lookup_path(struct btrfs_root *root, u6=
4 ino, const char *filename,
> >                               return PTR_ERR(next_root);
> >                       root =3D next_root;
> >                       ino =3D btrfs_root_dirid(&root->root_item);
> > -             } else if (type =3D=3D BTRFS_FT_SYMLINK && symlink_limit =
>=3D 0) {
> > +             } else if (type =3D=3D BTRFS_FT_SYMLINK && *symlink_limit=
 >=3D 0) {
> >                       /* Child inode is a symlink */
> >
> >                       char *target;
> >
> > -                     if (symlink_limit =3D=3D 0) {
> > +                     if (*symlink_limit =3D=3D 0) {
> >                               error("%s: Too much symlinks!", __func__)=
;
> >                               return -EMLINK;
> >                       }
> > @@ -319,9 +314,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u64=
 ino, const char *filename,
> >                       }
> >                       target[ret] =3D '\0';
> >
> > -                     ret =3D btrfs_lookup_path(root, ino, target, &nex=
t_root,
> > -                                             &next_ino, &next_type,
> > -                                             symlink_limit - 1);
> > +                     (*symlink_limit)--;
> > +                     ret =3D __btrfs_lookup_path(root, ino, target, &n=
ext_root,
> > +                                               &next_ino, &next_type,
> > +                                               symlink_limit);
> >                       free(target);
> >                       if (ret < 0)
> >                               return ret;
> > @@ -349,6 +345,19 @@ next:
> >       return ret;
> >   }
> >
> > +/*
> > + * Resolve a full path @filename. The start point is @ino of @root.
> > + *
> > + * The result will be filled into @root_ret, @ino_ret and @type_ret.
> > + */
> > +int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *fi=
lename,
> > +                   struct btrfs_root **root_ret, u64 *ino_ret,
> > +                   u8 *type_ret, int symlink_limit)
>
> I think you don't need such wrapper, as there are only 5 callers, and
> only 4 of them are real initiators.

The effective initiator is the first non-recursive call to btrfs_lookup_pat=
h(),
and considering that all non-recursive calls to btrfs_lookup_path() use the=
 same
constant values for the second (ino) and seventh (symlink_limit) arguments,=
 I
would drop them from the btrfs_lookup_path() prototype and move them to the
wrapper, thereby keeping it instead. Something like:

int btrfs_lookup_path(struct btrfs_root *root, const char *filename,
        struct btrfs_root **root_ret, u64 *ino_ret, u8 *type_ret)
{
        int symlink_limit =3D 40;
        return __btrfs_lookup_path(root, BTRFS_FIRST_FREE_OBJECTID,
                filename, root_ret, ino_ret, type_ret, &symlink_limit);
}

This makes the interface tighter but tailored to current use cases. If new =
ones
arise, it can be expanded as needed later on. What do you think?

Regards,
Massimo

>
> You can modify those callers to use a local @symlink_limit, and pass the
> address into the newer btrfs_lookup_path().
>
> Otherwise looks good to me.
>
> Thanks,
> Qu
>
> > +{
> > +     return __btrfs_lookup_path(root, ino, filename, root_ret, ino_ret=
,
> > +                                type_ret, &symlink_limit);
> > +}
> > +
> >   /*
> >    * Read out inline extent.
> >    *
>
