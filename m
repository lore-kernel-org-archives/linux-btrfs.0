Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370305;
	b=kzupArHcNfzCMDTrI5XFe0bHIetx8g5aHpVFg4EAC8bJfgX4iB4rB8rOLbeotmRVmIuq
	 Zi/xCZRCHOMfZKj42X27/K90HZaEAhEkjCqsaCrrTt2ynZCC+VAEu7ncHVCEloKtO0db5
	 xCJeO4CDDgkt1uF0JxYE6W3GZWGRvDsjGWzE9N4rAdk1aaFudDHtWka+86wDhZmCDzd3s
	 8Z0ojMicVBO+Ez3F///EnF6Hm91HsDdoOdporOBB5vjrPsN0xe6M1e3vGfi1VBjHxxyql
	 MqG7wzNLJfrpiU+MFzPbKh01BpAHehZc3zhCw2LusyoSM1wKYCXUFHJlPLUeoa5ODFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mvqqIgxd9VOEsY5kgBUt6R0BT8j5JZzZSU8DKg7ul4Y=;
	b=ZShMdbGf8PzyVJ+/vy4cFh0wutUM8esiMllP5NLUWaiPYdc3RZj3koJ08R/82qdTnu4A
	 3vvKio+q50wZxXYj+oHmHewhGpqzoPZFEnliGFM5oLRLwRwWkbz5o9lk2jxp8w6yXgHg9
	 JzNjjge6COMGnklhXzD6gFwbBoCQwhXNvBb5nWsv0+Zcfj4Ab3w4eVyczIRAsaIPnlwTM
	 AahwJjWZgsishtnqdzmpBstJSY+3FuePrT38FHEKiCvbcWGDrtncHvk9unxYS0veL1ZlP
	 cOPZHI7IfpuHs95BrefuJ3eTOWbwQcFxSgM2jDzQHYY79ZcddBzBpLQLK69PMnqxtAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TQQI+7pu;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20C9606A32C
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 07:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F20C9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TQQI+7pu
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d5b2db4bbso121548666b.0
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 23:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796370303; x=1796975103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mvqqIgxd9VOEsY5kgBUt6R0BT8j5JZzZSU8DKg7ul4Y=;
        b=TQQI+7puDMP5PLNp/MWTAOigVVsSgkIhrxu1Vzo/eMbQFIN+VtBniCo3Ahwk33u881
         ZAy561B5/q3Oa2DZhOwAnYA6t2hNxK540uuRSz72ZtZ/cqlytr5TPx3ByEh0a0I2sbNt
         H/YzR2rLu+8xIPXiayPOjfrDNPxWXIhfMHsNXe9uapl2eApZL/aOiJzoKNFr7yrZgHEN
         G2XxggdgmmEz2hcZ27dsM7GV/7bgOolcvrwrJdb8MR0U9qujM2ydqzx5h7YLJOoZhQac
         X7Rwj5OaXIUa8FFsBZs+dZi9bgNYNKv/Y+Rwo0sdTCjDHFqLvDe+424fbp5jZhnmcR4k
         ChlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370303; x=1796975103;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvqqIgxd9VOEsY5kgBUt6R0BT8j5JZzZSU8DKg7ul4Y=;
        b=uB2dqadOmQ7pICROIkx3qcUDJc05V838mIvGHjqSvVtE6OkNgyQDHeG8Jpfr215saR
         5LJUlCsoFl8KiDylKF6rRVov3UwEOEjc6vjlfM6soRkvF4UsO7lmFp8hrOxhswG8pUx9
         y81WMes6gzRKnewLQVj1AJH3SPjLl5GMF2ITcDEytWhyPowqPNIIDx4YX1gIEGt1EnWm
         jOhvDDV1vPsPN9C8NcNwyjnuzMAKy57/8OVH9dRTT9Q3k87Whq6wQhxpkAv3WO/xCk7P
         8CYQMKrQhQ/YBekZjb93ITaGkBGqfQhQmA8rQyAtl7CY4ydfd3PbjfAQyC/INIBOkjjL
         pu5w==
X-Forwarded-Encrypted: i=1; AL+hErFbBeootl4yi9+Z/AT59Oh8LaA1+ScfAJ96qewxEPj1zuuAW8t58BAZLH2Mi9yB0syuGGr4eHhRdr7cbA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8GNNPspovPTZixw3ORDI+MN+suJ3qS37F78Ju6svdUTiJHSXPY
	hW/HaLTUwYkz9Q9760hKhdLNNbSKa7gl5gXRWTmh5S6eWhJzx1ggaSK8futgX8nJ38w=
X-Gm-Gg: AZFdTZdvcao7ynoh/dgCSyMuOwKSPkcZNClrsa6g1mPwtK/s+CzrcT72rR8vfIZeAZp
	H+FngV50RhK3TLpLnb1BucuMiQZ8JQv9uUTW5YS+AbSVF3Tl7ghvUGVSdibIuS2vlcpBJCdd9sy
	BltL0SFGO5rsR6v/ptsOUIZZMEKrmxzhm0nl64YfdOXaGZN22hiAYoZ8jRIdPNgj7PE+ZEuQPs6
	YVYbRAc44N4zy3Q1esHXHD6vg+amrl12bW3/eMptE079pNqRoD4Pc/4qNh28p5/8KZEEqYv4HT9
	bJGz+Uo/pCT0vL6SW/QNta4bEATC0ZwkT2MDKZO9UiKWhhyaETxKUIy05li3Yr9MM/pMhQlNpKu
	5XqDSqqSHuNJ0QiL3ymq4vGIdGDRFgdhjrk4+mEnrnsbbvI/Z7SDVauPRFb2vZLVJRxKgtNSNZ7
	vcuC9Uv3i1gLLNQpgopHTZi4sWBbqyex4vAHxFMKXJay+pl66Cb9Lmunq9Gpmgp+SJrEPQXxkdT
	743t7dHVQEEWjk1dhJpQeAqWAyeOgOGIiB8bJ3/5hw5mMtOjv/46Yq0oCDGzTKFx5070dqw4IXj
	ii2xYmGwHiBosPWIirsu
X-Received: by 2002:a17:906:7312:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c525ee11420mr89802766b.26.1796370303233;
        Thu, 03 Dec 2026 23:45:03 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm992908b3a.34.2026.12.03.23.45.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:45:02 -0800 (PST)
Message-ID: <a7333246-d470-44c6-afaa-b2d2c1139060@suse.com>
Date: Fri, 4 Dec 2026 18:14:57 +1030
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
Subject: Re: [PATCH v2] btrfs: release path when directory item lookup misses
To: Kyuwon Cho <kyuwon.cho@skku.edu>, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <jbacik@fusionio.com>,
 linux-btrfs@vger.kernel.org
References: <179633801253.494204.6186309960874553365@skku.edu>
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
In-Reply-To: <179633801253.494204.6186309960874553365@skku.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/4 15:31, Kyuwon Cho 写道:
> btrfs_lookup_dir_item() translates -ENOENT to NULL but leaves the search
> path populated. None of its callers needs the path after a lookup miss,
> and reusing it for another search can attempt to lock an extent buffer
> that the path already holds.
> 
> Release the path for both a missing key and a hash bucket without a
> matching name. This fixes may_destroy_subvol() reusing the
> default-subvolume lookup path for its root-reference search.
> 
> Fixes: 175a2b871f46 ("Btrfs: don't allow a subvol to be deleted if it is the default subovl")
> Suggested-by: Qu Wenruo <wqu@suse.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Will push to for-next soon.

Thanks,
Qu

> ---
> Changes in v2:
> - Move the path release into btrfs_lookup_dir_item(), as suggested by
>    Qu Wenruo.
> - Release the path for both a missing key and a hash bucket without a
>    matching name.
> - Rebase onto the Btrfs for-next tree.
> 
> v1: https://lore.kernel.org/all/179621325129.2602895.11924465461211600620@skku.edu/
> 
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> The reproducer triggers the recursive-lock warning on the unpatched tree
> and completes cleanly with this patch. A reproducer is available on
> request.
> 
>   fs/btrfs/dir-item.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/dir-item.c b/fs/btrfs/dir-item.c
> index d39f85035b43..9819f0e25ff6 100644
> --- a/fs/btrfs/dir-item.c
> +++ b/fs/btrfs/dir-item.c
> @@ -234,7 +234,9 @@ struct btrfs_dir_item *btrfs_lookup_dir_item(struct btrfs_trans_handle *trans,
>   	di = btrfs_lookup_match_dir(trans, root, path, &key, name->name,
>   				    name->len, mod);
>   	if (IS_ERR(di) && PTR_ERR(di) == -ENOENT)
> -		return NULL;
> +		di = NULL;
> +	if (!di)
> +		btrfs_release_path(path);
>   
>   	return di;
>   }

