Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148853;
	b=f0QPS8ehDzjvtIwKG5O40f7phFUtbxviaaarIfu2v+wldcdQHLKoLlifidbuwzQl+Bbg
	 xwRc37CkNI6v4eIZ41+8CSbpE6tikB0wlw7xbFh0Vj13GffYQQxN76i7JS7W+zZ/FOcKv
	 LXSMdmPx7efQl7s3BGjjgqDAtX17UEEZo0sqoj6zbeKtm5C4BozCI7crtaMt7skr9htSO
	 WpusOV7ESXibDIADZaG/PXHi7LVklOMuE0wtgmOStNF+hc70PzqylZCK4kl/h+TQ/RpAR
	 Cg9CzBZCeKwz58vDnQnnra3TkU50WcY38i4rqmbGXsA1KhleYkpTCbaUe8CpeMEAt5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148853;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=BzDvKAUL60ww0cISiCdkFV80kNqOAmpzZZhQakVfF4U=;
	b=Sl1Vlly8VidEM0XCsW5BnEi6DMl2GIdqQ8ozHPEfCsOgGao6nNNNGB6PMfYkrroUMxhT
	 ozCNN0Hv8NiLsOHyRiKjH8+KApyslU9/zuGMuibfOwcppJPSbp1KhZFUj3hj7hsFoS+xn
	 CztByjZhJrQKEVHVqAcgzaBG9UBdAg2jnv9rj4H2VJHLrlm8jWEh6QaJUpZAQhUUCfD6J
	 s+j3h8X5JpGqjuRGI84KWyc9kw2wqW9xhyXWfty4VP1IdsW7U+tBZziiJQmSXhkd8SEpK
	 EboWGORp2SLs8BCmE7y015GHj47Pp6SiZ8awfixqZeUc26/Ej074PJ0rlH+bEus9axA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=m3PW7sUA;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9839606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 21:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9839606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=m3PW7sUA
DKIM2-Signature:  i=1; m=1; t=1798148851;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:QouXC25RR5yvbje4L5mfZS1qn/JV
   GnqLMptpGZBHDRsIQnYccDc4CzrMAsygqsR+O3mC+8Wd3RwG0O7UoTS1aV2z84v2pORVmJn8n8m
   3Poiv+K+7vT+CZ5vzQfIVsMykk7i3Fc8fR0UwkTis5TTAqGMMRs2E3Uzu4o8sUUfRJncaRe6LSh
   9iBGUcFzgLuP8AhNrbdYUsRscm4e5GeLGb8FpKZArJMDA9L6l5XaaPoAhkBUjWOc6L/QXYSVSGd
   DJvLobJzVlObHgzR0DBzqeVDdN9xGXTgBTCmD5dBrNOmL51KUFkP2ckGUtgRa1I9fXJxSyrvxqf
   ZH2/JYKNOn8veg==;
Message-Instance:  m=1;
 h=sha256:
   ua3ZJXol30TSzl+WLdHr29jXxOyk8oZE5wHa/rF+lVk=:
   BzDvKAUL60ww0cISiCdkFV80kNqOAmpzZZhQakVfF4U=,
  sha512:
   K1DgyUfyz5jf0FQTDHR8Ncja9dcA1lkekH4sloTSiWUCRYvDNxA48FiOxjlGKxyLMaddouaad3lQX5YtHXpjgw==:
   P/yZNzBmfSO2HnHDowyFpKKVWu49GX6Ob7B2YqF8hkK/VkWKCW5K7dPHrS6+kx4ChVTh75jUhmy7XKVdwjwOzg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798148848; x=1798753648; i=quwenruo.btrfs@gmx.com;
	bh=BzDvKAUL60ww0cISiCdkFV80kNqOAmpzZZhQakVfF4U=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=m3PW7sUAGpLDLvVljn81UXGQ2N7l9kOU7WwIfzK7O1kZFZNceNUmpiczFm7S3oYw
	 SSjf9lm62ozsFuYirb3RdqzOqTzAlL7/DG0YG44N/OlRYdXhkO26R3m4rp/5xGJ06
	 /YLY3LUZWHpK68NS7S4K5g5WAe0xZzMw1lqX2Adh3nCvVp1KOalDp/q1+A+M21Hbs
	 IOJhS3IF99mOFwrQLJgB7t9ePmZT6tjXRjBHgIdigFAVaX02JMY4NQLRf+D/8g88+
	 fL8F8kNqr6m9rEp6Vnf8ASoAAu7ildsO7Ok1RTBu5WChBmJJ4kpP/VJY9vQFpwOhu
	 4tY/lrNu0hjvu55/MQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MKbg4-1xvEF11sAG-00TR89; Thu, 24
 Dec 2026 22:47:28 +0100
Message-ID: <f9926e5f-6745-4da9-a31a-a19a28ce2f34@gmx.com>
Date: Fri, 25 Dec 2026 08:17:23 +1030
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
Subject: Re: ENOSPC and unable to add a device to rectify
To: Christoph Berliner <caberliner@gmail.com>,
 Zygo Blaxell <ce3g8jdj@umail.furryterror.org>
Cc: J <introspect10n@proton.me>, linux-btrfs@vger.kernel.org
References: <axPTpBvTjVRtBXoP@hungrycats.org>
 <20261224142806.1323738-1-caberliner@gmail.com>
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
In-Reply-To: <20261224142806.1323738-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:/dXRvbyFQCgtd68Fi7lmFdI/lT1AeXTs1w0DSfRQn9Yh1p4pK30
 afHpN1g/HPjb9rveZNaqUbUPkkDU8FUyMj95wleyUzwWtMmIKYE6mIk9MNeJSXsMFihwyj8
 KUgldkNoW2YUSwxLNmEKPVEa4D6rZGFzHVikcHmiHAXQMSKnbd2XZP3X401E0LoxDtebMZz
 dsBOk/ywsAauq1qGd8M+A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:baXcE1g/BAE=;1VxsGfSkLvYnJ6jScs7lCB5YfEs
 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



=E5=9C=A8 2026/12/25 00:58, Christoph Berliner =E5=86=99=E9=81=93:
> On Sat, 5 Dec 2026, Zygo Blaxell wrote:
>> The lower risk option for a -stable fix, by far, is to revert
>> 882af9f13e83.
>=20
> I can reproduce this in a VM. After a mount with clear_cache,commit=3D1,
> the metadata was damaged in 10 of 10 runs. With 882af9f13e83 reverted,
> it did not happen in 10 runs.
>=20
> I have an fstest for this and can send it if it helps.

You can send out the revert with an explanation of the bug, along with=20
the test case.

Indeed I didn't notice that commit kthread can be a problem.

Thanks,
Qu

>=20
> Thanks,
> Christoph

