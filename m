Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795990819;
	b=jSroQGxngmzNhs6E64Id9mPnP3ML0VsCLm+VHHPIoyvJBCRQQY7t0RIoxgRUEijVES3N
	 nKPuLuPUCpeEC13OCsT6g0lx6uHnW+2emBroH+n8ES9QunEkXXFsK0jFbEM3+hbozUQ7O
	 GocYYNIyKats3bGx5em/r8iT09p2tgA8aaRkcTLxeVsrMTis3k9Bvg2B2rlY7J08i4poR
	 MXxMRXvkzWX7vYUQrOmdPPQVSiSRYmxLxXvhYrU7Xf12tzTpCcGWQd4SO9t004TGazPCZ
	 LSCVmaE4+O4OxC3iRm8K6rKg9V2y2+sw7fgW1VYKcKMH+l/hu623NUTfiL4HjRp/8JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lK46hgPHs87WImHDHk4tlijpfNHEisvCGIdjpb5UY8E=;
	b=1nZ+dF/pPndmOFlj9icvgHW1B6XYrcHrV7tqYGF9NUhhrS/4SvjYt1lw4bxvki81qcml
	 MDANuGUQ7LL6YAKLr/7ZhUPMzPxd3c3BTFX9Rk1ed68OKwyLTP1jfiODQ65efYAMWg2Oa
	 QI5GnhLQC7jenn0x48U9c+ggGMTrMItWePicAxd7VOIxmmf5psuyD3Xm7QrGLgo1u7aVG
	 OKso3ei14mXV6g+6wqx7mCeB/5J2qyLUYzJXY4DcxJ7pIjRLGA49RG+Yf4TaHJ6mf8aWS
	 QULnkzalEi5IbArIPN+HjwtKZWkyloMPS9eiDVVVz4q0x3PKv1MBVej4jXYhpAJxHbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYoEuNDr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B2D606A325
	for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 22:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B2D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYoEuNDr
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so12998462a12.3
        for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 14:20:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795990816; cv=none;
        d=google.com; s=arc-20260327;
        b=DHnuaOgaUnpNDnPkG45aY3J89iuoU7RCAr98co9mcQWrS9wk66fh/LMwzj5SQ1xMTl
         dm5+EdyIcq6FPUlyoQEHvUsNOXgLau1dxk69CFKx2T2trNnW+3l+AsjuTktfhoWVC1ha
         oV/ctq6zTOfTf4xOc20Au2sFdjkR5QSe7x/7e+LBAe+yIIcX5cl5utPxUuWY8LoRoAwl
         SA+Izl9mWiLC62VbxETPGH97G7EAU64vWbVire2pcnwmQV7QqjtLfTrVVDCFt8gmYgFd
         L8EqKy3zQ4Ew+evVvoRwXnvCoyhMVVXLpSOZ9bgRHgqYvseJBn3OsLP/mVK0uUwmUUyb
         VbVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lK46hgPHs87WImHDHk4tlijpfNHEisvCGIdjpb5UY8E=;
        fh=YnJtUAVgmizswK+CSjM7AXiEmfmams3ZwRL0pP04/gE=;
        b=cAvuP+w0TVGno31yztJRmWKhqdO5Am/5KGncOFey6UcF8GbppSg7hy6w5y7yLLRJty
         7TyAjoZTP4QlmGrHqRiWdo/lSRMuTccY9Tl6D8hXlzwDzN7vWmj2885YVZsBv16AwRd+
         PnrUZ7RkvH0rE97KJ5o8RDc86O7Q31ORt0a3KaVTRDHtshdfigOVzBZJ4SC+S3MT1ptY
         z5t9wx0TMw3vKufQchwh7bwcnbAtUeQmS9hWHpqYcWx8UEqxqC6r7xHhNiyyBAvU54LY
         Kw0O8Do/5UKVVxvuCvy0vecf+44kOpamI7dT8vOj6MCJyg2iHGGU9rQGlluBXO+p5qhF
         Ah1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990816; x=1796595616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lK46hgPHs87WImHDHk4tlijpfNHEisvCGIdjpb5UY8E=;
        b=EYoEuNDr3eKipSFoY0qMKaoQQG9vanifEGwC+KxAfThsWvDklbykPfybdcqGcb4YBu
         IFY2ShikLqDYaK/kpR1+F4Ij9qL62+Bio7CPGP9KLZ0vC+VSsR+Q+xA3mU9PgK0l/1Lx
         AZOHRp9/pupGN+Aw+zk0UL6cJsTDxec5YZFXBbem/tvjZmkyg+MEnainkWCdChS+gTys
         xSqodQHiLxmHXFiq2V7oB7vsx6I6NIT5NqmwfHgucZFL4UKB9x9YfDt7sL7/Fbixl+hC
         rCmcFA+OvI2WYApTVdD26+i8KYoSme6/jdcBaZRFGKyCHlf7V22jO6tKrbrdcyfvAYJU
         qdvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990816; x=1796595616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lK46hgPHs87WImHDHk4tlijpfNHEisvCGIdjpb5UY8E=;
        b=WFHjSHgRLGMAY9ZAm++h7VWUhiNvvF1JYUZG/Fb6j4YlEuW1uQtqaotopfmQOMUiVz
         LfijqpBjZrZuXIKwLxE/j11HLMC8384efCTM2V+R2hhOhr586YDc1iR54/Z7Al1sS13T
         YQh21Yq7qWRdXYVIyG9oH5i6X6CMPTKYX6sanWZVvDdwH6OqoEVvdCwG/OjQjFdzUNHb
         qLkonVAcoeLAcsq/exkflb8xpjc6gg9nVVR46ZNgw+AG10JH2asYDpIZZVIHtQcNyUd8
         Dh17rFR/aWZ3pGchirOl/lYt22WAvIK6Hdh79qQ3hM3F4S3azPtuxuCIZQnpq7TuXkH3
         v2TA==
X-Forwarded-Encrypted: i=1; AL+hErEp66wHmXQvYcemCeElwxLcinVAwVUs27rNdn2HZ3bbyCEyhdlqoowpXGEOeb1lg+FZ2d9ywEJIux3RXQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/KHC9dBlEkjFzUFDGv97H2Plw2l8vV6Caas2Sx4CQA7ZYYR/Du
	M/zy/DebfWo+KFkTPXLw3y1JobmWRUsADrFjWwzaOeWG0+6w6zRo8Y1ypGrCYoKb3upzSmmDij2
	GsFdryt379SWd9z1evFHrGnAFKor9cKo=
X-Gm-Gg: AZFdTZcVciwGsqLtlv3aqw/scpQ8jEtqUC4Dds7vyGSpuaVlii4q8MHUyvQnLQy7bmU
	W5/8ntfLGnXRt3IJw5OrZOyDAokVA9eaN0NsoE3xlSY5rXebfI/2NzE4xFKcO6uWAOkdP4OkPNx
	5iMCPJHd5PbXkryKTNjFqAkFVPEtPBz6Q9wh+Tr33EOM7Bf+eI25JTQFm4wWuEHy1a8+AaNKxC8
	dHzIUZGIwU8O+Sxytg30BSNY7IrJzyqJurwe854zxzERLLjZ6huNVpwP/VujMO1x1u0ayuuZU22
	pAfhmUppU8MQ08lnmQKeYGE8BVH0E5RVoeTL30MpsacZPURrFbBSJT4JxW0fgCirMl5UwtnYXhm
	IsFgia3ksGerT4qX2neZz+vCpTToQdV/omPBiyLPbPaUhEeGyvg7KcZETERGvIqw25Vg2fg==
X-Received: by 2002:a05:6402:2403:b0:6bb:aaf:5d94 with SMTP id
 4fb4d7f45d1cf-6bb0aaf5f7emr13298134a12.25.1795990816258; Sun, 29 Nov 2026
 14:20:16 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-5-koray.fra@gmail.com>
 <CAOQ4uxhDteU-jEoTk4UvXqPh-Jb3VJSo42BRMZMPo2tiU=yzNQ@mail.gmail.com>
 <DN7VVT4M4YY9.4EUUP2I5N322@gmail.com> <CAOQ4uxiP8yEV_t5LdnBA8OMcgbt5f1qXbaL_R=fF38t3Fcr4yQ@mail.gmail.com>
 <DN81AVT49T15.1RYDUYZ7F15B4@gmail.com>
In-Reply-To: <DN81AVT49T15.1RYDUYZ7F15B4@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 23:20:04 +0100
X-Gm-Features: Aa3M54qElD3c8OqjVYobMxE1Gt2FMZOKCqUT3F2z0Ik2_Tch5hkVu6r6FaE2ifg
Message-ID: <CAOQ4uxiftQsbaQfH_ckE3uahd90zkS73uE_ZkprAagOe2AvM8w@mail.gmail.com>
Subject: Re: [PATCH v3 4/5] ntfs: switch to the new xflags fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 11:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>
> On Sun Nov 29, 2026 at 10:18 PM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 6:51=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> On Sun Nov 29, 2026 at 10:12 AM CET, Amir Goldstein wrote:
> >> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.=
com> wrote:
> >> >>
> ...
> >> >>
> >> >> -       if (fileattr_has_fsx(fa))
> >> >> -               return -EOPNOTSUPP;
> >> >
> >> > Something about this feels wrong, meaning that the filesystem should
> >> > protect itself
> >> > from getting called with the wrong fileattr and not fully rely on vf=
s
> >> > to do that.
> >> >
> >> > This over trust is probably part of the problems you see with overla=
yfs
> >> > and also creates problems with ksmbd over ntfs.
> >> >
> >> > We discussed at some point a replacement for this helper - I am
> >> > not sure what exactly it should be called or exactly doing and maybe
> >> > it even needs to WARN_ON_ONCE() if an internal caller passes
> >> > unexpected fa format, because this function now expects a certain fa=
 format.
> >>
> >> Hmm, I'll think about the best way to go about that, if returning with
> >> -EINVAL or WARN_ON_ONCE() or both.
> >>
> >
> > I will answer this below..
> >
> >> Actually, inode_set_flags already does something like this:
> >>
> >>   void inode_set_flags(struct inode *inode, unsigned int flags,
> >>                      unsigned int mask)
> >>   {
> >>         WARN_ON_ONCE(flags & ~mask);
> >>         set_mask_bits(&inode->i_flags, mask, flags);
> >>   }
> >>
> ...
> >> >>         }
> >> >> -       if (fa->flags & FS_NODUMP_FL)
> >> >> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> >> >> -       if (fa->flags & FS_NOATIME_FL) {
> >> >> -               new_fl |=3D S_NOATIME;
> >> >> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> >> >> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> >> >> +               mask_fl |=3D S_NOATIME;
> >> >> +               if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> >> >> +                       new_fl |=3D S_NOATIME;
> >> >> +                       linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> >> >> +               } else {
> >> >> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NOATIME;
> >> >> +               }
> >> >>         }
> >> >
> >> >
> >> > It's a bummer that email review has so much diffstat for what is ess=
entially
> >> Yeah and that's why I love the --word-diff and --ignore-all-spaces opt=
ions.
> >> > indentation. Sometimes we need to accept that but I have a proposal
> >> > If you like it, maybe the diffstat will become even smaller.
> >> >
> >> >       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> >> >               mask_fl |=3D S_IMMUTABLE;
> >> >               linuxflags_mask |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> >> >       }
> >> >       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> >> >
> >> > [ no change here and no else ]
> >> >
> >> > ...
> >> >         err =3D ntfs_ea_set_linuxflags(vi, linuxflags & ~linuxflags_=
mask);
> >> >
> >> > consistent with inode_set_flags(vi, new_fl, mask_fl);
> >> >
> >> > Whether fa->fsx_xflags check should be logically in the nested scope
> >> > is a matter of taste. I personally like better the smaller patch whi=
ch
> >> > is easier to review, but it is not a must.
> >> >
> >> > Using linuxflags_mask instead of the else is definitely better IMO,
> >> > because it makes S_ flags and LINUXFLAGS handling consistent.
> >> >
> >> > WDYT?
> >>
> >> I tried it and with a preparatory patch that only switches ntfs to use
> >> xflags it looks very clean [1].
> >
> > The separation looks very nice indeed!
> Nice.
> > but I would do this a bit differently. see below.
> >
> >>
> >> While I logically prefer to have them in if blocks, the new approach
> >> also makes sense because it's now 1:1 with new_fl (since set_mask_bits
> >> called by inode_set_flags does the exact same ((old & ~mask) | new).
> >>
> >> Thanks,
> >> koraynilay
> >>
> >> > Thanks,
> >> > Amir.
> >>
> >> [1]:
> >>
> >> commit ccda307355008ba86354128d934f7ab97be62a96
> >> Author: koraynilay <koray.fra@gmail.com>
> >> Date:   Sun Nov 22 00:17:29 2026 +0100
> >>
> >>     ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
> >>
> >>     Add support for the new fileattr API with masks in ntfs_fileattr_g=
et()
> >>     and ntfs_fileattr_set().
> >>
> >>     This also allows us to remove checks for unsupported xflags, since=
 VFS
> >>     will take care of that by using the rw and ro masks returned in
> >>     ntfs_fileattr_get().
> >
> > Not enough that this is "taken care of by VFS" filesystem needs to
> > call a helper that asserts that the interface contract is respected.
> >
> >>
> >>     Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c | 73 +++++++++++++++++++++++++++++++------------------=
---------
> >>  1 file changed, 39 insertions(+), 34 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index ca088e7d636b..0a45359f3a2a 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -155,6 +155,10 @@ int ntfs_file_release(struct inode *vi, struct fi=
le *filp)
> >>   * @dentry: dentry to report the flags of
> >>   * @fa: filled in with the flags of @dentry
> >>   */
> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> >> +                       FS_XFLAG_CASEFOLD)
> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> >>  int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >> @@ -179,7 +183,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
> >>         if (!NVolCaseSensitive(ni->vol))
> >>                 xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >> -       fileattr_fill_xflags(fa, xflags);
> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> >> +       fa->has_masks =3D true;
> >>         return 0;
> >>  }
> >>
> >> @@ -207,65 +213,64 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLA=
G_NODUMP |
> >> -                     FS_XFLAG_NOATIME;
> >> -       u32 readonly =3D 0;
> >> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >> -       unsigned int new_fl =3D 0;
> >> -       bool forced_immutable;
> >> +       u32 linuxflags =3D ni->linuxflags;
> >> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> >> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> >> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> >> +       bool forced_immutable =3D false;
> >>         int err;
> >>
> >>         err =3D ntfs_emergency_state(ni->vol);
> >>         if (err)
> >>                 return err;
> >>
> >> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> >> -               return -EOPNOTSUPP;
> >> -
> >> -       /* chattr passes the unchanged read-only flags back to us too.=
 */
> >> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               readonly |=3D FS_XFLAG_COMPR;
> >> -       if (NInoEncrypted(ni))
> >> -               readonly |=3D FS_XFLAG_ENCRYPT;
> >> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT))
> >> -               return -EOPNOTSUPP;
> >> -       allowed |=3D readonly;
> >> -
> >> -       /* Case folding is a read-only, mount-wide property. */
> >> -       if (!NVolCaseSensitive(ni->vol))
> >> -               allowed |=3D FS_XFLAG_CASEFOLD;
> >> -       if (fa->fsx_xflags & ~allowed)
> >> -               return -EOPNOTSUPP;
> >
> >            if (fileattr_has_unsupported_xflags(fa, NTFS_RO_XFLAGS,
> > NTFS_RW_XFLAGS))
> >                    return -EOPNOTSUPP;
> >
> > Reviewer can see that all the open coded cruft above is replaced with a
> > generic helper that does exactly the same.
> >
> > I don't care if it's _supported_ or _unsupported_ or some other name.
> > In any case, SET should not assume that the caller called GET
> > and did all the checks. It's just too much to assume.
> >
> > I am not sure that vfs is always going to do GET before SET.
> > It simply does not make sense to do that IMO for
> > a caller that only asked to set one flag/value.
> >
> > I am not asking you to make the GET before SET conditional
> > now, but asking to prepare for this eventuality.
> >
> > All you need to do is that a converted filesystem set method has
> > some entry check for valid/supported fa.
> > This is both more readable and prepares for SET without GET.
>
> (Answer at the end)
>
> >>
> [...]
> >>
> >> commit 347c2201ae065d608e9aee9bac2e93f9b9418156
> >> Author: koraynilay <koray.fra@gmail.com>
> >> Date:   Sun Nov 29 18:10:31 2026 +0100
> >>
> >>     ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
> >>
> >>     Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG=
_*
> >>     xflags instead of FS_*_FL flags.
> >>
> >>     Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
> >>  1 file changed, 22 insertions(+), 22 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index 50be49f4c913..ca088e7d636b 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, str=
uct file_kattr *fa)
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 flags =3D 0;
> >> +       u32 xflags =3D 0;
> >>
> >>         if (NVolShutdown(ni->vol))
> >>                 return -EIO;
> >>
> >>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               flags |=3D FS_COMPR_FL;
> >> +               xflags |=3D FS_XFLAG_COMPR;
> >>         if (NInoEncrypted(ni))
> >> -               flags |=3D FS_ENCRYPT_FL;
> >> +               xflags |=3D FS_XFLAG_ENCRYPT;
> >>         if (vi->i_flags & S_IMMUTABLE)
> >> -               flags |=3D FS_IMMUTABLE_FL;
> >> +               xflags |=3D FS_XFLAG_IMMUTABLE;
> >>         if (vi->i_flags & S_APPEND)
> >> -               flags |=3D FS_APPEND_FL;
> >> +               xflags |=3D FS_XFLAG_APPEND;
> >>         if (vi->i_flags & S_NOATIME)
> >> -               flags |=3D FS_NOATIME_FL;
> >> +               xflags |=3D FS_XFLAG_NOATIME;
> >>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> >> -               flags |=3D FS_NODUMP_FL;
> >> +               xflags |=3D FS_XFLAG_NODUMP;
> >>         if (!NVolCaseSensitive(ni->vol))
> >> -               flags |=3D FS_CASEFOLD_FL;
> >> +               xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >> -       fileattr_fill_flags(fa, flags);
> >> +       fileattr_fill_xflags(fa, xflags);
> >>         return 0;
> >>  }
> >>
> >> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idma=
p, struct dentry *dentry,
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL =
|
> >> -                     FS_NOATIME_FL;
> >> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLA=
G_NODUMP |
> >> +                     FS_XFLAG_NOATIME;
> >
> > opportunity: since already changing this line, define NTFS_RW_XFLAGS
> > in this patch and set
> >             u32 allowed =3D NTFS_RW_XFLAGS;
>
> Hmm, won't this be too much since there is concept of RW/RO masks here?
>
> >>         u32 readonly =3D 0;
> >>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >>         unsigned int new_fl =3D 0;
> >> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
> >>         if (err)
> >>                 return err;
> >>
> >> -       if (fileattr_has_fsx(fa))
> >> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> >>                 return -EOPNOTSUPP;
> >
> > This open coded check looks a bit random.
> > Perhaps we could start with a simple variant of fileattr_has_fsx()
> > which takes a single mask, as we discussed before:
> >
> >            if (fileattr_has_unsupported_xflags(fa, NTFS_RO_XFLAGS |
> > NTFS_RW_XFLAGS))
> >                    return -EOPNOTSUPP;
> >
> > And later, in the next patch, it is changed to a helper that takes
> > two masks and verifies more based on the masks.
> >
> > I don't have the exact recipe but that's the general idea.
> > Does it make sense?
> >
> > Anyway, not insisting on anything w.r.t the two steps, just that
> > the end results checks the input fileattr are supported by the fs.
>
> Ok yeah having an helper would be cleaner and better, I'll add back a
> fileattr_has_unsupported_xflags() helper.
> Would it be fine to have it in fileattr.h like fileattr_has_fsx() is
> (and like fileattr_has_fsx_mask() was in my ptime series) or should I
> put it in file_attr.c?

For the first step, like your old fileattr_has_fsx_mask() sure makes sense.

For the second step, I am not sure what the helper that verifies
that the ro flags are not changed looks like.

Maybe it is just as simple. I dont have the full picture yet.

Thanks,
Amir.
