Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052308;
	b=QJnVcVfb87nbNYxfR+tq62SMsstIjwLtceTyQRgi+EJFS5zSJR/QeeifJpuCoOfNNS6o
	 CbuDHbQaRV7Lm1ZOHl7Aa2zdrftbuNuO2spgD8eJTa60NddUp7HUWs5YDUiq2vvSIEGsM
	 15hfYJxhoQWIEVWMEnoiN0cLurnitZEdpv7pvWK6hz6GdsaVKPXeBerH2lT51okfkZVON
	 s2RAe/9aVPs3qBCzH3za2OON2NuRG8BDHh8PMSqLrMPg4+VIhJJvqIvXdcc0p0NcDw88m
	 GogDBIyctQzgYWxixptiVrKkR+w3sX+irJPmhA2Giis+qgDNZjG0j+oTPQtGI4tO5sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
	b=NTpunqwBOHAMmpJ5n0kA8Zf2xEL/ZOeNj4ZFPrGwqL7M4zS6xWKZj/ZzlwV1HQ8DRQTi
	 869uTQLGUQeVtru0X7EpmwNfHf1STI+qirmNODJKr4oIqe/67TjH355ytV1HsPHQeScTv
	 CjOhvvioBFlIJWtq4ldchpAkaZRSCfc0kSVuoBBNiu9kKDiPSWBsibzV4lyw0+lVGOr13
	 eVzsCVE06wetWMUZWdrHX7ImtQ390p7uG+Ds4qvl6TMcRMQVtFhFmOY8rhwNOeX5IA+IH
	 Tlgbzk9vf4dWjrrM/X5pYRtW31+aC7i4ou5sO7aruLlfsFDe3QoQkDD/FyfgxEO7ySg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KJ1/MqUh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE72A606A32D
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE72A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ1/MqUh
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so13383527a12.2
        for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 07:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052306; cv=none;
        d=google.com; s=arc-20260327;
        b=m6IjJoC/ezT3bN8IBONqhDL/98RF2UouVPZglX9c0VAyEewHmm5a/OZfcWm4ItlJDI
         gz7bCSIWxZQFpBfca87aSAuHmjv4vTx7QKDJJIFVNE1NJ0Fq6sPq0vndpw/Lt8QeMrWW
         6m+Ii7GVYWUcVtfizved79/sAEgcPLZxvvE61upPogwQ6fxetnngThkO8T6ZPmAvaS84
         6vuLT2Jab8VwcKCqu579JFXLsefCoNzeTzGEWTj8Ibr7ArZMZjsRzzYSZaaBwggW6mvn
         Uyrfqs1vuxpSEPnte8NLtPnbeZMNsVuBb3XqU1V0uSRt/RSmoQFQjqz3FOw7AVdwsTnD
         ZRCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        fh=fFEdi2+L4PrS68BvoqQy3PuVlVV3EXw7MleZVrBYrOw=;
        b=dFkn3bnRPvPPGuuvq5CV3qY+CygHMZu9rg3HqA0osBPvPVITPsUS5DBf7RYq5sPad+
         2KtxuGrGUEcRe83OXLOAQ3sfQH3MhzIphTp8pB/x0bB6/BVW1aQaVLMJUMAiDFMg+yuk
         w0cn3B8WO2cb8MUvrtQUsB24m8nkxwx5LLUTN4WcndKr+9jSvVK7ZkzaljpisUw358OV
         8enSHrMG5L8BXtoUidsOJM/5nKZ6DTRghBjqkNtIG8rg0AC4Odvhwusao3Pc7sX5gvBR
         7HhePokKSMPNGApBCIoqSmlC2sMCLcODKFripRqiTujwSxjE1iPFPQWjxAe9YkWCCGil
         eR5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052306; x=1796657106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=KJ1/MqUhvkaBlzn169apsPP8k+xofonOrMt+oB2QHyjmUbSkGNhpIJNE5EjdmNXsyu
         SxKZ0uTXBG1953YcOq46UY4upAq7R+z/fsXUl/LLavbTh58m+JeTmvrJBx3nUKtYAHVs
         4/ia2XWB1ThjmhgCC+amnmgzwpixssvAt0lnG2prbUuIfBifV+DI0VmvdT8swFEFrUk2
         mW1TvZ7EirYgPQ3bO6XsvM5GtbfcOd+W4Rprh3neXR56jSvfVGfGS/GY3T/LZXxR29+8
         mnXGCPX2zU6nDZZHtwufgu7oGD6QSEKsg9Q5ek0q653IWdfB5RhqBC3E+x9D3h3fRVUS
         zO5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052306; x=1796657106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=ylnzsTfz/H2+Q1tKNwXjqwS5MuADBvTFZXNj1Ba3sYGgmOup6y7L1iRIRvCM6PqHhn
         0cCQ82y/CRk63EyYfGxhUhyi50Ta6v9XCYBygX9EA5jDZ0IOJs+5YbENejrl+ItuC3sz
         0NlAgxTmUrH/TnpjkU4PkAAs99AJGPBV0RSjWhf5RcnFe6EBySc7p+JO1nc+HKfK3tkp
         /nXSw5ixZB83IT3TsD+1/Z9FjwmslCMqYzPx0OPqCr8aGUTvRwzDbmIeuXugfiZEVPzr
         ZWKlkl7GV4LzHz/1a+jX6ovC3nUp151TpMoPdf6j9K84/EhqJHGTFbybq3GAIt8R0ZrK
         Xu3w==
X-Forwarded-Encrypted: i=1; AL+hErHmozzjM64e9hP6qUOpIM6oAg1a2ljLTNthTaMB8TLd8XnxpAhoCYl31bCc0pPD8j+LCGozDgtXo/lxvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9+c6O8IrfrVKA1n5xpCbQvuUaW+wNLOU3WFLxmwfTvliIPwwzD
	GZ6XqL0oMo5gG1jXq06Vm+PGzX3DzguIJoqLIK2Ho6cD26+9IB+bXK3oCLqoc5ZLo6SP6k8nx8p
	xMRWPls5zuJhUu8/0Ezu1XFIAD4MmfwQ=
X-Gm-Gg: AZFdTZf2hRabHdrjxErgK8qVpZ+ni9w9WxwCgmMQr3sNUQ8sFou4lo569xCTky3NMtp
	MOD4vPiDP5WTQlyHzADmpwokleiuTKhiUV4b9ycmJHn3g1Yu5zDnj59DuUbc1SPLzVnXDRGT5HC
	zwI/LXSjCDzHEnoVuSR4+lh13NTCPuDbleVCp0uZRlWPDVk4Eojn1llPmjAokVAX7iiqMfpiswy
	IdIqSa/qSchm0aPjpWAJWRO9VTiucXkd3VCYLBcTu3uu8bSNo5JW70YFNfDwaXWPogQUgKxw1Hv
	0ca73iSxOYcInlWLqQLE3uQHR2JSoqWV7pd5ZmW/bHh4/gofsYfvk6bOEoF85T52jmGZB/gHXhC
	3G2mcfIAVXEsKjGt3EdnSX39sVX+ky8njz5uJaTfHDrt6mMWaCJpAEK/s79AZAmt9+ohaT2fsy0
	6L
X-Received: by 2002:a05:6402:51cd:b0:6bb:db98:d956 with SMTP id
 4fb4d7f45d1cf-6bbdb98db2amr3291586a12.37.1796052305986; Mon, 30 Nov 2026
 07:25:05 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-6-koray.fra@gmail.com>
 <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb> <DN8LTF94TLFK.1NGER7L964334@gmail.com>
In-Reply-To: <DN8LTF94TLFK.1NGER7L964334@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 16:24:54 +0100
X-Gm-Features: Aa3M54pgzv4GzH0FXNAsv9j3r6DHDWg4UG9COmhzHJtvEppiwG9oVaHLAWVsEIA
Message-ID: <CAOQ4uxj4=Wocz0Kv0tYhj3f9FdPqyt5ET0aXTqkebe-eWt9DJQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Andrey Albershteyn <aalbersh@redhat.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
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

On Mon, Nov 30, 2026 at 3:10=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Mon Nov 30, 2026 at 2:33 PM CET, Andrey Albershteyn wrote:
> > On 2026-11-29 03:42:33, koraynilay wrote:
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 530 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  include/uapi/linux/fs.h                |  28 +-
> >>  4 files changed, 568 insertions(+), 10 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..9e3515dc4517
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,530 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way (instead of the older
> >> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query =
and modify inode
> >> +flags (like immutable and append-only).
> >
> > Note, there're man-pages for file_getattr()/file_setattr() merged
> > for a next release [1] and [2]. The `struct file_attr` man page is
> > already merged in 6.20 [3].
>
> Ah yes thanks, I was indeed modifying those files to add the masks.
> (But I'll probably finish those after having the actual code and doc
> finished)
>
> > I think it worth referencing these and maybe focus this doc more on
> > internals?
>
> Yes, I'll update the doc to reference these.
> Should I keep the doc with only stuff that isn't/won't be in the
> manpages or have *some* things duplicated?
>

You don't need to worry about duplication, only need to consider
who this doc you are writing is for and then use common sense to know
if this information is relevant (hint: all possible error codes are not).

It is NOT for userspace programmers, it is for the kernel and filesystem
developers. For fs developers wanting to convert an fs and for developers
wanting to add some new flag/value etc.

Thanks,
Amir.
