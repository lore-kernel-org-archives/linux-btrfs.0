Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602566;
	b=RRWq6TJfUmr654CBrOUOwuqdT993RugmWxOnWiSiUfuv/jXv/1fnLUv49jnzJNjECHWO
	 KFhm9raZ2NeAKtbs1hw798UUZIGq/UtdHQGPKyIOj0sTO9gMBq6VrOAgCwEsjxJHi9gD5
	 4d5m5LiHzVDARCL1aKMsK54eiG3nLTjCEFVFM1h8dAEQYtAMpIY7xYhguW2QvjWIbwFKT
	 cHWjGj+f8Wm88B96GsdZO0eyMWm+V0l9XTZqTmC8tI9qTIoE9j3QdmBVwUwP+mVl8nVk3
	 RXco/5kGwYJV5/lhqrswAnFfh/Qp5QOSKmHbR23CGAtEpUhuvZ+poGsCwMnlvawsHmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TYVXWOdp9ZN1mt9guHGsxkIIfJKR8TYdGoc2rNY2GV0=;
	b=p/ccCet3kl/r/S772Vm4aaQkz7g4+/pQ2WUN6kj1hw79grfLuZEaLWHrOHcWShsW5s76
	 2EIckXM3Hp5l8CK8MeAn+5UglAz9jZ3ouh3RPoAvRhAUI9s+buFiI8QFtRQTVMoGnMTnh
	 kPfcEGAeRTEVyOPg8aeVCMCCZsyz2tDyha1r4SmJz/yfy593h6ZkC4ZDfyCJ+Yd93GLhu
	 TttCAhjAPqBndl8XrzWw1lExPf6Hj27mR+i/qkE6y+h3a6U08FktyT86KyU3dYxs8hiEe
	 MEidqzUsN9s0YrU9y2Kqe7yMqRh+9XLFogy5QCmmZyCPxWQ53ZMmAQvIZD8TjUn8PXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UN21trI1;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FF8606A335
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 03:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FF8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UN21trI1
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so46128475e9.0
        for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 19:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798602564; x=1799207364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYVXWOdp9ZN1mt9guHGsxkIIfJKR8TYdGoc2rNY2GV0=;
        b=UN21trI1JK/6nYVCR4f2CWF4x7+zo11keq6SG3WXgOIyVpB2OoxIagaczlI/I1GXSm
         7DqFpybUoJF89+hDPyspM0GcfyFc+zRFqS4gciFkdocWhXYQ692fongH8yaDmRsGPyn8
         Gdjap6yVufubPy6cJR0fjma04Bn6AVy2muyrRHQTbQFRQTpAbek8gRGwVYfwUztDF+cS
         NTkGsW1bUha6MKbOSa+9j7LkMSNzwj1gxyfve2L0MRmDIn2fLxAGtJLAj6QLDwBzOqRi
         m7iC9ei+tjfuAkTyVK29p/9Si4XtStRKcptagz/Cuft0Z3/V/Oh3MhZnIvnKTHrdSx0o
         nvRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602564; x=1799207364;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYVXWOdp9ZN1mt9guHGsxkIIfJKR8TYdGoc2rNY2GV0=;
        b=Yfi8yxfyOwsMpHBjsUaeb8ZLnYH4d2XX5Se+E9svA72/t0hltZudsykPBJgPDswqYP
         ZmqJcL5MjW6NI0nYOIAgg4dzLz5xnSv7E/YtlrJicY030SmmoF81KMRYE6TLI3xpC3P/
         oBts6kkE5LSWiO7PSkzIHn9T8GlJdqNs/ktJFGmhsZ22knVyfgQon+IpII5YaZZhATx7
         2PnE/+fQ2UXer9BNo4KUDAGqZdCMWSiNfdUfds2I4zATfb5LrO2/Mi3Yorh7oa99GAGd
         T54f12VuGR7Pfp6+l6SGPXG6LIia+ceheq4BoniOqUQeOJGN4ZjnmZ9Bysf1NQkacrRx
         6dDQ==
X-Forwarded-Encrypted: i=1; AL+hErHJ3tSL/oXb8BOXSvm6Gjd4KxkJ6GIRymiy/A9fw26VOs0YoSemmC6PSzJgP/+fD29/h6QvFtjhJS9VLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5mV8Hvf+s4rGy9z3diJQG9COtWVD4bwqiLSX3YtLYD+4D6VNW
	+EJ6EnlyyFweWyAGvQn8+6m8jr/wVxIOCCGQseZMknVs9fM45El9p7fDlsShrFpVp+s=
X-Gm-Gg: AZFdTZfjeEb06SLFWiEZEYDsgFUwGiimPGswjIcw2OCCjQeBqFqPZltzWEEVyOZSCJG
	N7KLEyzO5OKzLaI9kDABmCgcQN4B9dKEL0rT5nSkQ098S+6WusDVcFHYaybxCoNvpdJrODpf9I+
	w+KYXghPXRPqUKh/3Gw1U7BD9OdftUjEM29OrnKhJxwyux0Gp20OuCUXGds9dBYCgiWmyEOyWq+
	T7exKMYTrhQq3DNG1YRs3adtHiKTYrXiB07gdPoO4ZYYZSTdf+3Hc3kMIL+8G5wj2jZJKwy3dnZ
	Bvf2twsiaF7KRxVJY1NbOB1fcRXz070VUmnM4/0dkRcyECuGmWlzyMKmGOgeMVDZdSEh5oow/Sk
	3T/MgeyP+4ACq1Doo7eWBiWTNsk/sNe8id2NIQ0rKo5WnplTWrDLNqIWiPxj2aIOrts0miJtwtH
	PbkZUHJNzwgl1ZwBX5Pi7KM3SqcMpvFuvucmbVJ9Q8PrGrrGYVQKYI+yi1Wt7fn5KJaMfCmdsLD
	lF3ENSSgcdq50UlneeHhmJNwRhm1JYCGsBUATklMZNoXgTfbahusjIH59jxhYgQHnPD0MXzDy6X
	SkKUQeeaJQp0YfG1gaaYSMe8+Rg/3H5CgcwZeSMH0WQx
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdcf8b1971mr386348225e9.22.1798602564519;
        Tue, 29 Dec 2026 19:49:24 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm106001585c88.8.2026.12.29.19.49.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 19:49:23 -0800 (PST)
Message-ID: <67fdc142-93c3-4199-9cb7-37cce8aa2199@suse.com>
Date: Wed, 30 Dec 2026 14:19:14 +1030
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
Subject: Re: [PATCH] btrfs: accept a list of rescue options again
To: Yifan Feng <evanfengff@gmail.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Josef Bacik <josef@toxicpanda.com>, Christian Brauner <brauner@kernel.org>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 Yifan Feng <yifan.feng@bytedance.com>
References: <20261229215216.53298-1-evanfengff@gmail.com>
 <15dbb408-8304-4791-9a5c-5c323bc88b32@suse.com>
 <c3b64e5a-4c46-457d-8451-82ba220e6cc8@suse.com>
 <20261230033855.77291-1-evanfengff@gmail.com>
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
In-Reply-To: <20261230033855.77291-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/30 14:08, Yifan Feng 写道:
> On Wed, Dec 30, 2026 at 10:21:15AM +1030, Qu Wenruo wrote:
>> That's unnecessary, as changes to ctx is not reflected immediately.
>> Only after a successful parse, btrfs_ctx_to_info() is going to reflect
>> the changes.
>>
>> So that's why we are always directly modifying the ctx members, and no
>> need to bother unknown options.
> 
> Thanks for the review.
> 
> For mount(8) you are right: it gives up at the first refused option
> and the context is thrown away. The case I had in mind is a caller of
> fsconfig() that goes on with the same context after an error:
> 
>    fsconfig(fd, FSCONFIG_SET_STRING, "rescue",
>             "ignoredatacsums:nosuchthing", 0);    /* EINVAL */
>    fsconfig(fd, FSCONFIG_CMD_CREATE, NULL, NULL, 0);
>    fsmount(), move_mount()

Yep, that's a case where stupid programs can still do stupid things.

But if they choose to ignore the bad options, I guess it's their choice.

Completely ignore any valid resucue options but keeps all the other set 
options, can also be very confusing.

> 
> An earlier version of the patch set the names directly in ctx, and
> there this mounts with rescue=ignoredatacsums, half of the refused
> list. With the two variables it mounts without a rescue option.
> 
> That is a caller ignoring an error, so I do not feel strongly about
> it. If you prefer the direct form, I will send a v2 without the two
> variables.

I'd prefer keeping the existing direct ctx modification, which can 
reduce the size of change, as most of the btrfs_set_opt() lines can be 
reused.

I guess Sashiko may or may not complain, but considering we're already 
doing the direct modification, it should mostly be fine.

Thanks,
Qu

> 
> Thanks,
> Yifan

