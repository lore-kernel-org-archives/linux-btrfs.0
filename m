Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920461;
	b=gMVGeqN2NfOZHa5u7+N94OY9v7tJ9pV9661uXx3FOIi+0rgCoBPDcOOvyZ9ik9l3v+4s
	 YH4lzf8Ej2yKk6KQhPcf98BinyUw4LShnRaLoy8U0TMEvpi8Z51WP3iI+YehIo2F3qbXV
	 8iE+Uvu0gMEFWqXaNsrwGSiUw5+JFiSD05b0r+8BocsIGe7IAEXrDy9/1WSCofRkDdm/m
	 a1R8GhMX2TZi3WRL9Yw69A91RIX9Pl2CZQEt0Fh3G60LfmiXk1nYB2WpotwogbUz6uFuw
	 zxZIiTsXOCKbweTKv3NFAQSj2S2jM0x2gauEj5QS663DCzEVAfXB1PBPCeLPPs0ZCFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
	b=bYhQt2dbjk13y23Fc/j/dnZ7kNp0enFfte+El4I5Ti1hkDE8HBE4RXP7fVrCjvGzTL4N
	 vju+PIKqZxyo4VYZKWhJBhyyLvHi8J94MAhG4u4QjXT1w+d7YQx0ljdCFK0Zqopnt0PxY
	 g7onnlwSia3NRyzxEQJXXvrssYACv05m+PpcwdlXGi2bjGzzuoJ7casCF7Q94k6wCtcqg
	 B93ZCbpRFx98A60q/axufv0LQ+nvUug0PYMxRBHZThpaZps7A+2OYZGNKTTk+BGUBHYHr
	 yZyvHKRs3XrKw86hOFj2ZWEHUw8YeugTezHv3WjVZj1KmjeK/WprtcJPWkGMQN75Lxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="td3/sl7A";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096B9606A31C
	for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 02:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096B9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=td3/sl7A
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so8445231f8f.1
        for <linux-btrfs@vger.kernel.org>; Sat, 28 Nov 2026 18:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920459; x=1796525259; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=td3/sl7A+WXuvoEEo3h2Z9rc6FUdbuWy0Ivlw2vEzRaO7nupoRNHidLn23X0Jx/IyX
         dAyrka2FGwvYNYJQLyzdeL9/vUr6f98tPF8fsCcwR7iuJoFfJHldLROzB94/CDglD1Wa
         MSx6XCK2UHna/xJVwHUG/YbJY9qKXJXiIX+qBzc+gPkrSBxvt/cjPpijFYK1sFXB7KqP
         5GKNjtsIi2XpeqXNWZyukNIscIVYzxQHgDZ8k/Gag/BFS4bk9HX3glHC0fu+MC9JZ171
         jm9crWQfiRn+ults2Jo8ZWSUhdaQ/91LFzm9iEIEZnhmaPz9eRUmzoX3OgiIxDQao6Tj
         Bocw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920459; x=1796525259;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=QjF+I31gQZJL2rJIRZe6P3N2IjbW8kSPOMUpT/pIdNZAZU6CgKres82ALWYfCbFYar
         KDTz7AF8GACQCfCiezd5qdU/jiiQ9l0/FEO3+DlFPDc5rvs6PQKEr7NE9LBTnUgAcYYT
         YBuG0rOyTAR6VvJiGxwunPEJlEdFCP3sum0OzcXP4GtJe53q6s1+eI9WFPMntC4VfgNI
         aNYVe0xSVQ13nwidGz2rNqvBjq5jU5DcJn4je07vJnV3pMsyAl6EoRaht34CSHnQuqpT
         8ZdB0QtlMWgN1w9g6W4/afM5PVzjUuDJwj+UQptRxdA97UU+2yrNL/u1gcxwHQ0sAVPi
         V/hA==
X-Forwarded-Encrypted: i=1; AL+hErH6qxOYv/b2XcPmlVDNfPOPMk481AX6+8uBKuJ4PZdDLGI7qRifHTJCWMTJCVWqWi4BtBEuvnK37EtrrA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8rC1DG4sx4CJGqbvHzt8Sa01RA6rdA2v2ZjydkLP7h7KdHTFMK
	y5RFMBAu3stwj81WStnPt6gMx10TnPx+8jopXD3wcggCFteVPNjneyYU
X-Gm-Gg: AZFdTZehXHPnUQmeB0rRWGgm8NDOyaLbxXBwB0GSseRUX64z2XlXAuhITKGqi2KsBTO
	8cbQvWNjlv7Q6u8fji754An7sIOszs7J8Qnq5YB1smXx+v5WUt8z33WrnC9Mg1gBkRBBlu8q1on
	XIM9LAvm9IR53i+np9CePczoyxpvx+Hd3iJLrAyIPOBJEQgx8SClzERjip6dGpOLJ2D6DkjxhkV
	/80YgJqbO746musqSpY6vQmxL79tiwzhfrjsfWS0FP2Yfs2d9+idVgaZGpGe8uoizW6I4QILCp9
	LrwY/RL9EWEgnIsAygTDWA+aLpNppT+0V9E0wp7LLVZ93iPdy3PJPGBBaDHO4ewRuBzsAp5f2c5
	xR+IKmqKUPEqaMXXU3yJDLUKKGKfXFgNcsJnyCJKrQSB9NxxBxXc8aO/gsf/Otv9aTKTjdVZodC
	KkvyCQLyCKLygQJMKSa5HrOLkydkBdmDvKf7r3Ke+4vyEui6ufRYh3r3xHgtp2x9qIPZhXHp6tZ
	WflkiNO50BDyzYIv/giB3QeuUBundQB8gXDklLQMnJJkloBCKscV+I5n73mhTjvDd3uoRiAuEP5
	pA2j8kc1tZ89LnQtHBUdebEGI4R1hrS0RPTsFFV/hQ7wZx9X6RKOlE2sT/j+puc19dYwPlxX5PS
	n/zE=
X-Received: by 2002:a05:6000:188b:b0:4af:e519:cce8 with SMTP id ffacd0b85a97d-4afe519cf4fmr48254184f8f.34.1795920459360;
        Sat, 28 Nov 2026 18:47:39 -0800 (PST)
Received: from localhost (93-38-122-106.ip70.fastwebnet.it. [93.38.122.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm64385658f8f.14.2026.11.28.18.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 18:47:38 -0800 (PST)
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
 boundary=2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 03:47:30 +0100
Message-Id: <DN7CO169EDVY.1EYSF07L5VNGK@gmail.com>
Subject: Re: [PATCH v3 0/5] Add f*_xflags_{rw,ro}_mask flags to the fileattr
 API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Namjae Jeon"
 <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Eric Biggers" <ebiggers@kernel.org>, "Theodore Y
 . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton"
 <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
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
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

...
> [4]: https://koraynilay.neocities.org/linuxdocs/fileattr

And of course I had to forget something.

https://koraynilay.neocities.org/vfs-masks/fileattr
				 ^^^^^^^^^ correct link for [4].

> [5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
...

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawuSQgAKCRDmj22qf5IG
XGkRAPsEQIKTw9jQMSOJEVyq+lWPDBymiyIaGRxCy4XCrSCNhAEA6qucYhcj65pp
AV+gigiVTqiLvrc72bQitX3xl08o9AQ=
=/3QR
-----END PGP SIGNATURE-----

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44--
