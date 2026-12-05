Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796502121;
	b=MEgynQnajMtr6s/oT/hneEh3u/1RS+ribzCxOi0ghrd5/78vHirMnsHyv9KpfhdiSNVt
	 irmkq7YRBNLn9s41l3zsHWHwnUQNnxpCy/btfxeKTB1i9XGGa9WQVCz7xAslZtFNVU089
	 h1eki1uYR6BNepPCx2C8Omb9Rb53985P/yyDDEQFn8MiwWqFt5hO2Z09T80o2AAQcVqbo
	 Tcb9n5CxHv7baQFZRy2wleIB4pFnYRVzJdI3q8KjJWLyG745qI2/gBPa3NGHEnhASWlIM
	 gSE+xfe05YLXGwI0tQD+3JPrad+uGYL9+ob0MCbGOTYsolFpJ/NU0YbezhbKpzJBUdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
	b=myfXjYg3LgNrZPhQ2ZLN+nsPcuVtNw9kO166GjrOqFQD5GuUvK5FGtjlLACnmSrQ2+Y5
	 jARvAjzQydxfTeIA6Zh2WcyOwljg+x7Xg3e3vii7nJJ4VbLd6cCbSiFWshemf+5mz9Glr
	 AJ0yXzDdTVDvp1P6VTc99nfNtuiY5xff1ICADgizIoIOnsOnvWXLQVsY9H6RnrKX7I5Fz
	 dCO3JADiunP5KtkQW2MxagX+Owk4Gma4dfpFU59FqeAEUI7Wun28bLXbL13XQ3GAvRM/B
	 1yATP2909gpRKsUR45f8/reT1N696jVxaYfTjePiSN2X+rkWWfT7ECYYfBjwx3zAK/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEE7VQkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981EC606A336
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 20:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981EC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEE7VQkO
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so2625761a12.0
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 12:22:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796502119; cv=none;
        d=google.com; s=arc-20260327;
        b=cBnY/iJdWnWf/eL5rmSvg7HGOkMOY3/7EGbDc25EGyaGHwkKqGH2ex2R6zUzKGbOq6
         Fn7tPGiw1VZkQCeRY8upYnogWkZmFg6U1N7OxKHwkPYGTH7yccKlTaS93lPhqRNBVCag
         Uav9uSZ1jw5jZULLloPYcCmMQWz0IhZ86cLGmAvtpSl80IcqT3hgsVNfG/wdSwQSD+E0
         ITPLVZltfkXo0tiZzyv7exLJGgxrrpb/vZigKPZDazPP2tU3MON8nUtbuxUKeQbhH0Xn
         FFo3j5585EB6RiR7Q/z08/RsYUBm42amFvyP8vJrEVmlr0OKCaAcOrkltOSh6WmKy4eY
         jMKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
        fh=nMR4F957QT6wVJVHg6GxVwN9iv8sb6Fno3AR1sKH20g=;
        b=L3sXEoZf6twAxBm5bO+VDdQI/9WI2tAlgHc/NVJAVP2lt6ZOhkFuq9twHwOCPDg8E2
         Bq+dK7Y8MVnC6FqQJ9pKK76E+ZLqHs8I1fytcmXr3pJYnK9q0SP3Z3vsm/+/VsIuADHD
         STg4z1WqXEMBvLGZO7+Ylyw1RLOr4H0UUjw23VxSKMRwDtuWJ4ktXDpmarQGUL6zv+Wa
         8bWqjiXMgWjJ5Ye6a4pAlfpNBTNIf1dvOD/6iHq/PTICWIea4jqUXFA89LhbBgJNZ4IO
         G/tsEG17Y85P7EQZsRjXZyl2U5h5CzOKbs/BYlyu3A0hoVeEjdEsXt4gz40RARdTEY9u
         LJIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796502119; x=1797106919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
        b=aEE7VQkOnHo1XmLMeU2aBdAGYUz/Owx3Tjrjw5lxo90nKmMczaFZ6KwtDDtGFshqC8
         EcU+3KN+LnXfRu4+W3T0Az9RPWefA8K1hLjhjgym98VHELbQKx+vye4mxIp1roN3eDI2
         gJVogZcp7pCzDQSu+T/W0y92D3GxPbisAhQduDyBm9hx8p31qUVYlIn3QN3MBRX7bouD
         WTqT+S7H/EY/b6H2FFgQfPZBmiH7TkMBeTnD9BJS9qELoR4Ts3/7isxVQ/vqjhfNNGnw
         bNXqTjux9z5U6Dm6meACdXFvOpFU5odf8RSMdThnSnsubYsWKVOKTW1mjoglPQPLSVN5
         LfAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796502119; x=1797106919;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
        b=0Mh5u2O+9FlnMDTaFhbxCtRoOsUhCzTXp5rZBf2rrIPymeLztxM130Zwkf/G28psN9
         KbhiyMzb6ftSmSBhsAERXZ5z8/oRbDx+3k2FvH7mYF0roRrXSuXh+tUKjF+f15iOqg3E
         elCftnJdBJkGsKwxLprWoT3q2bWkUHG6UXCWau5HmGsg/AdeH5UqZkYKPaYutxOS7gyC
         Ak9z2DqUNTOOYCT6CsNvA6fY4ShVHUGdW134Rl5HqDmDWcc2cjzX+JqNt7ZQcfFAzpsY
         Zjx3hT0QtW1XmvDbU+B06oUm4szLNTu+Q8n5OaVu7eUBCtoYkaEPud2MCCYYAgjE985r
         2i4w==
X-Forwarded-Encrypted: i=1; AL+hErGVocB679sN3u6LNq9gIFYNSSZabmoXc2a7ZcqEKS0dvFB3CBR++ex3ZkHVnROmYvmLyHkrXh8Qhp1y6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMviP90e9K1FtlLkBa3szzmrJJp3pv+zs77lfHAF8do83RdUXw
	5RZx+q+USaoH5qcAI1auStukCZKm+jdO0fWR07SNP5f7N+vqA81VPrbq9vdBH1H/K2+hlG2u10b
	V2sOm9LLFuv1f78BQrmYQV/z0POvuTWo=
X-Gm-Gg: AZFdTZdkNZ9/vMtZdoGXhZRqONrdaYMwmGHIVBzlx3Rj8jOD5CP8din+IPSOSkZ6g9j
	i4HX71/iInHwrYjig71ZY3hNF5nWqfKVhdL5nMnoG/JEIWN96ZlHmqU+FzD4Sk/+j6wMF87fQfy
	gx9hqGlkqYJTx0uov91jZPXryau0ux3cS54BDiRum4ZifblLxDqtT7H/6rI0VHSpdI4zmnJc48a
	S12URj3OnTNwR5Jeksud+b+HZgbPV7pcObPQODFtaBljg0RrxF8wfnQ0Iy4YeJrT+A12JlZOUSh
	aScG2d2uK4PpsFX6Kaq2Fag6B2u2D/yHRbr5y7w9cOpk3Ej+qpJsZIf/HK9qP5eUgZf+1e0+ztH
	hB/vaJ+J4zk0ygRL9+O5rwA8QGsbuvRzMSDSynb6QhMssPwsr5p+D7AjuYEZoUS++33MAdw==
X-Received: by 2002:a05:6402:c9e8:b0:6bb:13af:f613 with SMTP id
 4fb4d7f45d1cf-6bcc173d793mr3693507a12.36.1796502118783; Sat, 05 Dec 2026
 12:21:58 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-10-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:21:46 +0100
X-Gm-Features: Aa3M54qU6mDe2DsbqovOgF1sIeGPM_dEgsX3WoZ8IwCL_f1Nsw6bxJnEXsNOUuQ
Message-ID: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading ntfs to the masks
> API ([1] and newer versions).
>
> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> following the FS_XFLAG_CASEFOLD example.
>
> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> FSX_COMMON, following the FS_XFLAG_VERITY example.
>
> Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> ntfs sees this as a change on already compressed or encrypted files and
> rejects the operation. Fix this by checking for fa->flags_valid.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Amir, I kept your RVB since I just copy pasted your change, but tell me
> if I should've dropped it.

It's fine
thanks,
Amir.

>
> Thanks.
>
>  fs/file_attr.c           | 8 ++++++++
>  fs/ntfs/file.c           | 3 ++-
>  include/linux/fileattr.h | 9 +++++----
>  include/uapi/linux/fs.h  | 2 ++
>  4 files changed, 17 insertions(+), 5 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 7ca19364d8c9..fe420e350bc7 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..7882e256133e 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 readonly |=3D FS_COMPR_FL;
>         if (NInoEncrypted(ni))
>                 readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +       if (fa->flags_valid &&
> +           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 3a8a00545686..4779aaf81b9f 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -11,17 +11,17 @@
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> - * and read-only in another (e.g. CASEFOLD).
> + * and read-only in another (e.g. CASEFOLD, COMPR).
>   */
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
>  /*
>   * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> @@ -29,7 +29,8 @@
>   */
>  #define FSX_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
> -        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
> +        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYP=
T | \
> +        FS_XFLAG_COMPR)
>
>  /* Flags to indicate valid value of fsx_ fields */
>  #define FSX_VALUES_MASK \
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index 337bb00b0e64..54d970dd30dc 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -295,6 +295,8 @@ struct file_attr {
>  #define FS_XFLAG_CASEFOLD      0x00040000      /* case-insensitive looku=
ps */
>  #define FS_XFLAG_CASENONPRESERVING 0x00080000  /* case not preserved */
>  #define FS_XFLAG_PROJID                0x00100000      /* project ID */
> +#define FS_XFLAG_COMPR         0x00200000      /* Compress file */
> +#define FS_XFLAG_ENCRYPT       0x00400000      /* Encrypted file */
>
>  #define FS_XFLAG_HASATTR       0x80000000      /* no DIFLAG for this   *=
/
>
> --
> 2.56.1.dirty
>
