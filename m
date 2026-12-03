Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330976;
	b=uCVBLsf7eXj8hpHnciyX707X8jIxCjHTvZXsvOOnBWGc0UBRzkkojnIKceZOw+vegMjw
	 +1FCmGl+FGFDo9UXIp6+Xx0v7ReHqGkOjebiEoDi5LPQ2J/rB3wWGAVg0PonNtcYwwPMj
	 keVFP8eNzmPQWqHX4yIALPulRb8Dj7c8iBDmZ5Ng/iMZKAi9GdJcNd9aXp5Rj1ZXuGJBA
	 OhUzMF9JWdm9u25TWBPuUy59kemVgfgdPJZLE/6SvMs8fBM/oGjmBfRsy9aVmgKQynmux
	 /Ec3dZLTZrmnSRHXG1Vp+CYXTdCecU/EiAeeJgtUtdT4hBCojq3ZRXkZOX03mVV93iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CYL52KTxT1SuLN8tP5p4Ti4wCIBRDB5K30NpYttFH7M=;
	b=eCg0ksZBASUbpvO3G75a4EEgOzhQ17Xrw2PatulppxzfDU9hFJ9jXCp5O/3SoweC0N28
	 DhBkD1Wk6sHrpIINLvr4eb2ktMKwVT/dOhu3YVEnxpbHZRciSx4JZmMbByW//vY+GgfD0
	 QRdB4lsJZpvof5+ireHbQfa3pK5Z/oseAO/MQxB51wNE3SiFyshwhqzzf25SkjfpwGiQg
	 ONaxMyaCUPq3n4ZutVBY788EGjhobtsLfZ46zP6I63173XZyjYrJgcEo+vrsPDo/xibj+
	 cs2ljgPZ8gh1vCj7aYmEVbfONDBBWWy1lA5E5r40WRgY/tGgDq0MSyu3Yy6agZHXpVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OC1f75kf;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F59606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 20:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F59606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OC1f75kf
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso268963a12.3
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 12:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796330974; x=1796935774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CYL52KTxT1SuLN8tP5p4Ti4wCIBRDB5K30NpYttFH7M=;
        b=OC1f75kfWfG8f/IkBop9s/fTKXaRjXz4n1nCTr7T6o5ZBiQ3EHYpZ8xy/wuqaV8CWI
         +HDtsfrQGFXIzIu0yGX/jwpp0zhemDmSawu3y3ZAePwhxa97Sc7/PVnYOVPQqTV93SFb
         qcLAEWT4UEeE2CEhMPmdgbwIG/zxRTy4W7DplKV1MYtUe6TWD0Qa5BAiQWxImSFcmLOK
         ELVjy8ovo5+ThoVdjkmqdJpJ6GPqERV2++qQUhNle0Jx+wYCvUY03iKEEXXRSz/RbQUf
         aG3bUc3lG3i7wXozgwboam0BOs4at2+HI8dC8qHM/AlA/+GQcDbU91g3pgwoG7n3JCAK
         Y+Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796330974; x=1796935774;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CYL52KTxT1SuLN8tP5p4Ti4wCIBRDB5K30NpYttFH7M=;
        b=0q2xdsSHAFeS6irqYeaHZduVd+bWI7LZxtHqPeNNpSaqr26mZyGGcHORXdMRXJ/vEv
         kq2s8Q4n7/0E6c4JQB0MulvlxFc+bCg/AyA0WvaTa707DH11O33Tdbbg8sTtaBmWDPEZ
         2mwucIf+Dr9Ku9NwMKmIMtEhmRE+adxFMelkfveDOLOGsMN8gHT+FQevvs7CbM+AHq3R
         85JFX4Mc2kkc96tX8ahlKRH4rFHy/R7sDAVFzoInlPtu/KiGvFMIjyx5C4yEz6Jht+nk
         oQOdB67pW/hs0K6BD1/rtsJd8bzlsz8IKvoAD5uKwBZKusT3N3d0bjhQ1BpmrYSYQ4pF
         CFWA==
X-Forwarded-Encrypted: i=1; AL+hErGHNzkGc4MRFote2vwQ9d0TiGiHt5DfZZi/mIgBgXpaznvBtxxAsspdM/hXMM+IaUo7z4/W3vMoKWHE5g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ftzB07DAIEID601t+82vHIzBEr2ZhumdZiNdo9LHEbglNfH6l
	vfBOXb9Ixq+GxgvFV1r32pAwN5n2ttRECX1vetUNJ/cQ1gmTaA2MFscdCU/WPwm+Jic=
X-Gm-Gg: AZFdTZdJcfRLggBH6SOXXFle4A3Auc1v6l365NeR8nQ5etJ4A/nuU60Y4u2o+eel05H
	NRkFthj51r8MIyBNeHtJmH3nKiMTgUMkQYazFheapIef2sbrLjmr2z0EvPT5T4qrAz3ol7rE6xX
	4viml0KoR1PsrPHEI3RPhFByd9s2dBXTNEt+3f2sPDssuHYauYeLxF1vbV5IvKegzyVQbUveofB
	/QysxFXgAykyFc7KUKJ7+pFev3gQv23K41a7rG6f1jYuipYqUM7dphrg2h3vn/xbkuZlBk+13eZ
	RVduHlV7A+hMI2AvLPXTAawUnuKBY1fK0knMg9FDMi5b2XnTkNUBDWHLHTKi7V32E4Ie26tCsZx
	0XyxWxUOPMXZk9O0HN8/LJSMLFe2mn1pyfXn7nqyM/q+hNJusymhAmdrYNF7kkwyDGrhX+TaRHF
	tEWU9OO25t04SB1d0HuQmB2dcS2jgTJOiquGeLdYR5KBcXs+E4A/8vccX1/1ROm7NX/N2pb8bvd
	7rKQ04ZDAW7lEL9dxI8sEGq8ag4bwoK2ceR316S3IFgFwSwC2oEdg4FbQ6OQoo448P1qCjOliiT
	Y8c3VeBZdT//INp1pHFQ
X-Received: by 2002:a05:6402:2411:b0:6bc:a8dc:54fb with SMTP id 4fb4d7f45d1cf-6bcc04e388dmr55206a12.4.1796330974272;
        Thu, 03 Dec 2026 12:49:34 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm179692b3a.13.2026.12.03.12.49.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 12:49:33 -0800 (PST)
Message-ID: <013bc575-d32d-4e3b-a454-c5dcc4ae1e6b@suse.com>
Date: Fri, 4 Dec 2026 07:19:28 +1030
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
To: Kyuwon Cho <kyuwon.cho@skku.edu>, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
References: <179621415210.2663592.7568004661797615598@skku.edu>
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
In-Reply-To: <179621415210.2663592.7568004661797615598@skku.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/4 03:12, Kyuwon Cho 写道:
> btrfs_dev_replace_progress() divides cursor_left by total_bytes / 1000.
> A corrupted device item can provide a nonzero total smaller than 1000, so
> the inner division truncates the divisor to zero.

If so, that's the wrong location to do the check. Check it in tree-checker.

A device's total bytes can not be smaller than sector size, or even 
smaller than the first super block.

> 
> Calculate the ratio with mul_u64_u64_div_u64(), return zero for an empty
> device, and clamp the reported progress to its documented maximum.
> 
> Fixes: 74b595fe672a ("btrfs: factor reading progress out of btrfs_dev_replace_status")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> The reproducer mounts a crafted Btrfs filesystem whose replacement source
> device reports fewer than 1000 bytes, then queries device-replacement
> status. Mounting the image and issuing the ioctl require root in the
> initial namespace.
> 
> The decoded trace is:
> 
>    Oops: divide error
>    btrfs_dev_replace_status (include/linux/math64.h:83
>                              fs/btrfs/dev-replace.c:1079
>                              fs/btrfs/dev-replace.c:1064
>                              fs/btrfs/dev-replace.c:1104)
>    btrfs_ioctl (fs/btrfs/ioctl.c:3228 fs/btrfs/ioctl.c:5680)
> 
> The reproducer and patch were tested on v7.4-rc5. The patch was also
> rebased onto Btrfs commit 14bf1d1d3641 and built there.
> 
>   fs/btrfs/dev-replace.c | 10 +++++++---
>   1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
> index bcc8f5713fd9..fa94b83a74a5 100644
> --- a/fs/btrfs/dev-replace.c
> +++ b/fs/btrfs/dev-replace.c
> @@ -1063,6 +1063,7 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
>   static u64 btrfs_dev_replace_progress(struct btrfs_fs_info *fs_info)
>   {
>   	struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
> +	u64 total_bytes;
>   	u64 ret = 0;
>   
>   	switch (dev_replace->replace_state) {
> @@ -1075,9 +1076,12 @@ static u64 btrfs_dev_replace_progress(struct btrfs_fs_info *fs_info)
>   		break;
>   	case BTRFS_IOCTL_DEV_REPLACE_STATE_STARTED:
>   	case BTRFS_IOCTL_DEV_REPLACE_STATE_SUSPENDED:
> -		ret = div64_u64(dev_replace->cursor_left,
> -				div_u64(btrfs_device_get_total_bytes(
> -						dev_replace->srcdev), 1000));
> +		total_bytes = btrfs_device_get_total_bytes(dev_replace->srcdev);
> +		if (total_bytes) {
> +			ret = mul_u64_u64_div_u64(dev_replace->cursor_left, 1000,
> +						  total_bytes);
> +			ret = min_t(u64, ret, 1000);
> +		}
>   		break;
>   	}
>   

