Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338165;
	b=eEGCbkMYO8BAje9ouNZEA+3wU4PmmylTdPDNLOMKKSKm+03yLYfFWmP/7BLFRK+3hf9l
	 KQbrROq4Z0DOXapWzGaW1kQMOI2NO8lkBfEx6SiQ31AMe1INgMVnl1j0YFalakHaAHa9N
	 4iObmsrqh/NPhRHUMarPqsoDbuLL5+D28FTZtB/eeynS/m7RXjKaf1+r0++qLJjLUKSjt
	 J5+2d5BSQCDlTFkuPXczfHc7CVw2uGgtWqN4Y4wCagS9eGHT6xC2rTATnV9xRsI5SW+g3
	 n6uDRXayRT9iWuGQ+dtLn70UnVQ8Bl7Jv9mzltO0XS568CdjPpIyyWbaMXSUqP7lgcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y1oC/sYcAlJ9+AG3nKkepWO3yJxQV5KngdiSVJ+N744=;
	b=vWcBuT9UmlO/VolKFUnzxTgWA8WEndpveTA9hAg821/XJ7SfFQrQ/D1g9XjnHxdjXA2a
	 4Z45G/5eAPSBI9zbkqkx7b6LbinxbhSaOigv6iM4QHcp0EVVhNUGfc0knrrA9A3922h2D
	 zfkKe7yLsG1thcQeJc2lp8Eb7mIY3ErNVge9DCIduzafpT7K2CJT/WK7Upof2qH5i0yGt
	 0z3uApkBrIbUTvhyIKeGeAbTVHTOKxiwCQbMMMQNsgX5tGTewLxWdwMUFqZ1uX0fN2wOl
	 6mFr1fdDv2wDFGtD4Y0LoPfGuvDA11WAGOS7XAlZ00Koo/PJ8957EWc3lhmlmZfP3vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DaahVify;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8DE606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DaahVify
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c523a954b36so59591266b.3
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 14:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796338163; x=1796942963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y1oC/sYcAlJ9+AG3nKkepWO3yJxQV5KngdiSVJ+N744=;
        b=DaahVifyjOsRO9JFAXRJ9NF8BdZz596dDqtX0RU4Au/mom6yMqVyQVGePNkhmmjRhq
         CsyFNHrqWxOaxlIIb5HmWqj4/62a4f529lkyWHBzlp9tWA/O+Qwt5mGqDNHCwSumMsI9
         524+NcSH8KwEPtJO5GN1u3KaKRhYyz7XzSAdknQBJ1w63b7f1zkEnSJrhQl7Cgycji4N
         2ykaJPItzVTqOmNjVd3amH3awJnWSVRAU9UiBJjnnMZwp/gw6BuQhrDpus1bjBBaztrE
         m3G40wioIiTj3HNMQQ10TRKh+VkmXkcflpo1lL2aRAr9WrrXJicJCKfMprAA2Bzz6m1N
         SMOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338163; x=1796942963;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y1oC/sYcAlJ9+AG3nKkepWO3yJxQV5KngdiSVJ+N744=;
        b=s+AlkH+Js4+vhCZ2BvjrE1iQ8aX8qxhm/ms6v79AZMev3ZTHOT6acg/xnPYe8/DWk/
         ZKm1bAJTdyVKsXYAgv0t5n7sOlzGPC4JAJAmxtQv2LS4UKHMIkLn2VS5cQ+zdjUtMclj
         /LFs5UzpYkgXCvXtuFWsT//0+IJPb7h3QJN3eVAcgbcAOfdKEinK7qb11V3MvMy+A8X1
         NZVRzZUvUp8eeRMZSPfLCT6jjRQnJ1wAoYl9ScC1QpwWnQk1ltw3LRxclvsHanaV5rAy
         Jqhp8zi51oZHES4tGAE0zPyxCeYA90rQECJqfwAycVySe0/bpWT2LOraYStPn4r8/ofZ
         5SiA==
X-Forwarded-Encrypted: i=1; AL+hErEoHnDM0SfjDSeIP8CkMpb+eLEECsLTQwVoH+DCSchc1Yl1m4pRKGB15Ej2DlZNZOkQKCidlThiiNIqzQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/zfjGGZcu9/IrsclROkDs88lTKHm0vtRe0M4thygNUgq/wqTr4
	Hq26mCWcZCS6JBCrPCB2pwMqLeGo5I0ptw7bBqa1Rf3A7gJtP4RNNJbPw9/6k6SxzS0=
X-Gm-Gg: AZFdTZcqQ8zmP13CMhk6jiAPwwKBEEaJ/rPs9tZ7VlS3c6v7VymknFruvanOibC56zD
	DfEoDEP0cIUxLAvZmYJe+/vNwGo/QNA3Ginvgjt688uBja1XTJ46c44dtbWByJeDnifiwNXjEbW
	LR/FXh6KXBB6MrgyMPOcdvoqH2g+zRzScocU1omkeT7lQC4ESqMDiSRev7Pkbru3FpDDerSmcJ4
	M3w4sLr02T+JdKbC2+JsEBFBhptBTfUqf6rrpcW/JZt/0SgjCJLkEaKnxmSvKKoA3sVncoeJ+ke
	nAdnw93ksXPWCGG8mpRZD5gHfIPCthrvLLpEWue4TvymqzpM16DNcwqf5c9ymQ9wsSjRbwGaIU3
	/1pfKGBgbR1Q4BF3q/RyuFCTehkXwzWWCpsXCBbOg/UX8ZlKo1QleG9FpvUquqGtwPaDRUC3z7r
	h6f8Yaja22yBvbmovI+bycQEUIxB/k6NsUksqXXPXTxtTlBrrlFlHTi4pFDyCYBr4N72NvrDhGT
	2igWEQDeEUBgg+qC05xMldbql3oXcaA9IuPcQF7HoDDoQJJO6G4OC1OadRyaV4tc9qF723clYwz
	et+sFMhzYzTTAN0zoN0P
X-Received: by 2002:a17:907:3f19:b0:c29:f5d5:5a9c with SMTP id a640c23a62f3a-c5262557237mr4207266b.38.1796338162874;
        Thu, 03 Dec 2026 14:49:22 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237dfbafsm185013a12.24.2026.12.03.14.49.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:49:21 -0800 (PST)
Message-ID: <0b28a13e-e721-4a64-9281-5b425c72de09@suse.com>
Date: Fri, 4 Dec 2026 09:19:16 +1030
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
Subject: Re: [PATCH] btrfs: avoid divide by zero in device replace status
From: Qu Wenruo <wqu@suse.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
References: <179621415210.2663592.7568004661797615598@skku.edu>
 <013bc575-d32d-4e3b-a454-c5dcc4ae1e6b@suse.com>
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
In-Reply-To: <013bc575-d32d-4e3b-a454-c5dcc4ae1e6b@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/4 07:19, Qu Wenruo 写道:
> 
> 
> 在 2026/12/4 03:12, Kyuwon Cho 写道:
>> btrfs_dev_replace_progress() divides cursor_left by total_bytes / 1000.
>> A corrupted device item can provide a nonzero total smaller than 1000, so
>> the inner division truncates the divisor to zero.
> 
> If so, that's the wrong location to do the check. Check it in tree-checker.
> 
> A device's total bytes can not be smaller than sector size, or even 
> smaller than the first super block.

My bad, that can not fully solve the problem as the device removal set 
the device size to 0 and commit the trans.

So we still need to support the zero sized device item, meaning 
tree-checker can not fully patch this situation.

Although Sashiko still mentioned a possible divided-by-zero path for 
your patch:

https://sashiko.dev/#/patchset/179621415210.2663592.7568004661797615598%40skku.edu


> 
>>
>> Calculate the ratio with mul_u64_u64_div_u64(), return zero for an empty
>> device, and clamp the reported progress to its documented maximum.
>>
>> Fixes: 74b595fe672a ("btrfs: factor reading progress out of 
>> btrfs_dev_replace_status")
>> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
>> ---
>> The issue was found by an LLM-guided test generator that we are
>> developing as a research prototype.
>>
>> The reproducer mounts a crafted Btrfs filesystem whose replacement source
>> device reports fewer than 1000 bytes, then queries device-replacement
>> status. Mounting the image and issuing the ioctl require root in the
>> initial namespace.
>>
>> The decoded trace is:
>>
>>    Oops: divide error
>>    btrfs_dev_replace_status (include/linux/math64.h:83
>>                              fs/btrfs/dev-replace.c:1079
>>                              fs/btrfs/dev-replace.c:1064
>>                              fs/btrfs/dev-replace.c:1104)
>>    btrfs_ioctl (fs/btrfs/ioctl.c:3228 fs/btrfs/ioctl.c:5680)
>>
>> The reproducer and patch were tested on v7.4-rc5. The patch was also
>> rebased onto Btrfs commit 14bf1d1d3641 and built there.
>>
>>   fs/btrfs/dev-replace.c | 10 +++++++---
>>   1 file changed, 7 insertions(+), 3 deletions(-)
>>
>> diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
>> index bcc8f5713fd9..fa94b83a74a5 100644
>> --- a/fs/btrfs/dev-replace.c
>> +++ b/fs/btrfs/dev-replace.c
>> @@ -1063,6 +1063,7 @@ static int btrfs_dev_replace_finishing(struct 
>> btrfs_fs_info *fs_info,
>>   static u64 btrfs_dev_replace_progress(struct btrfs_fs_info *fs_info)
>>   {
>>       struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
>> +    u64 total_bytes;
>>       u64 ret = 0;
>>       switch (dev_replace->replace_state) {
>> @@ -1075,9 +1076,12 @@ static u64 btrfs_dev_replace_progress(struct 
>> btrfs_fs_info *fs_info)
>>           break;
>>       case BTRFS_IOCTL_DEV_REPLACE_STATE_STARTED:
>>       case BTRFS_IOCTL_DEV_REPLACE_STATE_SUSPENDED:
>> -        ret = div64_u64(dev_replace->cursor_left,
>> -                div_u64(btrfs_device_get_total_bytes(
>> -                        dev_replace->srcdev), 1000));
>> +        total_bytes = btrfs_device_get_total_bytes(dev_replace->srcdev);
>> +        if (total_bytes) {
>> +            ret = mul_u64_u64_div_u64(dev_replace->cursor_left, 1000,
>> +                          total_bytes);
>> +            ret = min_t(u64, ret, 1000);
>> +        }
>>           break;
>>       }
> 

