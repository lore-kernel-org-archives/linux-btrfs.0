Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345530;
	b=abeUk+LpSpuOEV/bPCH2Sm5A4ixPDqVV4682jZswQfQBLi8IKdxfqRe2zsy8seLj0GMu
	 AUUkoJq2oRetllajkKTqa91OxD3lhAyqcRRnSQrzYjzhZKKg6CeRcFfZq6CPGNIVv8wNG
	 nVc6B2PvEOERIjRVsTlQjH6hz1cECnz+IjQsfBSr37TZ/6RpbbHXeqmuGRxErMd+cdGhW
	 D4o2rH2kLmtWa6oFZOIOM6XhX0hTpsJ1k/Yj1EgFVSoF4Q0bN6Gyk3TRRpOdfcPZCTzg7
	 +D9+80ZYlWCZHd6EA2INBolw8UfUPPCxz8rgbkqRRgmIhFAH1ZKQ62cRzjcoGTaXk3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:
	 References:In-Reply-To;
	bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
	b=5trto03yA43D6s8mOZQB5JpXRjp5BOF3FrahiXN0fRZT/+qPgzBhH6wkmQ+cqQfpGl+V
	 QRTpq63+roWj7ynSfYWmxruG6U7Bsb3ho7+u1lqjQrnVsHn3wyQUto8ERGeUTS25X3zA5
	 xAkHR+qfMtghvf/Z/9Fe42JlE9/ZMJuGbaNgEF/Ahe4WGoPqQEOyqiWLEJjpYv012E5yG
	 Xn+mNBDKS59JqifFwgHzSNsTrT3iZdQt4gaB528wmQSjUHnL30bUtDbmagJePxOINMIEZ
	 lquGZUlINv4pYUmmRqaaVEH146oF60KGpdSSm7rfCnImGCkNNGUNHWJYIaqcCCnmJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4aim3WR;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB838606A32C
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 00:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB838606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4aim3WR
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so3068455e9.2
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 16:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345528; x=1796950328; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
        b=u4aim3WROmAOyuIr754992DZ1jST75kWxrWPTFFIRnZh3ilKFSQnOFkglgyrnXnk8f
         L5pu03jJGAp7Kyh1cIdocFvz7ZvjX3G64542FbI77xb920u45FyuVjvqEv2u+6+He6WX
         x8BluRnLH7iL8ElMqZSjqY21Ax2mh8xIbj7sgXjPRDUEVQzz68htgTknBPHw4tgW033B
         d3Shhf/HCraXEMMAIlNX62dCMlaQi2g2QY2AONyy2Q9D248vGZP7pWhduqDstFlNzBSE
         Ea48vscwr0tcnhvLEMmRuRH2axYQowACBaSs/CBqBevBfzhfgxF+ixAa6LMbAuypf1x4
         1ZSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345528; x=1796950328;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
        b=BHxYmNor1YP1kakODciprQDDr5gF0E4UAYAnljZDZ+LQOR/GRwZdO0Hfl8+b3dKP43
         HeRPjnDKUPkMQF+hH9TSJgjTqVwv9E6XTpKQKUwi83YKenMdNvmJL/kEqfo+sr7/3QDH
         R9XwLy9VcBAppb+MGRsadMFVvPBHPswagw5OluwMcEE3PntiRd4Fo3qa6bBenlCZ2HxZ
         DkrQSm0uqPXCpsQEXxvZvI4xA550ibDhH96sWgg8MtgjHq1Z/+AoC+P031dEUIPlp/6G
         EIiemwuW/7T8zw/n3P9LFWSg6mKecOvIIugGbdHCvhCLglBF2tfrlXR0MpK6BXezUrL+
         gavQ==
X-Forwarded-Encrypted: i=1; AL+hErFkcekwvIYqmGScyiBg1zN5McuJ1Syh0Z7vONv3ixe9nzbFXQfSTxn08aPOnDap3artH8t4CZYWuRMgWw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+LIxb8yniUU3PD09JytPKMGitELFqG34S3kG5GaoxkJTNY/04s
	QmAXiHZWBf+BIMYrZeTop6cFQ55COm0NS8spJqXLaKS+Oxxh8ZDsaO0y
X-Gm-Gg: AZFdTZcA+lWJGx8PcQZH1cM+9pZN4Cn2NqwELSt9S4Mwb80VxdrUliq/BftuB4/CezM
	ze8NRb+zjevILJvAgwMePy7XJSHqWRwrhmTzCiHDgJAAMjvZi/PTz3EMqrM6hsLeflmKhU2zbrs
	99sie6IDiHwEOel5qHhWoctb+7mgQKQcAAZ1IL6ZErwMvcihciZVn/P7rKrLAPx6oxt2c3U7lKE
	yvZncdEsehklKFGODdttZZxPtMyqt+5F9bry8y5Us8uT3rbSgZgkY2hRhefymy9m4V3y+56PIAs
	2sqdKUej4GWZMpzHEJKk1lJ8iVN46cf+PhczO0JaSIcWSjK1rtZ27vlZ1M/ay3+cUlVrcah8ftW
	75NU29sdUVaw9qAkYRsJgiT2lDN96SLNyyTGmEhp/bLxmIHJkoj8JpCgopjqBZx7daTE0LLfwhg
	xSwND98TawdawvTE+1DyxByEfXu2fZDOC48L78IGTNTb4s114n6ZdnBJQKJvdPywj+YsoMs8mo3
	gJs95PKKZyqlNScRv+lDaY4eza5hAwVpiB45mUlgvthRMrGJXX64saSYREefHIMRDQN/ROTTOJM
	GxnTb1nwjN1ecO9TSYDbqlv4LA==
X-Received: by 2002:a05:600c:1d15:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bbeb8cf94cmr5843575e9.31.1796345528400;
        Thu, 03 Dec 2026 16:52:08 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm28793635e9.1.2026.12.03.16.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:52:07 -0800 (PST)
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
 boundary=717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 01:52:03 +0100
Message-Id: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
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
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
 <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com>
 <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
 <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>
In-Reply-To: <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>

--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
>> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.com>=
 wrote:
...
>>
>> We are talking past each other.
>>
>> I didn't mean to remove any INFORMATION that you included in your
>> docs, I just proposed a compact format for the same exact
>> information that was in two bloated tables inside one compat
>> table, so I ask again: what information is missing in the table
>> format that I proposed?
>>
>>> >  | ``NOCOMP``       |   -   | RW  |  ....
>>
>> is a non converted old flag entry
>>
>>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>>
>> is a readonly converted flag
>>
>>> >   | ``BTIME``          | MRW | -  | Birth time.
>>
>> a masks only flag
>>
>> What information does it not describe that you want another table or mor=
e
>> columns to describe?
>
> Ah, I'm sorry, yeah I understand now, that makes sense.
> Basically it's "concept" "xflag support" "flag support" and if someone
> wants to see the actual macros they can just grep the concept string and
> find both, right?

Updated: https://koraynilay.neocities.org/vfs-masks/fileattr

What do you think?

Thanks,
koraynilay

>> Thanks,
>> Amir.



--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxIOswAKCRDmj22qf5IG
XBCIAQD5mbQZY3sAxv055Q7JBxvGGg6q+pZAyxbg37Rn1CQ6ewEAqyesgk/WcS8y
g+vBpo3ZWJqVI5WH3CGhroLJScoTqgk=
=bNwK
-----END PGP SIGNATURE-----

--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff--
