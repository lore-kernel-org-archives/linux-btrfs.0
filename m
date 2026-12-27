Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359165;
	b=l+CAFbOTSSNOm5zLiuzafdj6bd0jETiHVjACepa1Bxx9mFWK0gVffwalJZnhKRHwTsVH
	 X7WUGEU9O7hCRDYdfFLH55UPmqovZ7dktZ/XZkjUTEF2eoeL/del/BtUwrJWDcZiXOTzx
	 cjOb3KUFEUboOvRNb6Y/QnOAc/GYBNXYsy1GNdAXEvcy8/5EOu49wcTprabjruOxwnws4
	 vCSVzDJTGyGl37VG2LIYKeozD+CrAgQYk7XNOh6sF4R1zQiAUb6ZliR7nZrX1ccC5Kr3l
	 8Q0Pnh1mk/DvVbk8M2MqxZ49o/uaGQRZDjtffOt0tbSGsov6jXXMPn4doaittQnC2Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359165;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=nZxIm6xYutsBKwradwSDGuRCQch7eD5qkgidFpGbig8=;
	b=nSvXkVpduN3nZik2F1hITvIc6YbRjuTcLq2BcPFAKSubARc/qRhD4ilCT2SD3Elh82f8
	 5gjJ1gGPRr321PnwbLYz8MDMqHBLv51WYyrnHHCHH68RCxZVN/1ZKw8G+Ywf1luLN1ttZ
	 1hywunvXioGH9/NqSwI1vzKk1CGxJBIUHFIdza+voF2596BAXHiGvQl0DDhsya4r3b4Uw
	 1LGYUOUUiL7cWlgNvGs1Ve6povXaS3Xt0KDWzJAGj5wnnlMj4CW3uWOQfeMRz9WS1cV+8
	 q1il6/M5SMJfie5E54bfyukLamvpG95fHofOxliqtIxLkGXfqbxS2ZEEPrwUANl8w/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=kgyiCtuS;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD7F606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=kgyiCtuS
DKIM2-Signature:  i=1; m=1; t=1798359162;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:Arv/cum2VHsKAoOBh8Hq/O3hU3TU
   xTutcNGYDebvsooFyGFctaQfv2vZIHnfdLLycKDZnLxnXD0farXCrKHaBSl89rKsphRHBkT7lmY
   qdI2HqgO19y3Jznw8hduNli8S6PGL2UdD1mckSg9E8aB41aD4cS6T6A4J4Yx5KpCileoTrA+UhB
   cyj/z3TB5zp+J9F6u10lJlKys72b78b4ZVqmW8flhh4oh98S1NW4NG6a09heRMjX8fAOstTQBSt
   GJRIex8LbmwRj6hSN0Dhr9pCtHAredFfFZuQpgeEar8nG9Nzw0mvHhN7KO/7CBY6fF9zb7cXYFZ
   pWEp+2mcPA6YLA==;
Message-Instance:  m=1;
 h=sha256:
   qy8PwLpafXODtpTJbfgwmYLCc2HusjibspyJCsKXxug=:
   Enk4tcfc8JMg6sbtOzC/0oBhLY7+UbU4V76S2m2ntno=,
  sha512:
   V5ozO4YNlltoK//UQUL28aoGaucu8rehdVuqCKrhcjWyglSnH/PnreEmeyDd0w98BsRRhZiiySUJaxKnGYbiPw==:
   CqB0MJ4lRGNozwMU7aBrhkK5JIMegZWTiq03P2dDpaI2tvyDGkLzChxH2NoySynMNbAkq3atVxWPSLPoMESX6Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798359162; x=1798963962; i=quwenruo.btrfs@gmx.com;
	bh=nZxIm6xYutsBKwradwSDGuRCQch7eD5qkgidFpGbig8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=kgyiCtuSj48AukqcXFmVQr08+qUQVYBK4CJYaifKNU2aCWLpW4GXGCRw172hX7i6
	 WWekR+n84OxkAZAdzLKrWasEPGcsD99hlKRwlaYKMl+9UthVzbHGC0/M80gPMWnAc
	 7sD9XdTp07cXSZt0Ezr50d9YZorgQLSCpk35J+zQB04sJrQWD0eiyx3wXfgBEyEtY
	 5C6hSvK7XoJ2Mw3nw+YDyDMSBJ2mzJGrmDqkiFP2pLIgXE9zujl1vzJCgRmkJ5Ojl
	 WObabcZOJCaUf5OLh584ynLn6fn7lns2vzp31/bFWTscnhu+UUD2dgho3wPhBZ8Np
	 hIPQcK6PVeEGx5CT3w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MBUmD-1xd5ao39LD-00AAUS for
 <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 09:12:42 +0100
Message-ID: <1ba1e8a9-5d1e-4786-a5ee-422723c16bc1@gmx.com>
Date: Sun, 27 Dec 2026 18:42:39 +1030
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
Subject: Re: [PATCH] btrfs: update available space after replacing a missing
 device
To: linux-btrfs@vger.kernel.org
References: <20261227074114.245323-1-caberliner@gmail.com>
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
In-Reply-To: <20261227074114.245323-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ZtgBk5Qdo+EH00UiPcGrKBhXcnl3kh+K2YDHF2oKG4/HbkMGg/U
 w7UWX9UgUzgauEmVrbtfO5wJXayJqAL17HuFAQoh4IrANvb2tVhRTq9cQP/wTJFw6W3ukBE
 Gge3yfYZGAExmfYQIBy6909hfXT6+PbUzE7Et0eZX/B2n9tbqvP1GyyyYuuRN3ARtj1XbV/
 J8KxZIXEsmVVKODDVtg+w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:bPdWoN/ZA4A=;DwHldFeZzG0K+Sk2AMyaRSYcw4S
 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
 4H4pxNhTATGs=



=E5=9C=A8 2026/12/27 18:11, Christoph Berliner =E5=86=99=E9=81=93:
> btrfs_update_per_profile_avail() only counts writable devices, so a miss=
ing
> device is left out. When it has been replaced,
> btrfs_dev_replace_finishing() adds the new device to the alloc list, but
> does not update the values. They stay too small until the next update, e=
.g.
> when a chunk is allocated.
>=20
> The next replace can then fail with -ENOSPC, although there is enough
> unallocated space:
>=20
>    BTRFS warning (device loop0): scrub: failed setting block group ro: -=
28
>=20
> btrfs_inc_block_group_ro() needs btrfs_can_overcommit() to set the only
> system block group read-only, as btrfs_chunk_alloc() never allocates a
> system chunk.
>=20
> This script loses and replaces one device of a RAID1, and then replaces
> another one:
>=20
>    mkfs.btrfs -f -b 300M -d raid1 -m raid1 $dev1 $dev2
>    mount $dev1 $mnt
>    btrfs filesystem resize 2:max $mnt
>    btrfs device add -f $dev3 $mnt
>    umount $mnt
>=20
>    wipefs -a $dev3
>    btrfs device scan --forget
>    btrfs device scan $dev2
>    mount -o degraded $dev1 $mnt
>    btrfs replace start -B -f 3 $dev3 $mnt
>    btrfs replace start -B -f 2 $dev4 $mnt
>=20
> With devices of 3G, only 195M of dev1 can be used for RAID1 while dev3 i=
s
> missing. calc_available_free_space() subtracts 10% of the writable space=
,
> 337M, so nothing is left for overcommit. This is still the case after de=
v3
> was replaced, although dev2 and dev3 now have almost 3G unallocated each=
.
>=20
> The full flag of the space infos is not cleared either. If the filesyste=
m
> ran out of space while the device was missing, writes still fail with
> -ENOSPC after the replace, until something else clears the flag, e.g. a =
new
> mount.
>=20
> Fix both when the replace has finished, like btrfs_init_new_device() and
> btrfs_grow_device() already do.
>=20
> Fixes: c84053d9f7f7 ("btrfs: update per-profile available estimation")
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
> total_rw_bytes and free_chunk_space do not include the new device either=
,
> until the filesystem is mounted again. That is older, and not changed he=
re.
>=20
>   fs/btrfs/dev-replace.c | 4 ++++
>   1 file changed, 4 insertions(+)
>=20
> diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
> index 0a69d279a02..0a679510591 100644
> --- a/fs/btrfs/dev-replace.c
> +++ b/fs/btrfs/dev-replace.c
> @@ -22,6 +22,7 @@
>   #include "fs.h"
>   #include "accessors.h"
>   #include "scrub.h"
> +#include "space-info.h"
>  =20
>   /*
>    * Device replace overview
> @@ -993,6 +994,9 @@ static int btrfs_dev_replace_finishing(struct btrfs_=
fs_info *fs_info,
>   	 */
>   	atomic_inc(&tgt_device->dev_stats_ccnt);
>  =20
> +	btrfs_clear_space_info_full(fs_info);
> +	btrfs_update_per_profile_avail(fs_info);

I'm wondering can we only do this after replacing a missing device.

For regular device replacement, it should not cause any new RW spaces.

Thanks,
Qu
> +
>   	/*
>   	 * this is again a consistent state where no dev_replace procedure
>   	 * is running, the target device is part of the filesystem, the

