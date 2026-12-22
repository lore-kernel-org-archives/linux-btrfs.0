Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976296;
	b=VN+iYrvZ+WYstDlAjUF+1BRMsoSckN/XIWLd/PgTj5AUwLC326CyAIoiZAisekEQmThW
	 OZn9C0n8O2FWUYw+0VdZV7ZRAsW0xBrIm5Vrj/3Y/4KuLtm67lrMf8HGBoom0ekeW61Ig
	 /AXTws7CCoLboVuMDB+Onmx+7Hhqt5TN78gHcIXqgVS9fUxI8nseNvzUhF1cZHSr1aQ/l
	 /I03+4PVkTbdHnES/Fag7tpYTzrFZsfOwAHJsaPnqN5NKGFjyt3xYzQYaxW68wQRU5dTD
	 cgDLwsAdQquiDXtD5OzfL3bHMy1Tj/pdnshIiqo28HrR/926uqwpVNYujRUHydUW66w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976296;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=cGnqCBshOEZPOF9zi4YCd+n/IYmwlYbYASj6boACsMc=;
	b=vtwXeNNStxbmi0sieANV9QGlY22q2LaIKQD4jSQksf1SlhYQ+hUmiEwKYr6kV03HKcHs
	 O56xcj4ncJZmNbKswSZEkUUT7EsPBTfy38cwMnWf0GnwzdsjQCscDuCLStrKNv5WF9gJB
	 Ku7LE+JXmq+qvUhQpSioi+GMJeqJGQGcUy7kg1nPKUYOEkwnM7nOMVbV4UIykdTKlaQIF
	 6pE2+RrQujmv8to6DrW6YHUKklZAwuDRKl6JbmnQxIIk0+KQQgCDmZSp+sSpY7A1S6kXm
	 nqrK+9cGZA0UtkuKI2xXMNihOLbQWjh9AHRI86GPbMo1+JjP1CfZMxwYi+jd54+c9pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=RFQnp+2r;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC90606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 21:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=RFQnp+2r
DKIM2-Signature:  i=1; m=1; t=1797976293;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:mm6slFjFQc623qMopPb6qp5gs7Np
   lYChYljQ/rhhmB8eFJbPHwkd/9liQaS0fg+4XxYlBYVtESNjUWzknedk9wT41/wPaI+KeywYJCT
   sMJRWoNp/eeOdnZQD0364xv7om2ZI8u8hmEwCPybcdA8ybDD7Z/n2qK6JZkBMj+q7cmHUcdsiVt
   K3KfgclO0ShpSSGzV6so4aYtpSww7N5KTsHuf2jqn4IoK6Rl3dykcoWoYdDpXQtdOceolkEzX1n
   OSZ9dL+Ds61wr28y+cY7vXZL5TC4AAGvlV4WNDxU9/FgoJZ6Rmpk5hyRwqdldSC/iDJcDy4iFLW
   I+s67FiOGWh9gw==;
Message-Instance:  m=1;
 h=sha256:
   CZNYhpEfW3L/ft8J8TBPfx8i3+cDOnCC88DfiyqBKZo=:
   /mcZ/EdobVsW1+xu/PrOa/7hX1HvZxj2Ng+MEvTzL7A=,
  sha512:
   XWK11oKcKb3h2lBUIGzpPXYJF//BIYonB4DCXeq+Vc/HN2QrAlu3BTyvDui/TSJ+GC9z1CZDxkMG3kDtU/vA8Q==:
   bkxghm0HgqEd52KU8ewW8JfGTW+tryT+SMIn14pPI8Q7lCwFwOVUe2FNdJu3BKscLFWU1+tiaesHr7fGNltBaQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797976293; x=1798581093; i=quwenruo.btrfs@gmx.com;
	bh=cGnqCBshOEZPOF9zi4YCd+n/IYmwlYbYASj6boACsMc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=RFQnp+2raLAziP8cyc8vND/EKb3nO1PnWr/5QmxqsIssTck56x63JEpKCrg5SYSB
	 5QXzpkUx0vJOsmnn10ITCgRyKOgtPZ8UNiuZ6QZadHEy8XMbVeeiO0d2aLnYLylBe
	 IVTETOSOa7YJs47B8EwQXaPzwIWOCIvFK4nclkvlJGXyVvfqten8uO6WPgPggQJ29
	 Y+nvgkUUZxtt2vYH6WgQfjQstyZ5a1p6jPQNhm8RPQGPgqr6XdZWOJ6hbvTscTPdI
	 LAtRvKsgEe1+1QvOYVYdEL2f6WUWVtFcpPE5qvwMgl1IDdOI2pDmtBcQle/Ua537u
	 1vBOHTDGv7tHFzYt2Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MZCfJ-1xtTkb2qB7-00NhWP; Tue, 22
 Dec 2026 22:51:33 +0100
Message-ID: <5c52b734-d075-489d-b9e3-705c47e6662e@gmx.com>
Date: Wed, 23 Dec 2026 08:21:29 +1030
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
Subject: Re: [PATCH] btrfs: raid56: rebuild reads from a missing device in one
 go
To: Christoph Berliner <caberliner@gmail.com>
Cc: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
References: <df0e0f84-ae11-41a5-92c5-a913b3bf2afb@gmx.com>
 <20261222214403.1589755-1-caberliner@gmail.com>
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
In-Reply-To: <20261222214403.1589755-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:I++M2dhat/s4wx1MlkKZOvbrEE95bTAoVrlVG4/iRO6iz2QH17u
 KoWQdvR4SLSd7a1JPZ1e6a0Pd9LBJCks2kCc9LYdBVHbxfwRl2kguOFeJKOSzy6e2Z+tbjx
 Hwh8tejkKDgang1IeVBz8L8YW0P4mSvJPeJh/kSHwjNrHdianXHPE9TPb+rYXWZakfOeEIX
 cqeZV5huJ+qVBzXGEfEDg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:SQcYeodTXqg=;sHjzXOp5gkm56c/EzP09Gt0sSdT
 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



=E5=9C=A8 2026/12/23 08:14, Christoph Berliner =E5=86=99=E9=81=93:
> Hi Qu,
>=20
> you are right, the failed read itself costs nothing. The extra reads
> come from the repair after it.
>=20
> btrfs_check_read_bio() calls repair_one_sector() for each 4K block, and
> each of these repair bios ends up in recover_rbio(), which reads the
> whole full stripe again.

Then the real optimization should be either batching the repair, or try=20
to find out a way to reuse the raid56 cache.

That would be more generic than this.

All you're doing is just to skip the first repair attempt, which is fine=
=20
for RAID5, but may not be that useful for RAID6.

>=20
> For 64K on the missing device of a 3-device raid5:
>=20
>    before: 16 rebuilds * 128K =3D 2M
>    after:   1 rebuild  * 128K =3D 128K
>=20
> For 400M of files, 1/3 of it on the missing device:
>=20
>    before: 267M + 133M * 32 =3D 4533M (measured 4534M)
>    after:  267M + 133M *  2 =3D  533M (measured  534M)
>=20
> About scrub: this is for normal file reads, and as far as I can see they
> do not go through the scrub code. Or did you mean something else?

I mean for scrub it's much easier to detect if this stripe is on a=20
missing device.

But that won't cover the regular read-repair path.

>=20
> The Sashiko findings are valid and I will address them in v2. I have not
> run fstests yet, I will do that before sending v2. The tag will be
> removed.
>=20
> Thanks,
> Christoph

