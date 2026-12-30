Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675170;
	b=Npp9omRhKsgfT/8YIzW6dwOYz3/kRl10Pdxhkmbb7f78lM2I2CUiSe8DHhwibud0x3RA
	 U6uoa80i6MXgKs9xZmGHREIHuyHWAInYWYmVi/Z533665PloC56kxYJ7WvfAz6u4oclBm
	 IUaDL3b0kRr3XuVB/n25uXU1UbdK8TJ1bYhf2nzdYIqo6d79xyju9fQbNc7fguqk/AXku
	 ZeU+4Ud7x/Kc3BrDzgBoVudxmw50VtcvCq/mLuL4ApLDPdPhvP/mLA68M0xt+7R/HQQEu
	 c37uPufIOpDlJUtZ8mT0T4Ti0b45l+2Kjtvux/i/bWavzdiJOjXDDmuDCxeprk3oMfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675170;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=c0veijn5cv2uy+hvLgmjHLwY79ZAgx+9cAKV62wsrT0=;
	b=Eqa/aVQGgdYoj8e9ARZE6ka2xhas12b2BCPcylNA1xYlWo9A6MwgsUPEbq0kC9zChCzS
	 TAHx0KBHviRlBRMs4kwsbSvffF3n1FsM6WVsjnpkmicNkq9/g18oh63udqaHRPSNBYbmq
	 4MbHS1V6ZWq8Zc9a8wx/Qtwj8M/rKoUleuAMWPNJ4pr81Mozb4jbnn6tYV3FHC6sThLS6
	 EVv8tgqOYxa3u0rnhv50weekcajc+gPI/Wywz5WSrkzGDZO1tiZJQF2rjQq7SWkxWgC0a
	 rNjC1gFZDjZAH1XIt8Vg+jsm7eFqwWEyrVirGfqNF/3/vDVnq8lFcTeplQJWcb7TPQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b="frx/P1AE";
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAF4606A31F
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 23:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=frx/P1AE
DKIM2-Signature:  i=1; m=1; t=1798675167;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:sYmiDrOc3NYc0P+6mepnCDH0NG1i
   g0LYxwJ2kD4dPCY2IaxxDWkvQsID/F3qPyC7gDfuFyvszpSH63NJmah83h8BnHlKvT5ebuzQHfk
   0YiMMpv4Yqc+Up8HkzHDcYhN4BmBXxpvUyR331ZexfjHq6Z0/TK40okvUZo5U2kB1OWnwtBZPdF
   u1cSA3LuOaO3AFbTcbpMnzdHfBDeJj1iZ0+AGZz4gRjM3waok9JY7nEcE34fJnSYzfmNIZNepl7
   S12CGK/IJbKLKofemyJ7YVnSYrsdcYEvsolEP98pPqeEgE2mSQknOyl8jaBZnl8zVJphzT7nkjo
   BdVZmjHEPe3ePA==;
Message-Instance:  m=1;
 h=sha256:
   TEBuiNsf7YJVr9q5pwvYQOhum/kIwaKqRZ+kPlJnEy8=:
   jDIc7V0s2q4dkj2mQeo4wO8gT23PRgZepxiPFBMG8pg=,
  sha512:
   FjlevuG1bPzti2LUulGoGQQbwjxrTy4eo9rbML/jGWGTh8UQzeobqaBSrRe4N1no7vZcGKhbIIqpP3w77kV/cg==:
   A22renphAwBr2I+sNmHW0t6TtgEj635edOzjg/+6+qTr6ht2BJO/EaInyFbC7q8R9B7PM8qhm4lXGO9Lis6NSg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798675167; x=1799279967; i=quwenruo.btrfs@gmx.com;
	bh=c0veijn5cv2uy+hvLgmjHLwY79ZAgx+9cAKV62wsrT0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=frx/P1AEAwFqruPHrOlPPvpETXIPDHFzDdp2tGB3Qn/d6p1BKBTwbhkKoy5xZixk
	 sN4I3qbtkcbsZbMRKW1Iuhrgl+IbdFURwuL+xIWHgKaFm8hO5MtUrSeZmePcift1w
	 z4u9Wwu3rHfSdEn4iskbZhQ+nnirG4vZteVj/+hdqqrGAUjvLjFXgRs9fx51T1vr2
	 aXC16us8QVZtpy27j4ByBxYWe1tdwPENiUgG5Yv0vwAkRkj8of2ULteB5A5CP+DB5
	 UllTrE2NieyGeM2RHm6ilke+CNFjYnqKj3bFIs9qKxVWo5/n3IPRUtXTf6vegZZ0V
	 c0P+G2w4PuHfuy/m7Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MFbW0-1xXWBk1Ya6-00EpA2; Thu, 31
 Dec 2026 00:59:27 +0100
Message-ID: <4da7ac40-1432-4ee9-9cb0-84590ddf8bca@gmx.com>
Date: Thu, 31 Dec 2026 10:29:23 +1030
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
To: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs <linux-btrfs@vger.kernel.org>
References: <20261229125517.90320-1-mc@raidlab.org>
 <26440f8f-415f-4842-8b91-8ad548227d85@gmx.com>
 <r8S6AX8OOI-gzHsydA3x7DlIOyNrwwlGXv61IwGqz0eqcwRxFemXwQK6qHTe6vn1Tn-X9kTm7aIPnokyRnjtIM_HD3bCQywAdRyzNu6Fdig=@raidlab.org>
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
In-Reply-To: <r8S6AX8OOI-gzHsydA3x7DlIOyNrwwlGXv61IwGqz0eqcwRxFemXwQK6qHTe6vn1Tn-X9kTm7aIPnokyRnjtIM_HD3bCQywAdRyzNu6Fdig=@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:98eZS3gZ9uvYTlMZJRIIWdQSsV3qJU3MdJXyeuMC7h/R/duV3An
 +Lk4YqN1+DMSyjLde9vlSM5JudqVKv1ffkyNAxSoV3FRTsPCUHM9gnJ0FGZe7cgV45CnCs0
 TBQ5c16gR/5KbRGr0Ahip8DJsaEDs0cFDQ1XLnmLZBHA1gsJbYKN3qbZJuP3V/NJUB7tUUO
 o6cle1cJntAobQlmcobJQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:9R4OhJ1+Y9w=;BUqQoLmW0qZdefyIc12bbDBaqRH
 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
 G6fzb8ZoFzJSeYX2P3WI0OSN



=E5=9C=A8 2026/12/31 10:24, Miroslav Cimerman =E5=86=99=E9=81=93:
> Hi,
>=20
> Qu Wenruo <quwenruo.btrfs@gmx.com> wrote:
>=20
>> Firstly sashiko is still complaining, and they look valid to me.
>=20
> Yes I know, I have them addressed in v3, I just did not send it yet.
>=20
>> Also I'm wondering why you didn't go a more straightforward solution, b=
y
>> just validating the log tree bytenr from every super block.
>>
>> By that, we can locate the device with the newest non-zero tree log, an=
d
>> rely that tree log instead.
>=20
> That wouldn't be enough. It would work only if just one device had a log
> root. If a device missed a later, e.g. a second fsync, each superblock
> would have a log root:
>=20
> 		disk0			disk1
> commit 42	gen 42, log 0		gen 42, log 0
> fsync A		gen 42, log A		gen 42, log A
> fsync B		write FAILS		gen 42, log B
> power cut
> 		gen 42, log A		gen 42, log B
>=20
> If the mount uses log A of disk0, data that fsync B confirmed are lost.
>=20
> There is no reliable way to check which of log A and log B is newer,
> bytenr of log A can be higher than log B, because the free space where B
> is put could be on lower address than root of A. Checking inside the
> tree does not always help. It can happen that log trees differ only in
> the data and addresses.
>=20
>> Furthermore, if there are corruption/crafted super blocks, and their
>> tree log don't match each other, by doing such check we can reject them
>> and abort the mount.
>=20
> Such a check would reject mounts that are fine today. The log_root can
> differ between superblocks with the same generation even when a basic
> power cut happens during an fsync (without any failed write). The fsync
> had not returned yet, so rejecting the mount in this case would not be
> right.
>=20
>> So is there any special design trade-off let you go this path?
>=20
> The only cost I see is the commit when a device fails or is missing.
> Additionally, older kernels pick the newer generation automatically, so
> that is nice as well. Do you see other trade-offs that I might be
> missing?
>=20
> Are you okay with this approach? Just want to make sure before I send
> v3.

OK, that looks good to me. The two different fsync case is what I missed.

Although I'm not an expert on log tree, you may still want a proper=20
review from Filipe.

Thanks,
Qu

>=20
> Thanks,
> Miroslav

