Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161416;
	b=YBwRnvrKgRlt1MCB7dR5LwkGwAdHdTO6O4i9U/1wulUq7Y3OZJ2ECbAhKVNsInMKpgun
	 /jhQk+Ba64BKlIY8968XmNlNTMSoHugw24LqfWirOg63Bz0kpOYFguVn2bAA1CO3NdxtB
	 n6MB87ljuV59T0TLjS5E6k32v+6VDsFDvFOr9M6Dlyz0eWnwfduZ3DUYGQtocp/zGnwFE
	 8eZdLd7qETe7ek8Dl51v+yrtyIKSZ6ZKJdzpjrjwKLT5o4FwBebvuvAhuP6ACe7F2wjfk
	 XPUofF81gBmJ3VwlNEvK9XAx9BUzY9sHxAei2l98lcAnjxj2Kz8j+v7GdcFwDCSO0ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=n5X7N2kjZrz6n2revw0EfC5tRMEBAlXQYn2GHco7Jj0=;
	b=ejsXZc+PDlSVZeUuYLK1emPnx+QLZeLpZ7A+7ak2GDQy/yq0Oi6aC6dhBjhPssUy7cSR
	 jR7Brq0CowSYZ1YjX7FwBDFCve7nfi0+nM5bp+IViLP9YYoKGhB7bZPwHNbEjCyEOTSd6
	 QSkuCEdd0UosvKvjgsQ17Bqi/BaUVIESTDxXsRH0jIpRt3nN1/B2r/2yAwg45lvC15RTi
	 0p1QkIK1miHVkfx+snek6n5R8TfHI5UrPQSjmc6zgFsF8wMgCAPkiGaP84KgLVn/oh4bS
	 xAzeztLYhI3pds7f3S0LsZmxaQ6GYr+gRVqqIeyCEv9u2napIEjywoL+OZfJWR8s5Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XEkBd2Ru;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747FC606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 01:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XEkBd2Ru
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so30872865e9.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 17:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798161414; x=1798766214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n5X7N2kjZrz6n2revw0EfC5tRMEBAlXQYn2GHco7Jj0=;
        b=XEkBd2RuNrVdZEMjgc/FmZg2+k4hSY7/uKkbGtp8uIkR/uGzJAP1kV0baPbR5mRNWo
         bf0KcRw8rwrbER0AOTKp7k4XZDPjNDCjzhQdJ3y6GdfmMaQtFc7hSC50G9yKIGb5cOC2
         q1xGJwMQJ2dNCrO3VxJTrjG5EMAvlXWjYUFx+QKG6/kSM3CqpLj1KBWKDBi0iu4gAUWF
         fWls8PpJSG0CJNTD9ncFiEqiMKOjVtkVQHUqrYRT2Y/4v5Y3TRK6j0xvVVxZFBKVnEO1
         jts+RLkJNBhAzpepk8oPWp0RnwYBrlFUF1vHMwVrR2+mV6HtKQkR5fJWe/DJZRofw8/5
         GYsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161414; x=1798766214;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n5X7N2kjZrz6n2revw0EfC5tRMEBAlXQYn2GHco7Jj0=;
        b=xIwoI+PPFZdESNWbwn8n0J7ZFsPrwHz4oKs4bnkzwX2/E/2ZTC+Hqzb0dfI5fADZpO
         it/z3c+V1ZDnOhkKGodojciNzGI3T0VYRyoMgn1Gv2pWVCxcxuKdSvWwty0sJmRTZ8DS
         lDGngmKbrGqvZh/4FPA1a6pJS9YJGvTloUJ1MzhRnhg0ha+TOWlr5r6JFVr5mNviy/DE
         yScxPlIjHUDwlCLQTILAENjSymGsGtDmMWS/jjkbaiiWqR/7xvJ3ypbAE3s2WhqeGoq5
         ENKjrXcnO/UA/9+lkzyIpoKyWhfbNjKKintvpj82CMgW9jAIInEaLuytHbL0rmqgaTzr
         BGGw==
X-Forwarded-Encrypted: i=1; AL+hErEhjJuSad3eRxCJvHeqq+aD06YtHlU3/hhEUh8KOwlJFozhQTDOnJGlnEHYhLlHGwuGC09qMAQKpFUbjw==@vger.kernel.org
X-Gm-Message-State: AB4q+uENyaT8oHIpLqz2MfG2TTmBelSFTD4om+UBYWXj2QCKtzYMJOhR
	xnwTM3l/XaJpaB+vfAbq4FAd2ah0UYkZt8iIOI/hwa2FB6uAIyiJwjTQl4W4dgjN8a4=
X-Gm-Gg: AZFdTZdZ9cYVYvr+20A8Tc4LcH0UoHLgr2vadIwY/dq1N4LKMIbbMaEimV2hcuDNclI
	ttYHxzdYV9UJjcW4VxWt7Tb7Z5d+uu5kOWq3O6iIacp3a+rSAH6LhphMPa4BEhjNT83cxErbgBP
	ufeBUFoD8TlzuB2hBySHzxayBqMIIQsWV7VcxLR/4QFVNA7QvZ6eA2RhqsEcZATvQ5HhVfVCubm
	7PsHvkxcu5HIXap9LgimmI2nlggbJX/a6C2ptHv0q2iIeWGosdUzAfJux76g6Vsg/QfmPaXwxV8
	H1V+vQG/VC3pErwJdUON0Isfif9brOHfb6XEodSmPj8u8xb+YDYFDR7ZuO5NN02q5ZuBO1yGZ01
	WYsrblzm0a8BfgN3OW/jnehjz9Ywn3WBTQskFSyTmHxTCUbnHMIxeg4PbKKriRGLWQf2zufU0EM
	FLfvK0yBF6M2sCB17BtcL/q6DXpOz/4KcXKEkT74jSnj7tQoqQABc/hCtqMDPDpqcd43nwzu63c
	pSguco8jvlGbB+ijHyBTsXv3leTRVH4j3BnGlX6TU9H9wzzBsmREzbrzMdVjhorbGWkgJXgzhtZ
	NmKzpC3viWN41aUIsTzAqcIAY38ZKkdpqk6gPLcvADfCl+mSQttQtVQrh1NUZYil
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bdcf895608mr166319175e9.7.1798161413742;
        Thu, 24 Dec 2026 17:16:53 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm69666015ad.44.2026.12.24.17.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 17:16:52 -0800 (PST)
Message-ID: <9383fd74-5adc-4c6e-98f2-63a3c26a9856@suse.com>
Date: Fri, 25 Dec 2026 11:46:47 +1030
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
Subject: Re: [PATCH v2 3/3] fs: btrfs: limit the total number of symlinks per
 path lookup
To: Daisuke Mizobuchi <mizo@atmark-techno.com>,
 u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, trini@konsulko.com, linux-btrfs@vger.kernel.org
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261225010157.404767-1-mizo@atmark-techno.com>
 <20261225010157.404767-4-mizo@atmark-techno.com>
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
In-Reply-To: <20261225010157.404767-4-mizo@atmark-techno.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/25 11:31, Daisuke Mizobuchi 写道:
> U-Boot can resolve a path that Linux rejects with ELOOP when several
> path components are symlinks. btrfs_lookup_path() passes the remaining
> limit by value, so each component can use the full allowance again
> once the previous recursive lookup returns.
> 
> Share a single counter across all components and recursive calls in
> each lookup. Decrement it for every symlink followed. This matches
> how Linux applies MAXSYMLINKS and bounds the work spent following
> symlinks even when the recursion stays shallow.
> 
> Suggested-by: Qu Wenruo <wqu@suse.com>
> Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
> ---
> Changes in v2:
> - New patch to count symlinks across all path components.
> 
>   fs/btrfs/inode.c | 35 ++++++++++++++++++++++-------------
>   1 file changed, 22 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index e08c51a534d..345f442dec4 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -236,14 +236,9 @@ out:
>   	return ret;
>   }
>   
> -/*
> - * Resolve a full path @filename. The start point is @ino of @root.
> - *
> - * The result will be filled into @root_ret, @ino_ret and @type_ret.
> - */
> -int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
> -			struct btrfs_root **root_ret, u64 *ino_ret,
> -			u8 *type_ret, int symlink_limit)
> +static int __btrfs_lookup_path(struct btrfs_root *root, u64 ino,
> +			       const char *filename, struct btrfs_root **root_ret,
> +			       u64 *ino_ret, u8 *type_ret, int *symlink_limit)
>   {
>   	struct btrfs_fs_info *fs_info = root->fs_info;
>   	struct btrfs_root *next_root;
> @@ -300,12 +295,12 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>   				return PTR_ERR(next_root);
>   			root = next_root;
>   			ino = btrfs_root_dirid(&root->root_item);
> -		} else if (type == BTRFS_FT_SYMLINK && symlink_limit >= 0) {
> +		} else if (type == BTRFS_FT_SYMLINK && *symlink_limit >= 0) {
>   			/* Child inode is a symlink */
>   
>   			char *target;
>   
> -			if (symlink_limit == 0) {
> +			if (*symlink_limit == 0) {
>   				error("%s: Too much symlinks!", __func__);
>   				return -EMLINK;
>   			}
> @@ -319,9 +314,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>   			}
>   			target[ret] = '\0';
>   
> -			ret = btrfs_lookup_path(root, ino, target, &next_root,
> -						&next_ino, &next_type,
> -						symlink_limit - 1);
> +			(*symlink_limit)--;
> +			ret = __btrfs_lookup_path(root, ino, target, &next_root,
> +						  &next_ino, &next_type,
> +						  symlink_limit);
>   			free(target);
>   			if (ret < 0)
>   				return ret;
> @@ -349,6 +345,19 @@ next:
>   	return ret;
>   }
>   
> +/*
> + * Resolve a full path @filename. The start point is @ino of @root.
> + *
> + * The result will be filled into @root_ret, @ino_ret and @type_ret.
> + */
> +int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
> +		      struct btrfs_root **root_ret, u64 *ino_ret,
> +		      u8 *type_ret, int symlink_limit)

I think you don't need such wrapper, as there are only 5 callers, and 
only 4 of them are real initiators.

You can modify those callers to use a local @symlink_limit, and pass the 
address into the newer btrfs_lookup_path().

Otherwise looks good to me.

Thanks,
Qu

> +{
> +	return __btrfs_lookup_path(root, ino, filename, root_ret, ino_ret,
> +				   type_ret, &symlink_limit);
> +}
> +
>   /*
>    * Read out inline extent.
>    *

