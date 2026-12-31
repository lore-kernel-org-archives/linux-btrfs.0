Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692134;
	b=wLEb7BCIrsvVtH/K3HIeQMhPN1Do2I4x5eBZZXE29gxfrLI1p5E1iiOSumw5VXbS3cMm
	 7MmcUuk72PRof78WgUhTLYuGHifEfWj+sNF8oGDGgUTzNxUz7vgvZ5NDzJJF6YBx7fRt/
	 C6YCTfJrveKSSeb37b2SCV/1M9wP2Ht40sxrIzXq9hfnhQql+nJ+4Kq90B7b3uJjx3cVE
	 D56dAs9ZQFxq0AHzRWJIo6ltv86p6fw6US0+61ASWJcfoNfja+rz0j3yfKmU2Udf71xzO
	 bSOqw9e+ALudd4j7CBwlWnj4zS6HtTNnZLN6PPsrk9r9sewOs+C72mg7Jx3GOuT2FlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692134;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=CIwP7Hm8y+hHJYVFG6qvKs0jmvXHHmT90Geh9NHTVvM=;
	b=nXi0iAtYNlexbjXyczrZPRX9lR8Wk/aJ6pi8meBlpfWIINnpIDXGIB+MTe/RYH0yIhJ6
	 P0qmppShCqNYYJXFHvE29DMJFaYQzyL8j6aAxLG4UJooPqX5h7vaTWIX73oKt7aJ/wLO9
	 Kg3t8TDjZDexPGTAXGSNU1e7PNsVeFnk3TLma36RiuUZor3ek3L+UIv5f6/wFzv3nZTry
	 s9K17bALXGC3PqGz6lqMDlevHey1k0BOyzSmI+rVJNAv+KB5UUTilIDsgPvIy6aFj6WbE
	 zC8MhGByA2UasgjXnor+3RPUX46l+ugFWfPIUKamJqeLoKDpdPgvSePQVyM7vj0Jj/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b="IohJwKA/";
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555A3606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 04:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=IohJwKA/
DKIM2-Signature:  i=1; m=1; t=1798692131;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:gpx2MpI4VoaYwSGIe9/S0sIyeBfh
   K5EkW1oD7ExYNFaFWIs/azwVZRLe4vpGJNCxYqbybEt7KRoJPe3kfUr3Z7S/4aoJOqvRRvST6TV
   XYy0b2hSfmollSqENqc7Y4MLbQvvp8JumVsxxvoYb2QgD+WLkvmwsR+iYz8ucqou+3gPA8WZ6oH
   vCu4MbcJ5enHmV5AqV/7OwsTkgpVCRk8GzB6T0Mqta/JbbnIPraRuP0T4t1eLtdNrQAQ878Ob+q
   483tJ+2hKUfBSzpCkN4V9dJf+O8t9T2Nevbr7WHfVPRowKqCDAyWbKSIAwZAeDpumQJsYVcPzcv
   h0kZ2b8cD8fQQA==;
Message-Instance:  m=1;
 h=sha256:
   0xeAVr/DEVQs9Ctucvu4WCHSkBjEYW5a7HsDgWMfWbo=:
   1c34a6+nbHFs6IEP7sKGV8n/PIBT80YeRswzFZFZloQ=,
  sha512:
   WL4K6AlQLCYUmSPH7hwr4vx66iNKIV6cCs0N2OlgDubxUBkQyONhq8kDiy7Oxhv55THwphZ30G3bWNJZcmcD0w==:
   t8I3Hel9D0UpEFTodxP0ml4RJk0ZlH+/fsyJ/o56DpXrmRHZTbYn1d6AIFOYO02wPa+GEk25CA8uYOq/MDHNBg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798692131; x=1799296931; i=quwenruo.btrfs@gmx.com;
	bh=CIwP7Hm8y+hHJYVFG6qvKs0jmvXHHmT90Geh9NHTVvM=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=IohJwKA/2QtM/otLZB9WtAorgtcdWgqM56jXC+wK6UVI/1z7BK9hleQjFjkuWRfK
	 Q9nTxd1a+y+m5iFWX2ZKWjCrK4Mz4NqUJ4laRrVk1ECGUqFyuZHsaPzvIFLisSdaD
	 AAsvm0KZtDzHqQkwMZVnKBh87+xycIGbJ8ULTiutEh8D2UPMG4XqLlAVY85bhsMZ0
	 7aSEm5vn+M5j8iZMF57YBdSG4FsvNSX/EuFHmv+h8qUZWpe3E+CA7fZPciDDESIp/
	 BaCDQU9CtoIOYAjafdgZIGMSkOlEGuGepukZWlsvHIRDjUpF01BUaumNeJeguWdY7
	 aU3DHM8aLd/pIII/NQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MAwXh-1xcHIB2dVR-00AKW0; Thu, 31
 Dec 2026 05:42:11 +0100
Message-ID: <35198340-6ded-437d-8b19-2c4617ee1500@gmx.com>
Date: Thu, 31 Dec 2026 15:12:06 +1030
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
Subject: Re: [PATCH v2 0/2] btrfs: fix lost fsync data after a missed
 superblock update
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
To: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs <linux-btrfs@vger.kernel.org>
References: <20261229125517.90320-1-mc@raidlab.org>
 <26440f8f-415f-4842-8b91-8ad548227d85@gmx.com>
 <r8S6AX8OOI-gzHsydA3x7DlIOyNrwwlGXv61IwGqz0eqcwRxFemXwQK6qHTe6vn1Tn-X9kTm7aIPnokyRnjtIM_HD3bCQywAdRyzNu6Fdig=@raidlab.org>
 <4da7ac40-1432-4ee9-9cb0-84590ddf8bca@gmx.com>
Content-Language: en-US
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
In-Reply-To: <4da7ac40-1432-4ee9-9cb0-84590ddf8bca@gmx.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:sI3U/0L9OstPmMg+ZOAOFhZYs3N4HgNAamg4nSz8vfFO90Dhz9C
 Hf9pfJB1+D6Fs+KQpZcO4/klIj+Bvcc0RdLfbUfClpkiOsRgYhAF+DoS58EmkPFIDo5BDLs
 hMcX0FjZP9NU/IxGbvFfirXi3ktljtVicPN0nTBAJ6GCmZpycYAhlKzbTlZUiSOJAyK8Jhx
 TsTpEjhLulQTX6O8JlmGQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:FXMzz10RICM=;wj+Jf77i+U40AEN2vdwTDLsFD0C
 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



=E5=9C=A8 2026/12/31 10:29, Qu Wenruo =E5=86=99=E9=81=93:
>=20
>=20
> =E5=9C=A8 2026/12/31 10:24, Miroslav Cimerman =E5=86=99=E9=81=93:
>> Hi,
[...]
>> Are you okay with this approach? Just want to make sure before I send
>> v3.
>=20
> OK, that looks good to me. The two different fsync case is what I missed=
.

Sorry, but your previous example inspired me on another situation:

               Disk 1                     Disk 2
write sb     Gen 42 log tree X       Gen 42 log tree 0 (write failed)

Then we fallback to full transaction with your patches.
But the power got lost before the next transaction even submit any super=
=20
block writes.

Then I think we're back to the same old problem.
Disk 1 has the log tree but disk 2 doesn't.

I have no clear idea to fix this, as long as we do not have a=20
sub-transaction id just for log tree, there seems to be no way to=20
properly handle it.

Or did I miss something again?

Thanks,
Qu

>=20
> Although I'm not an expert on log tree, you may still want a proper=20
> review from Filipe.
>=20
> Thanks,
> Qu
>=20
>>
>> Thanks,
>> Miroslav
>=20

