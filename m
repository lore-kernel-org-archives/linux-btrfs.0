Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513977;
	b=uAJPYuLqTDesv9LCT5/ozOMaVuNY4FBWO7C4CCJyVaDx6zwv6JnNaJQX50YEtvpPdwxY
	 8Tav6Lr/uInBi10mOh4xty31FLTjrUDuDB9FIb2xvQDyP+WgtlJy+zdfOBypH/Ph2Rlvl
	 YaOc5iq5lBr+BhMgA8yEyylPjRNrd1WQPhLbx2WzPu9iAeGguxylQ3z5ZI6daVHqwlSB6
	 wyGv4tnfvn2TvUX02Ay3xSyC9hwf2Jq7YOEMU77pWYrQvB6MSNvNxNZMPENu0gFtrJ+os
	 pqPL9xaunX5RlO1ocauKXWDXRAOKAj72OSws06qQaAnklcfXt52SnTrsjPbRXajR1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
	b=yJrR5jNC7hs3C6QeDVCP14e2R3NnGc4PPyiiz+lYKHti+4OwGVLd0ckyRK9EN5ApLnwG
	 qc5fZpBjwG5oyePI0CsbYIW0plOzHAHITP9/NbJH9i1qFgTP/Yv5JmnlIAlgw5WKFyi15
	 mT9PLBsRSPHBDRKkdIkpfZqY9JYYWZI6U876/0iM3OPYsp+5+kRcvMl9tyYltELxTN/ea
	 3aUMo0kPdQbX2PA6YonlkLoiCQxLXc8MUvThaWbR5Mc4C9QY0IwEgupGFqeeIddhTaQVb
	 khyHAoQcYnLQjTHAdLyPtVdqDRdfm6HIuQ+If6o+/zIk6bZiF7zNCRhALs1NyQfaQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aExpo0KH;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3E4606A330
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 23:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D3E4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aExpo0KH
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso21253415e9.0
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 15:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513974; x=1797118774; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
        b=aExpo0KHnpzvD//gkUgMGh9JbSOYZTunIpf8D1Xtqet2zj936P1JRyLSlBOwhAiIGq
         rqhMurq2TCp43qLIqJLdb/bRtEf02Si049ce5e+KAAzCeYgZgtVGY0R4lptBeQb0sjTD
         O+q+mJFVGAGi1fWEYOPAaQGKgwN1coNJ/PJew2oFBd6s75eIfRZlUCrdNZ9cQfBTyxwd
         uEJN19XDAGY8gI0vOj+ndidphlB/adz1L02V2Z26Z69irrkTNJVY+IaU4Oy66oLY71Nw
         xZCciqLSX/J1k9A05NTXC17ennwR6D80XCPVa3DrW1yAYG1bRDR7KscguYABB4Le6Kn5
         5PqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513974; x=1797118774;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
        b=rE/qXaUzokyX8xpEKetdOWXAw9sDFOoWEDONSQn+0Jc4rDbNU2g2Ay9sn7nwIXrNjQ
         Gysyrs14K5MRFtjDlF+PvpeWHaBnEnRf+J3YPXVAyMJdF5s2JG1D8jubk2QwQqDIoidm
         cBgFTghP7M/XfC2nZjjTDGc0oAQ/kyT7pAg/4NV6hXymiZo6nDKRAePfFrOlLHEoCSVq
         GwLjNNcu0+TBV7NqRqMeFR8nbMC3Z7XOrIvdWLj+uBOWxpUN+p5hdVrJV8vsaCYGz/Ew
         UVD7BFA/C/hqy7Iw3CedzTqjuvafRdhqpOcwJM2hYCMKxRjghTf91o2bQMV7Haw0FCap
         3JGw==
X-Forwarded-Encrypted: i=1; AL+hErEFZLGu8upXCIaPyeW5tmOakRe2ScVx2D4x16ala15fa2XzIcEqHF/IFE9w/bTxzVUKHD3VTn8CoeomHw==@vger.kernel.org
X-Gm-Message-State: APuU4Z973gCB+rHLAEiLh6LisD3vqwU4meIQ1OQzTrEaaZOYCQhbidPi
	weavURKZ4VfhCKJjYvy54OnE5CwxCbInvdSfxe4GkwSziuzk2kps+20f
X-Gm-Gg: AZFdTZeJOsPCxLJVRbXXelAE22B42jzuvhxQ6/jTmA/Im6SvhMjprv2Slan1CwElIkC
	wVtBESYHgoNIHBtP2/DiQMDSagJs4Z3mp4m1vBFUuN0W3oGnbh58Es6hN1rai+VGjvAviudfAU9
	52rAAMBN19MmSSCV+leJKu1cuPpF9eaz+zko4W9JIk3izT0APJkOiTX+qtfdbKF+rOSZa9PP5CT
	WT+JRght4GiAWwxjOvMPl4SG4ASnf+NQiL0TnUtpv2Fing3iaQk+p+ru9hrVq4Pu3BdqoDIsWK/
	VhBrZgiKjv4sQyOfxRunnzYxO+/KxPlb3CY+sheYxztAAP26+pu89Gt80+03y6NzxsBgOaerO3C
	IDGYIF0qicODSbjN8kyd8Hp7AdIsrIP4yJTBCYHNbSNr7v8aVQ+zaCppAXAHRP6tVK4O7GCjCAO
	IKuS1iN+bx7vusaR0KIUUUHS1x1A4TsR0crK7dhEvSpEQzabZH5Tx8L4bQgw9IVpO4fFCkLuQD2
	MFDQTGFSnqMbFB2phuHslDDc6HGG/22MYjQFeefedj2UZiedDj+fLUEJtJHlLwygBkr99VAFg1w
	rr9MnWpCpS2v2xPclIB5WRrP4w==
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr126003965e9.5.1796513974425;
        Sat, 05 Dec 2026 15:39:34 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm305683235e9.1.2026.12.05.15.39.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:39:33 -0800 (PST)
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
 boundary=e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 00:39:32 +0100
Message-Id: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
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
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-4-koray.fra@gmail.com>
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
In-Reply-To: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>

--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> Move FILE_ATTR_SIZE_* constants from the user-facing
>> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>>
>> Move old flags preservation from vfs_fileattr_set() to a dedicated
>> helper in preparation for the addition of masks to the fileattr API.
>
> This is a combination of two very random unrelated things so no.
Fair.
> Please move the move of flags to the definition of VER1 unless
> you have a good reason otherwise.
Yeah, I did it like this because the robot suggested it and I thought it
was a fine since it's a preparatory patch.
(Moved the SIZE changes to the uapi patch now)

>
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c           | 26 +++++++++++++++++---------
>>  include/linux/fileattr.h |  4 ++++
>>  include/uapi/linux/fs.h  |  3 ---
>>  3 files changed, 21 insertions(+), 12 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index cc1621d3b710..77e2f1bc22ad 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr=
 *fa,
>>         return 0;
>>  }
>>
>> +static void fileattr_set_preserve(struct file_kattr *fa,
>> +                                 const struct file_kattr *old_ma)
>> +{
>> +       if (fa->flags_valid) {
>> +               /* FS_IOC_SETFLAGS */
>> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
>> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
>> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
>> +               fa->fsx_projid =3D old_ma->fsx_projid;
>> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>> +       } else {
>> +               /* FS_IOC_FSSETXATTR or file_setattr */
>> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
>> +       }
>> +}
>> +
>
>
> Excellent way to make the code more readable and break into
Nice.
> understandable pieces but this non trivial helpers needs a comment to
> explain what it does, similar to the not trivial comment that you added
> above FSX_COMMON.
Ah yeah, makes sense.

Thanks,
koraynilay
>
> Thanks,
> Amir.
>
>>  /*
>>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values a=
nd reject
>>   * any invalid configurations.
>> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>>                 goto out;
>>
>>         /* initialize missing bits from old_ma */
>> -       if (fa->flags_valid) {
>> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
>> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
>> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
>> -               fa->fsx_projid =3D old_ma.fsx_projid;
>> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
>> -       } else {
>> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>> -       }
>> +       fileattr_set_preserve(fa, &old_ma);
>>
>>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>>         if (err)
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index 79371aa93a61..d9e89e171f3e 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -3,6 +3,10 @@
>>  #ifndef _LINUX_FILEATTR_H
>>  #define _LINUX_FILEATTR_H
>>
>> +/* Version UAPI's struct file_attr based on size */
>> +#define FILE_ATTR_SIZE_VER0 24
>> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
>> +
>>  /*
>>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via eithe=
r UAPI
>>   * flavor. They must NOT include flags that are read-write via one API =
flavor
>> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
>> index a13c7b32a1bd..f77e2b929f6d 100644
>> --- a/include/uapi/linux/fs.h
>> +++ b/include/uapi/linux/fs.h
>> @@ -240,9 +240,6 @@ struct file_attr {
>>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>>  };
>>
>> -#define FILE_ATTR_SIZE_VER0 24
>> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
>> -
>>  /*
>>   * Flags for the fsx_xflags field
>>   */
>> --
>> 2.56.1.dirty
>>



--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxSgtAAKCRDmj22qf5IG
XDYOAPkBPXI0PWeTIstR5LukrbDqlt1u4Y1wuWf91gALvX+/2wD/Qt29J/xGsQcS
k4UaLw2CA78FqEKISZiwpCtx1OGgBQA=
=1JoT
-----END PGP SIGNATURE-----

--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc--
