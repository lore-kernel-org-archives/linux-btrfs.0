Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358807;
	b=wtR7YM9IBZEtwt434DPUwjP++GHLCyuh/M6CENoFI5aIeCTeT5JD2zOXZISrCa63f6Df
	 qf1yHxmjyfUlBHe6iwPMbKhKZgmfUX7zJZ+OLy4WGSn2uvSv6Cfb5+ZFL54+ZH5TlK0KU
	 /BqCcLRSazN7/if9TWh3CjK1e1AvoVvcVLS3/pfZ3NV773xPLueyMx+hKKMxC+XtIIoJ6
	 fNqlsw5tFnpSkFqjXLcQPPG5t2efLE6yWq2toXjPXkiLox2JPQ81od7z9obzjplPdSNzy
	 37ERgLhm5hmr4DqucxryvunA8blAWzFt1RA4G2BOMQhVabxpu5sViE7cl+dCo99IHQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358807;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=gVTyFnp4uvI+2m4eZLjH/BfFBlYoSb6s7vni+NNGhnQ=;
	b=mz/6GMnjbSzlIk71dID7HCCnaBvmr2z77SL20IbcFBGzrc0cAGInKskdayRQ5L29ndHG
	 c1D24ubIawWkd3rEnp9XM7SU6Qo2jOJ+2TEb4hIr7Q8T/vbjDFW7pW8cQT+QyMWeuSz91
	 r6esHeJOwpHbUhZvn4tDhahSxS5+VP7kF33Gb/tH0QdTR1gNkH99S6NEU0wWzcEJqJukK
	 kKblEMhBc0/nT0spMc3zTMSMFLVx4V2OACtuh+cfeH1hVKAImu2AAW5rG5F/lxDuXiB+V
	 9CDychn+jRZlKy74atd2JUSr3Mirp711fiRkO0/KJMd3efBEGxIPb4TCrelu5PUkfxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=p7I6YfY4;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4197606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4197606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=p7I6YfY4
DKIM2-Signature:  i=1; m=1; t=1798358804;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:aj3L7gzyB1omSIVFd+khsan6PNUe
   HFo/WQhkJ54LMY6NxJHIvWgtf9QM43vMG+5Dc+0ERSWXkT0TGwvYm+b6hcl+pimAIhURzKK3CsX
   mejq6xljlNJ1lISaeC9IGnuk6oIAjQspc9maEGEOj9ydVCxtykJRWJBS+UcrFnK9H29nOQ9R4vV
   +3eS12zoECcWbhFMcnSS7s9oaHgoztFhlcEefzDlirfOBklvx6GJkxbmBZAEml8nZpsy6YF32uZ
   pvsdTaDT1FDBCrIEmedCs9mrBP97CDkwehYhmZRFSJrb0ySnWJmRdgc1Cvbvpbgku9ojhpK7qok
   6C3GOq09c5BreA==;
Message-Instance:  m=1;
 h=sha256:
   oAP/Y/vRfk2XVN0+Mmqz/RArCjSN7ql8D9CBzym86iw=:
   hGqV+j8Ajut+orlZM2kuByUTyUVPMhTSHmmQYkQ21gc=,
  sha512:
   22vIMz83WsrmX6ysVahXf0OPrsZUkvmrF9v4sVI6+7os7HugJPWYGmaJqVyjgQy0eFcEy82WgQAdAxmFL9V1dA==:
   hig+LXiqOIYI6/27T3hwyK+HdNz5vF1DLZRR1h05g2Tjx3nMmOsgSKJTx/BNilIxuSqtx4anX13pdhDiZgnIow==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798358804; x=1798963604; i=quwenruo.btrfs@gmx.com;
	bh=gVTyFnp4uvI+2m4eZLjH/BfFBlYoSb6s7vni+NNGhnQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=p7I6YfY4HkXjocYl2jJ16IzWlnCYSMop3yefqqp2AUXVwpSLtjCAJiAmvaxa6WHI
	 /XW3BBublQIDoap3MgTrT48Z2hgC/aAX+tUDPLoFPsn4IFCo04jyWhuO5JjdHrs2i
	 VIwRPYHNBP9F9RwTI3/oxJLCoVjFMl+Ma4EUa48znKCvEcMMXNCRIaLFZ4oNsTAID
	 F+ySCdOPLy/bEqsVlagPINgwpBEBTlRNtcw+knKMmd96d/QM6C00d1md/YV8NOr33
	 9IW4CctTl2BW0pu7iVZEKoD3PeU/4WoFMXf2pUMJOdDPzu8DH0Mc+Igq/XTDv7cX4
	 OkiodaU7GWJwcw1Cmw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MV67o-1xs8d32NwE-00UB29 for
 <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 09:06:44 +0100
Message-ID: <5e5afe2d-edf9-439a-946e-3ed3b2726c3a@gmx.com>
Date: Sun, 27 Dec 2026 18:36:41 +1030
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
Subject: Re: [PATCH v2 0/3] btrfs: scrub: do not write bad data or parity
To: linux-btrfs@vger.kernel.org
References: <20261227072052.170154-1-caberliner@gmail.com>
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
In-Reply-To: <20261227072052.170154-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:N8/Vviq3NdeDhHQTd7naEgrqxvZgFNCmtMgvhJ+w3dKl5dPU6Co
 YLlPA0PBnqM/vKPwD6CwQBGFB6wXqHGdO/ADFZt+wDYYOjJy/lv83y0l6CuDhMGXQ17pkb0
 mTiTjwk8V4rOWvRuow3nf8sUrqASypnFT75lUUSnXi9qSaZCc7ml4uLKfr3Q5Oy/xCe5pUQ
 TnyJH2lb7vCdLgyz04/nw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:gBaUrKiR/ps=;DR51UeoCkDJDiYFSyf/PDis2Br3
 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
 kSeSRErX+3qY=



=E5=9C=A8 2026/12/27 17:50, Christoph Berliner =E5=86=99=E9=81=93:
> Moin moin,
>=20
> these are three small scrub fixes:
>=20
> Patch 1: "btrfs replace start -r" can write a wrong P, because it rebuil=
ds
>           healthy data stripes from the device it should avoid.
> Patch 2: with the raid stripe tree, -r always reads from the source devi=
ce.
> Patch 3: a read-only scrub writes P/Q.
>=20
> The v1 cover letter said that the first -r patch only matters for sector=
s
> without a checksum. That was wrong. Data with a checksum can be lost too=
, if
> other data stripes of the same full stripe are partly free. The reproduc=
er
> now shows this case.

Reviewed-by: Qu Wenruo <wqu@suse.com>

Will push it to for-next soon.

Thanks,
Qu

>=20
> Based on for-next.
>=20
> Changes in v2:
> - Drop "btrfs: scrub: do not overwrite good sectors without a checksum"
>    (suggested by Qu)
> - Patch 1: only read dev_replace->srcdev once, when the scrub starts, an=
d
>    not without the lock for every stripe (found by Sashiko)
> - Patch 1: use a reproducer with checksums, and mention free sectors
> - Patch 2: new, reported by Umer, included as requested by Qu
> - Patch 3: no change, as discussed with Qu
>=20
> v1: https://lore.kernel.org/linux-btrfs/20261225170154.784839-1-caberlin=
er@gmail.com/
>=20
> Christoph Berliner (3):
>    btrfs: scrub: do not rebuild healthy data stripes for replace -r
>    btrfs: scrub: avoid the source device for replace -r with the stripe
>      tree
>    btrfs: scrub: do not write P/Q in a read-only scrub
>=20
>   fs/btrfs/raid56.c | 11 +++++++++-
>   fs/btrfs/raid56.h |  3 ++-
>   fs/btrfs/scrub.c  | 53 +++++++++++++++++++++++++++++++----------------
>   3 files changed, 47 insertions(+), 20 deletions(-)
>=20
>=20
> base-commit: 754436863abe146dd852b2fa22f12df71b07a09a

