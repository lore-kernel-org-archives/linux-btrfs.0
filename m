Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149105;
	b=oKtOB5gkSjaHZ6953HR51DVwaEKzfNcz+xHfoB09l9+gfUDhbka8c9T3791eY6FmIkpi
	 57cJTf1rwTCn0Z2UfyzD0nPBSBySwWvIf6ah9FpKcpFQu4TIfU7xNszzoB8hcvAWsdDRX
	 8haQ92g5EGHBUZHC0dLCAIcgveg+52mV2JvEl44GYv0q5FQsL9LnsA9Ni2M6twrezcfxL
	 QMHx3i8TzCcPbBRr9DJ4BFuDvZ0ASsYNN/LHbERHtpOyePl9cTHLWK3emu01S6q3OI6/X
	 WtaDxGAYVAaUFqV/x24rJSiWic5ES27fJhWgf/+8LJAYEfU0CTarlfgGdXCN9npCPYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149105;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=vKdV7IH8PFl5/BX8dBVgzoLa/hq67+RMJ4Qc1Fns5dc=;
	b=Z4FSJeRvmxKYmk/UciGioseSWSkGbz4Q3e9XM3BaByBNRy+aHesYHdEvN9T9WMkpYpKI
	 dkCj4Fla7OwwzhVnyIGLi9NVJHrzD0nN4074ltJyN7fu5xlg84ETCJ9wffSVwtXuJlUbO
	 35mH7w5DfMvr0826ZQz/to96c2bb30WVF8htuw6/HlQ7BE55Y6+DgR0YjYFoep/0xiWFo
	 1N4/xj9aBuefRMB5z1rgxzM1CWxeZRgehfJbliXXT67n/HyFwWa7wmpWjKuLmEwKSATKQ
	 9Zz0GnQ2oifaHlf+VWTroA1rd21hZhiKS9gLHpOKC1MM/ZKPNH8kD2uJH/QK9cCLiMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=EABWXLdh;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D20A606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 21:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D20A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=EABWXLdh
DKIM2-Signature:  i=1; m=1; t=1798149102;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:sy2gPc+mKtu2X19q2+zWqhWV6VlJ
   K2TUpmN+pptgDbHxqcAy8M7L3rCWC+LJIu5pEUM4SzIFlxM/fPHdaUeXhK5JbE0LvfgMNPd1N3O
   ugcEaoPW/k3o46yZtepJ5ZAnbaVAuxPeny4f9PfXVQ3mrtENmVYvkoC80cQR/9Jzm82eX0KC/0k
   Dlan9hvlxt20Nii7XGgS36CnR5wbKmnbrFQCefFQ8p4LD0Gz6PPpoKUrYNo3s7+gxHw4/DslQyA
   5FpiYqCw4yp5v/JTG0EpH0V//gEawUsGArm4YCaakqFUBOssOvLtU0WAqGc07vsDEHM+/jLeeka
   FeeJrLVRr3dKpw==;
Message-Instance:  m=1;
 h=sha256:
   8pKGvRJsp6IJPjElK3FIT5OukuQ8UpEYnd+0ySwnXvI=:
   vKdV7IH8PFl5/BX8dBVgzoLa/hq67+RMJ4Qc1Fns5dc=,
  sha512:
   uSABPW6Unp2fSf212DWB6z3z/lgOHRex1Rb5DXuEEd46QICr8gjsWhixnjDkMmp+Udbxr+eXe0eRKTflqg7uHQ==:
   3Ew0hHwKB28ludugPSpEPfm/uUb8W3Y1xefhbU9zOwqJwHCX51gmMyM3yNKrOy/zfEoN46GxKTRxAkSgPIj3ng==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798149099; x=1798753899; i=quwenruo.btrfs@gmx.com;
	bh=vKdV7IH8PFl5/BX8dBVgzoLa/hq67+RMJ4Qc1Fns5dc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=EABWXLdh+A0sS0TJHFy8ZaME276xRuTSMiBfcBtVWCwSK0R/tUzB2yZJvo+GALxN
	 ki4jgkErc3r2ykAGXXCj4oPpkYQRu6Pgnmd+sz3Z62Kxw8cj3D2iWW1Jy+2PDbxH6
	 uzG5vxYnYQiJUr+jxBdQW6StP18nIQcmS4ZBk27NXr93mXO/9vjNugLQm4J/1FTVL
	 psZStewLwG//tePIwvn4lIwe59/qLWIcQ0GULCD/k/baBudoS37+ixpvUXoCBNKqY
	 lj2vb6XWoSD9Bji73pwouDNvAnLSOyLXqPNoWLQkfJV88l8NEHRfTZMtqo6L4BFfr
	 XPbA/zHLRNDmPIBefA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1M1Ygt-1xevi72VuF-00C9oo; Thu, 24
 Dec 2026 22:51:37 +0100
Message-ID: <4146706f-1023-467c-a35a-336bdf672238@gmx.com>
Date: Fri, 25 Dec 2026 08:21:32 +1030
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
To: torsteine+linux@gmail.com, fstests@vger.kernel.org,
 Christoph Berliner <caberliner@gmail.com>
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
 <e77b24e2-1936-4162-b431-e6cca568d89b@gmx.com>
 <bf779328-24c8-4070-8f8b-a6bf0ed55c65@gmail.com>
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
In-Reply-To: <bf779328-24c8-4070-8f8b-a6bf0ed55c65@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:jby5Nl+rPeQJUG030Ei5t218dF4rOKUVGTanDjyEEY6bAgsE8Ky
 QXWCiqLqkHRnNzRR5yhhyIsgTBSrzrWl9fVkt9J+QRn+qYu43bSsAokbF5lq750K476rJKx
 dhy9bs/AGxBj/IZH37G2gpPVRe9iD4or0TajE29ZgEM88hgHgFjNl59EMCbYVG/4gyadlwj
 2674xuB2vQpEr8j08kT+Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Tv7gf5X1J7w=;DQw3wQGJ5CLvEMp5/W+G2ZV1emP
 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



=E5=9C=A8 2026/12/25 08:19, Torstein Eide =E5=86=99=E9=81=93:
> Den 24.12.2026 22:45, skrev Qu Wenruo:
>>
>>
>> =E5=9C=A8 2026/12/25 00:00, Torstein Eide =E5=86=99=E9=81=93:
>>> After a device replace of RAID5/6, P/Q can be wrong for the new device=
.
>>> Nothing reports it. The loss is only seen when other devices fail late=
r.
>>>
>>> These tests read the files with devices missing, and not after a scrub=
,
>>> because a scrub repairs P/Q and hides the problem.
>>>
>>> 373-376 fail on btrfs for-next. They need the next version (v3) of thi=
s
>>> kernel series, which I will send after these tests. v2 is here:
>>> https://lore.kernel.org/r/20261223-btrfs-raid56-replace-parity-v2-0-=
=20
>>> d994f401eff9@gmail.com/
>>>
>>> 377 is different. It passes on for-next and fails with v3. If the old
>>> device has silent corruption in a file without csums, "replace -r" put=
s
>>> good data on the new device, and a later write then copies the bad dat=
a
>>> over it. There is no fix yet. The last patch can be left out until the=
n.
>>>
>>> Christoph sent two RAID5 tests for the same kernel series:
>>> https://lore.kernel.org/fstests/20261224115438.876450-1-=20
>>> caberliner@gmail.com/
>>>
>>> This series does not depend on them. It adds RAID6, "replace -r", a
>>> canceled replace and an old device with read errors. The test numbers
>>> start at 373 because Christoph's tests use 371 and 372.
>>
>> Can you coordinate the test cases?
>>
>> You two have very different styles, but the test target are very simila=
r.
>>
>> Furthermore, as I mentioned in one of the review, I'd prefer more=20
>> deterministic and minimal designs, like the existing RAID56 repair=20
>> tests that has everything done inside one full stripe.
>>
>> I know some will not fit, e.g. canceled replace, but most of your=20
>> fixes should be detected by those pre-determined layouts.
>>
>> Thanks,
>> Qu
>>
>>>
>>> Tested in a VM on btrfs for-next (67ba1c63e68b) with and without v3.
>>>
>>> ---
>>> Torstein Eide (6):
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 common/btrfs: add helpers for RAI=
D5/6 device replace tests
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 btrfs: test RAID6 P/Q after a dev=
ice replace
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 btrfs: test writes to RAID6 durin=
g a device replace
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 btrfs: test writes during replace=
 -r with preallocated sectors
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 btrfs: test a RAID5/6 device repl=
ace with an unreadable source
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 btrfs: test writes during replace=
 -r with a corrupt source
>>>
>>> =C2=A0 common/btrfs=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 =
97 ++++++++++++++++++++++++++++++++++
>>> =C2=A0 tests/btrfs/373=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 84 ++++++++++++=
++++++++++++++++++
>>> =C2=A0 tests/btrfs/373.out |=C2=A0=C2=A0 2 +
>>> =C2=A0 tests/btrfs/374=C2=A0=C2=A0=C2=A0=C2=A0 | 111 +++++++++++++++++=
++++++++++++++++++++++
>>> =C2=A0 tests/btrfs/374.out |=C2=A0=C2=A0 2 +
>>> =C2=A0 tests/btrfs/375=C2=A0=C2=A0=C2=A0=C2=A0 | 147 +++++++++++++++++=
++++++++++++++++++++++++=20
>>> + ++++++++++
>>> =C2=A0 tests/btrfs/375.out |=C2=A0=C2=A0 2 +
>>> =C2=A0 tests/btrfs/376=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 99 ++++++++++++=
+++++++++++++++++++++++
>>> =C2=A0 tests/btrfs/376.out |=C2=A0=C2=A0 2 +
>>> =C2=A0 tests/btrfs/377=C2=A0=C2=A0=C2=A0=C2=A0 | 133 +++++++++++++++++=
++++++++++++++++++++++++=20
>>> + +++++
>>> =C2=A0 tests/btrfs/377.out |=C2=A0=C2=A0 2 +
>>> =C2=A0 11 files changed, 681 insertions(+)
>>> ---
>>> base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
>>> change-id: 20261224-btrfs-raid56-replace-tests-976238acc634
>>>
>>> Best regards,
>>> --=20
>>> Torstein Eide <torsteine+linux@gmail.com>
>>
> I will take and mail Christoph Berliner <caberliner@gmail.com> dirrectly=
=20
> and coordinate. before sending a v2.

And better after all the involved patches merged to for-next branch.

The fixes and test cases are not small, it's better for us to focus on=20
one the fix first.
