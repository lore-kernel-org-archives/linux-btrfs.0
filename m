Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542798;
	b=FlSwd3YQhrNMkImS9CKW2LavfrujMbNHFMrb9lIzvkEngEIj+61+FeVKkVasfSyVvHqk
	 LmYOOZR3YWr98wlOXaDPD0rdz8tOo7kXWbzOaUlFZ953XmZfRSDGcHT5ns3RK8q1BXH8S
	 pPG3NitNpwjNHtO4LFPXY6LcgGGGpk4Oikmxrm+uCs8z7nH/tMP+Db07HL8nUG7PxNKs9
	 U1fc0jRxgj4ERNtD+PRUWx6su3hP+LDkbYsIY02vpesCSjVFDiIXhAo8OuiYkYYoOYw+w
	 u1lvXLo1lqQFOI+Q2/F3coP2J6zXXrFBj8AUMIDvxyxV35uy8vPrOixBoQ2j3StGLpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=egB0LmPlGzZcmE/EnBWsx9+CNhwewyNmTWteHQOy8WM=;
	b=jwE/HB8nn1EG8b3bwKP/Yj5ROH/8Bj2OVJ1hkTfSCoKH9FYpj7mBAZfZiIC81gNjzXm0
	 FahuaPlWJVHQoG4V/nmZrMbbycKlbYB5JuXZjwxR6Torp/5qyHqVb5AnzsEzgcokmx/a5
	 YfFtep+MRY3JSg6Jt3KLp6QlLuVqRE/6loD0lc81J/wzMOmGiUXGrzNIcOuAMJAH4eeyO
	 YVUMCdVbGjprUor2Vr8Lp26TCnJdxnTYteMZdrC+mesn2vyL6kGCTFSnG83ozlvSn46Y9
	 KmUmNm2qvVmisy++gpVthUQRz3iZm2MKM3cFsEP6QmoRY160CmYao5u3bOkS1yx0gpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O7Ip6lFD;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1783D606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 21:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1783D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O7Ip6lFD
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ca0025c1so226598466b.0
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 13:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797542796; x=1798147596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=egB0LmPlGzZcmE/EnBWsx9+CNhwewyNmTWteHQOy8WM=;
        b=O7Ip6lFDIK5hslHu2kIcqPXPYs+zhVwIvIxHsIaFZMNTuUs8OhjOvfMaV0OTcIjQCB
         6KeXJkeCqeeDxs4iqqpwrfIOUhvnrpJQSU1svaeVF0v2r5L6Oq1usY5PFw1FKFhqcddB
         8ToyjzR4QhcS17F9sCwh94QN6ZmsCMsJ5WYUKehTHoVv0DxQo/B4nCLt4Ya87IszFfmG
         msopkQ/B1Uvt2YLwEFarcaQYLx3DIacp7EN0BZOu90t5dOKzrnGeicvjzXCP8iswNSGa
         iZoW04Fi60V3jUU8WlE/LTLmfTkcZPoAmAGA+LlFdp3DnQPnFO51La7u3q6mDuwFHd9V
         liGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542796; x=1798147596;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=egB0LmPlGzZcmE/EnBWsx9+CNhwewyNmTWteHQOy8WM=;
        b=ze9GFNFwFybUem+gJ7SvZ36euAS6KFTjzttFmpbOy2ThnPpZXGcjvXEJboDpd0azeE
         nDhk/1b/kkeVdarpb2istT6H5agz4dzHownfqtUp+i401qSq5Rp6EESa8KVcU7CWsLOy
         rC7yzUCQZgSBni9o1pdK5lRm24HLsSJZUTePcnA9PZCnXOrc++7ywT9IpV5fQFTL+reU
         aZqCTxpl0bWz6QJI9mOD02NVXcyaJUPk14BLbpau1DHClnq94aPJ4ERr4HmjcsfKBBJn
         S0f4JTmOyNItS36b4JTico0CS0DmoIsykrRXVGKuoxn9kqo83RzE+XdeL2H0/MCDC1YH
         dWHA==
X-Forwarded-Encrypted: i=1; AL+hErG/Gi2MqTZ/e2ToRovK7NspY4uH0ktGcPs0XcqnDnUXfboXCrTu6r75k0qOKBWxZ363UIfOboCK5Hfm5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPmK78xx8eVBksRIa2eiyog+weRrGGoYDY1Uc0mRvqxgtr6fU8
	7+bvFbAloqgF09qJI6HF7JQKRHCTWFdE68F802LdshMus5wm5/dmT/UTRZcwx83zXK8=
X-Gm-Gg: AZFdTZfHzedXLQNWSR1qmnG5W0LWKsQ2wrcJoyJvMQTU95G3UsR8qRNzlxmYxBwI3JJ
	XlCC7ZPLZiIwNkwsujsEr/Bh12pNGIzn5JVYpXIZ0h+nTF7MJ3nYVYijOmGK38RGZv1kEAK887A
	lr46dXzgrDgpJBuNTccUNkI17JSLq2DdAV928KZT6U/WzdXgvbDbG3PfRfRdehDvh7RO7kDk6LT
	U3O8VgJGDLbgJR1GRFplNwZmD4uaJmxqvWyJhX+klEb9/CIDS+GV3v0OeDHsKffIopoOpF4fR+U
	DgRqAf/MbnwSzOPFwqewawVJF40VLlcKL3XlBQif6LGTkqJmVzBxc/he0JNB3TUcy/LVdS/QWC8
	PHkcvhovZxmOnOyoeESuiyE1aVXcwI1Z8dEhcx2FIfen6FOAbkfrN3vtsMCYez8iIA0Aq0nStGv
	/KjpIkS5oTdSzAPHsnj5KEpc2nZlo6J+Jj0J3GU7HAeDyvXix+zwCmATJH/FpFWgTZpyrFlQ48L
	GY86ZnyC/oN1C6jUloRtdu4xwp99PTapyrJV+oH1UIZxfKRcm4FidW6La3fr5IkACX07DCwoLQL
	ir3DpbRbw/jqKsqL1oo9HsVIH/9QG4+WELcX+FGvmjM=
X-Received: by 2002:a17:907:1c88:b0:c55:90dd:4aa9 with SMTP id a640c23a62f3a-c56a3272f0amr217116066b.7.1797542796309;
        Thu, 17 Dec 2026 13:26:36 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm9245107b3a.5.2026.12.17.13.26.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 13:26:35 -0800 (PST)
Message-ID: <34a1a21b-72cc-472e-a8da-ec13135028ca@suse.com>
Date: Fri, 18 Dec 2026 07:56:28 +1030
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
Subject: Re: [PATCH] btrfs: drop sprout chunk maps before releasing the failed
 device
To: Quan Sun <m202672221@hust.edu.cn>, linux-btrfs@vger.kernel.org,
 dsterba@suse.com, mason@kernel.org
Cc: Lei Guo <M202572300@hust.edu.cn>
References: <20261217144925.3239031-1-m202672221@hust.edu.cn>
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
In-Reply-To: <20261217144925.3239031-1-m202672221@hust.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/18 01:19, Quan Sun 写道:
> init_first_rw_device() sets up the first metadata and system chunks of a
> sprout filesystem in memory only, so that the allocation cannot fail with
> -ENOSPC against the read-only seed block groups.  Nothing is written to
> the btrees at that point.
> 
> If a later step of the device add fails, error_sysfs() releases the new
> device without removing the chunk maps that point back at it, since no
> other structure records them.  fs_info->mapping_tree is then left with
> stripes referencing freed memory, and at unmount btrfs_mapping_tree_free()
> takes device->alloc_state.lock through a dangling stripe->dev pointer:

Please change this to a call trace to show the problem better.

Just the final KASAN is not going to show all involved events.

> 
>    BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x2c/0x40
>     btrfs_clear_extent_bit_changeset+0x10a
>     btrfs_mapping_tree_free+0x1d7
>     close_ctree+0x798
> 
> Reproduced by adding a device too small to hold the first writable chunk
> to a filesystem mounted from a seeding device (btrfstune -S 1), which
> makes BTRFS_IOC_ADD_DEV fail with -ENOSPC after btrfs_setup_sprout(), and
> unmounting afterwards.

Btrfs has some device size checks in other locations.

E.g. Shrink can not shrink the device to a size smaller than 256M. And 
device add can not add a device smaller than 1M (although I'd say that 
limit is already too small).

I'd say extra checks on device size would help a little, of course as a 
separate fix.

> 
> The block groups created along with the maps are left alone: they hold no
> pointer to the device and are released by btrfs_free_block_groups() as
> usual.  On a zoned filesystem a block group keeps a reference to its map
> in ->physical_map, so release that one first, the same way
> btrfs_load_block_group_zone_info() does on its own error path.
> 
> This is the third reference to a failed sprout device that the error path
> has to detach: "btrfs: detach failed sprout device from transaction update
> list" and "btrfs: restore active device pointers after failed sprout"
> already took care of post_commit_list and latest_dev.  Only the seeding
> path is affected because init_first_rw_device() is only called there.
> 
> Fixes: 2b82032c34ec ("Btrfs: Seed device support")
> Reported-by: Lei Guo <M202572300@hust.edu.cn>
> Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
> ---
>   fs/btrfs/volumes.c | 66 +++++++++++++++++++++++++++++++++++++++++++++-
>   1 file changed, 65 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index 88a337e3d..fcaabf7bf 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -2856,6 +2856,68 @@ static void btrfs_rollback_sprout(struct btrfs_fs_info *fs_info,
>   	free_fs_devices(seed_devices);
>   }
>   
> +/*
> + * Drop the chunk maps that init_first_rw_device() set up for a sprout device
> + * that is about to be released.
> + *
> + * Those chunks are only created in memory: init_first_rw_device() deliberately
> + * avoids touching the btrees so that the allocation cannot fail with -ENOSPC
> + * against the read-only seed block groups.  If a later step of the device add
> + * fails, nothing else records them, so the maps are the last references to
> + * @device and btrfs_free_device() would leave fs_info->mapping_tree pointing
> + * at freed memory.  btrfs_mapping_tree_free() dereferences those stripes at
> + * unmount.
> + *
> + * The block groups created along with the maps are left in place: they hold no
> + * pointer to @device and are freed by btrfs_free_block_groups() as usual.  On a
> + * zoned filesystem a block group keeps a reference to its map in ->physical_map,
> + * so release that one first, the same way btrfs_load_block_group_zone_info()
> + * does on its own error path.
> + */
> +static void btrfs_remove_sprout_chunk_maps(struct btrfs_fs_info *fs_info,

You should not use "btrfs_" prefix for a static function, not to mention 
it's only utilized by error cleanup.

Finally Sashiko is complaining about the several bugs in the patch:

https://sashiko.dev/#/patchset/20261217144925.3239031-1-m202672221%40hust.edu.cn

> +					   struct btrfs_device *device)
> +{
> +	lockdep_assert_held(&fs_info->chunk_mutex);
> +
> +	for (;;) {
> +		struct btrfs_chunk_map *map = NULL;
> +		struct btrfs_block_group *bg;
> +		struct rb_node *node;
> +		bool found = false;
> +
> +		read_lock(&fs_info->mapping_tree_lock);
> +		node = rb_first_cached(&fs_info->mapping_tree);
> +		while (node) {
> +			map = rb_entry(node, struct btrfs_chunk_map, rb_node);
> +			for (int i = 0; i < map->num_stripes; i++) {
> +				if (map->stripes[i].dev == device) {
> +					found = true;
> +					break;
> +				}
> +			}
> +			if (found)
> +				break;
> +			node = rb_next(node);
> +		}
> +		read_unlock(&fs_info->mapping_tree_lock);
> +
> +		if (!found)
> +			break;
> +
> +		bg = btrfs_lookup_block_group(fs_info, map->start);
> +		if (bg) {
> +			if (bg->physical_map == map) {
> +				btrfs_free_chunk_map(bg->physical_map);
> +				bg->physical_map = NULL;
> +			}
> +			btrfs_put_block_group(bg);
> +		}
> +
> +		/* Takes mapping_tree_lock itself, so restart the walk. */
> +		btrfs_remove_chunk_map(fs_info, map);
> +	}
> +}
> +
>   /*
>    * Store the expected generation for seed devices in device items.
>    */
> @@ -3223,8 +3285,10 @@ int btrfs_init_new_device(struct btrfs_fs_info *fs_info, const char *device_path
>   				    orig_super_total_bytes);
>   	btrfs_set_super_num_devices(fs_info->super_copy,
>   				    orig_super_num_devices);
> -	if (seeding_dev)
> +	if (seeding_dev) {
> +		btrfs_remove_sprout_chunk_maps(fs_info, device);
>   		btrfs_rollback_sprout(fs_info, seed_devices);
> +	}
>   	btrfs_update_per_profile_avail(fs_info);
>   	mutex_unlock(&fs_info->chunk_mutex);
>   	mutex_unlock(&fs_info->fs_devices->device_list_mutex);
> 
> base-commit: d175eb4783a29f9582e17f1a3031f1ac1dd3ccd7

