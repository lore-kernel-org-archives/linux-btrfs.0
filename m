Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982029;
	b=cMg0zLfnaK0BuPZVG8K2bsXzOlI1RfgipbqMsAkT0NndSS7cH3IlimZg/oe7iEjFzm8k
	 II113FiCsmJpBSydrQqJ9gyNjXY1Bnkm4R3mDXRGQT8U+sCOpk8M84iJIrLzspAo/mPne
	 SU04X6zEeSsOOlVpU9/rR1a9AQaJoP3KQdIoz/9ZYIn3ffO/AQt9mp+8liovcZAa7f0hv
	 RSP1CDYyGPve/nE6ijFf5VtMneuj+5yN6Z3RfJy7goljy3gkQVecNXejCJYpU/+I6GxYT
	 LoLemPJ4At/51fglP0/FhLEUcrE18MUJ2tt6Vrexzs067BVYzut9Phw58BPZZAPz2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982029;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=fZUlSYBdLHPYj7nPudk5ZECzO7SX7oeRTc5RNe9bYnc=;
	b=nDvOm987iGRbtt88O4WAEeS40E1HOOpQea7xfYcqRenKm1Ux0jrxX+PX9rP5zXMxlIeF
	 R0vxM4nvr7kHUFjSuv0+ZpumdjcGS854E6x2Yj5OMzCBqSvEM/ml/0moT3uocjaE/aRqX
	 jHBy9UGF5iPGK5gUNePbaXMCCSWtVwHEn7tYzKF7HCbYtPjPPvDbyYrJCHLhK4U+alLMd
	 eOJKTZwL3K7V8/+AcMrHgX54HAG7XjbnpoUoh7gje0H51IZ0poMCw7YprwRYsKxJ7CkFH
	 VSHDL3d86TLLhnVP9RS5dPNmNrSA//hjhp4O15r8QtcYTS2H7n7ESWAwZ8xM6MGOXDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=Dtp6xRhx;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB19F606A334
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 09:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB19F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=Dtp6xRhx
DKIM2-Signature:  i=1; m=1; t=1796982026;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:WyQzQ1FHaWSa3afiUYKlkXjbJfHW
   pneX6sdlj+AcStHRbHLAFY3TSt/EgTkz1N+PdYwY/y9iG1Ea1NiAcJI6YArIPiyH0B9ZpHJT2Ni
   38oxVETc/l/2BMsmHt7oTVkmvMdSNKgXUcfK0Nqye/QHrACy6Li+uYy5Zb0glPrdGNbWRyS4Ntt
   DmRMulI3Bve6ezr9vXbHfchNz77nd7t3b6GoHXWr3mmfEM9eAW/bAkpttYW5o+KThtug8dDG3lW
   H0qWZLomCwaN66JhpfqYnSL6cE4Qvze0g9FfJPT1wglriI7kbn8qZJ2YwAtOWAVClMfYJRl1/xn
   nQuDrbwh5deXOg==;
Message-Instance:  m=1;
 h=sha256:
   LW7TqwNZn/R4H5ke0gz1B/hPXzaTurzEh7z+DbhaVBk=:
   YO4E6Wtrvjpae1enZTZt5pjRb7TP4g370YZ2SBBC9Zg=,
  sha512:
   QERHvZtj46P53twWnQD+wIKQuwVnyI4vVrdvtt5bOCw9PzTGW3M3UzaEkRwI79Ab6q5swK6UBfyuEp3HAH9dZg==:
   ZO8M11EX9z46ovdrz4bS/KpBA7R2QmX2Im/TwI0WCyzxm3eR3ywfU9D23rwsqc3XgDYByTYQfmB2bq4qdG67IQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796982026; x=1797586826; i=quwenruo.btrfs@gmx.com;
	bh=fZUlSYBdLHPYj7nPudk5ZECzO7SX7oeRTc5RNe9bYnc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Dtp6xRhxBLbqBXi/dgbO/Cb1OW/K7dOMHWP2BXp35A7MVm0Hs7RVKLABc10+6GbT
	 VC+0opPXm2WbxLPNZrmcEU9iEioa7V3M3vaVa7mYSyQ0Y2Skh+Twohbd/y3LxRrUE
	 Evnkj159CJUP6o92ogZWVs2NmvwvXihVwnhIzki1elO93cTnpZxCuctiogX0PDYcL
	 d8yY8fw1hRxumcJhrRtcp11W038kmfV1LRWZ8S0YgZc3j3KBNRyLmSeQipzUFGrO0
	 kf57EuQIxKxZ04CpXUO8bScqpDXAnPyqVhEQVqulPcQVtWG7fmB5aydh+YQrnwrp4
	 EDc4uOKO/qxgQ02i/Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MjS9C-1yH6lH38m2-00n3J2; Fri, 11
 Dec 2026 10:40:26 +0100
Message-ID: <dda00dfa-e1c7-4508-82f9-b1ab01876e4a@gmx.com>
Date: Fri, 11 Dec 2026 20:10:20 +1030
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
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
To: dickson.wu@certik.com, stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>,
 linux-btrfs@vger.kernel.org, cassiogabrielcontato@gmail.com,
 Takashi Iwai <tiwai@suse.de>, linux-sound@vger.kernel.org
References: <20261211-btrfs-alsa-61-v1-0-93d2ccb0b18c@certik.com>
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
In-Reply-To: <20261211-btrfs-alsa-61-v1-0-93d2ccb0b18c@certik.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:CxJ/pP074XvBzky65dM5fj8GYC3xs1JcLkOTxh4+tn0KncsJtxg
 bJ7cCvvV+e5rHSTHxJHc4PyciixGBuwwZvhC+owU8egj0yizuWFXRLEXthFMMveifndCb+O
 pfJdbVySAYJaGqRD72ovZvzxYaDR9gjMSkjxmVQx7ng/HUWmlWbIOWGyFe3orJ9uIuLJkUs
 3gmupAxFVgF6L8/DysJvg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:HoNq6afoU0o=;l6yXLtiZwk27lHYHBZI9K8ESNhA
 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



=E5=9C=A8 2026/12/11 20:02, Dickson Wu via B4 Relay =E5=86=99=E9=81=93:
> Two fixes that 6.6.y and newer already carry, both adapted to
> 6.1.y. Each patch notes the difference and the tests that ran on
> v6.1.194.
>=20
> 1. btrfs: ensure no dirty metadata is written back for an fs with
>     errors (CVE-2025-40303)
> 2. ALSA: pcm: oss: Fix setup list UAF on proc write error

Stop mixing two unrelated fixes.

Mixing the two into a series makes no sense.

>=20
> The backport and the test runs were prepared with AI coding tools
> (OpenAI Codex agents, with review by Claude). I went over the result
> before signing off.
>=20
> ---
> C=C3=A1ssio Gabriel (1):
>        ALSA: pcm: oss: Fix setup list UAF on proc write error
>=20
> Qu Wenruo (1):
>        btrfs: ensure no dirty metadata is written back for an fs with er=
rors
>=20
>   fs/btrfs/disk-io.c       |  9 +++++++++
>   sound/core/oss/pcm_oss.c | 21 +++++++++++++--------
>   2 files changed, 22 insertions(+), 8 deletions(-)
> ---
> base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
> change-id: 20261211-btrfs-alsa-61-5a884b304ac3
>=20
> Best regards,
> --
> Dickson Wu <dickson.wu@certik.com>

