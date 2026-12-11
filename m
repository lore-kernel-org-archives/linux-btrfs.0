Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025895;
	b=A5/iA52x2LlmEjwk45kxVXzCAABkvIHdPW5uD3YceSntsArkFdMhK1DDUf57x2lUgffp
	 J3hl1J4q42KS8N/5WlkbdUdUiMVKJxqjyAPryX1iw+vHf4WbgX6YlShl5gTNbEALs85VU
	 WnBzuVacZcq4QsUbf67kBMBo14ZCfXSSUaf11Gddafh87Dns+cGKZtHsvQjXL4qNkvFhc
	 mAPwKltTHq8aprhFA4ozpFy6tApDlraxKpCPQztb+HDbrTlkoR9UUMsQU9eAZxccFRrff
	 0y+NKUCzTjQ34yxz08HPggUCfq3TuiVfvmcvAcwx24VjsKvX82tAUThMOLgJhl6bgKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lsLbB7EKaDstXNwe1F6usDA7Mqq2lu0ErotjXq0uapc=;
	b=H9yZHLvwdYJrrthibdp8euCgKXzeVQfqqLDtWuYcmMg7mVfu0BzKkceUb+fdjANksQrf
	 O0qMpflbOAHjk84wzDNZ+FiNVG2y01cO+Bhwmut6XolL9GJK8ko8OHEevdzi1wE1eTVic
	 fxosDuiAHWINzqQIv+1VXN7B7atwzkimyYEjBW0pzqCUxbJFUzPTUHLIcNs4jzh9V5vCd
	 1dMVDOy8vsrCgn0+uTSvqrOF5zCJoK6B0nAWdYLB2IXvtbAS24IFABHqcYGfspVrfmmJV
	 +/IkRsXlGsXVx422645z+Rl9U3R3CW60TVlYZPHAMTESmJ0Cp5WOMfNL+1++me6MHDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yen3J927;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4E1606A33B
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 21:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4E1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yen3J927
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55725f83eeso203992766b.0
        for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 13:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025893; x=1797630693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lsLbB7EKaDstXNwe1F6usDA7Mqq2lu0ErotjXq0uapc=;
        b=Yen3J927pj3Lhd5lJ7mQpTyY+5Shlw4g5Eerx9Gg4QtxNoGRbrOKzQQ58dMudbf/9e
         kaKe+1uS8pftuNJEe58OO4sFcQSxxACUf4vrFi8nAS6nRYRpfE4Pj6VDsHbbbASp/KrP
         sJ3GaMICAH07tEt3SjWDQ8rS0SkMtrmeytV5GzLIM6PWBBS+765Wk5HGbgxvwclRN71n
         KxtDyGZrLbuXUWAR7yFmxKa/dlxM2VRG3gBPEvoJkJb2G+t0m1VHHx5ZTsYub4gtLgFA
         bu6q/80LvU3je4OhX450BZLDszX+Q+Smg0zqT8isjQWZ1c6V3pNr/kixAs0VMvqPstXJ
         tX9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025893; x=1797630693;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lsLbB7EKaDstXNwe1F6usDA7Mqq2lu0ErotjXq0uapc=;
        b=SReCaM4jjQ4i51m6Bdq+CjRsg2rrfOMbKWgG3I9PpMrbz+7Q4BKnjLVoLvmJK4o6l1
         lNvmqksg7NI1QeSCD5ch5VQHk76qq7zrHczw3lxEvTPyr3giJXc/Wk7wCq/iwFbTvBR0
         pWRIuDX1IRqPg4MEXnrmDiOPdvc+6aAHpCt7JcFmFtynSPAkLh640XupJ7H17CA0o5yv
         UijL/qI+RPVdKXpFPjX1r1b1lar656NeSgwNUXO1jA4QPSmDTcbN39ffBoGZvlnVsdvA
         08zb4nVe0BRvQ+GcUz6U67C5vXfexbzIJWtbCbJqoaL+cM0f5hdMhR+iziOHTNQhIw0P
         MOKQ==
X-Gm-Message-State: AB4q+uEKguMbYrIkngJjaVEMiP06jnT0oNJBac0BYcd0WCEx9l/w8i5P
	fjDwcX0YCVKb7BNI3wVyXXeVDKlAEM7N5mxmdQTUYBq4eVwjPk4ckJkerbhLzKKj
X-Gm-Gg: AZFdTZfwVA05Fjry5Ndrvnebidst805kBjUsLEz0UH+FynOK+cfPc7pEbDxlhtdNRZ4
	u45RlCjqsc0R8+jTNQgFQtlUdJj2PwGl93MbjKPeT9nJZgzTARNyHZW8v1jfkQt1Em8dHN2JkvG
	uCmBbkIb2Dy54YuR5eNdAC5CQkSwR5OjWySdB99m5mPGr14GGTOY4bqsx07f4yfMwjxlG/rlz4e
	vv7uECj15zhVllLHTfXCCxx9uNjcEZ6BaqB8TSgCOgi+vE7xqCmotsVopbR5/gJDdNtwU0YQeGT
	x40MyOqztB9wg0hF9krnyn9lBQ4LSAudpoCCY9fuIfL7kxKa3jOzX5VYUNxbpuCD6LCSCyK3Rr+
	PN9wtOj+GlOEDW5+Zt+JsI9DS/Pkx78sHZGvYlJ8o1I2zFqwjBrhyDRd9hB5P2IE0X2+WFDZ92u
	zNKPkuxTMCCGT5m8BllkcrBfbUoF6qbXazNUH7qx1udNngsQfTfZ37HBLm6sTn2a79z/buvMqA5
	CWIIv/7DX7g3mmJq263WRsTQfHMz/atwq3EtT0oZJAHpfte+ebwp9NAuFfSTuwliRAEQ6PoDTlZ
	sZ3gsJmGAFhOXsAF9SRsA9SEJjqKG7iyTsjY0UtJ7ldS3Vfk+oAAbEFvXgXdmGlgVymvG3Wtaw=
	=
X-Received: by 2002:a17:907:608a:b0:c46:b9b0:8e8f with SMTP id a640c23a62f3a-c55ede1d91cmr394566b.41.1797025892692;
        Fri, 11 Dec 2026 13:51:32 -0800 (PST)
Received: from ?IPV6:2a01:799:3a1:9700:a869:738f:df8b:1c7e? ([2a01:799:3a1:9700:a869:738f:df8b:1c7e])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aaf11bsm124395966b.56.2026.12.11.13.51.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:51:32 -0800 (PST)
Message-ID: <c7131ea4-7b2e-4ca6-9cf3-e3d36f9ea7d0@gmail.com>
Date: Fri, 11 Dec 2026 22:51:29 +0100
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
To: Qu Wenruo <wqu@suse.com>, Torstein Eide <torsteine+linux@gmail.com>,
 David Sterba <dsterba@suse.com>
Cc: linux-btrfs@vger.kernel.org, Chris Mason <mason@kernel.org>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 Josef Bacik <josef@toxicpanda.com>
References: <cbe80e0b-b682-4a0f-811a-cabc28e22677@suse.com>
 <20261211213140.1690783-1-torsteine+linux@gmail.com>
 <a6428cde-bda5-4cc0-b834-dd9764d1e654@suse.com>
Content-Language: en-US
From: torstein <torsteine@gmail.com>
In-Reply-To: <a6428cde-bda5-4cc0-b834-dd9764d1e654@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/11/26 22:39, Qu Wenruo wrote:
>
>
> 在 2026/12/12 08:01, Torstein Eide 写道:
>> generic/475 oopses in the first iteration with DUP data and metadata.
>>
>> ### Reproduce
>>
>>    MKFS_OPTIONS="-d dup -m dup" ./check generic/475
>>
>> 1. dm-error fails all I/O, so a data read fails.
>> 2. The csum lookup of its repair read needs a csum tree block.
>> 3. That csum tree read fails too.
>> 4. The kernel oopses at address 0.
>>
>> ### Cause
>>
>> A repair read has no end_io. Its completion goes through
>> btrfs_check_read_bio() to btrfs_end_repair_bio().
>>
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
>>
>> ### Fix
>>
>> Give the repair bio an end_io, btrfs_repair_submit_failed(). When the
>> repair read fails before it is sent:
>>
>> 1. The repair ends, and the original read gets the error.
>> 2. The other mirrors are not tried. Their csum lookups read the same
>>     csum tree, so they fail too.
>>
>> Two repair bios can fail at the same time. Set the error with cmpxchg(),
>> so the first error stays.
>>
>> Fixes: 7609afac6775 ("btrfs: handle checksum validation and repair at 
>> the storage layer")
>> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
>> ---
>> v2:
>> - Give the repair bio its own end_io, btrfs_repair_submit_failed(),
>>    instead of a special case in btrfs_bio_end_io() (Qu Wenruo)
>> - Set the error of the original bio with cmpxchg(), here and on the
>>    "no mirror left" path (Sashiko)
>> - Remove the reference to an unrelated patch
>>
>> v1: 
>> https://lore.kernel.org/all/20261211183802.1112404-1-torsteine+linux@gmail.com/
>>
>>   fs/btrfs/bio.c | 13 +++++++++++--
>>   1 file changed, 11 insertions(+), 2 deletions(-)
>>
>> diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
>> index 2e12a6d7e16f..5c8e60eaeecd 100644
>> --- a/fs/btrfs/bio.c
>> +++ b/fs/btrfs/bio.c
>> @@ -183,7 +183,7 @@ static void btrfs_end_repair_bio(struct btrfs_bio 
>> *repair_bbio,
>>           mirror = next_repair_mirror(fbio, mirror);
>>           if (mirror == fbio->bbio->mirror_num) {
>>               btrfs_debug(fs_info, "no mirror left");
>> -            fbio->bbio->bio.bi_status = BLK_STS_IOERR;
>> +            cmpxchg(&fbio->bbio->bio.bi_status, BLK_STS_OK, 
>> BLK_STS_IOERR);
>>               goto done;
>>           }
>>   @@ -202,6 +202,15 @@ static void btrfs_end_repair_bio(struct 
>> btrfs_bio *repair_bbio,
>>       bio_put(&repair_bbio->bio);
>>   }
>>   +static void btrfs_repair_submit_failed(struct btrfs_bio *repair_bbio)
>> +{
>> +    struct btrfs_failed_bio *fbio = repair_bbio->private;
>> +
>> +    cmpxchg(&fbio->bbio->bio.bi_status, BLK_STS_OK, 
>> repair_bbio->bio.bi_status);
>> +    btrfs_repair_done(fbio);
>> +    bio_put(&repair_bbio->bio);
>> +}
>> +
>>   /*
>>    * Try to kick off a repair read to the next available mirror for a 
>> bad sector.
>>    *
>> @@ -264,7 +273,7 @@ static struct btrfs_failed_bio 
>> *repair_one_sector(struct btrfs_bio *failed_bbio,
>>         repair_bbio = btrfs_bio(repair_bio);
>>       btrfs_bio_init(repair_bbio, failed_bbio->inode, 
>> failed_bbio->file_offset + bio_offset,
>> -               NULL, fbio);
>> +               btrfs_repair_submit_failed, fbio);
>
> Nope, this is even worse for readability.
>
> One would assume the endio will be executed, and that will mark the 
> read repair as failed.
>
> The only reason it works is because btrfs_check_read_bio() will handle 
> the repair bio different without going through its endio function.
>
> This is a very anti-instinct pattern.
>
> If you really want to address this, you need a more systematic method.
>
> For now, just go v1 solution instead.
>
I will take and reverte for v3 then.
>>         mirror = next_repair_mirror(fbio, failed_bbio->mirror_num);
>>       btrfs_debug(fs_info, "submitting repair read to mirror %d", 
>> mirror);
>
