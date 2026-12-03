Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337305;
	b=TshNN7pnzSVbuOd9gyEt6+LDoY55Bipd7r41Ai2LLM/T8OO8zci5KrDAHBtlI5he4wp9
	 AFa4WdJKKWCXzchq5VEC7XUcbvMWmqyps0jGvbNxCSgMNIguZVLRAdBgqbHhJKyYLKWI6
	 gdyDHpW+32UhnRYK6KwfCraeitIQ4+/ZIDVSk+dHGm/hrhUMttdOBsjfkKZ9DVIQ7zG6d
	 aKntGnpJp6XJf0wa1Q2Dxtt+fL7TmooH/aoLiLw3zajfVGXk121DvA5EF0VWTd9F4Mjx2
	 Gm/5E8mf4aZDYkbbuh5z4aVMyZ3IxitwFvROPjOQSB79vCOb/L0ZMgAwLA+lWy+1yJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=bg0G6hE1+kyUv4jXNCvxxozRjTnnogD1LIaUnXd0+uA=;
	b=BdEfgecN5K4lUZ4AIX+bzy3JQz2Prwylx3bgywAE5rjsktPIziKjf9g4atOQBmxiBsqM
	 q3Ru5Cl3oY4u7RrOqhprDLnKRYzEM5LIp1Cxwugoh+2XFjY0+VpehDohDe39kPgHUGtZN
	 Nqm7shQperuIiguKM8PtwOTmWfs5II42JfzskO+mK0xhPsy69wWu+SBnk43ZCPxHi6rVP
	 shQF4HE+0sRHPxiFd9L1Tlub6Ze/LBYVGTXQE0eMLKx7QkZXlC32a66A3qdZeueq9WWCI
	 p91goq5OSDfy4I4kL5jkjRcXUfoLEXV62J4UJMeXL4Cjd1QKCbaxsW6K3xmrp0usSMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fvLNld/0";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C0A606A32F
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C0A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvLNld/0
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso207621f8f.1
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 14:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796337303; x=1796942103; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bg0G6hE1+kyUv4jXNCvxxozRjTnnogD1LIaUnXd0+uA=;
        b=fvLNld/0UPzxpJEHy0zc+iMFTtF6EDi3G4aUSxmWNm4MqH9zFyt/0fKVrjL6JMC7IW
         OWSyXyorJtHd4lgXJh+fUwzod3WKb99I4BMKbpnyib6/eIZ0veBeKaLLpnK83yeDSNTz
         g4brRokC2j0Hp139V/L8J5CuV07MK4CjCllloNA61a6zZfzeKOcQawJMFB4EO11N5iOz
         zKpeTzbxHVm15qoCLHfN1OX/KqoLwWKd76G54pUvNMLwLSXZu9jX01b30KPCU7u4Q8nG
         n7PTXjO0RJiaAXyQ7+cqaDQRcHkK4HR8OJKetpMMkl0pSGSD3teU1VAq7TsJqHPa8CNm
         PnIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796337304; x=1796942104;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bg0G6hE1+kyUv4jXNCvxxozRjTnnogD1LIaUnXd0+uA=;
        b=vsj/3tXWYRUIlpbXxuVaGD+DMnDP9VDJEHud6BgiM0SW/h6wbnI3jFgLoGYk0y7Fy/
         BRm91CZReaS5ataO18rPs6SvSx+SLW6AoW+A8hlGy43kJPyeXtyOw+n3YCWc+XSAnErb
         yyyOwVdgD1lBM1UfTMZ8MfUOAANDX0zuSCZmXkkcac/zCCgjoBG5hmZcd47MoCUhvj0S
         BbDHw90GCORz0jhtS60TEzHXgwI8MCwpeJWzjcT+CyCjxAycq2PwWiGh4ub3ygTXxcro
         XRc5Dj3WaP3Hj/YcyGFJeRcwvKih69oZEpR9Qigcc+OxMUuZtWt66aawpbxulDEGey+D
         V5PA==
X-Forwarded-Encrypted: i=1; AL+hErEo3U7MHNEWb+QgANKGnqlYVGhsfdLOV4MmErEtvTjtdr+9+wJDk+wno26bguAgmksxUv49l0cpBfswtA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/9MRUjNSjMvQDjZEz/Tv2lPlM9zsN+iuu5/s0v8pTZR/3YGoB5
	U/7Gvxju41JNsUVF8NLh8mM34qhROo4Ooem2AKVdJ4WjensfidIFDsej
X-Gm-Gg: AZFdTZeiXeobEC1lV7LSqXRl9ZUUlt+94TV0TrC/bd4yg9uXDHhZ7z1wf1pnCZ6UUWR
	JtfCQcHvBj1UnG3sfoki7zAmWqyp15+ARn4pwpOGbxBm7O7jiluWBX+E7GngQzLBYdi7EF/KxWg
	FBaFSL+Oy1OXdZ4ddTmyXrKwfiWvhHGmr6wxcx4sjDU3Gmd2zQnDig1gb6RmuEBj4gi4wxNOyGt
	EVvc0GdQ6+W5ZnjyaF5ez263oDB/gUu8KMDcIHdqGk5MVu6kksb7hnjpqI3shw5QEmQzK/azui+
	m3ZBb6PBV1HQr3Zn8pEr7z+aK9ZeXs3v+FP32XhMe28hlnedIGxw/hnuYSMoAFHT0xX9CaFdyFS
	SPRwlh9O9OFy22i9IMqp7f79q1P8J/Mm53IOkjD2C6Z6jPbOkIFpKK897aC/Oej21fv4kHe4azs
	Xq7ExwOlty84tYMmGz3oxraGaZwjE1A6HrgwPjpWhCV6fxh1RjVlw5HEBF1h4l008dl1q1d8kPz
	/Z9itNfKP6oH/asSk77sqbBskGcZ9uEpKKHbKJ1PzxeeTnECT0yfLWymjgawnaEpOtm8luBUeFp
	PwRRNw/zEUnj1caGz/Z8xa0EHg==
X-Received: by 2002:a05:600c:800e:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bbeb8cb1f3mr1287475e9.18.1796337303467;
        Thu, 03 Dec 2026 14:35:03 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6ea33bsm1328345e9.4.2026.12.03.14.35.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:35:02 -0800 (PST)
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
 boundary=4f5c966b3328a25b0432cd289bc3d4d618d6609018baeb563460f7544937;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 23:34:58 +0100
Message-Id: <DNBGFEMGA8HN.PZZWEE69Y3EK@gmail.com>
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
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in
 ntfs_fileattr_get/set()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-7-koray.fra@gmail.com>
 <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com>
 <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
 <CAOQ4uxgRSEoRD97_KY2X0aoYRwnzE9r7xbr4b7TaodAnEQVbsQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxgRSEoRD97_KY2X0aoYRwnzE9r7xbr4b7TaodAnEQVbsQ@mail.gmail.com>

--4f5c966b3328a25b0432cd289bc3d4d618d6609018baeb563460f7544937
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 11:29 PM CET, Amir Goldstein wrote:
> On Thu, Dec 3, 2026 at 11:11=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> On Thu Dec 3, 2026 at 5:55 PM CET, Amir Goldstein wrote:
>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
>> >>
>> >> Add support for the new fileattr API with masks in ntfs_fileattr_get(=
)
>> >> and ntfs_fileattr_set().
>> >>
>> >> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
>> >> helper and use it in place of the previous checks in ntfs_fileattr_se=
t().
>> >>
>> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> >> ---
>> >>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++---------------=
--
>> >>  include/linux/fileattr.h | 31 +++++++++++++++++
>> >>  2 files changed, 72 insertions(+), 31 deletions(-)
>> >>
>> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
>> >> index ca088e7d636b..44c025c7280a 100644
>> >> --- a/fs/ntfs/file.c
>> >> +++ b/fs/ntfs/file.c
>> >> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct f=
ile *filp)
>> >>         return 0;
>> >>  }
>> >>
>> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
>> >> +                       FS_XFLAG_CASEFOLD)
>> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
>> >
>> > I think you may have misunderstood or missed my comments about introdu=
cing those
>> > in the prep patch, or maybe I missed your answer, so I will repeat it =
here.
>> > Include the above and below in the prep patch...
>>
>> Ah, yeah, completely forgot about that.
>>
>> > #define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)
>> >
>> >> +
>> >>  /*
>> >>   * ntfs_fileattr_get - inode_operations::fileattr_get
>> >>   * @dentry: dentry to report the flags of
>> >> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, stru=
ct file_kattr *fa)
>> >>                 xflags |=3D FS_XFLAG_CASEFOLD;
>> >>
>> >>         fileattr_fill_xflags(fa, xflags);
>> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
>> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
>> >> +       fa->has_masks =3D true;
>> >>         return 0;
>> >>  }
>> >>
>> >> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *i=
dmap, struct dentry *dentry,
>> >>  {
>> >>         struct inode *vi =3D d_inode(dentry);
>> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
>> >> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFL=
AG_NODUMP |
>> >> -                     FS_XFLAG_NOATIME;
>> >> -       u32 readonly =3D 0;
>> >> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>> >> -       unsigned int new_fl =3D 0;
>> >> -       bool forced_immutable;
>> >> +       u32 linuxflags =3D ni->linuxflags;
>> >> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
>> >> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
>> >> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
>> >> +       bool forced_immutable =3D false;
>> >>         int err;
>> >>
>> >>         err =3D ntfs_emergency_state(ni->vol);
>> >>         if (err)
>> >>                 return err;
>> >>
>> >> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>> >> -               return -EOPNOTSUPP;
>> >> -
>> >> -       /* chattr passes the unchanged read-only flags back to us too=
. */
>> >> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
>> >> -               readonly |=3D FS_XFLAG_COMPR;
>> >> -       if (NInoEncrypted(ni))
>> >> -               readonly |=3D FS_XFLAG_ENCRYPT;
>> >> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_=
ENCRYPT))
>> >> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_R=
O_XFLAGS))
>> >
>> > If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds=
?
>>
>> Personally I find it fine lmao, but I can see what you mean.
>>
>> > Why not has_unsupported_?
>>
>> I did it with has_unsupported_ originally, but
>> fileattr_has_unsupported_fsx_masks() is a bit too long and I'd have had
>
> Yes it's a mouthful. If you prefer shorter something like:
>
>   if (!fileattr_check_fsx_{flags,masks}
>
> Is also fine IMO.

Yeah, that is better, I'll see if there is anything better than "check",
but I like the format.

Thanks,
koraynilay

> Thanks,
> Amir.



--4f5c966b3328a25b0432cd289bc3d4d618d6609018baeb563460f7544937
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHukgAKCRDmj22qf5IG
XItzAQCpDufG2otd5DBLH8ZQvWiyXC5Eilm6cDP3YLZCtwUkYgEA+LDctO3zt92Q
TgcL1IIUFZtv/02LpgJkS5XuG/ToIQk=
=VjAx
-----END PGP SIGNATURE-----

--4f5c966b3328a25b0432cd289bc3d4d618d6609018baeb563460f7544937--
