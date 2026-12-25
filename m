Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228441;
	b=0qFQM4b+w7IL8Drmme9E9Gz7jG2YnZChIBRiHtmTTcVA6D2oQm8WG5Xs6aoaA8Y4cAQy
	 w1vV0ppXX+AAoR+e5B3qMpYBDYf5BC6+FYu43+Bgz+/UmeqLCA00ydG+RFV0KJE/UAogi
	 g2aRQAzkS2VwXTXwd3vnd7wKvtwXwb2Gmwbye4NOJcyyc4DCCbdumnsEGPUXMRJiOvpRg
	 FXLiC9CGjcJlmYc9JJfgezqv24dz+i4ohDHSxfr8WqhJpxlQtpe/xsfuuknx8ZAQ7Ks8g
	 TwhU4IdARco6XLaoNNemWQQ/lR1hfqTHxh/S+bMx2syvD9Qf0lrVneOvB0F/0evm5OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228441;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=i5j8ANPg1BppWzb9lI7ZOCSRnBgqPBD0FCglpK47XCU=;
	b=qoKRfCjZq3x/K++DEH3hrSZRASrMY7IedfssDW/5swJR9BPuLpAm/+L06B4fnZDLTUfz
	 6KCvmx0yMZl1BAkyX4wuH/PWSCbtrTaGC77DyWVBs00dlNnT9HUKQku1C4Q3edHgjCW1L
	 O4ZUkCg4Dri9GAR7P8P53HUh7D30pfcXBGKzKpBMYd5heqD/nmLsjtAwpObgeOhlRhvDK
	 yuazvms9sdXZsOw2dsVhHpTEDYPfsnK8YIHo+Qs/A+z/o5/HMA7vHQUmlryPepGM3jCZy
	 G9TABO0s45EupkrZf746lvEteYBnCITyWoS1yikPZ/s/KfjUt/EI2zKOhKDhZ3z4znA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=WEnZkZCA;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E03606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 19:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=WEnZkZCA
DKIM2-Signature:  i=1; m=1; t=1798228438;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:hcp0n4YZzsAdbOu6kxWatPAjvFY9
   ThLVodQwrUQFWX66hOG3x0Ivi32UUqMLI2/gHP7TpslrbTGjjmeHwChQxIwbml3ft5x7O3Vujr8
   u7JgcSR47N6iv9rDX/SYoFfrxecsbObjFVSu2FMjNGPQRrtTIjvpEB6ZlWZL3HPMUm61cGBSI46
   RqwFQLiIv9UuIx+OQmvpt1dnJubxE8vpDSwVUNUDqh/QxAPtrxc1mtzT9bMOf7TRpDZQXvgkn3/
   hCwfbLiv2weJSy4CZFt0AnBMj+oPd72blOW2ZYMCC/a9iaKgI8hO2f6WLsryBEAW7k32m2k87Gp
   HftwQzcvOWti6g==;
Message-Instance:  m=1;
 h=sha256:
   XC5nsWzyZz89d3Rz0E3yT3thzmvcb6uVxRXQLt8+rNk=:
   XBn8PjHhcr2/qfbSd0IW3GTb30cbtQUIo1nBLhwn8Jg=,
  sha512:
   6P+bd2tZjJAiHzeMkvnw77doQIehKSGXqf0KOpe4hidRdc0OfJCebXJms8r6trHKBWhoRhQTGheq5YqXQCjuZg==:
   omw72xgNYV8Py2eiZDh7xWIE5iHHANAphUsgS+EvcOJB4c0Pgos/+s6Y7wSGCbvpQr+ycMtseMKc0JQEBUp+SQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798228438; x=1798833238; i=quwenruo.btrfs@gmx.com;
	bh=i5j8ANPg1BppWzb9lI7ZOCSRnBgqPBD0FCglpK47XCU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=WEnZkZCAmtJBhKyLuu+91vAbjz6WZj4HUQo5BxiO/QcYtDIOnSOmevk+lHrNRZB0
	 4b1P1Ace8vxJuvjt0PC7U+nJo84T+WsHJHPUI+IzI/E+2ARXH6XSj8bzRg2oLipid
	 krva23cCWErn7sVm4edywf51sGYY8xDNiBSQSVyKa6Lchk4fRuuMEp03GUuvsW8BV
	 1RWkO8sAJclVkEBbbgend3a0vLIuLnSzY5c71ZZb9l0rWELj+MYUutveNs6ypmmbq
	 53lYKe8x00fpdjUN1iPmx6euRorbNVk2W6X3qMA23h8pgk85XvkOULcJ4YxXybzoi
	 hML9inrbUJELPMFBlg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MCbIx-1xY8xC2ayR-0018IC for
 <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 20:53:58 +0100
Message-ID: <3bd133b7-72f1-4b0e-930e-3b96718614d7@gmx.com>
Date: Sat, 26 Dec 2026 06:23:55 +1030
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
Subject: Re: [PATCH 1/3] btrfs: scrub: do not overwrite good sectors without a
 checksum
To: linux-btrfs@vger.kernel.org
References: <20261225170154.784839-1-caberliner@gmail.com>
 <20261225170154.784839-2-caberliner@gmail.com>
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
In-Reply-To: <20261225170154.784839-2-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:WAcIigCkFjHAwWDKZSThEbuPX9MyLXR+dmGKZAohzZ2l8ogQf2o
 XkPnTAXUb5R4Tq3VzH9P/Vvvlq0vEcqGA2A5rkulyhFnzH8ECP7BWAKJ1aWMNE/Ickqvx4Y
 ix63whlVOeah5kcSNlcWU+cXuwjiAFQJN0lAGuIorI05TBAgeseFTH20D+7Q/i7Vq9dNyG5
 KPLSHLPIH1x4i/rDYrEqQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:nbtuEannhvU=;LJ7Ixp/FSJG4MH/pN3K1OGrpaVu
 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
 O1RLqlfKrFU3P2NjSmsOhPjb



=E5=9C=A8 2026/12/26 03:31, Christoph Berliner =E5=86=99=E9=81=93:
> The initial read of a scrub stripe is one 64K bio, so with a single bad
> sector the whole stripe (16 sectors of 4K) is marked as failed.
> scrub_stripe_read_repair_worker() then reads all of it from the other
> mirrors, and only tries the original mirror again sector-by-sector if th=
at
> fails.
>=20
> Sectors without a checksum cannot be verified, and anything a mirror
> returns is accepted. If that mirror, or the P/Q used for the rebuild, is
> stale, the stale content is written back over the 15 sectors which were
> fine, and scrub reports them as corrected.

If you're using nodatasum, there is already no way to distinguish which=20
copy is good.

You assume the data on that mirror is stale, but it's also possible that=
=20
the original mirror has bad data.

There is no good way to "fix" this.

Thus I don't think we want to put to much effort on NODATASUM cases.

>=20
> This can be reproduced with a RAID1 device that was missing for some tim=
e:
>=20
>    mkfs.btrfs -f -m raid1 -d raid1 $dev1 $dev2
>    mount -o nodatacow $dev1 $mnt
>    xfs_io -f -c "pwrite -S 0xaa 0 64K" $mnt/file
>    umount $mnt
>    btrfs device scan --forget
>    mount -o degraded,nodatacow $dev2 $mnt
>    xfs_io -c "pwrite -S 0xbb 0 64K" $mnt/file
>    umount $mnt
>    # $dev1 is back, and sector 4 of the file is unreadable on $dev2.
>    # /dev/mapper/bad is $dev2 with a dm-error target for that sector.
>    btrfs device scan $dev1
>    mount -o nodatacow /dev/mapper/bad $mnt
>    btrfs scrub start -B $mnt
>=20
> After that 15 of the 16 sectors on $dev2 are back to 0xaa.
>=20
> Before the scrub_stripe rework only RAID56 had this problem, as it handl=
ed
> a whole data stripe as one block. All other profiles used single sectors=
:
> scrub_handle_errored_block() read the sector from the failed mirror agai=
n,
> and only used another mirror if that failed too.
>=20
> Do that for all profiles: read the failed sectors without a checksum one=
 by
> one, from the mirror used by the initial read. Then only the sectors tha=
t
> are really unreadable are taken from another mirror. This includes secto=
rs
> without an extent, as RAID56 uses them to calculate P/Q.
>=20
> Sectors which can be read this time are counted as unverified_errors, as
> scrub did for non-RAID56 data before the rework. Otherwise the failed re=
ad
> would not show up in the scrub statistics if all of them are fine.
>=20
> This costs up to 16 more reads for each stripe with a read error. If the
> source device of a RAID56 dev-replace is missing or avoided, each of the=
m
> is a rebuild of its own.
>=20
> Metadata and sectors with a checksum are not affected, they are verified
> after each read and still go to the other mirrors first.
>=20
> Fixes: 9ecb5ef543d3 ("btrfs: scrub: introduce the main read repair worke=
r for scrub_stripe")
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
>   fs/btrfs/scrub.c | 52 ++++++++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 52 insertions(+)
>=20
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index a7aa41cc6fd..60eb8004a3b 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -136,6 +136,9 @@ struct scrub_stripe {
>  =20
>   	u16 mirror_num;
>  =20
> +	/* The mirror used by the initial read, see scrub_submit_initial_read(=
). */
> +	u16 initial_read_mirror;
> +
>   	/* Should be stripe_len / sectorsize. */
>   	u16 nr_sectors;
>  =20
> @@ -328,6 +331,7 @@ struct scrub_error_records {
>   	unsigned int nr_csum_errors;
>   	unsigned int nr_meta_errors;
>   	unsigned int nr_meta_gen_errors;
> +	unsigned int nr_unverified_errors;
>   };
>  =20
>   static void release_scrub_stripe(struct scrub_stripe *stripe)
> @@ -1167,16 +1171,61 @@ static void scrub_stripe_report_errors(struct sc=
rub_ctx *sctx,
>   	sctx->stat.uncorrectable_errors +=3D
>   		bitmap_weight(&error_bitmap, stripe->nr_sectors);
>   	sctx->stat.corrected_errors +=3D nr_repaired_sectors;
> +	sctx->stat.unverified_errors +=3D errors->nr_unverified_errors;
>   	spin_unlock(&sctx->stat_lock);
>   }
>  =20
>   static void scrub_write_sectors(struct scrub_ctx *sctx, struct scrub_s=
tripe *stripe,
>   				unsigned long write_bitmap, bool dev_replace);
>  =20
> +/*
> + * Re-read the failed sectors which have no checksum, sector-by-sector =
and from
> + * the same mirror.
> + *
> + * One bad sector fails the whole read, thus most of the failed sectors=
 may be
> + * fine.  Without a checksum a bad copy or rebuild from another mirror =
would be
> + * accepted, and overwrite the good sector.  So only use other mirrors =
for the
> + * sectors which cannot be read.
> + *
> + * This includes sectors without an extent.  RAID56 needs them to calcu=
late P/Q.
> + *
> + * Return the number of sectors with an extent which can be read this t=
ime.
> + */
> +static unsigned int scrub_reread_nocsum_sectors(struct scrub_stripe *st=
ripe)
> +{
> +	struct btrfs_fs_info *fs_info =3D stripe->bg->fs_info;
> +	const unsigned long io_error_bitmap =3D scrub_bitmap_read_io_error(str=
ipe);
> +	unsigned int nr_good =3D 0;
> +	int i;
> +
> +	for_each_set_bit(i, &io_error_bitmap, stripe->nr_sectors) {
> +		struct btrfs_bio *bbio;
> +
> +		if (scrub_bitmap_test_bit_is_metadata(stripe, i) ||
> +		    stripe->sectors[i].csum)
> +			continue;
> +
> +		bbio =3D alloc_scrub_bbio(fs_info, REQ_OP_READ,
> +					stripe->logical +
> +					(i << fs_info->sectorsize_bits),
> +					scrub_repair_read_endio, stripe);
> +		scrub_bio_add_sector(bbio, stripe, i);
> +		scrub_submit_repair_read_bio(stripe, bbio,
> +					     stripe->initial_read_mirror, true);
> +		if (scrub_bitmap_test_bit_io_error(stripe, i))
> +			continue;
> +		scrub_bitmap_clear_bit_error(stripe, i);
> +		if (scrub_bitmap_test_bit_has_extent(stripe, i))
> +			nr_good++;
> +	}
> +	return nr_good;
> +}
> +
>   /*
>    * The main entrance for all read related scrub work, including:
>    *
>    * - Wait for the initial read to finish
> + * - Re-read failed sectors without a checksum, sector-by-sector
>    * - Verify and locate any bad sectors
>    * - Go through the remaining mirrors and try to read as large blocksi=
ze as
>    *   possible
> @@ -1202,6 +1251,7 @@ static void scrub_stripe_read_repair_worker(struct=
 work_struct *work)
>   	ASSERT(stripe->mirror_num >=3D 1, "stripe->mirror_num=3D%d", stripe->=
mirror_num);
>  =20
>   	wait_scrub_stripe_io(stripe);
> +	errors.nr_unverified_errors =3D scrub_reread_nocsum_sectors(stripe);
>   	scrub_verify_one_stripe(stripe, scrub_bitmap_read_has_extent(stripe))=
;
>   	/* Save the initial failed bitmap for later repair and report usage. =
*/
>   	errors.init_error_bitmap =3D scrub_bitmap_read_error(stripe);
> @@ -1835,6 +1885,7 @@ static void scrub_submit_extent_sector_read(struct=
 scrub_stripe *stripe)
>   	int mirror =3D stripe->mirror_num;
>   	int i;
>  =20
> +	stripe->initial_read_mirror =3D mirror;
>   	/* The extra ref is dropped after all bios are submitted. */
>   	scrub_stripe_get_io(stripe);
>  =20
> @@ -1941,6 +1992,7 @@ static void scrub_submit_initial_read(struct scrub=
_ctx *sctx,
>  =20
>   		mirror =3D calc_next_mirror(mirror, num_copies);
>   	}
> +	stripe->initial_read_mirror =3D mirror;
>   	btrfs_submit_bbio(bbio, mirror);
>   }
>  =20

