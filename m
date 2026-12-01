Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156540;
	b=KFkX1TVD7YsF5gSOzMaor8aSufKs5zN/DHgeZhvuesMYQw7x5E8j3EM5izi7T3+IqeJg
	 huC7y9ldxA1BoJO7pZHDuIUvot6P94e38CU+n3PgmWTrGVXQLHSysA4PZdhIFw5qawtdl
	 gMA+GyxWDl9df3xx1enmc+ybh1SCjsWk7/frjBHxZo7HM7sVRsE4e2DM84NURsCamHwKT
	 rlJSLQvKgpfMtoVKsC0yPsBl5TtBEtUvqoQ+OhsiNg2V04B2OYD5JD1o0jq+xPK3anQj+
	 tAFxpyFb3ZMu1zJo4Oq1yqkFNnsKNlM9vpvbxwapJ0QyRGxaLvUsjyN0Sq7FUbMnGig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
	b=NEldmQWpCKpt3oRCSKIQWlx/mS2YeBJLUzf7XOm3E0LoQaSJZhFRI2cg49ynmAY3B+FK
	 lUUml4aGYLzDZejrFdZ7iNe1W5b6HFWf+VKwUQ1Z/t4EEcxiCeIwVtBrrYOb14TAloo1K
	 RoaZ5f74GXIbKgLw9UsoNvzzvlLVJsYabUu+njHW2tueh34ZqYAMfOfaKoMtKurEbLoTY
	 SF+A+wrMHCjJWI0q393pli8AqBrdJjk6hed8xH+obCIv92fSuF7xvwQpn8vF5oHBIsBL6
	 YuUURPWZODITQj3UYI/gw0cd7SQY85JVEsY/Tf08BbsrpTSNYQCUsGZJ4R9Oyt4Z32A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C68606A320
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 20:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C68606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so8429415a12.1
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 12:22:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156538; cv=none;
        d=google.com; s=arc-20260327;
        b=Sva0iT6tlZYbLKtsc2fPHATT3wf+WYmqNQxNaMZ0VFF6ZkDFnkQV844oZg2WA+FGl3
         LNHzzMdDOjRPwiAVfBNt3PMDnARBwzNC0ghrlwkn+VyUD0eX0UcWJrIlz6a9cGnkqzGz
         kneNH2DPu0z+P5Mq7VpgvHnrnXCNcTWt99XyE/7hWavDThj9v66XF4cfo1h3Vmg5FDI4
         jUhE7PyQyLrn2RwEElnq0+/S+OHe53gUcLmrRu13ygpbG5VNsxkrwMihLHPc0loNhN5R
         2ktVhHraTv52Ys/zMPAk2C/fPC7mYIUK1jexqjkUWjdJNpB3aAhdK97UwFnxJ06fPXbM
         zTPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        fh=in0XBcL/04XdFLpsHuuFEu4Ab6B7V2LTA1CJCWBJj7o=;
        b=KAI6Opi4Pm2HkbKLCRKn3uWKnAtnd8ghArfl7IdVPNBpdEUKk9goK02WkE9Xn9vs5S
         E1ETH02AXYkE5KzFp/Px6JAfqKu6GELbWxGgWkW64Ewk8SL/Fz7Z8s1y6aKqT4P09CG+
         Kt9niclB9O7vBNiC8hRO6z59RsgFWmpty15b2Hxn6yqbsUWaJS/lrpCpTy236o9ZYrSd
         IqAoEsSZ/Qtt7GM5jrXdzJwDfQulrTDxo94rUBh9Dbm84i07p1VtqaJIHA/jY/S70KQE
         WEmN0kOjgSiOqiRLnvgpUOpSIBjZ/Y/VmddgGibWtFvuU3TIHtNLkY9uKHL+66CwiSFI
         ZRLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156538; x=1796761338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=feHDS44AVqM+7+7glFDNRYVkJZJEpQ73h974LPrnr8enG9HGjhV/x07yKGnPuEseJn
         e649jAeQUK76JSzbVe3PWOIEELOBA/PO3PFyKL1/YIMQszFojiZiR/AOBFE5pHe1y+ti
         rViCdYRdfaDFgFGK2wnZ1VoG7SsY4Cyto8IltsmChh56nwaH3flQ4N2D5xbLDcRPDMxw
         67POoQVFdq1AeCLGb/+os/KCK9Ebh+gw+TlGPKBduWISsvb2Nn+VlR2YrOgejkxSSYow
         xdWAs6IGbc9m79h4R37r3V/rqmqQhp043LkLleT4DJDrLe2oXsgUTPsG/M7KBX5/+QCr
         3dgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156538; x=1796761338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=1XImL2ON9oR6jjaH7FEkdhv8pW3SaeZGe3trO7mNeUSLpPKzlCmqbXVDXP4SHLwi3T
         jLt9WokzpIJgdtXSHmTpZNBBOR57UXOJ1Qb88UzHulckMF3uaankwpTjv0Lmm3C+WXNg
         tAE1QjqwMvVkFe5GYidnuTA3QqAFWO5S7QJlYpNLHxXX2sT9MDmtOacCfLb9cK3z/AJQ
         r4uK0m8/f/CS2euoPHRckVuv2gec/F0o+/ImUSLrv6tbTHAkyVvtYrwU3Qrz9Hx5CrV5
         TtlLdjEFLM9b3P0Z8Tp63tO2VSXjSL5jJ0h9Bfv1UVEX27Vf9OtEUOIy9lLKS29RPxG9
         oUjw==
X-Forwarded-Encrypted: i=1; AL+hErGrKqNwdsginjDkvvV0HIPB2/a5WZE32XO83Xrdcf+RR/JNnulwkjC59Y02AMv5+IuhrKAwOAhOUx7qnA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8mcHhYdi2ZFbt8XOS+6ePVExFs6SDlGt3uLKq6VT/dQmV/iTeE
	NtM9k2n1b5b6W8ocm0Y4sIJoBFVXbjxLocffMCITMUvqY5Q9AXf6y7gHn40cEL+kep7tPUNe2zd
	mjcfSYP1TXrgUp61BqVKVMbLYLkQ+NQU=
X-Gm-Gg: AZFdTZfnsoK8BR6V5WEWpcPQAZICSRhNPKkLlgm0qPY7VxL+yHi9d9bzf8B5Yy3nut+
	wc2arqQlOS+J44c0HdgYB4E8aiOYuA9mbEXOPieXJjzJO3w+j7Z5pmPv17ZI70Q7lgF+8RMz8Y8
	l77SYIiCVqZA2EgMvkELidmDGRmmkO34wiBM8GRrGLxmpWSspsL1LjumKXfZyILk8KAQtcAsykB
	tP/RLkDHnbkuw+WdJ0q+gx9XDA01FsnAN1DUe0Z/4Q3lzB+U7zK1Yuw6U5zxX80XlSVZBusfhsN
	dmSiUriB8LeWJ8xUXd5yiWuOpjqZppGhpEcG8uFoS8id8loCkUvOtbM0oWlLWPnz0zNiuoxJ+2O
	gtc6VD49yuhKgjc6vW0msCJcI8tJcXvjsM2uiD3u2h2kGmcmRAzEFqpH2iH/3nuN2hikOIQ==
X-Received: by 2002:a05:6402:13cb:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6ba37ec43e9mr26435670a12.40.1796156538030; Tue, 01 Dec 2026
 12:22:18 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com> <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com> <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com> <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com> <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
 <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
In-Reply-To: <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 21:22:05 +0100
X-Gm-Features: Aa3M54oj-d3LyFAUqnwRz3v0K6CKB5ViQpEOtQPfU_NHy0JGK6AEFsEDF3p4gq4
Message-ID: <CAOQ4uxiyTc1z9HZSAapcmwA-QaZi9FMFBOu5i6D0JU7Cv=G1ig@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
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

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> > On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>
> > ...
> >
> >> > This is exactly what I was looking for.
> >> > PROJID is only singled out in one place (here) when defining the mac=
ro
> >> > and a comment above the macro explains why.
> >> > From this point on the macro describes a trait, which has a very cle=
ar
> >> > meaning, without mentioning any specific flag.
> >> >
> >> > Good job, bot ;)
> >>
> >> Yes, though, when trying to change the current code to use it, I'm not
> >> liking the name too much, since it seems like it's a subset of
> >> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> >> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
> >>
> >
> > IDK, you can try _[GS]ET_MASK
> > it's a more accurate description.
>
> (definition reminder:)
>
> /*
>  * Writable xflags used to check and convert from masked request to unmas=
ked
>  * request.
>  * Includes FS_XFLAG_PROJID because masked requests use it but unmasked
>  * filesystems that support fsx_projid don't know about it (because
>  * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID bit).
>  */

If they don't know about it why don't we strip it?
This comment does not explain this at all.

Let me try:
/*
 * xflags that can be changed on a filesystem that does not support masks.
 * The VFS converts a masked request to an FS_IOC_FSSETXATTR style request
 * for such a filesystem, so these are the writable xflags of that interfac=
e.
 * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID, but it can change the project
 * ID via fsx_projid.  A masked request selects a project ID change with
 * FS_XFLAG_PROJID, so it is allowed here and converted to fsx_projid.
 */
> #define FSX_FSXATTR_SET_MASK \
>         ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>
>
> Which of these do you think is better?
>
> FSX_FSXATTR_SET_MASK
> FSX_SET_MASK
> FSX_UNMASK_CONV_MASK
> FSX_UNMASKED_SET_MASK
> FSX_CONVERT_SET_MASK
> FSX_COMPAT_SET_MASK

FSX_FSXATTR_SET_MASK is ok.
None of the other names make much sense to me.

You could consider FSX_FSXATTR_MODIFIABLE
named after FS_FL_USER_MODIFIABLE.

I don't think it is better than _SET_MASK, but I could live with either.

Thanks,
Amir.
