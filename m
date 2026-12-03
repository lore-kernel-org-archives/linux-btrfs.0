Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317406;
	b=dLogkVAMMauKC6NMjOl0fWRQPE9k9E/x9zNcj4Yd51SqsOW6CMWWsHfvWrd6erBACee4
	 Ydkf/PESTQoLoLCepmnGQZbLfA+9iGTA83dwAu1nV+hj34ZZJ0N9dkH+qc2YuhUDV1O+p
	 6VlfJuV7vvJ8nOuajAtR2hX7GtLVJ4vVj40Mb9QoZVaTGx6ZEz00qOPgSXzB+zUS7m1UT
	 HUovVEjEvI+izyVKHHJGlUY0TMXfDGDYu7FRTdBRFAkCAa4KKDpQl7KgYu5BEPUryTsp4
	 LTDdYktrqSQi1t9komk/cPatkQw+/M8HC5c6uvE/2IOb4lIltuZIp1z+aSJKrih3wSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
	b=YVgwXjG9aQQkGZIKMHC+rUWmZj9PMt7ID6WNU8WpjpKUZretJfwmVoZ1Z/fv9IuWt4nd
	 4Lu1UVTSnxu15SlDprFM7UigGFggX6rXzm9XnYXrncbcr6uG0dBSqfyFUjAw+41LdgvEG
	 O3NV6I69jkXnNOY9eBJUk7MS5+XKckk54cqC4z1drFbyECPu2f4ppiY66zP0SMB2mKNuc
	 4wDe5ou8Cv+7d/0pu1my5skpiX5A6dxscXajVbhz+cub8WCJTVNf4OsyhTvuXaIPPVx57
	 HOWBqrvrhm9nffW8NcS0rXMzMSgUwi3lA3uXaixeB/R1OAejhiwzc3oy8pWsjiPtrxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263B4606A6BE
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 263B4606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1609991a12.3
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 09:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317404; cv=none;
        d=google.com; s=arc-20260327;
        b=NnYufWjPLEzfXW0x/8QY6BqaC23rjgWFi0yhgM8/ftK3cc9olaYaw0D2FUGkIi7k6/
         OWeRhsXtFnQX4S3+LgYnQy7FDMNB+Jj0B0E/ho2gp30U04RKmvM/22lJeAJwRAUNumBy
         dm9gKjpayyPsltRhkf91ffbFVdp/Yw0LyQN1pN+Owbgis/Yj05k2nGO7OVxZlkCb+uaj
         stY88f4ceG9uBlNpcWSeMzRJEDNjrigMcAEr7gD/j4jQpyGeqaoRO5SBBCBOzVT6hFmn
         ciV+VvplUNSQSJDHSXkOxG4izdc+6H7QD2fTZ+3dV/+pORgX47vl6hrDaPVNhDLyrZlp
         HY7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        fh=KygWxAPkriZYxAwcvjNn1MML2ABScfvT6okQZ5nLTpc=;
        b=A/m5TQldl9SM9usELuWduyf0idl3oNPPr8i5qSSFM/Bm8rMG49dZrvat3SmxaiEUrF
         Zvrbcspl4mqZ1B4HmYkuETow24e8DYaRISLfv3KC5iTBEiMWjCdSlxONlFzWgKaUAZ+f
         3l9rVTEuONf9UMpD97YiI3Co1SpkqRHHnk7p4JeFvzMwItbFLzUIlekfAJMj30JC/zp/
         eh9jFPAvpK+g7YGKj99a1bVYgLz/FdptBd0C+7ty3aJa180spaXpClGa2mh7J8lPMz1D
         QT8i7+wAt7hAr6awmXcaWBIDNBCKMhOkTbYJgjSh6wXialOq2GBN2KiQaJ6gmUEVOZyx
         fLyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317404; x=1796922204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=xOPiOB1psx4z4WTbEt8msalo0o4oHviQHdHixNFbIQtfODDRHoOIlOkbGz5BPCujzR
         YpWvs0mTMWy1Oi2pRQcqDC+nCTJUrKZGpnH8yqJGTTt8D10aMLDXzWEcVwyy84MU4ovT
         ZnaRWR4IP3LUuGwhsNRyrcTLz677C9b3JYq7BJFYQkfxFhHrofcdQl+DzGXvlBowE1+f
         2jyDTvRryGUXxD/EPQ6k8Yjk4p0V7S/sJ8H8QxqasbbhQ1w/CP6WHx7izARm5Rz5Tzau
         UzOtatxfZilIWzd74joR/iVLXX+ND9AAe4PUjOV+t6hWkz2NhcR95mNLkw2a5cEIc3DY
         ubBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317404; x=1796922204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=NXUW9w6+wJkZxgK2VZ3p+C8KBGe9T/IU3VCrVmiNmAHmTEfGzGKSG4Zm67Hs9Wlcjn
         7ecxOFs0J3x6qs2wGpCN92SQZYwl0u/SywvDT97cGqaEBG8hVYy8OxU3MaBlq6ucM0IN
         RN2RVS0O2Uinu3E/cDvqa+1NewwSqZeuI1d7qDVku8uW3li2auV//TBq3RgNrUu5lea5
         9NiVpkPJTKXtTiGLZbQ5OrfWHutcQuwaZfCneiMkPQudt8VtAR+87ZK2T/SJa9zPvt7r
         5Kq3DsaKm+cDy9Bzdyxs+rTg4PIli5CkhGqsgs9oFdq03rZV+vxsm9SiKRioQ4LppGl8
         BFxw==
X-Forwarded-Encrypted: i=1; AL+hErGIFCt8PvZ60riC4RNwxmbz37ULFu0tb93m3oqyt+hTLvEeSrCxCQ6faFeI1V7f3KlC1ZwQQ6XKoYsswA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8FYC5cheGNY5LgNt2Tce+ZvBjy8rqhvOmXXCKPMFnkGedeDRJl
	Ym8Y92UsMKjm2BeupaB69lQahB7xf2l7ZMZ+qlobUYCPMj50fiNeNjiOcqR5+EszuCEpIge+OvT
	tNRk9AyhLzq3ZYyoRCMZptt9F03IQ7ew=
X-Gm-Gg: AZFdTZctkatIDtxFg/LlNbUQ/uwM3O6V/SwbIBgSCidB5K8Q4Iyw4mvyNhQQ98asIOr
	L09BgleURKDJGrL9F+hoDfC6yD/99L6oIKjlE3HfuIBXsEqV0jCZXfUWtPbXFpb9ETaHuL2gVI1
	MUAHMk/u3uuA4pajsYBwv757P5A0DKeErKeioKEOXSqhCqqOITlFFg1rFPu+XoSdh3EgwPPD5kc
	YBbYPscfBLI31WL99RYMuo7DVY1qQ+vkn1OCOTn+Mkp3/VbeBUcEjqjP/CLHxY3moUbkg1K89Lm
	s9/gufDPotP7HzvqBBa7Op7+1cBxXavoGOjJhPhiuIciqSVvke937wq4K2epGf5RrdJiur9wLoY
	S1E/Gw8IbFG6J7Rb9QpgCJAMcoU8pPVIi6eNpnI4aM8C//7JbJqGL2Z5qdRYNAFgEMJvGsreGoK
	jaVMWQ3IHifW6auH0=
X-Received: by 2002:aa7:c717:0:b0:6bc:ab23:98e4 with SMTP id
 4fb4d7f45d1cf-6bcab2495cbmr1095842a12.6.1796317404067; Thu, 03 Dec 2026
 09:03:24 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-6-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-6-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 18:03:12 +0100
X-Gm-Features: Aa3M54rdGuS3kpzACdYkSpWKoWPQxmMAoNvvx7TK2XjRnSyfEPFT4D3ZO52PHXc
Message-ID: <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>
Subject: Re: [PATCH v4 5/7] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> xflags instead of FS_*_FL flags.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
>  1 file changed, 22 insertions(+), 22 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..ca088e7d636b 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct=
 file_kattr *fa)
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 flags =3D 0;
> +       u32 xflags =3D 0;
>
>         if (NVolShutdown(ni->vol))
>                 return -EIO;
>
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               flags |=3D FS_COMPR_FL;
> +               xflags |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               flags |=3D FS_ENCRYPT_FL;
> +               xflags |=3D FS_XFLAG_ENCRYPT;
>         if (vi->i_flags & S_IMMUTABLE)
> -               flags |=3D FS_IMMUTABLE_FL;
> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>         if (vi->i_flags & S_APPEND)
> -               flags |=3D FS_APPEND_FL;
> +               xflags |=3D FS_XFLAG_APPEND;
>         if (vi->i_flags & S_NOATIME)
> -               flags |=3D FS_NOATIME_FL;
> +               xflags |=3D FS_XFLAG_NOATIME;
>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> -               flags |=3D FS_NODUMP_FL;
> +               xflags |=3D FS_XFLAG_NODUMP;
>         if (!NVolCaseSensitive(ni->vol))
> -               flags |=3D FS_CASEFOLD_FL;
> +               xflags |=3D FS_XFLAG_CASEFOLD;
>
> -       fileattr_fill_flags(fa, flags);
> +       fileattr_fill_xflags(fa, xflags);
>         return 0;
>  }
>
> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_N=
ODUMP |
> +                     FS_XFLAG_NOATIME;
>         u32 readonly =3D 0;
>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>         unsigned int new_fl =3D 0;
> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>                 return -EOPNOTSUPP;

This open coding is ugly see my comment in patch 6 about
fileattr_has_unsupported_fsx_flags().

>
>         /* chattr passes the unchanged read-only flags back to us too. */
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> +               readonly |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +               readonly |=3D FS_XFLAG_ENCRYPT;
> +       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCR=
YPT))
>                 return -EOPNOTSUPP;

There is a mid series regression here, which is fixed by patch 6:

Setting xflags for compressed files fails with EOPNOTSUPP
because vfs clear COMPR and ntfs does not allow clearing COMPR
on compressed files.

There is already a regression in patch 4 for encrypted files.
vfs clears ENCRYPT and ntfs does not allow this.

AKAICS, ntfs is the only filesystem that enforces those restrictions
so it is the only filesystem regressed by patch 4.

The fix is to include in patch 4 the fix to ntfs:

         /* chattr passes the unchanged read-only flags back to us too. */
        if (fa->flags_valid &&
            ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
                return -EOPNOTSUPP;

The if (fa->flags_valid && stays in patch 5 and goes away in patch 6.

Thanks,
Amir.
