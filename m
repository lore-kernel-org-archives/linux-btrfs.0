Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670498;
	b=bNLbFbsXZNy3enp/u35WWRxgtcSDmID5ka4PZm404DadatDAPVBZ2brdI8WAxKgw5/CU
	 rBSAXCQBzpia8kxWVdzghRQkY0GNaMf6d/8oMv7O2xsjgTKdVFZAbuFUeUX6y6ybLS3ci
	 Oj4ahMkxvX6BYS7X9NrxkOPEXFFD4/0CrEOOm4NXoSrh5ksejh+DzXdMcLTAgXmfQnrzl
	 918Cai5IZLrLsFDqyEV6Syr5LF7kncjvFszmXO+krbsr/dmtlMBkx6KAo6rtRl0PgWocu
	 bqwF7zJqRtc7PCix9erK/sI+04k8V1VVClv1YNuYVZJSd2oOEzihA2cIkm3LHKCYbNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:References:Content-Language:
	 Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=k/okmOMw8ZBN9ya6SKb8ad9ArOLM/KeAprJH/Uk7w3Q=;
	b=mppA03kyllhS5Nx93Zj9s3mLj9ewOi+WiCxQJ0eY7SlwxskKqFBKOAilUEjhMRI5sDOI
	 XwB7q6i3zd2XN+qT8KCda4JBOIvD8ADKj6ZIE7RPeRyLnop27uvr5ZolyLT/S/ejrT7Hg
	 L2iKzi1VvrzWzvWAPzNrdqFNRFznR3dn/q7Ocb0492QtgXNf/QdY/AWjsf9hnAveomAK6
	 /6l8uL17CGxzNYcuV58UQtlxu9+QdbwnVSNmerb6emkpaXJfBwOXinmpYbGIiDIuwsteV
	 5UMMZ3vmT5DFjLzCuwj1H430BlnR4m056M+SqHmfi+uQyrIgJdtLVv6ZoNVdhY/lLmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fDElPZ8R;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9FF606A32F
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 08:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C9FF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fDElPZ8R
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so19421765e9.3
        for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 00:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797670496; x=1798275296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/okmOMw8ZBN9ya6SKb8ad9ArOLM/KeAprJH/Uk7w3Q=;
        b=fDElPZ8RgBs2h6o379h5xvXv88pJf5BFA6EEW65ZmWQ/NsotorXu5yRDyPOioWsvry
         +XubESPTVY/t28LIUljLqiY21M2GD7nxPhmW+3eBzWcR1sp+MzXRznJSztA8I3LqU7MY
         A/iMe4Q/N37Xtn2/UkFpKreUJ7eWA6pbnNE0CQcp2XSugzfBGYXjvGz05TnHt6pv1cCi
         +2kDCrmBswG5nOi6rVOGAOmy6m8UiXI/lR01BB3tUvlLM9GjWoqBk0pO+UrSCJlJdbP0
         FakJRrdB//YbHSSTXJgrldXHMfbxB6jdWIkx2rVHTBKGwJGHtmBMpbr4bXisVFwo9MEQ
         o9Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797670496; x=1798275296;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/okmOMw8ZBN9ya6SKb8ad9ArOLM/KeAprJH/Uk7w3Q=;
        b=oY/EgYC+9ks20kNvSjyz6/Bs+SH2F1qdEdi7mG6SPPjoe8pDLX8jN/ebdtfi+GKHtk
         sWEsJ7G/aKmFInX9CWKBI5lDs6bWpw7p+MZmDsz3lhpZlGQd7p1CttXOjIe5VdJ0Mt/q
         QVerJDwuNZR0ihdxMaR6BEWAK/rss48U7uA3ESzQaQio74BoLskIL7yuYSpuhYzV0PA/
         0kZTK2RXBkRSdTnIyuldNDjLhjBfM96T/1K9S7S7lOf2zCuJfW0deG86yaZ9ZvvncRGZ
         gasCe4orq8/WxMYWo/1qJTPnQWfVAMFLdmaIMmkCO1MfwWqWBFdb85BLnT+RD/9RL9uU
         6+hg==
X-Gm-Message-State: AB4q+uG55ylBxihDEZrd8GT7gSQWqNiq0yKQPN9LZq4RrBvCL+KK6gr9
	p+2ooAcbJJ+bVPaZXyGfvVcuka5YuseepHWJjnGuWpRGso6HeoEgmYJbO+HmtCy/TSQxR72Rnqd
	o/6nvl643kQ==
X-Gm-Gg: AZFdTZeW6FQTvb2X0/emtCU0kkj8vYUnchcNzc9chUEhUX5Rr07nhKRDlPYezgt3BZb
	35kKES7sz7WEgRbtD5c4rsYD22miY5JPivI9mDl1UxNgUrxrkzvLwty/FL3NFYpHJbiv8ecbbkX
	guTwl/2jC0AzfkcnS52WZlb2cTkIXFFKRuKqZg7Cug+Eu5uPf2KZ/hzQfhoKGgO9yiGraxZaQCg
	VXiFKST3vAYF7KkdJ6IsQQ+EQV62RDT+/cW4Y4/4PP90hLDIsAC0yOGtA/kusjFr96zMnX4KmDo
	0nQcD8eh+VhlCgSfB0pxjk5QUFW8mno6ukAwgdqrVsA9R7OFHQyngSfgF6ZkYJ9/ngWgb/2qOtB
	vHOr94q1kHCYoluqo8npUakvKONZTn8hDSA2TN57F+rMDf56a1tzjT+/FqTlOPe31E+aHvgRpH4
	Pw1z+Y7/04dj9YyaH2IRUoVgacIPgM5Do5GJSWNZsmCrxzUms1793aUtlPTAxybmKtP7+LMnnwZ
	tCujHtEKtYMur1hHc1aZxAkzuWqFTMQi5tM9a31PrAf19ZvoYacmP5/mFUyKJJZNBR0mkzawd35
	S+4CH2QOxqwas5N5W5mQYbs7Qy2jdwdQfLu0gRV2HF0=
X-Received: by 2002:a05:600c:6291:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bdb26a5052mr14424575e9.0.1797670495882;
        Sat, 19 Dec 2026 00:54:55 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm1025965a12.1.2026.12.19.00.54.51
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 00:54:54 -0800 (PST)
Message-ID: <3232bd06-4ebe-4bf5-9a8c-43b5635b133f@suse.com>
Date: Sat, 19 Dec 2026 19:24:46 +1030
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
Subject: Re: [PATCH v4 3/3] btrfs: dev-replace: shorten the lifespan of
 replace_task
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
References: <cover.1797668939.git.wqu@suse.com>
 <a7601737da06f8ef597d353adb48c02730ca6bbe.1797668939.git.wqu@suse.com>
Content-Language: en-US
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
In-Reply-To: <a7601737da06f8ef597d353adb48c02730ca6bbe.1797668939.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/19 19:07, Qu Wenruo 写道:
> There are several involved error paths, that we can error out without
> resetting replace_task back to NULL:
> 
> - A running dev-replace in btrfs_dev_replace_start()
>    This is impossible to hit, as dev-replace is an exclusive operation,
>    meaning new dev-replace request will fail immediately without reaching
>    btrfs_dev_replace_by_ioctl().
> 
> - The btrfs_start_transaction() call failed in btrfs_dev_replace_start()
>    Possible but not common
> 
> - The dev-replace is suspended in btrfs_dev_replace_finishing()
>    This happens when remounting a btrfs read-only with a running replace,
>    or during unmount.
> 
>    btrfs_dev_replace_suspend_for_unmount() is the only call site changing
>    replace_state for a running replace, other than
>    btrfs_dev_replace_finishing().
> 
>    btrfs_dev_replace_suspend_for_unmount() only changed replace_state to
>    SUSPENDED, but the running replace is still running.
>    It's the later btrfs_scrub_cancel() that really waits for the running
>    replace to finish and handle the suspended case.
> 
>    But for this suspended case, we do not reset replace_task.
> 
> - A new error hit inside btrfs_dev_replace_finishing()
>    We can hit errors inside btrfs_dev_replace_finishing() itself, like
>    failed to run delalloc roots or start a new transaction.
> 
>    In that case, replace_task is only cleared when the replace finished
>    without any error.
> 
> - Resume dev-replace never set replace_task
>    Thus a resumed dev-replace on a RST filesystem can still hit the
>    recursive dev_replace->rwsem locking.
> 
> This can result in the replace_task check inside btrfs_map_block() to be
> incorrectly triggered, not taking dev_replace->rwsem, thus not properly
> protected against the running dev-replace state changes.
> 
> Fix all those problems by only setting replace_task just before
> btrfs_scrub_dev() and resetting it just after, so that no extra cleanup
> is needed for any error path.
> 
> Since we're here, also use a single bool inside btrfs_map_block() to
> determine if we need to skip the rwsem, other than open-code 3 times.
> 
> This is reported by Sashiko, which found the existing bug during review
> of another patch, and since the bug is an existing one, it's not shown in
> the summary, but only in the detail page.
> 
> Link: https://sashiko.dev/#/patchset/tencent_853134544C3CE88A219EEB21346E2510D308%40qq.com
> Fixes: 8cca35cb29f8 ("btrfs: don't take dev_replace rwsem on task already holding it")
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
>   fs/btrfs/dev-replace.c | 7 +++++--
>   fs/btrfs/volumes.c     | 7 ++++---
>   2 files changed, 9 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
> index fee6d7c9f8cd..d3e02dd96076 100644
> --- a/fs/btrfs/dev-replace.c
> +++ b/fs/btrfs/dev-replace.c
> @@ -643,7 +643,6 @@ static int btrfs_dev_replace_start(struct btrfs_fs_info *fs_info,
>   		goto leave;
>   
>   	down_write(&dev_replace->rwsem);
> -	dev_replace->replace_task = current;
>   	switch (dev_replace->replace_state) {
>   	case BTRFS_IOCTL_DEV_REPLACE_STATE_NEVER_STARTED:
>   	case BTRFS_IOCTL_DEV_REPLACE_STATE_FINISHED:
> @@ -710,10 +709,12 @@ static int btrfs_dev_replace_start(struct btrfs_fs_info *fs_info,
>   	ret = btrfs_commit_transaction(trans);
>   	WARN_ON(ret);
>   
> +	WRITE_ONCE(dev_replace->replace_task, current);
>   	/* the disk copy procedure reuses the scrub code */
>   	ret = btrfs_scrub_dev(fs_info, src_device->devid, 0,
>   			      btrfs_device_get_total_bytes(src_device),
>   			      &dev_replace->scrub_progress, false, true);
> +	WRITE_ONCE(dev_replace->replace_task, NULL);
>   
>   	ret = btrfs_dev_replace_finishing(fs_info, ret);
>   	if (ret == -EINPROGRESS)
> @@ -1009,7 +1010,6 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
>   	list_add(&tgt_device->dev_alloc_list, &fs_devices->alloc_list);
>   	fs_devices->rw_devices++;
>   
> -	dev_replace->replace_task = NULL;
>   	up_write(&dev_replace->rwsem);
>   	btrfs_rm_dev_replace_blocked(fs_info);
>   
> @@ -1328,10 +1328,13 @@ static int btrfs_dev_replace_kthread(void *data)
>   		btrfs_dev_name(dev_replace->tgtdev),
>   		(unsigned int)progress);
>   
> +	WRITE_ONCE(dev_replace->replace_task, current);
>   	ret = btrfs_scrub_dev(fs_info, dev_replace->srcdev->devid,
>   			      dev_replace->committed_cursor_left,
>   			      btrfs_device_get_total_bytes(dev_replace->srcdev),
>   			      &dev_replace->scrub_progress, false, true);
> +	WRITE_ONCE(dev_replace->replace_task, NULL);
> +
>   	ret = btrfs_dev_replace_finishing(fs_info, ret);
>   	WARN_ON(ret && ret != -ECANCELED);
>   
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index b93fba0000c3..6197af99242f 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -7324,6 +7324,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
>   	struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
>   	bool dev_replace_is_ongoing = false;
>   	bool commit_root_locked = false;
> +	bool skip_rwsem = READ_ONCE(dev_replace->replace_task) == current;
>   	u16 num_alloc_stripes;
>   	u64 max_len;
>   
> @@ -7380,7 +7381,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
>   		commit_root_locked = true;
>   	}
>   
> -	if (dev_replace->replace_task != current)
> +	if (!skip_rwsem)

Sashiko found out a problem related to the rwsem skip, racing with 
replace cancel, which can cause NULL pointer dereference.

However this is a pre-existing bug, not cause by this patch.

Furthermore, there is another pre-existing bug that tree reading with 
RST and a running scrub, can still lead to deadlock, again unrelated to 
this fix.

To properly fix the problem, it will need a different approach, and will 
not be addressed in this series.

>   		down_read(&dev_replace->rwsem);
>   
>   	dev_replace_is_ongoing = btrfs_dev_replace_is_ongoing(dev_replace);
> @@ -7388,7 +7389,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
>   	 * Hold the semaphore for read during the whole operation, write is
>   	 * requested at commit time but must wait.
>   	 */
> -	if (!dev_replace_is_ongoing && dev_replace->replace_task != current)
> +	if (!dev_replace_is_ongoing && !skip_rwsem)
>   		up_read(&dev_replace->rwsem);
>   
>   	switch (map->type & BTRFS_BLOCK_GROUP_PROFILE_MASK) {
> @@ -7531,7 +7532,7 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
>   	bioc->mirror_num = io_geom.mirror_num;
>   
>   out:
> -	if (dev_replace_is_ongoing && dev_replace->replace_task != current) {
> +	if (dev_replace_is_ongoing && !skip_rwsem) {
>   		lockdep_assert_held(&dev_replace->rwsem);
>   		/* Unlock and let waiting writers proceed */
>   		up_read(&dev_replace->rwsem);

