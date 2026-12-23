Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018384;
	b=nLhejHBFh1oXynH08XYWBQcrj6SIF+HNFOsjzwAV9ao8PdXLTR3pBAw+80TVCellI3Bf
	 T9JzmBZQ+XMU7j3xxVFg3ztXGxFqFyDZm+AOiXjOqsaQ+4/ictU3TLmdBomrJW+S0alJb
	 LbkOccuyy72cKEIGbQZCCEtIp8LlykqPjZW8+y9cqqNjDHHavVCSRGA9LF3pn/M7NvzUi
	 Ox1k0KuIAM7FiDyU9zTfRjlVVimysoA9YoFj+O1NepXSL/pW0wGc44BMssE9HR0H8++8X
	 3xFh24g4874UOUTKPLp1PEtb68i0Sl87gf9eFuxUdNnMtoDP3IIIS1BffAFtVzFYvxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018384;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=A3tDO3zsQHwY5JfrYT2AW7hisDW0EAVwfcaAZ8lk8oU=;
	b=3eT7vKwPG0BwqmgUAbpk6IW4ew0sHnzNgzwK+7mWhFxEKBJPp+J+ujYQNFWaoNJbYpLC
	 hxtxI5A41wto4RJYWYNUDkI9YVNyPcfS+Eq2+ZX7hnLOMdFtPoZeljyY9hY7EijnMK/Bi
	 xCfwOLtDoWQ+MMsKziXsQ/nOKKVXkdFlZRe4q3SjJGYagDxSSlgzVpk4KQV7S2bcJ+8uT
	 y0pfPYTe3/xnDrhHM+yese5CBSd2Dz/BsB4dg4CbQPaUA3+PfU7/EpNJ53vLRERmcre5z
	 0Ebf8SCi+vmCPLnppGjlWq2bE81MQK8C/K8abrM6CHroIWCTyrJ0yFu/fHZk+uJkRxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=YTkjA0pA;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47932606A680
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 09:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47932606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=YTkjA0pA
DKIM2-Signature:  i=1; m=1; t=1798018381;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:d3C0G+IdMMclvdIoNTNQkbxoFJsA
   6SgpD7bX+RaGtIumdcRZiJWVgUBIVJKKH+SJDIIN8bywS/G4XATcBHQPgeSoGSbUPJJklypCScg
   p5Gjqos26CXvgR/LCQqh3IMbenNucqRqr4Bu1uN4aCBJKAL1RHov6n6j0yWFXAiiARhg6TRHlYL
   OJzzndahoK3IzhWD7fG8HE9DiumIvRQ1m6S1RF0Lx7j0vuRR0YMDPWz88GCFvL3RfXhkr7UR1KE
   akQ+2GEZik8hnURxeZXcVWCgPjrkbVcxTFmCWQXawYpoGNaCfnjkHHz199ya5RFeBaH+m9if3My
   N/19BLZQVH2U0A==;
Message-Instance:  m=1;
 h=sha256:
   YzxB0tUGPx7rORbVtEk//SvGyC3SkoSYoVRi0KyEAIA=:
   OVpAVOUXRDMe1V5s46ZJFK557dytL8PZZwrlGiuB/LI=,
  sha512:
   SqzyMXzt54RLpAWbXkK/TZpB1qrWHjJXfyx7lwreu4U4pxjxvXP27eAvk6ObxrL9GAsgcw3+tAxWxM53ggXHsw==:
   7BQqMT3qwNT2nqJKwGZZGlNYx3UZM+jAOQjeQ+sj/rRjn1IBXqUgY2kfura5AIKzDECZZmTkAuSFbUXPHeyzlQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798018380; x=1798623180; i=quwenruo.btrfs@gmx.com;
	bh=A3tDO3zsQHwY5JfrYT2AW7hisDW0EAVwfcaAZ8lk8oU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=YTkjA0pAokKZb2LN48hrdhjgJlRHofFoTxp7uCryL2lE9bVKwaI+oas5/HT0F0iK
	 +15PVlzTf+WZ2x14r5MT7OsQlgE9CjatbUS5sk7HYlh683/EleIUG69ZleeiU26gv
	 BKElO/Fo60R57viZbdgP2DRpUHZP2TYwRlVeRwS4G+aXuf2XqFsE8Q02+EYKr6s2T
	 qmf21T//LjNibMp2M3SvoqDe7PgYqgcWFtsezbl0s5UjwZh7YVpjLCg4PJ/W2nDmS
	 2+vBA1ksV0Ge53bgVJppy+ZFavcwxwH88Z0CPn1yzdmaQ/pc2GBTHLvNHL4W3GKvb
	 Nq3396P6OvkJlGcTsQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MdvqW-1yFuRx2VPC-00crHv; Wed, 23
 Dec 2026 10:33:00 +0100
Message-ID: <3cfb8e06-d340-4c75-8c78-699997228553@gmx.com>
Date: Wed, 23 Dec 2026 20:02:56 +1030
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
Subject: Re: [PATCH v2] btrfs: scrub: do not mix up missing devices during
 replace
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>
References: <20261223090100.365002-1-caberliner@gmail.com>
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
In-Reply-To: <20261223090100.365002-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:nwKjNHM96Cy/j6D7l6AurHCjMDBBlLeCCr6vpOyfNvB+G6hv5o8
 NnUtIO5n6jpICfUiYeGuebJkMglUGN+8M/Jd3o9q13iyVYrxI9H+tWbAaUFUtKZh5zKeemu
 RAm2ET91BzcwoRhfVSi1vzljX76meROM4Gwnk+uBFPzzQSK+G0gaFvJwoAP2bsr2Vm4opO7
 PujgGmJdP4V9L+XDeVp8A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ms05xWHUrkQ=;+x6SnsIQmEXziJj+1WZtf022GJK
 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
 ZOJ7LJ43gWjdbck



=E5=9C=A8 2026/12/23 19:40, Christoph Berliner =E5=86=99=E9=81=93:
> scrub_chunk() looks for the stripes of the scrubbed device by comparing
> the bdev and the physical offset. But the bdev of a missing device is
> always NULL. So with two missing devices, the stripe of the other missin=
g
> device matches too if it has the same physical offset.
>=20
> scrub_stripe() is then called for both stripes. For RAID6 this also
> rebuilds the data stripes of the other missing device, and writes them t=
o
> the same physical offset of the replace target. If the wrong stripe come=
s
> later in the chunk map, it overwrites the correct data.
>=20
> With CONFIG_BTRFS_ASSERT the first replace already crashes in the RAID1C=
3
> system chunk, at the ASSERT() on smap.dev in btrfs_submit_repair_write()=
.
> Without it, both replaces finish without any error, but NODATASUM data i=
s
> corrupted.
>=20
> This can be reproduced with the following script, on a kernel without
> CONFIG_BTRFS_ASSERT:
>=20
>    #!/bin/bash
>    # Needs root and about 1G of free space in the current directory.
>    mnt=3D$(mktemp -d)
>    for i in 1 2 3 4 5 6; do
>          truncate -s 2G img$i
>          dev[$i]=3D$(losetup -f --show img$i)
>    done
>=20
>    mkfs.btrfs -q -f -d raid6 -m raid1c3 ${dev[@]:1:4}
>    mount -o nodatasum ${dev[1]} $mnt
>    dd if=3D/dev/urandom of=3D$mnt/data bs=3D1M count=3D64 status=3Dnone
>    md5sum $mnt/data > sum
>    umount $mnt
>=20
>    # Lose devid 2 and 3, then replace them one after the other.
>    wipefs -q -a ${dev[2]} ${dev[3]}
>    mount -o degraded,nodatasum ${dev[1]} $mnt
>    md5sum -c sum
>    btrfs replace start -B -f 2 ${dev[5]} $mnt
>    btrfs replace start -B -f 3 ${dev[6]} $mnt
>    echo 3 > /proc/sys/vm/drop_caches
>    md5sum -c sum
>=20
>    umount $mnt
>    losetup -d ${dev[@]}
>    rm img[1-6] sum
>    rmdir $mnt
>=20
> Without the fix, the second md5sum check fails.
>=20
> Fix it by comparing the btrfs_device pointers instead.
>=20
> Fixes: a36cf8b8933e ("Btrfs: remove the block device pointer from the sc=
rub context struct")
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Will push to for-next soon.

> ---
> No code change since v1, only the commit message is cleaned up.
>=20
> Changelog:
> v2:
> - Rework the commit message
> - Shorter script to reproduce the problem
>=20
> v1: https://lore.kernel.org/linux-btrfs/20261220181211.1017080-1-caberli=
ner@gmail.com/
> fstests: https://lore.kernel.org/fstests/20261223090000.365001-1-caberli=
ner@gmail.com/
>=20
>   fs/btrfs/scrub.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index 1a721623813..a7aa41cc6fd 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -2673,7 +2673,7 @@ static noinline_for_stack int scrub_chunk(struct s=
crub_ctx *sctx,
>   		update_scrub_stripe_len(fs_info, map, &sctx->stripes[i]);
>  =20
>   	for (i =3D 0; i < map->num_stripes; ++i) {
> -		if (map->stripes[i].dev->bdev =3D=3D scrub_dev->bdev &&
> +		if (map->stripes[i].dev =3D=3D scrub_dev &&
>   		    map->stripes[i].physical =3D=3D dev_offset) {
>   			ret =3D scrub_stripe(sctx, bg, map, scrub_dev, i);
>   			if (ret)
>=20
> base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f

