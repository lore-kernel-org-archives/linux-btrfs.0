Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513699;
	b=JOzdgcyDaEgA8bqak2Afqi0GAsAyR1cBDU9T9+L35tMqSnjFM2i5pRZT+WsdBKxzpPao
	 1SS9MANfISP/QRMUvbB11gjSnMPnYR69TYB7xTAwUPXknNJH+ao/7fUv8kbxeRDS2wncR
	 jBayyreWCDPkjCPvTJlORFSWZFXBro6/RCPWbigXBaaQE3ohlXqz6PtHOosN4L02c3J2v
	 Q+EOTJJKlN8d1t4YQiYtTyPSex7ts2FQ4XjWnO2Aw86zp5jHHVulQfH+aiitZ0V9Umqu8
	 Xog8ZMq6jFn9qC54Qe+tfgeb858o5I8uyrU8UjEVZJHfVIhw86Uy/O6mlA+uAtcfDeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=6R5Qi7vCgJlk8rBjK6GO5kTHDD4pEW4bt4Jk8VjhVy8=;
	b=uuWWya3GqXhv4OoV8TJMocoLOwctkH+T9LSEieELqaqJt+DxSG6owTo46sW/+ldHR4PY
	 rtXzAH3zR1WvVPYVKGPhmFj8hEpjgenJJecFXwfgT52/Pmb8ShwyYoSVHkGDX6K9sdstM
	 y4sZVyWYhgt5KMOwaZulfxM+FcWSOvp3EkADc2Ijwl7gKsX+tGJ2cdPmYQLVp2z5FH2ov
	 wY78M8B58StHHq0qke2xgBtu7oZm4+YDTSQzmV0Zj/S8pd/gAg/ftVBMcq1cJC5kjNDI9
	 V3mMbWzSjUWSV78N/www/vA6L37XvgC8DY+GHeJTO2PaYCqOjaJ/8tDBjPh5gLg24og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWF7M4F+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FC6606A333
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 23:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FC6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWF7M4F+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1350992f8f.0
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 15:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513697; x=1797118497; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6R5Qi7vCgJlk8rBjK6GO5kTHDD4pEW4bt4Jk8VjhVy8=;
        b=DWF7M4F+Tvp2OZ30LajG3QSkooOag5DKti4qR3TVGE5LCDwrNqqRZXN7yKaTOENjEd
         q7zERbYsKtcfHm2ireEa5JEjuH7jySuk0fEqWTg8mMwten2rtdzzDYVw6+AXzOha9zg8
         ygjd+OqMvXNzyWi6fPsO0Y0r9y7q81DFpMN5YohNqGJvk5hxIAyvAZSJlgap3ZlC5o96
         3nhJzGMLU9jjc2Iu0UG2JmflAyJHYVdHDMj6fE0PuYfUlTRwASfu+WwV+gcbdhJfw2jS
         ZdkS0P/aGw0AEAUXzDIc5fnFhTMK5FRTU+gmLFAnKBqNEyKjxBDzRswWSZhMhzwpxk56
         2pcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513697; x=1797118497;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6R5Qi7vCgJlk8rBjK6GO5kTHDD4pEW4bt4Jk8VjhVy8=;
        b=qzBxkG4+XRXm4tjjPLubYW6UCYgX6GrybXSVd0Hp44hOB6not8WTngpPqkBqRkk96w
         yrf10UOYp5danMxocbuDEEaL8ZXlvVh2SYLFSGZW0kxGwllXgVUO81tcxTS+jU94sFcy
         4AH+0p+4yWpMhWq3f5d2w7zeJLc4uCmGtJvOhQCmjGqwcIlsbERjFkPhG7MQ83AOWTRh
         mZ8urHwSi6j1maePQfhb5o5QNU7PjlY0MEY0HQ8U1Q79ovcGIJiTHwu2qvN76J1CuNGH
         g3nNETblw8RtxCPytoccI6L4DdrLA41gpiV4U0bDvlQL+MAOz2VhheePx/V62l0fAa2H
         1dvw==
X-Forwarded-Encrypted: i=1; AL+hErEoj4qFeI8XBgOJbD7ZPZ4gOLdlHrYCE9sWKxht4GDGtQYA45C91KUGzKdyeQfhjJorpt3BCfhW21P+5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGCi0Woi2ECTlfO32n+uKMq2x6FPc9uD835l0jUOEhWQHmKtY12
	MbjAMFkd9BiKmMxHCvl442ff4FsavRDuoMPs+SWw8f5rksT8iitPHalq
X-Gm-Gg: AZFdTZd2rva/G+5yUjjbcKD9Cbps48NL2ALWK+B7w9tJ4YOAPtabU3iZZK5rVRkyqDq
	xb8bgx0WUDmLfu7y3lVeFbVls0uIHiIq0W9KdsAx12kYYM+pjuDOBJm7ahG+Fa7C6Y8ZcjZAi8z
	t6XX0iiHcDaCfPpKr5unso2yfg5K+KSk/q3/jMrZchwLSQq780+UveEinXh7/En9TI8FCTq9vzg
	QoWO4Vlc9Gl8ohDid1iDpKH7QezZSlubuPSrAM0PCkUPZtFufiiUhPXBqTtH1M+a/IiavrHMLn6
	TSZ1WqQxajMsj2KUhJ9mFmfB81q868kvJehCHV+kY5Gn3MrGW7K+wdnhz8XHWVsEfIqyAksLUZ7
	8/N3lHqDJ0WN0qln9dlTzMUPx8fpw44cNPUxBk+deNeOZsoPoBJdAnTXTaQtD726Pkni4z+AZU7
	g1du6LBZYTPmD0Hl1BvVmrXdK6XABpOR4YsDb82S5rWsO6mf9qHtnuWxhl/+aEFJJPaQ53wmuP2
	FfLlugM7jh3v8D27EDUHyppKz9b3aG/bin65qaj3hSA5Kj6dkGEN8ZVwxZaVzgLHbfqRH6F5Wa7
	nzZX87crTOoeG/xIH1zt0W92UA==
X-Received: by 2002:a05:6000:178d:b0:4bf:2f91:dc71 with SMTP id ffacd0b85a97d-4d1e9b208e1mr13185715f8f.42.1796513696964;
        Sat, 05 Dec 2026 15:34:56 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm13389752f8f.0.2026.12.05.15.34.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:34:56 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=fe9055f17f573ee46d13474a5d7074beb4586a3644924d54c0df95c89156;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 00:34:54 +0100
Message-Id: <DND6YDOL0ZNG.R3W78UPSIB7@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v5 07/12] fs: add missing FS_XFLAG_PROJID xflag
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-8-koray.fra@gmail.com>
 <CAOQ4uxhX6jOwMJ=NEi25QvUG2Rb4LVg2zFO7nKqYLDUoB1SR8A@mail.gmail.com>
In-Reply-To: <CAOQ4uxhX6jOwMJ=NEi25QvUG2Rb4LVg2zFO7nKqYLDUoB1SR8A@mail.gmail.com>

--fe9055f17f573ee46d13474a5d7074beb4586a3644924d54c0df95c89156
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sat Dec 5, 2026 at 11:08 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> Add FS_XFLAG_PROJID to the UAPI header and include it in
>> FSX_FILEATTR_MASK so file_[gs]etattr() with AT_FILEATTR_MASKS can
>> advertise, set and clear the project ID using masks, while keeping it
>> out of FS_IOC_FS[GS]ETXATTR and non-AT_FILEATTR_MASKS callers.
>>
>> Add FSX_FSXATTR_SET_MASK to specify xflags that are settable by
>> file_setattr with masks on non-masks filesystems. This macro is then
>> used to validate input xflags in fileattr_set_from_masks().
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c           | 32 ++++++++++++++++++++++++++------
>>  include/linux/fileattr.h | 12 +++++++++++-
>>  include/uapi/linux/fs.h  |  6 ++++--
>>  3 files changed, 41 insertions(+), 9 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 8b9785447e72..7bfd7651d1d8 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -138,6 +138,8 @@ static void fileattr_to_file_attr(const struct file_=
kattr *fa,
>>         fattr->fa_extsize =3D fa->fsx_extsize;
>>         fattr->fa_nextents =3D fa->fsx_nextents;
>>         fattr->fa_projid =3D fa->fsx_projid;
>> +       if (fa->fsx_projid)
>> +               fattr->fa_xflags |=3D FS_XFLAG_PROJID;
>>         fattr->fa_cowextsize =3D fa->fsx_cowextsize;
>>  }
>>
>> @@ -208,6 +210,13 @@ static int file_attr_to_fileattr(const struct file_=
attr *fattr,
>>         else
>>                 fa->fsx_extsize =3D 0;
>>
>> +       if (fa->fsx_xflags & FS_XFLAG_PROJID)
>> +               fa->fsx_projid =3D fattr->fa_projid;
>> +       else if ((rw_user_mask & FS_XFLAG_PROJID) && fattr->fa_projid)
>> +               return -EINVAL;
>> +       else
>> +               fa->fsx_projid =3D 0;
>> +
>>         if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
>>                 fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>>         else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowex=
tsize)
>> @@ -290,8 +299,11 @@ static int fileattr_set_to_masks(struct file_kattr =
*fa,
>>                 if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
>>                         new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
>>
>> -               if (fa->fsx_projid !=3D old_ma->fsx_projid)
>> -                       return -EOPNOTSUPP;
>> +               if (fa->fsx_projid !=3D old_ma->fsx_projid) {
>> +                       new_rw_mask |=3D FS_XFLAG_PROJID;
>> +                       if (fa->fsx_projid > 0)
>> +                               new_xflags |=3D FS_XFLAG_PROJID;
>
> Where did this > 0 come from
It came from me checking > 0 for all 3 fields, which then I removed but
didn't think of changing this one.
> All other places including fileattr_fsx_ok() treat this as
> if (fa->fsx_projid) or
Yes I agree that's better, changed.
> if (fa->fsx_projid !=3D 0)
> if you want the uglier version of fileattr_has_fsx()
> which I anyway suggested to convert to use fileattr_fsx_ok().
>
> Other than this nit, nice readable patch, so:
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
koraynilay

> Thanks,
> Amir.
>
>
>> +               }
>>
>>                 if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
>>                     fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
>> @@ -326,14 +338,14 @@ static int fileattr_set_from_masks(struct file_kat=
tr *fa,
>>         u32 new_xflags =3D fa->fsx_xflags;
>>         u32 new_flags =3D 0;
>>
>> -       if (rw_user_mask & ~(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK))
>> +       if (rw_user_mask & ~FSX_FSXATTR_SET_MASK)
>>                 return -EOPNOTSUPP;
>>
>>         /* Do RMW. */
>>         new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
>>
>>         /* RMW filesystems only expect writable fsxattr xflags. */
>> -       new_xflags &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
>> +       new_xflags &=3D FSX_FSXATTR_SET_MASK;
>>
>>         new_flags =3D xflags_to_flags(new_xflags);
>>         new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
>> @@ -357,7 +369,12 @@ static int fileattr_set_from_masks(struct file_katt=
r *fa,
>>                 }
>>         }
>>
>> -       fa->fsx_projid =3D old_ma->fsx_projid;
>> +       if (!(rw_user_mask & FS_XFLAG_PROJID))
>> +               fa->fsx_projid =3D old_ma->fsx_projid;
>> +       else if (!(fa->fsx_xflags & FS_XFLAG_PROJID))
>> +               fa->fsx_projid =3D 0;
>> +       /* Strip PROJID now that we've used it, old format doesn't have =
it. */
>> +       new_xflags &=3D ~FS_XFLAG_PROJID;
>>
>>         if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
>>                 fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>> @@ -443,7 +460,8 @@ static int fileattr_set_prepare(struct inode *inode,
>>          * namespace. Enforce that restriction only if we are trying to =
change
>>          * the quota ID state. Everything else is allowed in user namesp=
aces.
>>          */
>> -       if (!fa->has_masks && old_ma->fsx_projid !=3D fa->fsx_projid) {
>> +       if ((rw_user_mask & FS_XFLAG_PROJID) &&
>> +           old_ma->fsx_projid !=3D fa->fsx_projid) {
>>                 /* Caller is not allowed to change the project ID. */
>>                 if (current_user_ns() !=3D &init_user_ns)
>>                         return -EINVAL;
>> @@ -488,6 +506,8 @@ static int fileattr_set_prepare(struct inode *inode,
>>                 fa->fsx_xflags &=3D ~FSX_EXTSIZE_MASK;
>>         if (fa->fsx_cowextsize =3D=3D 0)
>>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
>> +       if (fa->fsx_projid =3D=3D 0)
>> +               fa->fsx_xflags &=3D ~FS_XFLAG_PROJID;
>>
>>         return 0;
>>  }
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index adb586e21fd5..8dcabbb294fa 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -52,9 +52,19 @@
>>         (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
>>          FSX_DIRONLY_MASK | FSX_MISC_MASK)
>>
>> +/*
>> + * Writable xflags for filesystems that don't support masks.
>> + * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which =
lacks
>> + * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
>> + * Include FS_XFLAG_PROJID here so masked callers can use it to select =
project
>> + * ID changes on unmasked filesystems.
>> + */
>> +#define FSX_FSXATTR_SET_MASK \
>> +       ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>> +
>>  /* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MAS=
KS */
>>  #define FSX_FILEATTR_MASK \
>> -       (FSX_FSXATTR_MASK)
>> +       (FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
>>
>>  /*
>>   * Merged interface for miscellaneous file attributes.  'flags' origina=
tes from
>> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
>> index d402db1a2254..337bb00b0e64 100644
>> --- a/include/uapi/linux/fs.h
>> +++ b/include/uapi/linux/fs.h
>> @@ -236,8 +236,8 @@ struct fsxattr {
>>   *              suggests a preferred extent size for new allocations. (=
in/out)
>>   * @fa_nextents: Number of data extents in the file, read-only. Filled =
in by
>>   *               file_getattr(2) and ignored by file_setattr(2). (out)
>> - * @fa_projid: Project identifier. Used by quota systems quotactl(2) to=
 group
>> - *             related files. (in/out)
>> + * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by qu=
ota
>> + *             systems quotactl(2) to group related files. (in/out)
>>   * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value=
 of
>>   *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred=
 extent
>>   *                 size for CoW operations. (in/out)
>> @@ -294,6 +294,8 @@ struct file_attr {
>>   */
>>  #define FS_XFLAG_CASEFOLD      0x00040000      /* case-insensitive look=
ups */
>>  #define FS_XFLAG_CASENONPRESERVING 0x00080000  /* case not preserved */
>> +#define FS_XFLAG_PROJID                0x00100000      /* project ID */
>> +
>>  #define FS_XFLAG_HASATTR       0x80000000      /* no DIFLAG for this   =
*/
>>
>>  /* the read-only stuff doesn't really belong here, but any other place =
is
>> --
>> 2.56.1.dirty
>>



--fe9055f17f573ee46d13474a5d7074beb4586a3644924d54c0df95c89156
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxSfngAKCRDmj22qf5IG
XNJIAQCCmNUQV1j4Q/PvNw7/1lOX2/XhUUP0Nm5aJuJm0IhtZwEA8coNAxPmF/F2
CuH4vJTdjT++MgP+vPuW8QAdvqkJzQ8=
=x01o
-----END PGP SIGNATURE-----

--fe9055f17f573ee46d13474a5d7074beb4586a3644924d54c0df95c89156--
