Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455520;
	b=Zo2w8pGmFB3GryKMFHbhmLcT89iX4prvmMwd109fKkaHEY7UjdkE0acvgOnvalQruvQH
	 nwrcUJTe62/4tsQsW5ZI0wB4jxh+Mtnq5fPe1aH5hBURDjfkbqC7fsWO8Hl49PTz2KN6A
	 RCWp8t42z/Zoh/LK1Cf0VWGaK0zukZn3LIs6X401Db+WS8xD1Q4UlswiqibVpAez6d3Sk
	 tmpIr9U6KX2B0ce6GBZcLSDJctfY1AP1HNwnJgcYZXi81/UqtNV4rRpgiZhztpGyaaLoL
	 rhWJszYlImYnq/xpttY+97tBgdBIRZ5DobTvfrrM4vHoeKkBfUwm8Jwj76wWtjui6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lzf77asJS2H4JOxFyoGC9JhezB6MxVCghqYbC8TBkkM=;
	b=Nk7s69N4xfTJ3nbIWN5pkxTh9fkLgOzA9OhshEGZDqydSMUvxr3u3nRmZ8dDnyDb1OHd
	 ab5wnhre58/Q/P3t3leIhlBbPGXcgMSX5mLXwJ0+eAuM9N/ZlDc1v5bGXWVNg1sFH5P4k
	 bEC0Wz42DTl9dy4WYQNWBaAdp1xUUT0OEMa4O23cfq+A+MgV78g+AbBGsaYOYU/jXL4Ga
	 wT32e8nyNxSdYt4dd0m5ZkAJrzf6Yi96coCALn6u+H2ozjhvHDDJGAJCtGpgz5astItd/
	 aHkDQSZyaT+1e5X0+WMyL+sGMQz8ip0BeJxAZLFL0Fsj+CK4ng573ZtTJssL0iCjflQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WyDQg9gs;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768B5606A322
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 21:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 768B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WyDQg9gs
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc28257948so809225e9.3
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 13:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797455517; x=1798060317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lzf77asJS2H4JOxFyoGC9JhezB6MxVCghqYbC8TBkkM=;
        b=WyDQg9gsgGZPYjDAULzPhr2ZpeODpUZg8gYRNN/HR5XF1aYKIw4GhdXfMqgOYirz//
         qcsxS6HkqS4JzEVc91k0/jYDOZjLKL6PPKp8UgZw9KacY5tOpAsArfkW3wMmIOKlqe2s
         VHnMfNgw0TrywfMY8pZlEYBya65atONf5UTewlzMMERmSGqeGWKSYHOnxXLobkjR5hVY
         4CBcxx5wjbh05J+B3FushWQRF85C5AOEMWfYvjOoZ7rf6SScsgyKjpwXSLJRZS/VX2RE
         465w246/3VFRfMwTj2723LwiDJQMQ47/MPEt8x0utPPSd8Kb3jt/4v+SbcFwx/mIPcbS
         iZvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455517; x=1798060317;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lzf77asJS2H4JOxFyoGC9JhezB6MxVCghqYbC8TBkkM=;
        b=gVl89elgNU/BJuNREYtdeNOKshc9m22qBzpWPfoRak41yaA5CarW54VUBmkPdbo/l1
         c1WIEYUCkWgesRegYxHyzakJQdLTlfopxWobxjTnxgs4FL47me+vrdOlAbFTfFGtvvCS
         2iUEGY1eP0/aootWn4UA56qJ/sfZy7TDJKQ/fctDjmGCQw1g85XeBoVMUwh41J0UcaJ2
         NIjS/2AZaDSMG05rrB6UMXXg44pPxZ6Pm+2Swn4fB0RFNMloIUl45VEMjbQk4Zw7kjJw
         2UltKQoTRlXIhkcbKotlr+c/TY8o6tisiu6L2m3GXUbh/wEEQP3jMWPLb22yULeV94AO
         xSCQ==
X-Forwarded-Encrypted: i=1; AL+hErHDJUWlo+N4BwYrAe5LfQBfEezWSSZjslIk3t1hpI55i0YZnJgZsIloNlFskMq8J8E9w2odWMJLEEDPWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHR5K5VN4/LK3ZIEf2QyPaSSEDr24+IfJgdwF4KTfbh4jmsq5e
	MjfVR5Rl5LrpdZXXPvQi+jmvyGIcJxn5SoNS7wrt8D+wPFh0rQLewDoC/S2m9A9hLb8=
X-Gm-Gg: AZFdTZfH1i8EpPmmQLWK7q6+WtDlefXLQBgZCAMVdL5pErv5MHhcOBArfPXfKRnE7v4
	AE2+o8fmBUEim7/phRVN3lX2nla3tYsJayIO6T0dgxOeXznBtgwx6UAQgOZ1/0NCrSNo8fMkA7e
	9R50QWwoM+/f7FbCGtqsEo7m0VAcPNLqd6sa07Vxis8td16bruDpkVHmzW6wIHMxgUV3YV0iyGn
	Do8wZMcVXLgj/TjixOv81y+542fAX7htsn6oM4vi5YYwXt0JJgjv4Kn0EJFW8fyblhbWfYSqLKl
	j9duXy7toY/vJResoMX8Xb9YWXq50l0b0mClsuWDuIyeGnUgSFnLHNEslqAnpj5QkLbHy0y3PJN
	vtUB2dUlf39QwG9iqPBUAoJF2PdyeXua55sucaEU906w7qEXW4eSr0ZVuikMplFjoSLe4qmz6fT
	jbhGZNOMrOKSsWC7o3QSl7ea4tWC7ZxwKIKQSaNShAmSBDB7m68+rCAKZizdKa+2BvXmPIEJezy
	mIYZxGXv5pA83Q5Ca7BBwwO3YJpV6LL89bjRppSyqxiUuQ5jDf+Y1960HXYUvS3Ma1paWSv8uda
	GOf9t2edET/jukYCMqMCkE59FzmBCTrFbW3+P9vW8QkOnX0d2GycPbKmZsnTjzDg
X-Received: by 2002:a05:600c:3e19:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bd92e504admr72029595e9.19.1797455517295;
        Wed, 16 Dec 2026 13:11:57 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm13056879c88.2.2026.12.16.13.11.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 13:11:56 -0800 (PST)
Message-ID: <8857bf29-0d34-4e87-9b63-53f4941a1700@suse.com>
Date: Thu, 17 Dec 2026 07:41:42 +1030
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
Subject: Re: [PATCH] btrfs: keep the blkcg association of mirrored write
 clones
To: Usama Arif <usama.arif@linux.dev>, dsterba@suse.com,
 linux-btrfs@vger.kernel.org
Cc: mason@kernel.org, johannes.thumshirn@wdc.com, boris@bur.io,
 josef@toxicpanda.com, tj@kernel.org, loemra.dev@gmail.com,
 stable@vger.kernel.org
References: <20261216141343.1552280-1-usama.arif@linux.dev>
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
In-Reply-To: <20261216141343.1552280-1-usama.arif@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/17 00:43, Usama Arif 写道:
> btrfs_submit_mirrored_bio() writes the last mirror with the original bio
> and every other mirror with a clone from bio_alloc_clone(NULL, ...).
> __bio_clone() copies the blkcg association only to a clone that has a
> bdev, so bio_set_dev() later associates these clones with the blkcg of
> the submitting task instead of the one wbc_init_bio() gave the original.
> 
> The copies of one write are thus charged to different cgroups whenever
> the data is written back from outside the cgroup that owns it.  When the
> flusher writes back a cgroup's data on DUP, RAID1* or RAID10, only the
> last copy is charged to that cgroup and the others go to the root
> cgroup.  On DUP the cgroup pays for half of its writes, and io.max,
> io.latency and iocost on a device holding one of the other copies of a
> RAID1* or RAID10 chunk do not see them at all.  Data submitted by the
> async compression workers is not affected, as they attach themselves to
> the owner's blkcg.
> 
> Tree blocks are split the other way round: they belong to the root
> cgroup, but when a task writes them from fsync or a transaction commit,
> the copies other than the last are charged to that task.
> 
> Pass the bdev of the target device, as was done before the clone lost
> it, so that every copy inherits the association of the original bio.
> stripes[].dev is never NULL, and btrfs_submit_dev_bio() still fails the
> clone when the device is missing.  All copies of a tree block now go to
> the root cgroup, as with single-copy metadata: 2000 4 KiB fsyncs from
> one cgroup on -m dup were charged 151 MiB before and 16 MiB after.
> 
> In a VM with mkfs.btrfs -d dup and io.max wbps=32MiB/s on the writer's
> cgroup, syncing 64 MiB of its dirty data from the root cgroup (128 MiB
> on the device) took 2.0 s before and 4.0 s after.
> 
> Fixes: c3a62baf21ad ("btrfs: use chained bios when cloning")
> CC: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>   fs/btrfs/bio.c | 9 ++++++---
>   1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
> index afff5811c8fc58..9928d203772f68 100644
> --- a/fs/btrfs/bio.c
> +++ b/fs/btrfs/bio.c
> @@ -507,6 +507,7 @@ static void btrfs_submit_mirrored_bio(struct btrfs_io_context *bioc, int dev_nr)
>   {
>   	struct bio *orig_bio = bioc->orig_bio, *bio;
>   	struct btrfs_bio *orig_bbio = btrfs_bio(orig_bio);
> +	struct btrfs_device *dev = bioc->stripes[dev_nr].dev;
>   
>   	ASSERT(bio_op(orig_bio) != REQ_OP_READ);
>   
> @@ -515,11 +516,13 @@ static void btrfs_submit_mirrored_bio(struct btrfs_io_context *bioc, int dev_nr)
>   		bio = orig_bio;
>   		bio->bi_end_io = btrfs_orig_write_end_io;
>   	} else {
> -		/* We need to use endio_work to run end_io in task context. */
> -		bio = bio_alloc_clone(NULL, orig_bio, GFP_NOFS, &btrfs_bioset);
> +		/* Only a clone with a bdev inherits the blkcg of orig_bio. */
> +		bio = bio_alloc_clone(dev->bdev, orig_bio, GFP_NOFS,
> +				      &btrfs_bioset);
>   		bio_inc_remaining(orig_bio);
>   		btrfs_bio_init(btrfs_bio(bio), orig_bbio->inode,
>   			       orig_bbio->file_offset, NULL, NULL);
> +		/* We need to use endio_work to run end_io in task context. */

Is this new comment related?

Otherwise looks good to me.

Reviewed-by: Qu Wenruo <wqu@suse.com>

I can remove the unrelated comment during merge.

Thanks,
Qu

>   		bio->bi_end_io = btrfs_clone_write_end_io;
>   	}
>   
> @@ -527,7 +530,7 @@ static void btrfs_submit_mirrored_bio(struct btrfs_io_context *bioc, int dev_nr)
>   	bio->bi_iter.bi_sector = bioc->stripes[dev_nr].physical >> SECTOR_SHIFT;
>   	bioc->stripes[dev_nr].bioc = bioc;
>   	bioc->size = bio->bi_iter.bi_size;
> -	btrfs_submit_dev_bio(bioc->stripes[dev_nr].dev, bio);
> +	btrfs_submit_dev_bio(dev, bio);
>   }
>   
>   static void btrfs_submit_bio(struct bio *bio, struct btrfs_io_context *bioc,

