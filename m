Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148074;
	b=INXgtVhTpaiBgiqv4VJOi+uN9QaODxBuqNM1qqwHApi9v9jwl8sxw+7ZvL/b7u5BZf+Z
	 LhN9I7QazkDGHVXDcXa3NGXEeeL8Jpj/11ESc8ONo8yRjLd/8p8WRbulSyX/PxHoenBse
	 1glUKpV6tj7+hFMwXMDMQtXG4CCGddgsRyUJpqznialk5e59xAVP1nw0C1q4MfeVEFSTe
	 ya+X9bcDQ9o6m3BOaqi/CNmqwIT+UnnK4eaSJO/9OXlEg4zVH+/WEL8W9WE2Us1VxPhij
	 6sVsIRXN9NKmp2RsGXZ9s+yvbFRjL32EUQhQUPitetoeRcq4Snj7rM+tu94tyvbdqow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oT21i5V/0hvSkWptEjiKBRNap0c3JR5WZFNynVQNOgk=;
	b=grQ5vgCWnI2oJKC1i3+hmxoEFgiXH5t40TDBEy8xXXSe1ly/eQMQlFIKGLQO0Mas/FSh
	 2bF5jL7ookqIyQOLU027AZyZnaKX2RpmsOvuhKBAczOql+4SJsn1Y8dH1hjhnyiQEX8+L
	 lnS8uiqTopqb0BdVZhwKP7jgqRDlMdAumGtoYVfuq3U0ucTmq9cOAdm7pPfuJ5T+OMm40
	 G4T63cV1EqW+8puY5i2NaeLKeHgZaKDHZ8R1+rIV3abt0fDvdszVYoeV6cNSKy29Clc7W
	 VzMrVmUuWQgdbIXFIXf3kRWAtxR1j72SaE8ZQ2sVJr3sggf20cNny5LMpl94OB7Ux4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="fu/WADil";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A64606A320
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 21:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A64606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fu/WADil
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso27415555e9.0
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798148072; x=1798752872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oT21i5V/0hvSkWptEjiKBRNap0c3JR5WZFNynVQNOgk=;
        b=fu/WADil8elZdy1Ick92UysxuBgDLF28rOxvXCSQb7J2odFJQmStYGL/PN4LZWDtsM
         9VM+S9xLeOTrvSTg/VEjSlpw68AEyXefXJ5LPGNozXDyUFJqyRSsMivJfIw0Ou/L9Tw+
         DK5zx3o9/KX3ItDbf2JhNoLFglhdQ++ZeYPSRtqLVqRHrNG2W9R1lFJFZ8z1MDGRISuA
         oSVOg83nulCWXtNY1q6aXywsl5ZusVYxFOJyVYEBYjFZDdmY0g8RKmq6ulhSGjHckjfo
         8YnAvjfzBeTIwYH02zLDTyMtxiVOfiQyl9wsEaJ+cZuPC7jSRXaBGadUxNedHlgfkWtM
         AIPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148072; x=1798752872;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oT21i5V/0hvSkWptEjiKBRNap0c3JR5WZFNynVQNOgk=;
        b=yT6YCpJobCyrz+QcZyi3aZzQD1u8hE5nRw9RUttEn4uNm6WXkKaTFNjlMkIuTTYY2g
         0OLeCdPsIDheoDG7p15FxSiqaAi3KhmAOr/swTCL5l0Hwro7w0AasSGhCtFN3K5Neuc/
         jqgVPhSFTGotQPiXWrd51/H6WZkFMJj+A3il8cqjW1cx5fmbpyNDmvX+VTen2pxttlK3
         IpMap0KpS8A4KvV1VUvJmu/L8h0RsZgyUjnCE04R2S+U31vU3fRdutpj8t8r1aRXGjrO
         CFGLYjkYdxGtJQnvbXhwEGTUZil1weeid7zSUwfbJ23pmKvhbM/btu04M01X92I40THq
         YX+w==
X-Gm-Message-State: AB4q+uFnpgdm9GOKHfT+qMDgFtlgpPb+lYRrJ0O2wDhAr1QSi4zxH4GM
	gcfwS+9FfFRfapu4RW1Al4C9nlc22Kav3AHrUtXpQF2evKdqmCyMHa/liJ1IAcAFRms=
X-Gm-Gg: AZFdTZfFkfnNWxqcKs8oPW9QseTMET20vSrsnUjS5cW0Uv10+Dj+nDergnJTXay9Plp
	FXYqnE7u77Nc9/XJXKXmEbpw6sKn/h3vuN4R980p+JSkCOfqDOfIM1YiizGxcBXxBHfu3LQNY2C
	POhkWThdeVvOG7q5yinvZvpBY80oyEYtQ88KfBZIwNCpIEi1+qCCDsRuEhMlKssjw9rfg4LHXO/
	e/jwYVqgKu1r72NWSdgQ5a5EVYYOhEeCUnRss1ERS0CxW4YNdY4j/97j3b0n7eAXzaaeW2cwYun
	qRQoP/WIIUEm7aV1pNrw5x+s8gXTwT5vWz2DT2tnvrarEDRcLHLrdORYh+gwclQKDLvx7JrQWlh
	t1s/ET3hhwU2fJWGhVo6uXNP8nU6QEbIMVgYMEAlAuW1jmqOb95w7QK6pQMYH83JonEkOnVkpfS
	BCnNwtf9mWVbQy0EUUm7niI57HiRfc2dmOuGOLyt8sk0D9Td/+V7f7YIC6poMH1NWpeeQpUTBl8
	geXEJ97F7MYhavb+76IkMdfQ0nT2q2H5A3cIPqEz+vUUGKYXVXiCSsbDEtUrKwfZeef/2EPh4iQ
	ZN43ptyMsk4BfUvjzP8d6UiLh/zFvEOUMgHYVxFV8uk=
X-Received: by 2002:a05:600c:4349:b0:4bc:231a:e655 with SMTP id 5b1f17b1804b1-4bdcce55d84mr144659775e9.5.1798148072316;
        Thu, 24 Dec 2026 13:34:32 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm30053653a91.16.2026.12.24.13.34.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 13:34:30 -0800 (PST)
Message-ID: <abb8f591-246c-4ac5-8bfe-f3d0f6261a15@suse.com>
Date: Fri, 25 Dec 2026 08:04:22 +1030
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
Subject: Re: [PATCH 2/6] btrfs: test RAID6 P/Q after a device replace
To: Torstein Eide <torsteine+linux@gmail.com>, fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>,
 Christoph Berliner <caberliner@gmail.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
 <20261224-btrfs-raid56-replace-tests-v1-2-297c2ded347d@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261224-btrfs-raid56-replace-tests-v1-2-297c2ded347d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/25 00:00, Torstein Eide 写道:
> Test that all files can be read with any two other devices missing after a
> device replace of RAID6, when some full stripes have sectors without an
> extent. P/Q still cover the old content of these sectors, so the replace
> must copy them too. Test with and without a remount after the conversion to
> RAID6.
> 
> This currently fails and is fixed by the following kernel patches:
> 
>    btrfs: fix full stripe length of the first new raid56 block group
>    btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace
> 
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
> ---
>   tests/btrfs/373     | 84 +++++++++++++++++++++++++++++++++++++++++++++++++++++
>   tests/btrfs/373.out |  2 ++
>   2 files changed, 86 insertions(+)
> 
> diff --git a/tests/btrfs/373 b/tests/btrfs/373
> new file mode 100755
> index 000000000000..a996494929bd
> --- /dev/null
> +++ b/tests/btrfs/373
> @@ -0,0 +1,84 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Torstein Eide.  All Rights Reserved.
> +#
> +# FS QA Test 373
> +#
> +# Test that P/Q match the new device after a device replace of RAID6, also for
> +# sectors that have no extent. P/Q still cover the old content of such sectors.
> +# If the replace does not copy them, other files are lost when two other devices
> +# fail later.
> +#
> +# The first RAID5/6 block group of a filesystem can have a wrong full stripe
> +# length until the next mount, so test with and without a remount after the
> +# conversion.
> +#
> +. ./common/preamble
> +_begin_fstest auto replace balance raid volume
> +
> +_cleanup()
> +{
> +	cd /
> +	rm -r -f $tmp.*
> +	_btrfs_rescan_devices
> +}
> +
> +. ./common/filter
> +
> +_require_scratch_nocheck	# checked after each workload
> +_require_scratch_dev_pool 5
> +_require_scratch_dev_pool_equal_size
> +_require_btrfs_raid_type raid6
> +_require_btrfs_fs_feature raid1c34
> +_require_btrfs_forget_or_module_loadable
> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +	"btrfs: fix full stripe length of the first new raid56 block group"
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +	"btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace"
> +
> +# $1: "remount" or ""
> +workload()
> +{
> +	local remount=$1
> +	local what="converted${remount:+, $remount}"
> +	local i
> +
> +	_scratch_pool_mkfs -d raid1 -m raid1c3 >> $seqres.full 2>&1 || \
> +		_fail "mkfs failed"
> +	_scratch_mount
> +
> +	# Each file fills one data stripe of 64K after the conversion.
> +	for ((i = 0; i < 300; i++)); do
> +		$XFS_IO_PROG -f -c "pwrite -q -i /dev/urandom 0 64K" \
> +			$SCRATCH_MNT/file$i || _fail "write failed"

Can we simplify the workload to the first full stripe?

IIRC there are a lot of existing btrfs RAID56 repair test cases, which 
is just doing everything on the first full stripe.

This gives us a lot of control on the data layout, and don't need to 
rely on anything random.

E.g. Just create 4 disks RAID6, write 32 * 4K data with fixed pattern.
Remove some files to free up the vertical stripe, then replace, and 
directly verify the on-disk data on P/Q stripes.

I think that's more deterministic, and don't require the extra helpers 
introduced in the previous one.

> +	done
> +	_scratch_sync
> +	$BTRFS_UTIL_PROG balance start -dconvert=raid6 $SCRATCH_MNT \
> +		>> $seqres.full 2>&1 || _fail "conversion failed"
> +	[ -z "$remount" ] || _scratch_cycle_mount
> +
> +	# Free one of the two data stripes of each full stripe.
> +	for ((i = 0; i < 300; i += 2)); do
> +		rm $SCRATCH_MNT/file$i
> +	done
> +	_scratch_sync
> +	md5sum $SCRATCH_MNT/file* > $tmp.md5
> +
> +	$BTRFS_UTIL_PROG replace start -B -f 2 $SPARE_DEV $SCRATCH_MNT \
> +		>> $seqres.full 2>&1 || _fail "replace failed"
> +	_btrfs_check_files_degraded $tmp.md5 "$what" "1 3" "1 4" "3 4"
> +	_check_scratch_fs
> +}
> +
> +_scratch_dev_pool_get 4
> +_spare_dev_get
> +
> +workload
> +workload remount
> +
> +_spare_dev_put
> +_scratch_dev_pool_put
> +
> +echo "Silence is golden"
> +_exit 0
> diff --git a/tests/btrfs/373.out b/tests/btrfs/373.out
> new file mode 100644
> index 000000000000..0384bb4cc251
> --- /dev/null
> +++ b/tests/btrfs/373.out
> @@ -0,0 +1,2 @@
> +QA output created by 373
> +Silence is golden
> 

