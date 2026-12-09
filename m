Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833440;
	b=hLBiok9R1Dmb8iacNx+BW8+azNClpxD3GONpX876TswUr13VZzVy3XqoW5IWp0rVn8J1
	 nGOzQkxQ6oh18pMc22+QpmqhgmOzJWW++agw1aXXLAxCTZB26EPt8QDKfQDKIBO8x6Kxy
	 7mk4Ml/FTxeBmbTuQ9D1ggsJX0Ud9/8j1ZrJWCbvUJZAGpZV9AsxJn3++yMRYhexSNrp1
	 +z8KLtDfnVSvucPYRp1e5UsXk8EwXgbjwd4GU1W05iXT4NsKe1NgawdlWjYUtUM2az/Mj
	 nl5F4bVGqYxGpxcrYL8l1Q0FkuKDKXDYIL8Ttr/fA3XEZRVk8TiKNlccMfRMZQUzDyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
	b=guEmx5WEtUDJVDHXd8dsm3uiDq83xjwiHD2czFK4JUNQCv3qLDlHBhUxFSn9tC5IPM2k
	 1fl4Uu19ZMALOBcHot7SReXBVQ3ty5pPU0nyTXJ2M7ZRiY6+Ldrez2Z8qrgzEaEN8rO46
	 ZpVdGra+/T68XUBNB9Gd8bUGNSMpqtqsBak7kHY3dtFu3RroyqC2xeA0NCjY5ZQQsxC1O
	 TUIFHAN5G3GM73YLUxBUSVVZOz6hW47CwqzT7KmL7yyO9XR559f/Mrk72g1+hvegnmACj
	 6jfo2or2DB2L7mglyYflLXDCxg/Hu3eFt5suEjiuI+i1+kJ+hsRuuCpSxhSJrYV1y1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwxaKbcg;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C647D606A695
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 16:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C647D606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwxaKbcg
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb549so974980f8f.1
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 08:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833438; x=1797438238; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
        b=xwxaKbcgNsdoV0ttnCYPuE+P4Y0lDLzVVUmwzEu5xuej0dG2HXPyt+ut8AFBHvB6gX
         1Dp27AVUQUkKjevE+hMpftOjZR9Z5L0K7kGsQYYIkq7x7aTha4cBfd2kN5zavFBB4Qg3
         0s5LsiNSSPRomppjv0RNU8k8qz433LZCSpr/SBNVlSnbZ0LU8rVtjKLH/j/UaVdqbS56
         WDePJwsuaArLrRXj/kl0Z24mwF+dnujDStrtsVlaSaYOFznZeTJbEi6YYztovJrhPEP2
         bR7noIDbSC3+8KOdhIbsOdUNZQ1cj1RS2SfhHzx9uIK6UQ1lhw3YAHV2IC2iI/u+lXDO
         8PYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833438; x=1797438238;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
        b=lT10oDjUfU+HmH+uFgPSrSsQLG8b4CwI4Ng5a14x6I4qOXPesCftBQowoArR0gTYbc
         DT8axBUoXQc49KaHTlceGmCI/BSetVXE8tAgy9CekrXnLtsucC6MHlaMXC0TVB2Uvc6d
         afEDQKT4tbGtWhrPM8p+04ZxTOvqmf+AkrJoo4yJjH3DNJGAw7xcnzxoXqiILXqF+RvL
         acj1UcCYHuRcnWqlD4KNhvKJeH6dV0JPyzjelZG6sC2jYuXMvCm3vgvDId/0VlxZKfo/
         SkUyNx4Flm5N3m45zx27p/nm8l97ZrLGs3cuAxB/1qLSH0s5Hl+/VmVENnWTkG7z2AMo
         weQw==
X-Forwarded-Encrypted: i=1; AL+hErERJV6XzqvmjpJfCV1ndW2bwsRhaXSG2wrQ7M9qqIpZBbIgBvA8WxtMRrar8un8hJTacGAfLjYJgrF0wA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPjkABcnMqTfXsz5cZnIfAK9RhVCG/pUdWykdVcjbvR+yH3pFP
	D65gbujsiwPTCUv00l264UYSYklMlH0cU0OoyNg15+Pv1JoopGPx/FQI
X-Gm-Gg: AZFdTZflQEvzmblWHcWztXElEhxuK93DncpdIAju1MSrFsWtWeWzUIGYUEKr5oWImyh
	JmMwUzabmk9jlBemJkZ6VZZl7TnDGIQe6CXbYB1ohuhXASyxP0BZ3/3muymoRkm8vVX1xlRW+gO
	Fo4qtWivXcWmhGerJmsiWl03dBzi6WxOjcoRIm7CKMpXLjZdjN6XcN3q8rSItr8zLApRBjRu1qF
	aH4rfSC38MSBDMu272X+/DSxIRkKnQ0q1YtqbNIrZH12QT7u6awy8Y1xFyLJexnIhD7SeDQmvgp
	lV5yMCFubPaiaDu/m3k8Bj4sgEC5jWuWBoOVEzBbIV9y9yRhCfTGZbX5fdki5OVwqky2uCQ0c9x
	eBq/CPuLjP9W39tok65rBTdH8Wtlj6/oLIXlHORSEh1azndYvVdYGp1DT53jBrRkouBk2/hudEG
	ACr2CE92i9SKGTtl7nAI4/qs8RI23NJwPq42r/77/X9c+XRBnDueJXY68+joQjjpt/9qDZ/JMbO
	VAhx3fA34IIvc0Vxdj7/ojb30s0In/J/8flfbQ4WTViBykzUte243677bUzZRUT+ZGRcgP78Pjb
	MCS/I1tEApgPl7ymOL4F2SIhFEnwzzZE8Z243ZV5foWQ0wUx
X-Received: by 2002:a05:6000:2c13:b0:4c1:4d45:f5e6 with SMTP id ffacd0b85a97d-4e04adeb5a1mr5922464f8f.12.1796833438001;
        Wed, 09 Dec 2026 08:23:58 -0800 (PST)
Received: from localhost ([130.192.98.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm7056162f8f.47.2026.12.09.08.23.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:23:57 -0800 (PST)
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
 boundary=a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Wed, 09 Dec 2026 17:23:52 +0100
Message-Id: <DNGCAJF95Z8V.20AQS0J7XWI04@gmail.com>
To: "Chuck Lever" <cel@kernel.org>, "koraynilay" <koray.fra@gmail.com>,
 "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>,
 "Paulo Alcantara" <pc@manguebit.org>, "Jonathan Corbet" <corbet@lwn.net>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner"
 <brauner@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Theodore Tso" <tytso@mit.edu>,
 "Jaegeuk Kim" <jaegeuk@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Jeff
 Layton" <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>, <linux-cifs@vger.kernel.org>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the
 fileattr API
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261209143951.211723-1-koray.fra@gmail.com>
 <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Wed Dec 9, 2026 at 5:11 PM CET, Chuck Lever wrote:
>
>
> On Wed, Dec 9, 2026, at 9:39 AM, koraynilay wrote:
>
>> (NOTE: the v8 and v7 changes are just copy-pasted from the individual
>> patches, so please read them there)
[...]
>> - put FS_XFLAG_COMPR in FS_XFLAG_RDONLY_MASK only (keep FS_XFLAG_ENCRYPT
>>   in both FS_XFLAG_COMMON and FS_XFLAG_RDONLY_MASK);
>> - update ntfs_fileattr_set() to apply only bits selected in
>>   fsx_xflags_rw_mask;
>
> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
>> 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>
>
>> Documentation/filesystems/fileattr.rst | 496 +++++++++++++++++++++++++
>> Documentation/filesystems/index.rst    |   1 +
>> Documentation/filesystems/vfs.rst      |  20 +-
>> fs/ecryptfs/inode.c                    |  13 +-
>> fs/file_attr.c                         | 392 ++++++++++++++++---
>> fs/ntfs/file.c                         |  98 ++---
>> fs/overlayfs/copy_up.c                 |   2 +-
>> fs/overlayfs/inode.c                   |   7 +-
>> fs/smb/client/cifsfs.c                 |   4 +-
>> include/linux/fileattr.h               | 136 ++++++-
>> include/uapi/linux/fcntl.h             |   6 +
>> include/uapi/linux/fs.h                |  38 +-
>> 12 files changed, 1090 insertions(+), 123 deletions(-)
>> create mode 100644 Documentation/filesystems/fileattr.rst
>
> It's not clear to me why linux-nfs@ is Cc'd on this series. I
> encourage you to trim your To: and Cc: list to include only
> those who truly need to review the proposed changes.
>
> Please be courteous.

Yes, I'm sorry.

(I kept nfs because I had it in the first version, but I'll remove it and
trim the cc/to list.)

Thanks,
koraynilay

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRJ2XvJtXGwULYEerQ0bnTtJTDoOAUCaxmAmAAKCRA0bnTtJTDo
ODDZAP0X1/n3LPhU5i1r8F+74bdO+yONlTFnULzzcH0aNAEe2QEAz4+aAa6C0x48
gApHXuTfusafbbzyi2ytXq0vWmYYMAI=
=TPi/
-----END PGP SIGNATURE-----

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d--
