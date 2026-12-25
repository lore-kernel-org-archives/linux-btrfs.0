Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241823;
	b=WYYkHQGmE6H/3gFQNrNqEYzyFCcutTV3szkeObfe5l0Q992f1UIvtutzExPgHMthsU5q
	 VcEsCUWAsqNLBezuUuAfKIfRWr55ccXBS9zH7/gM72TRUcLy3tRKHdtnT4lQF6ien1tvl
	 S39zym05ESltz0xBjXMpjGulaNf+y04tkTPWzLFlbJ2S7pYJJ5T2sK/o0N6FD10K9MvwL
	 RSLTVTrJICyP+mOqU5gSupzmK1P7u/r9XtAOtTEMocxJTZ2WarAU6gw2Erc0fLVi//GUe
	 r/D2NAxKvwxT3Gs1ASmGQ/7/UgQ83MRFlufmGnFkgTlGtdya8K/XmN0KbeERfMV70gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241823;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=lTqWvNcs6OdaHK44yNCJ5wWUu7ylXCM3VAtezJLyukk=;
	b=pZhwLmOzB/Gtmtn3S5d3k5pFcjpevRDuvX4YXdq+IwX5Qrr6IwufQR6LpDPQ0Orz8UeA
	 HXKdiAcxE/P1MesGJoIcP7YTHkwrT6xL9+xcbfpRUajTr5X/KU9bpfkGrumXQJBVvLQfA
	 7FvcPIfG2+ZRWM7R6/A07wtiVxK3bRMtRocoRvteWICAa+e0tWetw6zN2gaZUn5NHjd60
	 zjCBZCe1De468s8SPpq5b5P56XjCrrGMDoRBLQYJg/WS54moYaGj71GmG3V19a74r/XJA
	 QI93Vf0/QDmEl1UURi5+AwgeuEnIQ8WukqRvSC4ie1I4a4SgIkGHoA73EZbYIlCnMWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=SUOBQ76L;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6E5606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 23:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=SUOBQ76L
DKIM2-Signature:  i=1; m=1; t=1798241820;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:H2WxY4BsEaDkX3+IigK3slMjwcSd
   V8W+0lBngRTBTy/D3VxGW+EY912B1yZxWBtQ+lemjk7g3pycVF+Wrlvu11eqrpvoZP+2LAuguKe
   cuzb24ytA9fbVfEsFaLI+00jU3iK0CtDu/JRVQcooJ8RQWdCd3DQ3HznSao5iK9nYLtS8NvKUZZ
   3xuDCrYX46SjLNDiMp2sueTm+fMJiEe8iVdQbQT34jjrJ1YSGuAjd8sGXZA7RFLEJI/chnHGSxP
   /QUWSLbOd95tTxjUYJ3i9dMYiPJyEGkjh791+tOiCasML+or9hZPWL+Pmp5479cNCW0mMi2xyzU
   5tOrLHU1ZC5Biw==;
Message-Instance:  m=1;
 h=sha256:
   Gwb3kxaHgvNvMbPhFQfODsphFuoLuZCLNRqDM9iiMjA=:
   lTqWvNcs6OdaHK44yNCJ5wWUu7ylXCM3VAtezJLyukk=,
  sha512:
   vp5zOpc0XPkboIU2P/wS/eb/0NxCZzcu/2973zIBVHzZd30G0Wa2cMNrVRuzkGXc182ZjgVoY1T4acupZ0r9NQ==:
   1Shhq9NPvKSLzwVnnJWpwPO+OnNh6gBhmw2OQA744UZmIALmTF4SeaKjSTn1id7H4vuJlMxZHVujQllhDnu4ng==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798241819; x=1798846619; i=quwenruo.btrfs@gmx.com;
	bh=lTqWvNcs6OdaHK44yNCJ5wWUu7ylXCM3VAtezJLyukk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=SUOBQ76LQh2P7Efuq9lf9RRAosYHmepxJ1d7rkFK4Sv7L/G0sGD2RlhXB0cJJ1k7
	 bi15o5kz/onRn0Lmvsxd2wfGfNRyVT52Whvtx7+LfUrK+M/ODPWXg/cIgNxrAVmhU
	 9f8WRg/jHwT1Emr64e60pefgDm51mzWIarZffSujLzbU89xLRDMiSY+ck2qAGk9Qq
	 uv7r0i3qUTxFfM5kk6InEOBFaHuSOoKYzjI/uvri2TUy+mADtHsoMA3J7uvWtQor6
	 mQBFUlfaEl5QN2x8778J/8uAxcrO/5Kxvgi/Ayp5jitkKAyvHMLgu5w1B38evtPLP
	 H2E2kd7LLG6kp4LpvA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MpUYu-1y8XFW1AZY-00mPFq; Sat, 26
 Dec 2026 00:36:59 +0100
Message-ID: <9b24a698-3021-4075-ad13-b51ad81da923@gmx.com>
Date: Sat, 26 Dec 2026 10:06:55 +1030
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
Subject: Re: [PATCH 3/3] btrfs: scrub: do not write P/Q in a read-only scrub
To: Christoph Berliner <caberliner@gmail.com>, Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
References: <de56a40f-14a2-4bf4-b963-80e42c07399a@suse.com>
 <20261225214659.298862-1-caberliner@gmail.com>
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
In-Reply-To: <20261225214659.298862-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:9GxwaPvQMsrE/7flqpcGcCKzcN7x8Ur5q66vJwEqSg6wGRXUXgE
 Fg9jGi7dQnYjiv3r0TRwU8klpeFLeYf+TKiUv+R4jRAp+Vb/uFEiX0ealEUHnyvH0uuz1vc
 Iyu7bOhf16tkukcQ0/vFsxkGjIflWr7+4H1929QKEDAkOgkCMH37RLmVMaZm6JjRGyL4vYz
 gV+XZyaQn3+gvubcinyHQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:DaJYDqjIfw4=;nyoDc9oGIxd4WlblNRuznpuWS1+
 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



=E5=9C=A8 2026/12/26 08:16, Christoph Berliner =E5=86=99=E9=81=93:
> On Sat, 26 Dec 2026, Qu Wenruo wrote:
>> But still it's very confusing. Can we just return 0 instead?
>>
>> Otherwise it looks good me.
>=20
> Yes, but a plain return 0 hangs: scrub_rbio() waits for io_done if
> finish_parity_scrub() returns 0, and without submit_write_bios() nothing
> completes it.

OK, my bad, then this version should be fine.

No need to change this one now.

Thanks,
Qu

>=20
> In v2 I will move that wait into finish_parity_scrub(), right after
> submit_write_bios(). Then the read-only case can simply return 0.
>=20
> I will also drop patch 1 in v2.
>=20
> Thanks,
> Christoph

