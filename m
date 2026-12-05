Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796501371;
	b=i8MxzumgwEyau4KH2bLIpiWcEMBcEzG+PPHjuqA85iH8ugP6ciKBbNExo1zTEZaDc0JB
	 5fbe4TI7ykl1AVETVtsnWu625nmmsD1OVYkAZVESP2IdXtW7S4ejCJWHAbfRFVHgx/aRj
	 4kLr/zbIklQttzHJ/evOwVvHq7M0ElPx3o3+RAiul8PjzNfyWYpztCPH9vHSL5rxRh1XN
	 TV0fXIOhZlJp7cZhw9f8KtiBYuMF076ff9jt3JxAHAF1yo+7OCNrbnBDXsmYCCYolj+RF
	 gkrjlXWoSYiKhAKKCF3q69skdRDcUYBYocs3wEfp+PbDrUeC4l1uWKmZ3SYjHLwqYEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
	b=kQu5qTXDHlhFnZKmDNJ00cyX182q99ZR0uY89heM9uz0iJS7jCVMbwCODtn7PkA+2Btq
	 ZIQbft8AFM4pKUJw1XhSU3JkgydOpJInnJOTB6DLz4/9bAKPaqNlq9qiu3XmoUvQ+a9K1
	 17bseCeRLSOiLbJUoxam6BCdIxgK9J2O5vAFx8LZdZWxSzrDgvGfwtsS/MEcpXX/ux9nb
	 Es9zwMQ5aXB1oe+ghoLwJZbdNocLj9v/2Pf2uh9wbwffp6IvayQrkgUbcasivYhmgcAL8
	 fmYhYoYkXPt/mgNbMycLVmmBLjNS1kFBAG8WprH+eehEnWA6kvNwvyrqdjrFR3njRrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT5hirmo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF7B606A330
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 20:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF7B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT5hirmo
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2267280a12.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 12:09:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796501369; cv=none;
        d=google.com; s=arc-20260327;
        b=V5Y2rPj3yXQB9+MYrWmvMcVLadQiMdg9qosr2xhyB85b0/uTvJD7og0/vHv8XRT73r
         0gBA1SuHpCd4ZbhHcbbH3jgNcDeY1KWN70IK6rF2drj/2iDZbUpKVzkwZpXjI5lniNwG
         f/kLLCf8FpbXvW53ikLmTj+XgcusFiv3MSW2DfBMPB8y0G9T/el1FWcysItv2MqgtUxc
         Sbx9vkkABdiHKDxSJga69gKxitby9w+rUo5V3XkDj5ugLjYYqPqHrfeyKYV4ZMdkmU6I
         uQ1m6CvstrcTl1ciehe+NpvJuoc/CXI7i9vcX5s4WhmBKzQuBCnqcicUkuO/T7d0F6dg
         w5QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
        fh=UdwzM2ke92WGzIv1neNpF4NvBkjPqkEJj6qTmHRAzHs=;
        b=LBvoLnlyN1Z4pf0ryqeBQQbsv+H9hmCZEpdvYa2FbvDUhF20XaugNXisfIyxIgixvw
         h+mHbyysGRpnlUkZzpLxzwbuTEKY7dKM5Pz5ORb0meZYkk9qNyAKrQVdO4xKcSGG1YJ7
         cd7u7E21VdvcDdAlQOV2zlkOBZHQYT1EYl6X3AOKrhW/QU0YvtxJw1wWzRdgC24klv6g
         Qu5eGijg6D1xi7i0TWsnRBUPZy7NWub0kW4Ro1jwpgMYxfG+/PL0+mXI1HKJ4oF+PcPi
         EvNthgZErM0lHN61+hPycJ58SJdSSDLBCYrLAEivnRYAqLDPVNCgCd4GU6P81mAXoOa2
         JI4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796501369; x=1797106169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
        b=HT5hirmoMVKkIpObiiy2ubo/Sp83sWOgJicz05RShl2Z7q/uEkGpPDuWrotvyBtZMz
         SAO5N7WP58ODLmIgfwPZpxYtlUN1TWlM+61W7dPHY6X1YWXwa9jafKmnspkZmSNW/r7y
         vNJ5IAHlaAsJepcACmPuwNsJHPSOKkDBS4mbjHulWArEYmBpPxpdzSlxfA1vWlUk8cjI
         3a1hM6yObi98AcMQeQkAAr21D6cM9HfMGUNcnziAKwgRmKJL0yh03WQ3YcUXA4h9RVIr
         k35tUypMo3r+f8W6L4cd/G5fkgtROlBIfZqEEbDkcrtiWJmyvAqrpkgayiqf5dDQutmj
         lRtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796501369; x=1797106169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
        b=CJIwGD9M8Xal2gGL184XWbGGKeR7WRZgT3HBZ/uxm650KFhBep0tPlzIDV/WajIUqC
         3xdVMLVqVN6AgRv6HP37lVVFqewqY31nsS34DgjD11nHsl2MeNHyTp9ms3aEJJl24IAE
         1WVQRC2FQAcjXT3FzJf1qOpvpTieSgYkF4l8BH6KfT9EG3uGXlM3TsOqVMmJtQ1X0CsG
         zO5i+2iDRs5ew5Pzyvxtpo8tr43h8t+56QFY9MxO0zO/trgwi3bAcRS0Dj2UxcyYOVnt
         bVqEhl086x89xlBtveIxBy+ZGL/MlGRY/aLQlEhRReufNdKCu+B3IlAYdSNV1PZ/vbvi
         e7Qw==
X-Forwarded-Encrypted: i=1; AL+hErEkOu6WcXrLvl02CZLa03oTnSM/2GOQ665Py4b3PzQy9huvU28keZ/Sq/MjS/q6ET6/LbVYo91ivTAnEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgM5Z+WzOt0tye5YsZhTxm/G6olaHMONDZx/+eLAFFFhbbHJc8
	zCcue6DfwjikBUbHVXb0cwyRIWWuzHQqY52eieQp276KNZVc0SE9GcD/6PxED9qPJerlJtP59P3
	QaFXqYdAOGWNc3nWM0QahHttfo9zbILs=
X-Gm-Gg: AZFdTZfgN1rSkJ4Zrwph87z1tEU2qs8gHDzmGoTordC51WWesyaBB2K6f3S8TnXe00g
	vdpcDH+TAmcCWeF4WlIW0JzuIDkFEI2DTmTrGvaCuZFb8SzN7k+3tgVHKLwpYK/IS3Cth3WjlDj
	g5m+javoLFr9ATEs9FvncrDANnxTL0EuLm8o6UlOGZV1bwBAcBiDczUYQWs4PJLe+RvEx7jC62q
	5hEnE2THvgULqGViaEBei6uPcStdK6TzM5+q4JiOfHCMtg3Yq4fOnEoZ+/XMZey5Xu+fg6PPrgt
	tfJJuqeWjLqrzPlEAcDF2TMPMEgtnp7xaNcgY5xcq03x7CBwpvaHQAfdCuKLgX89k1K8EqNbKp1
	ZwEq+QGbaB0q1CDU3itiO9DbdPdsDSZnGvtuXYsJn4yCbpwyFXS5jkZodq1vC8fyURN4oEQ==
X-Received: by 2002:a05:6402:13c8:b0:6b7:6c8:70d5 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5855mr2969415a12.3.1796501368577; Sat, 05 Dec 2026
 12:09:28 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-3-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-3-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:09:16 +0100
X-Gm-Features: Aa3M54onRNw4KwrbC67I1VpFXaSbEK4zei7NcfKHHJJ2XK_vZ22jrj-187ID4eE
Message-ID: <CAOQ4uxgfm6kqvGvDAXx2KtV43gKMcMmyDudAcCDeW_eod9iQ=A@mail.gmail.com>
Subject: Re: [PATCH v5 02/12] fs,overlayfs: rename FS_XFLAGS_MASK and shorten
 other internal macro names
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Rename FS_XFLAGS_MASK to FSX_FSXATTR_MASK and make the internal xflags
> collection macros' names shorter so the code that uses them can be
> cleaner and more readable.
>
> Add an explanatory comment for FS_COMMON_FL/FSX_COMMON, FSX_RDONLY_MASK
> and FSX_FSXATTR_MASK, so it's clearer which xflags they include.
>
> Also add FSX_EXTSIZE_MASK to avoid long lines caused only by OR'ing
> FS_XFLAG_EXTSIZE and FS_XFLAG_EXTSZINHERIT.
>
> Don't touch the names of the actual xflags macros as those are exposed
> to userspace so they can't be easily changed.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Sorry, dropped Reviewed-by: Amir Goldstein <amir73il@gmail.com> because
> I added FSX_EXTSIZE_MASK.
> (Wasn't sure if I could keep it or not)

As long as you say what you change the re-review is easy so now
may restore my RVB thanks.

One comment though

fs,overlayfs: rename FS_XFLAGS_MASK...

lose the ",overlayfs" prefix please - it's out of context and
a very robotic thing to do.

The commit message is NOT a list of changed subsystem

THIS is an fs: change. As such it can affect several filesystems
it happens to affect only one (overlayfs)

Thanks,
Amir.

>
> Thanks.
>
>  fs/file_attr.c           | 16 ++++++++--------
>  fs/overlayfs/copy_up.c   |  2 +-
>  fs/overlayfs/inode.c     |  2 +-
>  include/linux/fileattr.h | 34 +++++++++++++++++++++++-----------
>  4 files changed, 33 insertions(+), 21 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 0f2975c9b7bc..cc1621d3b710 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -102,7 +102,7 @@ EXPORT_SYMBOL(vfs_fileattr_get);
>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>                                   struct file_attr *fattr)
>  {
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         memset(fattr, 0, sizeof(struct file_attr));
>         fattr->fa_xflags =3D fa->fsx_xflags & mask;
> @@ -122,7 +122,7 @@ static void fileattr_to_file_attr(const struct file_k=
attr *fa,
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa)
>  {
>         struct fsxattr xfa;
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         memset(&xfa, 0, sizeof(xfa));
>         xfa.fsx_xflags =3D fa->fsx_xflags & mask;
> @@ -141,12 +141,12 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>                                  struct file_kattr *fa)
>  {
> -       __u64 mask =3D FS_XFLAGS_MASK;
> +       __u64 mask =3D FSX_FSXATTR_MASK;
>
>         if (fattr->fa_xflags & ~mask)
>                 return -EINVAL;
>
> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MASK=
);
> +       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
>         fa->fsx_extsize =3D fattr->fa_extsize;
>         fa->fsx_projid =3D fattr->fa_projid;
>         fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> @@ -158,7 +158,7 @@ static int copy_fsxattr_from_user(struct file_kattr *=
fa,
>                                   struct fsxattr __user *ufa)
>  {
>         struct fsxattr xfa;
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         if (copy_from_user(&xfa, ufa, sizeof(xfa)))
>                 return -EFAULT;
> @@ -166,7 +166,7 @@ static int copy_fsxattr_from_user(struct file_kattr *=
fa,
>         if (xfa.fsx_xflags & ~mask)
>                 return -EOPNOTSUPP;
>
> -       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FS_XFLAG_RDONLY_MASK);
> +       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FSX_RDONLY_MASK);
>         fa->fsx_extsize =3D xfa.fsx_extsize;
>         fa->fsx_nextents =3D xfa.fsx_nextents;
>         fa->fsx_projid =3D xfa.fsx_projid;
> @@ -247,7 +247,7 @@ static int fileattr_set_prepare(struct inode *inode,
>
>         /* Extent size hints of zero turn off the flags. */
>         if (fa->fsx_extsize =3D=3D 0)
> -               fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZIN=
HERIT);
> +               fa->fsx_xflags &=3D ~FSX_EXTSIZE_MASK;
>         if (fa->fsx_cowextsize =3D=3D 0)
>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
>
> @@ -290,7 +290,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, s=
truct dentry *dentry,
>
>         /* initialize missing bits from old_ma */
>         if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
>                 fa->fsx_extsize =3D old_ma.fsx_extsize;
>                 fa->fsx_nextents =3D old_ma.fsx_nextents;
>                 fa->fsx_projid =3D old_ma.fsx_projid;
> diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> index c147ad155b79..20f369863faf 100644
> --- a/fs/overlayfs/copy_up.c
> +++ b/fs/overlayfs/copy_up.c
> @@ -220,7 +220,7 @@ static int ovl_copy_fileattr(struct inode *inode, con=
st struct path *old,
>         newfa.flags &=3D ~OVL_COPY_FS_FLAGS_MASK;
>         newfa.flags |=3D (oldfa.flags & OVL_COPY_FS_FLAGS_MASK);
>
> -       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
> +       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FSX_COMMON);
>         newfa.fsx_xflags &=3D ~OVL_COPY_FSX_FLAGS_MASK;
>         newfa.fsx_xflags |=3D (oldfa.fsx_xflags & OVL_COPY_FSX_FLAGS_MASK=
);
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index f1c6df39d0ae..92df4f5c071e 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -709,7 +709,7 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
>  static void ovl_fileattr_prot_flags(struct inode *inode, struct file_kat=
tr *fa)
>  {
>         BUILD_BUG_ON(OVL_PROT_FS_FLAGS_MASK & ~FS_COMMON_FL);
> -       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
> +       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FSX_COMMON);
>
>         if (inode->i_flags & S_APPEND) {
>                 fa->flags |=3D FS_APPEND_FL;
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 09e32b84e02a..79371aa93a61 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,37 +3,49 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> -/* Flags shared betwen flags/xflags */
> +/*
> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
> + * flavor. They must NOT include flags that are read-write via one API f=
lavor
> + * and read-only in another (e.g. CASEFOLD).
> + */
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
>          FS_PROJINHERIT_FL | FS_VERITY_FL)
>
> -#define FS_XFLAG_COMMON \
> +#define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
>          FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
>
> -/* Read-only inode flags */
> -#define FS_XFLAG_RDONLY_MASK \
> +/*
> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
> + */
> +#define FSX_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
>          FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
>
>  /* Flags to indicate valid value of fsx_ fields */
> -#define FS_XFLAG_VALUES_MASK \
> +#define FSX_VALUES_MASK \
>         (FS_XFLAG_EXTSIZE | FS_XFLAG_COWEXTSIZE)
>
>  /* Flags for directories */
> -#define FS_XFLAG_DIRONLY_MASK \
> +#define FSX_DIRONLY_MASK \
>         (FS_XFLAG_RTINHERIT | FS_XFLAG_NOSYMLINKS | FS_XFLAG_EXTSZINHERIT=
)
>
>  /* Misc settable flags */
> -#define FS_XFLAG_MISC_MASK \
> +#define FSX_MISC_MASK \
>         (FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
>
> -#define FS_XFLAGS_MASK \
> -       (FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK | =
\
> -        FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
> +/* Flags for fa/fsx_extsize value fields */
> +#define FSX_EXTSIZE_MASK \
> +       (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)
> +
> +/* Flags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
> +#define FSX_FSXATTR_MASK \
> +       (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
> +        FSX_DIRONLY_MASK | FSX_MISC_MASK)
>
>  /*
>   * Merged interface for miscellaneous file attributes.  'flags' originat=
es from
> @@ -69,7 +81,7 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fla=
gs);
>  static inline bool fileattr_has_fsx(const struct file_kattr *fa)
>  {
>         return fa->fsx_valid &&
> -               ((fa->fsx_xflags & ~FS_XFLAG_COMMON) || fa->fsx_extsize !=
=3D 0 ||
> +               ((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize !=3D 0=
 ||
>                  fa->fsx_projid !=3D 0 || fa->fsx_cowextsize !=3D 0);
>  }
>
> --
> 2.56.1.dirty
>
