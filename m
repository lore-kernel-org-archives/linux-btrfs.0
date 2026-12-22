Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972312;
	b=FecHsSSCuhjet4La4VpylQbrYwoIX+JimSiFcTJPTYm6kxEkocdDUfpZVnXbEHB3uc6d
	 G+2DQdT8foS2UbsHiLGs/hWQ5OwnTyXOW3tHOwP4E5uHJOPub9Frrk4whcT7CeY2r9vAM
	 WW14qw3X4BVVUchXxWKqJ7R06xpa8z2TemcqiprZ1CKVmhflBVJ0OtwH7Bpr85dgQXUb0
	 JwLVemp65C0kwFKfvLOjspGJaj4EFNhRrrYiUkdtSVmzB3rxxg/HHVuu2wn8IoL9pwjCB
	 o+AQFxIgAZ/XeloQQHf4Yi7zuo0PEDszegXXw+A870t7qUwFkB6aVxUeHd0JQTffIGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972312;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=XY8Q4Jtsmqi4GDfQ4ZFmunAvZXMU2gtKJqUb3mKlCyI=;
	b=rixmhYrivZD7rUYFkJHkxv5xErs5Ehyx0uuCZm9prB9vQb/7JXS6ey9dte31UhSXtyJ9
	 bnoRIVqK6exHf+y2piQZGzKt7ceP/0SodlLIUF0+m9YRbBe2L/3KJYnNOeYwzPY7CTSYu
	 n3IVnUEULuy/MPPmphPnRluLOH+okNzC+BTJduEDvnlfqQ8+ncP44UdGAkPWXQLe3Kglj
	 8EitOEcPKvT4kHkw3CsXCFk6Dy8/JgfN8FWCdwX+R+EmnbVjRxOUs8MKtttQoeqPBCYCF
	 Qxh8wrkLvgk+wozdMXEA9ZlgkOO+gnPlGUPaaD5UgL3EYWPnYTUasjsqGjrLmDoGRkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=qEUn+Lx3;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2ED606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 20:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=qEUn+Lx3
DKIM2-Signature:  i=1; m=1; t=1797972308;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:Y8WoAAx27FCWbLn702VGGT7riPZM
   Mf1mdTyJADIVlY5ddsUb6tIyl+z+e/NvRcIhK/RDIdS6bLBMrg8DaUjU9E0lDOyoP55fUVRNQsI
   sip2QMLymZUW6q1+zIOKUU4H1Inhhf1F85OEfsmLvybj/uZBqaaiITp6AGvx821++vryZ/leQYS
   npfQjvrndIWh+kwjcJ6CmECd9JwNGwqD2yaRgGvqgEN/Hq8vrmaOvVrBxmwqeWhRKnIcjYWuSPk
   VowHBr3GEW/NNkwDpAFiGJtXzORJduKV/zEH0kK7dwMsicnLBKSHe+zBB33/r7zktFMb2uipETp
   C7JX2vKdVDW/Mg==;
Message-Instance:  m=1;
 h=sha256:
   Yde61pLleYLYatKy6IkT1GvLojh6BaYUrSucQL6ArkM=:
   r5+Sunde3mzl5hqnWcDyXTnCESlV1o55JqH6jNZRa1Q=,
  sha512:
   OTUYJHz6Aj+ZoGb4GtI133Kofvb/pVeegRX9B4zQThUCvXW+cd1ortadRsXY2Eh/wrFzb1hsYDyJF78eHy8AUw==:
   Uisz58dpn1v9jeAdy/Hr34hucY6P7cgIwOhp+ghvhlxhnJtPv1O5oeFPGk7MjE3r6QFAyFRkGfVmWVHSSamlCw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797972308; x=1798577108; i=quwenruo.btrfs@gmx.com;
	bh=XY8Q4Jtsmqi4GDfQ4ZFmunAvZXMU2gtKJqUb3mKlCyI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=qEUn+Lx32yCQrr2/ZTjr3GFJZGnjx+JFKTJV32MTK2S/07RX3Ze6BIiqOS4hrDfo
	 gWwuDo9BF9nCODtTA/X5inxzG/idFfWJYm1H9rc6h4ycJ6HLCfayC3psWad0y+gBh
	 u4IsNfHlNciCl9LKhU1q8yi9HZNjmeX6PBSOQvqsGgiMQ80KLswdRKNXFWmqiaU7x
	 dIpak4JtAh+m/ycJjAkT+yW/ZGAyN0AtIYmKR7/4eJW5l0eFCgZr/cDFZDWqnMwl1
	 Vdk6oa/ckni8b3n/zkhUSDPY2KSvKDGZeAfd5VJfid8LiX0zrLN6cKBbXsBn4J2RP
	 j5VxYfsxJvXFUMEOtw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MMobU-1xyk2o3sto-00RLwB; Tue, 22
 Dec 2026 21:45:08 +0100
Message-ID: <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
Date: Wed, 23 Dec 2026 07:15:01 +1030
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
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compression
 pool count
To: Jiayi Zhang <zhangjiayi1014@gmail.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Kaixuan Li <kaixuan.li@ntu.edu.sg>,
 Hanxiang Xu <xuhx@hust.edu.cn>, linux-btrfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222162230.130548-1-zhangjiayi1014@gmail.com>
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
In-Reply-To: <20261222162230.130548-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Se8wIqPAn+LfkjfnGdvtHdZ2t1VPptt92LrV34bp+PSlDVUfPLp
 TNR04DRClw7o/DjJNXPQ6xtMMIMhLiXadTXc/tn91f9pSgF9vZc0rcavrPJfZ5h/YAbEJeQ
 vtSKcJJG8g5gWx0qoQjKgkOik7eSZr2ccNV7pDKvr1gY+9ZBdyG5P7KVKnl1FxODTUSXbXk
 N9kXvp9eBNspAQsQc420g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:44D9q9odskw=;7+EJBhtifCY8Y4tadzWRqvGd0bK
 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
 h6BNmO



=E5=9C=A8 2026/12/23 02:52, Jiayi Zhang =E5=86=99=E9=81=93:
> btrfs_compr_pool_count() and the early check in btrfs_compr_pool_scan()
> read compr_pool.count without compr_pool.lock. All updates of the count
> are done under the lock, but with plain accesses. KCSAN reports these
> pairs, for example:
>=20
>    BUG: KCSAN: data-race in btrfs_alloc_compr_folio / btrfs_compr_pool_s=
can
>    read to 0xffffffff89c243d8 of 4 bytes by task 1 on cpu 2:
>     btrfs_compr_pool_scan+0x4e/0x210 fs/btrfs/compression.c:160
>     do_shrink_slab+0x32a/0x6e0 mm/shrinker.c:452
>     shrink_slab+0x21c/0x9c0 mm/shrinker.c:683
>     drop_slab+0x107/0x1f0 mm/vmscan.c:506
>     drop_caches_sysctl_handler+0xdf/0x1b0 fs/drop_caches.c:68
>    read-write to 0xffffffff89c243d8 of 4 bytes by task 3090 on cpu 3:
>     btrfs_alloc_compr_folio+0x12f/0x160 fs/btrfs/compression.c:195
>=20
> The races are harmless. A stale value at worst makes one scan call
> return early, or take the lock and find the list empty.
>=20
> The early check in btrfs_compr_pool_scan() is meant to be lockless.
> Read the count there with READ_ONCE(), as btrfs_compr_pool_count()
> already does, and update it with WRITE_ONCE() under the lock to pair
> with these lockless reads.
>=20
> Hanxiang Xu reported the race with KCSAN and a trigger module.
>=20
> Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
> Link: https://lore.kernel.org/all/4cbd7a1f.28fd9.1a1e983f1b1.Coremail.xu=
hx@hust.edu.cn/
> Suggested-by: Hanxiang Xu <xuhx@hust.edu.cn>
> Suggested-by: Qu Wenruo <wqu@suse.com>

I suggested nothing, don't randomly add unrelated tags, nor I see any=20
reply from the other person mentioned in suggested-by.

> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>

Now I also strongly doubt about whether those tags are really useful.

> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

The code looks fine to me.

Reviewed-by: Qu Wenruo <wqu@suse.com>

If you have no objection, I'll remove the suggested-by tags at merge.
Although I prefer you to explicitly say if the remaining tags are really=
=20
correct.

> ---
> Changes in v2, after the review by Qu Wenruo:
> - Keep the zero check in btrfs_compr_pool_scan() lockless and use
>    READ_ONCE() there, instead of taking the lock.
> - Drop the Fixes: tag, as the races are harmless.
> - Use Link: instead of Closes: for the report.
> - New subject, as the patch now only annotates the accesses.
> v1: https://lore.kernel.org/all/20261221061840.880495-1-zhangjiayi1014@g=
mail.com/
>=20
> The race reproduces on v7.4-rc6 (292ac9b693fa) with the reporter's
> setup. Tested in QEMU with 8 vCPUs and a btrfs filesystem mounted with
> compress-force=3Dzlib. The reporter's module calls
> btrfs_alloc_compr_folio() and btrfs_free_compr_folio() from four threads
> while drop_caches runs every 20 ms. In 900 seconds with KCSAN, the
> unpatched kernel gave 75 reports on compr_pool.count. With KCSAN and
> lockdep, the patched kernel gave no reports in 900 seconds, with 1.1
> million allocations and as many frees. Built with GCC 8.5 and W=3D1
> without new warnings.
>=20
> AI tools assisted with the analysis, the code and the changelog.
>=20
>   fs/btrfs/compression.c |    8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/fs/btrfs/compression.c b/fs/btrfs/compression.c
> index ad90e14..60e187c 100644
> --- a/fs/btrfs/compression.c
> +++ b/fs/btrfs/compression.c
> @@ -157,14 +157,14 @@ static unsigned long btrfs_compr_pool_scan(struct =
shrinker *sh, struct shrink_co
>   	struct list_head *tmp, *next;
>   	int freed;
>  =20
> -	if (compr_pool.count =3D=3D 0)
> +	if (READ_ONCE(compr_pool.count) =3D=3D 0)
>   		return SHRINK_STOP;
>  =20
>   	/* For now, just simply drain the whole list. */
>   	spin_lock(&compr_pool.lock);
>   	list_splice_init(&compr_pool.list, &remove);
>   	freed =3D compr_pool.count;
> -	compr_pool.count =3D 0;
> +	WRITE_ONCE(compr_pool.count, 0);
>   	spin_unlock(&compr_pool.lock);
>  =20
>   	list_for_each_safe(tmp, next, &remove) {
> @@ -192,7 +192,7 @@ struct folio *btrfs_alloc_compr_folio(struct btrfs_f=
s_info *fs_info, gfp_t gfp)
>   	if (compr_pool.count > 0) {
>   		folio =3D list_first_entry(&compr_pool.list, struct folio, lru);
>   		list_del_init(&folio->lru);
> -		compr_pool.count--;
> +		WRITE_ONCE(compr_pool.count, compr_pool.count - 1);
>   	}
>   	spin_unlock(&compr_pool.lock);
>  =20
> @@ -216,7 +216,7 @@ void btrfs_free_compr_folio(struct folio *folio)
>   		do_free =3D true;
>   	} else {
>   		list_add(&folio->lru, &compr_pool.list);
> -		compr_pool.count++;
> +		WRITE_ONCE(compr_pool.count, compr_pool.count + 1);
>   	}
>   	spin_unlock(&compr_pool.lock);
>  =20

