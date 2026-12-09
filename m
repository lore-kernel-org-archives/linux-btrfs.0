Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849869;
	b=LHIL0VZz01B+SaKWA3Kd3TD1JgCWcJrH7Sp36AOL7w3GDwx9UPYKqiZzKOtmv2Pm8Hqb
	 jZa3vWrS55LlTldv2QoBDRE7+p/fNSQmICZ2ZPIGnHN1Ga/kl3aML1aNMn+Od/Eq5+4Ei
	 l+n4awqLYDb6x33bhfy6PcGMHZpT72oBZI6k222nEi0JU2h6/ski6zRMXQLhGOJFowsgM
	 ZYmwXHwU+pd0PCtL/ZruWP0mtDY9dk0xxZoIMZhbc4Ip3O0Npoty4/PV8QEVplUr+aVUa
	 svH47ratr8xXzMN+A5HJBt7aLGh0gmik9P6JrF8huLoMEE/PUHCWKxeBYbGzdBEEVoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849869;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=UZm+xgjcWov0SV14zvkGfUk+2yqOCtC3++4Miq0Kap8=;
	b=HyI/OLk7gQfizV0CNg1cb06KZ4kr014Zg2SuTYqCZJXAafqdDPtE9rG+t6ijaYyOP0H6
	 Rn5CAYQEeukPIvS9reK90HYjIte80LybWmtpXG9DW3s2ifsCNcO79DGhxRkd+BvULfT7/
	 o/IFk1GADt4lcv908jWq3c5h9NIWHKrjBRvOSHk8v20UNYdJW5s9GT+OLrj45u4w9L4uX
	 pIl1fFoQRn87nY5hhyFajiSG8uGrH42zLPXa4aQSVy3B+52R43sppOzxvX/5LvjgmruEu
	 nRKRsbd29KETz3hsQoBqIhTNAldpSmNqlNw/Cw9ZvdcGAYkFXI2yohKBumk3txhxOMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b="p/sXY+ke";
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383A3606A31A
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 20:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=p/sXY+ke
DKIM2-Signature:  i=1; m=1; t=1796849866;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:lRNz3KX5SOCpTrLrnT4/o6wrvxX2
   VvvPp5jCjHHpdZbDk52y11L/VzxkMIOMuqRgWe+IYBQ+k5pJEovge+1lcoc9itQALWHLoYkP06K
   nFcBA5OqbLIBVKpRo+NmTokY/2F3nyxsreehZ2vx9WvnjJjS3cLRqu7ZX9oOkZAlLxVkeW5SHo7
   jdGBwRXyd2oFxLOAaBiGZEI2f9qy49gkB2mAcH9gd4+1EoyGQdk83hTmOiCG3vhkEzFET7XlY2F
   VdUVY465tSofCEJVkMIzc8IBRHUVa8qity0CeiCmaE6HX/RItqV4EY+WN82zpIzY1X12FvIaVyE
   ITgoSScl8ERpww==;
Message-Instance:  m=1;
 h=sha256:
   iKHCwessDv1eevnQsRJ0IvWO7cTGa8mt6/qDlPQiAw4=:
   jzZkOv7Tw4U9gZ17+IqiZxq60xd5AcjCE66rHZ05GHo=,
  sha512:
   1B6yNLEYNqWGRjLnbqbVfQWMhHCxAh8B+jv/fz/xxwYuq+yfQOFJINSMRKK9wH0VV7EhWK5tvciSIwkquA9+2g==:
   rTzHoXz9u0uV8Y1SHr1YOqDhP5ixZjwIeUriLBx8+8O9mi6IkL+aVpDiGAkyl5nT5oM5uZ6MQrydb2diGYAD3A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796849866; x=1797454666; i=quwenruo.btrfs@gmx.com;
	bh=UZm+xgjcWov0SV14zvkGfUk+2yqOCtC3++4Miq0Kap8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=p/sXY+ke6esr7euv/KyyQS6Qg0AKLKyk0/Ag/9JzlL1GbrrG5ZDfvVmAP92xM+FJ
	 +I7LIsPJWbkxi/5BR3hMJDbKFSbGpvdvAD+GJ38lw2m/TnE8ZjpG1W1aP/IyM4Z9/
	 V6xsE2ufCX3jkRlH6w9DtXkdELQ+esNkAizWi5l/lVqVEIHQFLT5QUBzH2c55MO/H
	 DRv9EPaLsXoo/idnxL2+aQg85ksh0J0EuKkYOz1jFk+o0mKDdQA07c4twVsqNKmpd
	 8xH/X5cqbnEdnufCPvU6+1xxAb3ubZIkpf/CYd9KOKlGRWM4AL2e/7bs8Xqek0Q+a
	 TQaYWbfmQ3niRLG0cQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MA7KU-1xiao72Kza-00Dzsg; Wed, 09
 Dec 2026 21:57:46 +0100
Message-ID: <fcc2fbce-7043-4f3d-9781-b8c09078d574@gmx.com>
Date: Thu, 10 Dec 2026 07:27:43 +1030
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
Subject: Re: [PATCH] btrfs: avoid unnecessary extent state allocation when
 unlocking range
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <adb7a214e1774065fdc6d0a2dbad364fe9bc0069.1796822035.git.fdmanana@suse.com>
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
In-Reply-To: <adb7a214e1774065fdc6d0a2dbad364fe9bc0069.1796822035.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:IXuM0NnfpFarONGZUVHOLTsn5Ih4fVYAbvAhkVzK1S0x42874jQ
 YaGZgUNFrmAFoR4oUY3t2T45f91Gh5MBgiFMLvXuSk4lbFou1jqd6okWbzToKrRPiO/OGae
 4fT5OsXiuZZZit/CFUEAIJXaOft9XVysTgO3bd7aXQi+JfdN9fvKOjWiTjKCMrx0ZZoHq6l
 5uRP9WsUs86ZAXvhwE4VA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:0rJBo1pxlpE=;tUjTk6BX+rEva5mrLFXTgy0GYIi
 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
 nuo=



=E5=9C=A8 2026/12/10 00:02, fdmanana@kernel.org =E5=86=99=E9=81=93:
> From: Filipe Manana <fdmanana@suse.com>
>=20
> When we enter btrfs_clear_extent_bit_changeset() we always preallocate a=
n
> extent state before we lock the iotree and iterate the rbtree, so that w=
e
> have an extent state in case we need to split extent state records in th=
e
> rbtree. While holding the iotree locked, we also try to allocate an exte=
nt
> state, using GFP_ATOMIC, in case we failed to allocate before locking th=
e
> tree or in case we need to split twice an existing extent state record.
>=20
> However if we are unlocking a range (EXTENT_LOCKED or EXTENT_DIO_LOCKED
> bits), we almost always have no need to split, as a caller usually
> unlocks the entire range that it locked before and we never merge extent
> state records that have EXTENT_LOCKED or EXTENT_DIO_LOCKED set. This
> means we basically never need the extent state we preallocate, so we are
> just wasting time allocating it and freeing it, which can add a
> significant overhead in case we are under memory pressure.
>=20
> So stop preallocating in the first iteration in case we are unlocking a
> range. If we end up needing to allocate an extent state record, we just
> try the GFP_ATOMIC allocation and if that fails we do what we did before=
,
> unlock the tree, allocate without GFP_ATOMIC, lock the tree and try agai=
n.
>=20
> Having the need to preallocate when unlocking is extremely rare. For
> example when running the fstests suite, we had 135745721 calls to unlock=
,
> but only 19 of them had the need to split and allocate an extent state
> record - so that's 0.000014%.
>=20
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   fs/btrfs/extent-io-tree.c | 22 +++++++++++++++++++---
>   1 file changed, 19 insertions(+), 3 deletions(-)
>=20
> diff --git a/fs/btrfs/extent-io-tree.c b/fs/btrfs/extent-io-tree.c
> index 992b8b42bdb4..ef9d9680d796 100644
> --- a/fs/btrfs/extent-io-tree.c
> +++ b/fs/btrfs/extent-io-tree.c
> @@ -658,6 +658,7 @@ int btrfs_clear_extent_bit_changeset(struct extent_i=
o_tree *tree, u64 start, u64
>   	u64 last_end;
>   	int ret =3D 0;
>   	bool clear;
> +	bool need_prealloc;
>   	const bool delete =3D (bits & EXTENT_CLEAR_ALL_BITS);
>   	const u32 bits_to_clear =3D (bits & ~EXTENT_CTLBITS);
>   	gfp_t mask;
> @@ -666,6 +667,17 @@ int btrfs_clear_extent_bit_changeset(struct extent_=
io_tree *tree, u64 start, u64
>   	btrfs_debug_check_extent_io_range(tree, start, end);
>   	trace_btrfs_clear_extent_bit(tree, start, end - start + 1, bits);
>  =20
> +	/*
> +	 * When unlocking we should not need to allocate extent states because
> +	 * state records with locking bits are not mergeable so there should b=
e
> +	 * no need to split state records (unless a caller unlocks part of a
> +	 * range it locked before, but that is very rare). So don't waste time
> +	 * trying to allocate before we actually find out we need an extent
> +	 * state record due to a split and we fail to allocate it with
> +	 * alloc_extent_state_atomic().
> +	 */
> +	need_prealloc =3D !(bits & EXTENT_LOCK_BITS);
> +
>   	if (delete)
>   		bits |=3D ~EXTENT_CTLBITS;
>  =20
> @@ -674,7 +686,7 @@ int btrfs_clear_extent_bit_changeset(struct extent_i=
o_tree *tree, u64 start, u64
>  =20
>   	clear =3D (bits & (EXTENT_LOCK_BITS | EXTENT_BOUNDARY));
>   again:
> -	if (!prealloc) {
> +	if (!prealloc && need_prealloc) {
>   		/*
>   		 * Don't care for allocation failure here because we might end
>   		 * up not needing the pre-allocated extent state at all, which
> @@ -779,8 +791,10 @@ int btrfs_clear_extent_bit_changeset(struct extent_=
io_tree *tree, u64 start, u64
>   		}
>  =20
>   		prealloc =3D alloc_extent_state_atomic(prealloc);
> -		if (!prealloc)
> +		if (!prealloc) {
> +			need_prealloc =3D true;
>   			goto search_again;
> +		}
>   		ret =3D split_state(tree, state, prealloc, start);
>   		prealloc =3D NULL;
>   		if (unlikely(ret)) {
> @@ -841,8 +855,10 @@ int btrfs_clear_extent_bit_changeset(struct extent_=
io_tree *tree, u64 start, u64
>   		}
>  =20
>   		prealloc =3D alloc_extent_state_atomic(prealloc);
> -		if (!prealloc)
> +		if (!prealloc) {
> +			need_prealloc =3D true;
>   			goto search_again;
> +		}
>   		ret =3D split_state(tree, state, prealloc, end + 1);
>   		if (unlikely(ret)) {
>   			extent_io_tree_panic(tree, state, "split", ret);

