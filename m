Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936971;
	b=2wWPMZ1DuIXSvCu1oNSiGw2w9az0nSOoO68nqXyoMDKkB+N7vjZzqQvIBPkVeC2wY94t
	 XNVg778aMXdBlcVjN6FuORkfOEMFjhlKI8nlyrDw7d23cock4NP1KRTjnTtKXADw1jRzT
	 ZgCI8dYeQd/H+Q3Iv2qZBlPtUyEkO0ZjizTQYvFvSklvuHgAzHtfCbnwCR++E3cSrRG/I
	 xTJ3pvHaiC5v9MNLRBlttTQUcvqziG5QIEYWiwn9tuh6W7XtTdpQtDfb9vkNPeWKf+zFZ
	 hU7OpqNf47L8idGNvCRXNssdRkH/gJ8RqFcsmYM32FX+rlqowR4ZymJG/P/RQT6cBag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1Oh4VLgrm6fdo8WzixUBv0UrtTwwe3afyclkETpAVAM=;
	b=L4hXrqS7vx2gL1ySHl6YXzVLJFkpz5+NmWRWWcEesY3UwxvwPzS8IBd82I9L3utfoZUj
	 CFyQvljpHUH0Ml8cMKbO2mJLcew/+bMNnMQkkvipgh0pqj7zxDraJY/CPFpAk/JsHxMYf
	 EsiVltzwXTPPBI2ROPphZs5wd9nGZHbNpW7wntRECANZAb23L6a9Z2VuYwZSmLjvOrk99
	 3+8j4o+mKv1LDDJVfHtIDvVcAHIP9uxKttDo4CuUFW+mbvzzYhWqtbNcWeJN8w5eGtNtt
	 0xquG9op9iLW+IXvqPvAo8bVmeV3A21JY2rv8+xFaz/8Su9OAxc+8FjS3WGMEmOg2vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YCS8W1T2;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94B5606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 21:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B94B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YCS8W1T2
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c52640e8b95so56580266b.1
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 13:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796936969; x=1797541769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Oh4VLgrm6fdo8WzixUBv0UrtTwwe3afyclkETpAVAM=;
        b=YCS8W1T2g07WFJ9nExddAi/W9trgmAYVNZhis+inISLqDSDsNn3f41UaE+zA9kJRAn
         n0OLwkrmzRJNJP8L7gDmTg9Eenln7dZusKuCcOfMWOwLjnikSNbUkHA48+1Vhd4cXH3j
         uYHrSN8mkdM0eeZudsW7P7bKvZWOBM9qBQ0dNdzUd/Bd2QhI5GSt7o1PU4vi2GGrNlVM
         0EtWe4vSSh1ZzcnUt515A23GVqHsXFVlTwTalQV4IVPTtgc8E+YYlKGMtQXPxY5zd8oR
         YfwCar0DQztKgDZ2QcpTJ1w9dsjIhwfrWd+C14UJT2keo5mjMgkWOq+k/6JkhJ9TQY+4
         Ud+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936969; x=1797541769;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Oh4VLgrm6fdo8WzixUBv0UrtTwwe3afyclkETpAVAM=;
        b=biLLRA46a75a35xVmASdl+x8DKLiGIbsFWuZY6gGW3AawtSwKdBO98SgGQnGhDuK1j
         pPQWkHVGx2vXvRSsxaDtFs5VArVoEenLMBfxeragYmZa0lxP9FeVUErRZEF3d1scrQgg
         FhcdUF1SvyrqOXVnpdcpd3rLbiFnZhoEc0IKm51Xmr81eZtru5nUpzv3QX49hqksv3D4
         3bXPQeb1J4ut/gPtg6I5Zc2StMOAt5Wq58AtDq3S5INTdKIECErkv/z5RgYhRbNTmAs7
         LyU5BDrpzyKY+I4Dudd+giNEUyHURPR7WnbJXBgzuIn1OpPb9Z4kHUU4wGh41poUlFQu
         yMng==
X-Forwarded-Encrypted: i=1; AL+hErGdv6ZEtN4+JDpd+wING3p0ZFrX9UNoVl9yejIZUF/w7j1STD7/VqIj9XwL4JJgYkU/iFtoCJ9Zgo7lnQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZBlZgnzkXYm5SVNbNwVjOzLDbxKdfU5pSth1dP2jG5d0JFzZo
	bx51Xn32UQj6gpyNkb3uS7knSsGQtvSS4kGQBAiibops/YJu4YPF+9GA9wUkymCWXpnblvkADP3
	qB+x1uc4=
X-Gm-Gg: AZFdTZdRIgts5+fpWlKWonzZ7bmW+TaiNbQyzbb1BlA1JJzwfEiFlss6g0XvbJWtMmE
	KutL6TIPPHg6Nt7buxWwdS+A5M3odHn+2MeBnQZ1AERtMwtVNOgwywu8LvFi2xUXaLmwXo7G9vQ
	0wpLcW8NkbI5cEH1bbiw+wjsSNsAnqwvzMvpQMH2R9ZzYEmAGgNfWJfB8r6614uFZKy54XHZ7n6
	lmJcQoEnN0VPsHm8/gT/Ja5cgZ2H06L3JTbQq1m4m9dSgyKpLx6S41tR+/UW8Db4Lj4ypIOkjCN
	ZnR12cDfG4Z8oZEEH56geom78qVo42T6lS2MMQRTJdxZA8Bus/9LZwzWTqJZYUxrVB+bKlZW3r1
	cUQleyRvYl1lIdfUn5aEBazbfsc5Z8taIXsBlImAsXH3DDu6YFUter5ys6GQcORGXYldpH/G31e
	miPIeCMejUpEuW2a99g3zqEVsmQ8sGFSIzjkdcwbb0OG99B+Bf5+ucz+xAFQA/aDU2fGMa/XWaQ
	5k/mTLvLfoOhT+zknf2G+0Iady1gij8t1AP24jdusHOcxghehXxm9jG5GAJgaM3VdqU9n04iIkN
	PMwkSZEkFdfk4oRaVXdu2Uzvu0WgTOxLH3YK3AXDJQ8=
X-Received: by 2002:a17:906:99d4:b0:c55:5ddb:d245 with SMTP id a640c23a62f3a-c55d11f80c8mr28441366b.39.1796936968997;
        Thu, 10 Dec 2026 13:09:28 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca8cc9sm112702a12.24.2026.12.10.13.09.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:09:28 -0800 (PST)
Message-ID: <830a19e5-9d14-4bf8-9377-3f9cc50bac2b@suse.com>
Date: Fri, 11 Dec 2026 07:39:24 +1030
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
Subject: Re: [PATCH] btrfs: remove obsolete tree_root check from
 btrfs_remove_ordered_extent()
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <94a9fd3ab28432d8cfa788472eff2ffe4530e8e8.1796933734.git.fdmanana@suse.com>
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
In-Reply-To: <94a9fd3ab28432d8cfa788472eff2ffe4530e8e8.1796933734.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/11 06:46, fdmanana@kernel.org 写道:
> From: Filipe Manana <fdmanana@suse.com>
> 
> In btrfs_remove_ordered_extent(), we skip calling
> btrfs_delalloc_release_metadata() when the inode belongs to the tree root.
> This check was historically needed for free space cache inodes, which live
> in the tree root and did not follow the normal delalloc metadata
> reservation path.
> 
> Write support for free space cache inodes has been removed recently, so
> they no longer reach the delalloc or ordered extent paths, and no other
> inode in fs_info->tree_root (such as the btree inode) uses ordered
> extents. Therefore the check:
> 
>     if (root != fs_info->tree_root) {
>         ...
>     }
> 
> always evaluates to true.
> 
> Remove the obsolete check and release delalloc metadata unconditionally,
> matching btrfs_clear_delalloc_extent(). This was forgotten in commit
> 86ba02e70d84 ("btrfs: stop special-casing free space inodes in the
> delalloc accounting").
> 
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu
> ---
>   fs/btrfs/ordered-data.c | 17 +++++++----------
>   1 file changed, 7 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/btrfs/ordered-data.c b/fs/btrfs/ordered-data.c
> index ec8ca1ee7967..ff031320aa14 100644
> --- a/fs/btrfs/ordered-data.c
> +++ b/fs/btrfs/ordered-data.c
> @@ -644,6 +644,7 @@ void btrfs_remove_ordered_extent(struct btrfs_ordered_extent *entry)
>   	struct btrfs_root *root = btrfs_inode->root;
>   	struct btrfs_fs_info *fs_info = root->fs_info;
>   	struct rb_node *node;
> +	u64 release;
>   	bool pending;
>   
>   	btrfs_lockdep_acquire(fs_info, btrfs_trans_pending_ordered);
> @@ -651,17 +652,13 @@ void btrfs_remove_ordered_extent(struct btrfs_ordered_extent *entry)
>   	spin_lock(&btrfs_inode->lock);
>   	btrfs_mod_outstanding_extents(btrfs_inode, -1);
>   	spin_unlock(&btrfs_inode->lock);
> -	if (root != fs_info->tree_root) {
> -		u64 release;
>   
> -		if (test_bit(BTRFS_ORDERED_ENCODED, &entry->flags))
> -			release = entry->disk_num_bytes;
> -		else
> -			release = entry->num_bytes;
> -		btrfs_delalloc_release_metadata(btrfs_inode, release,
> -						test_bit(BTRFS_ORDERED_IOERR,
> -							 &entry->flags));
> -	}
> +	if (test_bit(BTRFS_ORDERED_ENCODED, &entry->flags))
> +		release = entry->disk_num_bytes;
> +	else
> +		release = entry->num_bytes;
> +	btrfs_delalloc_release_metadata(btrfs_inode, release,
> +					test_bit(BTRFS_ORDERED_IOERR, &entry->flags));
>   
>   	percpu_counter_add_batch(&fs_info->ordered_bytes, -entry->num_bytes,
>   				 fs_info->delalloc_batch);

