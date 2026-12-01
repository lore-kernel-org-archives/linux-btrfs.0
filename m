Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154676;
	b=L248HfaKbBS9rrxirq/mIbaJHz5+MTnV7ZxPR8VNSgFjM5fgJQYyYxdt0iMsA4NSKFer
	 7zF7r+PKIbBT6oExorPcUyUEZ7bMy1hX+jNkVrbsjanv8psMGinABlXSlzArYbq9JG/fZ
	 neeGvlrihHk0241z5azldSg2e3Y4/w5D6c0uq+0qRWi7EoUcR+lCmDU1DjCFIbVtQRySB
	 /Dl3HUoxT76BSg7QzGBXEO24VzT6Wk/ujaqqptosuOn6pP6ORV/cJGqQz+MHkhjEPTFmw
	 xAfFnfdSd/+Wo3HY5TZSgGW8DGyVQXxYiXSt/2bkaKdpV1npKOdJ1ZgMbP+nPOXSytQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=gnPu9XE9PUT95PocaY0RpFr6nxvoZAP5N9XrXsD+RzE=;
	b=DHME79CL7P4mvoxCPvDQXk9kn6pLY8wzTkbxhobbJBM+0LekdBuru31orpqikImwS7F0
	 KsmhtGFSrUH/MxgamIyaqqibGerIeX5rv6YM1zcetdudroLoIDF2bq22d5BOwy0ttJU+F
	 2Gp/kLsJw9uoxPwjw0j3SuPnokgcoeeayJMcXdAt5ikasF90g1NyB+yMh4TtMrsuaUKF0
	 9Epq5DHW587d9L7yjlPTA1d3eaFns7jovSC2Tg1/lO7zT+MHDwzn9fOHbZ4cBCNLsSKMa
	 AeveOelx5i53WEKmJ2M7eXiL8361KzQQgZ2qWCXX/VoTxuz+/ae7HiHN94ek2P7iOWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvlkuxau;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79305606A325
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 19:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79305606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvlkuxau
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so60639625e9.2
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 11:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154675; x=1796759475; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gnPu9XE9PUT95PocaY0RpFr6nxvoZAP5N9XrXsD+RzE=;
        b=gvlkuxauT/CnXA1sHouDNuFRJemeiuB9/BWxvT8yktMKNqGmy2/pelzhufmfMehwLo
         T0vQkumkb5/Z6fbmjATQbAf/T/4q+QRWzOcVOJ/OuXPBGFqRObZhhojT73d6I5mZgk9K
         JTJT0peR8ZRIHo+o1cmdPl55TSKOcYRBFip08XHiM/aTsRPPqKUCZ8GN+JZweTkSaWIQ
         JcJT7/WCu77prkf21O1iQyH2eiieDZgjJuEBXtOQ1aQJGQbyFSMjbi+SLxLH7y0ukLhL
         WMMVLY6I7p2dNPb4rVoev0qcov2+rgvBW0rKJE6KS+t4FVpKjvdnSaPUhqAe2Ww2daOS
         YFFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154675; x=1796759475;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gnPu9XE9PUT95PocaY0RpFr6nxvoZAP5N9XrXsD+RzE=;
        b=It9BP6dzTZGozlAIYy4GSyr3fUE+RDYFVGUNnfFfYhIKqeB4gXYEcz2fPwVoadkA1/
         gEOmWcGqZMp7Cl0h2k4PZfFLZbUe9m91AjkMIIfyRHDhm8QMi8HUDsf3IbzMlHZyDtYh
         vBhPiWHlYzUuGjfxRw5uw9VWx23y+WopAuW7x2l6RnTcBX00dajX2cywjQaO/zE7YKBh
         X4FQbZNB7h/E/lbaBEpIGVhKBDl1xauUn5QBXdZXKAADg4P1lp1kWaG9Kh40RtgF59ZY
         l8v3HgAogxRQJc85W8/Fs562jil9+nkqMlNtJ2P4gyzyuXu+99ywudhrZFvvV/XiiZNy
         2d/A==
X-Forwarded-Encrypted: i=1; AL+hErGPKaBR5A8g3cKxpdhGKoK6sKA8xluZ+nVtZ8ovM7O8cB7dM0ab3QWi8G1YGdoOENfGOVp0AxD6VhDTvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/dBGektYjdTPyDrek5VocZjIl+fSWtM7oOVGqhrrlyZwyCDtgq
	Ga0wC5tkSAUrg04xQ5jl+7E326fdPqnHv9aYubytnn09/UxsUVLSopnz
X-Gm-Gg: AZFdTZf8c5mhVw+83vDQM/9S6hqKIhn9XbuSO4+bPhVGuhL0LFeHpDXtBCjCd41VIxI
	6CqkLPAeNoCCIfDAGNNJ35iyNGQok3RTQgXqNGX2AIXm/xJwJbIch6eMjTbwaiLegPlUQJH7aV1
	2yXnqs4H3k8oKi9dEH5e0JppWTzK4Wei3GcvPuG+cJsqEMGqmGbRa52FzWc4vwfP5i4ZDyS6t7v
	RLVk7+Bg4Pc8JGHzNNbhsWkBcIeNOzvPZwTHULuOroqipNRnvUakgAwUUiZ+WkkLdSzUth7kfOP
	GpXaR15sZxKpimKx0v5wfzn3ZD+t8IhGN7bJ4tA/qfdNkojAU2zSpCuiTfQx21ArnN70O/On58k
	QQB6/aFapVPVcE6y+rzzytgjbtauwPV8wdURacaNiK4aPp5P+MUR3o9KNFuIagOJRTRps2pTNjB
	cZWC/9MShv42Ut3IEVmGlqY1LtR7vmg6syp+f0cLQpTAyaik+6b7OeKm46WLk5sMnZZBZZF+O5J
	A06nId3LZsAqgUnTADkiHEwJhvhXrB4x4w7eF1ohelln6CJpUj7U5h48KALqkcSjyvDEZelLLB4
	dwyIPjm9pDniUBTkmd5y+2R38XU=
X-Received: by 2002:a05:600c:674b:b0:4bb:6947:3e1d with SMTP id 5b1f17b1804b1-4bb8892c0fcmr662970155e9.20.1796154674737;
        Tue, 01 Dec 2026 11:51:14 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1098121175e9.12.2026.12.01.11.51.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:51:14 -0800 (PST)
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
 boundary=a984602e007121e6690a29504d7920ccb5047bd3e28de128a8cf0f16607f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 01 Dec 2026 20:51:10 +0100
Message-Id: <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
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
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
 <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com>
 <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
 <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
 <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>

--a984602e007121e6690a29504d7920ccb5047bd3e28de128a8cf0f16607f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
>>
> ...
>
>> > This is exactly what I was looking for.
>> > PROJID is only singled out in one place (here) when defining the macro
>> > and a comment above the macro explains why.
>> > From this point on the macro describes a trait, which has a very clear
>> > meaning, without mentioning any specific flag.
>> >
>> > Good job, bot ;)
>>
>> Yes, though, when trying to change the current code to use it, I'm not
>> liking the name too much, since it seems like it's a subset of
>> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
>> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
>>
>
> IDK, you can try _[GS]ET_MASK
> it's a more accurate description.

(definition reminder:)

/*
 * Writable xflags used to check and convert from masked request to unmaske=
d
 * request.
 * Includes FS_XFLAG_PROJID because masked requests use it but unmasked
 * filesystems that support fsx_projid don't know about it (because
 * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID bit).
 */
#define FSX_FSXATTR_SET_MASK \
	((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)


Which of these do you think is better?

FSX_FSXATTR_SET_MASK
FSX_SET_MASK
FSX_UNMASK_CONV_MASK
FSX_UNMASKED_SET_MASK
FSX_CONVERT_SET_MASK
FSX_COMPAT_SET_MASK

Thanks,
koraynilay

>> >> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (a=
nd
>> >> so also FS_XFLAGS_FSXATTR_RW)
>> >
>> > This reduces readability considerably IMO.
>> > There needs to be a clear separation between the
>> > flag macros and the flag collection macros (traits if you will).
>>
>> Hmm, fair, I proposed this change because the names are getting a bit
>> long and formatting the code is harder, also they have FLAG*S* that can
>> indicate it's a collection, but that's easily missable (and indeed, I
>> can never remember if it's FS_XFLAG_MASK or FS_XFLAGS_MASK, one more
>> reason removing the _MASK may be beneficial, at least to me lol).
>>
>> >> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
>> >> FS_FILE_ATTR_MASK, so it's not too long.
>> >
>> > Losing the FS_XFLAGS_ prefix is not good IMO.
>> > I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
>> > to be consistent with the rest of the collection/trait macros.
>>
>> Hmm, right, FS_XFLAGS_FILEATTR_MASK does indeed look better, though it
>> is getting a bit hard to distinguish between them when they have such a
>> long prefix.
>>
>> FS_*_FL are easier to read.
>> Actually, could we maybe do something like FSX_ as prefix, if the FS_
>> prefix is not that important?
>
> It's not that important, but..
>
>>
>> FSX_IMMUTABLE
>
> This is in the uapi and changing them in kernel will be a lot of churn
>
>> FSX_PROJID
>>
>> FSX_RDONLY_MASK
>> FSX_FSXATTR_MASK
>> FSX_FILEATTR_MASK
>
> Those are fine by me
>
>>
>> or if FS_ is important:
>>
>> FS_FSX_IMMUTABLE
>> FS_FSX_PROJID
>
> Those not for same reason
>
>>
>> FS_FSX_RDONLY_MASK
>> FS_FSX_FSXATTR_MASK
>> FS_FSX_FILEATTR_MASK
>
> Those fine
>
>>
>> or maybe?
>>
>> FS_XFL_IMMUTABLE
>> FS_XFL_PROJID
>>
>> FS_XFL_RDONLY_MASK
>> FS_XFL_FSXATTR_MASK
>> FS_XFL_FILEATTR_MASK
>
> Those are worse than all of the above IMO
>
>>
>> or something else that is shorter, idk.
>>
>> >>
>> >> And at this point, we should consider all _MASKs to be frozen and onl=
y
>> >> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
>> >> flags.
>> >
>> > This is something that we can definitely document as a guideline -
>> > use the latest v1 syscall uapi for new flags, with the exception of
>> > xflags for existing FS_*_FL flags.
>>
>> Yes.
>>
>> > However, a filesystem can only report a new flag after it has opted in=
to
>> > masks,
>>
>> Report as RW or as RO?
>>
>> Since for RO reporting it doesn't need to, it just needs to do that for
>> get (and actually, only for the wanted xflag, it probably doesn't even
>> need to report all its xflags in rw/ro masks apart from e.g. MAYSHARE...
>> or maybe not even in the masks, since on the set path vfs treats it as a
>> "legacy RMW"/VER0 filesystem).
>>
>
> Whatever guideline you write - if it makes sense its good,
>
>> > so if a new flag requires converting many filesystems,
>> > it may not be realistic to maintain the freeze rule.
>> >
>> > Hopefully, the work on the may-share flag came just at the right time
>> > to allow for the ro_mask exception, so observing the guideline for
>> > new read-only flags seems doable.
>>
>> Yes, MAYSHARE for testing read-only, BTIME for testing read-write (and
>> read-only).
>>
>> >
>> >>
>> >> so:
>> >>
>> >> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
>> >> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
>> >>
>> >> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
>> >> (MAYSHARE, BTIME, ...).
>> >>
>> >
>> > Yes, it sounds like we are converging :)
>>
>> Yes, though that has been my thinking since the first time I wrote
>> "FS_FILE_ATTR_MASK" for the ptime patch :D
>>
>
> Yeh this is a tough one
> and this is before the patch set got review from a wider audience...
> I praise your perseverance.
>
>
>> >> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
>> >> > FS_XFLAGS_FSXATTR_MASK?
>> >> > Is there more to it than that?
>> >>
>> >> Currently it's set like this, and there shouldn't be anything more to
>> >> it.
>> >>
>> >
>> > Nice. Looking forward to v4.
>> > I hope I have some time to rest before, but probably not :)
>>
>> I should take >=3D 1 breaks too instead of working on this when I'm not
>> doing other stuff, but I already know I won't :)
>>
>
> Maybe if there is AI outage you can rest :D
>
> Thanks,
> Amir.



--a984602e007121e6690a29504d7920ccb5047bd3e28de128a8cf0f16607f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw8lLgAKCRDmj22qf5IG
XELsAPwNuKdSnH9OOeUU0WOCuwQ93MlYlu4XpqnAszCzIazLZwEAlbCctyrVKNRO
p6mjzQjs269WDvMM69lAx1TvLY+PiQc=
=m5MA
-----END PGP SIGNATURE-----

--a984602e007121e6690a29504d7920ccb5047bd3e28de128a8cf0f16607f--
