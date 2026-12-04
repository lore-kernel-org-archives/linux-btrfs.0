Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370206;
	b=vdNw5O1Cs62AatdaafudOBCyLE07gaKlDmo5vYKKiLGNLo+EouSUKVYrb/faKaXrC+wX
	 KkxT0t3xT/43Pzl6CZaIUbGMg5EHWJZ5bJdzzesguqNuTy0nMJYV9Ndd0wJclHkpxkqDq
	 sKxCx7Pc2DLQORqtIdgJ1GGNK7Iqs+rfLAw+cAsANwbqU0gISlFgnMyCjuYdiY0wXJ/ep
	 v7S649TLS/Pn9eyYf45I64B4N1xVy/wwgq7fRE8AZaIdQ53IHledG3z/bnU2dNRdh+OdL
	 /HlEVDyrdvS6g4f9Oo/eLVwu3O9OLLhnzuTAdZihIp1bc6YAwFSofH8l1IfSmpI23Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WCaLPAdDLPaB3hyNuwNqhhMYp8dzksCfGT6rGvleua0=;
	b=hg0pBJs/S8MB+p6LDoQF++4cd+j2lSX0QEt6OHFiIXbV6G/fNs/Z8w6niEB8IXqylPV5
	 8ZXnjr6rmBrljVhNbsyW63AcwvlVyGMmyAiEHxLckd/ajvegVLPf6nadq7HJ5u7UKX30P
	 8v74QZPc7f6BAiLFE4GMZcJ63fkOJFeZOzfHIinMsXFz7axVFM7vvVIfxyjIkaIwv4HTz
	 E+Dih8HPMcikTBylKm0VYMKX7Lj5HCZVfRh4H2SjQM+7lVm9zuggfY7Ts6QrL7OYyNlF7
	 Z0HGnIfWBNBk6C6iFaLBJiOA7IlVhuq7SqaPlATbhYtDYUpnMpQE0EnIqY8jqJwRiwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=M27cw7Qu;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33B1606A32F
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 07:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C33B1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=M27cw7Qu
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so763815a12.3
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 23:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796370204; x=1796975004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WCaLPAdDLPaB3hyNuwNqhhMYp8dzksCfGT6rGvleua0=;
        b=M27cw7QuovWt9BhX5z13555tL9QKqg1Uldvf/SVZTzhXTSEUoo8T7DtuxipK7+Axi2
         ftdu/T7mX82PZcd++DExMYtXCsbH8p0GPxbEX6qYpgJ4i5yeU0ry2+ZNmnQ8I5CIc8b6
         CbD0/hjHIfLhpIM831qyHiC7L99lrjxn5QUOxrNznXBpdUSJB5FfsYCXLt/bigSQi23U
         TJ4V7otThUIIv/bpt00Sso9/m6zuvnpAggynHlSzbviI47UtFks4nl37DbTRVZ+QH7NP
         gOdLe/JhPygDmwtvBQUWYoOz4lwem1K1wEGV5UnbjiLC3eNEN9N8KfexPN83s9Rk4YlM
         hMWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370204; x=1796975004;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCaLPAdDLPaB3hyNuwNqhhMYp8dzksCfGT6rGvleua0=;
        b=CIgPqo8mi/7TKGz3b1N84Lf55WiRoChctuYr5+V9ajf+l/0WEBGpeOH9iU3aWap5Jt
         nNu8b/BLSQW8DGNx8gLV4MzLVPH9VbjkfOLk3mIIxvAYX13JtmE5AXkWpoFYv6nmjUhk
         ocjo2m8fn5my/a3iXQZqEaG1qnRhYLNh50IXwoyOZLVq739wlEbuHbUYpmuXC4Y6D/wH
         yaWFuNf2uObiUPc09RcY1PHDz+tBAcXBdYwOHSSt6gVvNmp+cxKWXvFAheUii+2AOybk
         sSQQVbzLaywBVTbLnPuJcYlhR3JrUWFLNb5w2CyHrPXnnr5BL5SgPOJzVnF9pVb5bggB
         Gk9g==
X-Forwarded-Encrypted: i=1; AL+hErFwTAffuVXlBbkLYg6e1V6gFSLZ3eBpObMbFozsfeSswGBHpkWhIsYV46THguE1KUpAj5n3D77xf2CePA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8TDkxel4CcIWnzQLMOCgrI1o6EM3MaaJBp6MLZX45ta9SQsdS9
	npwfevpXAfd08t9D6RtvQv80VBzCLRY2XydaU+zqQ27V7x5JsAH041P/TppXp8jAkRc=
X-Gm-Gg: AZFdTZdL1Rixnv6CMgdvZFNNX58aW3eNDPuKRbwM9BrFHipLHI8QQI9mcLMXjrNb0lL
	UWc8AeMRSU001FZFaCzZBn/cD+pQ5YHVCLxwycKXPc33W7n4A+mzPgh4GEjcWspRh53X0DJSodz
	rOVKnC2zpBda8QjD4HA9RpGkU3JaBEApeOWdd4MEPGpx9zcd+tBiqZ3rRqadYSIWbi9UCSnQbnz
	P41h6RKRllGmHif7AUEr8teO0qtRCiuYRRI1xJk2H2FkqIqbOogzJBcfyIlxQo1N9kSd7z95qN0
	dqUiS0AcrIGVxWsEC4Ovk6oLcQWkPnQk+G+8jKdQcTd524BCfCCSUMBB2X0xqeZUh3lScbl7kQO
	xaCKcg8gbLonL/VUDhS9xqt+9HVge0WKn+PZ+8RuagcyIi8hHFsgBc3sL28UaHNVA9vp6rWCN8y
	VxwRv56znnXuj8qrlGqm8BnY0N3OOnFnwxrdyCsE9ZWiMBnzZf5Kutt9K1sSxqRAAgv5szmmxMC
	6SobDx1yJvQENq/AY/a9PRS4U2fs9mcZzDO/QR8sNjpqWjY6l/gO7G9Ry8hHNQjuNnENtApZbwm
	O7YqoG0Wgf94C8WUUK/D
X-Received: by 2002:a05:6402:24a2:b0:6b4:2960:d38e with SMTP id 4fb4d7f45d1cf-6bcc213ef31mr663000a12.26.1796370204093;
        Thu, 03 Dec 2026 23:43:24 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm7830931a91.14.2026.12.03.23.43.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:43:23 -0800 (PST)
Message-ID: <d365bda0-f899-41a2-aaa4-2ab7136162ba@suse.com>
Date: Fri, 4 Dec 2026 18:13:18 +1030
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
Subject: Re: [PATCH v2] btrfs: avoid divide errors in device replace status
To: Kyuwon Cho <kyuwon.cho@skku.edu>, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
References: <179636379461.1106205.11311185197908776373@skku.edu>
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
In-Reply-To: <179636379461.1106205.11311185197908776373@skku.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/4 17:09, Kyuwon Cho 写道:
> btrfs_dev_replace_progress() divides cursor_left by total_bytes / 1000.
> A nonzero device size below 1000 makes the inner division truncate the
> divisor to zero.
> 
> Use mul_u64_u64_div_u64() after handling zero-sized devices explicitly.
> Also return completed progress before the multiplication when cursor_left
> has reached or passed total_bytes. Otherwise, an inconsistent cursor can
> make the helper's quotient exceed U64_MAX and raise another divide error
> before a later clamp can run.
> 
> Fixes: e93c89c1aaaa ("Btrfs: add new sources for device replace code")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Will push to for-next soon.

Thanks,
Qu

> ---
> Changes in v2:
> - Keep zero-sized device items valid in the status path, following Qu
>    Wenruo's explanation that device removal commits such items.
> - Return completed progress before multiplication when cursor_left has
>    reached total_bytes, covering the additional divide-error path found by
>    Sashiko.
> - Correct the Fixes tag to the commit that introduced the calculation.
> 
> v1: https://lore.kernel.org/all/179621415210.2663592.7568004661797615598@skku.edu/
> 
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> A reproducer is available on request.
> 
>   fs/btrfs/dev-replace.c | 13 ++++++++++---
>   1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
> index bcc8f5713fd9..8516227c01fe 100644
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
> @@ -1075,9 +1076,15 @@ static u64 btrfs_dev_replace_progress(struct btrfs_fs_info *fs_info)
>   		break;
>   	case BTRFS_IOCTL_DEV_REPLACE_STATE_STARTED:
>   	case BTRFS_IOCTL_DEV_REPLACE_STATE_SUSPENDED:
> -		ret = div64_u64(dev_replace->cursor_left,
> -				div_u64(btrfs_device_get_total_bytes(
> -						dev_replace->srcdev), 1000));
> +		total_bytes = btrfs_device_get_total_bytes(dev_replace->srcdev);
> +		if (!total_bytes)
> +			break;
> +		if (dev_replace->cursor_left >= total_bytes) {
> +			ret = 1000;
> +			break;
> +		}
> +		ret = mul_u64_u64_div_u64(dev_replace->cursor_left, 1000,
> +					  total_bytes);
>   		break;
>   	}
>   

