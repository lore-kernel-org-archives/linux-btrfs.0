Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506326;
	b=RSAoOupQrO30SrZdxOlWwqvXpetmnK8d39EHyOGsPRz+QfmWklW89YXLKdGgk5I7D2/Z
	 Cs/j4p/Zi3VKE3o3wF1YjgLJRIjJG1BMBzOKfF2ijHxDZTy1PfMjhGNmYEo7uxiQbfSry
	 gzH9k9v8DAyckxHC2TKPhaaynwbeBmXBLbR1fSrP1xa3pd7pmuBF0hPzL2+4TgAqf2dNj
	 hHVdsqMOI8OhxxsG3TU2Be5NrhJqXRtIxuvoEsxmK2aP0NTP1KdU1oDDUJCv26m+9uoV9
	 DnZHGWrWKEbfla2yw+4CkagcjK1J2YhSB8oTi55Op0vEthwik972EOuE/DEZ2yOiXkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
	b=fS9AxMz6dtxjM8nbx2qd5gviiWsHqyXkZxUYxgsgndPZjOxWaapSXOKhNEdgYxA2aTPk
	 gNvzK7fGjeQ5xQsu+byTD4e9omtGidUOjurFKnWBzhyRUpL7s4/4BkE9Y3qU0pQ6FlbfT
	 s60GwTM+zPtZTSzeIXPXoBRIgJa0LjJvdbE+ckCJNskhL/ltOz9pZ8rddYogLwAMjv08/
	 dAwu5tiq27f6mL4I3e9vDUiCnOFXmH02wgbq5LiH6PKzKv0pLQRyc5eurF5ohEKDovD8I
	 feR2Qg3Ii94iYpmkZnaIw3GK1BbUlqLtRRVH+GyyYM13nOBMOStTYDNdq9tRAboZ3bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDlL3JVY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82848606A336
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 21:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82848606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDlL3JVY
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so2979220a12.2
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 13:32:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506325; cv=none;
        d=google.com; s=arc-20260327;
        b=qWQ2+99RdTB1HaAE+ncI1fPvQ7HNXjDgm8PMxiMzex6F6UUBiFaUeNLjK7z6YHFSc7
         94Qvt4jJR9LSKd04kzpYJUEIFYnpOsuU1mi+C4ekyYkg3roqjMqzywW2PVHdD8q+vFQd
         QLihCZzja82Q1j6wPtPjEkGuPS18bKSzXkO/PJrDPxLs0n2/3ZlGSp42D0fNOMwc/8KO
         6muF5MS9hV3xn7BOdcH+Cnx4Qawg8LF70D31ymTCvKW1jwATEYRbBQ+TOZp4TYRZp4dQ
         DYFucrjFoEIUZ0aNTpvN9UDca7AUwImwV1SqixJJ885iEiSGrfXj79WJCtsWZQXSyCib
         zpUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        fh=AYTsmQfK9iz+eSh4WaIlbgAe3jWmjTVa66pleBIlN6s=;
        b=aL2FOPOwA+O7Cb3cyU8FJdsFAttuGNIOSv9Frd3+hFGoeHWzFC+oUMeubWh2JfPVY1
         0i815j2UDKj+WgQt2KulhJKvHX80a/Yyn3sYFz1iLLQPREhzsNOo35O0CN1Bjr0LFJcn
         Rm+TdSAUY2wMH6UC1IrTzeZMFab5GQ8oS4In4CNjPxBlxyMQ7fC7vGOn2yIr6P11fxBg
         /yvqbxX8t9Cdwwdv7A2LbsUrLrSmvb/7gxLkFY8WwCm92KVdXbNp1oG67GQFgfbbseXM
         5Qp3sTF1c9hmMFBBJFNo9xcUa5IM3vBecNmcSjO63UvENQPn3yjOw40ZDn64ZW9owqTM
         CIrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506325; x=1797111125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        b=WDlL3JVYJP9yprNV8Jw9wXCrf4BxJYj704XyPbk1ov8cDPkL50qPXW39b6JSTeUXxN
         ukjqrRDOa4RLxEfViE1Di8aE+BwJVsrHNP2Ar5E8u7PoaJ59pfc3jB8VQaCtiLCD/qpz
         nsn3QV8G1/kVopTTsNhrP+G0mTwEydfGQTtwatZ4NnpiBZhl1OIuoNtjOGLtp6JP5KON
         qCD+eA7pLcI5rCfN4Y3Qq2wlRSDxFi3TLtVEPBTbznCzd4tXRuj1/XeXaW4sX2WQH+hV
         ImVCHreC2EeWjNKdKi1Bz77Cc7FnlO2PKcCGacyHviDLvXn+Q9+Oa+FbZdm1f7BjbJUn
         fz8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506325; x=1797111125;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        b=ZODNp66fNZS2NiscZ1MWYx/QnSmCYWPtE6Xh2Ty58YeKUK+heC0lOfx0cJ7oZFE0KY
         Y9nGB4ECn3B1yKO+f+9dc34A6Sxq6GpcekK+vLgxR08uuGaI+HUGW2dsa4cm5YJbzjjn
         FrjClO3u9LozI+pPTuGCfUW9DSPTsJmOB9fzNaJms4vQDZcsQ9cmZc5o7LekLUZBWEqY
         RRiwAypPJ3GXeVSLGD/MAfbG0YiWDhRYgnIp8/z8Hbm2LhP+IERINmfZStz4QcIruDVy
         0XzOZPiw03sqB8TXw6fd48AQWmMa2jUMJhgCNANHyxTzDYIf/W/vMp94qGOqNitnH7B2
         o15w==
X-Forwarded-Encrypted: i=1; AL+hErGVsHapeHBXGwnlOWH0dmDNyMrzdhnZCvpsip1z6RkziSOP3JOih3k3bjuKxs7IU6fWWisRX7bPyhJWcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEbGrJU/EZC8POnEAeEC84J9ezG5pAYTWK5m4+uQyKgBFgOKsRv
	8IkIHrJ6h8syEeq1mgOhYWIAX15UREmiH6RYPwBy2C29ADLqMhHixDgx/maXuNW3gl4MRD4vfh4
	wJGUSnM3InoZ5Oy3FfBfqdt3Vb9ARJ6k=
X-Gm-Gg: AZFdTZfY04DYxYmbKNOUnYPhKftHTPwykdd0/Zuw40FNkzJMknZUR4N1N+0jeefqH4C
	5Ejra864q+f70rWed4yo+OhwjnDSh+MxduKGJqdwncFIxZoMxXXNQeJzcSFrdvzS809czPnbLSY
	N8i9iUjuv+aUK+NeGmShIyJM707CZs8yLGMYADwA0QOSUJYw6FGbgcSWAK0R6Uq/F4yLwzftYrQ
	gRXrvdRRi7OUcdB2aXoU3+T8omC5atXIO+LNT4joUDEiD0ZIdzVjeNATN46aS93iBKNGdbLMRKv
	3ger6l8utXtzoTYZVLO56H4dHpBCsbPlysyq67bwuFiteaYghmCRVq5Fp05h2A8e+KaVQMHwQpY
	9cReorCEKqwWA1yHFsL+J5mLQn+QtCK8oxSoMGjVyVQZPEs/pXVRTDWQXN/opoOAj/cofKkGCtu
	hTeNzntm/isiQYs50=
X-Received: by 2002:a05:6402:2488:b0:6b6:4dcd:967e with SMTP id
 4fb4d7f45d1cf-6bcc192c281mr3552454a12.20.1796506324754; Sat, 05 Dec 2026
 13:32:04 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-11-koray.fra@gmail.com>
 <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
In-Reply-To: <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:31:53 +0100
X-Gm-Features: Aa3M54qoJJRt8T2vGYbfmUUqylYVqMGBprPCoYYP0NjcnnSlXQfCr_PxbMVb834
Message-ID: <CAOQ4uxizqz_7VeveQ84=GFEKsP8uR_3wY+udA7L4fu1n_p6z8w@mail.gmail.com>
Subject: Re: [PATCH v5 10/12] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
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

On Sat, Dec 5, 2026 at 9:25=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> > xflags instead of FS_*_FL flags.
> >
> > Add macros for NTFS specific RW and RO xflags.
> >
> > Add fileattr_fsx_ok() helper to let filesystems that support xflags
> > check for unsupported xflags and value fields being passed.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
>
> This is nice :)
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>
> > ---
> >
> > The robot suggested the _ok suffix and it works very well IMO.
> >
> >
> >  fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
> >  include/linux/fileattr.h | 30 +++++++++++++++++++++++++
> >  2 files changed, 56 insertions(+), 22 deletions(-)
> >
> > diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> > index 7882e256133e..68e66e7912ca 100644
> > --- a/fs/ntfs/file.c
> > +++ b/fs/ntfs/file.c
> > @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fil=
e *filp)
> >         return 0;
> >  }
> >
> > +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> > +                       FS_XFLAG_CASEFOLD)
> > +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> > +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> > +
> >  /*
> >   * ntfs_fileattr_get - inode_operations::fileattr_get
> >   * @dentry: dentry to report the flags of
> > @@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, stru=
ct file_kattr *fa)
> >  {
> >         struct inode *vi =3D d_inode(dentry);
> >         struct ntfs_inode *ni =3D NTFS_I(vi);
> > -       u32 flags =3D 0;
> > +       u32 xflags =3D 0;
> >
> >         if (NVolShutdown(ni->vol))
> >                 return -EIO;
> >
> >         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> > -               flags |=3D FS_COMPR_FL;
> > +               xflags |=3D FS_XFLAG_COMPR;
> >         if (NInoEncrypted(ni))
> > -               flags |=3D FS_ENCRYPT_FL;
> > +               xflags |=3D FS_XFLAG_ENCRYPT;
> >         if (vi->i_flags & S_IMMUTABLE)
> > -               flags |=3D FS_IMMUTABLE_FL;
> > +               xflags |=3D FS_XFLAG_IMMUTABLE;
> >         if (vi->i_flags & S_APPEND)
> > -               flags |=3D FS_APPEND_FL;
> > +               xflags |=3D FS_XFLAG_APPEND;
> >         if (vi->i_flags & S_NOATIME)
> > -               flags |=3D FS_NOATIME_FL;
> > +               xflags |=3D FS_XFLAG_NOATIME;
> >         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> > -               flags |=3D FS_NODUMP_FL;
> > +               xflags |=3D FS_XFLAG_NODUMP;
> >         if (!NVolCaseSensitive(ni->vol))
> > -               flags |=3D FS_CASEFOLD_FL;
> > +               xflags |=3D FS_XFLAG_CASEFOLD;
> >
> > -       fileattr_fill_flags(fa, flags);
> > +       fileattr_fill_xflags(fa, xflags);
> >         return 0;
> >  }
> >
> > @@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
> >  {
> >         struct inode *vi =3D d_inode(dentry);
> >         struct ntfs_inode *ni =3D NTFS_I(vi);
> > -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> > -                     FS_NOATIME_FL;
> > +       u32 allowed =3D NTFS_RW_XFLAGS;
> >         u32 readonly =3D 0;
> >         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >         unsigned int new_fl =3D 0;
> > @@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idm=
ap, struct dentry *dentry,
> >         if (err)
> >                 return err;
> >
> > -       if (fileattr_has_fsx(fa))
> > +       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
> >                 return -EOPNOTSUPP;
> >
> >         /* chattr passes the unchanged read-only flags back to us too. =
*/
> >         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> > -               readonly |=3D FS_COMPR_FL;
> > +               readonly |=3D FS_XFLAG_COMPR;
> >         if (NInoEncrypted(ni))
> > -               readonly |=3D FS_ENCRYPT_FL;
> > +               readonly |=3D FS_XFLAG_ENCRYPT;
> >         if (fa->flags_valid &&
> > -           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
> > +           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT)))
> >                 return -EOPNOTSUPP;
> >         allowed |=3D readonly;
> >
> >         /* Case folding is a read-only, mount-wide property. */
> >         if (!NVolCaseSensitive(ni->vol))
> > -               allowed |=3D FS_CASEFOLD_FL;
> > -       if (fa->flags & ~allowed)
> > +               allowed |=3D FS_XFLAG_CASEFOLD;
> > +       if (fa->fsx_xflags & ~allowed)
> >                 return -EOPNOTSUPP;
> >
> >         forced_immutable =3D ntfs_is_forced_immutable(vi);
> > -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> > +       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> >                 return -EPERM;
> >
> > -       if (fa->flags & FS_IMMUTABLE_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> >                 new_fl |=3D S_IMMUTABLE;
> >                 /* Do not persist an immutable bit derived from the mou=
nt. */
> >                 if (!forced_immutable ||
> >                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> >                         linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> >         }
> > -       if (fa->flags & FS_APPEND_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_APPEND) {
> >                 new_fl |=3D S_APPEND;
> >                 linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> >         }
> > -       if (fa->flags & FS_NODUMP_FL)
> > +       if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> >                 linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> > -       if (fa->flags & FS_NOATIME_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> >                 new_fl |=3D S_NOATIME;
> >                 linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> >         }
> > diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> > index 4779aaf81b9f..d62b1cafea84 100644
> > --- a/include/linux/fileattr.h
> > +++ b/include/linux/fileattr.h
> > @@ -99,6 +99,36 @@ int copy_fsxattr_to_user(const struct file_kattr *fa=
, struct fsxattr __user *ufa
> >  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
> >  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
> >
> > +/**
> > + * fileattr_fsx_ok - check if fileattr flags and values are supported
> > + * @fa:                pointer to the input request
> > + * @supported: bitmask of supported FS_XFLAG_* xflags
> > + *
> > + * Used in ->fileattr_set() by filesystems that support setting xflags=
 but do
> > + * not support masks.
> > + *
> > + * Return: false if @fa contains xflags not present in @supported or i=
f any
> > + * value field is non-zero while its xflag is not in @supported, true
> > + * otherwise.
> > + */
> > +static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
> > +                                  const u32 supported)
> > +{
> > +       if (fa->fsx_xflags & ~supported)
> > +               return false;
> > +
> > +       if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
> > +               return false;
> > +
> > +       if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
> > +               return false;
> > +
> > +       if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
> > +               return false;
> > +
> > +       return true;
> > +}
> > +
> >  /**
> >   * fileattr_has_fsx - check for extended flags/attributes
> >   * @fa:                fileattr pointer
> > --

One more small improvement:
Please use fileattr_fsx_ok() for fileattr_has_fsx() to get rid of it's
awkwardness:

and also add that same "used by whom" part to its Kernel doc:

* Used in ->fileattr_set() by filesystems that do not support setting xflag=
s
* which are not converted by vfs to FS_*_FL flags.

static inline bool fileattr_has_fsx(const struct file_kattr *fa)
{
        return fa->fsx_valid && !fileattr_fsx_ok(fa, FSX_COMMON);
}

Thanks,
Amir.
