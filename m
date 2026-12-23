Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020117;
	b=A6QdGs4ey+EMJNCMZlByZ6YqXFlpqE0fp6fxM3hPE2995nUHR8/lEbkBSe466Ouk+THB
	 EesAM5o+7dBi3aoeIhTfeFcopLZIY0IabUkJqCk8ndh2rHRd8syeoaeXTI147vxH9pW9A
	 nNtG6YheYAay2UcMj1Zy5nQVBurQWTSbGRBFC3qzrBBDvqz+3AbQGtQ/4R4BTH3qYhEDQ
	 vodg0ErxbkA71T4XKT5qe4DVHahmGhxUJB2ZekspHUn1GJ3lsYBMOYa8xEr4gsDxnXujW
	 qnF2KIzMCC1swTAzM7EYC/P3XCVpQJQvTQn67W0m7nZ44TuQ5Mpl2/b4fd/aySpmKog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020117;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=VjG2PMILM7Nnu5JjxmFg9H8QGXoLfbFtJZFJWl+fYHo=;
	b=xM091BFNzFhIsVFjtm7RMi4db+QNDJRkvpgy8VVXyhdT/Las//Bz1iroAHYhuVETNW8D
	 L7kmLRQhYfinFRFZxc3MBnMrxaVUABcSGN3rn4xaO5pFqSuh/kzYks7mBgf5kWS3bZvf/
	 PROByD+MYf92/im9sQ8zclNKJa/fBkViz6V2kojn5Ck4yDTbqMOo2XiSOFyeiKFAerXEG
	 Nii1oCvHIb7ngNtXDDuS5MXtLmsrp9nf3bIeZSmzPfKM/sCwCFkwp5+sRYAjN3alcTOK6
	 zTl2eos/gkd2JPqKgnaGZTsxljpKnZIGWbAck7LXhFhMR0pPaMfRNlPOKt7hMkOW9xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=NZJpXlt9;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC31606A33C
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 10:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC31606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=NZJpXlt9
DKIM2-Signature:  i=1; m=1; t=1798020113;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:VkF+LzxEhdBFgDb9hN57SDjwnY1o
   4yAjHDilCG2dVph0tvsqElDyuHPtcrIQdWr4zqHiTGY79A9GIp/wmjy9KRx41PsfbqvfL9Mpx6n
   rFEiQ9TJ65EG/+EmHton8E8DUV0Qw137AeYKltzN5SDTqvnKhUnwDWk4b3dLSLR3nJsa5xWlnYp
   a7uo9E2C4X1B+rkK+tHnk/B3o4Tbwz6GhFSG57nF02Q3RjL6uBqUqTee9oM42ylS6MhjPZe1A79
   PrVTk6/VOZjiOh6jHkjfM/1E3KuCtSsAUFAm8INqS+MNk+wlI7iNxtfYKtJIt/uIYun0SypjP6a
   lgcxIMDZoigTbw==;
Message-Instance:  m=1;
 h=sha256:
   8Om2GPD7DphcraGbyQ+kHRbw+DK0IOY1K8X7z6VE0jg=:
   M6sHGIT7TvfGO+h9APWbm2gdERacT3qXZgSG3PnW3e4=,
  sha512:
   W5Jg2UzmDcjXHRzV/kbL8Ph7SWsqLADeGVCOkubmT0mk6RCgy6Iq+Egj40CFoNxCw+5NFWSZuZEY4pPE9BST1A==:
   v+HoP1Ycf2maSW5i50wL8Q4Z4BhaBZHxAZgru8c9aCa5SzOa0aHzQkk5dhk10BSWQ0umqf2LAZrt5Ye6ZoSlnA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798020102; x=1798624902; i=quwenruo.btrfs@gmx.com;
	bh=VjG2PMILM7Nnu5JjxmFg9H8QGXoLfbFtJZFJWl+fYHo=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=NZJpXlt9nATANNgMoTkpfuQxrMWT/n9BQx2yg308+DjcD0vLGV6lQOHnG4alekJO
	 KN7/yFuN+r6bA8DRrmUIO4i0qy1eErFFdNGcOC2UhGyXJmsnkIcDPqqGHTpvbvV+I
	 rQPAeIZP3AYHh6YxrgrPFGy/6d7J8Hpfimgo4cSTjD012lIqlptj2pJDBnj4f99xO
	 wbO9nhxX2PMeTnU4Z4OicGAopVYbwCFcnL/iuL4SBrAXRjqKAK3spcMWZm8P+GSPm
	 YxxzdrUs2OnZJDrvgk+o1X3biT++0VKQuUd+/gVFBDddFgxLuekom2NNDKCkP8zKd
	 +vsDiR2eJb5f6Wua1w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1Mof9P-1y8VKB0BAX-00gbXe; Wed, 23
 Dec 2026 11:01:42 +0100
Message-ID: <b8892f2a-dc44-429d-8971-ed35262bb171@gmx.com>
Date: Wed, 23 Dec 2026 20:31:38 +1030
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
Subject: Re: [PATCH fstests] btrfs: test replacing two missing devices of a
 RAID6
To: Christoph Berliner <caberliner@gmail.com>, fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Qu Wenruo <wqu@suse.com>,
 Zorro Lang <zlang@kernel.org>, Anand Jain <asj@kernel.org>,
 Filipe Manana <fdmanana@suse.com>
References: <20261223090000.365001-1-caberliner@gmail.com>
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
In-Reply-To: <20261223090000.365001-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:XYbpwlvn0CN2CypVCpya+fF66iGf9MotGAOu6YN0LtsQVdEfbpX
 P2w/vAYvpZC3j31tzZWtYr0R0L01V5H9Drbir6m4fp0ls5CRYp2Oclm38+V69KfptzvXreV
 9/d6sd3mzWstB4bjMx/fpSDSeEcu7WVQ98xf26no990Z5p6G7WnFMrwYJLlak2PoKAf2nKE
 fwqON7a6KB/47HqDeRicw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:8VERHr0pQQM=;bEUWpkPCLc2haqOL+moyIJEq8i0
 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
 cUBn2A87uamI7b5z2Jv5e2g/



=E5=9C=A8 2026/12/23 19:39, Christoph Berliner =E5=86=99=E9=81=93:
> Remove two devices of a RAID6 with NODATASUM data, replace them one afte=
r
> the other and verify the data.
>=20
> On an unfixed kernel the first replace also writes the content of the ot=
her
> missing device to the target. This is fixed by the following kernel patc=
h:
>=20
>    btrfs: scrub: do not mix up missing devices during replace
>=20
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
>   tests/btrfs/365     | 92 +++++++++++++++++++++++++++++++++++++++++++++
>   tests/btrfs/365.out |  2 +
>   2 files changed, 94 insertions(+)
>   create mode 100755 tests/btrfs/365
>   create mode 100644 tests/btrfs/365.out
>=20
> diff --git a/tests/btrfs/365 b/tests/btrfs/365
> new file mode 100755
> index 00000000..201edb45
> --- /dev/null
> +++ b/tests/btrfs/365
> @@ -0,0 +1,92 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
> +#
> +# FS QA Test 365
> +#
> +# Test replacing two missing devices of a RAID6 one after the other. Ma=
ke sure
> +# that the content of one missing device is not written to the replacem=
ent of
> +# the other one. Use NODATASUM data, as data with checksums would be re=
paired
> +# when it is read.
> +#
> +# With CONFIG_BTRFS_ASSERT a kernel without the fix crashes.
> +#
> +. ./common/preamble
> +_begin_fstest auto quick replace raid volume
> +
> +. ./common/filter
> +
> +_require_scratch_nocheck	# checked after each order
> +_require_scratch_dev_pool 6
> +_require_scratch_dev_pool_equal_size
> +_require_btrfs_raid_type raid6
> +_require_fs_sysfs_feature_attr raid1c34
> +_require_btrfs_command inspect-internal dump-tree
> +_require_command "$WIPEFS_PROG" wipefs
> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +	"btrfs: scrub: do not mix up missing devices during replace"
> +
> +devs=3D( $SCRATCH_DEV_POOL )
> +_scratch_dev_pool_get 4
> +
> +# The two devices can only be mixed up in a chunk that has the same phy=
sical
> +# offset on both of them. Check the chunk that contains the logical add=
ress $1.
> +check_data_chunk()
> +{
> +	$BTRFS_UTIL_PROG inspect-internal dump-tree -t chunk $SCRATCH_DEV | \
> +		tee -a $seqres.full | $AWK_PROG -v logical=3D$1 '
> +		/CHUNK_ITEM/	{
> +			start =3D $0
> +			sub(/.*CHUNK_ITEM /, "", start)
> +			use =3D (start + 0 <=3D logical + 0)
> +			if (use)
> +				split("", off)
> +		}
> +		use && $1 =3D=3D "stripe" && $3 =3D=3D "devid" { off[$4] =3D $6 }
> +		END		{ exit !(off[2] !=3D "" && off[2] =3D=3D off[3]) }'

Not sure if it's because I'm not an experienced AWK user, the AWK script=
=20
looks pretty hard to read to me.

If one day dump tree changed the output, I'm not sure if I can handle=20
the update of the awk script.

Could it be replaced by something like the one in btrfs/237?

Otherwise looks good to me.

Thanks,
Qu

> +}
> +
> +# $1, $2: devids of the missing devices, in the order they are replaced
> +workload()
> +{
> +	local logical
> +
> +	echo "=3D=3D=3D Replace devid $1, then devid $2 =3D=3D=3D" >> $seqres.=
full
> +	_scratch_pool_mkfs -d raid6 -m raid1c3 >> $seqres.full 2>&1 || \
> +		_fail "mkfs failed"
> +	_scratch_mount -o nodatasum
> +	$XFS_IO_PROG -f -c "pwrite -i /dev/urandom -b 1M 0 64M" \
> +		$SCRATCH_MNT/data >> $seqres.full
> +	sync
> +	md5sum $SCRATCH_MNT/data > $tmp.md5
> +	logical=3D$(_btrfs_get_first_logical $SCRATCH_MNT/data)
> +	_scratch_unmount
> +
> +	check_data_chunk $logical || \
> +		_notrun "no data chunk with the same offset on both devices"
> +
> +	$WIPEFS_PROG -a ${devs[1]} ${devs[2]} >> $seqres.full 2>&1 || \
> +		_fail "wipefs failed"
> +	_scratch_mount -o degraded,nodatasum
> +
> +	$BTRFS_UTIL_PROG replace start -B -f $1 ${devs[4]} $SCRATCH_MNT \
> +		>> $seqres.full 2>&1 || _fail "replace of devid $1 failed"
> +	$BTRFS_UTIL_PROG replace start -B -f $2 ${devs[5]} $SCRATCH_MNT \
> +		>> $seqres.full 2>&1 || _fail "replace of devid $2 failed"
> +
> +	echo 3 > /proc/sys/vm/drop_caches
> +	md5sum -c --quiet $tmp.md5 || _fail "wrong data after replacing devid =
$1 and $2"
> +	_scratch_unmount
> +	_check_scratch_fs
> +}
> +
> +# Only one of these orders hits the problem, it depends on the order of=
 the
> +# stripes in the chunk.
> +workload 2 3
> +workload 3 2
> +
> +_scratch_dev_pool_put
> +
> +echo "Silence is golden"
> +_exit 0
> diff --git a/tests/btrfs/365.out b/tests/btrfs/365.out
> new file mode 100644
> index 00000000..70cc2c64
> --- /dev/null
> +++ b/tests/btrfs/365.out
> @@ -0,0 +1,2 @@
> +QA output created by 365
> +Silence is golden

