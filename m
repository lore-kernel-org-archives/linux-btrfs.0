Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059064;
	b=ptNb2DARJ3pO9UTsmkmq+/GgpTEuV7zziGfneiEWl2Zaw9Xl58nhjSG7HJF55ELYdtk2
	 ST34o5APQRwYWdrBoUhfnylwyQ+3PaW3Z9Rc4QXVNKIc1hDjN+bTijLM/vpWqV5Sasgkc
	 NUjcGqlR1GmohJlWSq9QKYbHJ5iVvvNdCsucttC+z46v5uaCpQrw1VLl981gTOV+P33Tg
	 eODHyRA9msMdLI6W64NHXeIPXqCm3RuYAX3bVu0DJhoUVO8uCAzgabzT1Vs2ISdGDn+VX
	 KfQgMOuJcExgFSijqJwMCCHMmBgk5Ye2bbEb6KRrWTXTSvvt5GgYmqZ6xEGyQGc6vBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KskqXpEbv3OoZMs7out8xHrB9QOW7szwHsHOmLd69Uw=;
	b=GtzqPm+2qE4yd/tXya2RvmJajRxT7DwKeLvkApX95czwn0sZa5l5L3a+DAkyvPIPy/VT
	 V/4kytIyjikt25VGbi2TERBIUWXK3UfYa8Kt2MXFoVf8GEpZq2Qhlg6zjWoZpPeYYuZHN
	 ls2NlEM/8/otZcgNDN2cAznW9UwFh57Etdnk17uDPVrbmF63iWLofTLmonDreDLotOI3c
	 QVa4TWuMtdJy+XVDqA+7YLEeAttGPdr+O7tvjjzIbvJ28zTVVGicy7Dfx/kuse26/Ha4T
	 1r90TQyPAucPoE0LVcPUScZfKVu5ETK/F/UoQaubHltBQJB39bxwj6sKiVbI1vwOvBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cAHhi5GW;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91EB606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 20:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B91EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cAHhi5GW
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so311371866b.3
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798059062; x=1798663862; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KskqXpEbv3OoZMs7out8xHrB9QOW7szwHsHOmLd69Uw=;
        b=cAHhi5GWoofOCiNVBqfctdyNYdUilGLrp/R3CetheicUPFZ84cvzBv1P1dvr7pF+jL
         m2fdOc+chhwBhhRmEUflsTJ01YNYIVG/NCgG0vIBcWuH8rjfmtRuc0zeDXYpt0uJxjqj
         QYk9fjbCO19jCYM3zpfRS9EYAG5ZZv5HCVw0G1ersCLMEM7rk5c15wv5S3Nv8NrAKk4g
         ubiqk/bOsDg2e3QWgr4OR19smH2IscY+fQmIsL1eh9qxT5sadIvhDtJ+a+QvzPn736hX
         2988JzLWXOZtcnZV9Stxuy7z2HR68WDgz6hibqgk7UF87czNyGJV9BcWXhbkN0ulBWAz
         Mvgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059062; x=1798663862;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KskqXpEbv3OoZMs7out8xHrB9QOW7szwHsHOmLd69Uw=;
        b=IS3AbgCfWqXTqFIl1wYZcDt1nuSf3+cdkf+AoM81CK8LvvKLLsrkwoIDUM+2Wpoedq
         8BCdPP4zBmtUHwISWeS2KQ66zAHPByzLcmrZE4DOzL0UBT//tjKXPpbqy5bex8myzD3J
         rgy+XsYIjfJQHcmS+tnfl2S/GqWVkrCf+ly5aPDVbCjrz+zSLVMzmb+ZReaI2DoqbafY
         z8VWvNDjUnPOtCsdp5felTHg6ZVNdTpeKjBswov7c5miy+IFkqDhaELiYRsNqSD9h7kV
         CE4B/ZFFRE6p4iMo78O6eTTFfnizY4SuZbxNmtqCYe8RYVXzcpnwPQKyAkku0TewcE3s
         Bb/Q==
X-Forwarded-Encrypted: i=1; AL+hErFqUOu6A28Pygssqg6Gvm0q+Vs9T3tReO7qAr3iEkULaLzYfkZ+jpWJnt72BkKj2E0ZJtXqNTobG81yIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uExgomvxIsrIZguoFH/QY/oMPguaUHPq0VF98Au1FhNRWlcZyHx
	aLboYEiMnG3mNN/w97FcccnEpGZbfKYJOuY+Rj1k8XDq0TRLNn+LFuXLhDRw0HxZqVc=
X-Gm-Gg: AZFdTZf8vhnEfICJthPuzC1WMuzFnckB9eGGfU/zcWX/WNJuGYhc1hpRoe7u84HOAm0
	xIj+XbVGntqK21FzBoQn5hYHiEomArQ+jqeYJ7Q0WdOthBF+0dsj4SUiiovY/AIyUrSt26JNdSQ
	8yyquWgokiqLuj0sQrrv/IHos3rfi94pvxaP4N9zg/3aHTUa7GAsm6PoQyZ8ickdyYU95cCtZt+
	fU/p7A+PXhZDwU8DWXlHVRu0hwrncSut4olITb4ourBxzd9ywkEhs1jf3yE0+uLwrsgeP7PWG68
	n+e5riH9kZb01iyifww77H1vl2OVzYQAqG8ye5N/5z8L2bOJ73v72NPHL3egCh9oMRThd2YWPM+
	zYHYXxsdeytUr+nYLNV9K+LDHjhaFjYHduDe/s0YDb58tERSecHVSyOM9ly43KEu2gZvykW3pac
	iSzCv5seJD/EdJlZnD1Bq94uKa9/PiVkSBqxC6ujnZzHVMABN4EqByPI5ZfrlopEMZp332igMcb
	f2UCeK/rSu4y0zOWe2/rcm7YGmPYJfaGTAP7p25cMmI9Oq/3PrrS5HuR5psH8oa9Nonfl/I5OSH
	rQdB1D+22oi9V5gwHAbiNllf3fRlM/3hbF1nPXrSwws=
X-Received: by 2002:a17:907:db15:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c59ea94561amr492344066b.41.1798059062074;
        Wed, 23 Dec 2026 12:51:02 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm11528606b3a.3.2026.12.23.12.50.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 12:51:01 -0800 (PST)
Message-ID: <f22d5c8d-612c-4c2d-84c1-98b635ee9451@suse.com>
Date: Thu, 24 Dec 2026 07:20:56 +1030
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
Subject: Re: [PATCH v2 2/3] btrfs: raid56: only rebuild the vertical stripes
 covered by the read
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
References: <20261223201201.1496716-1-caberliner@gmail.com>
 <20261223201201.1496716-3-caberliner@gmail.com>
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
In-Reply-To: <20261223201201.1496716-3-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/24 06:42, Christoph Berliner 写道:
> If a raid5/6 data read fails, btrfs_check_read_bio() calls
> repair_one_sector() for each block. Each of these single block reads runs
> recover_rbio(), which always reads the full stripe from all remaining
> devices, although only one vertical stripe is needed.
> 
> For one 64K data stripe with 4K blocks on a 3 device raid5 this means:
> 
>    before: 16 * (2 * 64K) = 2M
>    after:  16 * (2 * 4K)  = 128K
> 
> So for a 400M file with one third of it on a missing device:
> 
>    before: 267M + 133M * 32 = 4533M
>    after:  267M + 133M * 2  =  533M
> 
> The 64K are also read by one bio per device. If that bio fails because of
> a single unreadable sector, rbio_update_error_bitmap() marks all vertical
> stripes of that device as bad. So on raid5 with a missing device one
> unreadable sector makes up to 64K unreadable, not just the block that can
> not be rebuilt.
> 
> Fix it by only reading and rebuilding the vertical stripes set in
> rbio->dbitmap, which rbio_add_bio() already sets for the range of the bio.
> 
> RMW does not change, it still recovers all vertical stripes.
> 
> Data without checksum can not be verified after the rebuild, just like
> before. But if P/Q is stale, a read that so far got -EIO only because of
> an unreadable sector in another vertical stripe now returns the wrongly
> rebuilt block, the same as without that unreadable sector.
> 
> Suggested-by: Qu Wenruo <wqu@suse.com>
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Well it's way simpler than my expectation. Good job.

> ---
>   fs/btrfs/raid56.c | 17 +++++++++++------
>   1 file changed, 11 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
> index 60f270c3a33..bc7315ce13e 100644
> --- a/fs/btrfs/raid56.c
> +++ b/fs/btrfs/raid56.c
> @@ -1987,10 +1987,11 @@ static int recover_vertical(struct btrfs_raid_bio *rbio, int sector_nr,
>   	int ret = 0;
>   
>   	/*
> -	 * Now we just use bitmap to mark the horizontal stripes in
> -	 * which we have data when doing parity scrub.
> +	 * For parity scrub the bitmap marks the vertical stripes in which we
> +	 * have data.  For rebuilding a read it marks the ones covered by the
> +	 * bio, the others were not read from disk.
>   	 */
> -	if (rbio->operation == BTRFS_RBIO_PARITY_SCRUB &&
> +	if (rbio->operation != BTRFS_RBIO_WRITE &&
>   	    !test_bit(sector_nr, &rbio->dbitmap))
>   		return 0;
>   
> @@ -2088,12 +2089,12 @@ static void recover_rbio(struct btrfs_raid_bio *rbio)
>   	index_rbio_pages(rbio);
>   
>   	/*
> -	 * Read everything that hasn't failed. However this time we will
> -	 * not trust any cached sector.
> +	 * Read everything that hasn't failed in the vertical stripes covered
> +	 * by the bio.  However this time we will not trust any cached sector.
>   	 * As we may read out some stale data but higher layer is not reading
>   	 * that stale part.
>   	 *
> -	 * So here we always re-read everything in recovery path.
> +	 * So here we always re-read these vertical stripes in recovery path.
>   	 */
>   	for (total_sector_nr = 0; total_sector_nr < rbio->nr_sectors;
>   	     total_sector_nr++) {
> @@ -2101,6 +2102,10 @@ static void recover_rbio(struct btrfs_raid_bio *rbio)
>   		int sectornr = total_sector_nr % rbio->stripe_nsectors;
>   		phys_addr_t *paddrs;
>   
> +		/* Nobody is interested in this vertical stripe. */
> +		if (!test_bit(sectornr, &rbio->dbitmap))
> +			continue;
> +
>   		/*
>   		 * Skip the range which has error.  It can be a range which is
>   		 * marked error (for csum mismatch), or it can be a missing

