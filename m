Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417311;
	b=yaZ6iO4lkumy6twVqgT6iYNksUzU7CU0aU360np9ph6aYrWNS+qiIIxuGEE1Z3FaOahP
	 uW90LPtFfz7WHGPoATWuyORCNH0ujgacz51o57wtaIxlV+zzkWq4sK0Jkz4fZMBsB7M8B
	 rMjQzZX3yTmwHiLFBS8oTaGQ62+06fvPUrfnC/HsgbjnNoOFq2hZ/QtzOPj1VTxIv+FfN
	 /Xnaieo34lL4AnQRNM5JxuyTOYGBreDQjmxKTl02oHw6LESz2rL73PhqAZwwrYtrAart2
	 f2McytDYenNBOUG8Xj+22dOT+rsMvygv9PYZtG3MHXEl8390fCK4tdOGjAgS1ir6UrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417311;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Lh2/oOW44EtoNKSZNO0pULrzzAhwAywqdA4wvvZExl4=;
	b=22DIyQkMpRzcj0yHg+GEjSzYWuS/4RjZ/gmHhnQ0La0ItKAy2atDU91BtvHcFFaxfFQt
	 soP1miC0tQy0C1kf0dmoyeAI+8iy9zmHRO3xBQ1RK5+znHFpsJ/lleXFV2ylD0rMLsIRb
	 a4Sz7q9XbYxYFX7jbV+Qef3qjmgGHQ9i/TeQqKrdIaXXI5NqAQ48OoGbTckwIE2M/QdXV
	 7bpWGelw0ocExMWidqXhtYHtPexYTqG0F9SiUeKivQcqhXPtIWAG/O4JLaKnzjv0WOt/F
	 weun6fjw0Z8dMeHXehi758H7grHJss47jtE23flQkzhNE60HhMI6tqJzF8rPhHvJXmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b="jq/mz+zC";
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4AD606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 20:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA4AD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=jq/mz+zC
DKIM2-Signature:  i=1; m=1; t=1796417308;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:ZR6in090ItN2VR7qNpBaa7XGZujq
   9lNIe+hrIpWwVnMnL/BB4BBJ5fQU0X/KLLaZTbiEU/tMOe5tk1AQLoS6gbrXnB9iE61m/X2EhTj
   hJPRtifS3FAIE8PmQGybwo+kD4QLlZKbjLiZ1Ty1xe/MtEdx7a6Iky4h+VjZjJ5+dEHPNuVTDN+
   /HJdXu8fVk+RsetnVf7MHyzlq4xo0OLKQr7dH1Gww7NFuuuH9RVvfD10XdRaJaKTSHppHq7+B7Q
   ljgHXGScl+xVf3uQ1M8DYb8QVxlwQmMWUhRw1obJXR3156JkgEqKUAuNyFYUOVtjGE7HJhqu/dp
   O8o9CRu0vzkHeQ==;
Message-Instance:  m=1;
 h=sha256:
   EJ/Bs+omMX8NTq9/HsziaIwU41zj8FNETM872Ca7VEY=:
   j1raA+R20MclK/laVC74YLEvT5ri7mU3gvDF4MeBLoU=,
  sha512:
   E9Fkl+l5p6Si4ophuV2hMA0bkQkZKWLKAUu+5SaNg1GYVx7mJOXuDCtCNOwQcj3rDE7ix/tJcW3cYX8EpTGsHg==:
   40qpkCu5EUhjLWcMkqtjc1GC6ZGj9CUzqtYtm4RHKeD1F2oeN4vl6+VQmTBTEP9CCioD50pMMKlrzY5Cvin4rQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796417304; x=1797022104; i=quwenruo.btrfs@gmx.com;
	bh=Lh2/oOW44EtoNKSZNO0pULrzzAhwAywqdA4wvvZExl4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=jq/mz+zCYbQdQEwqplfBhbvEgngjy1Gh5Bsgm/Px9uplfiAbM4W/T87fBgBjQWJ7
	 MckbhMm5lO0JS6IFCdRVB4SPVSz3tvNTOGFN8lyu/KAO31/qhGCjai4ISGyqYL1Vv
	 pm+UJLRLmdvajQXonIBM0tM5oQvgJTRQEoqpz6ofu0iMterMHyr/YfpNkPl7nqoqY
	 BMaaa+JfoX6knc/E0fm/O+IF+4HHKnZ0KgkjsOICubtyrqAkGcelIwmnBjA3YUXxl
	 VMGjy04pi7KLHHGWk5dKSvC3Hp+YkurU64rJrc6Ws4CsFelWuT/GUu5OB7cWG1VRM
	 2OQP18LbTD4VKYHQwQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MBDnC-1xl6Gc0zPi-00F5gs; Fri, 04
 Dec 2026 21:48:24 +0100
Message-ID: <d373ce13-c0be-4abe-b69a-b037741bcd62@gmx.com>
Date: Sat, 5 Dec 2026 07:18:20 +1030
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
Subject: Re: [PATCH v2] btrfs: avoid memory allocation in split_item()
To: Filipe Manana <fdmanana@kernel.org>, Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
References: <5f88019f485ed995ddc45d3cf783e7163264e386.1796376015.git.wqu@suse.com>
 <CAL3q7H77So15x-ZHjNkg6b6Z-vr4aUCcRF5tiYmK7hOGOUAxcg@mail.gmail.com>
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
In-Reply-To: <CAL3q7H77So15x-ZHjNkg6b6Z-vr4aUCcRF5tiYmK7hOGOUAxcg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:rwATIfRKvLTGPEfGi6m1N0OcM8ecsk1rPjYJ+0Q3Aef/XikMOxS
 0YGWUrJjfLqRCrkh92/tFaG+jK7MlJd355/gZXiDgtD1Yln0djmEC7F6qN5aiF2sIt8VutI
 CcnW3L2YNpRNquf+pEX32UOyUfImgp/ZC2QFYbbg1K9SIuwg2OHJPVzQ4dO2sHQQbmUZmve
 udLS4ywDiP3FyqrFwdBNQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:cAziGkveE04=;NRERJcte9BhqsQjiXeKYC5Q58+l
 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



=E5=9C=A8 2026/12/4 20:53, Filipe Manana =E5=86=99=E9=81=93:
> On Fri, Dec 4, 2026 at 9:20=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>>
>> split_item() allocates a temporary buffer, as large as the item being
>> split (up to almost a node size), only to rotate the data of the two pa=
rts
>> of the item.
>>
>> That allocation has proved to fail more common than one would assume.
>> Before commit b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree
>> split_item()"), the allocation can fail due to high order allocation fo=
r
>> 64K node size.
>>
>> Even after that commit, it can fail due to pending fatal signals.
>=20
> Well, Sashiko has a point that this is confusing, because we already
> have Boris' patch on for-next which passes __GFP_NOFAIL to kvmalloc(),
> so it can no longer fail due to pending fatal signals.
>=20
> Unless your intention is to replace Boris' patch, which I think is a
> bad idea because that patch is simpler and less risky for backports.

Initially my plan is to replace the NOFAIL patch. As NOFAIL always=20
leaves a bad taste.

But indeed the small NOFAIL fix is more backport friendly.

I'll update the commit message change the words here.

[...]
>>                                   baseline            patched
>> dense  x86_64 (4K ps 4K bs)      1.14                4.31
>> sparse x86_64 (4K ps 4K bs)      2.23                12.1
>>
>> dense  arm64 (64K ps 4K bs)      1.86                2.90
>> sparse arm64 (64K ps 4K bs)      3.05                7.75
>>
>> The cost is there, but still at the lower end of 10us, thus it shouldn'=
t
>> really be obvserable.
>=20
> obvserable -> observable
>=20
> What if MEMSWAP_CHUNK is increased from 32 to some higher value? 40,
> 64, etc. Does it improve significantly?

Initially the value is 16, increasing to 32 did improve the runtime but=20
not too much.

I prefer not to go 64, because that increases the stack usage over 100=20
bytes.

>=20
>>
>> Furthermore, considering that the runtime of split_item() is also
>> depending on the kvmalloc(), the new method should be way more reliable
>> when the system is under high memory pressure.
>=20
> Instead of "way more reliable", it should say just "reliable", since
> it can no longer fail due to lack of memory; otherwise, it gives the
> wrong idea that it can still fail with ENOMEM.

For the "reliable" part I mean the runtime is more deterministic, other=20
than relying on the kvmalloc() NOFAIL retry behavior.

Thanks,
Qu

>=20
> Thanks.
>=20
>>
