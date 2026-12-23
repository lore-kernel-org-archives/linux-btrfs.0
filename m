Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011908;
	b=V9T6GB1aPSjdfZWDtFqNrZNmw22nb8m8y52EvYvj6RNITyn7S1LIk0hCl8MY0J+mKrVl
	 RuYIuNDEYCj3o9QVffYXCOUGRpGmS9DukY4ufX1wrykGbnEBSsApDa0STXNErWSj1gj6v
	 NUtEZyQss2V+6/4cSYo7NEshI9v7ZnahJjv6jLK/EXTt4Gats5bDSJmbM53mmkyTdMmaa
	 01589J6pBTXHEw0FIfNiEK8OHChhW9ECwHgOCY9SSDTUoCFrXBkMJomMEasUwPdnFyiCZ
	 UImmQr3DjSW1gBcsKe4xVPY5mr5XS1OR0JzO1T8v2Rb4cRN8gwu0lv28OcoMPT5yetg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pV82qWRD4XzLLMwEYBBqTsaQWz7aJdGfCSiONQMC82g=;
	b=1vpUYrB1bGiEBjJgjHAxeKF0H908GAvs+WjsUC+sgdorVjp3dzmANcQ/ChidwGnVJOc6
	 9ewufUakuc+ntlmomp/dpSYfMrBnLTxbSTjzIpEe2BOOHE3S5RtvMGQAgUkvjw0hBmzOe
	 nRoUlSunyK+UeONwDrmtIjuI63KDOD8yu2fNoqiwrwbq/OgWlcfRnuf/DN5lvfDrfamBt
	 2rYHUSOyUElgm28QfhfT0FEE+nCqGU9EjT/thJz7ZU9uxjFwam3OYZsrKJwkzIxTyiUft
	 0b0414AShdvSUKK1DH2086wKyXCskZmYkKFWS1ozZRTBnSjxUJOHy17MqLdnvX02xPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIzMGxpN;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7391606A338
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 07:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7391606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIzMGxpN
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56ac34384bso269597866b.0
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 23:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011906; x=1798616706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pV82qWRD4XzLLMwEYBBqTsaQWz7aJdGfCSiONQMC82g=;
        b=FIzMGxpNHuZr/lkGLgt3uAgeWir06oQMG+n3MXoaJuyJ1ho81tZyhIMEzGgg1h/oAd
         esd3fRX07xmjm9+V8lPFYVQRmsye7fcOplAAdTfrm4K7i+Bse/nO7roD4G6FTx4y35BS
         guLlBZzLALoUlKScmK9I0FGYV1yI7oV79j/31V+QDjuynImgR1ebn9gsfPQoBajc0sZ7
         yGIcrCdQB0jdqeStz0P9wGrE0P4CtR4w1Copvc2/BCZAfMpbelyhVR4nBsJL6INY5KiB
         cfJJ+4uN56cOXv+W5vUm9uNEJja9F4wTjfCL9tP3My1KyDJXSHh3PieTgGrAnQLSkfOj
         e/1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011906; x=1798616706;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pV82qWRD4XzLLMwEYBBqTsaQWz7aJdGfCSiONQMC82g=;
        b=Sln0YQbSiYZRwo+6EzTAZOAGsRPcezln01Mp0m9wzOM0KAsl5wFUw7bhJtRDCj/twk
         dSludyX3ce3iM/w8yI6KmRtyEj1E+gUYmkluG7so0WoBJKjFqSdvynsoPI44xa7AiNIN
         AfjOImgmNlYZfKUVct3cerg0XPdoyMv5lUkVGYGTeRUHRr/RBa1c/jFUexYdu9srTi/0
         zQA4ckn0DNora3Hc+J1aXHdxvVsdG+noyQUUtDm6caAXErEawnAyhUioul4kqJGcPGB9
         4Ky3VKLKBUEoc/UCiUGgKgcsSToEI74LKWFdpD54lGCVxDr41Iz5yFgrPxkxCKFRxjEp
         sfkQ==
X-Gm-Message-State: AB4q+uE1+zKoPT55yY0PvmyHj8uW/XfDrk4CiQIGknYK0celFuNLIQgH
	LeKR1sMwsm+MMkNlAR3NuIlN+FqAuCCL+k5DDLKLyDUQ8yZPbnihoeID
X-Gm-Gg: AZFdTZdNHOCWTpi4xCMaQSOEYt9D0V8RV9L3o7BQlgP4nsNMSr6mPGYMRk/8aISaTfL
	Ctz2ljsTj9UG1QuuapuJCqjaR0MMhoknVkO591BdeBU6KB9JL+mkwsk8zEezqGwBM/Z4U7FLnKN
	lIWTKGMJjey33mTDQ9x75vUBZlTd72RALBFeXMBxJKOjdtVyCE21gyVNRTnmwbpmvg/2BoZxkKS
	h+/3c6LySdb6ZlN22ftnvNwe59IwSuDnqxppOi9EqLBxAOfLTyxciFQffxgiDXck1Z7Ui8zDe35
	m+7yTN5xwtjKJi3e8pKglf7sQsyIC9PoBXxU5VaWJLuYMYHErQmJJRR9203udp5fU7cHoTognuQ
	hIghcNP5vb7yU1leu2hHIIu9NtqPghLXU8Ht1JyKFPiUL84IHG9XA2hvT213cry36zA0mt5PBgm
	AvW9L8ZSQRvOJy5ojqdOKUs7a7ACwQnOmcUuWPKhnspzoEXtZ34vQt8Ver1ShYzhrl7C59/91+m
	G09shTDiI6NqthYai5wPK0Dof9zbEHBTx3ZQGDle+fJcL3EsGLAyJwZYXvP72QDcmJIZxfSQjf1
	mQDTxRWvVWr4q1WEB02d8/Jqvo6ijbFxQB2jOjr/YbLhYEs3vgm5fZqvk+oaIDTVc+2i7NfVKB9
	btkHF
X-Received: by 2002:a17:907:1611:b0:c59:90be:189d with SMTP id a640c23a62f3a-c59ea80eeb1mr320400466b.27.1798011905962;
        Tue, 22 Dec 2026 23:45:05 -0800 (PST)
Received: from [10.6.0.3] (17.51-174-230.customer.lyse.net. [51.174.230.17])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65cfdcsm310947266b.69.2026.12.22.23.45.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 23:45:05 -0800 (PST)
Message-ID: <49fc961c-faa0-4b84-b4a0-33119ef9a00b@gmail.com>
Date: Wed, 23 Dec 2026 08:45:02 +0100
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
Subject: Re: [PATCH] btrfs: scrub: copy free sectors of raid56 data stripes on
 dev-replace
To: Qu Wenruo <wqu@suse.com>, Torstein Eide <torsteine+linux@gmail.com>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, Christoph Berliner <caberliner@gmail.com>
References: <20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com>
 <61e37b3d-6ced-4f7f-abcb-47d61320d71f@suse.com>
Content-Language: en-US
From: torstein <torsteine@gmail.com>
In-Reply-To: <61e37b3d-6ced-4f7f-abcb-47d61320d71f@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


Den 22.12.2026 21:41, skrev Qu Wenruo:
>
>
> 在 2026/12/22 06:30, Torstein Eide 写道:
>> Dev-replace copies only the sectors of a RAID56 data stripe that are
>> covered by an extent. A data stripe without any extent is not copied
>> at all. But P/Q on the other devices cover every sector of the full
>> stripe, the free ones too.
>>
>> After the replace, the free sectors on the target do not hold what the
>> source held, and P/Q no longer match the data. When another device is
>> lost later, its rebuild uses the stale sectors of the target, and live
>> data in the same rows is rebuilt wrong.
>>
>> For a dev-replace of a RAID56 chunk, copy the whole data stripe when
>> any data stripe of its full stripe has an extent. A sector without an
>> extent is written when it read without an IO error. A full stripe
>> without any extent is still skipped, as its P/Q protect no data.
>>
>> The cost is the read and write of the free sectors of full stripes
>> that hold data. On a raid5 test that fills three devices, deletes three
>> of every four files and replaces devid 1, 8 of 213 full stripes with
>> extents had a wrong P before this change, and none after it. The writes
>> to the target grew from 12 MiB to 13 MiB.
>>
>> Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
>> Reported-by: Christoph Berliner <caberliner@gmail.com>
>> Closes: 
>> https://lore.kernel.org/r/20261220181209.1017054-1-caberliner@gmail.com/
>> Assisted-by: Claude:claude-opus-5-5
>> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
>
> You should check Sashiko before sending future fixes.
>
> In fact, your patch has several critical bugs, that can lead to data 
> corruption:
> https://sashiko.dev/#/patchset/20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com 
>
>
My fault. I assumed the public Sashiko review was the wanted workflow, 
similar to review bots on GitHub. I have now set up Sashiko locally and 
will run it before I send a patch. I will do a V2
>> ---
>> Tested in a VM with raid5 on three devices and raid6 on four. The
>> sparse test (fill, delete three of every four files, replace devid 1,
>> then check P/Q of every row and read every file with other devices
>> missing) fails before this patch and passes after it.
>> ---
>>   fs/btrfs/scrub.c | 123 
>> +++++++++++++++++++++++++++++++++++++++++++++++--------
>>   1 file changed, 106 insertions(+), 17 deletions(-)
>>
>> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
>> index bbe74af3506c..1039e7202280 100644
>> --- a/fs/btrfs/scrub.c
>> +++ b/fs/btrfs/scrub.c
>> @@ -1317,8 +1317,10 @@ static void scrub_write_sectors(struct 
>> scrub_ctx *sctx, struct scrub_stripe *str
>>       int sector_nr;
>>         for_each_set_bit(sector_nr, &write_bitmap, stripe->nr_sectors) {
>> -        /* We should only writeback sectors covered by an extent. */
>> -        ASSERT(scrub_bitmap_test_bit_has_extent(stripe, sector_nr));
>> +        /* Only RAID56 dev-replace writes sectors without an extent. */
>> +        ASSERT(scrub_bitmap_test_bit_has_extent(stripe, sector_nr) ||
>> +               (dev_replace &&
>> +            (stripe->bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK)));
>>             /* Cannot merge with previous sector, submit the current 
>> one. */
>>           if (bbio && sector_nr && !test_bit(sector_nr - 1, 
>> &write_bitmap)) {
>> @@ -1972,6 +1974,21 @@ static int flush_scrub_stripes(struct 
>> scrub_ctx *sctx)
>>               has_extent = scrub_bitmap_read_has_extent(stripe);
>>               error = scrub_bitmap_read_error(stripe);
>>               bitmap_andnot(&good, &has_extent, &error, 
>> stripe->nr_sectors);
>> +            /*
>> +             * P/Q also cover the sectors without an extent, copy
>> +             * those that read without an IO error.
>> +             */
>> +            if (stripe->bg->flags & BTRFS_BLOCK_GROUP_RAID56_MASK) {
>> +                unsigned long no_extent;
>> +
>> +                error = scrub_bitmap_read_io_error(stripe);
>> +                bitmap_complement(&no_extent, &has_extent,
>> +                          stripe->nr_sectors);
>> +                bitmap_andnot(&no_extent, &no_extent, &error,
>> +                          stripe->nr_sectors);
>> +                bitmap_or(&good, &good, &no_extent,
>> +                      stripe->nr_sectors);
>> +            }
>>               scrub_write_sectors(sctx, stripe, good, true);
>>           }
>>       }
>> @@ -1996,6 +2013,24 @@ static void raid56_scrub_wait_endio(struct bio 
>> *bio)
>>       complete(bio->bi_private);
>>   }
>>   +/* Add the filled stripe at @sctx->cur_stripe to the queue. */
>> +static int queue_filled_stripe(struct scrub_ctx *sctx)
>> +{
>> +    sctx->cur_stripe++;
>> +
>> +    /* We filled one group, submit it. */
>> +    if (sctx->cur_stripe % SCRUB_STRIPES_PER_GROUP == 0) {
>> +        const int first_slot = sctx->cur_stripe - 
>> SCRUB_STRIPES_PER_GROUP;
>> +
>> +        submit_initial_group_read(sctx, first_slot, 
>> SCRUB_STRIPES_PER_GROUP);
>> +    }
>> +
>> +    /* Last slot used, flush them all. */
>> +    if (sctx->cur_stripe == SCRUB_TOTAL_STRIPES)
>> +        return flush_scrub_stripes(sctx);
>> +    return 0;
>> +}
>> +
>>   static int queue_scrub_stripe(struct scrub_ctx *sctx, struct 
>> btrfs_block_group *bg,
>>                     struct btrfs_device *dev, int mirror_num,
>>                     u64 logical, u32 length, u64 physical,
>> @@ -2022,19 +2057,7 @@ static int queue_scrub_stripe(struct scrub_ctx 
>> *sctx, struct btrfs_block_group *
>>       if (ret)
>>           return ret;
>>       *found_logical_ret = stripe->logical;
>> -    sctx->cur_stripe++;
>> -
>> -    /* We filled one group, submit it. */
>> -    if (sctx->cur_stripe % SCRUB_STRIPES_PER_GROUP == 0) {
>> -        const int first_slot = sctx->cur_stripe - 
>> SCRUB_STRIPES_PER_GROUP;
>> -
>> -        submit_initial_group_read(sctx, first_slot, 
>> SCRUB_STRIPES_PER_GROUP);
>> -    }
>> -
>> -    /* Last slot used, flush them all. */
>> -    if (sctx->cur_stripe == SCRUB_TOTAL_STRIPES)
>> -        return flush_scrub_stripes(sctx);
>> -    return 0;
>> +    return queue_filled_stripe(sctx);
>>   }
>>     /*
>> @@ -2261,6 +2284,65 @@ static int scrub_raid56_parity_stripe(struct 
>> scrub_ctx *sctx,
>>                         &extent_bitmap);
>>   }
>>   +/*
>> + * Queue the data stripe at @logical of a RAID56 dev-replace.
>> + *
>> + * P/Q cover all sectors of the full stripe, also those without an 
>> extent.
>> + * So copy the whole data stripe if any data stripe of the full 
>> stripe has an
>> + * extent, else the target no longer matches P/Q.
>> + */
>> +static int queue_raid56_replace_stripe(struct scrub_ctx *sctx,
>> +                       struct btrfs_block_group *bg,
>> +                       struct btrfs_device *dev,
>> +                       u64 logical, u64 physical,
>> +                       u64 full_stripe_start,
>> +                       u64 full_stripe_len)
>> +{
>> +    struct btrfs_fs_info *fs_info = sctx->fs_info;
>> +    struct scrub_stripe *stripe;
>> +    int ret;
>> +
>> +    ret = should_cancel_scrub(sctx);
>> +    if (ret < 0)
>> +        return ret;
>> +
>> +    if (atomic_read(&fs_info->scrub_pause_req))
>> +        scrub_blocked_if_needed(fs_info);
>> +
>> +    spin_lock(&bg->lock);
>> +    if (test_bit(BLOCK_GROUP_FLAG_REMOVED, &bg->runtime_flags)) {
>> +        spin_unlock(&bg->lock);
>> +        return 0;
>> +    }
>> +    spin_unlock(&bg->lock);
>> +
>> +    /* The caller filling the last slot flushed them all. */
>> +    ASSERT(sctx->cur_stripe < SCRUB_TOTAL_STRIPES);
>> +
>> +    stripe = &sctx->stripes[sctx->cur_stripe];
>> +    scrub_reset_stripe(stripe);
>> +    ret = scrub_find_fill_first_stripe(bg, &sctx->extent_path,
>> +                       &sctx->csum_path, dev, physical, 1,
>> +                       logical, BTRFS_STRIPE_LEN, stripe);
>> +    if (ret < 0)
>> +        return ret;
>> +    if (ret > 0) {
>> +        /* No extent in this data stripe, and the path is released. */
>> +        ret = find_first_extent_item(btrfs_extent_root(fs_info, 
>> bg->start),
>> +                         &sctx->extent_path, full_stripe_start,
>> +                         full_stripe_len);
>> +        if (ret)
>> +            return ret < 0 ? ret : 0;
>> +        stripe->logical = logical;
>> +        stripe->physical = physical;
>> +        stripe->dev = dev;
>> +        stripe->bg = bg;
>> +        stripe->mirror_num = 1;
>> +        set_bit(SCRUB_STRIPE_FLAG_INITIALIZED, &stripe->state);
>> +    }
>> +    return queue_filled_stripe(sctx);
>> +}
>> +
>>   /*
>>    * Scrub one range which can only has simple mirror based profile.
>>    * (Including all range in SINGLE/DUP/RAID1/RAID1C*, and each 
>> stripe in
>> @@ -2523,8 +2605,15 @@ static noinline_for_stack int 
>> scrub_stripe(struct scrub_ctx *sctx,
>>            * We can reuse scrub_simple_mirror() here, as the repair part
>>            * is still based on @mirror_num.
>>            */
>> -        ret = scrub_simple_mirror(sctx, bg, logical, BTRFS_STRIPE_LEN,
>> -                      scrub_dev, physical, 1);
>> +        if (sctx->is_dev_replace)
>> +            ret = queue_raid56_replace_stripe(sctx, bg, scrub_dev,
>> +                              logical, physical,
>> +                              stripe_logical + chunk_logical,
>> +                              increment);
>> +        else
>> +            ret = scrub_simple_mirror(sctx, bg, logical,
>> +                          BTRFS_STRIPE_LEN, scrub_dev,
>> +                          physical, 1);
>>           if (ret < 0)
>>               goto out;
>>   next:
>>
>> ---
>> base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
>> change-id: 20261221-btrfs-raid56-replace-parity-04eb8ba8a55f
>>
>> Best regards,
>> -- 
>> Torstein Eide <torsteine+linux@gmail.com>
>
