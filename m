Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795976413;
	b=nWw532db+pe30XMolhL8nlp71y5Uj3K+GSQVKp7K2+xSkmMXe4SH1FVj9SnLKJLPCkLT
	 dQdW/i+JQnrARv9EASAR9YCqd9pdr11KLDE921+NHBQTmH9GqpUampyjGECiUokomvXNI
	 MgTw6xYKx4GjU6h3jR1etsnMh2tbTiItpa2HdEtEvduKa2B5dt19oyuZ3C7s+39GFy70R
	 c6XW2LTHsUxiXU3ZkDUALGtwECZtzsjzx7LFLnlTWBMkFaZJjWQJLU9nR7JGkqLHWyEpR
	 oR1mlXE7+LNDY7MuCMbQNtUAiqjAcppPhCWWWmLC7Y0pMnRwilDn0AVgmOreJNZ/Kdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=ow0gh1mmdygv9Aa1zDYMwfVwIzWsW3h0z63AOxRo408=;
	b=0Q3XA2w1XK4/yx1IUujJlEvKFa3ze7Pb0A3N8I2DFVbiU8H95gN5pqxTPbBxoEipLDug
	 PauvIEwls58B7mFKBW8E3xBXP9OnBxf95ccashlsFaePvK/dxAL/dzTLX4CHGBfeyYt4S
	 MYXbWO3ZU8GQDv3vVgKXNvtvO2o08bJq8dELJRpm//y2Pn0LCEjKMFiVh1JdnU9uq8mWl
	 v0C6o3v2J4jLCMd1GB0n6c8kQQbJ4UFVhcYn0bFl6E7Mwvo1lA+XXpOyMmJ/d2XGyQcOw
	 DIBqqBOmNPSAfHB56lyI1IB34mN/0m67ysZAKo+mLLr0zQs7uaMQoiLdgf/du8dm2mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrNJ5hqj;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3FD606A32F
	for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 18:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C3FD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrNJ5hqj
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-497614c95f0so5421382f8f.1
        for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 10:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795976412; x=1796581212; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ow0gh1mmdygv9Aa1zDYMwfVwIzWsW3h0z63AOxRo408=;
        b=ZrNJ5hqjMuehnHAEJZagCTCbODXJ3psRNqRrKDEJj02FgxUopOaK/ynh6lTCbuQ1hY
         DzyImEbxVKIP7sMVVhmO9MGLdi+tVEtgvn8dXduhcgNUkLGX9jCHVDwGLSQKqVD+LlOL
         7cEJKC0JTfcW1Pic7TsGOUinEnY4EygWBSIsdh+cnoIAti2NgMd4ODA27Oo8ce1B1ODE
         9gL33lvTgNDD0oS0Z7YTXoI00tc9pLx9E6Mv13VpmMWLu5dhzvHXyRU0tJc7Ry8VGR31
         gIQi6Fa1uD037OhkZAWEph2aN8CSw9ix6xQqsNTRPH1gecBjWLwWE27k+Fe0X4Bb4zpb
         71sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795976412; x=1796581212;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ow0gh1mmdygv9Aa1zDYMwfVwIzWsW3h0z63AOxRo408=;
        b=BuR7RmogUQAoQtvbNQgkfHYxoTde+heC63SKSK2ubtTgYrw6GAF1eFRTsguRp9xU+a
         mLRz3OyoLBr1d4/5akwmHTrUkQflKhzqoiYgtA/ECXy7itLAYyN4rSJuetJTvulPUHDW
         pum62z238WzBRAyTcoXE8lF8S0Q0B77fGK0/Kigdybetdc3NYW7t0y/APpB8w5mn2h6s
         ihoSatWLfdtf6MvEazKj/7dFyJ9CbrcoNeKfYdzkJNLvIQRSs+VC3fJT0Jf7PCANbDLW
         dHZwh1xk4tOl0PU8MkFEV1O/5G+wv+UH8S/kfa1NHUHxmoKEVYDeWn9/BTt8MVS8G2iE
         4l/Q==
X-Forwarded-Encrypted: i=1; AL+hErEvx/GJL16LoYaNjFGfRjkOw/Kg9fQuqYgGTFqDQ2TqEUtwZD6uc37hAbFEAvoVyJ7Nd3pDe+5Ly5xI7g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/cp+zbROrZFOhVDP7gFh2v28/asQTF45yfB54wZ8XhpR3CPOV6
	kkMs1bso27+G+6IfMqLyvBx1M6WLvwDB2deOTj5wjtEfFCavsULCUcGl
X-Gm-Gg: AZFdTZcw5hgsqFSvOzrxAeFKYpcMgguBfchRpLC9wOp9CkAmHImYglLog+XJPhQAEYa
	NZQ4eto7dAxmQeO48jOU4fOyLXdIqS9+XpcG6TJzQ54OlyjMGuXipvwF13K9X+BWL+JHSdv66FT
	fqEhh6dztqeTcUObbKomdsKLjIOLTg8fyhoDIQUJz00UVIQ4Tnk4kpaR9JoBwWrguKP9FhH1jK3
	EhZWSOEsXIM6r46Hvx9SCcZXOdkVELU8UufRkg+InnSYOnibPd/IS0M8Hz3jA4d+KTHK/Cf4x1k
	im+jxms95G8RwtY9bED6x4cvpRSS9W+ZEfToBiVKJ9W221euhnVOVtXTZJAdqnlA1EoIrHvsJwe
	0ZtJAaMiqnmehR8N66GJvpcm3MyG4My+oA3AkuH+4rHX8Qmx8BaZ/Xc0mIgx9SZ8KA6IkRsvfx8
	VIKW7y6f5lMMWo3dgtQwEWIKaGyLBu3cINY2Vv/1EXgTE+wLblfK+bDHUscEqaxjzHMvl1BoHdX
	ZiwNf4HoG7DKHo3MLgpW9YwUKkbsgqFTujyhRTVFdYZIk2hYrsDKvaNJZIX8vClii7YuiMZeQ03
	hmQgrsp6JkpT8Y8xvn5njT0OKQ==
X-Received: by 2002:a05:600c:154e:b0:4a3:59ee:86b with SMTP id 5b1f17b1804b1-4bb887c3b63mr646170455e9.4.1795976411684;
        Sun, 29 Nov 2026 10:20:11 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm885774235e9.5.2026.11.29.10.20.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 10:20:10 -0800 (PST)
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
 boundary=7b0bd7f55c600d83f6b8122fba54f09b1885be508bfe8189a1af477ef183;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 19:20:02 +0100
Message-Id: <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
From: "koraynilay" <koray.fra@gmail.com>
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
 <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com>

--7b0bd7f55c600d83f6b8122fba54f09b1885be508bfe8189a1af477ef183
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 11:11 AM CET, Amir Goldstein wrote:
> On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>
> "vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"
>
> This is not the best description of this change.
>
> A better description would be
>
> "vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"
>
> Which is exactly the behavior change that I asked you to spell out.
> You spelled it out in the cover letter, but not here.

Hmm ok yeah now I understand what you mean.
I should make the commit more about "let userspace know we have these
too" instead of just a "add missing flags".

> The commit message should also mention FS_IOC_FSGETXATTR
> but for brevity the subject above is enough.

what about this?

"vfs: fileattr: advertise COMPR/ENCRYPT xflags on get"

and the masks patch could become:

"vfs: fileattr: add xflags masks to internal and user API"

> The commit message should also mention FS_IOC_FSGETXATTR
(And I'll add this to the description)

>> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
>> _masks API upgrade for fs/ntfs ([1] and newer versions).
>>
>> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
>> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
>> for some filesystems and read-only for others, to avoid breaking
>> existing filesystems.
>
> This sentence is very hard to understand, because it is missing some
> important information.
> The CASEFOLD flag (and now COMPR) is only read-write via the legacy
> SETFLAGS ioctl and read-only via the xflag apis.
> Also in your documentation patch, you list them as RO/RW which does not
> fully convey this meaning.
> Don't forget why you started this patch set - BTIME is also going to be R=
O
> on some fs and RW on others, but in a very different category than those =
two.
>
>>
>> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
>> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
>> all filesystems.
>
> ... in all the uapi flavors.

Hmm, yes, but I should mention both "uapi flavors" and "filesystems",
since casefold can be toggled only with SETFLAGS, but not on all
filesystems, while saying that ENCRYPT is read-only for all uapi
flavours doesn't mean that no filesystems supports setting it (well, in
this case that's true, but in general there could be a filesystem that
decides to expose a FS-specific ioctl to enable/disable
FS_XFLAG_ENCRYPT and that reports FS_XFLAG_ENCRYPT in fileattr_get).

Anyway, I'll change the message to be more easily readable and mention
these cases.

>>
>> Also update vfs fileattr_fill_* helpers to convert these two flags as
>> well.
>
> That's backwards. It's not the "Also" it's the main dish, as my comment
> about the patch subject implies.
> There is no "Also" in this patch - it does one thing.
Fair, will change that.

>>
>> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.co=
m/ [1]
>> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c           | 8 ++++++++
>>  include/linux/fileattr.h | 7 ++++---
>>  include/uapi/linux/fs.h  | 2 ++
>>  3 files changed, 14 insertions(+), 3 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 5d3834f4405b..314d779e41d6 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 =
xflags)
>>                 fa->flags |=3D FS_VERITY_FL;
>>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>>                 fa->flags |=3D FS_CASEFOLD_FL;
>> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
>> +               fa->flags |=3D FS_COMPR_FL;
>> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
>> +               fa->flags |=3D FS_ENCRYPT_FL;
>>  }
>>  EXPORT_SYMBOL(fileattr_fill_xflags);
>>
>> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 f=
lags)
>>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>>         if (fa->flags & FS_CASEFOLD_FL)
>>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
>> +       if (fa->flags & FS_COMPR_FL)
>> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
>> +       if (fa->flags & FS_ENCRYPT_FL)
>> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>>  }
>>  EXPORT_SYMBOL(fileattr_fill_flags);
>>
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index fb158269b4ea..9a8de4190133 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -12,17 +12,18 @@
>>  #define FS_COMMON_FL \
>>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
>> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
>> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>>
>>  #define FS_XFLAG_COMMON \
>>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
>> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
>> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>>
>>  /* Read-only inode flags */
>>  #define FS_XFLAG_RDONLY_MASK \
>>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
>> -        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
>> +        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRY=
PT | \
>> +        FS_XFLAG_COMPR)
>>
>
> The addition of FS_XFLAG_CASEFOLD in FS_XFLAG_RDONLY_MASK and not
> in FS_XFLAG_COMMON left the code in a very fragile undocumented state whi=
ch
> took me personally a lot of time to figure out.
>
> Let's please document the meaning of these macros better.
> I propose something like:
>
> /*
>  * FS_COMMON_FL/FS_XFLAG_COMMON are preserved through RMW
>  * cycle via either uapi flavor.
>  * They may NOT include flags which are read-write via one api flavor and
>  * read-only in another (e.g. CASEFOLD, COMPR).
>  */
> #define FS_XFLAG_COMMON \
> ...
>
> /*
>  * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
>  * The respective flags may be read-write via the FS_IOC_SETFLAGS ioctl.
> */
> #define FS_XFLAG_RDONLY_MASK \

Yes I agree, I'll add these to v4.

Thanks,
koraynilay

> Thanks,
> Amir.

--7b0bd7f55c600d83f6b8122fba54f09b1885be508bfe8189a1af477ef183
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawxs0gAKCRDmj22qf5IG
XE1dAP9HI0MZWGxSqaDITJoPjScqEK8WFXh1aLfDEqxdIdw5nAD/eYQvju2L0qJy
7AOHwpAAlgClZZAtiXgEz6WmiPLzhQI=
=NtbT
-----END PGP SIGNATURE-----

--7b0bd7f55c600d83f6b8122fba54f09b1885be508bfe8189a1af477ef183--
