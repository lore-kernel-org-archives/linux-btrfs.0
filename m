Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796340596;
	b=xpvMDs9IKRss/KtzZiPPXqQmH6rROsg5sta9yPbN31WaKnJ0m2tvkFUSa68VLw0EHdfA
	 Z9+Igu0tl7MSIjzt1vEi2yB2VF3zR9KLxwM+GPZhPRj+1A//tf3C0GZT+TwejdSYV5fpS
	 JZEl++6Ce5SrtCiDkGmZgTv7GAZYc6l5MYlAtuEb7mN7PIY+m3V/X3aMzlDA4ZjoBYEgp
	 b3ZZhJfQy8Xu6pfXdQO+lF/pEzRWjbpkh/spc9iF+DyxtpDhoIO/fS3mLdIixYsSoKz4r
	 Zm8y3UAnpREInfTGo7NSxyH8O55CvXW5FSd3b3TQYJzmNwzRkfhbUFn34eXBUYR5YmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
	b=j/hlvFHUmEB3jdjcmggIEl0RXi2yEJwBvAybmUPe9n4mwyLHl8ABt+aBjMAMMvvLI4Ht
	 D7Tew9Vi9xi7m2YGovHh69tKDcbMye2UdQOZ4ZX2UapuSIMUPF99lK9mMaT8/hAdlTWx6
	 PNj1rU1tFDof+PLL0gfAj2NoAb7xpZ5p0Aw0EYWDpTW5j6sKqg9M7qOtbpv2Ofh2z5Ojb
	 hT2KglGhoYGVEWxY2wc8Nmo5NXTI5lFd+E/sNLDKwaFdwP6fIVYqKTMo7hYPf3TzhwJZZ
	 k/yF7Iw0Bm+4eMsT49vCHLpE3oiJ/FrtkBJ9mPXOCH7sqwPl//IJyzhYQfsvpTiYTlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84FA606A32F
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84FA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so544871a12.0
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 15:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796340594; cv=none;
        d=google.com; s=arc-20260327;
        b=cMqGMeS3JDcskn3XjT6sbyPTeY82h1mjQ74ErvSZnG6eEvCW1AQXrH3xkiIR4Xtt0X
         sk9Or3F89NUkxztfjQbW7/zhl953LivcjAY3N05b7IU+Tk36eGGIQ4/8VQgeQ9WDbCFB
         0GydujUPkqIIXQe9ooV2voNnh2YnHC8iWIKFDZKgYn6lyPmItY1kIpfgHJ7ASxvr41mD
         PZzpoNAsoTaY+wsAcxn4bR7JXf/vEfQleUUiTA3jFQRoA+8ITS8Mzfxph/ujooho/+bk
         Xgp3CSI7ejYZMmjSA3eco6YxLL2UnrCj9wrTtxPCiy3rOVYJi23M4/T6CTOypDUMgvk6
         5yEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        fh=cRG4jii8glU4/BSMIov4DPtQsdB6JUiGGdvP+QlkyXg=;
        b=iGohMRadd8oyiaCoeeAvhYEwvU91lb1PgaC9zJMpcj2n2dlw8ajrkJTWDCwezw5RxM
         cTnNqPlsBU2Un0U3tjBdi5aSNkUUIBfYOQvDRGg43l3sMwBz2zOOCAc5hI31FSKywqT0
         IAaM0c+l8LI45FQTVx9zEAH/ZEe+3JFhB+0VfylpnTpXQUsJA+ubTyGvBmMDY/vSMOHM
         5B2tI0fhDzZ55Iw27nbGE/Uyb/A8cPRdqLTLppFC/Ps5OJQ3oK+eqgbGaPws/ZUGgZQ7
         ET1iL+GbCLszEXzLlISSPCpSX8i9k4Bwmg5tJoFFRuGxccLAwpT0SlKStwp7UD/7SwCk
         gAlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796340594; x=1796945394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=O2Wy1s6oovfDNveQErqIF9d5+DmhZYSSsdVjzVT9eChor3MRNILzpNtyi1FGgdX0sS
         DDOVOf3KgXISZrcwuHgNYGdpM+4zJsCBK7oSmgGXgmByUHdHYUfx3h/HNmtG4JZZFIaB
         7jBAeNDxvNF1RLPNIkjNvNt5bLDNRKShTFAh8CAC83YuQYiWfks3C7nGhObSPQ5I8ldH
         m8C9V+e5o8SIl1Rn5LtBjg5vwiraV9VREerYYJMVrywkvnQcWpjA1poz9h3CLRlVVn8+
         7htOVK47NRwBy/Pl+B9oSzS5356+I9S9H6Mh1ceNEPvOSN9u6sOHJNOUzNuzTKj4Gi4W
         Az8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796340594; x=1796945394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=q4TWdl2OLYsOKodWpqgKbNBTtMYSRJchcHmrrpz/NEXndZWQyvWGA7IpvooqtdBLqb
         hNL7L6QN9D9qIUHeofehPlkmNdadQ0ibhn75tFnHOoGkIw9nrZ2dvtwMz4ZNPaG+bVUM
         GmWA92WY7JS600B65XNSb4UI/Q2Y3qX/YRGaEqqsn6Z4qt7b7zIk7mjoC/Zfc0iJqZ7V
         sSb9uMTvkKtfM/q7b/rtD1xVBrqUecNX5bXQfAyyjwZkTyHaIg9PHS+0q+oiEMZS6VFD
         KP12pgM98C59oTclMGnlIAsRe0rqNc2B5jZ95sSH0EZ9uwaYoRdqcuJDxRw7hukCBjKa
         fKJQ==
X-Forwarded-Encrypted: i=1; AL+hErEnBciFNKmnzuNEEbca05IpANg8Q6yZpAw0w6PyET0TiQKSa9Nkf+P4Z5RodZV4JQjNnIGB++JEuhEh6Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9JfcUHonmb1sWOkJRT24t9a94RFafeMknsbKqBxO+JcL+jrAKF
	4Up9V9s1ZmKx/9mSTWaWGwKdsaxtwGCyp8KnXEMccflY+XINlS+QZszSMFPAhtH0bGKpa8XIl9x
	M5UTeS3Clzf2WVjBIQ0KPn3SomuOYb1Q=
X-Gm-Gg: AZFdTZeWXV/CXvfbLMaGqk84FRNAUrnr0j0iQu5iTjjIMiSobwlIsnGbY9G5rKaGpBB
	6Gt9T0KMyi0/qOB3nQ4ExL+op0KEKkBmaH1nwxQCJc812EvkltvYHIAvzLZMCjZYHfpBd82g/20
	mKvB9wUl07WQ3ucO3q3e7h22edTKFhJCOw7FefnC/LPZPuuo/Ux2fUrFhBTjgwhF3B98TWlbBP9
	6hEx6VuVrK+T0s6dTZDz9I14HqR/GrAwKpCJSyQNMcOjJe3R4JBmjESp8dCTY6M+uwHKn60aXsG
	6HwoTLo1pBeCBtZMzgaGRMIrIWmDoJPtoTokz+Uizz9IulqhQ2PjTuF0Wvh6llAKveaKHdWqg9d
	Vc/sWz41PtVS5K33Ew0b3HDq8a2dODkH3gZNTmtsqFcgDhi1bS8bJElz5H4xoEiD9cJCVQQ==
X-Received: by 2002:aa7:d597:0:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bc9c465d8emr1701287a12.5.1796340594326; Thu, 03 Dec 2026
 15:29:54 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
In-Reply-To: <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:29:41 +0100
X-Gm-Features: Aa3M54q8eDbaNIfUxF3EMJBl4UDGcttQvEV1lrcjFz5DYdtfaMQY6DF2kqA6SSA
Message-ID: <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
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

On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>>
> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> ...
> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >>> >> ++------------------------+--------------------------------+
> >>> >
> >>> > Still very much not happy about this section.
> >>> > How about merging only some of it with with XFLAGS table above
> >>> > For example:
> >>> >
> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | Fla=
gs mode  | Description and Constraints                           |
> >>> > ...
> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-i=
nsensitive lookups.                             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case n=
ot preserved in directory lookups.              |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Proje=
ct ID value flag (VER1).                         |
> >>> >> +|                                |            |        | Updates =
require ``init_user_ns``.                     |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compre=
ssed file flag.                                 |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypt=
ed file flag (fscrypt). Read-only.             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>>
> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column so=
 we
> >>
> >> Yes.
> >>
> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and h=
ave
> >>> only 1 table instead of 2?
> >>
> >> One table, yes.
> >> Writing all the flags there like this and their hex values:
> >>
> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >>
> >> I think it's just silly and has no place in this doc.
> >
> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vfs-m=
asks/fileattr
> > (don't mind the unclear writing in the note above it, I haven't read it
> > manually yet)

In my eyes it is ugly, because it looks like a page from a spec, which
is not what
this doc is about, but I can get over it if it means so much to you.

How exactly is this:

 | ``NOCOMP``       |   -   | RW  |  ....
 +------------------------+-----+-------+----------------------------------=
---------------------+
  | ``COMPR``          | RO | RW  | Compressed file flag.

Less informative than your expanded form?

As a design/overview doc, what is missing to you when you read this?

Thanks,
Amir.
