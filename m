Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025160;
	b=WwaTtoZuUO1KmtGYeB5GtU6+Wxp/5UbTtNhtGdg4cgcpOo5e1Gzyf7UJvvpCp39vSbbp
	 IDWzHMFAJL4hVB2Xb2jqlr/OV0l6PHj8vH+bs6rQ9f6vvUF/zrMFJo3+EQD1hwrMRjNfI
	 tMkp/oMgOhar9URcszJZ9rqcaYquKMm9RoodYNEYZLJqJd8YyxRYDzR34C9Ac2wad9/kj
	 J2mJMZHcwjETmiagJRW/ahmXt/DqWdizpm+2ZknHC6Zku5tfRvwcRmmNTad7WsQM53Yh3
	 PzJB4K9hlE3R+1WClTk52W4K1sPnsyYHG/yrR47jIeDb6Al2ARRQf8wPFXcwddtuXqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=puUal7keCojJUZbzV9sPppAS7aVLZUpfcTSiKxhEQ9s=;
	b=ysoPnXBEJVKLqXu86CZSORxoB/wXvomuCn+qEJhQCxBWIMBQW2AFOm29TxOaZaJJD6Nn
	 gCntSIIGLSqxY9IkpEms7KVufK4CGxUyggNWil/ielZPAl1SyhxjIq7pEAtaKdUU272aM
	 pOdAfdQM/oQ7MeJz0W0JNoQFUxQXcs1LHUw2zJ96d0kh93+OZlHDdJeua8TiunD8XiKLT
	 ro78ENA63vMmvrvwy9EGBJfdUhcDoXtBszj1NoDvL61PiTyG59CFUDkN9kr5FyV0jSeFj
	 PqlpctRoijIAd+oAKPfHcWcwmTnGKUbQQ8p5pBKK9LS4SsKyo9CsXU09BLv9PdpRDbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=B1RdPcOc;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802C5606A325
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 21:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 802C5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=B1RdPcOc
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so223793666b.2
        for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 13:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797025158; x=1797629958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puUal7keCojJUZbzV9sPppAS7aVLZUpfcTSiKxhEQ9s=;
        b=B1RdPcOcWuTgFC5uMi54YRdINd94hUdMJkfMGxGy4CJKRrqCJ2YLmU+0fZ3Y4SkdLe
         v58bsOuFiWF3uFBr1xQTzXUEe2nknmG5OBedKh3a8ChwBLI15/B/ceGt7yiILpi9SBKF
         32UupgvwddgzWbwsgS9GnJINyvlm3qGFQc4ix2OJ5LMUJSQY858qgCiYNQyJ39Q5EfL5
         mvHxVsr0B2HxDwh24R65lEmd38H4Hbg7PFcansvd/vSanwvd0LqWYrLpiZkOE02mbMyK
         YgL051af4n4wvnj6drenjOgO5WVONMv6sF6REAG/Yedm8rU3G0YRx3w4llK52hNXvUnS
         8Tkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025158; x=1797629958;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=puUal7keCojJUZbzV9sPppAS7aVLZUpfcTSiKxhEQ9s=;
        b=mdgtQOVJqdSDzSjgpXj0mwOu7J2zW64Vwyu55CRcBXbUuTQHA4QPd5mwewqWPGg6/r
         g0fss+X/Z88D+86ejnLiKTaRLDRzgHT+oiHkHJAmQsz8vFcG3O0380hQmQFXlkBMBh7e
         CxIZKtzki7qpvjVVOCrOAl3bCo1ltF2l+vfYax/3ELrqIM7OLd5r5sKNkyzf6HNrYLcW
         jTX3TaNJZ9MLeKx3lEaVbAV5P+APSl/1cZ599oXrm4kt6vxJdYWliOWJFrOiR2Tjp/2y
         5qE9MIoFqRM+qeqdgZdUj50SRoe78pqZaL4Mo2LKKt8Z7Ph7+aQQl8/V29B/RknUan/D
         AU0w==
X-Gm-Message-State: APuU4Z+n4/TavaZ+dL8XJF/ouFoolSc+Qb3iCJblfVkAidb2ngXzryRW
	IImDfv/j2+a+dLOuwqaqJ6XyawZmRHBP3Kj5zWsgAdBLgBoLfUu2k7492Fp7nHNtXX4=
X-Gm-Gg: AZFdTZfOCe8jOynGneK0opcv3r3MjZOMgaJmTlz4BB3ahzTRdRPJpzq1omdnVtOxhBv
	YxibMkPWoRqgWtk0y4k0wWhSSeP+9AevirdB7hhUFI94KfEijO8BOqK3u02Rfwy0iryENA5YKa0
	wOv/Wme1jiwxlV12gE6mq/KHW9QXB1ndhTremPuCG+NzEdJNzerELZzhFnGt0c90SgOagEvVjhq
	WNdK1nukDpmdfSrZefnZItE5qwNxe2wPZ5KwUwSH3vda5wInQMmYK+Mmi4SS7JM4HeCctEDlTPh
	qmuEmlQwOfbX4jYNFNFpkXKKLYEHjVZbK70UTMz3dF8uDsk1hLVcYJweRxo3dkY/qdewPZqPFcH
	VOGbdDDTFqr1CSFpw2BqVunShEClYXrjQHccV48ktRnij/wadfCoyhGKU4J/vnHJvN++TRKL4Ny
	hkHF0v4iWF6tXMcarHMou356gGd47F3HeqYAB0MiQ9523ygxuVeuqsHPM0BBhBybPusw3mW2p4C
	dMgkdyBDGxUSZj3oxDWhWU6Q6euenGEppvi5gIuB5IZRyBYVh1oU9t7p1blfS3O1yfQ9r2cyhfk
	vofoAj+flOkrjeMO3v21dA==
X-Received: by 2002:a17:907:72d1:b0:c25:afb6:2d91 with SMTP id a640c23a62f3a-c55d0cbb526mr300131166b.2.1797025157674;
        Fri, 11 Dec 2026 13:39:17 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24565f7sm2592080b3a.35.2026.12.11.13.39.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:39:16 -0800 (PST)
Message-ID: <a6428cde-bda5-4cc0-b834-dd9764d1e654@suse.com>
Date: Sat, 12 Dec 2026 08:09:11 +1030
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
Subject: Re: [PATCH v2] btrfs: end the repair when a repair read fails at
 submission
To: Torstein Eide <torsteine+linux@gmail.com>, David Sterba <dsterba@suse.com>
Cc: linux-btrfs@vger.kernel.org, Chris Mason <mason@kernel.org>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 Josef Bacik <josef@toxicpanda.com>
References: <cbe80e0b-b682-4a0f-811a-cabc28e22677@suse.com>
 <20261211213140.1690783-1-torsteine+linux@gmail.com>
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
In-Reply-To: <20261211213140.1690783-1-torsteine+linux@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/12 08:01, Torstein Eide 写道:
> generic/475 oopses in the first iteration with DUP data and metadata.
> 
> ### Reproduce
> 
>    MKFS_OPTIONS="-d dup -m dup" ./check generic/475
> 
> 1. dm-error fails all I/O, so a data read fails.
> 2. The csum lookup of its repair read needs a csum tree block.
> 3. That csum tree read fails too.
> 4. The kernel oopses at address 0.
> 
> ### Cause
> 
> A repair read has no end_io. Its completion goes through
> btrfs_check_read_bio() to btrfs_end_repair_bio().
> 
> But btrfs_submit_chunk() can fail before it sends the read. It then
> ends the bio with btrfs_bio_end_io(), which calls the NULL end_io:
> 
>   btrfs_check_read_bio()
>   | A read failed its csum or I/O.
>   |
>   \-repair_one_sector()
>     |
>     \-btrfs_submit_bbio()
>       | Repair read of the next mirror.
>       |
>       \-btrfs_submit_chunk()
>         |
>         |-btrfs_lookup_bio_sums()
>         | Returns -EIO, the csum tree read failed.
>         |
>         \-btrfs_bio_end_io()
>           |
>           \-bbio->end_io()
>             NULL, oops at address 0.
> 
> ### Fix
> 
> Give the repair bio an end_io, btrfs_repair_submit_failed(). When the
> repair read fails before it is sent:
> 
> 1. The repair ends, and the original read gets the error.
> 2. The other mirrors are not tried. Their csum lookups read the same
>     csum tree, so they fail too.
> 
> Two repair bios can fail at the same time. Set the error with cmpxchg(),
> so the first error stays.
> 
> Fixes: 7609afac6775 ("btrfs: handle checksum validation and repair at the storage layer")
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
> ---
> v2:
> - Give the repair bio its own end_io, btrfs_repair_submit_failed(),
>    instead of a special case in btrfs_bio_end_io() (Qu Wenruo)
> - Set the error of the original bio with cmpxchg(), here and on the
>    "no mirror left" path (Sashiko)
> - Remove the reference to an unrelated patch
> 
> v1: https://lore.kernel.org/all/20261211183802.1112404-1-torsteine+linux@gmail.com/
> 
>   fs/btrfs/bio.c | 13 +++++++++++--
>   1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
> index 2e12a6d7e16f..5c8e60eaeecd 100644
> --- a/fs/btrfs/bio.c
> +++ b/fs/btrfs/bio.c
> @@ -183,7 +183,7 @@ static void btrfs_end_repair_bio(struct btrfs_bio *repair_bbio,
>   		mirror = next_repair_mirror(fbio, mirror);
>   		if (mirror == fbio->bbio->mirror_num) {
>   			btrfs_debug(fs_info, "no mirror left");
> -			fbio->bbio->bio.bi_status = BLK_STS_IOERR;
> +			cmpxchg(&fbio->bbio->bio.bi_status, BLK_STS_OK, BLK_STS_IOERR);
>   			goto done;
>   		}
>   
> @@ -202,6 +202,15 @@ static void btrfs_end_repair_bio(struct btrfs_bio *repair_bbio,
>   	bio_put(&repair_bbio->bio);
>   }
>   
> +static void btrfs_repair_submit_failed(struct btrfs_bio *repair_bbio)
> +{
> +	struct btrfs_failed_bio *fbio = repair_bbio->private;
> +
> +	cmpxchg(&fbio->bbio->bio.bi_status, BLK_STS_OK, repair_bbio->bio.bi_status);
> +	btrfs_repair_done(fbio);
> +	bio_put(&repair_bbio->bio);
> +}
> +
>   /*
>    * Try to kick off a repair read to the next available mirror for a bad sector.
>    *
> @@ -264,7 +273,7 @@ static struct btrfs_failed_bio *repair_one_sector(struct btrfs_bio *failed_bbio,
>   
>   	repair_bbio = btrfs_bio(repair_bio);
>   	btrfs_bio_init(repair_bbio, failed_bbio->inode, failed_bbio->file_offset + bio_offset,
> -		       NULL, fbio);
> +		       btrfs_repair_submit_failed, fbio);

Nope, this is even worse for readability.

One would assume the endio will be executed, and that will mark the read 
repair as failed.

The only reason it works is because btrfs_check_read_bio() will handle 
the repair bio different without going through its endio function.

This is a very anti-instinct pattern.

If you really want to address this, you need a more systematic method.

For now, just go v1 solution instead.

>   
>   	mirror = next_repair_mirror(fbio, failed_bbio->mirror_num);
>   	btrfs_debug(fs_info, "submitting repair read to mirror %d", mirror);

