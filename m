Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849521;
	b=CLUJ73kaN+v0oivKyYuXnkfsxnC2QnACQMNmENtDA8FsmB8oF0/EJoZ4wDN+KKt2lJK+
	 eg2r0nwCM2x8p8RbS0rJC5p2PHT5WkIcFAR0G60Ck/knEw2RlR7G7V3kTApkni2EQFaPX
	 koYeaY3bmwvo4CLavNvEJfC9YVoBWchc6E34vIGpagtBKrRKZ1G4jw8fE44MUFmx5KJ2G
	 L1moQhIBK2LLtAdENdlLV9YeuOCauFM52uTUgnx4GoKU5AZRRMZy1n6L/yj8LA83mYDUK
	 mUFQ78rdL7R2eK8CIlRqchXwQWVLAFpUNd1xQLk4/vCTV9TE5OWZU7vqAdeMi8XdWTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849521;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=ayoE91KCUkoGveRV4lIjQdvPrpwD68cKr5H9Ayr24GM=;
	b=fXoO0I/6W2IHtM+/6QyLMVftjOYFC3SZtIWXGpHcqKCLhOt25ul7l73gwidWrzj024IR
	 JN9+YNmJcoWD2pMWyLc2ONFn6bHlV+lmPT0Esy720l1JdANWEwiv5NeEX5OR57/j6R0pd
	 6MbL0lzykXVXKNfl921hj2+46ZCh8t5GoB9j+rPmE/IQ+Z0IOUlzuXpUkZnSjWnhmOxaL
	 JpgPunE4RwQBeZZkksxqVqTc6SaQ9vOpCdSg2YEoOiF8QaI6xyRrfd/iSKRL4NdVxx9nU
	 CBxyKl8eweeNe1kN2WVgRXY96HHDZGbokf5JlyjdMK0Dwivfcj30BAWq1bQqf7Xn6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=K+Bod7Th;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B24F606A31A
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 20:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B24F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=K+Bod7Th
DKIM2-Signature:  i=1; m=1; t=1796849518;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:scZyg7UlsInLmULQjaYugYJ4bYiG
   q7NNnQRiZIFKH2YIcTqlBxAlpSrLXe1n27h1eV7Foo1u4JBfli0daYadEOrLb/fpMeU5UbOH0t9
   2X+HWKkgwUglK/FKtEN4Zjikyd8BskMFJBf70GqS3DAQTmODujxgaXCo8gqyAArl2n52hSTRepv
   u6aXa/yuzdb1nHVGfi8OlbAnUnsF0hBZdDdoEXhov2ggTRFtV77aY8xQwdFYQPPWpq9Bu3R9EP8
   ZzUeWOH1nXro5QeNvGTrvvew5OaVjbA9+S3g82roATMfuTG/NcAlqVaYQqD5ofwp5/cwYACmc7X
   nGGeS1KwFBGNKQ==;
Message-Instance:  m=1;
 h=sha256:
   eLeW6tMV2DUy6hfRx3f2VBoQoTrV78+T7lQhoukPe4Y=:
   mSrmocVwdm1cfIGLm9+eIBTx41fzZ5TALBmVzY8Idu8=,
  sha512:
   icTTgbdSHD0jMvZ2WUoT/NlH5HvHQ0vvoXMtsdt+oKNF8/ZNz9xjZKJBHEg7JQjxH70/VM49/NASaAr1Ptolaw==:
   l8daEQyuPVE1WRn+BDoHEt+wvLaqL3ektJ15dPVZlgKAyNZH7IhDk1pCeaFWSB4Wrnn4h22Woiztt2XKsT+8aQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796849514; x=1797454314; i=quwenruo.btrfs@gmx.com;
	bh=ayoE91KCUkoGveRV4lIjQdvPrpwD68cKr5H9Ayr24GM=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=K+Bod7Th4PurKd/3uy+zshBkvU3lQmvm3J7p5JPTED2BWnVewzuFbkNsMb2+JVS4
	 guCvSZd9bN56BW9Dh04AX6E0N8A2PTLzh8MkGjJ/v3qaLAm4fSD2BlCykmwHbpihJ
	 Bc9eZBHuoB2K9aTenruvHv5LNzrILjniDr4iq5aNCAxfV651yExOPSEfDcz1tG41e
	 FbzK4VsyJI11icSMuxT/DeF29nLF4em3SJgyRAKfvL/Zgsbcs9jn14wAXMTSocibV
	 SFaaUfwPNBQNOSDv2YeWBcQDKRZQYF1FKMvjavb8qRxcBRKvW6+YHGJV8Jm2PepJE
	 2IXiCyERGEedSENaLA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1M8QS8-1xWynR2ot6-0002q4; Wed, 09
 Dec 2026 21:51:54 +0100
Message-ID: <ecc78046-b033-48d7-9765-b0da85037e9c@gmx.com>
Date: Thu, 10 Dec 2026 07:21:51 +1030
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
Subject: Re: [PATCH] btrfs: fix folio preparation for nowait buffered writes
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <a6b6a0fdc1cc952003a08434cc5b4f2d7254a08f.1796837128.git.fdmanana@suse.com>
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
In-Reply-To: <a6b6a0fdc1cc952003a08434cc5b4f2d7254a08f.1796837128.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:gPDKL2OP1FjPMiOuyFiHvjAnP5K5Y0fqMHlIgUzJ7lWowY8tcu+
 fyQcDKws8nNVu9nIt8mbrCQaLzdc/CtY2UtgZXP+FwGeXdLMahtnCQyqOJxOm4e0wrbwqjW
 TRwyXO+U19ZNQd6rvvU4taLsy5yArWgqmKZeKMK8K5AiqXZtWlYO2rPO7Z3RfbdjAX2FRu9
 7kLG3/ZzEkWjF1UKRGDbg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:gMZFZITjEo0=;i23g6k/V/9GWTPKOLhXW1TrxaMB
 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



=E5=9C=A8 2026/12/10 03:55, fdmanana@kernel.org =E5=86=99=E9=81=93:
> From: Filipe Manana <fdmanana@suse.com>
>=20
> If we have a nowait buffered write, in copy_one_range(), we are always
> passing false as the nowait argument to prepare_one_folio(), instead of
> passing the value of the nowait argument that copy_one_range() receives.
>=20
> Link: https://sashiko.dev/#/bug/linux-ed9e46c8-86f8-4f57-8145-cc36b681d8=
58
> Fixes: 304e45acdb8f ("btrfs: plumb NOWAIT through the write path")
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   fs/btrfs/file.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
> index 7dd2a7c9a471..b01287248919 100644
> --- a/fs/btrfs/file.c
> +++ b/fs/btrfs/file.c
> @@ -1242,7 +1242,7 @@ static int copy_one_range(struct btrfs_inode *inod=
e, struct iov_iter *iter,
>   		return ret;
>   	}
>  =20
> -	ret =3D prepare_one_folio(&inode->vfs_inode, &folio, start, write_byte=
s, false);
> +	ret =3D prepare_one_folio(&inode->vfs_inode, &folio, start, write_byte=
s, nowait);
>   	if (ret) {
>   		btrfs_delalloc_release_extents(inode, reserved_len);
>   		release_space(inode, *data_reserved, reserved_start, reserved_len,

