Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559571;
	b=lyRkDg3aY5X6NB0e/qxmrjFffJutsEO24x/sjCXdoxTWvtY7QGJ6sj0sninE61N5aBi+
	 kl1m+Q09TmJRV7+E9XgigGD4wHDwLzf6MagQEA8AFKoy/GNhRNvspPujJCY/vOhQfuCRq
	 F6PQ5sYlEKnOW2T0oNm+FENI9+obrfhA9xiITCjnO3/H/6t38/0aMedcYgmdxXhu6sfle
	 7SIuTpT29Rm3Yh9dHpAyDjWcplknDK8lLO+WApbMwaEmRdtl564MCsQ7wqiCHv+k7psDG
	 mQufYnG7TzhIecdBwd5LnKHnDwjNSqSENO0LGRmjZyL0k44+LQoDrilZ11dftZN0l8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
	b=K6HWb+Tqmy3ivAHMNl230whjhX/Yf4syj9z6P7kbHNpn3/d5272h5SwAj9S9WfuurK9e
	 Q4OE+t3ocU4PUHhlPPiiMxNk9bnj7i/eymRfBexaa20P8Z+M0P5jjDKcyeGuXtmry6cha
	 U7LT/PdjIP3whRFAepyKa/u8JrvurAvaL88pcBa9qoR+XfBvnFVBD7VVlzWSD7Fhgrm/b
	 OBujIRrBv1sucyAj6P9Xrbiw9jU5LK/GdGaKXgUTtLFBkp6rBh8NmENcImk+XePnFfRI+
	 zhIqDyaYgY1WQhCyC3HWq8YQk9IVDZqAqz/Q8lY1aSYMBuat+3n0yQxS1TPAm4KHvmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA12606A322
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 12:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA12606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so2812785a12.2
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 04:19:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559568; cv=none;
        d=google.com; s=arc-20260327;
        b=pLXyd4aUpkEg85x7g0qGl0xn87u0Yv/RWwYwTv2tMuEUsQxNtKTebeAKHEDMeGPaNX
         wkB2irAiqE2lyCnkXxXEcgzo/96BhEH4KuqEGggk4dwk+b6QyPMsVYK/NW0ENr23biGK
         z8AJgSYaVL+Y45z09l2piO7eKFFDTvZ46me2Z2baylYXwyG7J7ucgGell8HMar5cyODb
         uEO9nOhHT37DKOAgmUF0e2Cll67K55Xp0z5WfA2FJ7bG7K0g5SW6QmtxI0N7UHAfftP+
         qCLhdEO2HtkOlLo9Gb49z0wCenJ1HXcfqVQQV5Bv8GP2APKoEkaqENyDYVOEnaHK+7vK
         pbcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        fh=QHPeT9DpOUf29b5tpeLygCH/ks7ToI0zgS3uE2MOurA=;
        b=fO0dTv6gEaiWvGTJYVooGdL+Tw+HUNHLutmLycbIBGuKtOEFxE0SpbhkpRER71EiYq
         3yHQ20nVGorDHFjWRdeDStY49OYJp15Jsa2TgRLRPLRUdHfOpK1JdEuk7WzpI8gXyE94
         WGebsULBndT3dzF/RL7IaBShOYjQEWEh6q89IHij9PYCQIzjPkFEFCDe+TVhve3dlXvP
         rLms2b5w8n65hrXTrmkyiZvcq1m+Kn9327GrQlGjskyY1xQRtf4PqrREe8J0tGEeY2FS
         zUer0CnnQlRHmbLyHtw4pwtu+Y0PqxcUDutt3aj8SBiyLorH+ZeFb6I371t5Lnxfvw0F
         gBPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559568; x=1797164368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=UVvsu+V7TENASsy+gY1aA0T4imbu/LUgWcsFneQzXGfg6zzA2S7YEpZ3zAFXmAe+33
         COQ4wooeonXO9fyEq8L72LW9rAgl1BUXenfFaiNPxyKt0+l76fS7wha/PXh/bB868Sc/
         z+y576R4VgIev2zlmcwX/LRm630G2Mvd2qRdPtAHV3Zwrv/3nAzwM4EzoEk97Fd4ARaa
         hxR195XNERSLIpD3UZpkWYlLBgTaPAtgqA+TVCM6PskIfMwxyS3TkWn7h0GikLjKeJ+U
         HFZzCrCTs4iR3zCu1GFVj51mfu0+IRBHRNeivDZrbqVYQNA2Nn0s6TCYKJVyrnRm9Coy
         w8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559568; x=1797164368;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=xCuB4i7Dr4PHMboCNtPwsbSEVwtaBdl6mISm2iPggSjhLxPWsWsnYtznpJHoCniW76
         ad8u0HRns5kEKczZwU92bO8mHnPisBVZriTMxIRsaDphSJiZzHbFkCykRW+tg6ebMEaZ
         m59A30dch2JqDRqQbxTRxh7+/WEvrSgu9LQ4o3jw8h4+ueAWKT7psZBZm1dxp0xoOSBf
         RaMnmMNHbCpKYNUJNZJRzzGe5QGGX9bJmbokFNQr5TsZdCWU4lSQvlH1Lu+tPY22lAdB
         WnJexNTLYBniR4Xv8HZgVX1QZnut+XLDrknyT+8Kwweut+x+W1eIWm/NuQdZCxI5+CoS
         ZQyA==
X-Forwarded-Encrypted: i=1; AL+hErGrMjZtVr0GcrC8KHfMt0gHRNfzzwiEIOP19QSrflhdjePY8VODA1MzJJ+p5IaWW2f1kjsj5JUttY7qHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVdGwSDKPgKWJFbBz7kwxHTjpv4/1Kbz8JrJADqXi4+amV2NuO
	Ymkoq+hVrTk6DIinLD+FOT6+Ginuzj9RgvjCS8nH1H/km4+wEiPoH9W0tonz9VuVNQhKmjxRQ1+
	euI5Or3ntvtxuQpkhwUhEZxryqCXIFO0=
X-Gm-Gg: AZFdTZe3Xp+2JNMXoGmHhzY0YPkWyY/6S4iRRrvVpeAy4INS3xQgBdmg3MS0uGCsNrS
	+yy++pU5HXY944yIRMkphO96HqQkhP6O+a/27gcrPeA8LS6a3HJkmHLfWTp4VMt9z1sEGW5Um3P
	3Op7GjAa7urWLQvofumE2FYuEVs5I/zFysRGXmkKQWvlwS/PXiPruRy4U6z8q10/RVXS2eGC0R3
	jWL7XmsDlJP82vR/Rm5GhoQ9N4z1g60xcFO1JKcDS4LW2CSdXYQJW6/KZ4VTfmisBU08N+13e4S
	aOslpSstar5IWkDwHDvYAoISuKALr3KaL+25kGNC/+3P+uWohbX1vz68/Y0pjvD+InZq6LCshsV
	3yd/VieRHjNzLMZz42qDVnZIiUewY+vviauCvgTZM4JQL3tKia5QagGeCbf6M2/22fY/cNzQ=
X-Received: by 2002:a05:6402:1d52:b0:6bc:9242:fa82 with SMTP id
 4fb4d7f45d1cf-6bcc163db13mr3738075a12.34.1796559568332; Sun, 06 Dec 2026
 04:19:28 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 13:19:17 +0100
X-Gm-Features: Aa3M54qt4cDok51z--rXmiZUfWmxMeYRWty-a7l5nSyem--5QseD-PMRatuN0iI
Message-ID: <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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
> In preparation for the addition of masks to the fileattr API, switch
> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> xflags and refactor project ID value check to be cleaner.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 77e2f1bc22ad..c1a0272f1a83 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 xflags_to_flags(u32 xflags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_xflags(&tmp, xflags);
> +       return tmp.flags;
> +}
> +
>  /**
>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>   * @dentry:    the object to retrieve from
> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode=
,
>                               const struct file_kattr *old_ma,
>                               struct file_kattr *fa)
>  {
> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXAT=
TR_MASK;
>         int err;
>
>         /*
>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>          * the relevant capability.
>          */
> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL=
) &&
> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>             !capable(CAP_LINUX_IMMUTABLE))
>                 return -EPERM;
>
> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags)=
;
> +       err =3D fscrypt_prepare_setflags(inode,
> +                                      xflags_to_flags(old_ma->fsx_xflags=
),
> +                                      xflags_to_flags(fa->fsx_xflags));

Why is this needed?
fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
VFS in all paths,
including the masks conversions,
and fscrypt only cares about a newly set CASEFOLD flag.
I think this hunk can be dropped and xflags_to_flags() can be introduced
in the patch that first needs it.

With that changes you may add

Reviewed-by: Amir Goldstein amir73il@gmail.com

Thanks,
Amir.
