Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148750;
	b=nq+X6sjQiMzo/M7sHyOToedjqgVPDi83BAbcuiC7d14S/oYsJ3KtQRvso0X8T7yoRjbi
	 RKza721L98GAjB3b+21VNHm6MiADT4oPg895OFESlDmRzUSM7KEVJpAM0j3heTkT7hkwW
	 bVr+5E9L2kPT7Lh+SZ38zhUuLNz5a0Jh13lyahY54g4Jq6IWCxk6HhDedtWk8n9NeOjs6
	 dnyJ5i5v7qt120rXOc99jCfszFjJ92hNnxOel918J1cn0v7vZ0k6ik0E9vWf/7CM5g3Wx
	 HQYhMAAyQcyophRJJGDzEJZ9asU7iKcrkeVBeRhVJVp5zHT6/JM5Vs6HsSe0T+pphSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148750;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=SrIkf0nqgsjYm7mmIHPDq5UcCETUXOwBCHtV3qduTm4=;
	b=UY3D5SRW6oE1m/3valhELVTTmBCWBKNkRQP1ZVBDy4j5y9L9XXNWxsbhI8yi7WVqMXI7
	 QXu6SIvkAZs9ldKCa4KbtlCJftLDXv/Ay/GOYUgyEr0MebxqrMw1YYw1uJvLBFsmmL2H8
	 YTAT+Y+P9Y1geNqsshpCkU/fNriyGxRveI46WHgVKXNYpf5EBPsEKSs8xzOyls7GCyEPb
	 ggUVObAt8hyNVYQAAk9PMFDwAQgpCaWJc1aSw0dyrLxntZs2gEiFjGLFbetVPnOP+GoFs
	 NJ1uuNQhHQgLNNJkD/KSF7fA494w30v5Bc9RDXux4qxQyVGZD9XIpaim1ApFY7/HACw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=dm6oF7rU;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B049F606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 21:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B049F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=dm6oF7rU
DKIM2-Signature:  i=1; m=1; t=1798148747;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:h6v21vL8dj/K8MUMbebcOQop3us8
   7XpXZF4GaT05GQtGZfeS+CIR186NxaNagqJ/rHY+l5vygmxNbamacMjRR07g3fl68zWPg+DGgmf
   4QMXT4R9gDt3/LOzpRHxoDUu9GP3zmKKr7NGUa0CUX8bOm9ab4gw3OIy62yYZBRxKxs8gmzqm2Y
   ETF6TkAez0Mqp3Y3Sftj5EClCIwwuxBQa4EgtYw6kFW3T07ZaWSI00Ko4irBscs22VVsDOiq3tF
   2nWqwh3A/9+NLqpfsI9YPwkiUg6Zka+h/LzBvdV2htuA/Qqh5L1bR9b8LniRU7V5T5A8iqTVEzO
   eGY77dY11G/P0g==;
Message-Instance:  m=1;
 h=sha256:
   jUxFZVxJteJmaCmhRmRg4/AyobLj+Ik1GaV4VJwGASQ=:
   A3RirKzSW6ftdIO+0fgvChruKiNTWHOx1PUmBiP2HBk=,
  sha512:
   hDg6+5dvZORy3wM89CYu5Kb4kwjxG8c4jC0c0KccBihHoYuaSCHyE4wzc/EMl+3BVN4+bHjyrhA/jsMCsoMkFQ==:
   3ROI8pNBLFq3BSUJ49gRyjI1F8Jm3jIXXZt3n2nW+SiImtoT8wzfranTVx9T5jyWAjuexFEtenjpJxnsAlf/HA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798148736; x=1798753536; i=quwenruo.btrfs@gmx.com;
	bh=SrIkf0nqgsjYm7mmIHPDq5UcCETUXOwBCHtV3qduTm4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=dm6oF7rUj7n5YZG854dWhzJCjXtPZZ5IvQzE401drmeyjpP8zJ7fMZb5lyasD9j1
	 erYWhYmPmmaBWsh2MEWYTx6vbRM47LXvf1y15wX+Dc0cXFUteDR2OS8CuX1J7rudY
	 dbMY4B7NABjWetl37ykmy8Fq2SXgZn2SAi040lFZ2K6aCojHPUNkt2L8vtte3vdfU
	 9IBfR5uWOTp8NjnbxuVS0sf24VRa+PWnTZ+8Cn/pHrFNPVSGq1r0osjfiswmShnu3
	 AyxsUWEOV6QFCtsJYhz+iSgIuxmGupKt0S1w0SVIavniqANx7W5u9/1vi91H/8pp4
	 ag/ANeI/VCPb4DzOoA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MBDnC-1xVLMH1wcQ-009VyQ; Thu, 24
 Dec 2026 22:45:36 +0100
Message-ID: <e77b24e2-1936-4162-b431-e6cca568d89b@gmx.com>
Date: Fri, 25 Dec 2026 08:15:31 +1030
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
Subject: Re: [PATCH 0/6] btrfs: test RAID5/6 P/Q after a device replace
To: Torstein Eide <torsteine+linux@gmail.com>, fstests@vger.kernel.org,
 Christoph Berliner <caberliner@gmail.com>
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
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
In-Reply-To: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Maqs5fND2K9W4jkM/NWoZCsg6CowpVhxsD+z9L4nqGJlo/9O4Yr
 xGgYmujjSuop3lIA5qtys4w53z7ZLZ0EfCawAeryxkxpXTLvWn+e6jZ55TKB1DNBu0gqxo3
 jNXHcUV2OnOQSgEonHQs+M8IA80lLxH+n5pbVFxTEzGNL/3RB65dKpQ9A2x84iH3aht5DIL
 PTe91IeUWEDDLIC+dyXqg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:xOLvFz22d5Q=;68LjQ2dekAejPeO2v7FTbTqusOX
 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
 6fQrmZD/3GDBkuNAY9f0YKZr



=E5=9C=A8 2026/12/25 00:00, Torstein Eide =E5=86=99=E9=81=93:
> After a device replace of RAID5/6, P/Q can be wrong for the new device.
> Nothing reports it. The loss is only seen when other devices fail later.
>=20
> These tests read the files with devices missing, and not after a scrub,
> because a scrub repairs P/Q and hides the problem.
>=20
> 373-376 fail on btrfs for-next. They need the next version (v3) of this
> kernel series, which I will send after these tests. v2 is here:
> https://lore.kernel.org/r/20261223-btrfs-raid56-replace-parity-v2-0-d994=
f401eff9@gmail.com/
>=20
> 377 is different. It passes on for-next and fails with v3. If the old
> device has silent corruption in a file without csums, "replace -r" puts
> good data on the new device, and a later write then copies the bad data
> over it. There is no fix yet. The last patch can be left out until then.
>=20
> Christoph sent two RAID5 tests for the same kernel series:
> https://lore.kernel.org/fstests/20261224115438.876450-1-caberliner@gmail=
.com/
>=20
> This series does not depend on them. It adds RAID6, "replace -r", a
> canceled replace and an old device with read errors. The test numbers
> start at 373 because Christoph's tests use 371 and 372.

Can you coordinate the test cases?

You two have very different styles, but the test target are very similar.

Furthermore, as I mentioned in one of the review, I'd prefer more=20
deterministic and minimal designs, like the existing RAID56 repair tests=
=20
that has everything done inside one full stripe.

I know some will not fit, e.g. canceled replace, but most of your fixes=20
should be detected by those pre-determined layouts.

Thanks,
Qu

>=20
> Tested in a VM on btrfs for-next (67ba1c63e68b) with and without v3.
>=20
> ---
> Torstein Eide (6):
>        common/btrfs: add helpers for RAID5/6 device replace tests
>        btrfs: test RAID6 P/Q after a device replace
>        btrfs: test writes to RAID6 during a device replace
>        btrfs: test writes during replace -r with preallocated sectors
>        btrfs: test a RAID5/6 device replace with an unreadable source
>        btrfs: test writes during replace -r with a corrupt source
>=20
>   common/btrfs        |  97 ++++++++++++++++++++++++++++++++++
>   tests/btrfs/373     |  84 ++++++++++++++++++++++++++++++
>   tests/btrfs/373.out |   2 +
>   tests/btrfs/374     | 111 +++++++++++++++++++++++++++++++++++++++
>   tests/btrfs/374.out |   2 +
>   tests/btrfs/375     | 147 ++++++++++++++++++++++++++++++++++++++++++++=
++++++++
>   tests/btrfs/375.out |   2 +
>   tests/btrfs/376     |  99 +++++++++++++++++++++++++++++++++++
>   tests/btrfs/376.out |   2 +
>   tests/btrfs/377     | 133 ++++++++++++++++++++++++++++++++++++++++++++=
+++
>   tests/btrfs/377.out |   2 +
>   11 files changed, 681 insertions(+)
> ---
> base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
> change-id: 20261224-btrfs-raid56-replace-tests-976238acc634
>=20
> Best regards,
> --
> Torstein Eide <torsteine+linux@gmail.com>

