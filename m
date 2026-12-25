Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158091;
	b=HqaY0AUQx8TTnkWU/Um+wVH0cNuL1YKkjf0Iyu2+aUgDc3/gRHslhDBAK8cWZEjnEcCa
	 blIXt+mT6wpS4+UXE8hnjIsxophLrABIK6YRWwuuEbrSN3tE1htZ1428A31hSI9ShIJEq
	 N3tVGLPbm5Ew4glAM6p6DwzuLmbzUUSDqBeaWZYcd03IA0MMijh5HrmZIoPeFFcZqyCy3
	 /RwlAbxir3I8MnsJrXWsPgIeA1Yw0nsA33ZwzfFq6LNiSF1JFi7QXTDE6uZfnGWriPP0z
	 MtbfxiKjJS8qeMq1sfVVEch8l4aLKIS4ihD9PuDRzn74aMbWIdz/Eil+KCmvy/Uc3aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158091;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=aYqfr3Kt0mOdhad7sjZZPEKI6VOz6/TwrKXjMG5K9J8=;
	b=ctjg+w5tVS0SL3I4AHpCGQyIvmfhvfp+f8wHmgLb7+bgMNHpe5CKJxVtBlcwycZTZkv1
	 7gNQIoLgJ++o9Ek+xQdymfGPpeoW/JfvEt29pLdLgQhyQYmUFgrSf4gzPLfcPPCvvWaco
	 43b33/1uczlna9qV4N95e+6rEa5OVRG6uApXxQHk6bMx3qYlFh70pSHjryY8RSZAhukUa
	 +HcJxFfx0koWQnRE8/Fm3Bx1OePe128xPNjlYOSxKTj5aHuaZCTt92Occ6ZzeBFBntT6C
	 dD4ApTUXHqjl+PhuFoMxclROwG3Gn50tubnJDL2p2yUvz9CUKlxgh0dZj4uphGW78EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=EIvZmcfm;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EC8606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=EIvZmcfm
DKIM2-Signature:  i=1; m=1; t=1798158088;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:gKWK8a0bbzlwyh8HsFNmYIOlwV9T
   /i70kw9zdpj1ei7bwrTVFUUj9OEFqkByT4ti+28vCqv9BDGnRITmPn3x4CDI/qDHU6Q3yHEirB+
   kHsnS/GlLOWByCReBhuLIlw83eEnX53xZqpaP7v6Yv0sOEa+hyYekmhxcS9/QOyW0Ivhq0fvX1p
   onFqcdx5lFGSG1JKHNnVgguLGhUBvC4J2zHmKq0KJStWhbczeJs8FqIUIEGtBiefaHeaXOZ+iMd
   exyUmv1O4CvVa583kH3iO6gDWG2pMsLpel1PratWuxjgtfbB6TeyKkV3E93TBsOrtnldwxup2/c
   EyZpBlmMuGK7iA==;
Message-Instance:  m=1;
 h=sha256:
   2IfSr9Ibiv/ca6DtoTHKHKs1H3Xyz4piGm6nFleG3ag=:
   5u1USV7sysBCHKlpsL/TvHvMMMqSWTwfnCiFkiKQmWs=,
  sha512:
   I8eTSZD+Cy1WtjHmQvY1lif9PbyktCFwj7VnbMLeUMmUZWUCVDB9p7VA3LcQCAgmOCimjqzXKHkQTZ/DmA3WLg==:
   nNoNYVzd675CGq8WgBeRXvFw2QEacX8a9pl3bnLZnlgM97WMYKaSp3yF8zFdBcAe88FL1PY8CBkJYOvC5IE5FA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798158088; x=1798762888; i=quwenruo.btrfs@gmx.com;
	bh=aYqfr3Kt0mOdhad7sjZZPEKI6VOz6/TwrKXjMG5K9J8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=EIvZmcfm4zCuWtDxnGK2Kh3dBuCrAsouPbcPwVqI897D5rjreZ4v8zl2ry2qwGM9
	 ipl1v5Dzt6RaxvaoP9mfP7Yk9e6v44SFhY9w9JmM8pVFI011yb9IkXVxxyn0QUrDI
	 CKdUmtmmQOE+04fu67gNPezroMo5YqYfmLYRNs846If5LEko3AoBmRp3GWIdW7gEc
	 9qNVhaKT01cwZCjcC9OnqKqN4zoiBrj0r7WOB2trv5BXUlPnbPK6p0v1jDUe5RgEK
	 7M63BXuxUBtKqrgcHWKo2fkDyJA1uLggZNltjj+6ZQwLOljG2pimPio29EcMhMDxE
	 gtkZ31F/EngT/yFzGQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MJmGZ-1xw5Us20M5-00IIt4; Fri, 25
 Dec 2026 01:21:28 +0100
Message-ID: <0b283e85-0855-4d60-aef3-35f7a1acb14a@gmx.com>
Date: Fri, 25 Dec 2026 10:51:22 +1030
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
Subject: Re: [PATCH v3 5/5] btrfs: scrub: copy free sectors of raid56 data
 stripes on dev-replace
To: Torstein Eide <torsteine+linux@gmail.com>, David Sterba
 <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>,
 linux-btrfs@vger.kernel.org
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
 <20261224-btrfs-raid56-replace-parity-v3-5-0eb557702f85@gmail.com>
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
In-Reply-To: <20261224-btrfs-raid56-replace-parity-v3-5-0eb557702f85@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:TJc3PZWlsHG7v7cnZPuasZIthivmoC4MNYqmdkWSY6/kldaDzxx
 Lwez6jARLmPqzKGONudEA9uF8h6VeJ991hB3HekcR8HY3S8cOB8Qa7aRaG0axX6tLVCsXpS
 7gpP/dls3A9J8dVFkP5MNWkfkltptm3yH6aSIHOI+MV5zxOrCeDUTiiReCUAkd38Ub1upW5
 uWwlo61qG1GOJodFq9Trw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:wQDpv+Y2+r0=;jAQXHor5yvJ0nqHrQMtEhDkFS5c
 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



=E5=9C=A8 2026/12/25 00:03, Torstein Eide =E5=86=99=E9=81=93:
> [PROBLEM]
> After a RAID56 dev-replace, P/Q can be wrong. If another device fails
> later, live data is rebuilt wrong.

Again, if the bug can be explained so simply, don't use [BUG][CAUSE]=20
sections in the first place.

>=20
> [CAUSE]
> Dev-replace copies only the sectors that have an extent. P/Q cover all
> sectors of the full stripe, the free ones too.

Too simple. Please add an example at least.

>=20
> [FIX]
> Copy the whole data stripe if any data stripe of its full stripe has an
> extent. Still skip a full stripe without extents, as its P/Q protect no
> data.

And personally I really don't like the idea of changing regular data=20
stripes scrub path, just to adapt raid56.

Mirrored and stripped profiles are way more common and simple to handle,=
=20
meanwhile RAID56 is already discourage even for data.

Yes, it's the nature of RAID56 that data stripes and P/Q are related due=
=20
to the design, and I understand that is not fully compatible with the=20
current one.

If you really want to handle the RAID56 data stripes differently, can=20
you introduce a dedicated entrance for them, so the regular=20
mirrored/striped handling is mostly untouched?

>=20
> If the first read of a free sector fails, accept a rebuild without an IO
> error, as there is no checksum to verify. Do not write such a sector bac=
k
> to the source.
>=20
> If a free sector cannot be read or rebuilt, warn and continue. All live
> data is still copied, but P/Q can be wrong for that sector.
>=20
> The cost is the extra read and write of these free sectors.
>=20
> Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
> Reported-by: Christoph Berliner <caberliner@gmail.com>
> Closes: https://lore.kernel.org/r/20261220181209.1017054-1-caberliner@gm=
ail.com/
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
> ---
>   fs/btrfs/scrub.c | 78 ++++++++++++++++++++++++++++++++++++++++++++++++=
+++-----
>   1 file changed, 71 insertions(+), 7 deletions(-)
>=20
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index daa4b3a6bf8e..d6448393f038 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -795,14 +795,16 @@ static void scrub_verify_one_sector(struct scrub_s=
tripe *stripe, int sector_nr)
>  =20
>   	ASSERT(sector_nr >=3D 0 && sector_nr < stripe->nr_sectors);
>  =20
> -	/* Sector not utilized, skip it. */
> -	if (!scrub_bitmap_test_bit_has_extent(stripe, sector_nr))
> -		return;
> -
>   	/* IO error, no need to check. */
>   	if (scrub_bitmap_test_bit_io_error(stripe, sector_nr))
>   		return;
>  =20
> +	/* Sector not utilized, a read without IO error is all we can check. *=
/
> +	if (!scrub_bitmap_test_bit_has_extent(stripe, sector_nr)) {
> +		scrub_bitmap_clear_bit_error(stripe, sector_nr);
> +		return;
> +	}
> +
>   	/* Metadata, verify the full tree block. */
>   	if (scrub_bitmap_test_bit_is_metadata(stripe, sector_nr)) {
>   		/*
> @@ -1194,6 +1196,7 @@ static void scrub_stripe_read_repair_worker(struct=
 work_struct *work)
>   	struct scrub_error_records errors =3D { 0 };
>   	int num_copies =3D btrfs_num_copies(fs_info, stripe->bg->start,
>   					  stripe->bg->length);
> +	unsigned long has_extent;
>   	unsigned long repaired;
>   	unsigned long error;
>   	int mirror;
> @@ -1263,6 +1266,9 @@ static void scrub_stripe_read_repair_worker(struct=
 work_struct *work)
>   	 */
>   	bitmap_andnot(&repaired, &errors.init_error_bitmap, &error,
>   		      stripe->nr_sectors);
> +	/* Free sectors may be in use by the running transaction. */
> +	has_extent =3D scrub_bitmap_read_has_extent(stripe);
> +	bitmap_and(&repaired, &repaired, &has_extent, stripe->nr_sectors);
>   	if (!sctx->readonly && !bitmap_empty(&repaired, stripe->nr_sectors)) =
{
>   		if (btrfs_is_zoned(fs_info)) {
>   			btrfs_repair_one_zone(fs_info, sctx->stripes[0].bg->start);
> @@ -1370,8 +1376,10 @@ static void scrub_write_sectors(struct scrub_ctx =
*sctx, struct scrub_stripe *str
>   		scrub_stripe_get_io(stripe);
>  =20
>   	for_each_set_bit(sector_nr, &write_bitmap, stripe->nr_sectors) {
> -		/* We should only writeback sectors covered by an extent. */
> -		ASSERT(scrub_bitmap_test_bit_has_extent(stripe, sector_nr));
> +		/* Only RAID56 dev-replace writes sectors without an extent. */
> +		ASSERT(scrub_bitmap_test_bit_has_extent(stripe, sector_nr) ||
> +		       (dev_replace &&
> +			(stripe->bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK)));
>  =20
>   		/* Cannot merge with previous sector, submit the current one. */
>   		if (bbio && sector_nr && !test_bit(sector_nr - 1, &write_bitmap)) {
> @@ -2025,6 +2033,7 @@ static int flush_scrub_stripes(struct scrub_ctx *s=
ctx)
>   		}
>   		for (int i =3D 0; i < nr_stripes; i++) {
>   			unsigned long good;
> +			unsigned long skipped;
>   			unsigned long has_extent;
>   			unsigned long error;
>  =20
> @@ -2034,7 +2043,20 @@ static int flush_scrub_stripes(struct scrub_ctx *=
sctx)
>  =20
>   			has_extent =3D scrub_bitmap_read_has_extent(stripe);
>   			error =3D scrub_bitmap_read_error(stripe);
> -			bitmap_andnot(&good, &has_extent, &error, stripe->nr_sectors);
> +			good =3D has_extent;
> +			/* P/Q also cover the sectors without an extent. */
> +			if (stripe->bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK)
> +				bitmap_set(&good, 0, stripe_length(stripe) >>
> +						     fs_info->sectorsize_bits);
> +			/* Errors in extents are already reported. */
> +			bitmap_andnot(&skipped, &good, &has_extent, stripe->nr_sectors);
> +			bitmap_and(&skipped, &skipped, &error, stripe->nr_sectors);
> +			if (unlikely(!bitmap_empty(&skipped, stripe->nr_sectors)))
> +				btrfs_warn_rl(fs_info,
> +					      "scrub: cannot read free sectors %*pbl of stripe %llu, P/Q m=
ay be wrong on the replace target",
> +					      stripe->nr_sectors, &skipped,
> +					      stripe->logical);
> +			bitmap_andnot(&good, &good, &error, stripe->nr_sectors);
>   			scrub_write_sectors(sctx, stripe, good, true);
>   		}
>   	}
> @@ -2059,6 +2081,44 @@ static void raid56_scrub_wait_endio(struct bio *b=
io)
>   	complete(bio->bi_private);
>   }
>  =20
> +/*
> + * Prepare a RAID56 data stripe without any extent for dev-replace.
> + *
> + * P/Q cover all data stripes of the full stripe, so the target needs t=
his one
> + * too if another data stripe has an extent.
> + *
> + * Return 0 if the stripe has to be copied, >0 if the full stripe has n=
o extent
> + * and <0 for error.
> + */
> +static int fill_free_raid56_stripe(struct scrub_ctx *sctx,
> +				   struct btrfs_block_group *bg,
> +				   struct btrfs_device *dev, int mirror_num,
> +				   u64 logical, u64 physical,
> +				   struct scrub_stripe *stripe)
> +{
> +	u32 offset;
> +	int ret;
> +
> +	/* The last full stripe of an unaligned chunk can be incomplete. */
> +	if (logical >=3D btrfs_block_group_end(bg))
> +		return 1;
> +
> +	div_u64_rem(logical - bg->start, bg->full_stripe_len, &offset);
> +	ret =3D find_first_extent_item(btrfs_extent_root(sctx->fs_info, bg->st=
art),
> +				     &sctx->extent_path, logical - offset,
> +				     bg->full_stripe_len);
> +	if (ret)
> +		return ret;
> +
> +	stripe->logical =3D logical;
> +	stripe->physical =3D physical;
> +	stripe->dev =3D dev;
> +	stripe->bg =3D bg;
> +	stripe->mirror_num =3D mirror_num;
> +	set_bit(SCRUB_STRIPE_FLAG_INITIALIZED, &stripe->state);
> +	return 0;
> +}
> +
>   static int queue_scrub_stripe(struct scrub_ctx *sctx, struct btrfs_blo=
ck_group *bg,
>   			      struct btrfs_device *dev, int mirror_num,
>   			      u64 logical, u32 length, u64 physical,
> @@ -2081,6 +2141,10 @@ static int queue_scrub_stripe(struct scrub_ctx *s=
ctx, struct btrfs_block_group *
>   	ret =3D scrub_find_fill_first_stripe(bg, &sctx->extent_path,
>   					   &sctx->csum_path, dev, physical,
>   					   mirror_num, logical, length, stripe);
> +	if (ret > 0 && sctx->is_dev_replace &&
> +	    (bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK))
> +		ret =3D fill_free_raid56_stripe(sctx, bg, dev, mirror_num, logical,
> +					      physical, stripe);
>   	/* Either >0 as no more extents or <0 for error. */
>   	if (ret)
>   		return ret;
>=20

