Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022556;
	b=JBbQb2ZzGRiGO6z/cj0n+4D35oehjhQo7+hxbKlMf9hjcZrxDBwolA7BwHpFe+Jxcr4b
	 1Bzas1wh+WzHqzAEQN31OvlLI6cSn83EHccNHE6EjkFi2VRwaKmS8RdbYeE8XLqCgdVyD
	 AlS/6ITNeQSLYlYq7D9xRlBXOfSu6s3DSLjbZA8L6YErTfhqd9OW6okXR4rfwtAXX4rY3
	 IHP1JOErRDNy7DwdHNHZNa2nT4LDKK6lxXDcQ+NRzY4jUEUThxy+g9vM1aSmhCrNYj1oO
	 Xoosy8GajNEfJCn3qKL2gW2z1MF5Esg9TwObBSd7yKphcC7EL0BQ13Ov2CjLV762pww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=s6XlhyCACKgzJMpoD61rOhxyJplXpU/Mf7lI4s+W+m4=;
	b=t7ORzbq+hPG6XiMZ7TEkPjB1dldqHZdJ8cF6cc8Qz8aukxMw+724blsLWSKyrH0ap1FK
	 MicLPhhg9ihwc8QVzbvlbEQo7Ckfrb5P35i0o7fyvTSoSQ5aPD1g4W4GlLPkzFTSgrCr+
	 Pvczoo1eU8NyCef7FgfefjNy/3FlCtyNMB5nQHUW/zmvE952YobyA0g9X5Enr+PtbKUPr
	 3ahaDhjylg0zQBoUJGvvCjqEpkyo/3yNmxLfto7+g8KuZbClvP7umPYKL1Un1TBZTa3zk
	 b/G+E9AA34x0AYM1Ft4BerGzEm+I3ogLlQakWT3aYYJ/J8rcxl61nEBj9hcrC0f7UIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JpnWlexB;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401A4606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 20:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JpnWlexB
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c527383d51eso190350666b.0
        for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 12:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797022554; x=1797627354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s6XlhyCACKgzJMpoD61rOhxyJplXpU/Mf7lI4s+W+m4=;
        b=JpnWlexBHAdMlwKrkvEAmzOI/JFCK9jvR8150v8IIUl3ILVC275BCAxfWoy9T+l8my
         VtCVMh8gXMAVofP+kZGNP9DdFNIBNKvfc8xQSV4YuviiP4pIRgnSfRof1teWnSMv6oug
         OzybpEqKGaF4xlftG3kXD2vspOS79qZJQWU31gOH9vDmeax2Z/R3z65UEFALszreAfwB
         wFznxO3CmLjjKhwk24kusM4540chj57WzXrZy+6OgeqPY3UFwJTjAb8GyixlFigiUZiV
         E77Id4D21cCSdd7h1W6pWgJfhNwAR4ZJfPb8tk3z/rp8aYOUd05eXD0WsvbkZeryrujl
         6+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022554; x=1797627354;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s6XlhyCACKgzJMpoD61rOhxyJplXpU/Mf7lI4s+W+m4=;
        b=nRm6PalLW+k0+Hhw7ob9v3K3r16biRmN7OuXoBRTZ3uit38L7d0swTV6o8m/iyQmsp
         DO3Xbv5XGfOP3xv1lplOKb0CmfTx28mcZbSlFdZmZWFAnLw5furLkwdF7fBVNdpTKdUg
         DhckXh2WhSEKbaTx/RSv0I0ywiGcbu5YYC5c2x80/QvGtiIVGoAWEpSc8kLmyW2LV3Uh
         Xhtq5HaiF4woUPHEqEcXT6Tjv6qgntZxO163jkVoTT9Ham/qTt5FswmrQNNGHuzfxMQr
         OF7sEDaqtm0ZCyvB2HlvwGrmWHk9EHU3blFAxkQmnjZcLauJ/bVJk80OCJUD/Wc6GRID
         dSzQ==
X-Gm-Message-State: AB4q+uEEeuyQDSwL74/CIhI0hDMjolCckrxjLQEGFsYycEbwTSGsstHq
	r4c5FsLUGMQYHSVy1l15jNV22kcabLVKx1BzNeH4JxrI9/OS8AIMWt+pTF/VrqktHWIyeT4nIds
	n3E/wmtA=
X-Gm-Gg: AZFdTZcBbeupercdpdjilf8Fh5Jjw3cAta0u8r7S51V4bUGSG3udFYlkcoUrqqrYNNX
	jLvhxoOpVnv5rBpax5vPwO33FGkM9Zw6WYX16AA+ZvwqwWxTANlNjOrwps67XgHb3FEF7eDGPyt
	Wjdj3UbOEUzYjHa9hEbVvGrAkg93lDYCeTpt5rSlJK18Vg5sUj0IVRRiinL0J6HirM55M3zRtjG
	kry/9n4IeLJkBICABALf7bpKlNwq6wXrlXRjBerTIMXVe1UlE0eBjX6lkwmmqib02KatycBvJGF
	yeYd7Q3ni+GjhAnTARPJ0FQwxbud8f9HAlx7Ywhff3VZCbGHKmK+LMRvZlSn/TXujHXspqZVL+b
	959loHbk/0wvn1M1IvQlAVNXjB4i9rwJ84yZ1CLVzCkK+O58hALczzwDAJ8efw+9heBQTggA3gY
	ak9YQrBwQWY7sLokqkMd2outUiqY5+tLjbSPFt/wpoUnzlfk6msvzNGrUGhGVwiZdLy/Z3yy5TC
	HLpuZuraRZAHVXQP4zeGEJrGlNmduGTBv7DkPS99F2OGtxmAQO8fRWvTPB/K9A8uZdH88Nw2jlN
	Tz0lI44Ba+uN93BT5Uf2iWTIL+qerGwc524oF8n3TmM=
X-Received: by 2002:a17:907:3d15:b0:c25:5159:6a25 with SMTP id a640c23a62f3a-c55e958ab3amr44313466b.6.1797022554337;
        Fri, 11 Dec 2026 12:55:54 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm25931735ad.20.2026.12.11.12.55.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:55:53 -0800 (PST)
Message-ID: <cbe80e0b-b682-4a0f-811a-cabc28e22677@suse.com>
Date: Sat, 12 Dec 2026 07:25:48 +1030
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
Subject: Re: [PATCH] btrfs: end the repair when a repair read fails at
 submission
From: Qu Wenruo <wqu@suse.com>
To: Torstein Eide <torsteine+linux@gmail.com>, David Sterba <dsterba@suse.com>
Cc: linux-btrfs@vger.kernel.org, Chris Mason <mason@kernel.org>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 Josef Bacik <josef@toxicpanda.com>
References: <20261211183802.1112404-1-torsteine+linux@gmail.com>
 <0ae9c946-7f99-4fc2-9334-da584f2ca41f@suse.com>
Content-Language: en-US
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
In-Reply-To: <0ae9c946-7f99-4fc2-9334-da584f2ca41f@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/12 07:17, Qu Wenruo 写道:
[...]
>> But btrfs_submit_chunk() can fail before it sends the read. It then
>> ends the bio with btrfs_bio_end_io(), which calls the NULL end_io:
>>
>>   btrfs_check_read_bio()
>>   | A read failed its csum or I/O.
>>   |
>>   \-repair_one_sector()
>>     |
>>     \-btrfs_submit_bbio()
>>       | Repair read of the next mirror.
>>       |
>>       \-btrfs_submit_chunk()
>>         |
>>         |-btrfs_lookup_bio_sums()
>>         | Returns -EIO, the csum tree read failed.
>>         |
>>         \-btrfs_bio_end_io()
>>           |
>>           \-bbio->end_io()
>>             NULL, oops at address 0.
> 
> What about just give it an no-op endio instead?

Nevermind, that won't end the repair, so this is not going to end up well.


Although I would prefer to address the repair end_io() call problem in a 
different way. E.g. give it a proper endio function other than relying 
on btrfs_check_read_bio() to do the work.


And there is one sashiko complaint that you may want to address:

https://sashiko.dev/#/patchset/20261211183802.1112404-1-torsteine%2Blinux%40gmail.com

> 
>>
>> ### Fix
>>
>> End the repair as failed instead, so the original read gets the error.
>>
>> Do not try the next mirror. Its csum lookup reads the same tree.
>>
>> ### Related
>>
>> A related patch fixes a different bug:
>>
>>    "btrfs: fix bytes_may_use underflow after a failed tree block 
>> allocation"
>>
>> Link: https://lore.kernel.org/all/20261118170332.992625-1- 
>> vlad.wing@gmail.com/
> 
> What's the point of mentioning a completely different bug?
> 
>>
>> Fixes: 7609afac6775 ("btrfs: handle checksum validation and repair at 
>> the storage layer")
>> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
>> ---
>>   fs/btrfs/bio.c | 11 +++++++++++
>>   1 file changed, 11 insertions(+)
>>
>> diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
>> index 2e12a6d7e16f..40f27db13843 100644
>> --- a/fs/btrfs/bio.c
>> +++ b/fs/btrfs/bio.c
>> @@ -102,12 +102,23 @@ static struct btrfs_bio *btrfs_split_bio(struct 
>> btrfs_fs_info *fs_info,
>>       return bbio;
>>   }
>> +static void btrfs_repair_done(struct btrfs_failed_bio *fbio);
>> +
>>   void btrfs_bio_end_io(struct btrfs_bio *bbio, blk_status_t status)
>>   {
>>       /* Make sure we're already in task context. */
>>       ASSERT(in_task());
>>       bbio->bio.bi_status = status;
>> +
>> +    if (bbio->bio.bi_pool == &btrfs_repair_bioset) {
>> +        struct btrfs_failed_bio *fbio = bbio->private;
>> +
>> +        fbio->bbio->bio.bi_status = status;
>> +        btrfs_repair_done(fbio);
>> +        bio_put(&bbio->bio);
>> +        return;
>> +    }
>>       if (bbio->bio.bi_pool == &btrfs_clone_bioset) {
>>           struct btrfs_bio *orig_bbio = bbio->private;
> 

