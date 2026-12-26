Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319245;
	b=3L3ID15kAEvXhpttF5qEfZb781XXsTHBxvk/BAeq2GUoOw+kRepbyZ8rAeSUbYCooJGF
	 zSQr779p31/tQT8UI77eTYkqtCeDIlB2J3+VZocQ7oOnUSSUGvn3ZPbpy5BjxIorpOTvS
	 2HHJm2DImPc5Bopo1zBu9RGyU18dc8MeaUv4uywlTXmxNlLEYtl/ii736PQZ3NyztWxuv
	 5wMbaPeA9Ewm8LV3ReCDJQOWAi2UHKda711PpUnM+KttjkVY/QuFwG4f/+aCoMvcw7Glp
	 8m5l8eshxAHIWsawDIGK+4/Mru6ZEvGaFnRZImcFBANm3IFOdgkvnu+7LAHS0ld6eig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=V1kuQxXjvITZtSsP/qTpvHAHenx2FiqL2ofluw1CLnw=;
	b=5Fe4FWGGHH6R8BpEauJGkkVggSFhZGz885ZkXyxgVNPNCr/y0M7N0y/h50ZOtGVYJo6K
	 THOPJxxkfWjnbx1m8I7r/TI1Si2gHX6ITTQBs9OJmZYden9n9oZ7j2ZhvCDvw/9yCP9gk
	 Pd6RoEqoEG5dHoEDB19qhirepy5y9wTwxriTU8ImwUiI6hw7SeO+74f24Eh2Pf55/QB1f
	 8c55RovqAJaZ8x/kj2CPMMeGMXnOfBQiIPraTaKaMSN9tfRM9IGTCAwlb/dI7PtC3Jcg2
	 bppbR7VELVAvYTbNB8LIVh06uNIKtVVpTfd6JicWGMQJHTBaO5U5SJS0c+QgavNLohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NqrFRBsc;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F2E606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 21:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NqrFRBsc
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c530a7692bcso489984166b.2
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 13:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798319244; x=1798924044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1kuQxXjvITZtSsP/qTpvHAHenx2FiqL2ofluw1CLnw=;
        b=NqrFRBscDQZz+K/Os+Jy6aD4MEUUbNS+DH+yR77cf2RBbv3JwlbJbeAGQbPQRiJjEj
         s1dwcpzrrviZLtLnm52kmizcpMuIf/zctmuDO9MMP+0ef6MCti79Je6j8bSoGSkwTw3Z
         p1xWnFqwzd3Lj/+3uYwgaxWntRBDliFp/WPpB3+4Mxj70yLrvqIOMHVrQM+ed6hC6HdO
         0ZB6h+MuCXhBeQc4hW8uWGbQld346DCHQ5ni9HJ9BQpN2ZLhqGssNdyqzIms1U5tpaTC
         OPDtxMg47bAPH1we5a27etq8EZWby45mIJo5rXytGGqlV8br3UsrvzztT5ZVeyG3yBbS
         0eNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319244; x=1798924044;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1kuQxXjvITZtSsP/qTpvHAHenx2FiqL2ofluw1CLnw=;
        b=oOnQTsjknQXo9B0HfPtvz36SGHB/+IpwJJGMMvNAmUN68k4vslVMTuD3ncVIrH5ycI
         7wSMv7uD3y7muFKPH9Ac6iYoOfrhcDDsdcDr5LolcMDA/BmorJVRH71OvzQgDzH5zAYl
         Ft2wYnLC9objv9wozSIK1NvBAlPA/2vwUjEMVdbUjBO+e2faivwvnuw+AHu9GYBXOG9i
         hB+Oi3DvO4FsaSc2nl6GNqSGUGYGbqth5SqRxi+5dZ6gbI6mg9M5GSkyXjnRB+DFvUIT
         9Z49DFoFAS51xAWnFg1DDX5UjdTRbNiS/DXr4q1WlY2Ed8oY4ia1SoMtpyKX/WeihsXT
         Gq+Q==
X-Forwarded-Encrypted: i=1; AL+hErEFxSjMsxyQ3fGezX0mu3jXY4pZoxD8T8TgD9rbXcuWcmnENXlgPHInZHpv+m+zff3qnwnAf3/YckWNpg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOVjh6f+UY20p5Fx7LasSirKIRt/rS8KbI9GmusnxZgMHrP/10
	gqZgIbBHcSxUyGdD3mtk0wn/ZMzvDW/4DVICTwwR/zRR29tTBfQfOBoT34upiHH2ROFTGLd5T4R
	7w3Yc6nw=
X-Gm-Gg: AZFdTZeqmz261JUBhblnk0jDh1K2ruIa6VQKhJU+uLuqM9QMkWTapNBpqhamXX6gX5l
	va9LPWx35DwD7sELCWfaAumfVDviybXDbPjBmeo8vw9ilcqmL1VYc4uoGGs7peBEV5My/TXrJ/e
	5gy7L3t+ZOGBv4EhZrCpyUSbt/Ru2vZ0jvxL5lI0q0TQ03Mo6490NY9XcGK54tI3D3DxL5CbSfb
	vKagCpEdxzCkFlJyhBf1NnUwDcUEnlLP7GZsAKFmJP79xUqgXsvCEPzv0rP7xZKMlDDdkRGi4Sj
	Je448STgWwZj+hZ+sqStSIdBB9VIKY/6lv99n7f0FMZ/FtM2grD84LO6bk4DzWlwGL2X1dCUDgd
	pkfiqZuJRNizRjd5PekE5t52KpUEXfo+r7kJwBGNyV5q2y8TrwaITfdToatk/j0Xcs8HwD8jypR
	48NTR6yF9q35sXvXO79y8rOKZ+HgTd2+HFXb4EghqSWLf1qGmzuCi7Vwb7CvtolmAN01RJDq7RJ
	IVvCq8OIirmtOTG0A8rysLJEPXDshUMHyHoqXe9MGvSiov7DZGfQgQnFc6m5HVPJZoREjQysRqI
	Byo7GWD1VUScR2op48+3XkgAufag9YaihJ4JNhwG2Vo=
X-Received: by 2002:a17:907:7b82:b0:c55:a0c8:f8fb with SMTP id a640c23a62f3a-c59ea5fdd48mr893443366b.7.1798319243584;
        Sat, 26 Dec 2026 13:07:23 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b2d0sm16193887b3a.15.2026.12.26.13.07.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 13:07:22 -0800 (PST)
Message-ID: <161c259e-999d-4b9f-b258-95e9e9f7cef7@suse.com>
Date: Sun, 27 Dec 2026 07:37:18 +1030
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
Subject: Re: [PATCH 1/2] btrfs: scrub: do not hide the scrub error after
 fixing super blocks
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
References: <20261226161732.40677-1-caberliner@gmail.com>
 <20261226161732.40677-2-caberliner@gmail.com>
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
In-Reply-To: <20261226161732.40677-2-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/27 02:47, Christoph Berliner 写道:
> If scrub finds a bad super block, it commits a transaction at the end to
> write all super blocks again. The return value of this commit overwrites
> the one of the scrub. So a scrub which was aborted, e.g. with -EIO, is
> reported as finished to user space.
> 
> Use a second variable for the commit, and return its error only if the
> scrub had none.
> 
> Fixes: f9eab5f0bba7 ("btrfs: scrub: try to fix super block errors")
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu
> ---
>   fs/btrfs/scrub.c | 16 ++++++++++------
>   1 file changed, 10 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index a7aa41cc6fd..54f2135b616 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -3282,18 +3282,22 @@ int btrfs_scrub_dev(struct btrfs_fs_info *fs_info, u64 devid, u64 start,
>   	 */
>   	if (need_commit) {
>   		struct btrfs_trans_handle *trans;
> +		int ret2;
>   
>   		trans = btrfs_start_transaction(fs_info->tree_root, 0);
>   		if (IS_ERR(trans)) {
> -			ret = PTR_ERR(trans);
> +			ret2 = PTR_ERR(trans);
>   			btrfs_err(fs_info,
> -	"scrub: failed to start transaction to fix super block errors: %d", ret);
> -			return ret;
> +	"scrub: failed to start transaction to fix super block errors: %d", ret2);
> +			return ret ? ret : ret2;
>   		}
> -		ret = btrfs_commit_transaction(trans);
> -		if (ret < 0)
> +		ret2 = btrfs_commit_transaction(trans);
> +		if (ret2 < 0)
>   			btrfs_err(fs_info,
> -	"scrub: failed to commit transaction to fix super block errors: %d", ret);
> +	"scrub: failed to commit transaction to fix super block errors: %d", ret2);
> +		/* Do not hide an error of the scrub itself. */
> +		if (!ret)
> +			ret = ret2;
>   	}
>   	return ret;
>   out:

