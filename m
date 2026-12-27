Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798367943;
	b=wYqKi4BjN06GWyjBY3mOvqOuVtxBm/O+HXupUghKkIhq39ICP6Cd8QXFmKw45hPxvCsM
	 O/u5EpATrNjUPG7USHXFWdvl5rOwmzzv4Kvso6iLArUiIFxxLfijM3iEWlquavAMa8A9C
	 oe4IscIDvkC7sU3XW052jGktdc0hKBC087rIdK5dLn3oPp3KsWRGMqYTL7DjUBr0btz9g
	 tTgNpF3NXnjDohLcvu5rb9pEVBD96GF4hVCTZuIiBhbWagQmeIn2txNhmhxpmNY+G07Yi
	 w8GPJiwEOoTpmeYJj6OCt4HPlJPV2WLJVJ1wwNnhaCfdnCYf5nYO9cYXdOEtccda+Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Zs9SCOposWeHkTbZRBWpIGf2HqAxuiW79q9wqIHoPo=;
	b=x91LWOQhjHIgMI90SR8hl7gyH89R2A0FnsdhOv4Wjh9Iqh62ktMMKslBl76CB9CVUy2S
	 zXazpwm/qRBUiC/QWXIQHdhDWYFSIimmqtsCIc6ZF1I8sZsJ3aifFqrVsQozXoamtCRBm
	 K/+bRkH4uPv+yluxjnH7HTrgVBmYggMl1VuvRhHg6yaT/phn5eD/xfgR+4+xl7fG5nIIc
	 qfLjDq0hGOZP4S2KZSQvULJCmJ0iiurTXn5DvrXnFHSyIM50VYfvE6sjHykr7I98CP2sx
	 g0Bqnra8rdrtPWWbdHWVSbTKxXh6S7GXf0NSt7mTZX4A19p+2JdsPMrLQvKY6Ao8S1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuWBC0R1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042A0606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 10:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuWBC0R1
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c525b413cceso744013966b.1
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 02:39:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798367941; cv=none;
        d=google.com; s=arc-20260327;
        b=X1fN/mpbXRwWW7UppZJnjLk5Zz5yPk6d8JSizyoFabszNfOr/IO8iQovbY2wAekPxj
         fYCczohLj4LXTcAj3p4S6J2ng6MoAyqUIfu16stqGk2GpuzpbBNYVHeXIoBVkTpdV3eG
         v0YnkC2UCcT+EWWeXu0Mpk2qp6xMwFAlKpRXWRwx0zLEGfZzitjWcuxPKZ1TD4mwohD+
         hn9TWnOSS6iX5SC0LwKjvtleDdjEqCIdzeNCMfUnWSQlYq5oLpkdVUDIC8jr4HjizBVo
         E/qbtZjjynt+6UPRhRs9IM6X4IyFSnKXV87W2U5rNNIaWu7ww5Mi8ddInUqUB3QCgYLw
         7Hhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Zs9SCOposWeHkTbZRBWpIGf2HqAxuiW79q9wqIHoPo=;
        fh=hS/axWw+D6QAuWJMGk49u9F7eQfemWDdvBrq6EnoMWM=;
        b=ppeQeqC0xdJuwMELNMtia1ab919SEmifNmU8zk5frNf9KWPxmWYpG3EbhNLtwK3ssO
         M6mcllyrYUapYpf6tdoS2ia41Qn6M8fOhD895SMhVj4eWVIkTh+Yao5MIQukEUyM3bAS
         Tul1kGF/APsv8uPhu9KWDYZgUX/49u5d00pSYBlMeu6n1dhKHHFKpFR28F7NvgW9XluL
         U70LW7iHwcTqj6Wxb+nLjwIAycEIReJwLnkgtskkog3eStoYlGEUwJhKAQgGy7N+3psx
         /YPL3+p3od17+iyDAZxR2TR3PPjU1brr9z1BnugRcRROGkwFvmsl6ZREY1Wy8QHSm47b
         smXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367941; x=1798972741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Zs9SCOposWeHkTbZRBWpIGf2HqAxuiW79q9wqIHoPo=;
        b=AuWBC0R1TBcWF4pTdMS3jh0iA+/iZi1h5cagxc1RQoJaZi4spKh0gN2w13VoyMNLDV
         jm1vB8wjeKmRuEtY0Z8iB/B++L028QsIfci45f3OkKO+IkDu5+pl9xd3AaqKrbR943A3
         qQJA4D6RrxRBD+BfFqpE4QP3m6hNnsO6V5z9exgNpxUz6msPSuxwultSb1sJ7pH0/fP+
         rl7poGFGY+jI3yGRPwkSFi26wdFurvAM4JuBp9oFYaxSfcwuHsSFoWdKyPmnS3f2Nu06
         yNQYKAorycUFzcksiBtnS/pa6xNLVe7dlu3Yy8CFPjtF7a8eGxPt1wVcOmscVGwesJUV
         oxCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367941; x=1798972741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Zs9SCOposWeHkTbZRBWpIGf2HqAxuiW79q9wqIHoPo=;
        b=sOrGZ7IV3DIqAhnlXyPPo3fqo2yFPIdsaVtdAC1ub7V2qYG+iEcqi1gn8din91NxNn
         aRc10D6ikdhWa935UlPMkccSkHI5rng6O/+IzBgjvy3J5aqmvNyTRe38AwdyWKdvPQgT
         Tvae2FAMPuJmyhY1NtbKeEQdMI/BBBkdTYqX1U41+Dglcj7yEBOGr+3BEEVP2jTxanM/
         /8rFI8Sot3vYDWBGcmMymDhU/6PzHE8smBAjVUIErl49lCzxPDp1ifQDLRvRUYhAKwWc
         CHYB/+pzeqfSyMLXarl5y3k8aWXP15pGSTc55AYUg9OoLrrVtFdGO7t45E7HDcsGNwox
         OXzQ==
X-Forwarded-Encrypted: i=1; AL+hErGLQslG1WyKPVJC7ElINn7n7fWRKyi7M1op7qrB50BBQ6tKhSmVS2NdB7X27fwcfNa91lPiURE1VVX44Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmgdRV30VhqoP6YAHqwLtnUEjnpf5mb/6Jwx440jdPsTACp3kc
	Bj6QlyO1iQJz0UUeL3z8d82BICHyWGQM9QXFRCc7vx8/Z4PcDJRKYWoj1IcriPxK7m6BGPrE1Ai
	usmgbcl8tupKfQjWpQhO8EZamDeDq9Vw=
X-Gm-Gg: AZFdTZc+GHt6h5+DKbjmBulfUimaOw2aX40+SCoW4f87+AFIAc7QX+aUOP+8tg2vhe6
	kSKZJrEddHCX1h2+mU4dwOytKyigbfCR2sRL2zYlGE1QmjZoTo4O/Yuq+XaH4soAJxt8h0cz/FA
	ANhiM4n9jFg/0Xd9ZtckMX2rU7/VeqpJZt1fWb8NqX+hk8ulHmxysWcS7s8T3KPILIIlDD+my2a
	c3RvrEMFEnCV/yElTdecU0pqIGoekZslj+7lZq8d6b4PQFs2KLQjT9GqGs3yx7dIBQPxGsWHN0t
	SAdIX7vPbWK8fVbtx2IbM3xz28xXzKw4yiegODjR25LcH2QfdbiaU2wmDEex8JHrknzhpDbkByt
	+EoQlkbtUZQm0iYdk0Amv96wiSoO3udf8E5Onozt80o7zz7uWe+XOWHRHpw==
X-Received: by 2002:a17:907:659f:b0:c55:6b54:5ed8 with SMTP id
 a640c23a62f3a-c59ea7be6bbmr968105666b.12.1798367941034; Sun, 27 Dec 2026
 02:39:01 -0800 (PST)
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
 <9383fd74-5adc-4c6e-98f2-63a3c26a9856@suse.com> <CAC928HZdR7xCwqp3S8tgttG=DG=5MPHcHZA8W=WFf0C2e5E1AQ@mail.gmail.com>
 <706dba14-cd73-4488-8950-13055f9e90fb@suse.com>
In-Reply-To: <706dba14-cd73-4488-8950-13055f9e90fb@suse.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sun, 27 Dec 2026 11:38:49 +0100
X-Gm-Features: Aa3M54q1gN1CufXDx2O_5UOz8dZFhSwpwWD4CbWJFfj9aZxkcDwLAE0PVshdsIM
Message-ID: <CAC928HYe530z3kW2Oq6sw9SLQJtBcUBmOPKtEvBmSchQPBmdUQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] fs: btrfs: limit the total number of symlinks per
 path lookup
To: Qu Wenruo <wqu@suse.com>
Cc: Daisuke Mizobuchi <mizo@atmark-techno.com>, u-boot@lists.u-boot-project.org, 
	kabel@kernel.org, trini@konsulko.com, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Il giorno sab 26 dic 2026 alle ore 21:42 Qu Wenruo  ha scritto:
> =E5=9C=A8 2026/12/26 21:26, Massimo Pegorer =E5=86=99=E9=81=93:
> > Hi,
> >
> > Il giorno ven 25 dic 2026 alle ore 02:17 Qu Wenruo ha scritto:
> >> =E5=9C=A8 2026/12/25 11:31, Daisuke Mizobuchi =E5=86=99=E9=81=93:
> >>> U-Boot can resolve a path that Linux rejects with ELOOP when several
> >>> path components are symlinks. btrfs_lookup_path() passes the remainin=
g
> >>> limit by value, so each component can use the full allowance again
> >>> once the previous recursive lookup returns.
> >>>
> >>> Share a single counter across all components and recursive calls in
> >>> each lookup. Decrement it for every symlink followed. This matches
> >>> how Linux applies MAXSYMLINKS and bounds the work spent following
> >>> symlinks even when the recursion stays shallow.
> >>>
> >>> Suggested-by: Qu Wenruo <wqu@suse.com>
> >>> Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
> >>> ---
> >>> Changes in v2:
> >>> - New patch to count symlinks across all path components.
> >>>
> >>>    fs/btrfs/inode.c | 35 ++++++++++++++++++++++-------------
> >>>    1 file changed, 22 insertions(+), 13 deletions(-)
> >>>
> >>> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> >>> index e08c51a534d..345f442dec4 100644
> >>> --- a/fs/btrfs/inode.c
> >>> +++ b/fs/btrfs/inode.c
> >>> @@ -236,14 +236,9 @@ out:
> >>>        return ret;
> >>>    }
> >>>
> >>> -/*
> >>> - * Resolve a full path @filename. The start point is @ino of @root.
> >>> - *
> >>> - * The result will be filled into @root_ret, @ino_ret and @type_ret.
> >>> - */
> >>> -int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *=
filename,
> >>> -                     struct btrfs_root **root_ret, u64 *ino_ret,
> >>> -                     u8 *type_ret, int symlink_limit)
> >>> +static int __btrfs_lookup_path(struct btrfs_root *root, u64 ino,
> >>> +                            const char *filename, struct btrfs_root =
**root_ret,
> >>> +                            u64 *ino_ret, u8 *type_ret, int *symlink=
_limit)
> >>>    {
> >>>        struct btrfs_fs_info *fs_info =3D root->fs_info;
> >>>        struct btrfs_root *next_root;
> >>> @@ -300,12 +295,12 @@ int btrfs_lookup_path(struct btrfs_root *root, =
u64 ino, const char *filename,
> >>>                                return PTR_ERR(next_root);
> >>>                        root =3D next_root;
> >>>                        ino =3D btrfs_root_dirid(&root->root_item);
> >>> -             } else if (type =3D=3D BTRFS_FT_SYMLINK && symlink_limi=
t >=3D 0) {
> >>> +             } else if (type =3D=3D BTRFS_FT_SYMLINK && *symlink_lim=
it >=3D 0) {
> >>>                        /* Child inode is a symlink */
> >>>
> >>>                        char *target;
> >>>
> >>> -                     if (symlink_limit =3D=3D 0) {
> >>> +                     if (*symlink_limit =3D=3D 0) {
> >>>                                error("%s: Too much symlinks!", __func=
__);
> >>>                                return -EMLINK;
> >>>                        }
> >>> @@ -319,9 +314,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u=
64 ino, const char *filename,
> >>>                        }
> >>>                        target[ret] =3D '\0';
> >>>
> >>> -                     ret =3D btrfs_lookup_path(root, ino, target, &n=
ext_root,
> >>> -                                             &next_ino, &next_type,
> >>> -                                             symlink_limit - 1);
> >>> +                     (*symlink_limit)--;
> >>> +                     ret =3D __btrfs_lookup_path(root, ino, target, =
&next_root,
> >>> +                                               &next_ino, &next_type=
,
> >>> +                                               symlink_limit);
> >>>                        free(target);
> >>>                        if (ret < 0)
> >>>                                return ret;
> >>> @@ -349,6 +345,19 @@ next:
> >>>        return ret;
> >>>    }
> >>>
> >>> +/*
> >>> + * Resolve a full path @filename. The start point is @ino of @root.
> >>> + *
> >>> + * The result will be filled into @root_ret, @ino_ret and @type_ret.
> >>> + */
> >>> +int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *=
filename,
> >>> +                   struct btrfs_root **root_ret, u64 *ino_ret,
> >>> +                   u8 *type_ret, int symlink_limit)
> >>
> >> I think you don't need such wrapper, as there are only 5 callers, and
> >> only 4 of them are real initiators.
> >
> > The effective initiator is the first non-recursive call to btrfs_lookup=
_path(),
> > and considering that all non-recursive calls to btrfs_lookup_path() use=
 the same
> > constant values for the second (ino) and seventh (symlink_limit) argume=
nts, I
> > would drop them from the btrfs_lookup_path() prototype and move them to=
 the
> > wrapper, thereby keeping it instead. Something like:
> >
> > int btrfs_lookup_path(struct btrfs_root *root, const char *filename,
> >          struct btrfs_root **root_ret, u64 *ino_ret, u8 *type_ret)
> > {
> >          int symlink_limit =3D 40;
> >          return __btrfs_lookup_path(root, BTRFS_FIRST_FREE_OBJECTID,
> >                  filename, root_ret, ino_ret, type_ret, &symlink_limit)=
;
> > }
> >
> > This makes the interface tighter but tailored to current use cases. If =
new ones
> > arise, it can be expanded as needed later on. What do you think?
>
> There is already v2 moving the symlink_limit declared in the callers.
>
> And v2 is already reviewed.

You missed one: the latest and reviewed one is v3. Anyway, got it, my fault=
 for
not replying to the latest version. BTW, 3 versions in less than 24 hours s=
eem
a little excessive. And in the end, answering a "What do you think?" questi=
on
does not necessarily mean dropping a reviewed tag or a patch, whatever the
answer is.

Regards,
Massimo

>
> Thanks,
> Qu
> >
> > Regards,
> > Massimo
> >
> >>
> >> You can modify those callers to use a local @symlink_limit, and pass t=
he
> >> address into the newer btrfs_lookup_path().
> >>
> >> Otherwise looks good to me.
> >>
> >> Thanks,
> >> Qu
> >>
> >>> +{
> >>> +     return __btrfs_lookup_path(root, ino, filename, root_ret, ino_r=
et,
> >>> +                                type_ret, &symlink_limit);
> >>> +}
> >>> +
> >>>    /*
> >>>     * Read out inline extent.
> >>>     *
> >>
>
