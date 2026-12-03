Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796336996;
	b=W+axRnyiWP9QHolTzg8qUP+15EH69FC+Y5wbz5z/lzfg0MqrjjHs4+RPF7nqngODOh/q
	 /aFvLvlEAtyo42rrCuiH91oaePJwt8kKWrmaDq2Rugx2i87FcDjfHnL+kqB+qnPpAj/TU
	 yFAaI2qYTQ5SPoM21ksEZUudRK4sYSSI36hPcTkGraNkU0tVTUnjk4dbbJRpJdIiucJK3
	 lRipa25RKsPTvOvu+VgDqk04tHQiR0LG1PFGFxMrxCe9AqoDXjIesnPZphfTz1vq8T3vS
	 sW/amnkC9bOzddVmm1SXTDrBI4AjvKd2qd3jgbANAV01sTf/LId1AWrvhami+z5n8pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
	b=czfpxrKTgAenBbH2MW8bnPsu5+HAuTlRq3p2j32nuTlEPkR2LQyDUTlJqmKFLzV6ijcC
	 z82/8UiK7fOhL4S2r0qjTq78qAVCFtAtP5WpfL0IkalbnKU19+jFyP99G2q84r8EXy7KR
	 1YXCnlkqPI1Sc+xz5cQePySXPm1urlkywcmnc5REp/bzxb9pLr+1StR845xSnZuk5HdnY
	 M1iZJeZJmUK2MkeDkcD+XPCrcbvrP/W5YScJ82iHWNm9vK/WgeErisWsDr4QePyY79zZT
	 NDSNf3+GeHyzOtSrwgd1LWtvxVsD81KD4OU//q9RPjGGuIpapgMZklS+bCy0/LcRohQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73DB606A332
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E73DB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso373942a12.3
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 14:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336994; cv=none;
        d=google.com; s=arc-20260327;
        b=a4Joq7d+Adv6GzIknO4IHBhgD0/x2olUjEYs8uuHDntU6sRylbcweopVQXlMTCFoc/
         2JenFoQA8Z9yw0UrUwllzWgAM1PxwH9EMDKDnOPM9jaoiW1wPISOI9oWJRWqn/XIkmdQ
         Q92OJL3Cu7P3Xt5W46n+fN+69nDu0LIfxlbjAC1oa//xamK8PBvAKEkYC4RbrfrvCxG5
         Fy//neOj3r5DAYiZoPIRKiYx5WCT41vByFqwsFIGDQmde7iJNHVQlX2NCX1SKtvawc+w
         iUSw3U3rfbWdkcUM1zFo1cCw99C4Hg2zXLW6dOFhTIqSIHAgeEuctat+wynW/SKXJAep
         UrTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        fh=7YSTlse5FxWPhwiP1SkrukOEjTDrAm/C4zeIUbpfegc=;
        b=jo5SDrQhFMhlX5vnjEELigHXz/WoLPNeBVobD/0l2/kzZIJuI9zser0MTkCOqgFTZr
         uyrhgfea8ZQMw9P1zvfDDc4CBEo2j85AunLTxQrD+/E1MQwi5PbxXLIrj21qpnDizDwj
         VuM72JxUDdDVLeiX4qUydx5WeRoatDfc/g0/0l105kvifxhTXwWBDzAE9i1grAHsUr1f
         DwWHWfaAxGDI4H/r4r7UBLKiwJMc6pkBAHvwi3CGvyCRRM6dZ0EjgWuubbC9cbg6pqoT
         0pRX2/3okRyJDz6d4VzIeejGVDLixlfDBSezAB9RP9qnCp7AoDfHaOZg6dO+rViUfFw4
         9fYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336994; x=1796941794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=uuqW24Vq7Q/oJM3HAPuyMiSbyKmXaaM0VkIC5nOI/6khjXbMxxUOrgKdx3MAKgcLrU
         wOlREhi7CIOeecoXDuDZ98DGnf7Gpq7rfX3v6dUWXFj9lOL9a1NONWCEO6Ca2V9BUA+h
         r0NREZ4tOHRXuui0EjzushpfZROnedOBIBaIDXp89Pi1rDynSZNyMw0iJiuGAYz40sH0
         VEDrrIjtRNiznSMmCBjDk02RD2vWSqk/TRrtFdx1nwV6e2UTsgvUf7mECatwSHq2kMay
         VZEKhLzgYnX4aOmSm0ocWjW0fYOXO4chtOSGj493CqiY1cwyZgrgpFqYg3pevS0g558Z
         PR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336994; x=1796941794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=IpAKjUSRoEFqUTEcWRVkEJW0NMxGVBTKO4H/1IJgVkfoV/twQGfk3dPnJizDCmTAYu
         aas5WpEt6JtG9GGOi60JSpoEItJ8JBe3fEecZTCmLYB6vmn+dd3RCjTNfxiW4JyhvfDy
         7c3gc0COtKRtkeNRJNcETNcB8Rgs2cSociJFA2yrffpGmLcv9YL+aCe+Drc1Vaz88Dey
         trS6N6/ard/4H+C5XgQtpv5/s2Bll4HAysQRWAB2mIcwLGG+hO17QcMcX3ZbUzFQH1Ku
         6m78R1tNpdSmd/YSes1i/qZChxCTxjX49uzVEgifLANUpcPHQw8XF3MQ5jQPT+LLIyj9
         kOcQ==
X-Forwarded-Encrypted: i=1; AL+hErGtHy5HoFz+2jEFChzU+y+jzlYU0NH72S+JXzd5Ng1Ega6uga28UG4Xa6r0ogTgs9lWl7T9i7ipNO8V4A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8owFTocnaPqvTQy2k+UyE3tPI4775KujI0+ADrRno3yDQKNF4V
	as+poIkju/eJmYMCDz5d4FI83WrEWIrHoMwD1BK2CKe30TrTl9vDtip3ONKwYori7OfEf8I4qbr
	AC3i7fPE447JCd8cM2gVg48mG8QZklUU=
X-Gm-Gg: AZFdTZcgJY+Lpu1xu325P8VbN8oV1Sl+FHYy1D/zuHQ6RVtemzeid7jsMRdFyI/lyJX
	PyUO9Wkvt6E0ZVYwUXzw1+9tDJTvQNQz4J7l2e09Vk/I2XIO9WocUyfzBq0LeEqyBGVIfmJ5HCs
	egt3h/K55ctpfMrgwlzXLtZXv9wI7a/GJuSaz6OJFGXI2arEM+Hvv/Ln8MGgeiVrOPsz9ab23Fr
	53FAtvb8tk4tLIY0ZNFmQxownTRrNyK8l3//KfC4Z018DYd5sWQTdtbDt8lqhsg3cVZYRE0Ru/e
	nEHWbiRIjKndCU/Ek73ZBq8SXHk4gYhSeNUwWFFwg9xGHTtaX7q4UdQ+mpuMLetMXF6HqJmLFrn
	zB4/WpfAf3TdozAzgV8xHSzTT7FTQOigWafVDDbsvnXutDSvFFbt7YIWJXS98m9okWOO8cAVrkd
	8hiJPnFjfnqVFrUrk=
X-Received: by 2002:a05:6402:1941:b0:6bc:6bba:1e5b with SMTP id
 4fb4d7f45d1cf-6bcc0d6badfmr142019a12.17.1796336994124; Thu, 03 Dec 2026
 14:29:54 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-7-koray.fra@gmail.com>
 <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com> <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
In-Reply-To: <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 23:29:43 +0100
X-Gm-Features: Aa3M54pbxisTPwmpy2035Buz2I7JAmJXU132WkIiYWZ2ql5VAedUmq8KzvgdZfs
Message-ID: <CAOQ4uxgRSEoRD97_KY2X0aoYRwnzE9r7xbr4b7TaodAnEQVbsQ@mail.gmail.com>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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

On Thu, Dec 3, 2026 at 11:11=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 5:55 PM CET, Amir Goldstein wrote:
> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> >> and ntfs_fileattr_set().
> >>
> >> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
> >> helper and use it in place of the previous checks in ntfs_fileattr_set=
().
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++----------------=
-
> >>  include/linux/fileattr.h | 31 +++++++++++++++++
> >>  2 files changed, 72 insertions(+), 31 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index ca088e7d636b..44c025c7280a 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fi=
le *filp)
> >>         return 0;
> >>  }
> >>
> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> >> +                       FS_XFLAG_CASEFOLD)
> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> >
> > I think you may have misunderstood or missed my comments about introduc=
ing those
> > in the prep patch, or maybe I missed your answer, so I will repeat it h=
ere.
> > Include the above and below in the prep patch...
>
> Ah, yeah, completely forgot about that.
>
> > #define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)
> >
> >> +
> >>  /*
> >>   * ntfs_fileattr_get - inode_operations::fileattr_get
> >>   * @dentry: dentry to report the flags of
> >> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
> >>                 xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >>         fileattr_fill_xflags(fa, xflags);
> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> >> +       fa->has_masks =3D true;
> >>         return 0;
> >>  }
> >>
> >> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLA=
G_NODUMP |
> >> -                     FS_XFLAG_NOATIME;
> >> -       u32 readonly =3D 0;
> >> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >> -       unsigned int new_fl =3D 0;
> >> -       bool forced_immutable;
> >> +       u32 linuxflags =3D ni->linuxflags;
> >> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> >> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> >> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> >> +       bool forced_immutable =3D false;
> >>         int err;
> >>
> >>         err =3D ntfs_emergency_state(ni->vol);
> >>         if (err)
> >>                 return err;
> >>
> >> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> >> -               return -EOPNOTSUPP;
> >> -
> >> -       /* chattr passes the unchanged read-only flags back to us too.=
 */
> >> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               readonly |=3D FS_XFLAG_COMPR;
> >> -       if (NInoEncrypted(ni))
> >> -               readonly |=3D FS_XFLAG_ENCRYPT;
> >> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT))
> >> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO=
_XFLAGS))
> >
> > If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?
>
> Personally I find it fine lmao, but I can see what you mean.
>
> > Why not has_unsupported_?
>
> I did it with has_unsupported_ originally, but
> fileattr_has_unsupported_fsx_masks() is a bit too long and I'd have had

Yes it's a mouthful. If you prefer shorter something like:

  if (!fileattr_check_fsx_{flags,masks}

Is also fine IMO.

Thanks,
Amir.
