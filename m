Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599365;
	b=ARgFCV0jASK+0VNa0rjmoEOAB52eo/zXjuGwE5gShjmP/V2dimUJiu9A3sbeW+XVZJT/
	 hm8ZSeLjHrQ88nvLHBWGVCI427NRHvIZHyQc22w3qB4iqXbiZ3KRn6HuOYcvt/5mWDBvd
	 ajfdiCJ7R0ZxyJXIJeQaF/z/XH0AyTFInvnEu4HUNjltxPVZ3osKuZQk9VjXc6JEiz5BI
	 pdY8XawRhdlyZTzPfcLsG+XCP0JhIPIrXWyTH35WtDjm7jNbKUcNf1sHYnDi/03qkxq2Z
	 Tv6C2cgcznkqqWsBUkZGzqMPJladHnXc0jNuNYtHGeMsRhBubHtmgOSOzBp9Gms90Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9gwRFcU4wuYR2jW2805Jjb8FYavBI6nTugivgu8dF4A=;
	b=Dr8ByCScm4ZZsR9hgqQPcre5B2MOEzFLAQoa93ymFwrrSaBMYPURPT7/MlutYCWf5dVk
	 KX785kKVzu1WEGR2MXwIxvMi2BJkYNdlkuQtb4mb7lK6TfA5Onsvuiat4KF3kyhqtCS03
	 pKJFndvywtBUy8jOaxX6FShXvYJacKnDghOR/0l/2peSGQBvn179PrUm9D4dUopPcvaTY
	 vNDmVtaLsZiy18qdy6D3hySFC27JPOOtnaMiU5+3VM8Do4YQjPyDO4HTn4JDa+aY97r+n
	 3j61jF7CKq7NU/nDlfSy61gfmZ2CXbCNmvX9ytliQxiYvUr6lrYw9lEW3jigxLfc7ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eWWBeXGx;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EF6606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 23:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eWWBeXGx
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5551b16381so73557266b.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 15:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796599363; x=1797204163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9gwRFcU4wuYR2jW2805Jjb8FYavBI6nTugivgu8dF4A=;
        b=eWWBeXGxH7SI1msB0Kpl0wr4clC+Alc9ERst9ntxSVDTYBJgbEJXW1YNyQY95RAHqr
         7Q+scI88yaG+0AiOLTTRMtlJQxXOsU0bmnxt1GysZb5Is+nIjQYwdQfHBhev6IWshQRX
         SI9Totu4cMeuSdMnXvbkf3x82aRmnfIHZ/4n/ulaBALuqOYbdi5lwDZ/TJGVYPZ0DFE3
         yMrX1GCAnHfhKJgwuclV6eMli06pLIQ7BkYrsQ9nhc+T3BFJjmpwEDkQMWeE9t9eUl5t
         IL4FsZWiGIr6XexAqnOBpFxRP+hqHROhKi3X1p8YaU218S6sxndZoFs8D1fDLElMi3Xh
         qG3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796599363; x=1797204163;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gwRFcU4wuYR2jW2805Jjb8FYavBI6nTugivgu8dF4A=;
        b=y8ASR7jzL4Pf9vPmzEQ4TqAw71eNmKo7X6K7SGCZXnKBsdnyVJJo+8JFzane349wY6
         s3Fb+QC/IkSJuFNpeSs4AFuGyEbbMaZIvArcvMbtkVjv1P3thqsoKGWQ9XL6JxPRJLTt
         +n8aQ2sHb1o6lhhN+bH6NgGl39/TQRlEJjoZ8IMCModWgQFGN36Hop9lM9l1ArrACODG
         yNym7/9w4cEbh5JmENZf/zPhcKXo6XBUxuBMa5ZgjawDPslIabeia5yliyyhHnVO5/O5
         eNZ4EnNXWAclbkSeDVPRQ4dnGDCMT+e1FWNyUdmjO7ppMwiCj4TYoUJ1YUSjFKXjUJAj
         zFBw==
X-Forwarded-Encrypted: i=1; AL+hErG/qTMbuQJjtIW+z9P+ea005rdZOEvjrVfrP919uw7X2e/ftQWlbubCAFfDlv3/9C5+AcMbJ2tOeU4xgw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9rQY7yo1Djg8a9EMVSqas9qjUshnOHpRxICJAgeIAXxRDwbNE2
	ho9Zm44wx4ByFMm+7lSMegDyxiBudxkYpwKQlBEaRFIj7JX8fqYYqlatBiHMF8tor9XVYSYInY3
	XfgjHdKY=
X-Gm-Gg: AZFdTZeSLzrYJT5rysDnQPzjUjmMFSqBEH5n7/81mTUmHFvcRggLJbt7QrsCYqfmmKD
	SebEriLwuHqfUS3VD90ZvNZsoebt1qrk9lJbk2qSU9lBS9xUt6An5LuVJjwYUxgY+a2SNsBQpwQ
	6PkI85BSrIPApaXyBEq2N5x1jZOROQouxBuHJM9HCVSEa60SpEPE6Wkir2Vy8HXnUllyeQsBBmZ
	X9HHbk8IWO/cD4PsfA27uUC/22eMr22wi+t/BaSbWT/gmWwvT1ZJQk8wA2FpiU3FCo615+aTZyV
	O70NRPug3ubgdikWgzz99XuBbhb+T4Puy9A6C2InjgrRPhU8j2JdvoEXdzxZfzUeZPqzNYJ53wJ
	Ql8Z3zBzkcH9wz8kGBZpQ+KZsCv7XWVCbbNsKPT7yFczEqvjDJEkrKR0gTE+OsjmPY7xgt5x0en
	LJVTHXJTcrPCZlLfMEc4weKgfB6bXuvcsVz/vOE84OaZH1ogPuX3OW5tiqRzTY3gUf5dGe/d2Uy
	a8CTT9AoKSwtGmDw/GT9SWs6AoYk7OoQf2jrC8bWPR8W7XKaspD+TfDA/SqVH0fFKK5walpGESf
	OL/HX/crPnVIByCkhR5B
X-Received: by 2002:a17:907:a88e:b0:c41:266:68a7 with SMTP id a640c23a62f3a-c52621dbfd5mr488992566b.10.1796599363258;
        Sun, 06 Dec 2026 15:22:43 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm13854856a91.2.2026.12.06.15.22.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 15:22:42 -0800 (PST)
Message-ID: <0cd11a42-5549-45bb-affa-7b62979bfee3@suse.com>
Date: Mon, 7 Dec 2026 09:52:37 +1030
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
Subject: Re: [PATCH] btrfs: verity: skip next leaf search if we have no more
 key bytes to read
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <3636618220774b7abba6312c9070030290efe8b4.1796319948.git.fdmanana@suse.com>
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
In-Reply-To: <3636618220774b7abba6312c9070030290efe8b4.1796319948.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/4 04:16, fdmanana@kernel.org 写道:
> From: Filipe Manana <fdmanana@suse.com>
> 
> In read_key_bytes(), once the remaining length gets down to 0, we are
> still incrementing the leaf slot and visiting the next leaf, just to
> break out of the loop after since "len" is now 0. Break out of the loop
> when there are no more bytes to read and avoid visiting the next leaf.
> 
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu
> ---
>   fs/btrfs/verity.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
> index 8bd9f141f2f6..36e74b71334e 100644
> --- a/fs/btrfs/verity.c
> +++ b/fs/btrfs/verity.c
> @@ -404,6 +404,9 @@ static int read_key_bytes(struct btrfs_inode *inode, u8 key_type, u64 offset,
>   		len -= copy_bytes;
>   		copied += copy_bytes;
>   
> +		if (len == 0)
> +			break;
> +
>   		path->slots[0]++;
>   		if (path->slots[0] >= btrfs_header_nritems(path->nodes[0])) {
>   			/*

