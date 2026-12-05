Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508925;
	b=E9SDZjgPqxIaFJTTnI0b36jMO0PzwLRFJ+oZygG9P/rujlBdOgREx6XbYEEJTybjyUvN
	 knoUnhJ9NO5B3+A7wFps96C+X3FBukScMiCZNujqe6jhoQHlK8xwxbIjF2ZUysEOjD7lh
	 cWntSp23xiEfzzX+1gA5JND4KY+VtHBdBoQi+yJ5KmXvo2Wl4843GlxihcY8S6Wu3cqyt
	 xwxcy4jd5VYrpu5SZVem2sMxRJhcl0r02aqTwlem+ORCid2aDay+uB0c9tl7tjT7Gzrpv
	 Dg74jAToFSv4yjcqscOhS2CgbRCYBe2U4byJUqxB77YEdliK2wZUZFd+yynK00ZQr4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
	b=lArh47lghJLMU0BO4S1KDfbhnY3AUgJMPPVitiY4FbZmtRe0qktIBeXQFqpzH9RQM/77
	 Xvk6awROAsJq/9228cJ8iOuaNDzGxYnaRANcJGrss6HIMts1Nhb+THiWyR1DW4jFUc0Zk
	 zmG2aqtWThNehzv0CQ6r0lfqzxDj6EXxSHs85uQYojstB0ltV/FwaPZS5oSKv9ri7GiQm
	 4OiXPCvngVMsOPv6s6aDV84HdXUxBYAjkNX/Kf7gLGkaT/WJ8WC5VtC09r7mYDaUmSc4v
	 uqhy1YADXsE/jPYdIpRMbvZTxLOnkdTQjXt+FrGIuJfEEuXFTHnWN1kFHvbonYZnrVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC1F606A332
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 22:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC1F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3005210a12.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 14:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508923; cv=none;
        d=google.com; s=arc-20260327;
        b=QcZEX4KgtVwXwGCIfOpAkbPZc3eOm9Tjkc/ir3JVD8Q7RVeU7GVd8DTWw77uwkpe0o
         iCe1ps23fxXwjT3RlPT5Zt9e4ZyQXaDvkUWborS6AE0SOwJmhkooD2jPQ6IkZ4tCA9WL
         4x8cHiUuLN/ZGqweWhz5MshEHfRaV4JPBYhJiise5LQz8g4D9QS/+DpKXZpQQmnV6Hdk
         mtIq38oOpNvL63oV5gkc1PkQ66bAMa0ZSISXNtjmzofRQhE9axArs/aphgkWH1ZVRMPq
         1O4fvIhId5eoQCIS4S5Aa/qxx7OVIjiDe5F0+7tWl3bTpwYiUQtGzIM8FiW3BIBb+ncc
         F6mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        fh=uC7J3bC74mPsF5WTJPkHHdgFbpo4gxJnulj26HllOJo=;
        b=GSsthc/jTBT0vVRmkRWfgl+vGgAzja6g96Hg1MptSnSqxZNmrx3umSj1NwsW2j2Ckd
         Bxv0CsLWzHYsNg3Dpfn7DCeJWv5jaI9ck0WmwMWtJWeUoU63dQOoP1TZAy2/r0MwUBZw
         3Nb+vnux2oPANn1WMz19+jQI+AZD+5NM5BqwtoEfh4CmHL9h6RvacfQfbk0fKEGe1UVz
         aKeDlLKy/yvRSAsB98GAADND+bMRw0sZrkd+YlViE6R7ywE0q4jYlovW00YWGW9j4FY9
         7RP7k12PYWxgPG5t8N2wF6jCKcN19lvAE/aN08j5PdZsAt6ZLCjRwhkKG/o8mZMTAx8T
         kBpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508923; x=1797113723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=nXivDgd3Vm7cyhMY0g/kwqEhYT4D0zdsM8UgK+9l/pBrhV0YVWOVJJBiFDhPAh+2MI
         L/KCoihm/WEjYkWT4w0IjCriLZMgytTUImIO1xDngE89BFa+RU8Ei5oWqQ/3K+y7eAbo
         6Gvi3N1/SjViJ7l/hmLo41OzJzpQfmj3/kelQqnHMSf1lVbtZYq+zXGXLBWIMfTtMBvY
         Qutx+nUI95Y4aVkrUwGUef90rOKoi+1PRYEtJoVygdtJI7Z8ZABrYQggQHkYjPCo+42o
         8qxNVS6j97a+4j1oYTTdwGODot2e2pjtyeAqxnwTwigqY4VI4PBQ7m1hLeGA7dPhzGic
         KdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508923; x=1797113723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=nzTnVDE6X2TCJxrDEIjn/ABLf9+/qlDJJzo/nIy55KA15i+1AMKiCPrJJFgwqtkmS3
         7rSACJ0dKL6pkJq6lYQLIyfqG0JBbbH/aYpRtqZgW5wTuncUZHDXVVPqAjqMtFUNLaLG
         AfIduTVZaatFjNVTCWp6UbKZWcydhyutAQ+5SNzmhQj1uKcJjmn6hGVAWbcQbFmkzUqK
         8lfTERJ3Y7klFYqzkZO/t8FQystScwAJMzRkVP0lqYNAapW6e/tJ5imUmAz+YGmV26p2
         RJVgsq1sw9DejuUXrUYQqv/rxpT7bVI7UaGtwOabSvDqu3ksJIVtSKyIwmkW9x16UDAN
         YTXA==
X-Forwarded-Encrypted: i=1; AL+hErEg2nE8Wf9X9LshPWmpTf3T0ApGo82kca+1XnDUvEp8pzTWQPibv69T6iSpZvOkQoEV95t/2NymeuHe3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEprNl+4HtUlE951NPE3buA5IRg6FBf/BElyzF1O3sYWCbavOGF
	TKgqd51hq/iYPs55pnR0xpqgoIOe8BRTzRS2gS+qd9oHnDYJFaBSQykHDyS7A/1dgQsPqGOPRUI
	aRn8l1ZAFCiyG6ibDEIHjhn+0j5TK5bU=
X-Gm-Gg: AZFdTZeZczIQbm24t8WzSTq8ldmAD/sboHGi2EBRYonGQ0QXszuJmIIs5IJ6mCP9meD
	0v1bciZ2nWNs9yW11mfkH4oTPWQNMiptnXHB3eSb5yVfIzcHDUnEfhHt2er1zmT2OSdtMfNyffP
	Nh28mbvVKxWoEvYKqePm7vUUh7hzj7hYusZ35ABLOXLL7poXX/Fu2MCzgCaS7pDCvdoQXEY2VG2
	iZkD7yEJqIVJLTLLTVU61r6EGj3mLu78oB1gZH2o+/q2GQWuJf41pIps5pvFCjTl0b/P4bNRiRn
	syw7jCQLiCPEVdPCEuXOc1qtimnK0LFxQCN35sroaDgDCMQl1hxWJA6Pe3Uvjjo5aJ44b9+CBsj
	CGOmxTklkLF1PJ7XkdXckh4Et+Ana8VIKvARlwvDFAkOBKDsZ1nUTaA29bclOBL7hpM1uJQ==
X-Received: by 2002:a05:6402:1952:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bcc125e79dmr3573997a12.33.1796508923162; Sat, 05 Dec 2026
 14:15:23 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 23:15:12 +0100
X-Gm-Features: Aa3M54polua73kDQsENCUFsmLgu8k9-cM1zwNi3a8stLrEqnvxJKQ1_-UgkUgwI
Message-ID: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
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
> Move FILE_ATTR_SIZE_* constants from the user-facing
> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>
> Move old flags preservation from vfs_fileattr_set() to a dedicated
> helper in preparation for the addition of masks to the fileattr API.

This is a combination of two very random unrelated things so no.

Please move the move of flags to the definition of VER1 unless
you have a good reason otherwise.


>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 26 +++++++++++++++++---------
>  include/linux/fileattr.h |  4 ++++
>  include/uapi/linux/fs.h  |  3 ---
>  3 files changed, 21 insertions(+), 12 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index cc1621d3b710..77e2f1bc22ad 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>         return 0;
>  }
>
> +static void fileattr_set_preserve(struct file_kattr *fa,
> +                                 const struct file_kattr *old_ma)
> +{
> +       if (fa->flags_valid) {
> +               /* FS_IOC_SETFLAGS */
> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       } else {
> +               /* FS_IOC_FSSETXATTR or file_setattr */
> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +       }
> +}
> +


Excellent way to make the code more readable and break into
understandable pieces but this non trivial helpers needs a comment to
explain what it does, similar to the not trivial comment that you added
above FSX_COMMON.

Thanks,
Amir.

>  /*
>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values an=
d reject
>   * any invalid configurations.
> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 goto out;
>
>         /* initialize missing bits from old_ma */
> -       if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
> -               fa->fsx_projid =3D old_ma.fsx_projid;
> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -       } else {
> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -       }
> +       fileattr_set_preserve(fa, &old_ma);
>
>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>         if (err)
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 79371aa93a61..d9e89e171f3e 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,6 +3,10 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> +/* Version UAPI's struct file_attr based on size */
> +#define FILE_ATTR_SIZE_VER0 24
> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> +
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd..f77e2b929f6d 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -240,9 +240,6 @@ struct file_attr {
>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>  };
>
> -#define FILE_ATTR_SIZE_VER0 24
> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> -
>  /*
>   * Flags for the fsx_xflags field
>   */
> --
> 2.56.1.dirty
>
