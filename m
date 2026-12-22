Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974648;
	b=x2ygwKntyqvWewNInIwJuDFt3UM1fpcEGxzPLLgw/calyvvT0gmSZrduSnKNxULIAxR1
	 NXIFobIVWLtHYJJzS2dMo02VkmqToAf4Rj0mr9gcOdTspYpqOTSOkFy1pd4PKoi/grm33
	 6HAg5Ebap8E2kaMH4kTDefRbGWAxRKi0jlnVTg5bnb1a5tC6Cl5PbRm0zcY67ZDiIEu3m
	 1oAElVgidsbRjrP0kBiaZ3xv1pcrFv9IKRgH/l1321lmagem+CsQzVkNmvuAxl9axigEX
	 Ub+PZbpbRrtWVOczXzkFT61+psS7vYcwd0LJV/0MOSh92p5OAHt+ipJy8XNoqmVmyKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974648;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=nayay6FQ9/T7HXFv2CmPCPUEmou0lxWOJBqP4miMXq4=;
	b=AvZGdTzM7hT9E853sBb/o2+CcbEvaEeMVpfKTcbNZ6o3V0T5vyBwrWk/3jiVag1OD31P
	 1dP//Zux4sXzRZCWDtnqI8QzJyAVeeI9lY2apDwmJlAhn7wNwXSnc/S+AKKjN/RMTbUZd
	 rqw+CyhtUt0eqFTqdt5IGSnGWSHi8k7lqzNVaFw3MxIXtbOaZxM4NtTe5W+VPjZvEeufu
	 Z9T83towxK8Ky5ugHKkWP7cUhLsdJqLtOOpj053jNYe2HvVHQqZjNnT1UDlJT9tHsMZc1
	 lxCjBs8m7M4sBM+O+zH2fGFlMYWs/Ge5myMqWPa1FxmWq04KXnZXD1Py4qWj1lCJV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=te3P6gUL;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B22606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 21:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=te3P6gUL
DKIM2-Signature:  i=1; m=1; t=1797974645;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:TH1ikjN9/DEdTA7kAHyhAJWm9WXn
   UP9yK/GMz1UKU8Q1oQy7fWxHlv1rZE6n28AptZnfmtTslZQpu3e7oBmqxDqhDZ+J9DyYfOH40f9
   mY0b25mp8loS5iHqxL9FAMjX5u9Ox9//8hMYzjDnmROp6vz5mUlESi+vGQdbk1Q8v3+X7ij6f0J
   mxxSm4cZDRTix0g5J37OUXMtdUriNFPYDEsifbDivyPShwoqoruR71kHq4MpYqRY/ucToivCjsn
   Bw4jS3i9lkWeysOcLs0WoUKAWkdzIAoTKZNbfcuaV96vaHdNdRyUjIPbdzyIEMJ7wnGLxwX3IR3
   uLoIUBHYlwCnYQ==;
Message-Instance:  m=1;
 h=sha256:
   TqWLeOKz0ag8ptG4GFtjeUFeCR+qLYMN/NbGUnq6GIA=:
   4Eu1OQlX54sFZCQaTyfnhEcYkdecrP9JXxVbTFC+BGs=,
  sha512:
   Qqke/rlFp0HqMATzgQoxSLWYCaDyuFnv+R3NmE1u4XKCe4qsOHiJbsC4k1rcHgQUrYVhos5dEt9PMy+LJb5wmA==:
   rhkUh7LaIdy3vN/MbRHGCrX60g1dBSVJNboczL0KswEU4Tq2L4c3Pc9fmjANyXURXp2nNLSaTwRucH/kMQHgDg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797974644; x=1798579444; i=quwenruo.btrfs@gmx.com;
	bh=nayay6FQ9/T7HXFv2CmPCPUEmou0lxWOJBqP4miMXq4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=te3P6gULv3rq2mMrTbE5Caj2Zpd3zWrHuTIjueCGCy4LiG4JV+yVrDvdFD4LfG9E
	 JJlOkfoW4il42Rus7JTwBpIQlr1ea2v3xErugY44i1OuOLlXfcdNwFUpxYc6qokFy
	 2rUC46aaLC1UtMT0FZtToqD8HbwHRAIZz5vASsbTL+nU7ljFXzaaYEE13F8sKWovL
	 7qOnWUGdlGiE51+zbFS/xAZxdq/gn2HLZ7ewpx0HDBIemTcs03nwZCCn7mJPJdgOi
	 9rNgL6fKzi+VYjkMpfAyHaYxZfUwzPnpwOXKDLjUxJRvgnETCJbD4WC2Ag39zCwGC
	 MPGgNvpwmwPRNGYibQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MfHAB-1yH6ue2lnH-00fZQ5; Tue, 22
 Dec 2026 22:24:04 +0100
Message-ID: <df0e0f84-ae11-41a5-92c5-a913b3bf2afb@gmx.com>
Date: Wed, 23 Dec 2026 07:54:00 +1030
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
Subject: Re: [PATCH] btrfs: raid56: rebuild reads from a missing device in one
 go
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Qu Wenruo <wqu@suse.com>
References: <20261222102239.289467-1-caberliner@gmail.com>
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
In-Reply-To: <20261222102239.289467-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:2yz3P4KhxkuX8zBNM9xl8mm62JCzMBCqcB3mLsuWWhIuY5yIod3
 kYQvbm3N3+YxHpEVXBxJiVXRzKcQbhAhSMz78YWVKz9iKgSqAQHl2y6v/Pkzr/dsOrJu1pn
 OEVNjqUYliqzs4n0qLZSIFD1P9jsgdQfHfpUZNBzvX7J5ysfGUl45mq0X6kGZzhsYzXG4/d
 0oflv/Fazf1SDJL4z9cTg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:c7OoMUxse70=;Tp5cUxoN18ynlI1xMRlriYnmf6N
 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



=E5=9C=A8 2026/12/22 20:52, Christoph Berliner =E5=86=99=E9=81=93:
> If a device is missing, btrfs still maps raid5/6 reads of its data to
> that device. Such a read fails at once in btrfs_submit_dev_bio(), and
> the repair code then rebuilds the range block by block. Each of these
> rebuilds reads the full stripe from the remaining devices again: up to
> 16 times for one 64K data stripe with 4K blocks.
>=20
> The rebuilds do not use cached sectors since commit f6065f8edeb2
> ("btrfs: raid56: don't trust any cached sector in
> __raid56_parity_recover()"), because those can be stale. This patch does
> not change that, it only avoids the many small rebuilds.

Again, I doubt if the above paragraph makes any difference.

>=20
> The mirrored profiles already check for a missing device before the read=
:
> find_live_mirror(), used for raid1* and raid10, picks a mirror whose
> device is present, if there is one. Add a similar check for raid5/6 when
> the read is mapped. If the caller did not ask for a certain mirror and
> the device is missing, use mirror 2, which rebuilds the whole range at
> once. If the checksum of the result does not match, the repair code stil=
l
> tries the other mirrors as before.
>=20
> Also pass the mirror number of the mapping to raid56_parity_recover().
> This is only a cleanup, 0 and 2 are handled the same way there.
>=20
> Data read from the remaining devices with one device missing, average
> over each device in turn, 400 MiB in large files and 52 MiB in 2000 smal=
l
> files (VM):
>=20
>                               before      after   change
>    raid5, 3 devices, large  4534 MiB    534 MiB   -88%
>    raid5, 3 devices, small   579 MiB    146 MiB   -75%
>    raid6, 4 devices, large  5100 MiB    600 MiB   -88%
>    raid6, 4 devices, small   652 MiB    165 MiB   -75%

I didn't get the point here.

The original code will send out the read to the missing device and fail,=
=20
so we go the next mirror number 2, to rebuild.

But the missing device read failure should be immediate, and didn't=20
contribute to the read number.

All you skipped is just a read to the failed device, so I didn't see why=
=20
you can save so many bytes of read.

Even contributing things like data checksum validation, it should be=20
mostly covered by tree block cache, all the csum should be only 452KiB.

So how did you get the numbers here?

>=20
> Nothing changes if all devices are present. A device which is present bu=
t
> returns errors is still repaired block by block.
>=20
> Assisted-by: Claude

Again, remove this tag.

> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
> The patch and the tests were made with the help of an AI assistant
> (Claude), only in a VM (4K sectors, 64K stripes).
>=20
> No wrong data in the read tests, also with KASAN and large folios: raid5
> with 3 and 4 devices, raid6 with 4 and 5 devices, one or two missing.
>=20
> No data loss in the scrub and balance tests, with and without the patch
> (one run each). The patch does not make a replace safer: if one more
> device fails after a missing one was replaced, data can be lost with and
> without the patch (raid5: 6 of 6 and 2 of 2 finished runs, raid6 with
> two missing devices: 3 of 3 and 2 of 2).
>=20
> 7 more runs of the replace test (6 raid5, 1 raid6) hung at the end of th=
e
> replace and are not counted. All of them were on the unpatched kernel. N=
o
> run with the patch hung, but from the code I do not think that the patch
> fixes the cause. I have not found it yet. Call traces and what I know so
> far: https://github.com/Styx85/btrfs-raid5-raid1c3#under-investigation

I know this will not make any difference, but I really don't care about=20
what your Agent has tested.

It looks like no agent is really running the important tests, like=20
fstests at all.


>=20
>   fs/btrfs/bio.c     |    2 +-
>   fs/btrfs/raid56.c  |    8 ++++----
>   fs/btrfs/volumes.c |   21 +++++++++++++++++++++
>   3 files changed, 26 insertions(+), 5 deletions(-)
>=20
> diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
> index c715c452ab9..74e4c01e5fd 100644
> --- a/fs/btrfs/bio.c
> +++ b/fs/btrfs/bio.c
> @@ -566,7 +566,7 @@ static void btrfs_submit_bio(struct bio *bio, struct=
 btrfs_io_context *bioc,
>   		bio->bi_private =3D bioc;
>   		bio->bi_end_io =3D btrfs_raid56_end_io;
>   		if (bio_op(bio) =3D=3D REQ_OP_READ)
> -			raid56_parity_recover(bio, bioc, mirror_num);
> +			raid56_parity_recover(bio, bioc, bioc->mirror_num);
>   		else
>   			raid56_parity_write(bio, bioc);
>   	} else {
> diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
> index 60f270c3a33..6bf6d574020 100644
> --- a/fs/btrfs/raid56.c
> +++ b/fs/btrfs/raid56.c
> @@ -2191,10 +2191,10 @@ static void set_rbio_raid6_extra_error(struct bt=
rfs_raid_bio *rbio, int mirror_n
>   }
>  =20
>   /*
> - * the main entry point for reads from the higher layers.  This
> - * is really only called when the normal read path had a failure,
> - * so we assume the bio they send down corresponds to a failed part
> - * of the drive.
> + * The main entry point for reads from the higher layers that need a re=
build.
> + * This is called when the normal read path had a failure or when the d=
evice of
> + * the data stripe is missing, so we assume the bio they send down corr=
esponds
> + * to a failed part of the drive.
>    */
>   void raid56_parity_recover(struct bio *bio, struct btrfs_io_context *b=
ioc,
>   			   int mirror_num)
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index b93fba0000c..e642182fb7a 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -7249,6 +7249,18 @@ static void map_blocks_raid56_write(struct btrfs_=
chunk_map *map,
>   	io_geom->stripe_offset =3D 0;
>   }
>  =20
> +/* Check if the device with the data stripe of a RAID56 read is missing=
. */
> +static bool raid56_data_dev_missing(const struct btrfs_chunk_map *map,
> +				    const struct btrfs_io_geometry *io_geom)
> +{
> +	const int data_stripes =3D nr_data_stripes(map);
> +	const u32 full_stripe_nr =3D io_geom->stripe_nr / data_stripes;
> +	const u32 data_index =3D io_geom->stripe_nr % data_stripes;
> +
> +	/* The same rotation as in map_blocks_raid56_read(). */
> +	return !map->stripes[(full_stripe_nr + data_index) % map->num_stripes]=
.dev->bdev;
> +}
> +
>   static void map_blocks_raid56_read(struct btrfs_chunk_map *map,
>   				   struct btrfs_io_geometry *io_geom)
>   {
> @@ -7408,6 +7420,15 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info=
, enum btrfs_map_op op,
>   		break;
>   	case BTRFS_BLOCK_GROUP_RAID5:
>   	case BTRFS_BLOCK_GROUP_RAID6:
> +		/*
> +		 * If the caller did not ask for a specific mirror, do not send
> +		 * the read to a missing device. It would fail, and the repair
> +		 * code would then rebuild the range block by block and read the
> +		 * full stripe again for each block.
> +		 */
> +		if (op =3D=3D BTRFS_MAP_READ && io_geom.mirror_num =3D=3D 0 &&
> +		    raid56_data_dev_missing(map, &io_geom))

I also wonder if this check can be done in scrub instead of=20
btrfs_map_block().

IIRC it's much easier to determine if the device is missing at scrub=20
time, without the need to check for the mapping.

> +			io_geom.mirror_num =3D 2;

Furthermore there are sashiko complaints:

https://sashiko.dev/#/patchset/20261222102239.289467-1-caberliner%40gmail.=
com

>   		if (op !=3D BTRFS_MAP_READ || io_geom.mirror_num > 1)
>   			map_blocks_raid56_write(map, &io_geom, logical, length);
>   		else
>=20
> base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f

