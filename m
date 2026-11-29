Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990957;
	b=blpcr0C2eMmYkLxOh4/zW+Sa20QcNQ10bSNsDO+J0LhbavdOjOGvw+0Rb55oif2QSxil
	 1yjq0pldk2/aTbV7Bvn/2KU0plZn1nAVsUW9e+vQtA6d9JevuX4J6u20VM7fg2ai/b1F7
	 1cDtFOqVb8qFvOSwGT01O8zEkF0Q1J7FzPtlG1cqq1DwFIr8+S0JPN7/yeiYzUZCnxH3R
	 Rc4jAs7agnHPceq0zzcVo9qzV8Jt9uhxL9NVPcWCPtHpWC8cnYmK6IiQmQgAv6yvgU2nh
	 3bN5UQaevXn1liRWrXczNcQITtaENUBbcmieRU1t7/qgYS3hZLTHIlE13zqAFHfqNZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
	b=h78gPc3A8gJoTXnljUdjW1tDQ/qH0J3MBxZ8ogZDimcTRTQa4LpOOnWaIWQObaMfu0PR
	 CHl4I1LRNeBai89MTWhnZDpglgFN6XR3e9yj5PLOFHifuSPlIsrg5Z+rU3huwle9n6CnB
	 dvgHbqkXwRz7FPKrlzlQVPxrBpsfrEjNFyYnH2TTCQhSH8Dvj0UxVK5AgsCLCaGQ/9LIy
	 JUWqVpTpbYWkpUCkpSw58a1/YsHU7QTtikXt0KFyQZPppbFYpRttst0uvg+lNR6RM+f/M
	 lZY+1xiI80i8eKQdUVJ9M++qKlTZSsiGg2z5qSWVUnmqBJ8hEtbXX3MQL8IuQWUUuqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0057F606A32C
	for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 22:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0057F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8230164f8f.0
        for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 14:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990955; x=1796595755; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=s0HoyBHaorChJt8CZI3dS/c5vN26l0neITWJhWonFIKutLYeMpxvHGhW3Oe9ltfOo1
         Iw7a6N46Fv0iZrQk6Q/mP2CXY7TlKyWlH8QV4aDjSAEBqUJtXZwJX0UFB6PCHbG6yLbf
         qEtTCMG7n2whGWvvvTQWkrv/z75Ry2VT3y86BDGQG01fGayJ8F8JX3Li2vOm5JPzR0km
         nfscz5t+yNpiej3OSxyFuAEvHXDtj9Bh+Yb2bi5+2XI/4nJK7JkAjDme9vkFxAClkDzk
         XEo4L2KsipDMXkyVYNfhU0PfJ162LnrDCXCUSz+pvD1Aigg/SSDV/0uQmAeFqm6YO2yi
         jY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990955; x=1796595755;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=v5iKY8Gv2AMo6C7kxhak5fi+HC4FmBr7a+VYZ1MNy/nd7G0d/x99IpbrlNLU6pBxU7
         L+H+ypm3p3H7HUlNQK3Tf4Y0xPND/VREsl/1rX/RiYZCUTRtCzj4Pw7th3yjm4SOYbtO
         W2g3ElZFYMOLqiH0C5CaoKRG6R9PmO3YAcXb/dooHppx7H4wrcKAXxYs0mXC3UJe9rKT
         g4RwrjhdILqZ/WMnZdPPH11LXFQS4rgZkhaAPMO8rfTMirksz2bv3XQUFaM0bBUFOHJM
         j/UzYjJ7A21Z0VRmXyuskBd5JbulE7r+BRF7+OmMyg4KBUaqZImFf3nd+4FvGnZ6nUq4
         12UQ==
X-Forwarded-Encrypted: i=1; AL+hErHsaGa7/x+3eLhi8azO9feEsfvT/NzZqMGZkru2jTPmTeaCZ1ObGOtXWvHQpLHTnclbjJGo/UZHZm2P1Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9r/UY0oshHGHgmyGlN7p5NZCnNZCdAKpGpmrxk8ZSvuvJRkiUZ
	Bzfn6OKp89Yu48y5YOy7jO72huMualsaSPzlLGlT9upEu4MvU25Q8DXo
X-Gm-Gg: AZFdTZdHuyscqHalH9WAEzcYs+b36W8Gq21zMJfm0D2liYW/yvxGg83HWGioqHsV4Hd
	ftynv7jEd5pvVEJBptESJJGzDGRponK1lZ/q/14xxui3KbAaPu5CQMtiPJ/Mu3w97d7ZMQJUcGH
	m1W6f5pzuT4FK87woONGwVsrmyykLYIjuxcey6i36FPfcPaeoY7ZQeX64zFMaOxy9ks2/JZoVPH
	mZQrPKojbGaikeOBuWaY9douSD4/vG4Hb0YFPVd9kdqwVJ1e623xAC+t32kciIGG4ohFoN4pmFz
	npiiU2deUk1eDO4DitX1pCUAXAdkJ60OXZWUFxw/bu/L8rhQI0PZOH34pRdQUO7gCRxUsqCNRoM
	1KNn79vaoUnZP2+z5fm0lcjDr5CoADPuUQ6x+pUAG/vORQhr95nUvU0yrZ38rghJ38Mi+jFpm2c
	NxYknFcD2UfbS/ZaE/a+DolC+gtag1DdX2XVzyADS5G3W/jpxlHlPEJRs9N8uX4Ls94tFYrYCd2
	Nvn3EdpdxHxGxVWU4DO6NG/G4YEAlOfUEq1prIhjyXeghVrxIkcKhcIckFde6wqvE39MZP8MTV8
	AUVRK0bTQVJpZxn6BtYqHbS0RQCsGjkk1JSdfBBxTXawdoo=
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr66472767f8f.6.1795990955122;
        Sun, 29 Nov 2026 14:22:35 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm59213157f8f.30.2026.11.29.14.22.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:22:34 -0800 (PST)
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
 boundary=3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 23:22:30 +0100
Message-Id: <DN81NODDHO4S.UOA1QW8CH6AQ@gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Amir Goldstein"
 <amir73il@gmail.com>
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
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
In-Reply-To: <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8


> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 9a8de4190133..a5cbec020f16 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -64,7 +64,8 @@ struct file_kattr {
>  	/* selectors: */
>  	bool	flags_valid:1;
>  	bool	fsx_valid:1;
> -	bool	has_masks:1;
> +	bool	has_masks:1;	/* struct has valid masks (get, only out) */
My bad, this comment should be only /* struct has valid masks */, since
it should be true when the struct has masks, not only on get.
> +	bool	use_masks:1;	/* equivalent to AT_FILEATTR_MASKS but for in-kernel =
calls (set, only in) */
>  };
> =20
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa);



--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawylpgAKCRDmj22qf5IG
XJ7BAQDo/S+5K5L/ZtrxHQzfeFPlYRREfbbpOAYiHHjqKRmPtAEA+BHoa2iu4SYD
GQj9TCbhCh8CeNW24x8sbsE+At/d6QI=
=byti
-----END PGP SIGNATURE-----

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f--
