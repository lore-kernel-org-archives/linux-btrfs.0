Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313576;
	b=U3jSRIAh/KerC1GHzRcABj3hUJ1v0TVpCi8/P1WWRwRCPPk6O0JTnw6/AEr6Q94C2rbw
	 RMA9a/ErQQIRx951EHiwGmL+QxClCPkpFRwhfH5GsuBhmbRgZJ2NdNYgsYtpvt79mP20r
	 WyF6YepM5Ro5cBb12LMsmJSbpXpsMP1pzc/rtgEDb9d24QKCBbzPa7psFU6ytN1OEqs5m
	 ycVtTcvfSxNUrbojxsMKyWdfJTQtNlaa9ZkBPHfbq0yijz/bZtpMD9Ij+CLu93o8b6tuU
	 SDNXINDokyw0DgRrYRXRqdgMyimCLty3vufzCoYuCxLSoTV4R6S/siN7c73mFEZOZ3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
	b=FtcbyKBI6d1z4SL2la62EH31OPQFk7dQdtmnQqGUg7XfqRPd5kpcR6D5PlsuKX9UEghg
	 OxHeeU6ud4jkRlIul+Phd8LdSpvF+rd5YRaoyyZeCvfmXKQiDjZGXfFx+bDT3bKpLZ4pG
	 I/jUysvoGjqL8G2M/db+LE3d0x2IZy7rBCjX0SAXSkK0j8LqfETGJ5R0GUzH+I5Ze3ibN
	 RTAiVaB8FtHT7rMAx/RKXC7UnNTGRqHSz90m7Ggm0cQY8yDAgryHSjDltzPwXFH8f1/l8
	 XxCegc8yK/Kjjf3gO/Zueu3oXG5MtuwvgOz/sYE+a0ytnZdbuSUJChJkWMsVu3lLwDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47381606A33A
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 15:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47381606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50e26763a4so2435166b.1
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 07:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796313575; cv=none;
        d=google.com; s=arc-20260327;
        b=eA8HomeTyWo3GgviaoMXjD4+yHohkK+ioyla6yPUfPeaYHnMELZDOtAUZ1662oRF3x
         1ACuGJDWUjTcOfWXmU8shpUJvmSufN/9EFJwmkxlJYP4MaX4vBe8teqfAgFO7ci2hbqJ
         v6fi3L9qgODxXgogppdUyU2ZkRytAtb3Kx/4f0/oYYLU1AyBw1pq4yVccgJaJL9BMsBq
         OsXnq/O+qVJ0C+4AidOgXQHp7fTjzOWJaLfmHS9CqtvEIy86NpRYs0zVZzFEIjQ6mt3d
         nHk4YQgB9a/mzZn3mUdH2xjk+wop1vsDYT8jDWnBDADo0QzHYoD27/N0BUEmNu1IukTq
         0a2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        fh=C/QQkRI0S3Hds6JpTaIWqt3t1FNgnBB+CKghjWR8mJc=;
        b=luv4j0PeLENldtfd/qh+KYXHQ5fZmbEImdhRYJuQmSEdBPU2Bc68GdQnSVn7R16f3O
         AXPM1POk877zZrldg6Nh+RUXrAygrcbypB09LOF/Qt7Jm3ySbDYpJKFAf1fUXiNdh0oH
         Txtgb9xkPbGQ7J83MXXDYVNL5Rx6DWqEDQH34EHoSV3qjkDbbCWnCFfb8+/TcOLQsj69
         uRo2DJfnJ0U5rZRLBETk9geaik9Ag82L6icuwIPXXzVj4g6912PA9I4u5cfCZ5Qfp7rh
         1iwaUsngJy9r3+UxiDIl72X5Tgt+YNL8e+9TPVK0BSwOHYPUQSv5/ouUbwJAXwZHdElF
         Yyaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313575; x=1796918375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=M+Nfe4pEQ7Xb51XPsjCUcMZnmQLHwr1FrAopl7VlLr8035K3ISf18f1t2RdylVIb6Y
         JaFGMXEkz58LfiFjkXqA3Lb0t/wfj0IhHEFx7xfi2cvyOnwBdOmDQUsdpaMHEx2lu06m
         uHaR3OIvYo5Wdqb3K1FVUi4vGINuXHZGx63Z5ZSxhFpe7tvxPdE4whSXovUBrNyQ4IzA
         9c48DiQ1ltc6WicLiR1MdzUk5o1yzHshvqdyezDNWnrmZ/yQWhnHVx/vmenu86+9ntPN
         i4OLjIDtjm/tMPnYugyIYPRwSBGncJsk12DTr6DTN2A/BYFgYOCG//WNgbLWI9U2Bhz6
         sxIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313575; x=1796918375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=RSCDS8X6LQiRA33BYTk/Oq4ObQLBPQgIE6fjtvWLA0blqnatwJOVL6+FibmKwbvdB0
         u+JUZ+RWt5+ztyc5jroO2oulJ3ifkGJnUg1tESOfMVsDI+1vr7+2aJS03u8Vtqp6DsHB
         plu3qG9QikxSOf41NhuJxhUyOoOvVwali5An0tdS0N95r1/8zZPKr9thoBLbXUHTR9Hl
         ju8dsnyMzKXmqTbWVitpksskTJFsuvvfqs77RIS47zF15s6EzohQZs14xdw+wl8Vy6+8
         /da2zzAZvX7vCwZZuxJRvPC5gzEowppVdKY+fUzt0OhpRJ+yr/8TJzcfbvpi/5sa2lkI
         Xwzg==
X-Forwarded-Encrypted: i=1; AL+hErEhbmr29uAXyFZNqZIpoPki4AVpdB1qdp0Splk7bqqBoVnkjDHAULcFYwyUJk9P3Z/aX/FRFgHIDcLXJw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9dIZG+3KZboKgzCy1N0bNh79fsDPPIUaijq+AwDKCdzEPNo77s
	oXGAo2B23vvxU4DmMX0qHL6Y+A83f4YDboSYeCzR875XKWIVftoPscfoqYNakRLXQ5Dzw/Q7yMF
	usQ3MCh2bSte+ULPwF8cpURF7WMJ0y24=
X-Gm-Gg: AZFdTZdJapEGTc89TtLPO2Va/bJZre70CKrRBgsPOv0iBhj+bM4art38wwf2GkuPuzo
	2nnS3AVQ7zXymQtb6mfso/6Cf/cD4OzT5viic33qCz1UcXQ3SWbMBvqhM8yPb1z7XkzSCtFrIJc
	QEX+luZVBvTB8bsU8d8rzKOXUfEaiJ5eX/mlXJ+KwIn0zlfTjzkHqAfflAq/nWPycp/lE1BH5lF
	GGBKTh+gWKMlf17SmDiElzgJhEf48UnxgwTkXKYCEcNu3bn1u2E5P4R4FQBleCzwmbcndn/dlOb
	KxJIP0HPTemXIQCVbFgPJSzgpTNDCUjuE08CmdRFcfsd0vyvPuZ8jVViNkcEykA2WQA54FRp8Yz
	4TnY8dLwW6czTEBw4GkEfrfsrSz95qtNGerT4o+5T6l+ZR9XlpquLLlJb5g35Jh/IZ2hOdg==
X-Received: by 2002:a17:906:a099:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c513a99a637mr2816276966b.9.1796313574544; Thu, 03 Dec 2026
 07:59:34 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-5-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 16:59:23 +0100
X-Gm-Features: Aa3M54rFhYPTNl5dUXcJuvF5kiXBk057U0n_xXrge0mxmYPmA0lwYxkoji4PlDM
Message-ID: <CAOQ4uxghYbaZpS8_BA-8SvkNVY=wYsxTPDP3LsYCvieH_w5nBg@mail.gmail.com>
Subject: Re: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading fs/ntfs to the masks
> API ([1] and newer versions).
>
> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> following the FS_XFLAG_CASEFOLD example.
>
> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> FSX_COMMON, following the FS_XFLAG_VERITY example.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           |  8 ++++++++
>  include/linux/fileattr.h | 18 +++++++++++++-----
>  include/uapi/linux/fs.h  |  2 ++
>  3 files changed, 23 insertions(+), 5 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 3b3e84226f71..5e8979e2bb44 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 4db19556981a..898511c04f3f 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -8,21 +8,29 @@
>  #define FILE_ATTR_SIZE_VER1 40
>  #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
>
> -/* Flags shared betwen flags/xflags */
> +/*
> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
> + * flavor. They must NOT include flags that are read-write via one API f=
lavor
> + * and read-only in another (e.g. CASEFOLD, COMPR).
> + */

This comment ...

>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
> -/* Read-only inode flags */
> +/*
> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
> + */

... and this one are very nice explanatory comments

THIS patch does not change their meaning it only follows it
for adding the respective flags.

Would you consider adding those comments in patch 2 which
changes the macro names and adds an explanatory comment to
FS_XFLAGS_MASK?

In either case, feel free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
