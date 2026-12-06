Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566354;
	b=AVPhb6oUpV9KEg22n5MSYsDYAiPHBxUxDEEhvYH8ME4O1e2sE5PM6G+s5t4LlnwQyAtg
	 AemVfJ18nmvzKOpgX6fTzVK1G6H+kWQHY8Y9Xs/k/9Kih4auJeTYBRcOu/3K/HsqZk7DW
	 fzL7hfAgdrfQc+HZEOXeFSv04owMHoNFsfapGJVwD0w8EadMc/UmkdwWmJC0AeoDCckLh
	 GY9QYmKoDep57a0XsfUZBBfHo8K40CqPjJxLapL6yk5tg+M8Ib0j9FiHIZlD2ZSXLpxZw
	 quf7IUQovC2gMMywOQuINwhwXiivTWd7+Pd21oi3xmr4LwrtQZRz2NU30fHj2m0RdqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
	b=GH3p2Z2CyLGGTHHeq2I0ptNqV+bnaw+BSMcVTweiJD/UW4ZJB7FRSGxZ7P5gz4In3HJp
	 LJmkch+RUkIL5qYxNV2v7QxcV4LHECeml3mqgqjmzWxf0NKXEiLIzwGq9ascHIQZkCHge
	 QqHfxzgfQm8DdGIvE6z9J9BN6pYllz9LLZMVek6+2+I63fFM6uoDnvTsMbDbll0IAT4MT
	 spB9iKMtvHBeF41JQ887rLaKX/FwWOQRytmPYLt9r63wszbfAHxjaf9NwODGP52t0dvEE
	 D0V+GkpKEfJZvr1cf8jsWyYqIZycl/C3TPmQ0k68TAY8AT8yDx/Ije45I7JOr/c+OEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A23A606A685
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 14:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A23A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so3212410a12.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 06:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566352; cv=none;
        d=google.com; s=arc-20260327;
        b=KjSWT4oacQ1DwWw9vgTDsRZTKFKjHmE43MMjWswuTUD7HttvtqGY8rHrA+obmrcgwz
         UMt31c+zKNMYM88GBn36YR1t4+zK6jIKWglsxVXE1VbDsdtMBwDzZuxuYHDQOr9EzRmF
         fB2wyDZyIBSBnRQuvZp5TlvqBuCgIda+tKY2kpS2H27+kkDOOfdt8X+jcNVXhn5bkfEf
         606zNWfC+lTGlV6FX16N5vYor5J6+CVNwYgQRUnFKC65G8cINcdoRlsDLRrM7x+g2eoA
         f9HhOh9XNXy2a4UUz6YzGuCyOxzg6FcXlQcrqstiLsJPxek9TEWFZ3uAAAFvPB9zma+h
         Uavw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        fh=MgKvYoDsrVIcqjphbhXB/Hb23C4CY/Ng8/999bsoidI=;
        b=hpT3iCZTkTEf0zOZDJ0ZErHY8vxLN5TlSBojj9UEL6J3QKy/6t1D4Dz1muOGK7xLmc
         h6NPhhxaZNYqqEc90NoAK1j/aOUtp55/IVm4Vc6ejBI63N52eVQxoW9mfB4sdSzM9Mbd
         O9tONj+ckQbY86kgz1mhz/heDp0HXyzvDjVD6lNdMYPhlDr0IPEHltaYCEK5j+8v8EYZ
         ZkXjB4NH7IkY0yc8RwfijNDnTwRtfz7aQ83gXcHHuJ+yto7TUqQc6gByh74oqbnYGwYS
         t6Fe8yLeX3Kl+2xZ0oFCjGCUnxwACnJbwAhpb91unhqDWv3o+JCPrq9HRK3C2PCh9ori
         7bdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566352; x=1797171152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=hSpMwpIMYnbEDLSY0293CBhOICvHQ9rTpEGa0shtH5l1IyI4ZGb2ZxXULOYz+jXgMo
         EH18pAWVbdIimZjKaJJ7+S2nPItgtXn/Cie9wj8fcqwomRUWNie1nqAAbN6YjkQkf7b+
         Ykg4sP4GZkAU2FsoKLnjNJv9J15no7vt0gY5dM9v+u6nhPYs4jET+M9hqF8DchyYrdjR
         bWC2mWLRlUJUzuR29ei/DrOclXX3wJwkGfWrcCL6tkd5FSr33HXe8G4kRPeCMeFeloex
         ZWCVjYDsnUFskgI6aUuBlJoLri+9XGT9TagZdVs+N7fyJUmgSmqQZXk6P5IvDGIVJyHg
         fY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566352; x=1797171152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=OWjK33ONASnHTWgG2e3gQrlnLJHOONrhQk4MhgzPMb9z+m4Hc+aV2rV2cpxllaNjxy
         k00PQ/Aw21WsGE5sZSNC9Nw77uTIQB/YjXROTdgmy9a0cmbVp4emB7rXB+UmQImkOUuZ
         5iqUuySvj0dIbF+Qsq9UAshT6kK/Z2LMZ3/JPHaBQXIrqvwlsJIqGcXLoi9rtzwedSgI
         /JWtm2HzDj8emZ6fjXodp+PkH1w9uVjlwEAzd0wmbWS3eaqqpnMXdosPUpeWG+CBQve4
         5K67voOxCYHONCZx7Ua0wttRVUPAkWDHPh4uiGZIlc4BoVhVINSnmobiMOjI8SL4tnZq
         LEig==
X-Forwarded-Encrypted: i=1; AL+hErESaW6nOLUwj18f38Fz4doO0rVDlQvQARpahqOsm1ry14Ds6DXQ9tmBUdnOrdVyUDZ02kYxv9FUlHeYZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHKrN1ZRXbFBWA3SEgeMRnGSHFnKadTEuKEcckqIocz/uYnSdXY
	bAvb5cav5s1Mtoue6mo0Rq6cxbdRTy4FXgEWALByitZt9tPMMG9d99OwwwTiCJNUiz3o5NASSDy
	WlmcmVxljwjpqNM01+LflvXgNVJQbutU=
X-Gm-Gg: AZFdTZd33DwNVlaFWTaNmk17dqgkhygJ2WiQZ1KOhqdf5VH2brxkQQOFFYWCSYnZ0I1
	J8NCpMEH2VH2FxCWbvl9ehwb9ifOP4c4dUhTZ5Jk1bdlhfVT4awZ67jMHpp0g2BNmvRi4UQ5/lE
	VwTHDl0Jy+DDXU+rCviLnO8byGsxBDed7o+Ub1omhC5HM21EZFINyodCfoRvJW7+cQ+6kRibVDQ
	fl8naBMjujjuoiJGNFaFZfBbqDE+NiWfZT6EZ7/+66KFlr89qEryRkUxUbDS9vFrRixbu2SkU3K
	+74TR3/DK7vlm8ObboaAgdmKpcbsPs9nKER2KV2B7v4ZLHfFRpEdcSC6I9rGV0/ZyHOsI0e8Omv
	kl8icuzmdf1OPWvZX2Dh7FKIjeHLQ+m/ETdU3qoPwisWlKTez8DFvzZ8SLhgiRbkX6JKLyQ==
X-Received: by 2002:a05:6402:5106:b0:6bc:a422:fab7 with SMTP id
 4fb4d7f45d1cf-6bcc2261149mr4206561a12.44.1796566351450; Sun, 06 Dec 2026
 06:12:31 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com> <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
In-Reply-To: <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:12:20 +0100
X-Gm-Features: Aa3M54qyRNUZABNDLrpk3jsv0g9mmplawpbwNmXD_vNlQeJtobBn31tpqmrL0ZM
Message-ID: <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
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

On Sun, Dec 6, 2026 at 3:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >
> > fs: add initial implementation of xflags masks to fileattr API
> >
> > "initial implementation" is too vague, this patch implements
> > the vfs parts of the fileattr mask api so just say so
> >
> >> Add read-write and read-only masks to the fileattr API to let
> >
> > to the vfs fileattr API, to avoid ambiguity
> >
> >> filesystems advertise their support for specific xflags, like
> >> statx.stx_attributes_mask, and to let userspace specify only which
> >> xflags it wants to change without needing a RMW cycle.
> >>
> >> The masks have the following semantics:
> >> - read-write mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace:   specify which xflags it wants to modify
> >> - read-only mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace:   ignored
> >>
> >> And they should be filled according to the following:
> >> - GET:
> >>   each filesystem that wants to implement this new API fills the masks
> >>   according to its supported read-write and read-only xflags,
> >>   then:
> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk v=
alue;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >>     xflag value in the struct field;
> >> - SET:
> >>   userspace fills the rw_mask with the bits of the xflags it wants to
> >>   change, then:
> >>   * for boolean xflags: it provides the xflag value as a bit in fsx_xf=
lags;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the=
n
> >>     provides the value in the struct field; if the xflag bit is set to=
 0
> >>     instead and the value is 0, this informs the kernel to unset/clear
> >>     that value (if the value field is non-zero it should get rejected
> >>     with -EINVAL).
> >>
> >> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_mask=
s
> >> selectors to struct file_kattr, so we can know when a user of this API
> >> (userspace or filesystem) supports them.
> >>
> >> To eventually make both non-masks and masks programs interact correctl=
y
> >> with both non-masks and masks filesystems, add:
> >> - fileattr_set_{from,to}_masks(): convert between non-masks
> >>   read-modify-write API and masks API;
> >> - fileattr_set_convert(): handles calling the above helpers as needed,
> >>   then calls fileattr_set_preserve() if neither userspace nor filesyst=
em
> >>   has masks.
> >>
> >> Note that this is only the initial internal VFS implementation: it
> >
> > Drop "initial"
> >
> >> doesn't include any changes to UAPI yet, nor does it include
> >> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> >> project ID using masks.
> >
> > odd remark - user cannot set anything with masks yet.
>
> Should I remove this paragraph altogether or change it to something like
> "Since we have no FS_XFLAG_PROJID yet, return changing it as
> unsupported"? (or something else?)
>

I think removing it is fine. I don't see what value it adds.

Thanks,
Amir.
