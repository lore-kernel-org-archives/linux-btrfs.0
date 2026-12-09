Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803277;
	b=IwkWbgYXPl5bOGoZeGixfvs3oBqc36dx3oUp4rkE40Jak433u6EL62xyJpEfL9MA1xYm
	 fqFTfZkSVL4rKcTeWE1gSYPcmlKBpeczUfsu/X7qOWfG3UKeLQFFGnfzUV/ZWA6y7D4yS
	 SIAljl1mo3RRbtDZsFDhYqN9ujNoxGEZYwxSEPLgiY8te8jDHrjmJWsEh8l3sTHXf0lhJ
	 mWAo+m7oM3yxk0QW6NqWCRYeVrc7LtlyPGSDfu6g10CZ125vYsAxm6IhKtqUSb47j/Pmp
	 zje9AE6YPXH2EugacNU1bE4+qy7uwT32h68s1+7ces0qXKuVL2d2JQEp45FC+jIN3hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803277;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=evDjajTf/GhSuCqSy9M5kNt2SXh2x2DhNO1RRz2fZ+c=;
	b=39PBgdsP6cP9gU5gkga6mHevNVE4Ki9d7IfwSUGaDA2kNlQMLJfpIqBloRnE6lMFV0qq
	 3ouDN2ycdBchPdheTsQn/XW1VkRUDIXtLQmGzLPfCBpDkwnqhLVpVTK9a/GRNaHT1NxTK
	 gp7JYxls9xCYzrQnkA9MR8HLMjTbvTI5GOz5b6cis7FtCuOZ+Ec7nX1s7llN93Rtu3Sgt
	 x/WuvLhJUKFEIVHzWqst3hVpG+iWij/9PA8OfhQFlqMUOBgMvhXE25yDkaXUobOKJffc9
	 AXso8gT01/J+zs0CXb0qtm3oASdmA8AHnaREf2NNOT8TCZbjIcBoz9g2oQJfs3iaFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=q7bAJmEr;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512E4606A31D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 08:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 512E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=q7bAJmEr
DKIM2-Signature:  i=1; m=1; t=1796803274;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:qNAlO5isL65LRIe+p6PlPLw44q7e
   CKqVc++Cw1JbFcxMGWjoi8grZtjZX/4wqjwBoiEBl2gPd7SD8hNtOZzg9lPb/lpCMTZXjoMXjfM
   Xopr01WwDzM8+68MbcdTYegGj6ibRxFBxBqJAbRbJkvVuELlVabT70P74x9kYZcPmm3FvfoWjDR
   DhgJO3gYXD58nelkorFdkCCcvOD67hA3i80oa+0mMmAWomciQxG9ymkmMKmBmVw7VStpxw5o4mt
   X3gMLZCFomHdBG5eASZu9Lj3ooNGduKlKtW3rh8nvZxOlqRl+y0Q+RYN5z1I/UdOer/Ik7Y1sQN
   fnh1uchauFj6CQ==;
Message-Instance:  m=1;
 h=sha256:
   acpjk0h1hwvroqbIHkgg1dJ/UpCqnkMmoaWMlavaWI8=:
   4xfkzaaDerl/M758FcvxrOuWJgCoSqT8EDfIOfLKvHs=,
  sha512:
   TwR9xyvpYLFmb8E0HY5f96SVTqBAC8wJ1h82/XS+3x/71EolYotlJYAutjPcVLbL07c0sAc32i1KvKz0YIsynw==:
   bneAYVVpR1zZcDzfBDh7TbiN3M4wXpBysJtvQ9b2DJFaHci9aGLF0oBTrDZm7hAhuQBms+S6hH7AIU9MhipDMg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796803274; x=1797408074; i=quwenruo.btrfs@gmx.com;
	bh=evDjajTf/GhSuCqSy9M5kNt2SXh2x2DhNO1RRz2fZ+c=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=q7bAJmErqfXrETbbiCt9zbk5Dvi6DidKO+HRnmDamtCvkxGjunaMIVhT5bXGka99
	 YSzu0v6PK+LExunJiSaCnAD965uJ1Bo2g/Mcs9w9DZhu4bebeawjeCE3VShTL+zuC
	 Oj5flhJwiqvw9NCO2Am1EYphvgKy6eTdCfvIZN+oMtbJutyeLACKuwgrWsbWR4gDK
	 VjPn8rAdfKO2FWM8x5qxuCkgzm9lP/pIkC+uJJN5OSeXRh/Fl2ZrAI14OIxk7a/1F
	 0SDVmk9+S/h6RJlGi/I/CNbrrqcnsy8hUy+GqmUdNOWemFWGrgcMCalQgqss5n98J
	 4bPtOjn0hRsSou/H9g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MV63q-1y3M7T2Vb4-00WXwc; Wed, 09
 Dec 2026 09:01:14 +0100
Message-ID: <d85e530e-8031-4eed-aec6-4910fde64e8c@gmx.com>
Date: Wed, 9 Dec 2026 18:31:11 +1030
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
Subject: Re: [PATCH v2] btrfs: don't clear dio locked bit when releasing folio
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <45501f183616df847c8228b52cf12ef43f6ad0b2.1796754885.git.fdmanana@suse.com>
 <85ac548dde8bb2e117e4544c3e658d2a3648f8fb.1796757701.git.fdmanana@suse.com>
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
In-Reply-To: <85ac548dde8bb2e117e4544c3e658d2a3648f8fb.1796757701.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:KTIcKX/FvLVLviT43HJIckcOlTUXST5Cu2YLRBT7Y6sU/YQ+rxf
 EDUGV68YCtHsNcqv4adJSUflZ1XkJrbo+NZqrs3f3KCmFXRn/+/ZeGo8Xc688+9HDL0iz3h
 OXHLVoxmAE2Ddr27/qGuCUzXVOqV4RwpDUyDL2V3/Oi33iih052dP72XWIu4nP9XYzwnjtb
 aVIHYXyJ6S4R3HKtqL8Pw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:PQ3yx6GUxYw=;VKiVKkJFeJ+l9MKnLJVPrSrAxZo
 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



=E5=9C=A8 2026/12/9 05:53, fdmanana@kernel.org =E5=86=99=E9=81=93:
> From: Filipe Manana <fdmanana@suse.com>
>=20
> Early when a direct IO write starts, at __iomap_dio_rw(), it invalidates
> any pages in the page cache with kiocb_invalidate_pages(). From there we
> end up at btrfs_release_folio() and try_release_extent_state(), where we
> accidentally clear the bit EXTENT_DIO_LOCKED from the inode's iotree for
> the folio's range:
>=20
>    clear_bits =3D ~(EXTENT_LOCKED | EXTENT_NODATASUM | EXTENT_DELALLOC_N=
EW |
>                   EXTENT_CTLBITS | EXTENT_QGROUP_RESERVED |
>                   EXTENT_FINISHING_ORDERED);
>=20
>    ret2 =3D btrfs_clear_extent_bit(tree, start, end, clear_bits,
>                                  &cached_state);
>=20
> That's because we forgot to add EXTENT_DIO_LOCKED to the mask.
>=20
> So we can end up removing EXTENT_DIO_LOCKED set by a concurrent task
> that is doing a direct IO read or a direct IO write and waiting for an
> ordered extent in lock_extent_direct().
>=20
> Also a folio may be released through memory reclaim, so we also end up
> in try_release_extent_state() and clear EXTENT_DIO_LOCKED after being
> set by another task doing direct IO.
>=20
> Fix this by replacing EXTENT_LOCKED with EXTENT_LOCK_BITS, which
> ORs EXTENT_LOCKED with EXTENT_DIO_LOCKED.
>=20
> Fixes: 7e2a59508472 ("btrfs: introduce EXTENT_DIO_LOCKED")
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>=20
> V2: Update changelog, per Sashiko's review.
>=20
>   fs/btrfs/extent_io.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index 892f9a6f35a8..38fc842e5975 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -3038,7 +3038,7 @@ static bool try_release_extent_state(struct extent=
_io_tree *tree,
>   	    !(range_bits & EXTENT_FINISHING_ORDERED))
>   		goto out;
>  =20
> -	clear_bits =3D ~(EXTENT_LOCKED | EXTENT_NODATASUM | EXTENT_DELALLOC_NE=
W |
> +	clear_bits =3D ~(EXTENT_LOCK_BITS | EXTENT_NODATASUM | EXTENT_DELALLOC=
_NEW |
>   		       EXTENT_CTLBITS | EXTENT_QGROUP_RESERVED |
>   		       EXTENT_FINISHING_ORDERED);
>   	/*

