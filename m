Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798171800;
	b=qQ7CXPr57PibgsuEq7f+Mc35IiZ8o8ejwXQv8sl8h9tf7+Lrn4wz1od5Q5tDR8NSYNUc
	 kO5o6S2myK1m1kMzOUVkbX66Ue5+JgHyO0ELg/qaNxszZ8pOGBwhvI5jaCTyFTz596gcq
	 n5McJ6/VOGrI+WI/qceHgr4GshgJf7h5kkmIP3FCYELwFzJ7LhK/2mO9+wcGKsC+Ylxaw
	 cUu1o1kD3KLaNEbr1PfXXM0x1+aFRZ5RoHUhH2YRj34btIXYSQbscsGHbZOxA1zh8as8I
	 t8rTlERjCiwUGeJFw6/O95UGUxk+p5jJ1aY59n66Gxusoslq9tS052BbXguL+vx8sJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171800;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=WKgzCk1Joe3RBKwLZPpOxAVbx/k2SME+YOdFOcUIr60=;
	b=w5zBU6Ee/Q4TXnD9Hd8Mh9GmDJOwZtOaCDuFPLOOMI7/uA4ac24MWMs7fNQ2qdPtM5kl
	 EGUzaOtyhHA15sdcq57r8F2l3cmk4Ngf2Fb3UF5haQ16feXGiXNUSrGK8NMdFtli+3mTW
	 oF6SDnDfTffJZU6PlI4/NbKiL7G+rUqBV0XiTxDvooGE34l+4igAghxIUGlBBKZ+EeE8h
	 auHuIzqqo4+3loc02RHjXgKHDAkJiMttHLhI8K2IEZBOoiyQIO9zPxMF5bgVT49E44Rlo
	 PM30V0g691yGJYY9q2hNJHvV4Z9GFQuDoSuF+bvo65OlOS5F8bjIHb9i9GcRNI3BV9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=TxG8VDTw;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4468B606A31F
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 04:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4468B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=TxG8VDTw
DKIM2-Signature:  i=1; m=1; t=1798171797;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:YJI+a5+5y3JymRuQe0REMMVvuJQs
   2LwrCpXVy+7gxi7KyxOz5WypV3gFFPYUt+8Zi6/+oaDmJaXdaoN8yFno9hMkJf1TtH85j+gWYy9
   gZHBKgzLkJLPeOlcFXZi0kbko9rc5Ogg6IxfNVdm2+tkJ3C0K/8hnK5FbswInUfmpF2+BsLPnrA
   3SKcgm307g+VZ10RgVlne5uQocySAU9HHhUf7gYnk00cLGjb5skvDDNrrubdGKKDovwRVMbpqOf
   3WAAxuou7HM0KSbPwkn4d0yjUEyW4+kFNKP4Qnhy+akh9TZjv0QmCeDPp17y0WJTNo2X9eZZIUQ
   FhYvZ2eECCIIeg==;
Message-Instance:  m=1;
 h=sha256:
   k5QrUv1QDW0x6UfVtsGf7nkTCoDbKJIBzpxltSha/Xs=:
   IrNPOb2+nKjcOu8EIqYg+/jUNUej4usU2M/ngTMMMNQ=,
  sha512:
   b1fNv5sBux58aCGQDjQb9AEQmyHXMqw6XegDyfqDCom2qugUcVKUuga8yZefwfElG77WqeAY4HlS2BAeGbYmtw==:
   dIs9+FAsABuchc4XdJZYyI2zMNpKHB1s4Fee/GGx4jfGIZYIS6UzC8DNESk4ygSgmpz2blpy3I4shU7LMGWAfA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798171792; x=1798776592; i=quwenruo.btrfs@gmx.com;
	bh=WKgzCk1Joe3RBKwLZPpOxAVbx/k2SME+YOdFOcUIr60=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=TxG8VDTwTkp4a1w4b9UP/UiMgLkkvGhgHm0y4ab94CNfd+s6yifivjeTbViInkqm
	 ipN7M6xvM9aXke1MIf+khymwZB9VCI+LDUR9gzQda9L/NslvNt0ebOI7nwkCpWC3U
	 zEOzex5gc+SwXF6qU0gUmACqBOwTshzt1o7FCbSd2BhN9DctuR0uXMfM2b4qnJ18U
	 er7IE2hz0Sn55V8VcoLk1FZP6vb5tI8s4hS6Ianwb2fod7agNbzTHEGc+pVkPsa2V
	 qE4Ya9O9O1w0qS/SUa2QoKuhHuH6Q/USn9ZYe+ZHIrZnc97oOK/QWeFBIG2cBbi9v
	 TZYcg6al2LIe6pmc7A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MYvY8-1xu3fq47Um-00Nya0; Fri, 25
 Dec 2026 05:09:51 +0100
Message-ID: <9625d602-7e20-4f5f-b14e-01a2ae9cbda2@gmx.com>
Date: Fri, 25 Dec 2026 14:39:46 +1030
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
Subject: Re: [PATCH v3 0/3] fs: btrfs: fix symlink target leak and limit
 symlink traversal
To: Daisuke Mizobuchi <mizo@atmark-techno.com>,
 u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
References: <20261225010157.404767-1-mizo@atmark-techno.com>
 <20261225014137.437401-1-mizo@atmark-techno.com>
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
In-Reply-To: <20261225014137.437401-1-mizo@atmark-techno.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:yAOzOW///zWKsDEK8+CWrmGfByJgk2C46foz2wOe/HFYAjO+jf6
 JxyGD1K4LdHDsEAA3BG+facAz0Pk8xj6Y3qa/JF21H+oOjLhAMD/oOJ6nKOxjkisWjCWnPr
 PO4HPMOCmsTlfkHX4QxNGFEonZ5u3HlrHqXmgc1JODMDkXH6Br5lSzkF1u80FBZW0FghXcd
 vfO9SDpMRDxD0cQbLcjnQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:4Dw7my1MB6o=;cvgSdidV57cax3FiPzXH8Dq2Wd2
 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
 6fafTKBd/7OfCMRBRcT9Wkwa



=E5=9C=A8 2026/12/25 12:11, Daisuke Mizobuchi =E5=86=99=E9=81=93:
> This series fixes a memory leak in btrfs_lookup_path() and limits the
> total number of symlinks followed during a single path lookup, matching
> Linux.

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

>=20
> Changes in v3:
> - Patches 1 and 2 are unchanged.
> - Patch 3 removes the wrapper. As Qu suggested, the four callers now
>    pass a local counter by reference to btrfs_lookup_path().
> - Use BTRFS_MAX_SYMLINKS for the common limit of 40.
>=20
> Changes in v2:
> - Add Reviewed-by tags from Qu Wenruo to patches 1 and 2. No code change=
s.
> - Add patch 3 to count symlinks across all path components.
>=20
> Daisuke Mizobuchi (3):
>    fs: btrfs: fix memory leak in btrfs_lookup_path()
>    fs: btrfs: enforce the symlink recursion limit in btrfs_lookup_path()
>    fs: btrfs: limit the total number of symlinks per path lookup
>=20
>   fs/btrfs/btrfs.c | 14 ++++++++++----
>   fs/btrfs/ctree.h |  2 +-
>   fs/btrfs/inode.c |  8 +++++---
>   3 files changed, 16 insertions(+), 8 deletions(-)
>=20

