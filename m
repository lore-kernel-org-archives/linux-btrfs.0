Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098862;
	b=AMq1YsZAxVkZNdcAdw/lEPkuWI8I0crbcpBRutg7V7eExOXeeeS9BKLYhQxkSlA9NCUQ
	 3ax3eY4l9/5pEf2yjeQNqscLl0uDAuNXrPy8uYK3JQxHscSWnvAJESXFZc8pUR2T9vbO2
	 3jj8pH7i7TFZwDQEAqDOSUZbUmYHBnl+NoIFgZ1wyYaeVXTS1rCjqpuYSkfS+u4ByXU7g
	 PFMrVmZ3dOPBB63NVY/EDRdgxDClpckVkowkBexbM7jvljUEnXpMZTdf+mrWS1N/lvUzN
	 24b8v7kdrT961uiX19Gien967krlDyTEyuJazj01ivq6bhV3lkFPSXda1hZWoIBrBgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5poDaKqv9KFAQe+163HTIzRPcH/GwxBTFk+fPskYA7U=;
	b=M2yOU+1bwhZXIXtVKbA6Pabk6K/ZiNOsHYQ0dzpIPvgTEuEEdtAS0mqxTXiTBCAF2/nW
	 IfUfgY/grxLSPCFSoVqHjim6d4D89K1yXYSSTNYj/ygilNnKUSBi6m+G6uFLhrTT5HGf2
	 eLmwfaV3yWqgNoHgFPgi9A5l5mAMTr7edCMZCGaLuUwQer7uYjF6/8toI7a5Bz20Vmmgl
	 QVsKjQTTtDYTeUoEvguQqMYjmVznVZBrfR2dQ/UUJ7TJrUzVfIEtQ03F9Cnr/JPKweNS0
	 vXO0wpSs1y9vXp9BSZ1k7LOJjAjGwEAQPqX/NkDizsX4pjGN0eBearF0BffyVrrr3sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UPt0eZUk;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883B4606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 07:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 883B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UPt0eZUk
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so19939105e9.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 23:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798098860; x=1798703660; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5poDaKqv9KFAQe+163HTIzRPcH/GwxBTFk+fPskYA7U=;
        b=UPt0eZUkvR/zQkmhmNTQyN9jCk/aLMaPNMB/C4XggMX3CQUxYms3MaNCLdi5BU8B7K
         QgamEBSKsXFKldsyKiWy0MUH4tNoArLrwhRnxcDuDiLfRDU+IZtzeLMorNWSlZaGPXi0
         PuSG+dcD4W7EqUFgL5nNtAUafoWu3sps5crHia53cTqeeMreGgXjlT7rAp2G/6JAHse1
         jXXyiRtexgzwwXPo8UfHqsi6Vlm/Z2Kj44YO/a5JRrj0n+T9JGju2OaN8vU3Jsyd8296
         +YIUc7uAgcn2Ku0u7d59FRlYCL0D89G4cMt22wustU7WA5+iEpkNTOImGtQ3bt52/5FB
         o5nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098860; x=1798703660;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5poDaKqv9KFAQe+163HTIzRPcH/GwxBTFk+fPskYA7U=;
        b=aoZ/QdaNFbahKzmDA/czDc0sRQlbkNW037vEKwL9H2ScMjdAPs1vGSEk3Cu+fojt1J
         shlSnZ5v8ecdiXVYjVG3n3Ds5JeYGMFTld82paTvqWfP/lqMUUyRnDuXffwPezfXxUL2
         l3chqw0bTlIhXahv3tX8C/6DNvwoLQ8LFSPo3u/4CCFW5cEaohKxhxwDt1w0fjEIsmbM
         jG0I7GdDZlnJRV0YvK73Kueh/j1k1chlu0XgojTbftLoLqPvPlnC074LqEoLhZQLpqBV
         nTBI8cFpjc42psHkRqvoQnsabKAXyQMo1DZzGFpj39PQwZEawNfBz3YIIBAKsmjqDh95
         BsRg==
X-Forwarded-Encrypted: i=1; AL+hErEsx3H5D6yeWG55iNM2VUwenjEUf/gJJ16UwdZVHzFS1Gj+TVgH+swnCozw95iBuAi0aUaa2kqcsGRBLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5dZklj19Z5UZpQCHKvJaqyhrLjpqWoQZeuZExAhAJjhyNPetd
	raCLn9FEK6IygDUZQWz/VTp9w2Xv/SZk3WZaluJwjDE+UevQ0Yy9X0KVLxQjy6mrmnA=
X-Gm-Gg: AZFdTZePm1xeSkeOYZZnNWd9PyHnIt8m5GwzA3oegNYS/vVDkVsAx23ZOH5uVcXWERQ
	YXNigmq7kUqv5lr/98lzwz+3eA1EdV+94zqvgxX4vl3TGB6XIA1C5oIz+h/CGqy2AdjYL7YcWut
	j/Q2sh51+6eHhEJ5jzVahigCzrOEr/+Q00i3OHEw0Vec5juYz9kYxIf46swLc2XzAmjhwFo0rdC
	Xg41+FhKx5JnZx2A+Zw5/Z7Hn0ydWQtkABuJG12+75eGRrKczXjEdmxuVX2NFozsGZdPkmfpDoX
	/vBXsHhO0FrCxVPvA3UZC6PQCuzGYl0wAc9poDf2NeBSX1cnxoS7zAp0weDW5W5sOH/HMhSgzDi
	giNXqWrPwZfXzxHu2WMn6ZNh9N+YgCr+HkeGqcN4KmQqDh9/ZPoVEafFirRRlF2w6bUgBqF0ril
	RyPeh8IfApalgv2grtjWavNXk5U611uquZE1oOp9o59AMEmvUMPPRnDtdAGmBnd+a4yX+CX6Zez
	odhab+ky26CNchJJY2R/J7SbGeHXUGLCYxMMtzL9ZL8yS1HpQC03fBnTsooDvAa/DZEnElOdc9m
	2oJiXcWc8CBMgljpF/sCClpGP0VIbZUSldz6M2X12Fc=
X-Received: by 2002:a05:600c:a114:b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bdcce21d0dmr143609245e9.1.1798098859913;
        Wed, 23 Dec 2026 23:54:19 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm46707699c88.3.2026.12.23.23.54.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 23:54:18 -0800 (PST)
Message-ID: <d4fde028-c722-4493-86d9-224cb07bbecb@suse.com>
Date: Thu, 24 Dec 2026 18:24:14 +1030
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
Subject: Re: [PATCH 2/2] fs: btrfs: enforce the symlink recursion limit in
 btrfs_lookup_path()
To: Daisuke Mizobuchi <mizo@atmark-techno.com>,
 u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, trini@konsulko.com, linux-btrfs@vger.kernel.org
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261224064209.321099-3-mizo@atmark-techno.com>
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
In-Reply-To: <20261224064209.321099-3-mizo@atmark-techno.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/24 17:12, Daisuke Mizobuchi 写道:
> A symlink loop can exhaust the stack because btrfs_lookup_path() passes
> the same symlink limit to each recursive call. The limit therefore never
> reaches zero.
> 
> Decrement the limit on each recursive call so that the existing check
> prevents recursion beyond the depth specified by the caller.
> 
> Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
> Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>

The change itself is good, fixing a real bug.

Reviewed-by: Qu Wenruo <wqu@suse.com>


Although this exposes a behavior difference which I only noticed recently.

The @symlink_limit here is how many *level* of symlinks we can resolve 
in a lookup, meanwhile for ext4, it's how many *total* symlink resolves 
we can have during a path lookup.

I think we should follow ext4, as that's also kernel's MAXSYMLINKS 
behavior. Feel free if you want to submit a new series to address this 
problem.

Thanks,
Qu

> ---
>   fs/btrfs/inode.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index ff766e5c9a5..e08c51a534d 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -321,7 +321,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>   
>   			ret = btrfs_lookup_path(root, ino, target, &next_root,
>   						&next_ino, &next_type,
> -						symlink_limit);
> +						symlink_limit - 1);
>   			free(target);
>   			if (ret < 0)
>   				return ret;

