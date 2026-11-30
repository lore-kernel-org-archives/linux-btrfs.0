Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072687;
	b=gQXvAiuzUvSfmfnvdLxYt+x94xhjH9udNLgxMwbvnig9meAVjg5ITAIzHvYBYJDbMYaR
	 HRGkbf1zDkFt5f3T4aW6Oafxn4ygYSyP8RAGmuVfQNE1QCa/lMnu/YqDzLayeZJZsVH4j
	 qJKr2mWErN1Dy1iAPJzGtkT9gExg7D/gi/cZpnpkumzpOItMxOPnqiNhY32wH+NcSGX8a
	 S74h7IW79zk8K+ED94Q0XoSnpg8bD1fauYYjsYj4UhmpGtmiqOFWt7hvDAaW/xtPXUGHb
	 m7Lu7OnGgobP1T+qnXAIspGB1JZWJ2VAWJ+OW44goThdyuDJAjT6dLaGDx99iY79L6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
	b=FchCyRhI8aNZu0/048rdEe4xhEoEFaH/VQc1Qvwf3V68BkY1Uy64zIyfPhANzLnxWjNj
	 4PBoYW4wMREaxVBqxgrQU7971DFwRnKtbzQ/1pYQhZa3/e/FUUiiPgMduPHTgPl0gP/5a
	 Zn5TEjRoH9gqlpDeq/k9q2L7Q6jrJatul4nP+xt3ZoC/CYs8cJoCNfx57OU6hEeA58mvk
	 r1eXOAQCn6kc4pY7Qgszu2ZhWvhMR/3knI8fT0suHwAuOD90LZQpKfI2EOl4dzVE4ls8B
	 WVV/hTnbOEWjVwKCETCeP5X0p9F+dna2rkUGjlOZNPyc0mWw6/R7mS5RdT6AB8HP7GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4jrY7ya;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDCE606A336
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 21:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FDCE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4jrY7ya
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso13159943a12.2
        for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 13:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796072685; cv=none;
        d=google.com; s=arc-20260327;
        b=VVScEfLmKLGrvOHGzqI7792LS0eCKGkMvNiqH46RkejgIXtKKdMWa7uFjwkHixP9s/
         52boYurpGWWTDn4y2J1mcbLFXWHMzm9jy3vfRxzfH2XMaW8q8QlZnhW9hFid2GDLMv7Y
         T0GbI0WvCMz/ql4fcY8/BEEmF2akJ52wBusgpniqJGIo3QJQvKpOr3g1wWmOYrbEZEsr
         UNlXHxJzjm0EjGIxqATCO7gXWLJ93rFGbcbVcg7G3Racb9Yyx3XACmyZgcPB/ltwW36c
         QVNJI6Y94DkeuHUt4MisGbqFrmhc4MwPj1T4e5gtHS90/XDE/6g3+4wjsSFTq4oYGcut
         vzjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        fh=Rr5sDARbHikBzqyuPuuMQE4raXRUpr3ta7E6oNa8kgQ=;
        b=sFN682PwcJZXFEiRbe+ZN1ywT8/YvwYyed5ckEWBkQNh15bJ4y4vp+tMVI6DuitlVh
         h6GTtjendlHorMt7GD02Cl+irjF5yuSJQ6FyXqATMBLsmoCMXjPSOfEFryg3czEn9K6q
         UgsRJ9uq9LeBzyXH1IgQIGJXH8JwQtMwxELjD4swgYiwoz7Q9N7CSqSR5oDd8pD64w5u
         CxQvLiVE+5QHT4f30fbdFikUe3kI5P/yUjB32dEAO98wt4c4Mt5OBr7zdS9pWohf510b
         vu+tdj2QY8qtVUL/xrKfku+jJ3efa8Oc2M/Jk1kyrCW/sPbzX1WeUB5E3SMNmo8W7W8l
         HZrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796072685; x=1796677485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=O4jrY7yakYszGdUx/W6hxVuUlKfdK+OJQFN+ndvpzBnHGuzuvMf8GrxPGDCl3TOJ4N
         0Mdq3m070WUPt+V+eTl8/KLQDJpTx6AOilTDKerzvUZ0K3+ZpCHW9sVftRsjiA6o4naz
         iLuh58jFe9C/CJT+thVL0YGMTsA6SNHt9lNQGaW8zKKVM04JMiJBTKHa4lPRIGtKuHSE
         RkvcrtBhiv4CLPFW/Z1mH6ttHfT4xu4+S/mHjhzms8EbWcthR2TaNkcU2+oZQVgtMRmg
         yQmeMNVAV80/raPi/XR19ZI3d8tK+AC2kN9N5pBOSdCb30/OeILMcYQl/TMd9DS6u3jm
         +4mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796072685; x=1796677485;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=a9TQulRj68QL/7g3Ne8M/HYwvgu18a7TfPJR8K3md+o3WEH4gOPSYVuCcYE2N1O6Mv
         DFcwaQVfGw+GXklZUVxc1jArwMPh7+v91GR31XmwNtZE4ib+GRqAq+4Eu2ZIn7NT6yak
         YNT+xrSqHAUOG7c2cYOonBu2gsliUes56MDa7SsQk7YqNGo+bwL2w4uC2WTtDI0LSm/P
         t4cOboGQ6+xDymqDuI2PQ41tRCtZ2DPDqKue3o4Zb+mBLMYdExlT9EL2w3w4QmnHAPvK
         8m4XQHgQ82m9rEs3M8AajRAhDyAvHu0rmiYNOU6ba5O5B1sXWfFOZk7lCEJvwLfaIFJy
         s5EQ==
X-Forwarded-Encrypted: i=1; AL+hErGqI7ToMi6KTb2uK7IaH3eCozaFk1yNdnVFxh1u7F6aizwG+uSGeeIV500YAbj/OwApme58Y0lJbGiCEQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/qzSV5phTWRxEmr+NkhSh+ElzcywwzS5kU24U5VrBo9Ta+ev8S
	7Czs25xZlG9MQu6NmY1lcd7xDoBksMID1FFWY9ir0ODxFBDZGxQpoben7dRMjg62JOAkORL+Oy1
	SIwA7mKhaESFa7WobLiC8zRE99UwS2M4=
X-Gm-Gg: AZFdTZcqJJ5qvnf5wGElhX7g5vSNthmPHGWjjWcSDmg+i5ZWkyz/xofbSP1A/lgwuKm
	NRCz3GEoiRPTGzMNMxa6yFQTFiMD+lS7AIf01KcWfkIKSWsJHZtsyey5QB6qazJUDfv4X3KKtSz
	J4FN56F6MtiMWR9bav2tHo6Zf6IKRuvsJSnxSER5IXWdUum8crxxFhI6feIElXPoAQs12CnyreT
	xDBrgaH7YaatazV3nECcIr3SWaj1Ni4iTN+1BMfvbo2B5oDgGiAhC1y3soVR+K9P9jqFNlbD0mM
	E/RtRvFueyvF3WQPo7WW3SLZOK/5dQgQzkn6dIKhG625fmfMOmkoJndwISTwVCGrBojbOg5WCuJ
	G9vw9rTK4clpbvOsRBrGTYmhstUrvU7ttGliSrzHKcajaP4ltTIQ5yshnjl2uLnn/hr06Zg==
X-Received: by 2002:a05:6402:42c7:b0:6ba:bdfe:e46e with SMTP id
 4fb4d7f45d1cf-6babdfee623mr17967235a12.44.1796072685313; Mon, 30 Nov 2026
 13:04:45 -0800 (PST)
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
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com> <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
In-Reply-To: <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 22:04:33 +0100
X-Gm-Features: Aa3M54oM4FVK_jlgEZpzwsMu3Hf5id-wXwtWl2sRd7yfV_963rQO7N_K2Z5jRbI
Message-ID: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 6:22=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
...
> >> >>>
> >> >>> For PROJID, personally it could also just be put in FS_XFLAGS_MASK=
, my
> >> >>> concern is that it may break programs, even tho fsx_xflags is alre=
ady
> >> >>> expected to grow (as per your 276e136bff7e ("fs: prepare for exten=
ding
> >> >>> file_get/setattr()")).
> >> >>>
> >> >>
> >> >> I am too concerned that this would break programs.
> >> >
> >> > Hmm, I'll ask the robot a bit about solutions to this, but...
> >> > what about adding an exception for PROJID that it must never be set =
in
> >> > fsx_xflags and only used in rw_mask (so for chattr -p)?
> >> >
> >
> > I don't think this is the answer. Let's see what the bot has to offer.
>
> So the bot said that keeping PROJID outside of FS_FILE_ATTR_XFLAGS_MASK

Don't you mean the other way around?

PROJID is in FS_FILE_ATTR_XFLAGS_MASK and not in
FS_XFLAGS_FSXATTR_MASK?

> is the best solution, and suggested adding
>
> #define FS_XFLAGS_FSXATTR_RW_MASK \
>         ((FS_XFLAGS_FSXATTR_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PROJ=
ID)
>
> to be used in the code/docs.
> I'm not sure this is the best, but it would simplify reading the code.
>

This is exactly what I was looking for.
PROJID is only singled out in one place (here) when defining the macro
and a comment above the macro explains why.
From this point on the macro describes a trait, which has a very clear
meaning, without mentioning any specific flag.

Good job, bot ;)

> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (and
> so also FS_XFLAGS_FSXATTR_RW)

This reduces readability considerably IMO.
There needs to be a clear separation between the
flag macros and the flag collection macros (traits if you will).

> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
> FS_FILE_ATTR_MASK, so it's not too long.

Losing the FS_XFLAGS_ prefix is not good IMO.
I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
to be consistent with the rest of the collection/trait macros.

>
> And at this point, we should consider all _MASKs to be frozen and only
> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
> flags.

This is something that we can definitely document as a guideline -
use the latest v1 syscall uapi for new flags, with the exception of
xflags for existing FS_*_FL flags.

However, a filesystem can only report a new flag after it has opted into
masks, so if a new flag requires converting many filesystems,
it may not be realistic to maintain the freeze rule.

Hopefully, the work on the may-share flag came just at the right time
to allow for the ro_mask exception, so observing the guideline for
new read-only flags seems doable.


>
> so:
>
> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
>
> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
> (MAYSHARE, BTIME, ...).
>

Yes, it sounds like we are converging :)

> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
> > FS_XFLAGS_FSXATTR_MASK?
> > Is there more to it than that?
>
> Currently it's set like this, and there shouldn't be anything more to
> it.
>

Nice. Looking forward to v4.
I hope I have some time to rest before, but probably not :)

Thanks,
Amir.
