Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797749418;
	b=gz0z2copgauBKjk/awvLkpA/+z50Mctjwwc4wkYPyCDpiJHNGFhFdGztTj1FdBfm5LOu
	 oNljZNE3VHNH/uzCdd2hBcgmp4nLEyDCbv8oEZTiN5DvHp/KNmnmdlQbITHHKFyBssigo
	 +t2/L6OExSJPcXXLUw8vpD6w5/wxFUHp38F8Sgfv0U9ozuh+W29Ia8u7ouR8DB/vWrfY8
	 prMdW0jIGEAsMcw8HVikfNtREytVJBoFtELKTAQkQdKo/Fjzrad5g/HUp4g3sl+iCDuau
	 f35Zgs4Su4BBlNT4WaLnuyJkS6ENEf1DIhrDLK5rtZPKIh1hrcJ9wD8xBfuF+FMsjnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797749418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:References:Content-Language:
	 Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BcyxSE62SfL3Y5U1vz+jAcJnhBRX+fAOHrV2ALAiWv4=;
	b=1ZnGkvnmVLd8AYq3MkL6UznD4wdheuruuI5jWjJ5Ou3dpwuc+tlor3wpHuEeZyVKzVMY
	 53UIc08rLKRfv68+aWH1hXaiZqK5wRSs+9sZXaDvhbq1mIx9HHioQDGCTR6YVXd/8+MOs
	 FZOC1u4qWgGwhyvg5NMFIpkXifC6LZ59k7LFp4XWQhlJlT6xrMdSlVPJJpRq6lI8sWo+I
	 Wbr9uMS3AFc5YpB+jUo26EYmNHbmqXnS0P1AF/3Dg1JAFdI6XkNWzcHewBm0jA8qbBhHG
	 g96SOc+ksiu+l1UN3KEHVt6cIUCHbxJ1uvKWcpUFYs+2BD4gHCl2aKvkj45Gnge30nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="L/H9D2QP";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03119606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 06:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03119606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=L/H9D2QP
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso16404875e9.0
        for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 22:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797749416; x=1798354216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BcyxSE62SfL3Y5U1vz+jAcJnhBRX+fAOHrV2ALAiWv4=;
        b=L/H9D2QPHmuWJTQ7wQ6ZWdSdfayPhYFouAYrt5IqHYMvFpdd1mcHQKw5aNVmXL0wW5
         5WvxwybUwqtIGcjQZqow5liWeXBGwls9v/ZwU8LOCN3SSIC3nf3g0czuVdSFeoVE6lBL
         4+twFCmOW7oySoXZfXR9JsXKQ4LUCzT41ar/8V98xsVajm49vo13ZWyQ1xIy4Z5shSeq
         RASv38NFTHosRXx8rW6tcAmYiLhVreZT5rA6BNkGnSEHQckjoo28KIi3vZrq8BT1Xtrm
         xyAHzDSincba9RXsG7dVELOAd/vzYl4hhUwKzjJuPGfXDRi3kIy+JYa9QGSYZvHLBQ02
         R0DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797749416; x=1798354216;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BcyxSE62SfL3Y5U1vz+jAcJnhBRX+fAOHrV2ALAiWv4=;
        b=BxqjzaiP/z8xbDwyBMBC+SxvwJg0tNK6IL1cYWUKaUUSPcxFPa1aqVC5PSQ8haMo5K
         1+jN62ITSejs0irfrKjISRX7SmWPKNldPlGPiLkQzxnS8bxuxNeOM60nbkRPC5p+cuAb
         YcvXgwq9/Exjcq/5cMZ2SAlM2LZCmTgjHLjJGEUp1mLRb37CSDdaf6dwLTndiZlRf11F
         ZAgLYmW+2W6nM4E//FynZsOnnnUUCABJ/I0TmKEsaw83gpEeeLsL1Qqd9QKqzCi7276R
         VYuii8jVAugC/MznbuLFhg892+TVfQj628INiEmNIVF8jvFBLf1KI3YbBvKwwKsn2SdT
         wnzw==
X-Gm-Message-State: AB4q+uFK66vyj9Tz8ZDYJXEWfO3BA5w7sFbeY+/Z27NvuvjdfKcuwff7
	PdLS9c44ntmzUaWb4kjA9K1FPQuu7tyipSKYgCLRsoG5oCMDKByatcoN5vzHMHtnvlb6o5PmXa5
	EUv5Ejp9KQQ==
X-Gm-Gg: AZFdTZcb6z7jH9B1/MkH+Cq15DjvvHrkku2OOuTBpcUScLi4+Nytw+v77ntFfbchVj1
	EqsotcUA6DiV9sgSnLUVz29SNSjPEl6KTLhkTO4Wy7hTRDp86guJJC9arDR6M6waw98IZtPgqeT
	EcidWMqwEDQI/G3HHY08gL+Qp5v3wgDquD3m2WldFm6VmysXk1aFdr/JMAxP6X+BXAi0eZcbo6t
	YEe4cXci1YLJ+NiiMiW8BPMGin1jscdKH1ZGkbvFTqJJy/fewjb00sfSHrvqKLwr4Jv5SENbV7k
	8sBsJAFikZMxosc2OTc0PHz6FJ/h9AggWzngspt7H8t83+IT41ffWq004061df7J61jHLW2pbBg
	cpmyXcXSxN9bZiWCs3zrPiv/47qQoUsXMRXgondGUNOTB+CTOgNDTQ5dazzGKDYExhGH/qhJ9Ov
	BvkRj9j286YI0Box9yfjmiCJSsden2s90gRMK0SGiYzthUi8ISbmYDExlJ+l8mzwYH40rexNWvM
	NgB2w+DM5q15xnZVWuAvnbDAtYS9KI5NfT5nwpdgP9A3+qVZdaCDXe69ZkpnS+Lx99T9XK5hmYK
	557NbGcJAOCRfRkiEhGVW5nRu6R9wQzywpgwpVDg7kw=
X-Received: by 2002:a05:600c:440f:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdbba83d48mr11073655e9.3.1797749416218;
        Sat, 19 Dec 2026 22:50:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm3611647a91.9.2026.12.19.22.50.13
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 22:50:14 -0800 (PST)
Message-ID: <3aebfd01-2032-420d-a3cb-9b7e438fa186@suse.com>
Date: Sun, 20 Dec 2026 17:20:10 +1030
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
Subject: Re: [PATCH v6 0/3] btrfs: dev-replace: replace_task related cleanup
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
References: <cover.1797714618.git.wqu@suse.com>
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
In-Reply-To: <cover.1797714618.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/20 07:44, Qu Wenruo 写道:
> [CHANGELOG]
> v6:
> - Only wipe the target device if we can commit the canceled state
>    This is to avoid a situation where we have wiped the super block of
>    target device but the replace status is still RUNNING.
>    Although Sashiko is complaining about this, it's really a pre-existing
>    problem, and my previous patch is not making it any worse.
> 
> - Drop the cleanup of using a single @skip_rwsem in btrfs_map_block()
>    With or without it, Sashiko will complain about the pre-existing bugs
>    in commit 8cca35cb29f8 ("btrfs: don't take dev_replace rwsem on task
>    already holding it").
> 
>    Then it's better not to touch it until we have a better solution to
>    replace that commit.
> 
> v5:
> - Commit canceled item on error path to avoid problems on the next mount
>    Since we will scratch the target device, without the canceled item the
>    next mount will fail to find the target device and fail the mount.
> 
> - Update the commit message to shut Sashiko up
>    Sashiko is reporting an existing bug caused by 8cca35cb29f8 ("btrfs:
>    don't take dev_replace rwsem on task already holding it"), not really
>    caused by the patch.
> 
>    And a proper fix is way more complex and out of the small fix series.
> 
> v4:
> - Rebased to the latest for-next branch
> 
> - Drop a cosmetic change that only moves the timing of error message
> 
> - Change the replace_task fix by reducing the lifespan of it
>    The original fix is still fragile, meanwhile the replace_task ==
>    current check on makes sense for the scrub process.
> 
>    Other processes will never see a replace_task matching current,
>    and the the scrub process will never see it changing.
> 
>    So change reducing the lifespan of replace task seems to be the
>    simplest solution.
> 
> - Simplify the error handling of btrfs_dev_replace_finishing()
>    Instead of replying on both @scrub_ret and @ret, completely rely
>    on @scrub_ret only.
>    This makes the 2nd patch a little simpler.
> 
> v3:
> - More cleanup patches for dev-replace
>    Most newer ones are minor, e.g. changing the message and its timing.
>    But the error handling inside btrfs_dev_replace_finishing() is
>    important for later replace_task cleanup.
> 
> - Directly modify replace_task when the replace is suspended
>    We do not need any extra lock, since the only reader is accessing
>    replace_task without lock anyway.
> 
> We have 4 errors paths that do not properly reset replace_task to NULL
> after the replace is cancelled/finished/suspended.
> 
> This is reported by Sashiko.
> 
> And since we're here, also do extra cleanup related to dev-replace error
> message.
> 
> Qu Wenruo (3):
>    btrfs: dev-replace: fix the incorrect error message

I'll resend this patch as a dedicated one.
This is small and simple, no Sashiko complain.

>    btrfs: dev-replace: fix the error handling in
>      btrfs_dev_replace_finishing()

This will be reworked to find out a better way to handle the two failure 
paths.

The existing canceled error path is not reliable in the first place, and 
Sashiko will never stop complaining.

>    btrfs: dev-replace: shorten the lifespan of replace_task

The same is for the replace_task usage.

This time it will also be a dedicated patch with a different approach.

Thanks,
Qu

> 
>   fs/btrfs/dev-replace.c | 46 +++++++++++++++++++++++++++++++++---------
>   1 file changed, 36 insertions(+), 10 deletions(-)
> 

