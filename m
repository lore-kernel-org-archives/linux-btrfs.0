Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058992;
	b=TIDpf3OPvmKGgKr+nCbZhtaiUbs7AdMXuVQDpJdNq+T0ttQ2OAu0V+NUjkzt75RLrU98
	 vZanVrd1QfcmPDZjiKArEfEk8aC7kei/cz7uJeWp+7jHn2VM3cAA+LxpOZAJFS2cVx0zJ
	 f5TDwOiRqcLHc/+pjdbxJ1MX43BzPjX0r0uxNH1E9YgoYl9jg3N8A0NUbsmF2Dlk5gGnc
	 QtgItqcPGGJ1ZQqwiOaPGDNasWlw6X6wr1Ze5Qx8Dcv5Ux3+DG/lTvBT2mxYec0HjWKWo
	 bQBSU8Qyp4C1kvTRyPSHWzrlMUlQdlns1/7z82L5T1GDjxDHh9jgURa3ya8ppafslNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SfAO0SAYGNMM3RLcC86EIAx7BGuj9dvA4lxF7D8nO6g=;
	b=2ZCokdErfZxZrlB7Tgn1Q8wDWdtMjTENhhBFV/s0l4RwLEP/p9MiR3acxeyYPtm6AJ22
	 yiG/PQYGqtmIBJlr4q5NBeoW+x7U/oP0gRGv3O/QQu3Yj8+0z2HTh0SND1jkkzViPX+m7
	 zSxIAxwJWqI9nN2DWHQ4lHw0VQde9R1Lh42lcUFEftoHzYghHhPmyWtBJElY58paVEYeF
	 XGSwdYE2IimcuwlT5NQMZBe4/5f3zqqT3wzqMJ814xXw0UD5RPpupxEzxndCCQHY2nvDr
	 0GFRswXFCrKkW02sWs16YdDUoXDOUtTMo/w5FlugtRO3q/6JE9BqfF+c1fLS56tw7/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eZ9AXJZz;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066C1606A33A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 20:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066C1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eZ9AXJZz
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so13602355e9.3
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798058990; x=1798663790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfAO0SAYGNMM3RLcC86EIAx7BGuj9dvA4lxF7D8nO6g=;
        b=eZ9AXJZzo50c3ITfZPoAwyp0hijOwT9ljR92vWkF98+M5WN9oLDu7DDY32omjgaclh
         LVm62LWNA070/24OmRb1fNqx9CqnnaTXLfPLiG7XDc28+NmEts4Kt8ekDXjftR03Cf/1
         Wr19MQJer04Kd4ZX7ItXFfOePkVJ1ltADDDAGa+HwN4X7UhHZB5GXhrA2bxO0Er+olhH
         7HJ0s1+TGWKc4+N6SCvwoc2eS66zPtUuNjdy5/FjpWghxGJU1T+1AFAWxasy9UvfNDvn
         MHZ1bFxw/DDbynbzML9bFhDE4VbpY41jZfbhp2vBLDfESA1mpXdiNI5dEbukB3+RSoNs
         Cj5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058990; x=1798663790;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SfAO0SAYGNMM3RLcC86EIAx7BGuj9dvA4lxF7D8nO6g=;
        b=BC2vHbvQPZQhXHu2jvJI7BbJe/SeVot+PiAsXOKusI8YlrzUxL7d4BKFHUwBExGXvM
         kW0H94zk/H5VEPu8Tqm0EAGu2Sm5XatF3QXC9PYCIlmC9wvfn9NEKhsmi/vIhqObZ3eK
         ++rd5/3/1bbECeU9k5wU/VzoHJmvuBVsVIAqZqt1c/w0m9fkIbRDMKzH/VHJCPQrkhn+
         BwJfKMYRWhkkp0K4sXWm0J+Jx6XD4hHBkHDJReVRx42gL4pHdiJCo/Lege3ByIVSnKNZ
         6MkWJvCjHlh9zxZKeY69nInDu+5QLssrGPX1GySbgjGT3UVaHo78l2mRuFYC0bJBxkFN
         rbJw==
X-Forwarded-Encrypted: i=1; AL+hErGWTA/7axdGBpDeB7kJH0o45+M2o22qmti9FuzF25hvA8hkQpPi22bkk2JMC4Fdx7uCkwvT//PBQYEhVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG1u9sQWc3Pk7lidpVxSBp65UO/owxDv+IlnOi3g82wtpYzA+7r
	xqQIGlzQm7NrBPy2NVUYrKS1cDlVPZ+0CRAfqGHpF4t5phfgpzW0U1JrkrWxH4fq5yY=
X-Gm-Gg: AZFdTZepi7F0M6TC+ocbxsIvcjrYQBqaT+WbfgjTP5DAxVVVTKQ3d8Vo55Zz0CmiePi
	lmuj4WRR3bxaChsGBCk64cZbLeqM1HhW6ffpNsZplzmJg1AkFfuToeQRLfbU1rvOODScgNV0Rmc
	eYL2uILO4ocDAbIcAbtD2Rv+DRGum0op1o50Fn4HNNUz687TgkKJ9P6Wr4hpLwqtrFgMH82by0v
	qk6nwr+mWDK+KjQRHQD5RkDn7pIBHk43XAlq1W8xeesYZWFckkd4eJpQJQVbbYHN3gl9AiAip6D
	cFBThH2PWSycatQVcYrGxqf9ZbMGcCgbDnfjBBzajj0MRYi10W/HjRSpwEJNDbNa2FiHU2hoWJU
	NpUCu6AwplorFxxkSe4T24Fj8Nuq0WaQGpQV+V+PyELsUOXUu+yl2Y8Z5Gic+oHGOZrHftM3WqU
	8ms33SQxSkblFNeXV7BMxrfq8qxofWm/KGIjkwETftBT732OVRJzVVvlnmOQhXQfsOFhHz2MbiO
	7BeZKYA4D5oj11VmL30yuPc7+oGrhZeuRwUYPDPgBBKl7kDSkKS182TNTA7r20ysx38mJvq2oGJ
	Pf9aN71RV5YRV0oBEEAJgKFVbPaP4+LizWtZVPpKCjw=
X-Received: by 2002:a05:600c:1990:b0:4bd:cad9:6b39 with SMTP id 5b1f17b1804b1-4bdcf8d76a3mr127462365e9.25.1798058990340;
        Wed, 23 Dec 2026 12:49:50 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm24107568a91.1.2026.12.23.12.49.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 12:49:49 -0800 (PST)
Message-ID: <24e8761c-83e6-4f28-bf06-795b6685508f@suse.com>
Date: Thu, 24 Dec 2026 07:19:44 +1030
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
Subject: Re: [PATCH v2 3/3] btrfs: raid56: rebuild reads from a missing device
 in one go
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
References: <20261223201201.1496716-1-caberliner@gmail.com>
 <20261223201201.1496716-4-caberliner@gmail.com>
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
In-Reply-To: <20261223201201.1496716-4-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/24 06:42, Christoph Berliner 写道:
> A raid5/6 data read is always mapped to the device with the data first,
> even if that device is missing. The read fails without any I/O, but then
> btrfs_check_read_bio() calls repair_one_sector() for each block, and each
> of these single block reads is a rebuild of its own. Rebuilds are never
> merged, see rbio_can_merge().
> 
> For one 64K data stripe with 4K blocks on a 3 device raid5 this means:
> 
>    before: 16 * 2 reads of 4K
>    after:       2 reads of 64K

Both results 128K reads. So does this really saves anything?

IIRC, with the 2nd patch, we can just skip this one.

Just as Sashiko pointed out, overriding the mirror num can screw up the 
read-repair retry, by trying the failed mirror again.

> 
> Fix it by mapping such a read to a rebuild right away, like
> find_live_mirror() avoids a missing device for the mirrored profiles.
> 
> If the rebuild fails, the repair code still tries all other mirrors block
> by block as before. Metadata is not changed, as a tree block is always
> rebuilt as a whole. Remapped block groups are not changed either, as the
> bio still has the old logical address there.
> 
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
>   fs/btrfs/raid56.c  |  8 ++++----
>   fs/btrfs/volumes.c | 47 +++++++++++++++++++++++++++++++++++++++++++++-
>   2 files changed, 50 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
> index bc7315ce13e..f4ff850725d 100644
> --- a/fs/btrfs/raid56.c
> +++ b/fs/btrfs/raid56.c
> @@ -2196,10 +2196,10 @@ static void set_rbio_raid6_extra_error(struct btrfs_raid_bio *rbio, int mirror_n
>   }
>   
>   /*
> - * the main entry point for reads from the higher layers.  This
> - * is really only called when the normal read path had a failure,
> - * so we assume the bio they send down corresponds to a failed part
> - * of the drive.
> + * The main entry point for reads from the higher layers that need a rebuild.
> + * This is called when the normal read path had a failure or when the device of
> + * the data stripe is missing, so we assume the bio they send down corresponds
> + * to a failed part of the drive.
>    */
>   void raid56_parity_recover(struct bio *bio, struct btrfs_io_context *bioc,
>   			   int mirror_num)
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index b93fba0000c..0a91cb51ec4 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -7249,6 +7249,40 @@ static void map_blocks_raid56_write(struct btrfs_chunk_map *map,
>   	io_geom->stripe_offset = 0;
>   }
>   
> +/*
> + * Check if a RAID56 read should be rebuilt right away, because the device with
> + * the data stripe is missing.
> + */
> +static bool raid56_need_rebuild(const struct btrfs_chunk_map *map,
> +				const struct btrfs_io_geometry *io_geom)
> +{
> +	const int data_stripes = nr_data_stripes(map);
> +	const struct btrfs_device *dev;
> +	u32 stripe_index;
> +
> +	if (io_geom->op != BTRFS_MAP_READ)
> +		return false;
> +
> +	/* The caller wants a specific mirror. */
> +	if (io_geom->mirror_num)
> +		return false;
> +
> +	/*
> +	 * A tree block is always rebuilt as a whole, nothing to gain. Also skip
> +	 * mixed block groups, as they can contain tree blocks.
> +	 */
> +	if ((map->type & BTRFS_BLOCK_GROUP_TYPE_MASK) != BTRFS_BLOCK_GROUP_DATA)
> +		return false;
> +
> +	/* The same rotation as in map_blocks_raid56_read(). */
> +	stripe_index = io_geom->stripe_nr / data_stripes +
> +		       io_geom->stripe_nr % data_stripes;
> +	dev = map->stripes[stripe_index % map->num_stripes].dev;
> +
> +	/* A device removed at runtime is marked missing, but keeps its bdev. */
> +	return !dev->bdev || test_bit(BTRFS_DEV_STATE_MISSING, &dev->dev_state);
> +}
> +
>   static void map_blocks_raid56_read(struct btrfs_chunk_map *map,
>   				   struct btrfs_io_geometry *io_geom)
>   {
> @@ -7324,6 +7358,8 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
>   	struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
>   	bool dev_replace_is_ongoing = false;
>   	bool commit_root_locked = false;
> +	bool rebuild_missing = false;
> +	bool remapped = false;
>   	u16 num_alloc_stripes;
>   	u64 max_len;
>   
> @@ -7353,6 +7389,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
>   				return PTR_ERR(map);
>   
>   			logical = new_logical;
> +			remapped = true;
>   		}
>   	}
>   
> @@ -7408,6 +7445,10 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
>   		break;
>   	case BTRFS_BLOCK_GROUP_RAID5:
>   	case BTRFS_BLOCK_GROUP_RAID6:
> +		/* The bio of a remapped read still has the old logical. */
> +		rebuild_missing = !remapped && raid56_need_rebuild(map, &io_geom);
> +		if (rebuild_missing)
> +			io_geom.mirror_num = 2;
>   		if (op != BTRFS_MAP_READ || io_geom.mirror_num > 1)
>   			map_blocks_raid56_write(map, &io_geom, logical, length);
>   		else
> @@ -7528,7 +7569,11 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
>   	*bioc_ret = bioc;
>   	bioc->num_stripes = io_geom.num_stripes;
>   	bioc->max_errors = io_geom.max_errors;
> -	bioc->mirror_num = io_geom.mirror_num;
> +	/*
> +	 * Report the rebuild for a missing device as mirror 1. If it fails, the
> +	 * repair code still tries all other mirrors for each block.
> +	 */
> +	bioc->mirror_num = rebuild_missing ? 1 : io_geom.mirror_num;
>   
>   out:
>   	if (dev_replace_is_ongoing && dev_replace->replace_task != current) {

