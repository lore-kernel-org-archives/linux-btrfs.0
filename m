Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594635;
	b=5SpGmMESdAypaT0p626ieflNmAVr419gHlFDOIpYzIkaCc+p4RamgbfeFsUulNwuKo8A
	 XtQe3iGnIbewS5y61XZmFVA+xRJ55XA6cDox2zC+heEq6gESZyKsgKv+B//z9+OE5wCJ6
	 MfCn3xth2TQMlboTgQR2XAbVjqqZYwOk9Wuq+7yP4LkvmXp3vP0abgjlxQ6cocJQsRQTJ
	 qh8w31i07+Ivr7lIIrCljoAmkAcPg923Ode6Zvjaiez0qbobdmugHUyhj5/Db0j/S9efR
	 BDQMNdy4GoG4Zv4PJEaKi7jL7Rf16ZGEjdbkyEuOmsNPmmjJDL/UGWRZFtToo5EBR2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594635;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=gGeEzBc+i0PLGJ3McoWqYbMdMZXorwAkSKW69Jk6xTU=;
	b=QkmkDn2vxU5yruhvHsVp5cKXmbAsldOJ+nvz5cjFWYoqWoeCKnrPzowBtfcCZxrOG1h7
	 PoajzR6vzPLvwwGx6QYmt3O2mUgvfPls+o+4Agd3xRVI3vWv6ljL3BAPvZ9MViOdTcrcB
	 LL+RrU8dgzv9e1DSskha7kqVmHJmOdts+7Bjm79AXoGLc6UP2ejDvWEoW+7EDW2YXRgkU
	 aY5BGHlmpi6oRsSLHIiQQ0ezTk5251gToGwEN9Pfu17gqqx/Ul7r0vSTMPbk54d/4MJH8
	 /dbmOBwQtBDXeE+x66ezv+d1FHizv5UxvuLu8AHqE/1CIteLI5Z6CRBcHd1NoD1j4dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=eFGVumM5;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38FE606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 22:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F38FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=eFGVumM5
DKIM2-Signature:  i=1; m=1; t=1796594632;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:jbtTjjmyUznMnw+AlUdzv9CVgMDT
   WnPkJZdG9P1tYT0IeTY8jpvWhgNVAadJU1lPmn+2TLTAvqGnJX7jB3mqzMGgxnqYsHwjs/sal1n
   bR2GR4Nez8HI6TzTeqmgqvmpHHyR3C4dABT7YTz6wc4jizUPHrfbB175H8k1IWY7ZA60j45UlmI
   MkZRlE5MSxdATTYEwf+jh+g7AVFe60eNaBmaiKqqmAqustdPcMoSoV55RI5Tr3Im6qp8LwnzB25
   tcFuAlYAcnUJfApNYSFDmdA+N+E7qQ/1R1Ehu4zbRBhifAEK5DLh3sXO+LU9dbF3Po90SkYilA+
   kZHCKnchPYuPKA==;
Message-Instance:  m=1;
 h=sha256:
   MGQdJHTxq3Cac0/594dL4JtVnJSOeey8TpQCxGUVy2c=:
   JzPgvFDmc9KpfcJOUxEfl5wCb/Myty8jd+vc7rSEkt4=,
  sha512:
   efB3XYsfsGE+GK1VdxZgz4x91OtfsKxXOldbrdJS1jPbyPWWHQerq+n7gm9sHU7ea5q/U0gvy663fja47jhkaA==:
   NxEwarWwLzzCBYlHOGhghd4C7Jz01IdrMsJYnxQ2qjFv40Wb8mkdVwV5hiqv+JO2Nt8X8Z6bfd/rTsYQkQx7og==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796594632; x=1797199432; i=quwenruo.btrfs@gmx.com;
	bh=gGeEzBc+i0PLGJ3McoWqYbMdMZXorwAkSKW69Jk6xTU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=eFGVumM5I+GRAvy51LbOsKUkynMWzVRT+mAgr4gbITwxEYStE29f76P8wplrpVHX
	 PE4Sqy/hX35BWwk4kJiY137Bv2nA2Davt2bJZWz09Vxp2NYz45CvgV6Hvle+LMLlk
	 /soPUmU5edCKhRJrBkhhI+o1Qd+FzSsvjAr98fq8U4q4xa1gtpKZDgcSAI4m4L8Vf
	 0qRm2hINBoM8FZMF/az+SmnxXfRi+e0tMwLBQYvU4c4jPCaHdz1CYr7Yo984UIqYh
	 JrBzYWul23Rb3eEzlEJt2BSn2RFgdwCaxESgwmr8BTYd/5Z/gQf7ZzO+RJj+tCiNE
	 eVpAm6Xle7z31EyECg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MAwbp-1xl4mc0G3l-00Fh6x; Sun, 06
 Dec 2026 23:03:51 +0100
Message-ID: <42207771-21ec-4b3e-95aa-d568b6cacf76@gmx.com>
Date: Mon, 7 Dec 2026 08:33:48 +1030
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] btrfs: fix error paths when running delalloc
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <cover.1796517648.git.fdmanana@suse.com>
 <cover.1796588594.git.fdmanana@suse.com>
Content-Language: en-US
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
Autocrypt: addr=quwenruo.btrfs@gmx.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNIlF1IFdlbnJ1byA8cXV3ZW5ydW8uYnRyZnNAZ214LmNvbT7CwJQEEwEIAD4CGwMFCwkI
 BwIGFQgJCgsCBBYCAwECHgECF4AWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7o8gUJFKS8
 OQAKCRDCPZHzoSX+qAogB/9C5ErH7KGAGpcLPte3Wcfdt3acCkGAuMpCjqOt8BVw30mX0kmF
 SRo2nODjz8YsYhWR1T8L3ylANAS/IGIJ64idBmObaqGHQn845nXLIvG33LqMsAGXmOJdRgTT
 BnBA+QFCEIZpo7L9Qt1dOQdHSpHT31Ta1kKsbDm582KPVBl6KRcJJBnjudIerOA1/L/zEyDa
 YjIfHIcvuM3Xm8AS00iBpsmc151QgCPljqnSRXBiup9C1oMgVlaROhY1iDam4UIQB6glkHQs
 LZhUmFDNimX5LxfOzi2pFJSjJvPclRZVX7Sq6XhK/OFb6IvswN7i0nUYZMQfuGDNqGn70ic3
 AQImzsBNBFnVga8BCACqU+th4Esy/c8BnvliFAjAfpzhI1wH76FD1MJPmAhA3DnX5JDORcga
 CbPEwhLj1xlwTgpeT+QfDmGJ5B5BlrrQFZVE1fChEjiJvyiSAO4yQPkrPVYTI7Xj34FnscPj
 /IrRUUka68MlHxPtFnAHr25VIuOS41lmYKYNwPNLRz9Ik6DmeTG3WJO2BQRNvXA0pXrJH1fN
 GSsRb+pKEKHKtL1803x71zQxCwLh+zLP1iXHVM5j8gX9zqupigQR/Cel2XPS44zWcDW8r7B0
 q1eW4Jrv0x19p4P923voqn+joIAostyNTUjCeSrUdKth9jcdlam9X2DziA/DHDFfS5eq4fEv
 ABEBAAHCwHwEGAEIACYCGwwWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7pCgUJFMw7KQAK
 CRDCPZHzoSX+qEjbB/9crFFjips2NKxkt2XUutUIKjBoUlg/xCeFIj8PsTuJePhrV9HzgKsa
 rJgSqo3t78oQWmeaP9WPoDYjfhOkQXEs+G9UwHe/LENm70+Q1jrwY3nlcR3YrkDCJ+EvMZOW
 ackgcOYn46Iri9DN91FbSTszPMnwHi/nf0aeJXicO9krrY5C8mUxv4CSKeKSRg/5BR59uDiy
 9CMRHDtIDnpDWaLOXtUeowCdiC5O/jA571PMFx3Aolc7g4SSyNbYodblCBOdJrh0CVm2LlQW
 3SXrvFpSAw7LMVDgsS8pTRt4A11eTIS7mz0zqafTohXP1wt+575IBHK5ZpThQb+PzSQmxAqa
In-Reply-To: <cover.1796588594.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:h91IDusiOkZdZhJcIyG8nPzowlq2hQYUQwjvS8hmUrnxa/2+Rps
 haZpYjSvdseMTVE6DCDSQeuCBlPvErf0Kkhg+J8v6XlRbB6ybYVXJkplpQKe2FJ2Hz4WZio
 AJwvyg/dVOZVeEmLB/pdgdzjKCijxeNh6JGxblLgkabKgc0GWPEN504Sl+rcqSUhNhuHBFL
 J80DHQpVOcPgd6GAonriA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:8e+I2/Fppkg=;Yi7J2lxvQxLTODviWohl2rfLhj0
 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
 BkuyP/B//SP/N/bD5tJO2dUFuPKngoPaw



=E5=9C=A8 2026/12/7 06:58, fdmanana@kernel.org =E5=86=99=E9=81=93:
> From: Filipe Manana <fdmanana@suse.com>
>=20
> Fix some bugs in error paths when running delalloc plus a few optimizati=
ons.
>=20
> V2: Address Sashiko review points, remove one of the patches, as it's ma=
de
>      obsolete by one of the previous.

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks for catching the race,
Qu

>=20
> Filipe Manana (7):
>    btrfs: fix error path in nocow_one_range() that leads to inode block =
reserve leak
>    btrfs: fix error path in cow_one_range() that leads to inode block re=
serve leak
>    btrfs: fix extent range cleanup on error in run_delalloc_nocow()
>    btrfs: avoid iotree ops when not passing bits to extent_clear_unlock_=
delalloc()
>    btrfs: avoid page cache walking with no page ops extent_clear_unlock_=
delalloc()
>    btrfs: avoid page cache walking for single folio in extent_clear_unlo=
ck_delalloc()
>    btrfs: free path earlier in run_delalloc_nocow()
>=20
>   fs/btrfs/extent_io.c | 20 ++++++++++++++---
>   fs/btrfs/inode.c     | 53 +++++++++++++++++++++++++++++++++++---------
>   2 files changed, 60 insertions(+), 13 deletions(-)
>=20

