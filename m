Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334257;
	b=fFPhS4smSbwKj/SY2+7Rnr/Spqa3JOY2rQedeCIKMVr+p5C8i+R0rUP8lwKSuvUWjD+Y
	 SWBLiHruYicB+4QDAsqBi/x0B96/6oFbXBLuagppxEuWh9a82lddnNYJ5eGfCMRAySvwi
	 1kULEyZmtRa9hNfZlhN61kJpg7xmuLoiTkPs3308OT9r8OAvtJNIS+8FJ0u7SAnp+s5Wv
	 FAmkXrgHPIx23E4zG65nBziIxy+FtFWWHbQ2ovT/uuwGc1NGgdraAEqQ8KlTj19A0lybL
	 J/3F8ieSSduaNn21f+vFASBnF09t3ogk34dRJghiRDCRJz1gsR4IdGwTlvV1r7NVyKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XdRbrUA5aEBy0r9WBBXhgv01ya+MDqWCQwaz/IapQDY=;
	b=JrrKFkUqC94zGmfiWKT5qEBsL6MIgjn55bhUMJtotAnuiXUPgPv3QfbbKG4O9oSVKYR1
	 0S3GwUrlLXlBdeKrGK7eKD4M3rFf8pq2N88l7fZPPDLJolx34hiZPvxPvhso1iIIsxvLh
	 N7egGIU5gfk/yhxqr/KIn0hfKBk02VkNakvY07SCzxMitRa7GY/p//TZE9tImZ51pMBjE
	 YUNE2BYWAp4icZo9jltgkAXp3sOwBvXTuWbJGrZnP5tv/qJl4IFpmbwpzj2YR/QNVr8EG
	 4XmioCbrqsETqTTD8lRNptRREkEwdxMppDW2JAQsM87tsCYh+HUktzfCcSE/pdC5tqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cRL7gvxu;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E508606A32C
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 21:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E508606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cRL7gvxu
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5255770bf8so98689966b.0
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 13:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796334255; x=1796939055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XdRbrUA5aEBy0r9WBBXhgv01ya+MDqWCQwaz/IapQDY=;
        b=cRL7gvxuS/A19zea3hy0crnHsFcf30ZEzm7hLzohfFWiMqmJKsV63hLSbnLnFpNkoT
         VS/d1jIx3W4qfgrxuazAMAcsOL5ZIZxQZt/Q6S7yUQK1ujJ6UbvPBfigFfh44SFFsqPi
         45YTHS864ESSVNFRoZpzVxWWwLN/sV/wkIxlqIm3XepUKPaGG0614t21gt0GdEGoejeo
         i6f2zjdxRhZ9Ixn4gJ2lIOA+l/ajxEK9VuOqYdDBrSRqP9BR1Yb7tycWuWT3+kdU6e6H
         bTR0+bv/H5hP7wR/4AA+0a8RsOJOY6SxUcKBMbH1RSCljdw/KiymcrM5mDoj9/iVdQKy
         KyMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334255; x=1796939055;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XdRbrUA5aEBy0r9WBBXhgv01ya+MDqWCQwaz/IapQDY=;
        b=jaCkBURNX52th90d2KeKgWOqCztyUqTm1YO/K84l4wIVaomlSJtfgR9e5cRLirms5G
         9O5LfmzGqGqZM0AHIXsL2P+uET+n/pBlEC4I+c6WUiFrTsyV2IDCG8uAYA9Y/ix1Qbpb
         bcP3C/LLzVohXVRlqT7B7J75DV/WiGoaNKsUNPFerK8jJypgE3XYOvdnrOZZ2dke6z+E
         DqS3Oq3wsXYnoL/mamZvrPwfkvWCjPSBPVbut85yiRBCl5SnY913Wjf2KukRByY4Afam
         yVUyn/ycsaZTi27cHxEMo+s/J+zYuME/W26zAMJ0L0UA3wQSoslbHk8s9ejARM4K23Vg
         Fj+g==
X-Forwarded-Encrypted: i=1; AL+hErGtKN7N3JeVqI+2JnJNQ39dzb7TSyks0wv7jywqQFhf5qN7YEEhko/WgJYRk3wtqwsfAoR5K+hcnTd9Lw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/FMaMDLYUQzFAT/Ew0lOWkdT3lVSvc8rzkk+olDe6Ku6rydZQx
	qMjpKTKuTv2aJLRUeoHi/cYhxQnT2eAaoqFokQu4KiPTes1MHk1nU/3ADqxDstEVZUt6uHA2Dgq
	ISlQ5LrY=
X-Gm-Gg: AZFdTZcVHJ5xGxW9lQ3rcHc6sWlry4W2moSSOzNNzAz+TjpbPfEXnNZ4riVwObP2GtR
	qc+lJPH5VFm1vz8uQpGjuTSRTftfPtZaT0pShWCUsisCz0Qz88Y33EAc1ztoZAS04PgPzw1JmTE
	S0blkwlmxBOBXckILsJH7P5PZ6/l3lCKkzw5FyWyY/lfitQFynoaSfPu6+Vhm5N23aGJlOtd2gm
	DSv881+ZgSHH7WnkGEqcVZIkJSwaTDxx0mMBBvdizABCGXtsvLQlXx3/WxPdZlHHjcvixQ/EQVX
	VY/7gI/GhGuoqL4mo2rPu6RWuLJH9qDffAzrcnZ9ltrCvkTqObjK7TrZEV77IeKswkhEwhf+eOz
	/WH9FwEL9S7euZLCEZf6oum5LdfxQ07BmvvtfSEF0a3I8oiKIhhE6ueOZNAG34uTG0Hu7m3deGX
	DUyPIBotcJILicMKLKHEZSC5M2lFJORQlbFj+i5b1/oFrhatrof6sA4LL4EPglXBPNLiRjpMMi3
	LZCMghRKZ43bq5hCj+eMRd5uB/avdwMIIYkUechOaomdx/klkqr9zyNPCSRPWncygKC1r1bGI0j
	XRkFArVjxRIgLKGrtfxB
X-Received: by 2002:a17:906:f5a0:b0:c46:7de7:e41d with SMTP id a640c23a62f3a-c5249088254mr284505166b.18.1796334255102;
        Thu, 03 Dec 2026 13:44:15 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm693607a91.0.2026.12.03.13.44.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 13:44:14 -0800 (PST)
Message-ID: <fdaa1314-55c5-483f-be4e-8dd2d7ec5d17@suse.com>
Date: Fri, 4 Dec 2026 08:14:09 +1030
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
Subject: Re: [PATCH] btrfs: release path after default subvolume lookup
To: Kyuwon Cho <kyuwon.cho@skku.edu>, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <jbacik@fusionio.com>,
 linux-btrfs@vger.kernel.org
References: <179621325129.2602895.11924465461211600620@skku.edu>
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
In-Reply-To: <179621325129.2602895.11924465461211600620@skku.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/4 03:24, Kyuwon Cho 写道:
> may_destroy_subvol() uses one path for both the default-subvolume lookup
> and the following root-reference lookup. btrfs_lookup_dir_item() leaves
> the path populated when the directory item does not exist, but the path
> is currently released only when the item is found.

That's the root problem.

No call site really needs to check the path when no matching di is found.

So it's safer to release the path for no-matching case in 
btrfs_lookup_dir_item().

> 
> As a result, deleting a subvolume from a filesystem without a default
> subvolume item makes the root-reference lookup lock an extent buffer that
> is already held in the same path, triggering the recursive-lock warning.
> 
> Release the path after the lookup regardless of whether the item exists.
> 
> Fixes: 175a2b871f46 ("Btrfs: don't allow a subvol to be deleted if it is the default subovl")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> A crafted filesystem without a default-subvolume directory item leaves
> the first lookup path populated. Deleting a subvolume then reuses that
> path for the root-reference lookup and attempts to lock the same tree
> block twice. Mounting and modifying the image requires root in the
> initial namespace.
> 
> The decoded trace is:
> 
>    WARNING: fs/btrfs/ctree.c:2019 at btrfs_search_slot
>    btrfs_search_slot (fs/btrfs/ctree.c:2019)
>    may_destroy_subvol (fs/btrfs/inode.c:4655)
>    btrfs_delete_subvolume (fs/btrfs/inode.c:4744)
>    btrfs_ioctl_snap_destroy (fs/btrfs/ioctl.c:2452)
>    btrfs_ioctl (fs/btrfs/ioctl.c:5582)
> 
> The reproducer and patch were tested on v7.4-rc5. The patch was also
> rebased onto Btrfs commit 14bf1d1d3641 and built there.
> 
>   fs/btrfs/inode.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 40dd87276cc9..cf9cc2a70160 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -4644,8 +4644,8 @@ static noinline int may_destroy_subvol(struct btrfs_root *root)
>   				  key.objectid);
>   			return ret;
>   		}
> -		btrfs_release_path(path);
>   	}
> +	btrfs_release_path(path);
>   
>   	key.objectid = btrfs_root_id(root);
>   	key.type = BTRFS_ROOT_REF_KEY;

