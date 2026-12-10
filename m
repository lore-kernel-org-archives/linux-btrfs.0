Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936907;
	b=PhykK8I0bn5GgVAm1W5fIp58ECqI4TG9OYWqA9B8cWy7xIewV3L2xW2+VwOvjM8HfcQV
	 afbLJCt6qU6CgjQ/rXAEMcZrWCuKnTYwOkaIVWuh6u0H7RFNdf0Y+XEcHmXdLnle5qZ+9
	 cYaDWc42nXH8lkm4TELhIny7+BSBqLeS40aYRJN4FOstJLkAoCGpVTmhSqXSSSdyjLe3W
	 M3uTR2oUWR6OzWeO9y6FheVjfbox/jXhv6qn4bfMqP+yElTjGhUgAZJNZrrwVicRKWk50
	 e8WJ/0oyF2mZfGs3V/x121y0tTsSFY32bFk7fpWWlpE+d/22KhHxzsdta9AH73PJBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZXuw4/iyB7W0fj0SwCE1NikioU6Nz0ktyHsVn3Oe9/Y=;
	b=E0LxjGz9iLbn+BcmJEP/VtQNMoA7Ms7GBK+65YeUfagezRJxPp88m+9zVno9hXbjM2dZ
	 Fe3LQncaUVkRLVTIyWWda6WFN3llxb6MOlobXESjZUTri8nlQ30kPlSkh/E5IVFQTO6DG
	 MLLD8+FhaQnKeuGRApRlc3NsNzuTb7KvWHhfptN6ea5Kkx8fKBtiTwPxOugiI7CyrwgZ0
	 nDaHKQvO77vAZNgM1mjDojkus8HOdaeu+InKxMoDXnuA0sLNmS/2XU40xP/RLF/EIroZm
	 G94CGzKItLMucssL3P+23KLcsg9073D7SVpKYr+tADYQVdY3fkEmXwk1NV4LKtg1TIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XQNGa7M7;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F804606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 21:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F804606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XQNGa7M7
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c553eed3da8so38886566b.1
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 13:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796936905; x=1797541705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZXuw4/iyB7W0fj0SwCE1NikioU6Nz0ktyHsVn3Oe9/Y=;
        b=XQNGa7M7BHHFiEY+Cs1/ZUZVjLUzu7e7HsHBgQAFjYtw947x5zQ0B3rcY2DyfhmuVu
         U+DTbtadpmyTJopxd5vh/96640rQHKubSbk5NY9Qz+G4JGipr9QeqzL95TiFoNn7WuY3
         3fNQ1bHxV6PASM3M1FksbRWcHljQis5UV/tzRq8Upe9OJgwUuznX2yy4I+2Em0g1xvuf
         EA09F64doEcaqAg4MZPDi+mB3yVeeJVuix5DJUFfPVvqGsgIfzNPs5JMeL44CyEIHFl3
         lfgSKkQ+tXuLdJ5Wn9Xv/IZTBjpsurL/1fCREqiaDM3HGUfw4l8EK2ETwYWsiY+NL375
         q1bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936905; x=1797541705;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZXuw4/iyB7W0fj0SwCE1NikioU6Nz0ktyHsVn3Oe9/Y=;
        b=fukbaOFP98ExaJctpJ7VLvKmnnCoXLmj6M3ct5M/ScnAFotUpaobO3MruNOgCGcBII
         Q3xxIbhahs/xQyKRA+5R8hPgTxsQaR1V4fqG59jHbj/N9hABZDw6P0AHPefc4k6cUppr
         0XaFxrdDkxnVdc27ymr1a98CSlViW/tsVNkVEiocIo6ogZaI8sQEv0MoxR0gQoeGSSTY
         ezrPUWkdNfCeD1JbB+sCoV8KXOsZJdGTzQ/Zw+3uv1gjiCswDHXTBQR6vZjoHCDwKE+Z
         mxGDK6Jy7mHrtMcOga4CNzcchWEOqsTqu3Knn8vjYsO5cdnAX4/8c3/Fopvv7Kh0fTLN
         aneA==
X-Forwarded-Encrypted: i=1; AL+hErEfFnhHnwrf9MiavVKOUliuc3kRIh2W6iDJUfVsVQlOJ8VOwZReDP/WARl5t5sia2DdR78K8teW39UO3A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9p013yBCSLVTmgB8eMSouzNKZAuEVYLs+BQYYTsYuyZhhQZ2Z9
	EXhVOXwsViBAOs8byF1bs/Cene+mvbZ2N5zcQBurMlyzmhFOkmXceXzCYGHHzqs+6noAa5pyUur
	ZexE+9Vs=
X-Gm-Gg: AZFdTZf3KW281NwyCPn7rAlfBNBI3xDym49oRd1M6a0Pxg5H+u/cVKHtIrZVoyb0rS3
	OW8ko8cLwplJ7tlwxXlp8iuz7WQ4wP4w62eYWL/Tyxmj//lIF/tI5P2HNSm/Z25wJzJ7jVlJ77u
	LvOCSpeBEVFNR77HDYGyeXmca2SKwOB7tZOUQyz+bGa7GjYocW8QWov2Ih+3N/Gd7KHY6FyTfFW
	hZEpozWrzf/TP1SZATRYG50i7zsgRd7HaQ46J62ALl4GHskcDNDGYZUDt/U+UlEv7/IKHvSNodE
	SFUyF267SjUOZAcyCPUMbkLaefCgtwAHAP3HU3FhVW1wsULa0nC4N99MmkSqyK8gnyAFNxwO5Hk
	qE8xJPfR+M7eh+rwFZPdEMWn0QSkMGVIDGwpvY5puvBnM68eyrAr74JslRzv2zxg5oF6auZGmq0
	yy00xamLWQfX/yX3Bkhz3vXjMDyq/rP3jxV0r4UZXIFzIFBaNyGMi3FJe9lNIxLNRlf64QtMl7c
	vR2RNGf9y2A++VPb0fB6/Pls5YM3QyCFF+D1N8g0q85LUZPWHEeBPTwbe/onIpwq75u04OsdRtK
	8L0+uY3b0o9pHbg+dg+gjA==
X-Received: by 2002:a17:907:3e0a:b0:c50:4983:5d8c with SMTP id a640c23a62f3a-c55d1183346mr32876466b.34.1796936905019;
        Thu, 10 Dec 2026 13:08:25 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28429eesm152638b3a.49.2026.12.10.13.08.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:08:23 -0800 (PST)
Message-ID: <fe56ba83-1284-431b-bd22-56b0442aaadc@suse.com>
Date: Fri, 11 Dec 2026 07:38:18 +1030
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
Subject: Re: [PATCH] btrfs: fix race between removing a qgroup and sysfs
 access
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <ffb49b107b0173961c3b217702a86170d27eb934.1796924502.git.fdmanana@suse.com>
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
In-Reply-To: <ffb49b107b0173961c3b217702a86170d27eb934.1796924502.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/11 04:36, fdmanana@kernel.org 写道:
> From: Filipe Manana <fdmanana@suse.com>
> 
> Sashiko reported that we have a race between freeing a qgroup (which
> happens when disabling qgroups, in an error path when enabling qgroups and
> during unmount and when removing a qgroup) and accessing qgroup sysfs
> files:
> 
>    CPU 0 (qgroup removal)              CPU 1 (sysfs access)
>    ----------------------              --------------------
>                                        [sysfs operation]
>                                          kobject_get(&qgroup->kobj);
>    btrfs_free_qgroup_config()
>      btrfs_sysfs_del_one_qgroup()
>        kobject_put(&qgroup->kobj);
>      kfree(qgroup);
>                                          kobject_put(&qgroup->kobj);
>                                          qgroup_release()
>                                            memset(&qgroup->kobj, 0, ...);
> 
> The problem is that we kfree the qgroup while someone else is still
> holding a reference on its kobject.
> 
> Fix this by initializing the qgroup's kobject when inserting it into the
> rbtree, having btrfs_sysfs_add_one_qgroup() and
> btrfs_sysfs_del_one_qgroup() only add/remove the sysfs entry, and dropping
> the kobject reference with kobject_put() instead of calling kfree()
> directly. This way qgroup_release() frees the qgroup once its reference
> count drops to 0 instead of zeroing the kobject with memset().
> 
> Link: https://sashiko.dev/#/bug/linux-53782f02-9e26-4c3d-b2de-467c4f019609
> Fixes: 49e5fb46211d ("btrfs: qgroup: export qgroups in sysfs")
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   fs/btrfs/qgroup.c |  5 +++--
>   fs/btrfs/sysfs.c  | 24 ++++++++++++------------
>   fs/btrfs/sysfs.h  |  1 +
>   3 files changed, 16 insertions(+), 14 deletions(-)
> 
> diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
> index ab382f41957f..41553298f227 100644
> --- a/fs/btrfs/qgroup.c
> +++ b/fs/btrfs/qgroup.c
> @@ -219,6 +219,7 @@ static struct btrfs_qgroup *add_qgroup_rb(struct btrfs_fs_info *fs_info,
>   	INIT_LIST_HEAD(&prealloc->dirty);
>   	INIT_LIST_HEAD(&prealloc->iterator);
>   	INIT_LIST_HEAD(&prealloc->nested_iterator);
> +	btrfs_sysfs_init_qgroup(prealloc);
>   
>   	return prealloc;
>   }
> @@ -683,7 +684,7 @@ void btrfs_free_qgroup_config(struct btrfs_fs_info *fs_info)
>   		__del_qgroup_rb(qgroup);
>   		spin_unlock(&fs_info->qgroup_lock);
>   		btrfs_sysfs_del_one_qgroup(fs_info, qgroup);
> -		kfree(qgroup);
> +		kobject_put(&qgroup->kobj);
>   		spin_lock(&fs_info->qgroup_lock);
>   	}
>   	spin_unlock(&fs_info->qgroup_lock);
> @@ -1923,7 +1924,7 @@ int btrfs_remove_qgroup(struct btrfs_trans_handle *trans, u64 qgroupid)
>   	 * the mutex kernfs_mutex through kernfs_remove_by_name_ns().
>   	 */
>   	btrfs_sysfs_del_one_qgroup(fs_info, qgroup);
> -	kfree(qgroup);
> +	kobject_put(&qgroup->kobj);
>   out:
>   	mutex_unlock(&fs_info->qgroup_ioctl_lock);
>   	return ret;
> diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
> index 51ad79220057..71a823acf71e 100644
> --- a/fs/btrfs/sysfs.c
> +++ b/fs/btrfs/sysfs.c
> @@ -2420,7 +2420,7 @@ static void qgroup_release(struct kobject *kobj)
>   {
>   	struct btrfs_qgroup *qgroup = container_of(kobj, struct btrfs_qgroup, kobj);
>   
> -	memset(&qgroup->kobj, 0, sizeof(*kobj));
> +	kfree(qgroup);
>   }
>   
>   static const struct kobj_type qgroup_ktype = {
> @@ -2429,26 +2429,28 @@ static const struct kobj_type qgroup_ktype = {
>   	.default_groups = qgroup_groups,
>   };
>   
> +void btrfs_sysfs_init_qgroup(struct btrfs_qgroup *qgroup)
> +{
> +	kobject_init(&qgroup->kobj, &qgroup_ktype);
> +}
> +
>   int btrfs_sysfs_add_one_qgroup(struct btrfs_fs_info *fs_info,
>   				struct btrfs_qgroup *qgroup)
>   {
>   	struct kobject *qgroups_kobj = fs_info->qgroups_kobj;
> -	int ret;
>   
>   	if (btrfs_is_testing(fs_info))
>   		return 0;
> -	if (qgroup->kobj.state_initialized)
> +	if (qgroup->kobj.state_in_sysfs)
>   		return 0;
>   	if (!qgroups_kobj)
>   		return -EINVAL;
>   
> -	ret = kobject_init_and_add(&qgroup->kobj, &qgroup_ktype, qgroups_kobj,
> -			"%hu_%llu", btrfs_qgroup_level(qgroup->qgroupid),
> -			btrfs_qgroup_subvolid(qgroup->qgroupid));
> -	if (ret < 0)
> -		kobject_put(&qgroup->kobj);
> +	ASSERT(qgroup->kobj.state_initialized);
>   
> -	return ret;
> +	return kobject_add(&qgroup->kobj, qgroups_kobj, "%hu_%llu",
> +			   btrfs_qgroup_level(qgroup->qgroupid),
> +			   btrfs_qgroup_subvolid(qgroup->qgroupid));
>   }
>   
>   void btrfs_sysfs_del_qgroups(struct btrfs_fs_info *fs_info)
> @@ -2512,10 +2514,8 @@ void btrfs_sysfs_del_one_qgroup(struct btrfs_fs_info *fs_info,
>   	if (btrfs_is_testing(fs_info))
>   		return;
>   
> -	if (qgroup->kobj.state_initialized) {
> +	if (qgroup->kobj.state_in_sysfs)
>   		kobject_del(&qgroup->kobj);
> -		kobject_put(&qgroup->kobj);
> -	}
>   }
>   
>   /*
> diff --git a/fs/btrfs/sysfs.h b/fs/btrfs/sysfs.h
> index 05498e5346c3..06ce6e775ac8 100644
> --- a/fs/btrfs/sysfs.h
> +++ b/fs/btrfs/sysfs.h
> @@ -41,6 +41,7 @@ int btrfs_sysfs_add_space_info_type(struct btrfs_space_info *space_info);
>   void btrfs_sysfs_remove_space_info(struct btrfs_space_info *space_info);
>   void btrfs_sysfs_update_devid(struct btrfs_device *device);
>   
> +void btrfs_sysfs_init_qgroup(struct btrfs_qgroup *qgroup);
>   int btrfs_sysfs_add_one_qgroup(struct btrfs_fs_info *fs_info,
>   				struct btrfs_qgroup *qgroup);
>   void btrfs_sysfs_del_qgroups(struct btrfs_fs_info *fs_info);

