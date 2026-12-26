Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319981;
	b=SQEayXNYrih/CS8UncEvWik4ZLwKPjQ/rvDbEUtSPuYHThXfJdWOKqSTHBP3xxHRNvkA
	 kG0003c5GNgytbbeQjn2tPF/GVdhOg2ku5MQbyky8rCkCV5Ose1x/8gTgJ/2VG3mZAqe+
	 j4Od7qwmb/nsrFuAbWaqeX/0tZMB1mJf359m5bztc//OcL9MjKcNKyBTKawoFHcgzdMln
	 EcjMPXFZ/SX5ykd9Ha+KHVCpjUbY1c+l7Gk1e14SRg6fYWttKegPlAoUHF0X5UzteES8S
	 m+sYxlWtXnGwxeteVCCjhCSURoKc90z++ExkPfhrb/kkJsKAxMQch1EV3i12U5oa7tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QkV4YYU/UZL91J6oLLpIi012x3pq6rZkfmIDQv/d6Ns=;
	b=2O4drVZTsfBBwXVGcflUqj88Rk46spe28/NEqcFP378nG9TIBCjOnH5CWlkl/wjuCsCN
	 nf7QMMoBvErbw4fDHxMUaK+l5IpkA7z4qv8XNff1cyjCOBV0Rdfz5howdUuNAzwwl7+fB
	 gG8jZRP5zJGhR45s0VK86buH0dzDwBtnRxIJADGA/pCriDaNPAPMWyIjB5VmusgVvvjlU
	 Y0HGx0UhWVJPfQBRZNWmI7ebekk29rXj3iNW4qxP0oGqm8EfCbqEXUm0PIc0MLFFHYb0R
	 smS4fnli0jovmiUnjJaXmzkbUuoDizCP8vXqJ7Kd5Q62072WduaFqMA4h2BhDTXyWWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PhZLQ+U1;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5766606A326
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 21:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5766606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PhZLQ+U1
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35833735e9.2
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 13:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798319979; x=1798924779; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QkV4YYU/UZL91J6oLLpIi012x3pq6rZkfmIDQv/d6Ns=;
        b=PhZLQ+U1G5FykkwIwmUOCXa0ye5xf5nZWlic9vJ7Xv6/VyVG0AxxjjVxz3lzpAMRyK
         HJut0CWf0KIvblUwhoeJRX9q69TWwtxMZo19U90g9VxF5QD+13jfer6UjXMA6GqYQn6F
         6FzC54QOGKUA64OtdmTmt1j4CAwwkjFnY5qRYiEn/Sz1xBG9lZU/Fmv+uU+HTkaYjdYb
         xSUNhkgo5gbiZMeOxMAouDMyjvwnXg/7LjbAv+xkhRsna56AtvIrAvH2+WYfe4HNfJbw
         iBzf8rrs88zVPRe9i2XHdqtomV3owOH05pnYkTYBZbsFVAj3+P+9HORnmoZ9D58pyIYZ
         crHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319979; x=1798924779;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QkV4YYU/UZL91J6oLLpIi012x3pq6rZkfmIDQv/d6Ns=;
        b=MPIbMUNeOCnxpXaBoIFpA0R6Ik1ZFUrByiVAcJvVd+wttRMXWv94jCv5zjPcFNZYcw
         DTdijihnqn0/AQgJ+EP4dpjZo+ZZjHLxpQ7mtKpHq6GO1E5HozLjmSFpsOcehOxJ5VcA
         dO4C+G0+D1DQdGuf6HjcanAcIP7YsHVsD80Bk6pyM9rN5Gfu4p971kqpoCuMGM8mw6Kg
         +Sa62XtCWaJ411HBvppAvH153foObDzvsJ7ounI5QQWRKDZM644sIOpwfKMrjwpIBEJg
         E+3QGT0Ghhs4RLNmlg4TyGm0VFgRbvsgEsy23wzy3rZng/RhXZu0hflzIvhCgJN/wIvU
         mzqg==
X-Gm-Message-State: AB4q+uGQT/Xdo7ZcXnPXD6SpRWrIQdaB7aRD+VaihMgOGVtPp0kkHLAv
	nLaQrZWl/lQYkF0VhxWhR7rn/N3bvnnj4kSGJdSdAQz2JrEy5K95VBAgejPdfwFV8G8=
X-Gm-Gg: AZFdTZfRIsQiajgdXQXH+eyY4565+sdbxxJ5xp0LXiVQLT1z4T8cCn9RpJSbwGl7Qjb
	VwMaI62Evr//O9LgqqEcbFg5UuWmLgQHbNZhaI70+m9fjs2EhZExgPoMOH3uCPNB8xgRPMFP0pO
	zFUmchFfHWMM2B1cHTcW3d5hlHsKey/mSutyG6r0+9WjwDJ0w9UNz8gNKc+/O2evX3ntDM+oZfV
	87iQ9d9L6HXrVdtOJNnY107eASP0xUrPj7/poGUYAjQzKp0m8mz/lX/0fMsZ6eNUuZ70juIAPwe
	N5sgsYj4DnHlTLJZs0s1uNzOxUuzsjLKT2YRfuLU7220zDk1sa7RQ0Dfeg9mhiMBQQOiw78zQ6q
	WGoc5xfggQjFbpirOX6g/J2OxEiVMkhWgPbgD+YNsu/420f+At0++rfYGMPKnVL/hVFgay39nB9
	UtzPUpL4nDJYqIGwlUKnpHmPqJmOin8BEY7Hfq8pL60U0qr8jeykvi5Kp29SGsVSAgn2eO094hG
	LUqcIlnwlVmOeQdXOQYtUjuhUZqoaM0MzJTu5ZkUq7lcHlpTnCr3L6KonDCSKjc0b/sR+VSLeiJ
	dUgGiTRUjmh4KY/vDaQiQK5mzN9I/KU9meieKghOW44=
X-Received: by 2002:a05:600d:6504:20b0:4bd:d38b:41be with SMTP id 5b1f17b1804b1-4bdd38b46famr154027975e9.24.1798319978895;
        Sat, 26 Dec 2026 13:19:38 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm11902742eec.10.2026.12.26.13.19.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 13:19:37 -0800 (PST)
Message-ID: <5ccf9559-b054-4717-820e-894c9da2d5bc@suse.com>
Date: Sun, 27 Dec 2026 07:49:32 +1030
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
Subject: Re: [PATCH 2/3] btrfs: scrub: do not rebuild healthy data stripes for
 replace -r
To: Christoph Berliner <caberliner@gmail.com>,
 Umer Saleem <umer.saleem.lke@gmail.com>
Cc: linux-btrfs@vger.kernel.org
References: <6e8fd5585a12260e1f0bbb73b7b2eb66@gmail.com>
 <20261226104444.269805-1-caberliner@gmail.com>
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
In-Reply-To: <20261226104444.269805-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/26 21:14, Christoph Berliner 写道:
> Hi Umer,
> 
> thanks for the offer, that would be great. The patch is below. It goes on
> top of patch 2/3 on for-next, without 1/3.
> 
> I could reproduce it on normal (not zoned) devices in a VM, with raid1 and
> raid10 and garbage on the source device. Without the patch, data without a
> checksum was wrong on the new device in 6 of 6 runs. With the patch
> nothing was read from the source device, and all data was correct.
> 
> One thing it does not change: if the other mirror is bad, the errors are
> still counted for the source device, and the bad mirror is not repaired.
> The new device gets good data. It is the same without the stripe tree
> today.
> 
> br
> Christoph
> 
> Reproducer:
> 
>    #!/bin/bash
>    # usage: replace-r-rst.sh <dev1> <dev2> <dev3>    ALL DATA ON THE DEVICES IS LOST
>    # Needs CONFIG_BTRFS_EXPERIMENTAL=y and btrfs-progs with --enable-experimental.
>    dev1=$1 dev2=$2 dev3=$3 mnt=$(mktemp -d)
>    [ -b "$dev3" ] || { echo "usage: $0 <dev1> <dev2> <dev3>"; exit 1; }
> 
>    mkfs.btrfs -q -f -O raid-stripe-tree -d raid1 -m raid1 $dev1 $dev2 || exit 1
>    mount -o nodatasum $dev1 $mnt || exit 1

I just want to re-iterate our stance for NODATASUM and repair case.

For blocks without data checksum, there is no way to determine which 
block is correct or not.
And that's an long existing problem, e.g. even for RAID1, if two copy 
mismatch, end user have chances to see different copies due to pid based 
load balancing.


Although for this particular case, it's really not about NODATASUM 
itself, but the "-r" option of scrub, which should really avoid the 
source device.

So I think this original 2nd patch and the newer one are still valid.

Please include the new patch in the next update, with sashiko review 
addressed.

Thanks,
Qu

>    head -c 100M /dev/urandom > $mnt/file
>    sync
>    good=$(md5sum < $mnt/file)
>    umount $mnt
> 
>    # Overwrite all data chunks on dev1 with garbage
>    btrfs inspect-internal dump-tree -t chunk $dev1 |
>    	awk '/ type /{len = $2; data = / type DATA/}
>    	     data && /stripe [0-9]+ devid 1 offset/{print $6, len}' |
>    	while read off len; do
>    		dd if=/dev/urandom of=$dev1 bs=1M seek=$off count=$len \
>    			oflag=seek_bytes iflag=count_bytes conv=notrunc status=none
>    	done
> 
>    mount $dev2 $mnt || exit 1
>    btrfs replace start -B -f -r 1 $dev3 $mnt || exit 1
>    umount $mnt
> 
>    # Only use the new device
>    btrfs device scan --forget
>    mount -o degraded,ro $dev3 $mnt || exit 1
>    if [ "$(md5sum < $mnt/file)" = "$good" ]; then
>    	echo "OK: the new device has good data"
>    else
>    	echo "BAD: garbage was copied from the source device"
>    fi
>    umount $mnt; rmdir $mnt
> 
> -- >8 --
> Subject: [PATCH] btrfs: scrub: avoid the source device for replace -r with the
>   stripe tree
> 
> "btrfs replace start -r" should only read from the source device if there
> is no other good copy. scrub_submit_initial_read() does this by starting
> with the next mirror, but block groups using the raid stripe tree return
> before that. scrub_submit_extent_sector_read() then always reads from the
> source device.
> 
> For data without a checksum nobody notices if the source device returns
> garbage. It is copied to the target device, although the other mirror is
> good. Data with a checksum is read again from the other mirror.
> 
> Fix it by choosing the mirror before checking for the stripe tree, and
> passing it to scrub_submit_extent_sector_read(). If the source device is
> missing, this also avoids a failed read for each stripe.
> 
> Fixes: 9acaa64187f9 ("btrfs: scrub: implement raid stripe tree support")
> Reported-by: Umer Saleem <umer.saleem.lke@gmail.com>
> Link: https://lore.kernel.org/linux-btrfs/53e2c2dedb3db2a8dd4f4e2d05cd5976@gmail.com/
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
>   fs/btrfs/scrub.c | 19 +++++++++----------
>   1 file changed, 9 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index 50126a10ecf..56399e60753 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -1825,14 +1825,13 @@ static u32 stripe_length(const struct scrub_stripe *stripe)
>   		   stripe->bg->start + stripe->bg->length - stripe->logical);
>   }
>   
> -static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe)
> +static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe, int mirror)
>   {
>   	struct btrfs_fs_info *fs_info = stripe->bg->fs_info;
>   	struct btrfs_bio *bbio = NULL;
>   	unsigned int nr_sectors = stripe_length(stripe) >> fs_info->sectorsize_bits;
>   	const unsigned long has_extent = scrub_bitmap_read_has_extent(stripe);
>   	u64 stripe_len = stripe->stripe_len;
> -	int mirror = stripe->mirror_num;
>   	int i;
>   
>   	/* The extra ref is dropped after all bios are submitted. */
> @@ -1939,8 +1938,15 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
>   	ASSERT(stripe->mirror_num > 0);
>   	ASSERT(test_bit(SCRUB_STRIPE_FLAG_INITIALIZED, &stripe->state));
>   
> +	if (scrub_should_avoid_dev(sctx, stripe->dev)) {
> +		int num_copies = btrfs_num_copies(fs_info, stripe->bg->start,
> +						  stripe->bg->length);
> +
> +		mirror = calc_next_mirror(mirror, num_copies);
> +	}
> +
>   	if (btrfs_need_stripe_tree_update(fs_info, stripe->bg->flags)) {
> -		scrub_submit_extent_sector_read(stripe);
> +		scrub_submit_extent_sector_read(stripe, mirror);
>   		return;
>   	}
>   
> @@ -1950,13 +1956,6 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
>   	for (unsigned int cur = 0; cur < nr_sectors; cur++)
>   		scrub_bio_add_sector(bbio, stripe, cur);
>   	scrub_stripe_get_io(stripe);
> -
> -	if (scrub_should_avoid_dev(sctx, stripe->dev)) {
> -		int num_copies = btrfs_num_copies(fs_info, stripe->bg->start,
> -						  stripe->bg->length);
> -
> -		mirror = calc_next_mirror(mirror, num_copies);
> -	}
>   	btrfs_submit_bbio(bbio, mirror);
>   }
>   

