Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798147698;
	b=uD5tFeyPPbDzvFbtfnqwqgqt+rMX1kC275qgA5x9yKvpt+0TCaz7d7wLcQU2zsylKmhz
	 6oN6cLzfZVjI8+s6ubslDSMe33zHh1FD1ONbrFgOcnUEnIyqNPhGBwvArc3/958Ab2TFi
	 W1RJLbqvT5HXunok1y1FY5RiBTeI2Zng7+N/Fqxfs/8y6uosCZtciNm6V0v74+mDwZc6I
	 geZVlwAvZbEJzzqyW3zroxWHDwD7Hm9zQ77Q1Hkl7tevydewSRpUZ0JQ9vNU5gBSVgmNm
	 JMYeXR0Wlcp22Co5Ay7pZ2JvZ0na9JzceGwJk00rh0K4FGimQQ1JiUOrMOxaXD69oIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UYauq4jkzaHvnRu6c7Rsrn7VCcRo8bAHg/XSk9G+DBY=;
	b=eu07aac+9G9xvJaqxEvPoauByUE4FNRU90Oxdbyv9yQpPQoeB1FKd9OBuXBjw3w0y7GT
	 UgMIzh/yU7sixUT/Xeu3qBfVOknmUGmGBvF0gHCsS8fhXeqN992d/KbUPJPOvk0NaW+qo
	 6oUAsRyY4O3HdpDxjMCBixPeUnQxIUJD2PGiH1jw95w7r2pYkjTCLyAhWNsgQ1H6wBn9A
	 RYOPTmxTj4XEkEIRQu9LBNs3XRYHEXm+5kPEpL3tK779wnjfCtgLZPR269RWxfKfjGYWB
	 CL3uMNWNuOkRaKdbeH2+dOBA9lP2L7GIh+2xXnYDB8L9VgFOLTVBdgT13X4A2Iy6Wkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GMbxWhXx;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B36F606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 21:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B36F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GMbxWhXx
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efdb556955so1584680f8f.3
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798147696; x=1798752496; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UYauq4jkzaHvnRu6c7Rsrn7VCcRo8bAHg/XSk9G+DBY=;
        b=GMbxWhXxThTNsoyvSAEM8n2k93VBE5Jbv+dx3VQk6StMXsiO53xuSeTwogcFpiX2hn
         wbA7MIo3KgRk5/1BIcXMLbjCNwkdBzPKaP+819973k+YhrxCnn18MkrA9qjL0OmXy8Ku
         WyqUxnziwqvZhg416CTqiKhBdOF/nIUVcyR8oQW7sHnj9KDqZTyKJpyfde7dm6h5qOfd
         ZYXOooDgLuaT83ZyEZKUGcfglqKmYgXXyUPcU257hs6SO5mocvwVS2Ph19Vz8Ei/H1KZ
         TdauX/452h2+BY9KCvVWezocklojNnLv/l0pAfRbe3xLlst0b8Bbd1BHQ/OrxALrTCYl
         LnaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147696; x=1798752496;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UYauq4jkzaHvnRu6c7Rsrn7VCcRo8bAHg/XSk9G+DBY=;
        b=DFgC5O4y7yzC6aFeq2+kn5EtWjbT73z5OE+Fsy8cV9iSsdYGfEda0yNvBYmh8klcDv
         ToUZXrw6YSjsOV9nMaqNHiT7Ad9fr0R475L5bIAmYCoo/yTY76Q9ISP8ynTeFF2wfYt/
         IHvFHP47ghtcHJ5rHhYpz7GI/JBP9ePq/kF6RWr6jYhBDehrmmK63ICkuwU9zzQNqWSV
         B6Ig1Am5AuVhvetB9VsvpPS4TN5cbI6bq+kgXoebhJXKYrs22VptRmzfqZkECpk3eDhw
         +SW9pUg5Y4lWL1sa336M4iVdhgPmfBmVfd/4R5aHMYU6PC3ttz7XrEMAHzf5AhppxumP
         +dMQ==
X-Gm-Message-State: AB4q+uFwKK2lCYDipJm8t8ReRqtcj9LZeVv1Ej1xumidEL2SmQa4nLIL
	WLBUUnDfhAtmAGn19SeQm44vIn5DB9dIpDWEd7Dg/1NQcK8irVtFNBFNZOOn1F8RExM=
X-Gm-Gg: AZFdTZfwZaz4cmlqTLunuqod1WBKaPRhuaY/QICIJeAkZDwRhB7+YIYCd56UkNHQuf6
	5NyTzQ0Pgeu0qugSyTsBRuruFv6+smXK4uQ92+Jdonl7bASX3xGpIs1eVaeMLhNqJQEuebt7kn0
	JlyaM6Q8plzPcCUYuc475nwJCyzGOc+5MJK4VKbGM2VHMUq/9NCbplZu5oQM/acK1Ggz17QDMn5
	dILFbdl+YUe2ecZ6DAgyldgSnHNOz/qQzKCtq3wJYxE4PWO1U26rorjJEEKHWgGdw+LPljmKtZf
	XBgvyCxiVExUn/6Xr6Vm7oNYinmTWt9VQTLaKSdylTFVHSuJaQOelXAQ/M3XUY+/PpX8mkimtFR
	q3qX5lZCTnyuhICNtbQ8TSsycI3p77pYzdPpt8ox5zcyI2mxNyg2FtuUFH1y3yPm0OJQDIAgfzJ
	K/az22ukmTUPRhcKcLqCy3n8dt4feyeGj5pj/azemiRwh34Pn+8dEyD7oo5/bZ+uxbH3IvWPNZn
	9QhvPhNyipQEP1dZZawkr7H/crcxKQqcNO0kG4GRQRKxUYhKoOfwWTer0u6D0mA5qOYkt66I7mf
	mu069IBnl/6fykByIcoMkmEK9jC6Yw/6bn2VoR58ACI=
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr172887815e9.14.1798147695811;
        Thu, 24 Dec 2026 13:28:15 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm9780234a91.1.2026.12.24.13.28.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 13:28:13 -0800 (PST)
Message-ID: <0159eb97-e4db-43f0-98e7-6f52032ebc62@suse.com>
Date: Fri, 25 Dec 2026 07:58:06 +1030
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
Subject: Re: [PATCH 1/6] common/btrfs: add helpers for RAID5/6 device replace
 tests
To: Torstein Eide <torsteine+linux@gmail.com>, fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>,
 Christoph Berliner <caberliner@gmail.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
 <20261224-btrfs-raid56-replace-tests-v1-1-297c2ded347d@gmail.com>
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
In-Reply-To: <20261224-btrfs-raid56-replace-tests-v1-1-297c2ded347d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/25 00:00, Torstein Eide 写道:
> Add helpers to find the RAID5/6 data chunks of a device, to fill the first
> data chunk, to wait until a replace has passed an offset, and to read all
> files again with some devices missing.
> 
> They are used by the next patches. The files are read with devices missing
> because a scrub would repair wrong P/Q and hide the problem.
> 
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
> ---
>   common/btrfs | 97 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 97 insertions(+)
> 
> diff --git a/common/btrfs b/common/btrfs
> index 0bbcb8307615..0f28e1ca60bc 100644
> --- a/common/btrfs
> +++ b/common/btrfs
> @@ -578,6 +578,88 @@ _btrfs_rescan_devices()
>   	$BTRFS_UTIL_PROG device scan &> /dev/null
>   }
>   
> +# Unmount $SCRATCH_MNT, and read all files again with devices missing.
> +# $1: a file from "md5sum $SCRATCH_MNT/...", $2: name for the messages,
> +# $3...: each a set of devids, all missing at the same time.
> +# There is no scrub, as it would repair wrong P/Q and hide the problem.

I don't think this is the correct way to introduce a helper.

This is a too specific workload, and a lot of things shouldn't really 
need be passed as parameters around.

> +_btrfs_check_files_degraded()
> +{
> +	local md5=$1
> +	local what="$2"
> +	local fsid=$(_btrfs_get_fsid $SCRATCH_MNT)
> +	local missing id dev opts first bad
> +	local -a devs	# the index is the devid
> +
> +	shift 2
> +	while read -r id dev; do
> +		devs[$id]=$dev
> +	done < <($BTRFS_UTIL_PROG filesystem show $SCRATCH_MNT | \
> +		$AWK_PROG '$1 == "devid" { print $2, $NF }')
> +	_scratch_unmount
> +
> +	for missing in "$@"; do
> +		opts="degraded,ro"
> +		first=
> +		for id in ${!devs[@]}; do
> +			[[ " $missing " == *" $id "* ]] && continue
> +			opts+=",device=${devs[$id]}"
> +			first=${first:-${devs[$id]}}
> +		done
> +		# udev can register the devices again after the unmount.
> +		$UDEV_SETTLE_PROG > /dev/null 2>&1
> +		_btrfs_forget_or_module_reload

Why not just wipe the device, that makes a lot of things much simpler.
E.g. we don't need to verify if the device is missing.

> +		_mount -o $opts $first $SCRATCH_MNT || \
> +			_fail "$what: mount without devid $missing failed"
> +		for id in $missing; do
> +			[ "$(cat /sys/fs/btrfs/$fsid/devinfo/$id/missing)" == 1 ] || \
> +				_fail "devid $id is not missing"
> +		done
> +		echo "=== $what, without devid $missing ===" >> $seqres.full
> +		if ! md5sum -c --quiet $md5 >> $seqres.full 2>&1; then
> +			echo "$what: wrong data without devid $missing"
> +			bad=1
> +		fi
> +		_scratch_unmount
> +	done
> +	_btrfs_rescan_devices
> +	# Stop here, a _notrun later in the test would hide the wrong data.
> +	[ -z "$bad" ] || _fail "$what: P/Q do not match the data"
> +}
> +
> +# Preallocate files $SCRATCH_MNT/pad* until devid 2 has a second RAID5/6 data
> +# chunk. Print its physical offset. New data goes to it until the pads are removed.
> +_btrfs_fill_first_data_chunk()
> +{
> +	local i physical
> +
> +	for ((i = 0; i < 100; i++)); do
> +		$XFS_IO_PROG -f -c "falloc 0 32M" $SCRATCH_MNT/pad$i || return 1

This is also a little overkilled. If you want a second data chunk, a 
simple fallocate 2GiB should be enough for 3 devices RAID5 or 4 devices 
RAID6.

As btrfs has limit that one stripe can not go beyond 1GiB.

> +		_scratch_sync
> +		read -r physical _ < <(_btrfs_get_raid56_data_chunks 2 | sed -n 2p)
> +		[ -z "$physical" ] || break
> +	done
> +	echo $physical
> +}
> +
> +# Wait until a replace of $SCRATCH_MNT has copied all below a physical offset.
> +# $1: pid of "btrfs replace start -B",

I don't like the idea of passing a random parameter as a pid. It looks 
very fragile.

And is there any reason why we can not just wait for the replace to finish?

> $2: the offset, $3: size of the device in
> +# the filesystem. Returns 1 if the replace ended first.
> +_btrfs_wait_replace_offset()
> +{
> +	local pid=$1
> +	# The status is in steps of 0.1% of the device.
> +	local want=$(($2 / ($3 / 1000)))
> +	local done
> +
> +	while kill -0 $pid 2> /dev/null; do
> +		done=$($BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT | \
> +			sed -n 's/^\([0-9]*\)\.\([0-9]\)% done.*/\1\2/p')
> +		[ -n "$done" ] && [ $((10#$done)) -ge $want ] && return 0
> +		sleep 0.1
> +	done
> +	return 1
> +}
> +
>   _scratch_btrfs_is_zoned()
>   {
>   	[ `_zone_type ${SCRATCH_DEV}` != "none" ] && return 0
> @@ -729,6 +811,21 @@ _btrfs_get_physical()
>   		$AWK_PROG "(\$1 ~ /mirror/ && \$2 ~ /$stripe/) { print \$6 }"
>   }
>   
> +# Print the RAID5/6 data chunks of $SCRATCH_DEV on devid $1, in the order of the
> +# device: physical offset, length on the device, logical offset.
> +_btrfs_get_raid56_data_chunks()
> +{
> +	$BTRFS_UTIL_PROG inspect-internal dump-tree -t chunk $SCRATCH_DEV | \
> +		$AWK_PROG -v devid=$1 '
> +		$3 == "key" { logical = $6 + 0; parity = 0 }
> +		$1 == "length" && /type DATA\|RAID5/ { len = $2; parity = 1 }
> +		$1 == "length" && /type DATA\|RAID6/ { len = $2; parity = 2 }
> +		$1 == "num_stripes" { ndata = $2 - parity }
> +		parity && $1 == "stripe" && $4 == devid {
> +			printf "%.0f %.0f %.0f\n", $6, len / ndata, logical
> +		}' | sort -n
> +}
> +
>   # Read from a specific stripe to test read recovery that corrupted a specific
>   # stripe.  Btrfs uses the PID to select the mirror, so keep reading until the
>   # xfs_io process that performed the read was executed with a PID that ends up
> 

