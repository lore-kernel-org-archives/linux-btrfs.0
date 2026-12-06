Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565895;
	b=Lq1z222kDdQIuJ+bhzMK4V13tqb9/XmMPMX5MUYRaJ+j2O1Svgda8Y3RHhcQWY5yIToe
	 Nind3iPDzoqPlP3LahIObSr2YSDZgRnz0XJxymsAEcPoSPMb6U1elnc3nDTAmpOpazvN6
	 NE+qvsz9u7QIwgBw1M+2vzaNbpEXKXY4UNGBXsvsIINi4ZgKHjakwEiGptgDNOL8DnRwl
	 IqztPyCj2WpmhDnKbypG0AalqeY8tB9adZ2Kd/oFGkBaqsIBztbp1Kx5YdrTHLfCInf3y
	 uaP8YdyWe8sMCZgmNi0rYKqA6sY3pylL9PtCWrIDe+8TVgO6YB56Qgl36uvtcvx+KUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
	b=Rz15Yu5gdCE06N/nyWwGYopCczvU3FC5xjuZhljQoYHPsCSVgI302FIWNjWp5VSaEpa3
	 HNMIRQsQ5Bo+ZyXGnLu//HX4gV7N4HMY22VQ2Mqj2oFz6VvbDz9moixMi45fgKjEKDiz+
	 gvw4RNJYQL7xrspjXWd/mxv8OQlRmWmTO3nl2ElmU/Ogpc5VGP2SQ0tYA81mqVZJFtFUa
	 aSu43lUO5vC6I1F6Dcr5fknZSwYMePzboWNZd/z41sfFX6mO5RXGwoFiuZKL5JFm0Ugtm
	 s4MWR2R28W1ZANHv/6JUE81N2INDjgj+Gl4N3M08CJTkspisoUFWMqTD2LznDQpA+zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B792606A335
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B792606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5639228a12.0
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 06:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565893; cv=none;
        d=google.com; s=arc-20260327;
        b=ikShhGLw6RgDwki9lvm61ZfVw/8hQq1n9YCnmX8JsdqHVRJvS2aNqBBxwybuEUpZjX
         NQFifN2Gk7YK0XloX4oe3kYvpaW7zDt48M+hM8Lq2Pnh3XdtMzo3vK4z6BFAkfvLbmDF
         t2rm1su38w6TZJygfGPlb2/2mAv5ugD6aH5W3zsdESPimr+46U+E7CXSaNsAOfiolIQx
         JEuDydJikb2Ng2z7AhFeuAzaG95BETPrf14WGO7HdR+3IYN04JGHJQmbLa9v6D6m4Inq
         waHOpHLv1ZBQhdNZ1t9om4htmsgTlVkFWXfL98SqDkCq26vhl5ioDv189jYP3Cfa8XsP
         QWqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        fh=XGMSa/evY4Yh541n6TkRrW/6iwKWKqOj6oWgwdtrbuo=;
        b=cbyTaIAQMIVo+uqhrx6ACnt5QjId0pBQw+F4ebIeyBuhbOj5bhlgKirn15e7AFcmAh
         CPdR5YY3IOI7422CBr9kiew0SqCgleawyd2oifVsxlnI2BNks+GxFDXg5MCr5NhgW09e
         WtjhJ5coFX1VzuaB0/loeVs4kKU68s5p3oTBVw5pOuiQ//5pmoss12yZOsto87kmUWcU
         90cb2wUle/kpn4Ku7su61hhaiz5Ugma7qH85/My9gWHVwz1uFwF4UIg3FQ5IILvNc5p4
         KqOxfhDka7vaR/tVtBACWjQX20RC8aTA8MFmaicWfcrK0TrnL59wgKiGkOdGhfS86GXz
         Z+iQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565893; x=1797170693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=jcOJoDoNaV7yF5pmNjKpTdREgDj2YTTym/GI6IuSm1w1cz+6z9Qdmnxugd87bGzypr
         v/Lhl21HliliWxv08V6thZbprxENT7vy8aRboHuS3xDCNt5NZ0IgWxHMLT1rmvVrgVO6
         eHN0MMA8HHVrVfBdP/zJ/GN+p0+D2ZARmLoE92NCnoSh50qfIDveGXFLanmUtUflzO/P
         PzLYA1Hg57KjhnOFwGl0m+AyLszXW6IzraXX9lDDAQ7PDe/h1Ig+RxSjme5o86MbhagZ
         C3SkrH/903fHoDunrenSYa49pz65GlGbOVDWIvToJNQTvStx2C9uNA9c4MpGPUUClhml
         F1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565893; x=1797170693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=VmI5HufKBC92Rw6ai6KJnFBCWqWkN1VRgTG31iwlZjB10LQmCu11V0hYVywi5Lz3nt
         en8/hdy56ZJ3G2TqC6eMJpxBu073/mHcZGErjG90pwd/cjL6ws4ZOL4Ga7TuWclxrX1K
         6JonwWtVcGncF88HVM5mFYIIPnsNHyeo7OUXMPQscvlTI8Ob0FaoCLm8iwt0ZHbbpbGV
         JgCLee/fJUHK0Y0YfUoh105DtWgWYmGPTm9ImxY/q+qSNZPLxFgFv024gTGbrPAWJ2mR
         OvzulRyOyy1cTqqlhQjw8pb7UO8Y2u5wqKPr3EgCkmWX5u4VZ/+lxI8q8ZSg1o110rsY
         KsZA==
X-Forwarded-Encrypted: i=1; AL+hErGl+ysfZ0C8Ow/sUh7Da/vXn3uMlTDZbF95X8lBnL7Pub3n4p/kM/G1KACzqImrMHUG6lpT05WHcDdhmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE70JIhYCSjmp1zkYSejXbEP60TwR5ETtyK3zAACboRHK7VM7se
	41hI0qQiEZit3Rbq1O40SQ/sJ49pXQTyKb9zGXfAtm8toCOdkbW/k6ZCL6uU7ax9ktsbBZxIv3b
	2wGouIiAZDcB+I5Qhi8JAWO4P/ePuVgo=
X-Gm-Gg: AZFdTZcYbwLPE76GbilvipNTvmcu9Jc9yLTCp+dSndT3rcBJI7e70Yf4LUeEjxWHzoz
	cuxUDkyUGxSotG4lMBdxZ0hQUDvzZrRnupeFGrbAXibcnDV8z7kPKV8i605XKkRkz/aFEB6UB00
	r7h9EddL/0bcJEmvvX9xV8WoHbfBB4ruIPPX0l7TCzuLxtGRyX17I2SzUrfwOp98mzAQEw+2ml0
	UQdfQNN0EcSbGPnRY5ZRJppq3wbTbagFbwb9Y+GIpY7d+4agcieGaQ3nwZz26YHm4zoz3Ax1pPq
	CielTf6OxfvjfgoJOYhPeZERsEn6hEquiE4lwWnXKcRVEOwjQUF0H4XpWS/VCt2UAEuPgyrjrn7
	Edrtrimt8R8ZrlR4VRTGj/77pp1/FxVm9xMGhBJSvXw+e+Wq760RWI6IU0mgbBGVkg3BZGg==
X-Received: by 2002:a05:6402:5686:b0:6bc:9126:d63e with SMTP id
 4fb4d7f45d1cf-6bc9c6c675bmr4550767a12.19.1796565893196; Sun, 06 Dec 2026
 06:04:53 -0800 (PST)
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
 <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com> <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
In-Reply-To: <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:04:41 +0100
X-Gm-Features: Aa3M54pXVPYByQ1o2DFIiv63lkfI5bFmzc8l7VnoBRmHMXU0A-9WdFw2q-noWKQ
Message-ID: <CAOQ4uxhkD4aQ8=gvh=3LXsmePyFEpifO1E-cWQkd5z4vgCjumQ@mail.gmail.com>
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

On Sun, Dec 6, 2026 at 3:00=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 1:19 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> In preparation for the addition of masks to the fileattr API, switch
> >> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> >> xflags and refactor project ID value check to be cleaner.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c | 30 ++++++++++++++++++++----------
> >>  1 file changed, 20 insertions(+), 10 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index 77e2f1bc22ad..c1a0272f1a83 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32=
 flags)
> >>  }
> >>  EXPORT_SYMBOL(fileattr_fill_flags);
> >>
> >> +static u32 xflags_to_flags(u32 xflags)
> >> +{
> >> +       struct file_kattr tmp =3D {};
> >> +
> >> +       fileattr_fill_xflags(&tmp, xflags);
> >> +       return tmp.flags;
> >> +}
> >> +
> >>  /**
> >>   * vfs_fileattr_get - retrieve miscellaneous file attributes
> >>   * @dentry:    the object to retrieve from
> >> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *in=
ode,
> >>                               const struct file_kattr *old_ma,
> >>                               struct file_kattr *fa)
> >>  {
> >> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FS=
XATTR_MASK;
> >>         int err;
> >>
> >>         /*
> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
> >>          * the relevant capability.
> >>          */
> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE=
_FL) &&
> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
> >>             !capable(CAP_LINUX_IMMUTABLE))
> >>                 return -EPERM;
> >>
> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->fla=
gs);
> >> +       err =3D fscrypt_prepare_setflags(inode,
> >> +                                      xflags_to_flags(old_ma->fsx_xfl=
ags),
> >> +                                      xflags_to_flags(fa->fsx_xflags)=
);
> >
> > Why is this needed?
> > fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
> > VFS in all paths,
> Right,
> > including the masks conversions,
> > and fscrypt only cares about a newly set CASEFOLD flag.
> > I think this hunk can be dropped and xflags_to_flags() can be introduce=
d
> > in the patch that first needs it.
>
> but wouldn't it be better to keep it for consistency, since from now on
> set_prepare should only handle xflags, and not rely on the assumption
> that flags is kept up to date?
>
> Though since right now it is kept up to date in all paths, we would just
> need to be careful in later patches and wait until fscrypt_prepare_setfla=
gs
> is switched to xflags (?).
>

I think it need to be switched to xlags with signature and name change
as we discussed in v2, but for now, I think it is a bit of an overkill, so
a simple TODO: comment will do and no need for the xflags_to_flags().

Thanks,
Amir.
