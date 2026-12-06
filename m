Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566060;
	b=Mm8FfmyXCy/dfclHfRRarpKcIk22Ts9RP8h8Fxtg/eqcsjMUm4fQKiO3x2iZsNomeCz8
	 TmZQEvtH7AU1/fIc6uyaaXXRrZ2ZFEL4FCr5v0iIElzanypSDd+iW4+obrvL8/5CZjSeb
	 +ri1FftOevGPhdhx9a6SUgLFB5+oNmzLFU9eu4NNJszcffPZB165YXuwURAGsSWFEEnrk
	 PPdBxy11ffjeeCctkTRPeyrf15eVW5jGQuqbfEpciqWFtJtFGQKoZsWbg5Rsi/h0sliEz
	 GXFGcIePDckpEUuuwxFkiiR/yhI8h3y5+xOQTo+4uzxc9ChFeGQAS/XKfgVHzTqPAxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=NIfq5wxvt7dtjYXQEsH+V1X5F3RBHOBqcfg7nQ3MWCk=;
	b=dHGrzBJES26/VBEU7VUYncN7YwIdfMuE8nstNLDW7c0yAa0irUFiWXekUfzsKvAs2gpt
	 YRNaR4hFLrJhPBUiJG5IjcYRRHB0nseBnm1VDwiMtwGn98Tzsr+xdy9hSSuS4sVSQkOk7
	 mmP26kLkQU70EJut1/nI8xsAayEhaRNmjxKUzyaceDQNDq54BPc30BvhgJuV2G/60jAP8
	 5UwCXGcH5oukGSLE+rUcsyuL/N2jZzs4wv/Rk22uuRC9sFW4DzBKH6DN3Wz5hZP1ZAoGB
	 euQh5Er14nYFrngr3Qnc4Yc8XQ89DpbuNT9hDKW61+jtl8o5rSieER/7URQQrLSD0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jH9OSXEA;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCD0606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 14:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jH9OSXEA
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1453210f8f.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 06:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566058; x=1797170858; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NIfq5wxvt7dtjYXQEsH+V1X5F3RBHOBqcfg7nQ3MWCk=;
        b=jH9OSXEAm6FT2Rhwr08aMXNx/7IXwzQQoY6NzKxHiOqxf2OYGtNZhWWf4LSjdwg+Df
         Caa4YCinUhUHtdOugaFICFIMNTq3hXO4VgwlF3Jr2KUekOf3tFIUjMi8JC1iioWnDema
         TDkM6+RZ0obWXJYMwgs4UvI0Z86buHDxXv5hAoQ86ShBTyrEgmDt0XRJDZXS7rpOPTiT
         LI/qdTF/YJjDaNmM/Y4RJjgqlw0/gcP5jsyFwVS2dashX2SJIL8wODpGrvkN9KXCosMb
         mYkdgZXPlEnfDNT+I72l/RO/0FFGiJUjP6t4+458vS/48InokUrrVQu8UrF+Ylwvt6JV
         54WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566058; x=1797170858;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NIfq5wxvt7dtjYXQEsH+V1X5F3RBHOBqcfg7nQ3MWCk=;
        b=Pic+NTxEAbR2V4OchRFBfJPvalt9csYxuCnYGIhdLASCIhyvjqXpz3bE/0ZtAql/5z
         XbCi4NFtNRRuFG1Bknx4zetIukVXAFZmL7j8qNoVyHKaQuKaI7j53VeSXuN6WaQ67Mcf
         G6arrB4rezPG73509EAJXXhZPuJvr2HmoFBmqRVWv+EnfpzVvB2F3kkgiUI7xwfaI6cy
         B2SPN1qzmQpoqkalZr2MyEMjRtuWWlu12d/amvmL/QOlIgvi1vhuKNqYCImyLFDKjTUr
         wwRQPJL0zOhTj5vyhvkAsefHbupqzZK9sPF8rxfBTzWA8WOhfcsK3SPS7zG5kVmDmlYf
         vaeg==
X-Forwarded-Encrypted: i=1; AL+hErE0ZI2LSq2MDoKWDMCyd5wXoOObuTybIV5RaqEVBhOkwjwP5Wq1NKG1Bw+0Qx5uOsHZii/AzREENC++pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG48DQ8vJ1JQVbsxNrqAoFzo4cQNqzeOTRt1GayqsnXldAQojoN
	dnFPll0FkDv1hnzFNNyKO6CsXzfRsHZB/U/5WGjE56YXMZmasNyYVh5e
X-Gm-Gg: AZFdTZe6pcY+B6BQdhZOwNMXu+044RmFd+FHv2B4VXi6T+p8aUJ7UBrbdHAS0yam6x/
	CAJDTOvW1dfDQQfsroCtbKLQWZVdJ6KFFBw+hLD3djRKBkBE+7YyRE4bGqsQnaezKiVKIfWG8lp
	IfJe0iOBgzmYG8caMvjTetohK7hbuySZvV6cW59Zegmcr3O3uZ91JoSto8B/H4JRSnrPNnSb2H+
	NYfNYWfsL/C2cgK5+Ti9gCTOpOudg6nixWHN5SBaqZfjf3TVHjEeK0oeA3/K0ZxHcyReR4ACaYH
	ODPOEvLnq6AzP1zRvBP9+RweDmCNrMiGbLKwLLrsriINqD8QA+RUd/SWuI7Hjg1yl16AU1Wt8UG
	ks55b9+dENK91vL7OgWXxECaAnIt07dcnHm2DXP9lMlStELY7JRJRfP5lsglJqckgfxaisFgHZK
	N99T6frATMonBbjYA2NGFuJDLEQtPwtLecszx9EePJhf+FEqdb1tbol53UUmKAvMu2MfHxx80jR
	3+DYY8e1e0CadlmJydQaJ752BK/gViOuiHUzWfsYVONH76YqQN3+C2lUYUbuYX9dU9rfK2lXp/E
	Pg+K3X685yYLnSw2079AnejSdg==
X-Received: by 2002:a05:6000:2f87:b0:490:71a7:6f51 with SMTP id ffacd0b85a97d-4d1ea5a8a51mr14871615f8f.45.1796566058225;
        Sun, 06 Dec 2026 06:07:38 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm16956832f8f.50.2026.12.06.06.07.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 06:07:37 -0800 (PST)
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
 boundary=0c72347b9d303144d49995b0820c9afee41f71d286bf4f6763a3a1f80d2c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 15:07:35 +0100
Message-Id: <DNDPIK3GGUT7.17PNKOZFIFVS3@gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags
 and refactor projid check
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
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-5-koray.fra@gmail.com>
 <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
 <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
 <CAOQ4uxhkD4aQ8=gvh=3LXsmePyFEpifO1E-cWQkd5z4vgCjumQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxhkD4aQ8=gvh=3LXsmePyFEpifO1E-cWQkd5z4vgCjumQ@mail.gmail.com>

--0c72347b9d303144d49995b0820c9afee41f71d286bf4f6763a3a1f80d2c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 3:04 PM CET, Amir Goldstein wrote:
> On Sun, Dec 6, 2026 at 3:00=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> On Sun Dec 6, 2026 at 1:19 PM CET, Amir Goldstein wrote:
>> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
>> >>
>> >> In preparation for the addition of masks to the fileattr API, switch
>> >> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
>> >> xflags and refactor project ID value check to be cleaner.
>> >>
>> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> >> ---
>> >>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>> >>  1 file changed, 20 insertions(+), 10 deletions(-)
>> >>
>> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> >> index 77e2f1bc22ad..c1a0272f1a83 100644
>> >> --- a/fs/file_attr.c
>> >> +++ b/fs/file_attr.c
>> >> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u3=
2 flags)
>> >>  }
>> >>  EXPORT_SYMBOL(fileattr_fill_flags);
>> >>
>> >> +static u32 xflags_to_flags(u32 xflags)
>> >> +{
>> >> +       struct file_kattr tmp =3D {};
>> >> +
>> >> +       fileattr_fill_xflags(&tmp, xflags);
>> >> +       return tmp.flags;
>> >> +}
>> >> +
>> >>  /**
>> >>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>> >>   * @dentry:    the object to retrieve from
>> >> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *i=
node,
>> >>                               const struct file_kattr *old_ma,
>> >>                               struct file_kattr *fa)
>> >>  {
>> >> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_F=
SXATTR_MASK;
>> >>         int err;
>> >>
>> >>         /*
>> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>> >>          * the relevant capability.
>> >>          */
>> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABL=
E_FL) &&
>> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>> >>             !capable(CAP_LINUX_IMMUTABLE))
>> >>                 return -EPERM;
>> >>
>> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->fl=
ags);
>> >> +       err =3D fscrypt_prepare_setflags(inode,
>> >> +                                      xflags_to_flags(old_ma->fsx_xf=
lags),
>> >> +                                      xflags_to_flags(fa->fsx_xflags=
));
>> >
>> > Why is this needed?
>> > fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
>> > VFS in all paths,
>> Right,
>> > including the masks conversions,
>> > and fscrypt only cares about a newly set CASEFOLD flag.
>> > I think this hunk can be dropped and xflags_to_flags() can be introduc=
ed
>> > in the patch that first needs it.
>>
>> but wouldn't it be better to keep it for consistency, since from now on
>> set_prepare should only handle xflags, and not rely on the assumption
>> that flags is kept up to date?
>>
>> Though since right now it is kept up to date in all paths, we would just
>> need to be careful in later patches and wait until fscrypt_prepare_setfl=
ags
>> is switched to xflags (?).
>>
>
> I think it need to be switched to xlags with signature and name change
> as we discussed in v2, but for now, I think it is a bit of an overkill, s=
o
> a simple TODO: comment will do and no need for the xflags_to_flags().

Ok that makes sense, will do that.

Thanks,
koraynilay

> Thanks,
> Amir.



--0c72347b9d303144d49995b0820c9afee41f71d286bf4f6763a3a1f80d2c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxVsJwAKCRDmj22qf5IG
XPMbAP9L29QaPNfMoLPeUMR3NSY0m9o7tENmtYfvuy97RuVsZQD/V7S601zK3WQM
y1pfOYONDSndF1xD/5sSi00KrE7XcA8=
=+Cwu
-----END PGP SIGNATURE-----

--0c72347b9d303144d49995b0820c9afee41f71d286bf4f6763a3a1f80d2c--
