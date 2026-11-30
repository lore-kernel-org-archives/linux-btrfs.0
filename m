Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079294;
	b=Gixzf3r4Ib9UTy0DNeO3Kg5INPlF51tLukzjcNTiJRUXnINf2qf+ybs0OC1wiPuPJg8+
	 fzIghRZ8mzn+r6VC82etfupjVDF3ML7B4RiKzOoO1nsfF3sshxJ02GSWi2fmgV8KoDH0k
	 hZtXolREUODBLTjjGN0eBeoLCYeC5y1yQhcPRvJReJSB9OTHk/EestTCXCSGRAEZyXaVa
	 AKYItixzbU+Z8pjsp8NTz3fVGTtV9JT8SqC8nOU0bvriHRVrNFJWEl28VdNP79ax8OVfW
	 2ihxkBs6aQx++44R7eCXIKPI86ND7JeURoLePArvY2fMnEgN3vuoJDna9mmf2/fSu5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
	b=EgnuFpZN1pqbF2BBiefCRYB16krjME/S86agx9Icn0qEjhGvc4XvGp3hWOPwGABU+yPX
	 qQTIkrYLY8awJZCvd9Y50zxwOxsKfQHTuUQjbDS3A4K17QRLz70inygH0hJrgUgVd+chp
	 sw9k2/c6jMDRuCJxNlJVZCN+mLsjX6TOCDQ7CfA9wPkr8OREi6hXvXyD+g/jruOqtYt87
	 bgRKK7LC3Ukf35+heCnWStOqq9lH4Qp8zC0RVsRLcKfO6vcioCFDv+dESugWCvHeDbLcy
	 GqGbN3Gh6vRLhYYocQboRi/SRNUCIJgWH01uW0Sm1Ncnfvwcc3ozD+3y9iYS8HYe3HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmBbB3HJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6F3606A688
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 22:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6F3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmBbB3HJ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4395d31228so1919584066b.1
        for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 14:54:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796079292; cv=none;
        d=google.com; s=arc-20260327;
        b=Qi4/iF0+lLs65RSEa6V95rfqkq3ZzYtf3y9taYxyWG1t/cJtgrNBpiMjIrr6X+snR7
         N60seFQ9323S2hE4DvPWfCh/rvmkBc+/JK0lLuyS/ANsUqvHMhK6UKcQUMWQFW20AWfC
         JmUOkdgxRiZ1uISUXzmLfX+tffcAjjL47TNdhjm+tVUvguP2gTZQRb2P+uB8ccnmqxIq
         iVq2E1w8h/L2fZza0O59bJZ3kXcLtqOW0tYPE5dEHP+xVRvvyzHZXxSntFH/z9IGGwJs
         DdypxFhMNMaMC77Bf1c+64Ii/1s2t/BrJCMaQUfeXYdJipg++fMVPywtSEO5Stbt0DVX
         kxpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        fh=QFsNlUg/IqIdgQCY5V4hRWIqIbK7ttNh/yYp9e+8CfU=;
        b=AmoKvBW/jMy6V7P8QjEib77NgxFYLSNrOVSpSV00u+1Zvj7aO5tHIcerhq/Eh7WLrd
         LAQkfd6a7HLm3fbGDIBP2+8CA87RFHzPdnoMbnJDWnhkht2X3jFkwOSzlmt6M755kUyU
         DpFsFDFZzj0vT+AdG3iUUjebdTpWSjBwopqmD73PqQHXp966KYiG8hSLQFbeBdJHt+q0
         ZlEzSICiNLqXR10wlRMcsVZlc0LmOIEXSUqqqrk6047dYZRgUVjC1V11ogUp7Vz+GooZ
         4Fn187g1Q9mNwJIbWqdWT6LcrPF4OtzO9Yewuasb6bNH9C6aRZFodl5c/F3iudFR/HiC
         4jjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079292; x=1796684092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        b=GmBbB3HJMRVwA6lfhef6qNXeaK5NmcsCkqdCMkKW0rOCrfQRSXqKfPbmOX8jzTYh6a
         f0yAL8w+D+pmF8nBh5jNO442VZquBvL317turi5ectpyFRyDhHcTq+ZE/ig2OUhDp30m
         tKtaJzHLZ3bBQwgzulGhxT8l2j8+lM0hJdWbTpE1Fe2sHXqGWHmjRZSHB/sW+syXXilT
         nM5oHiiavlIvxqtwhI+iqJfUxLRaUPu/gosDUuxPFWl/qesG/1dUspNL+EdTjn/3bC/g
         F1p1dTnihw2hIJfRztanZGHdY3u1od0iUirNfko6aKVJE0xlLlwi1AId16ctfFfq1vV4
         sKDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079292; x=1796684092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        b=KqdvS4rxjalpPCc4svHOXSwvt8ibh0It78JA39DI8IQcslww0CmgMfUXhOThsiKeno
         UOLpN1bQg3dXzNTRfcMgzYgspZ57pPwWlvGmM06K826GJ6B4sdZpS8+7KJft8fiUrjoT
         cfoyV29wIkggfcFVnAIwejd5YilrhGgYGdmUmFU314o/XF3U9e52Uo//yLYXzquWt6kE
         4IchHtokEWK1xSnMr+jqTi8wshijKqS6+IUbWDQjgE4m1fLxt4Tv7VaDt/a53DkMe43E
         ld6WJOIAyErVwWybwny1VaIp5CQSdYwaeQlXbx2DWW1L1kUfhNn7tFby1XiMRau08Wdg
         9c8g==
X-Forwarded-Encrypted: i=1; AL+hErEYci6uJd1IqGFZ9+E+gkQdDgdxzRGvotQorPpF3OOCNazpCIWd/PQMr+81AfzafAFbaS9UxJJVlUnKEA==@vger.kernel.org
X-Gm-Message-State: APuU4Z//c0G85+OdWN7hs0sBE7dj4I88E2hcApnREV7x5FPB5mSzjks0
	Ps/GKlurSqvQzpug8KdoL0R1/VUvfVlJIIDUENB0iOwTE0IOkV2Z/Vi5NB+LCrSe5w/k2IyXMvr
	CBjrLwQk4SghVD979rWALIiJs3Bf9Mm4=
X-Gm-Gg: AZFdTZehcOobEMJQutmJ3c9dfKCcX5yhLPD+WkgS7ithYC7/s2ZAKmJe5B6qFMc3FDf
	AHg3A8OiLjVTfvO6REQDQW2M0+Ieki2gLNFSQcpXy6iRTStBXcdwYC+wnAQko9KbVmCB4nPXMmj
	cPVSdwiO8ppWcKyDrw8z/j5aOKW/UtkoKtWC8DoVAdNJB/3PPRpyi/PVblIWN2LmAtFqnc7IH6P
	FhtZu1xhVvp629D0UtTjzEH6uR0sd8fiKBNSYxUjHEMCq+SJVvdjQhPP4Q/1AJB/UxVVMLw1dGp
	JD2m/nJNV2fIAXbCrDbJN1npmAnbq4P5Txlezbp9Z02BrE1Gen4pPy8S9TZ3Wo3WvzJ3ed+94Nn
	e+7C//bSTygkrUHmTns1c+v7ctMSskXcwizpMdo4ZtBwwZVM6T7qvvQHBnn6mlXABfmhQYDw=
X-Received: by 2002:a05:6402:51cd:b0:6ba:447c:5b72 with SMTP id
 4fb4d7f45d1cf-6ba447c66f8mr27050251a12.38.1796079291793; Mon, 30 Nov 2026
 14:54:51 -0800 (PST)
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
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
In-Reply-To: <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 23:54:40 +0100
X-Gm-Features: Aa3M54ptkYMJdJjIm30oaJNzEmSQOQChD3fCf7mzObyQ4OaqWkETs615wRWFFD0
Message-ID: <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>
...

> > This is exactly what I was looking for.
> > PROJID is only singled out in one place (here) when defining the macro
> > and a comment above the macro explains why.
> > From this point on the macro describes a trait, which has a very clear
> > meaning, without mentioning any specific flag.
> >
> > Good job, bot ;)
>
> Yes, though, when trying to change the current code to use it, I'm not
> liking the name too much, since it seems like it's a subset of
> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
>

IDK, you can try _[GS]ET_MASK
it's a more accurate description.

> >> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (an=
d
> >> so also FS_XFLAGS_FSXATTR_RW)
> >
> > This reduces readability considerably IMO.
> > There needs to be a clear separation between the
> > flag macros and the flag collection macros (traits if you will).
>
> Hmm, fair, I proposed this change because the names are getting a bit
> long and formatting the code is harder, also they have FLAG*S* that can
> indicate it's a collection, but that's easily missable (and indeed, I
> can never remember if it's FS_XFLAG_MASK or FS_XFLAGS_MASK, one more
> reason removing the _MASK may be beneficial, at least to me lol).
>
> >> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
> >> FS_FILE_ATTR_MASK, so it's not too long.
> >
> > Losing the FS_XFLAGS_ prefix is not good IMO.
> > I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
> > to be consistent with the rest of the collection/trait macros.
>
> Hmm, right, FS_XFLAGS_FILEATTR_MASK does indeed look better, though it
> is getting a bit hard to distinguish between them when they have such a
> long prefix.
>
> FS_*_FL are easier to read.
> Actually, could we maybe do something like FSX_ as prefix, if the FS_
> prefix is not that important?

It's not that important, but..

>
> FSX_IMMUTABLE

This is in the uapi and changing them in kernel will be a lot of churn

> FSX_PROJID
>
> FSX_RDONLY_MASK
> FSX_FSXATTR_MASK
> FSX_FILEATTR_MASK

Those are fine by me

>
> or if FS_ is important:
>
> FS_FSX_IMMUTABLE
> FS_FSX_PROJID

Those not for same reason

>
> FS_FSX_RDONLY_MASK
> FS_FSX_FSXATTR_MASK
> FS_FSX_FILEATTR_MASK

Those fine

>
> or maybe?
>
> FS_XFL_IMMUTABLE
> FS_XFL_PROJID
>
> FS_XFL_RDONLY_MASK
> FS_XFL_FSXATTR_MASK
> FS_XFL_FILEATTR_MASK

Those are worse than all of the above IMO

>
> or something else that is shorter, idk.
>
> >>
> >> And at this point, we should consider all _MASKs to be frozen and only
> >> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
> >> flags.
> >
> > This is something that we can definitely document as a guideline -
> > use the latest v1 syscall uapi for new flags, with the exception of
> > xflags for existing FS_*_FL flags.
>
> Yes.
>
> > However, a filesystem can only report a new flag after it has opted int=
o
> > masks,
>
> Report as RW or as RO?
>
> Since for RO reporting it doesn't need to, it just needs to do that for
> get (and actually, only for the wanted xflag, it probably doesn't even
> need to report all its xflags in rw/ro masks apart from e.g. MAYSHARE...
> or maybe not even in the masks, since on the set path vfs treats it as a
> "legacy RMW"/VER0 filesystem).
>

Whatever guideline you write - if it makes sense its good,

> > so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
> >
> > Hopefully, the work on the may-share flag came just at the right time
> > to allow for the ro_mask exception, so observing the guideline for
> > new read-only flags seems doable.
>
> Yes, MAYSHARE for testing read-only, BTIME for testing read-write (and
> read-only).
>
> >
> >>
> >> so:
> >>
> >> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
> >> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
> >>
> >> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
> >> (MAYSHARE, BTIME, ...).
> >>
> >
> > Yes, it sounds like we are converging :)
>
> Yes, though that has been my thinking since the first time I wrote
> "FS_FILE_ATTR_MASK" for the ptime patch :D
>

Yeh this is a tough one
and this is before the patch set got review from a wider audience...
I praise your perseverance.


> >> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
> >> > FS_XFLAGS_FSXATTR_MASK?
> >> > Is there more to it than that?
> >>
> >> Currently it's set like this, and there shouldn't be anything more to
> >> it.
> >>
> >
> > Nice. Looking forward to v4.
> > I hope I have some time to rest before, but probably not :)
>
> I should take >=3D 1 breaks too instead of working on this when I'm not
> doing other stuff, but I already know I won't :)
>

Maybe if there is AI outage you can rest :D

Thanks,
Amir.
