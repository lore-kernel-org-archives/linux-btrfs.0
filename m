Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154195;
	b=SbP7MU1UccWD7OmZJrRQBqJYiO9oGx0p7BGmPFwF5qk50TshduTCNzZCWXfFyKkD5xVM
	 IJCWhT70Iq1QOoeQY1ABRwUPToFUpgIMZMIzP3eODGdHVn1EMzUE7zz7BIEsHuREWSU3J
	 Em4+NLYVPveTRzfu4IN96f9VOEDkFWd0zFveeWuwAgRORPLde1zmeye3NHabvsQhFGgPa
	 QnI0hMLnqV02pbC3z/CPQLYVNZWSeRxCRSy+QY3aFFedQo6GHVHQ12+GB92YzcbTMuv6u
	 qDtC6xzLZYGmFfCTYZkmT6xT1XjBRV3ugXR3F2Ju0F6jYNPuEdqRnaKdVwW8NL20tGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154195;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=EtHuasw2MgHL6naGvECePGfkn7235B4dtoQG1+BBSx4=;
	b=ReOXM/h/PtMv2HXfe0+i1B/AdmxRIqDrTb7q0OwKIcgwX0d9mgrjEwaK2zYyPRmhcRbr
	 eeNhNA19/uvk2xtwkE5m8t5Wm6+DBor0n6/mugMXWnYTi3EV7HUQv/uwYwYFN8YUL/Lq8
	 J9WYfZ+tWlGIjKmbx3h08bHksmrjYolY/zS8rtj/unZaZkMUIJ7G5ss1U46VXrCKVoeig
	 eaGxsseJONd+ZuIUBFJjbIAba9ssCfGHZCwiuOhRRVPflS+yyPIMzhuatBpZuBcQ8lB1z
	 PXqb5aj14hdgjyyHqn43F/N1Y6E4nxpde3yuO9vBiCRscU7luaL1Q78tjWyXo5ofaXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b="mThvbP/E";
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5C2606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 23:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=mThvbP/E
DKIM2-Signature:  i=1; m=1; t=1798154192;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:iy8hpkpTs/8gGBfDOvzLw6HJHHtx
   7v/3iKxmzE4hk85utMnwebwywyuUYooDVk6me8Nm58JsQKpoVNZSyeN3ivlVVPTb1t5zxjalLbR
   l1AI+Hf8JKqO6RknNrWNvk2201fnR/1NYds7HmiDajf1X+hg1/fQBse0nnGLdOzHQZiVx5ta6pV
   Tx+lfUe62wWiIqFvgQIVM1sai5VrXs3BNqQxZeqtQWZ+M9fhFKAWcsEnNMGNzK0NYpTk8+TVvWy
   VKFjyUMrGcfnjhJ5sD1T8BaWdRQTSZY/rFcX+66S61YXX/Y86zkVi/cbx2RDdqALKSUDb6EnJH7
   tZYTbOGcfRNBKA==;
Message-Instance:  m=1;
 h=sha256:
   bbW3xX5Xo2wKRRoP2UrFHUAzMcJPRjW5v/7HjG44qsg=:
   m9/L4eDpx5U7mjI4B3t8/nxDG7bKA/aKC29XFEmZfZo=,
  sha512:
   ax5Zfq3EBGcm9V9RokUB72hl+mcSeDhPhbORcZ7mmRtoKc/amuHcCvr3iJTd4OsDuRVgZZCp0utpDhc5AD9T6A==:
   X4lSVfgrGXRQbTsRKn815EVOBBG2lsn7ZIOM/tsf6earrDMQPozqKFabFEMWgUbta/dF6vKowDayBuk2Wg8KhQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798154191; x=1798758991; i=quwenruo.btrfs@gmx.com;
	bh=EtHuasw2MgHL6naGvECePGfkn7235B4dtoQG1+BBSx4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=mThvbP/EasPRGU9twP3TlfZS4m+bJPNNplySilkOd4W4oTIaOgtCeBc5biWWPMkO
	 RvxylFdTb/vtFF/Ywm1BBfe2yqm082ln9/xNr0YSsANsssg8jWdNYefmSd5MKjixO
	 Mb+c0ms5c5Mq75KLiFLAW1qekPhwBEhWjFEsXBouLJSu9Zwqp82JpP8dkAFDpOdqQ
	 fFJq45zk8MOf35S90/CgAJxiwNcPNulIFlvejgznKjJvQm1IdGrjobdjLVRQzi0Fi
	 QKugMSJq4OhytpJrc/iT73YzjNdx+rseCg/wvkbEodAivHM0SD3VJQjnzht0v402M
	 j+z1aOKSx79z65WD7g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MNt0M-1y0lPi041A-00MyMa; Fri, 25
 Dec 2026 00:16:30 +0100
Message-ID: <57188518-01c0-45b0-998c-7922e62c54db@gmx.com>
Date: Fri, 25 Dec 2026 09:46:27 +1030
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
Subject: Re: [PATCH v3 1/5] btrfs: raid56: write all data sectors to the
 dev-replace target
To: Torstein Eide <torsteine+linux@gmail.com>, David Sterba
 <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>,
 linux-btrfs@vger.kernel.org
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
 <20261224-btrfs-raid56-replace-parity-v3-1-0eb557702f85@gmail.com>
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
In-Reply-To: <20261224-btrfs-raid56-replace-parity-v3-1-0eb557702f85@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:B586yDtLBxWR3HU2Cn2W2bKjbjQOy37MtrJN7PBHcg6DFwUNHWG
 jBiFHUrt5NQRcygNOyDvAHXl7EpK2v2xMSyIV8v6DF/z3cQ8OdxiA/68hxK9Xfp+g7bCHYa
 bS6zgXrX/K8Rww0jrP0ypFv/RSlyUIH9rTo+mcyv5mss5MSjy9RD2BqIqcvxqlrItkhsX9U
 BWMM9cWz+v+DpL5ob9PWg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:NAFNpU/LV3w=;O53J3beo5AagQNLwdC4ryDVaNat
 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
 NSeCk9



=E5=9C=A8 2026/12/25 00:03, Torstein Eide =E5=86=99=E9=81=93:
> From: Christoph Berliner <caberliner@gmail.com>
>=20
> [PROBLEM]
> Files written during a RAID56 dev-replace can be lost if another device
> fails later.

To be honest, this is a little too simple.

Better put a minimal reproducible script.

>=20
> [CAUSE]
> A sub-stripe write calculates P/Q from all data sectors of the vertical
> stripe, but sends only the new sectors to the target device:
>=20
>    replace: skip a full stripe without extents
>    write:   P =3D new data ^ old content of the source
>    target:  never gets that old content, so P does not match

This can be explained by an ASCII chart better:

All unrelated sectors are skipped.

                           sector 0

    data stripe 0   devA   0xff   <- replace source
    data stripe 1   devB   0xff
    parity          devC   0x00

    replace target  devT   0x00    <- replace target

Where sector 0 of the vertical stripe is not covered by any extent.
The content 0xff are just some garbage left from previous extent, which=20
is now freed.

Then a write happens to stripe 1 sector 0:

    data stripe 0   devA   0xff
    data stripe 1   devB   0x5d (new write)
    parity          devC   0xa4 (updated parity)

    replace target  devT   0x00 <- No update as no write to stripe 0
                                   sector 0

After replace:

    data stripe 0   devA   0x00
    data stripe 1   devB   0x5d
    parity          devC   0xa4

Now Parity no longer matches.

Then the device of data stripe 1 is missing, rebuilding:

    data stripe 0   devA   0x00
    data stripe 1   devB   0xa4 (rebuild from data stripe 0 and P)
    parity          devC   0xa4

Which is not the correct value.

>=20
> [FIX]
> Send all data sectors that P/Q cover to the target. The RMW already has
> them in memory.
>=20
> The RMW cannot verify metadata or NODATASUM data. If the source has wron=
g
> or stale content there, a sub-stripe write to another data stripe also
> sends it to the target, and can overwrite a good copy.

One should not use RAID56 for metadata in the first place, especially=20
when we already have RAID1C3/4 for extra tolerances.
And we have no way to address NODATASUM data anyway.

So I think your later counter argument to sashiko is correct.

The low priority complaint can be addressed in your next update though,=20
it's not a big change and can skip unnecessary spinlock as we know there=
=20
should be no bio covering P/Q stripes.

Thanks,
Qu

>=20
> Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> [ Torstein: split from one patch, one lookup for data and P/Q, new commi=
t message ]
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
> ---
>   fs/btrfs/raid56.c | 12 +++++-------
>   1 file changed, 5 insertions(+), 7 deletions(-)
>=20
> diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
> index 60f270c3a339..2d8874a5e879 100644
> --- a/fs/btrfs/raid56.c
> +++ b/fs/btrfs/raid56.c
> @@ -1448,13 +1448,11 @@ static int rmw_assemble_write_bios(struct btrfs_=
raid_bio *rbio,
>   		if (!test_bit(sectornr, &rbio->dbitmap))
>   			continue;
>  =20
> -		if (stripe < rbio->nr_data) {
> -			paddrs =3D sector_paddrs_in_rbio(rbio, stripe, sectornr, 1);
> -			if (paddrs =3D=3D NULL)
> -				continue;
> -		} else {
> -			paddrs =3D rbio_stripe_paddrs(rbio, stripe, sectornr);
> -		}
> +		/*
> +		 * P/Q cover all data sectors of the vertical stripe, so the
> +		 * target needs this one even if we got no bio for it.
> +		 */
> +		paddrs =3D sector_paddrs_in_rbio(rbio, stripe, sectornr, 0);
>  =20
>   		ret =3D rbio_add_io_paddrs(rbio, bio_list, paddrs,
>   					 rbio->real_stripes,
>=20

