Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156665;
	b=xBUL2qI7YLu0Z26zMuWqSNaOEFdPH0ljyWYeobURa9nzy6FMT//1q1XjWOLnO0JsmPn/
	 e6mnGAWNEnyQIdmOFZIqSOwwLbx9mqHfg4KTjmCUc3eZNmhJcJH8Fb5dG0wKUJ54Zs2Uv
	 zzQ77NnV3Rp4dy8QhHqPo8YlAFNpjMmES67V02hc2xl8DpGkGnASyGyknoWh2Izf5/52k
	 bsV8EcvG2xioDRtw44QnIpVFlid8UzClZU5e1vvlQa4tMd+UBK5uBA8zWc4BQpcFEbccW
	 s4DYroBKOFt1Z4Dl+82WQvp0EbEzdNMBUV5kwW5Z6l4S+tcDFyrzfMEDoGe5B2advzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156665;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=OFze/DPLidbd+vioCqdw3wZX1qZsUeDyV/lCHrzdXII=;
	b=GR16isNLCLOsGVuTWuRrC8Mevlk2Ol1npVGdKQF4sxKb/dtSZ71bcbuxK8zQu/tGxDC/
	 wP0ggFglVEOCixNCqkXW75YC/AMftbrtF0WcHpalkFc5HCTkuSIc6WkWGiSheqKCz7HVr
	 HCbx5Kyl9UgynBhZhuxI2gytTzo7d6magNhzlgJRNLVbCHOS63+rUUjklh5WteyyBYRi9
	 ncMGGn9qOTcMdQqts4qctAhttZ2C4ht0rnGW9AEjj3zfVuHas04kum8GcQmiu+nSKzjvs
	 CE6Zl71qEtYDX1ftM1hiU38TzK/tI9knsqoSjIy4BHL++TWLMCHj6YBxcIAzBVmkZVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=cm0j5P1Q;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18960606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 23:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18960606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=cm0j5P1Q
DKIM2-Signature:  i=1; m=1; t=1798156661;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:MRanLfCnAQMFtPWDsLRpXd4j9GFL
   T72dcuZgU2vAHSVM5f0aIbvhOE1Y4bfEgm3mDRd1Au37rRyVTd2hbw5dHJVTAFn9I8S3nRRUH8c
   4cEaM7s1ODNA0iJ645rt75rWvxgl7LwT3uloQyLhzNrsR2IWcqE0403iLh4ZO1r23ne/6RiwBc2
   K7DM3c8q7jBivQUkWZ6JoDcm++knrVF0QV29XsrPp5Y3n0A5izCS7JUqwJtPkZnnf+PPgfQChH/
   h03/b8hW91Dk0/C14t5COZXHY8U1cPWSLyrpLQ+uY9P+vhS8lnH4OaWtbXwqW4/Vb/H0dzF2OgF
   nIfrnMofX/6SzQ==;
Message-Instance:  m=1;
 h=sha256:
   kkSdvocDBpp6MgihwTzR4FCKQi3xcQAQeeaxPVK0lXg=:
   1gdNHxXZ1EockBSl4ngSRAkGuePy5Ayem7TGqmSBqXw=,
  sha512:
   +iVvji83EwpQGEBBYn7241RraQDsQZLunTdoBnIk8WDbID+3Z8zR+E23952akEZBVA+XwYDsukUcxS3GLKADrw==:
   qeHfqkL9ejhN9aKtNc6OMeXsaj9LV4JxaPaVw1QXJuD2ZU/v7IbgQXKP/hATaEV3zz2apLfDwYZfkX6PFksjnA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798156661; x=1798761461; i=quwenruo.btrfs@gmx.com;
	bh=OFze/DPLidbd+vioCqdw3wZX1qZsUeDyV/lCHrzdXII=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=cm0j5P1Q/gOrMuO5/uZU2n1/YVBG3DeTCUoF2Uz4w4i0TSJIW2nWh+SflI04T9ZR
	 3jcSLWVy46dBQCfbzVcoZHHe8iU1ZzKQtcaMwjrWfTZLnKQxE886jfjAB1QlyD3v6
	 qzbfSp5zt05ED7RF+34M3U2pVGQXeC+y+aVWOMvldIeWW0PovqLGJfxmHbbvoaIQm
	 vFBoipfEx4VG8gb5e4w3QiPx0FTgGWShbAzgZq5jGNjSExyzYbm/7meCvTyODzi9P
	 37BvOIo+egeZoySoPMyZd8iqDTZfZX4pgzgIsGBCbsP7uKqbrEWlyr+k1aMg5C6Lg
	 j8ZtrzVtIwyjmWw5iQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1Mz9Yv-1ycGf91dPn-0149NW; Fri, 25
 Dec 2026 00:57:40 +0100
Message-ID: <fe4478e6-9db3-4d75-88d1-ac54d138e118@gmx.com>
Date: Fri, 25 Dec 2026 10:27:37 +1030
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
Subject: Re: [PATCH v3 3/5] btrfs: scrub: commit before dev-replace copies a
 raid56 block group
To: Torstein Eide <torsteine+linux@gmail.com>, David Sterba
 <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>,
 linux-btrfs@vger.kernel.org
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
 <20261224-btrfs-raid56-replace-parity-v3-3-0eb557702f85@gmail.com>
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
In-Reply-To: <20261224-btrfs-raid56-replace-parity-v3-3-0eb557702f85@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:+WrzuWGWd14tNxt8avgx42OAAdFdX+vwZ6g9ffeFlXlhlgyW1cm
 vFxk3BaRbLB+e/733x0EghTiXaemhiApLaWM4GbFakdASN7OMsmpYjc5IV/0/GOS573HGL3
 xrnKMQ7J1qClna9IRZFwoCAQ75Ogad9mRa6o1lqhzLZhhCMG9ohk13CvhXTV4OaAxXZvtRu
 mjegM7MJUNR4AliHMSR0g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:efZIVhIV34w=;d1foRavzXpYLFZY8AoDK6g7qsbW
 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



=E5=9C=A8 2026/12/25 00:03, Torstein Eide =E5=86=99=E9=81=93:
> From: Christoph Berliner <caberliner@gmail.com>
>=20
> [PROBLEM]
> A later patch copies the free sectors of RAID56 block groups. Without
> this change, that copy could overwrite new data on the target.
>=20
> This comes from reading the code. It was not seen in a test.

Again, then there is no need to use [BUG][CAUSE] sections.

Just directly explain the problem.

>=20
> [CAUSE]
> Dev-replace looks for extents in the commit root. A new extent of the
> running transaction is not there, so its sectors look free:
>=20
>    dev-replace                    transaction
>                                   allocate a tree block
>    set block group read-only
>    read the old content
>                                   write the tree block
>    write the old content

Please don't use metadata as an example. RAID56 metadata is strongly=20
discouraged in the first place.

>=20
> [FIX]
> Wait for the writes and commit after the block group became read-only, a=
s
> zoned filesystems already do. Also unfreeze the block group if this step
> fails.
>=20
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> [ Torstein: split from one patch, new commit message ]
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
> ---
>   fs/btrfs/scrub.c | 20 ++++++++++++++++----
>   1 file changed, 16 insertions(+), 4 deletions(-)
>=20
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index a7aa41cc6fdb..daa4b3a6bf8e 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -2686,12 +2686,23 @@ static noinline_for_stack int scrub_chunk(struct=
 scrub_ctx *sctx,
>   	return ret;
>   }
>  =20
> -static int finish_extent_writes_for_zoned(struct btrfs_root *root,
> -					  struct btrfs_block_group *cache)
> +/*
> + * Make sure everything allocated from the read-only block group is wri=
tten and
> + * committed before dev-replace copies it.
> + *
> + * For zoned the target has to be written sequentially.
> + *
> + * For RAID56 we also copy sectors which have no extent in the commit r=
oot.  They
> + * must not be allocated by the running transaction, or we would overwr=
ite the
> + * new content on the target device with the old one.

This behavior is only for the last patch.

I'd recommend to squash this into that patch.

Thanks,
Qu

> + */
> +static int finish_extent_writes(struct btrfs_root *root,
> +				struct btrfs_block_group *cache)
>   {
>   	struct btrfs_fs_info *fs_info =3D cache->fs_info;
>  =20
> -	if (!btrfs_is_zoned(fs_info))
> +	if (!btrfs_is_zoned(fs_info) &&
> +	    !(cache->flags & BTRFS_BLOCK_GROUP_RAID56_MASK))
>   		return 0;
>  =20
>   	btrfs_wait_block_group_reservations(cache);
> @@ -2879,9 +2890,10 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx=
,
>   		 */
>   		ret =3D btrfs_inc_block_group_ro(cache, sctx->is_dev_replace);
>   		if (!ret && sctx->is_dev_replace) {
> -			ret =3D finish_extent_writes_for_zoned(root, cache);
> +			ret =3D finish_extent_writes(root, cache);
>   			if (ret) {
>   				btrfs_dec_block_group_ro(cache);
> +				btrfs_unfreeze_block_group(cache);
>   				scrub_pause_off(fs_info);
>   				btrfs_put_block_group(cache);
>   				break;
>=20

