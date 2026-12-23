Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013601;
	b=mMJMCFBvNyKcfTmDCYKoloffpnhHrjFq/MCoDcgWAv2WL+13jzuffnxWsgOSfPU7ozub
	 g4iDlRo7fIWd+Jej+5X7J2nWHP6ZyNYn3cpllag9d6cC6v2Vt59ds+Ld35Uu7fumucA6S
	 gVsC8jp/pj2SbYPUJsULduH7hMcKRuOIm3O516pHPcBVFCbuzPRg4uzbEr9f6kTlgA1S8
	 rMUSUzZu1LE6nvnEIZt3rV87tkcu0nrILAp1Xj5vQGa7tyH3n/IcWtNi5Bh/yhhhH7U8J
	 7w7FLW5yrPpSsgVpgxGzWw8mrf+vpXW9qvQoU3Xxv1GlfQsG6Yzhi30Hy5Z8nUgEZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013601;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=JYI1QptuYr/DqDO2VvZ135H73xrM0jmHanwn2CoF63w=;
	b=F0t4KmrRg9KIng7OFRqwDcBJNFSuR/tmHvfmelOVVRFa/jnEZYHtifccF36HryA1Dpqs
	 5NndvQyKcWHOXM9LQEkKp4l7tZk5EBrm6GH39bqDPBxIQb2UMMnVhj7ux9Uz5Vq9QiS+A
	 liFM79KnQ6w7Ps70LrPFXLwQg9aGXHIxLENC46zeys0TIWK4qSov1O2g+Cn2DChE1WCCb
	 wxf7GwR1WuZ5fcj3LAMGlpPqwCoEpGuIjjWgjTMrALSNJX1y2VGQGmQ+jA3RVo5N65g62
	 7QW+IpkROc729jgs2brjEwEt56vzCseE4Z8DTAPrD/a4dI1kY2G1QSDTYIaDNZZ4Ilw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=fmKh2rgR;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDC0606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 08:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCDC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=fmKh2rgR
DKIM2-Signature:  i=1; m=1; t=1798013597;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:YTAIYt9M4d2cZb9SYYf7e9NrRtEF
   CVBaaHlvsabA27B0PPRKvrQ8EzFJQqdjGucKwOFIxaoZv9OU86eri0sk/D8AIAuWW+3UuVG5qJl
   +vcASph7mm44x0Oq5TTPrgfohH1QwiFLBtPvquT1ppk5nFDR9IXqA3DEzFKr/+sTESCHdAy0twY
   lyisQlF1KPhWvk/b9YEQiyeymkxZdT1lk1siP4aQzfWSU1Plzod1eC2lwM5Qa6WhVZfalk2VUI/
   M1K0ecDia3LYMHwuhdLs4+LJCyBT8CMj00cPYj93S4zhSUOW5j5qCjFgrz1Y8V66KZHbtk77emw
   gPev/ATtZ+IIAQ==;
Message-Instance:  m=1;
 h=sha256:
   /ZEDklDCNFtuJJbaqLBHRYmWXxQkk+HoDbkYsrc3Gfw=:
   JYI1QptuYr/DqDO2VvZ135H73xrM0jmHanwn2CoF63w=,
  sha512:
   1H4XvEl98yRVYx0nPp6dUjUUv/8nVIKf9z0rGP7jRKPXK16EassHAHY9PxKvkwx7w2IPbLD31p0NEe2ES8/vtg==:
   i7HzECFdpsFQ3VoRuTWLkrLZRXJW3eFXzcWf2b+cybOCprwCJaGxkrHtb0QjbVdWen6e2vR7hgTK2QcP3byAAg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798013597; x=1798618397; i=quwenruo.btrfs@gmx.com;
	bh=JYI1QptuYr/DqDO2VvZ135H73xrM0jmHanwn2CoF63w=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=fmKh2rgR+eaLogTDJFSK4D5gbeuE1NgMGy6piNhcB/B9w32CsYdxrzwliKvrMzEO
	 MCfwmGYTEiN0ajBL2WSUyOkOYQCRjyJnuxXuEikPa4cy4gpsIqlfL9h8ARcaKLbh0
	 cY+QaSCX5d8Gm/zVayF1rlMd4COmqVjGf9Zgo/3GhNlMpk8HXffpl0rDBn7Je/T9C
	 iHDz6sS6EHgwM2A+ja5cIKIZeYReu01ILEHhJm8/aGFZT4hBJu7vV1VkEB1tQmMFL
	 VP6NEp9VWNvnSn5i5w3g8+geN0Wv6L4DQbay9Kd+zf7u82OmS+u4oG+wxpCt20VXk
	 citfJPEouLP2+3Ywcw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MXp9i-1xsVtp0ELk-00WuDA; Wed, 23
 Dec 2026 09:13:17 +0100
Message-ID: <82ede8ee-dc3b-4546-ae13-36a4574c56db@gmx.com>
Date: Wed, 23 Dec 2026 18:43:13 +1030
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
Subject: Re: [PATCH] btrfs: scrub: copy free sectors of raid56 data stripes on
 dev-replace
To: torstein <torsteine@gmail.com>, Qu Wenruo <wqu@suse.com>,
 Torstein Eide <torsteine+linux@gmail.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, Christoph Berliner <caberliner@gmail.com>
References: <20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com>
 <61e37b3d-6ced-4f7f-abcb-47d61320d71f@suse.com>
 <49fc961c-faa0-4b84-b4a0-33119ef9a00b@gmail.com>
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
In-Reply-To: <49fc961c-faa0-4b84-b4a0-33119ef9a00b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:cDooRxekqJmrcYDS9PLpAbTbbB3sbeClL172EtUuBinbJjOnAjI
 Izn+ATEUfMhBXn2f3NWI4OHHZKMPyMsEup3IqD1ssPjgZRDIIFypjo5ixD6DEIps1+MFhd1
 oD745LQZ7kOs4z8hiAga6LL2D7E1Blrku82d3CGV88mdwhKt63susxwAEeHvlw+NKSAdH2e
 kJzl/p0nzBshchgMc68Qw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:jz4dOJiMMc8=;sHktCPYbTU3Pa9mFowB4/ywfC+4
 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
 daPzMD62K1yfjqC



=E5=9C=A8 2026/12/23 18:15, torstein =E5=86=99=E9=81=93:
>=20
> Den 22.12.2026 21:41, skrev Qu Wenruo:
>>
>>
>> =E5=9C=A8 2026/12/22 06:30, Torstein Eide =E5=86=99=E9=81=93:
>>> Dev-replace copies only the sectors of a RAID56 data stripe that are
>>> covered by an extent. A data stripe without any extent is not copied
>>> at all. But P/Q on the other devices cover every sector of the full
>>> stripe, the free ones too.
>>>
>>> After the replace, the free sectors on the target do not hold what the
>>> source held, and P/Q no longer match the data. When another device is
>>> lost later, its rebuild uses the stale sectors of the target, and live
>>> data in the same rows is rebuilt wrong.
>>>
>>> For a dev-replace of a RAID56 chunk, copy the whole data stripe when
>>> any data stripe of its full stripe has an extent. A sector without an
>>> extent is written when it read without an IO error. A full stripe
>>> without any extent is still skipped, as its P/Q protect no data.
>>>
>>> The cost is the read and write of the free sectors of full stripes
>>> that hold data. On a raid5 test that fills three devices, deletes thre=
e
>>> of every four files and replaces devid 1, 8 of 213 full stripes with
>>> extents had a wrong P before this change, and none after it. The write=
s
>>> to the target grew from 12 MiB to 13 MiB.
>>>
>>> Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
>>> Reported-by: Christoph Berliner <caberliner@gmail.com>
>>> Closes: https://lore.kernel.org/r/20261220181209.1017054-1-=20
>>> caberliner@gmail.com/
>>> Assisted-by: Claude:claude-opus-5-5
>>> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
>>
>> You should check Sashiko before sending future fixes.

I'm asking this because I see your new patches before addressing the=20
previous Sashiko review.

So I guess you are not aware of the Sashiko review in the first place.

Unlike other subsystems, we have not yet enabled email based review reply.

>>
>> In fact, your patch has several critical bugs, that can lead to data=20
>> corruption:
>> https://sashiko.dev/#/patchset/20261221-btrfs-raid56-replace-parity-=20
>> v1-1-9563bb1bf000@gmail.com
>>
> My fault. I assumed the public Sashiko review was the wanted workflow,=
=20
> similar to review bots on GitHub. I have now set up Sashiko locally and=
=20
> will run it before I send a patch. I will do a V2

Local Sashiko is not that simple to setup and it consumes tokens like craz=
y.

You're fine to just fix and resend. A lot of developers are doing that too=
.

But if after more and more revisions the fix just goes back-and-forth,=20
sometimes I'd suggest to re-consider the approach.


The real important point is, don't send-and-forget, human reviewers are=20
not always going to reply unless it can pass Sashiko first.

And Sashiko is not always correct either, in that case you may also want=
=20
to reply to defend the patch against sashiko.
