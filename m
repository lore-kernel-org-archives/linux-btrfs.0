Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943574;
	b=UWDs1U3c4FaYxHktNLr2v9nWoFMzV2nYJQj28CSdjJP+/9oE0UXyJE7VS5cZqU3T6f6U
	 x10NWl+SIEWvujJB39Rdgtc9RJlEKgnFVjnV3yk2lfiH19FvgSUcZEHzBi+0MSW6QPou7
	 kXPASt05zJJ8KmHmfZ6MFV9cWzPP95Les5caqktQMR/W7UpjsiPNa47ar2v+mHNrtjcwq
	 F+YyOqGno1oZaqdrAMSoiKUaJ5LZhB34RvD+fuLhxErZJFh6m4UjqFg3B/4BLtQZeOjuz
	 XiotVY9ZRWsvOzMKYW3tV16JfM3ECZUGnX7DnZdMNP44BzaLfP8nl/629IYljXpIujQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
	b=O0NSCG1J2A9HPVuREZ2jZuschbql+n9KTdG1R8WLrpZJcAm6xwpu2TZTMX7hTM6+WY73
	 UsA82NBKCOODAuqaBxbexLI0osOD5auLYYCtdfZPaRrtIEsffm0GTa4VF1ttRlU2IzgvH
	 y7C1+eK0zwuK9nrduvBrU9cWoUBbcPp6cwGJH7D4q+R5Iwh0x2oKjV9OM6o4QtgnjYBVX
	 o+p5hFNhMrbBb5Ppn1MT5m2E1VUhLZkTZdANlB1wWlcxRX4A5DEHS8TN05krLGFlhNQNv
	 Q2b7QJxbMrVCb/ct5bEvqL4afdLWoBDAfDWL8bK+7BcZNye+mIzhoXnPTY9aei2QGYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSeC380I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E8A606A31C
	for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 09:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E8A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSeC380I
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso12696464a12.3
        for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 01:12:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943572; cv=none;
        d=google.com; s=arc-20260327;
        b=YRyLAwwbHP1U6oA3pGQgQUof8knGuaOeDmzhVoyd6oyjQmUB5E+Sbz77fFUak4wD65
         cdqquIk+rvfjfwzpoWdBnp5h9tNcoQ3x2E0GZWIdwxtnBdTtZllZaTePKMBcBT9+EV7K
         zr9TtGaFPlkTlvLk65/4TXjq/bnn7kzvzQHd/5q2IRA/J2NMM7RIta/sVws3mj5Byfe2
         956yHd5a/QgTrsbTt+m93592iaPJBChF38nT49n0d7FfPllowNHuhv8U4SnXKWdUZ9sw
         BFAyOcIVmo7tUqhjZUbQNmuvDL2+nHRjEaxDz6II8C4k4t5VKZrVxbArmRJiFlt9lDSL
         8FSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        fh=EdnBC0vEo4rn5h2hodEljKRW51DAIB9yI2oBoCPUb7U=;
        b=lBbzlc4h/bb5CsyLKHFzohzevoVIZUyKEpAndn6J14U9hdQWf2sl6pRTNYG1PyVZe2
         09X+nrq9g0XqhLq9RcqM4L3tETmn5Cb3Ewn4TvqPx5fKUkzUzRzS8L9gcM86SPjml25c
         FSSSDID5JTXvw5Z+OOyvUEa+qFvmR5NHGEk+GJZk79Ob52ipSb4oIGC7XxmvUL1fKzBa
         YSh7QIBEcrqxwYXTpoIu9Y2GjE7kWmtrtR9eO85EvqXAxjSWuO4/3FnN2391WvRRsQQP
         EAAPlY0mx6uCg3A5yYPRLUy2S7dkS+d5+PzxUyB4DpcFfJOL6UdWX8TK1OzOyFe1drFJ
         49Qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943572; x=1796548372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        b=xSeC380InsuYMs5MKzUEmFRkS9ZfG57fpzxBlAFfMv9T8IqjgKN2mm6TLNmNcvgOdz
         tuMGG+wyuIpa/YUBm6u28nJyCZ2ZDMOWlXJ3LJabZM/rWipk0j6jNsMDdiHYacJZUWRj
         XVx4G7wQEr4zC9FbgEFHVCdknU3K3W/yFeVbcV4Ed+gbZFkmx+68vZR7Ypr/GzRBAXFA
         FrKfhjrVmJ8PBz1VkyL8HKC9C2vZiUpCszhx4/so/8LKFr8j0vHKmeaMQakM0aXPvGXF
         uWYXecHrPEDAAtB0lmHmzsbpaRcyTyb9BGFWtN6Hf+DLa6C/BLAUHCn/5O3+dlg70cR5
         1Eng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943572; x=1796548372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        b=o7nc5lvHuC0hVCgve4fKTNGA4AV8Bqu2xqD65quxAWoddRqsl6RnLGDhQBf0tJ3u5r
         3sAr7EQDg5ceWSijp1EnpvdbR2TTk16z9zZMPgxX3RDABfKSQBaLomQklXro3RkJSqYq
         ewxXJldJ/ho+8DO2ws046FXd3g1LCHi7nWF5IBkWwGpHYCmOzTTD7kQc95LU6EDVMNOE
         q5qC55byizj11LvulSW8KQRs02qwi4gaTmkse9kB8l7iglF7EIzVV6QxyvsuAHhGoic3
         XHRTkBfHD+N7JVAA1neK98OpmKD2vuyhmLS7UwIBNC3TLdYCopVCk/s3iEKDFdqUUb7I
         OqPw==
X-Forwarded-Encrypted: i=1; AL+hErF2Vf8Davh4mfpH51v9mMqsnoldzqk9ugYgETCxw39I5NHKqDacCYF6AZfP9ZZbwGBQ2JFEVyZEy2ZntQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9wBxPCA5UrG+eYF+RAcs7vEHHvmTb1/HqDJspeMQ6wGNpHwNA+
	gOuSgvM64SnUkMvhCO3s+LsSn8V1AQrtbhYeTEMGiOZs9E1+zCqWbqefPEqEfrlqNz87HtT4VJ7
	37Ek3uXGbKFyMrBc33ko171JbEFlxLvs=
X-Gm-Gg: AZFdTZeXTgLP8uDKFTF4n1xrQkrf+p3O3M/hlZmOTTCxPXoDQnZ/E5TWf574ddu4NZ+
	jXcH2LBhEuFgQmugeKoqIHXiqo+zAv4MqHR7WMYT7p79Bid7ZuV2pWL6XxEhBnUSxVGeK6Ybvzn
	XMIMdfnbnP8Is6wij4O2tPnVrD/XiGgWTq8SYa1ZHtFq8PCFRzXC5Be+xRh/z6YkmeOUs+4p6+y
	ATHf0oUpHhvrQYE4MyvVA/Zg1jALIRbTXCR/O/l91u69+PmgkE5HgMLlv7Zvk2h68uNosUXa8QK
	pq4zWfk+VyoXqhEZb7fDZKvdN6lm81ih3N75jJg6TnTGNp4+Yuggpc12CpvxVhBg65oN9k6QO1V
	LZaXINr7G+Hi9tjWo62TZwUmpoodf30ZTgNN7CkRoqP+2fHaHsTVNSqQmtIlqG5LoGfugDmgKFY
	CIVrY0XzfjGo2Oy7tW
X-Received: by 2002:aa7:d849:0:b0:6b6:e6a9:bf45 with SMTP id
 4fb4d7f45d1cf-6ba37cc0d05mr15287514a12.5.1795943571872; Sun, 29 Nov 2026
 01:12:51 -0800 (PST)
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
In-Reply-To: <20261129024233.2361718-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:12:40 +0100
X-Gm-Features: Aa3M54pjeJHxxAwBeb-ZLcmUKXSy9VxN5ZeKsuRbalKbX3nqGfUdWvqpdGNXJ14
Message-ID: <CAOQ4uxhDteU-jEoTk4UvXqPh-Jb3VJSo42BRMZMPo2tiU=yzNQ@mail.gmail.com>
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch ntfs_fileattr_[gs]et() from the legacy FS_*_FL flags to the
> modern xflags (FS_XFLAG_*) fileattr API with masks.
>
> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11

You know you are not required to add this tag anymore. Some vfs
maintainers would prefer that rather than specifying the model and
version of LLM to describe the how/what you used LLM in cover letter
or notes, which you already partly did.

I know how much extensive personal effort you put into this patch set
and for me this work is a great example of human+LLM synergy, but new
reviewers don't know that if the scope of "Assisted-by" is not spelled out.

So my recommendation is to drop it and add a small section in the cover let=
ter
about the essential role of LLM in auditing all the filesystems and all the
possible UAPI compatibility issues with legacy UAPI and internal vfs api.

Otherwise, this is a very clean patch and very nice reference example of
how to convert a filesystem to the new masks api.

Some minor comments below

> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 109 ++++++++++++++++++++++++++-----------------------
>  1 file changed, 58 insertions(+), 51 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..34acf9333c41 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -155,31 +155,38 @@ int ntfs_file_release(struct inode *vi, struct file=
 *filp)
>   * @dentry: dentry to report the flags of
>   * @fa: filled in with the flags of @dentry
>   */
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
>  int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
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
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -207,11 +214,9 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
>         bool forced_immutable;
>         int err;
>
> @@ -219,44 +224,46 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> -               return -EOPNOTSUPP;

Something about this feels wrong, meaning that the filesystem should
protect itself
from getting called with the wrong fileattr and not fully rely on vfs
to do that.

This over trust is probably part of the problems you see with overlayfs
and also creates problems with ksmbd over ntfs.

We discussed at some point a replacement for this helper - I am
not sure what exactly it should be called or exactly doing and maybe
it even needs to WARN_ON_ONCE() if an internal caller passes
unexpected fa format, because this function now expects a certain fa format=
.

> -
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> -               return -EOPNOTSUPP;
> -       allowed |=3D readonly;
> -
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_CASEFOLD_FL;
> -       if (fa->flags & ~allowed)
> -               return -EOPNOTSUPP;

It is very surprising to see this hunk removed when reviewing the series
backwards ;)

A commit should explain itself without relying on the reviewer keeping
context from previous patches, so the commit message needs to
explain why those protections were removed.


> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> -               return -EPERM;
> -
> -       if (fa->flags & FS_IMMUTABLE_FL) {
> -               new_fl |=3D S_IMMUTABLE;
> -               /* Do not persist an immutable bit derived from the mount=
. */
> -               if (!forced_immutable ||
> -                   (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
> +
> +               mask_fl |=3D S_IMMUTABLE;
> +               if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> +                       new_fl |=3D S_IMMUTABLE;
> +                       /* Do not persist an immutable bit derived from t=
he mount. */
> +                       if (!forced_immutable ||
> +                           (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> +                               linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE=
;
> +               } else {
> +                       if (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE)
> +                               linuxflags &=3D ~NTFS_LINUXFLAGS_IMMUTABL=
E;
> +               }
>         }
> -       if (fa->flags & FS_APPEND_FL) {
> -               new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               if (fa->fsx_xflags & FS_XFLAG_APPEND) {
> +                       new_fl |=3D S_APPEND;
> +                       linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               } else {
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_APPEND;
> +               }
> +       }
> +       if (rw_user_mask & FS_XFLAG_NODUMP) {
> +               if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> +                       linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               else
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NODUMP;
>         }
> -       if (fa->flags & FS_NODUMP_FL)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> -       if (fa->flags & FS_NOATIME_FL) {
> -               new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> +                       new_fl |=3D S_NOATIME;
> +                       linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               } else {
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NOATIME;
> +               }
>         }


It's a bummer that email review has so much diffstat for what is essentiall=
y
indentation. Sometimes we need to accept that but I have a proposal
If you like it, maybe the diffstat will become even smaller.

      if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
              mask_fl |=3D S_IMMUTABLE;
              linuxflags_mask |=3D NTFS_LINUXFLAGS_IMMUTABLE;
      }
      if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {

[ no change here and no else ]

...
        err =3D ntfs_ea_set_linuxflags(vi, linuxflags & ~linuxflags_mask);

consistent with inode_set_flags(vi, new_fl, mask_fl);

Whether fa->fsx_xflags check should be logically in the nested scope
is a matter of taste. I personally like better the smaller patch which
is easier to review, but it is not a must.

Using linuxflags_mask instead of the else is definitely better IMO,
because it makes S_ flags and LINUXFLAGS handling consistent.

WDYT?

Thanks,
Amir.
