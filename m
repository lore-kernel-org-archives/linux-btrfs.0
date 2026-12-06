Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564967;
	b=wdWFUXeXI/r3iKpjv8Ip+P40pBMi/F33CrPbQMQzZDrq+Q3SRRWOYTIn/phRznPzRQd6
	 H1OgVYzTDGXMIoCE1FnDIDi10eBNMFiU5bDXkbDxb8jQYCnk1uCDPDgu/NHFAcfuk66hv
	 lmt4ygJm7V+pRVSKyPFWcMvaofAyu1UbRCppysL7RKBccOK22uL+iWoj+LDDhLTGiz43b
	 dgTW0SUa9hpgh70teAxSVyrxbBaLR0C1HOwOaiJIMrWp071W8eVlilJO6NeW9MjWMoBZC
	 PLV+8PirBmVeorNTSauGomgVi+t6b4sWeIQW4LqdIUGs8vbr5EV8srt0w/jrk+LXY7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
	b=MRtrcJX3wYMkDipiD5WH+MPzf/rM6xfTyrVaOslI9+wBUf1USoHDCGO6L/aeI5Uoz439
	 xJeKxMuMFAGfWe6mOpY6fEcBE+KZtM9iQZUjFagE5IdmdSi3vWAFtYYfxhPCOWvM1157X
	 8pb4+0S48VoTjjU98MpXz9VGFh/N9kuH0P+YUaN+0GzGAIjPxrwbnuWBG0ggL6s6a9h76
	 vybZmUnL1/gtkcIixN7c/+mA6L4pMNGy+6VDcyjRG+zzIU9E7Xl7nv54EuMhK+JhwjOiF
	 1IPSqBwWw/E1ys1HxGcr/tPhMQXHAIgC9nTM2hxbpYE/TnTYRN4va9OX+9KdkTf1WmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601C5606A33A
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 13:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 601C5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3443134a12.2
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 05:49:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564963; cv=none;
        d=google.com; s=arc-20260327;
        b=kE7IQLnXnYNLpAcsschgljV9OY1Hs8v5hxrtbFlcnlc2x6DrG3fnsZM+tF8xb5WRfZ
         ZXmb2NxDelSCbbqD/IuMCXKURBiXNNjIWGGxApU9YNSZ8tnZ2qT+1MXpPz2Fs2S9PBqF
         SEO8RkpJJY/NWiQyxcpdT4+L29E6pL9wiT7f5sju05Vfg8raMqpr37lzGkjl4bYagE50
         LWDYVO2MinMuIcrvN2YoJxC9imtG9ccBx2iFuZdqlrFfjUK+OagHaOUyYwFuIA0QVNWq
         06XE+F3nsL8LBbI2cxVAGXAT3pU7n6urHBvZo/uoLLLVTXi3s4hVdmkhepxLiIQ0lbdV
         BdNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        fh=mURLNyJ+bLcnTGpA7sMyvKiR9QOeyK1tC21gvkYaSDo=;
        b=BZ4Fw0v3pDsjQC3+AVkd0wEqrBd35cU7NAQ/ftAn8aQcbo18WtQjw2HlKbbUCII9rV
         ZWtiwFpJz5QVo3qHS+0sCPEM1eSQPf1WyaJlL1TLvznG/6pA6Wqk9O4XYByfYYvra4/T
         jEUe12AHe4JqoiwefahNP5qJaqQFpnwYpKuHwI+yw6sxAMh7y5A6aJ/Dw86IwvJhLewy
         JaveNiYiWW6BQ/Q60m7CqsIOXRxNyg+Arj3C/+QQ+7FC3Shtg6bHQ2ggfaw6y0AVun22
         HgHT6qeanV6QzX9+BVIVRAcJGzVS7AReQGAg4/wxHkPR+mSRv2RDM07vTpfvIlCuDopk
         v9Rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564963; x=1797169763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=vYs5olmtiCLM6dHUfIB36mvEv70YpOTTylxUPTGFfCEhS0T5dtuI040xv+qUPuKsWX
         eHv6tAb9f7pbjr3HUHJi7D7AbLn9KZdVU+qcd8AJw7uRbdCqVzhZdb+6LnQRsLvlXkWi
         wkj1eNROFCvbg36Pt6HTDF0DAZbb/HKkT1ocax9ll3m/HH3Efwlc/rCVx+FB5BBQAmam
         gZkJPeAoELVkEPzujLUyE+/sOwyWy26HwNKDFta4cvTMKkVIJko/DyYsTL7+YztOMR/O
         IaiJheyo2OADA81ok/SGLLTPBNmSBEK1wodDxPy4qAXFOQRBevTGz/bYOZOTjAmEf344
         4bfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564963; x=1797169763;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=QiitxSBKOKiZ5qThPHSzjvwRelHwCysC0De49Pwby9H+Sf86I2wXLRGa6X3XTjNojn
         6aytJFffR3tcUJ/7UhHoh5SXgK5fzDyOYfVJ6ecBzXzD7CKCnrEPV2ZCxEzKs3b94IMh
         kNZe0UPsTSReyLYm2GPH0kD33RG+zOueKp3Ec7UOpv8yj6kqnBGmOs5wetlryzgCQEH4
         13G99KjuLWhFuqYuxhGOZC4pcjCQ1F/oqqgmzDxQ8xw8ZCYLAWD+Uj+5UI5BTgcK2vK7
         f3xZ5MsJ9jwrmmYbpbFcHCUDQeCtuo1D6sxb5wla3h/tsx+e4X9olhSboMHjokNvJ5IL
         WJVw==
X-Forwarded-Encrypted: i=1; AL+hErFO/xlmB3ecipZKZ0iv3bKmPutWR7WJpJR+Rg2nl4IU1pedGvLyd9gVo4Tm7GQ8coQ+LNEEC1A5pihO2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbb2dMx/1wi+AtcYZkAM7vVsAWOuTBR65gSC1x9bc57tHOifx3
	9uxbXahzTTRIJKsq3bLVJBDuXkbgSmIAtjX0ejCTrymsa0SEhTkKwgzLwDY28gTNclXFkCaCwCH
	w3aqPZonu9Gkeh9ahlm7G3j+NrnESlJ8=
X-Gm-Gg: AZFdTZcake1sIPQUHNB0m/bqreNitufwcWo/z9KGKN7zosVLi0kL/PF6CnUSNy81p8k
	63fxavEAgeqlIgLe76IY9XX2lsaa56RYfOHj2TmXnlszvMeG9QYJAssTunjkWBUaV9JZ3kmdCMH
	hoPvvYqMvuNFUXxA+ddFej47F8+wep+w6LRn3588M8d91yPj7yaKYsWo6VU6Q30GHtzxN9Tynbw
	3hhg9jgXZH6nX/eQKxOd6Io3UEezkk24l0TmU3KH+yRKe/EzeN74dp/OxFfIzjpRKoJ5nkKDm5u
	DX8N1RE3WdmAiupek+hiNkXs1hQlexYlSF0Lh5N3hQ+OTRthR/8m0JWEjSx0L95dwwXPMnqaDhP
	NX2ipfp4qXuFjxYNUC18JQzGTmDUv0yeBxrjqO5HgJuHcRGfwb//5FxtPPLWFXqRFpCi4Rw==
X-Received: by 2002:a05:6402:909:b0:6ba:8541:e530 with SMTP id
 4fb4d7f45d1cf-6bcc213d29cmr4018351a12.45.1796564962476; Sun, 06 Dec 2026
 05:49:22 -0800 (PST)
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
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com> <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
In-Reply-To: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:49:11 +0100
X-Gm-Features: Aa3M54qMlH8pqH6-oHOCiKCbgX1uavBt0p1aeDPUmP8tja-Onm1r8TVzZiFHLJo
Message-ID: <CAOQ4uxhjiQxtWAbUUs5M+rJRiucczPaZAn-8j5V8AhhCbw97ag@mail.gmail.com>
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

On Sun, Dec 6, 2026 at 12:39=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Move FILE_ATTR_SIZE_* constants from the user-facing
> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>
> >> Move old flags preservation from vfs_fileattr_set() to a dedicated
> >> helper in preparation for the addition of masks to the fileattr API.
> >
> > This is a combination of two very random unrelated things so no.
> Fair.
> > Please move the move of flags to the definition of VER1 unless
> > you have a good reason otherwise.
> Yeah, I did it like this because the robot suggested it and I thought it
> was a fine since it's a preparatory patch.
> (Moved the SIZE changes to the uapi patch now)
>
> >
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c           | 26 +++++++++++++++++---------
> >>  include/linux/fileattr.h |  4 ++++
> >>  include/uapi/linux/fs.h  |  3 ---
> >>  3 files changed, 21 insertions(+), 12 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index cc1621d3b710..77e2f1bc22ad 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kat=
tr *fa,
> >>         return 0;
> >>  }
> >>
> >> +static void fileattr_set_preserve(struct file_kattr *fa,
> >> +                                 const struct file_kattr *old_ma)
> >> +{
> >> +       if (fa->flags_valid) {
> >> +               /* FS_IOC_SETFLAGS */
> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >> +       } else {
> >> +               /* FS_IOC_FSSETXATTR or file_setattr */
> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >> +       }
> >> +}
> >> +
> >
> >
> > Excellent way to make the code more readable and break into
> Nice.
> > understandable pieces but this non trivial helpers needs a comment to
> > explain what it does, similar to the not trivial comment that you added
> > above FSX_COMMON.
> Ah yeah, makes sense.

And for just the factor out of preserve (with matching subject), feel
free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
