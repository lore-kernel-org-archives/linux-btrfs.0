Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360307;
	b=2cCle48VrOyvvoTulJYLVEoMqXswbTJoTEG+ED4r59KLEchguYZl3dz3kjorXOOz9N2W
	 BYvTYk2AiBYw2LLuarG6w+VkHPmSR8KmZIYe0HdNgJQ6KBDv8jBpYVxU6zanSoEKpa9UM
	 XjlUY5kq/tUZSdGBfV//tc0aDjcobLLrpZD7m4GzrkO4llvh0IQO8O5jwfub+oQ6qCuV3
	 djiL6RU52lfxlxywWnmf3fS4h21FEuDoabYsT2xd2z1+svmxUGI/kgon44n9o3eWypgGK
	 KU/pa0DwtuCHncSUnS/IdRnOC+OEpFlBeHHTVB5UI5KlgTmOrgAZfIgFyzhoteDGPxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360307;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=4rcqbiFGCLaYjwB01oMxkA8XB2JQGTuw3LebluMLjKU=;
	b=SuOkAT5VnEKvhNqtRkUyi5fWDlZi5Dpm5/EV5vbqZi0+vpgtS6j211el1kXDnbAvlbGm
	 lQospzSxx95AGH1GTtfon70+hXDmJK+FWIYr4hYoE3vkXgKanc5Tp3UZLUVahHnCwsGih
	 4NKWE9lfdQ9tv1MZ6971NFZUBMsvJywaWuC1yDJwdvCeG2DRZcz73vVCykW0m16S5B5EO
	 e4v5X5TRBzItCQ3zqF6oA1YkNQP7hcxJ9F6zjcIJij+WBRdkyEO+/PqVB0xPPggIl5ldX
	 G5+tNlSMPJBPayyvkmj2vBNe99aoDZ12CONuYs9vnIL43W4xWLU5Vbwx0AOH+IoLfqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=NQuEY9Cl;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB5C606A321
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB5C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=NQuEY9Cl
DKIM2-Signature:  i=1; m=1; t=1798360305;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:PnsH0rtnGhUI7I9uBtHeosBgmdmO
   ezA8r07WszFVOY/RAQ1SoEgcGQYipmflE2tQTh234LlUbgw2V17SeUQlOICFlWR/14ukosfTX+p
   iJhGiOqSL29bXgvdtp19v2oFprV0hrK4ZVLSzFQheCl099fdJaEhnvL0vUfbH1Vlenj5Kp/EYtb
   ktLf6BeEt18jiC+pUyjX1X9cwZ05CdGUO9YTauvd6aoNVsRGNXWgde+He1+Lv9SqYK9GHLPwXhS
   OROafJGCwLBHlU23GWET7LRGDFY/OmAq5whQ0e/enXy1FuUWBOT3s4/Ru7n5iSwbq0ih+WEoNh+
   xWQWMApWwzgSHg==;
Message-Instance:  m=1;
 h=sha256:
   wa8agX8/vqfayGjyOvhj7ahOzaWsjJO9ynrfYfr90t0=:
   KN/ac7joq/kv9u7fwN1Y/gcMDzIGWmpVgHpC6ms8Rdk=,
  sha512:
   tKC/0pK2yBFcSeDqX4bPzSAwzcdd9dJbgKJMQgbrga+txlGiXsp9Wy38GYztxCZhDYkAt6h5M9vwHu22lvotOw==:
   770+cF59B8mgpd4hOfZMocoyh5SM7QgRwd/mxxZEPGKAY34yc/eqUIuxBIthq9xLoiQzhVBP3qry9LtpdVax4A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798360300; x=1798965100; i=quwenruo.btrfs@gmx.com;
	bh=4rcqbiFGCLaYjwB01oMxkA8XB2JQGTuw3LebluMLjKU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=NQuEY9ClSM1KK4kj325lXSFTD77E+E+PHXoTJbkgWv7P0iA7eVqWJBcS5ye0NFIQ
	 roer6LABC/Xqx09nucYQhj9ZTxS4X9PRSqbppZ5x1M+Zldr2VNuOmnFNdt/0rIYaP
	 1RgWIaoxwmEZJudrnTm56xAwODeLBk+q2GW+jBnTb0s+/6lX9rlXtFhynU/8bWz3V
	 osg1NJJuKmFh6BgkVXPlTJwcKkZiR9ACEDmU8VX3qFrdidX/lf/z0onEIDf50xRhD
	 iTfETuCBKuiq2ffxt1LfszeLDWoKJuLLO0TYs8se5tA8ARQTlAvVRNuHEI+LaVkiz
	 VpbhbW1G7W5sAo52tg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MbzyP-1yKuV21sa7-00lVk1; Sun, 27
 Dec 2026 09:31:40 +0100
Message-ID: <5119cf53-2bc1-46c0-9321-2da0f090f407@gmx.com>
Date: Sun, 27 Dec 2026 19:01:35 +1030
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
Subject: Re: [PATCH fstests] btrfs: test the available space after a missing
 device was replaced
To: Christoph Berliner <caberliner@gmail.com>, fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Qu Wenruo <wqu@suse.com>,
 Zorro Lang <zlang@kernel.org>, Anand Jain <asj@kernel.org>,
 Filipe Manana <fdmanana@suse.com>
References: <20261227074115.245350-1-caberliner@gmail.com>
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
In-Reply-To: <20261227074115.245350-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:7QIbqx7iQBcansO1F1XUukkCzvSZHU4FHYkeRzjUbVks4gQMCS+
 G7rAoyWCSvXwBARFr1E1XrFC23W6vuq7maUgSsVunHSKxjangIOrU2nOfeaoRRcIsByc45C
 u1BfTRhqAzk7JGDmG939z/HoFUmC7NjNfpsoL5Co8mnyme9zVZsvLwj5Pua1jjZ6yX3+5W8
 r16EYqQBYxhe30UljtRzw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:AkQcLWoZxRc=;SqBDxGrT33znlF5WK+yG5hUnQ4T
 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



=E5=9C=A8 2026/12/27 18:11, Christoph Berliner =E5=86=99=E9=81=93:
> Replace a missing device of a RAID1, and then a second device without
> unmounting. On an unfixed kernel the second replace fails with -ENOSPC, =
as
> the space of the first new device is not taken into account.
>=20
> Also fill the filesystem before the missing device is replaced, and chec=
k
> that new data can be written after it.
>=20
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
>   tests/btrfs/405     | 83 +++++++++++++++++++++++++++++++++++++++++++++
>   tests/btrfs/405.out |  2 ++
>   2 files changed, 85 insertions(+)
>   create mode 100755 tests/btrfs/405
>   create mode 100644 tests/btrfs/405.out
>=20
> diff --git a/tests/btrfs/405 b/tests/btrfs/405
> new file mode 100755
> index 00000000..bf60958c
> --- /dev/null
> +++ b/tests/btrfs/405
> @@ -0,0 +1,83 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
> +#
> +# FS QA Test 405
> +#
> +# Replace a missing device of a RAID1, and then replace another device =
without
> +# unmounting. The second replace must be able to use the unallocated sp=
ace of
> +# the first new device. The same goes for new data, if the filesystem w=
as full
> +# before the missing device was replaced.
> +#
> +. ./common/preamble
> +_begin_fstest auto quick raid replace volume enospc
> +
> +_cleanup()
> +{
> +	cd /
> +	_scratch_unmount &> /dev/null
> +	_btrfs_rescan_devices
> +	rm -r -f $tmp.*
> +}
> +
> +. ./common/filter
> +
> +_require_scratch_dev_pool 4

> +_require_scratch_dev_pool_equal_size
> +_require_scratch_size $((3 * 1024 * 1024))
> +_require_non_zoned_device "$SCRATCH_DEV"	# the test needs a size of 300=
M
> +_require_btrfs_forget_or_module_loadable
> +_require_command "$WIPEFS_PROG" wipefs
> +_require_xfs_io_command "falloc"
> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +	"btrfs: update available space after replacing a missing device"
> +
> +_scratch_dev_pool_get 4

Shouldn't we only get 2 at the mkfs time?
And with _scratch_dev_pool_get 2, you can use _scratch_pool_mkfs().

> +devs=3D( $SCRATCH_DEV_POOL )
> +
> +# Create a RAID1, lose its third device and replace it.
> +# The system chunk is on the first two devices. The first one stays sma=
ll, so
> +# there is not much space for RAID1 chunks while the third one is missi=
ng.
> +# $1: "fill" to use all of that space before the replace
> +replace_missing()
> +{
> +	# The layout depends on these options, so ignore MKFS_OPTIONS.
> +	$MKFS_BTRFS_PROG -f -b 300M -d raid1 -m raid1 ${devs[0]} ${devs[1]} \
> +		>> $seqres.full 2>&1 || _fail "mkfs failed"

And we should use _scratch_pool_mkfs(), as the current command can=20
easily override other mkfs options like sectorsize/nodesize and other=20
unrelated features, causing less coverage.

> +	_scratch_mount
> +	_btrfs filesystem resize 2:max $SCRATCH_MNT
> +	_btrfs device add -f ${devs[2]} $SCRATCH_MNT
> +	_scratch_unmount
> +
> +	$WIPEFS_PROG -a ${devs[2]} >> $seqres.full
> +	_btrfs_forget_or_module_reload

Are they overlapping in functionality? We only need to either wipe or=20
forget.

> +	_btrfs device scan ${devs[1]}

And IIRC if we wipe and wait for udev to settle, we do not need to rescan.

> +	_scratch_mount -o degraded
> +
> +	if [ "$1" =3D=3D "fill" ]; then
> +		for ((i =3D 0; i < 100; i++)); do
> +			$XFS_IO_PROG -f -c "falloc 0 8M" $SCRATCH_MNT/old$i \
> +				>> $seqres.full 2>&1 || break
> +		done
> +		[ $i -lt 100 ] || _fail "the filesystem is not full"
> +	fi
> +
> +	_btrfs replace start -B -f 3 ${devs[2]} $SCRATCH_MNT
> +	$BTRFS_UTIL_PROG filesystem usage -T $SCRATCH_MNT >> $seqres.full
> +}
> +
> +replace_missing
> +$BTRFS_UTIL_PROG replace start -B -f 2 ${devs[3]} $SCRATCH_MNT \
> +	>> $seqres.full 2>&1 || echo "second replace failed"
> +_scratch_unmount
> +_check_scratch_fs
> +
> +replace_missing fill
> +$XFS_IO_PROG -f -c "falloc 0 100M" $SCRATCH_MNT/new >> $seqres.full 2>&=
1 || \
> +	echo "no space after the replace"
> +_scratch_unmount
> +_scratch_dev_pool_put
> +
> +echo "Silence is golden"
> +_exit 0
> diff --git a/tests/btrfs/405.out b/tests/btrfs/405.out
> new file mode 100644
> index 00000000..bae761d2
> --- /dev/null
> +++ b/tests/btrfs/405.out
> @@ -0,0 +1,2 @@
> +QA output created by 405
> +Silence is golden

