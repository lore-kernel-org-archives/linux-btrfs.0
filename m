Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149553;
	b=2VZPxlUQ0mIXlFI/6E6+bzv3KVxWu/QpH25ZGRul+iAF5jN1Vd7EFG7ppzBoiCdhp6YP
	 D+hdccUvCaxLd+px/TyWPqzUI7AubWVW1ns4DeXES0tXmUgrFvXfzs/SpassSvB/DbADQ
	 vsP1roOeU1ctIZkixp6XyEgdHnwm0eV7wBxPDVjuyeef/3vl3jUUvbx3SKrlkwfW4kqNV
	 TzKMS74qrhy7Eg3j2b6VXf3hfxk5Y1OTqANBFLXoKe61Ujp3Z4AHQxR/hT0mTfedZXi5a
	 xURJsMmt+rJInDJl1+b84zIhkP054aZSvHrxoLcEztYD0iRD4w3jgBtJEJF2qjr8qAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149553;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=zbW6Of6NOfBypcwejBcuLRW4qrJbX95/9di+dbSTxQM=;
	b=Fdkr968kX3mPXTt5VkGT0lC5IR7Q1LbrNwvO4Bl/jbpTZfzddhKcmuCY7uYEN8S7knLW
	 EAZrPOOIjAIy1jis+zzfCzj8KOFFgzf/CZ+v5+l22fnfuE0UzyGFgkf0MO66bEKffm+gT
	 4QfciL9jUAeMeWUtJ4C4WeWEyvGrSBJFszBS805ZOPdyM83LF0amtUQbZQ7gufr9XZW6G
	 wVH9pfUGaQIupJGY+wKVJF0jRVTbJJxwaUOff7YfMbNezwUPXthRMseq5GZCVFYG260DR
	 kl95NbK1u6IXqStO5RI9wgzS605N0BD9XAhbA/HBE/ucQW8wgnA1hOiz4NXQx487SSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b="I/3SVj2L";
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6208C606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 21:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6208C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=I/3SVj2L
DKIM2-Signature:  i=1; m=1; t=1798149550;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:Qe0V8SsqRy2g9hP2KGNsKS96GGEp
   mzNGiJC/WXIyN0GG3VGpJw+t+/kEUtTrCIxpOWVSQwTqxCG1H3XMw2lbfys9fA9rLmGGZx78j7p
   QVanjScAyKD6bQJiZZz5M+8DcQ1z7pX3O5ZLR4ngxgGv0iuxb0UFoL4tOW6KXuiRE9J1KVpXPIr
   FJQEDm1yOdMbh/GRC9FupiuCc+c7/bHLfdqTz/0HeeHhsYSQ384wGAphN77bOUQRXqTbJuoyXc5
   mhHNkt5sMUe/3p7RPyotHkNvaZARmcIw5YnyVZah7FLaJfC4rxrFBLs0mLmWYUzcJTfjdpCn/8p
   sCbcW3rN6ieXxw==;
Message-Instance:  m=1;
 h=sha256:
   R/3C+svek7vdZcvxA7ZHcKL6NARaCg716JYhBlZOtH4=:
   Be0lf/nAX/jHzwMnj3Hjd/kXSZgxM1bRrr4nyxHZZYo=,
  sha512:
   MHe1tpPtsuZagWqcXeniK5xk6pUbG+dP+LrXzZM26efVNGCSBJHNlzz9/yvk3jgJdR2wNXfCwWczgqT66hEPOA==:
   zIGKj3yAVSF8suA3QjqDhreInxkCqv3RmvgomQLCLUfswpzTsLAkLatey/2X3QCMGGcOxO/ms8WgjdXV1NcmVw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798149546; x=1798754346; i=quwenruo.btrfs@gmx.com;
	bh=zbW6Of6NOfBypcwejBcuLRW4qrJbX95/9di+dbSTxQM=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=I/3SVj2LfHwiS4rODzaFgv3RaTBPMZzY0r2xHT6GSe6UY98yJ65vBXDuPJ/PggmL
	 lqraSGXbA+VenFR4h9u2wyu4PtFFj7uXGb4d0Nl74BioEAV9oXFoVW4N861JaKvhd
	 MCEBG4Td8iEYyJahkCIGit4ojdftj87XEfuOpDpeM6ypT9aKXpUsLMx3G+yQjoYtG
	 ivStNzYzG+ZqeguhiGaOXEqaUfQmiJm9lQFBI0hHrlaOhx/jpL6y079Lq37+MG/1U
	 BqKscG46Ybxr93OCOhVjdUlj4mlqrXS9Q1/RmQ2nSWir5WLZDB4mWcrNDTQC5D3J2
	 iSLpl+eS02LZ8c+OMg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MC34h-1xUVxX0Ier-003xlV; Thu, 24
 Dec 2026 22:59:06 +0100
Message-ID: <6c19ecab-4a9e-4b99-8c9d-8750708081ad@gmx.com>
Date: Fri, 25 Dec 2026 08:29:03 +1030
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
Subject: Re: [PATCH v3 0/4] btrfs: raid56: read less for rebuilds
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
References: <20261224100735.564359-1-caberliner@gmail.com>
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
In-Reply-To: <20261224100735.564359-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:UK3e0a+GkIzu6AyZDrYWvoEM+kdfKyHmeZynb5DHwGKcwBLHSCi
 IQvyrEIyO55HlqLE87I0IdqUanyp/H8yXB/JePGHXS0ucTimYvH+A3v3+30z+j1gkY7k+6M
 loUah/ygqokoD9oxnI6dFobBg8chjUTQxHx347K74Y7gxNmctGtNG5YdbkAZvjzXMzFm0qz
 J74Lup/RodRi0/rYG+jYg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:6WiefWvO7GY=;9I7u8UyIBIrKLxA+HB41jPE20yT
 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



=E5=9C=A8 2026/12/24 20:37, Christoph Berliner =E5=86=99=E9=81=93:
> If a raid5/6 data read fails, the repair code asks for each block on its
> own, and each of these single block requests reads the whole full stripe
> from the remaining devices.
>=20
> Patch 1 fixes a hang of data reads if a csum tree block needs a rebuild =
too.
> Patch 2 only reads the vertical stripes that are needed, as suggested by=
 Qu.
> Patch 3 lets the read repair also retry the mirror that failed first.
> Patch 4 rebuilds reads from a missing device in one go. After patch 2 th=
is
> does not save any data, but a lot of read requests.
>=20
> Reading 512M in 4 large files and 52M in 2000 small files, 3 old hard di=
sks
> (ATA, 4G to 153G) passed through to a VM, data raid5, metadata raid1c3,
> first device missing, median of 3 or 4 runs:
>=20
>                           base   patch 1+2   patch 1-4
>    large files, read     5802M        683M        683M
>                 I/Os     90060       90206        7450
>                 time      677s        408s         59s
>    small files, read      581M         69M         69M
>                 I/Os     10222       10342        3284
>                 time       78s         14s         11s
>=20
> With the third device missing the large files take 344s, 260s and 27s.
> With all devices present they take 29s with all three kernels. The last
> column was measured with v2, the path without read errors is the same.
>=20
> For raid6 with 4 devices and one missing, reading 400M in large files
> (virtual disks, so without times):
>=20
>                           base   patch 1+2   patch 1-4
>    read                  5100M        600M        600M
>    I/Os                  78600       79300        6300
>=20
> Unreadable 4K blocks when reading a 24M file (buffered, 6144 blocks), 0 =
to 2
> unreadable sectors per full stripe (dm-dust), mean of 3 runs and of each
> device missing:
>=20
>                                   base   patch 1+2   patch 1-4
>    raid5, all devices present      229         149           0
>    raid5, one missing             1271         248         248
>    raid6, one missing              449         203           0
>=20
> With a missing raid5 device, a second bad block in the same vertical str=
ipe
> is lost, 171 blocks on average. Direct 4K reads fail for exactly these
> blocks. Buffered reads also fail for some blocks next to them.
>=20
> With raid1 and raid10 and a different unreadable block on each copy, 383=
 of
> 384 direct 64K reads fail without patch 3 and none with it.
>=20
> No new failures in the fstests groups raid, replace, scrub and read_repa=
ir
> (77 tests, one run each). btrfs/282 fails with and without this series.
> New tests for patch 2 and 3 are sent separately.
>=20
> The amount of data can be checked with this script. It shows 4533 MiB fo=
r
> the base and 533 MiB with patch 2:
>=20
> #!/bin/bash
> # Read a 400M file from a raid5 with one missing device and show how muc=
h is
> # read from the remaining devices. Needs root and about 1G of free space=
 in
> # $TMPDIR (default /tmp). Only uses its own loop devices.
> set -e
> dir=3D$(mktemp -d)
> mkdir $dir/mnt
> cleanup() {
> 	umount $dir/mnt 2>/dev/null || true
> 	for d in $dev1 $dev2 $dev3; do losetup -d $d 2>/dev/null || true; done
> 	rm -rf --one-file-system $dir
> }
> trap cleanup EXIT
>=20
> truncate -s 1G $dir/1 $dir/2 $dir/3
> dev1=3D$(losetup -f --show $dir/1)
> dev2=3D$(losetup -f --show $dir/2)
> dev3=3D$(losetup -f --show $dir/3)
> mkfs.btrfs -q -f -d raid5 -m raid1c3 $dev1 $dev2 $dev3
> mount $dev1 $dir/mnt
> dd if=3D/dev/urandom of=3D$dir/mnt/file bs=3D1M count=3D400 status=3Dnon=
e
> umount $dir/mnt
>=20
> # Remove the first device
> losetup -d $dev1
> dev1=3D
> btrfs device scan --forget
> btrfs device scan $dev2 $dev3 >/dev/null
> mount -o degraded,ro $dev2 $dir/mnt
>=20
> sectors_read() {
> 	awk -v a=3D${dev2#/dev/} -v b=3D${dev3#/dev/} \
> 		'$3 =3D=3D a || $3 =3D=3D b { s +=3D $6 } END { print s }' /proc/disks=
tats
> }
> before=3D$(sectors_read)
> cat $dir/mnt/file >/dev/null
> after=3D$(sectors_read)
> echo "file: 400 MiB, read from devices: $(((after - before) / 2048)) MiB=
"
>=20
> Changes since v2:
> - patch 1, 2: add Reviewed-by, no other changes
> - patch 3: new
> - patch 4 (was 3): report the real mirror number
> - patch 4: skip the reads of copy_remapped_data_io()
> - patch 4: update the commit message, it saves read requests
>=20
> Changes since v1:
> - new patches 1 and 2
> - patch 4: only for data block groups, not for reads redirected by the
>    remap tree
> - patch 4: also check BTRFS_DEV_STATE_MISSING
>=20
> v2: https://lore.kernel.org/linux-btrfs/20261223201201.1496716-1-caberli=
ner@gmail.com/
> v1: https://lore.kernel.org/linux-btrfs/20261222102239.289467-1-caberlin=
er@gmail.com/
>=20
> Christoph Berliner (4):
>    btrfs: raid56: do not repair data reads in rmw_workers
>    btrfs: raid56: only rebuild the vertical stripes covered by the read
>    btrfs: retry the failed mirror for each block in the read repair
>    btrfs: raid56: rebuild reads from a missing device in one go

Reviewed-by: Qu Wenruo <wqu@suse.com>

The remaining Sashiko complaints are all about comment and fixes tags, I=
=20
can handle it at merge time.

Thanks,
Qu

>=20
>   fs/btrfs/bio.c     | 36 +++++++++++++++++++++++++++++-------
>   fs/btrfs/raid56.c  | 25 +++++++++++++++----------
>   fs/btrfs/volumes.c | 42 ++++++++++++++++++++++++++++++++++++++++++
>   fs/btrfs/volumes.h |  2 ++
>   4 files changed, 88 insertions(+), 17 deletions(-)
>=20
>=20
> base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f

