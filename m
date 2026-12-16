Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454235;
	b=ljkUepdMekiB1cN1ajeIuEyizLOLKrIg0o7KB6qCGT6Nwx5k6aXUv7WSvmwlkplzUbic
	 O1EZMqwZxJYJFSrB9AP5cqj6AWCKD1G0E1gCyqbJl953rsuKxGHSvkAaN2vbw4/Imkqp8
	 Bw8fvGzGz+LuF3Cqqd7fS+4fBOpDYiwz1z5sWMb4uBKB85NPM9kfrLlfi8ZAzNx8w6ui1
	 5uLe53JidBBnUuCUqRGMSRC4jJjAYKjXsFZf4tpEvSE4MVglXwA/QfRbulwrhRQpuhEr5
	 1hcVKMgpekAfMwZAbcRR1ELYriWbKb/WU08yC1om1bup0Wy2o0zozx0k77ucveX1Xpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3rfPIjZItdUEvvCLsx+hV3fFlPy/1AitTkRmAFSVNCc=;
	b=y3t2NV+/q1mFaECQWNlA8OiZMtaFaCJ77QMTQLcCoGYduq17oH7C9qeN6yGRJNHu+UH+
	 ozPc22+CCbqom5074X5DuxVTl7dH1tZoLEhTE1CCudI9oqXhObCf74F40SObGzKerREZc
	 qgLw/+M5TFH9k3hUfVlqdCpYdxYP5FEMs9rarC3c8ZQcAAM0fAh++/XUC+makD2VVmbPB
	 H78iWCXXe1WoNob54sYFxihqq/c2T+NVm8/Ihi3vlG7/toJZ6NZD0BKKE4h7aAqPePYK0
	 ZjddKjGElhlw8AeHUl98QEfuWTfMmavR0/YkWEPNGJoTYmzdbWa2FQcbzRuV3r12eAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U0JAvYGo;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86300606A33A
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 20:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86300606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U0JAvYGo
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so461125e9.2
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 12:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797454232; x=1798059032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3rfPIjZItdUEvvCLsx+hV3fFlPy/1AitTkRmAFSVNCc=;
        b=U0JAvYGoW+p+TFxJ3DFLd2BM3ZY7YBkUEfC6YjFKEYKsu4jgkzb5CmBTcGyGh3AlDV
         fILI7o+6Q3YKxLzCqTVxwedBtl347S0uWMEqa8xsyRFg9CHdf4cMLcGvxP2wGHoCWJt2
         xYEbwQTw4HJan39ez/GOvNZ6Y28t1qC1KUFO4uZLbqnk2IdFnTz94jFwJe87YPbCHfo/
         lmlzqHgk5TjHImhurot91xEISftBQfhhr0wpQttrQJZeUo0+fc/JV8jVLEFz67xYOH76
         DDI1VPYXEmC1XZ+/MNaKxovwRAOSjmTEsdj/wLOC+VAdd/PJz1RBIk40NGymkzFg6fDQ
         IjWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454232; x=1798059032;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3rfPIjZItdUEvvCLsx+hV3fFlPy/1AitTkRmAFSVNCc=;
        b=d7Fc34UntghGedSPmurITpzTZnnEjktmZ9nDbG/bvTNFBCIh4Yhgp0w+Woe7Z/hirh
         to3FNxvuMTacQI6scPExI0BaPEnYX9/EdjmW61F3MS2aeHkdGwWmDRAfGaQnBNhF5zfq
         ALGv3kwzmYF/3/QMeyfr7LQB+HUl9fAbuYpeCYehwFVPegCE2WJMqsWCia4FNkGpX9bt
         D3Vk7rCj7qNCr4zoClgWhJC1MBf7TONDIMOq4xfg9PWqBMuZJvBxHL8j6GdgQlI8BspF
         3H5iYllyI3TzF64fbdDGeP0U3WuLaJ5ojWFQ9eT1mrZrrZbGz3+8+EQdq0NdbF5/0b9c
         rK6Q==
X-Gm-Message-State: AB4q+uFTzAbGkCi5N03F0oYewwJZxfQUviLic2x2negykI00bycjYCam
	kAEuRF8IA9bljVf7hK5sPRVmNkSjaQQZvm6rh4ap7zG1lPD0FdTJOz1ASHQLKc/xaYLJnM6s3yD
	1/M7rrqM=
X-Gm-Gg: AZFdTZcmMtQknqEyvBzTxbRTQWyIwPXtD1ozz9npawGx9CUEUNqf7MbfVX89L++aXvd
	AKUYK7NV8ssyyf9dv1o0nRMtoNVIFvMc6GBqNhakxjTDACkWGd9YBZnd8fGBdmPUQxHKjW56KN+
	46MlX8xkMn7Rr3MR9loFC9ZsCrBqqIk2ZawaEAanR5mnfLsIU8fugT8tIf134S3ZH2Xmo1NRjTG
	uh7oFTUB0AwZdC+ODJgCHmBptdvS+r37Eo3M8/hlLwau/l0VOFh942aH/2pDcCfQWkp39jcIsIb
	D3mFMYcjYkwmLQEulSV5t3Njk+BmWnANAI5rwmMrs45fvnG9l/b4EbIpoEfXaVeJ50NrnMy2lGz
	0UHcyV2cs5uPls0FYDU+64baEv0EIfbkgJ6XGxmFxg5P2ts8cQC5IlklHIh8yjcfXZbE/4xir7q
	7t4EAVaEaCb7NpW5/vpZBHOSPXIIYrKkLeCHcNRdwqxAPRbiquBFbvmZkJIv+qT6w6CN4g5j4lG
	d/WOS6/kuFUfI4yBW2v0soeksUX+oS5J59AA9FR46B8L83g+9lWUYZadEGx3roR7GFhM1uCuY0q
	nmMjkZQcS8SqLpS7znnKtiQYmbM1/geZzjw80qPqV/A=
X-Received: by 2002:a05:600c:a00d:b0:4bd:8175:c4ea with SMTP id 5b1f17b1804b1-4bd92d06ba8mr71041875e9.7.1797454232459;
        Wed, 16 Dec 2026 12:50:32 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm12956755c88.2.2026.12.16.12.50.30
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 12:50:31 -0800 (PST)
Message-ID: <9687f8e5-2906-44ba-b0b2-b58164593bbc@suse.com>
Date: Thu, 17 Dec 2026 07:20:27 +1030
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
Subject: Re: [PATCH v2] btrfs: do not make qgroup_rescan_workers freezable
To: linux-btrfs@vger.kernel.org
References: <2fd12d9ce543c8fdfedb2a824eedd7a9c90e02b0.1797447499.git.fdmanana@suse.com>
 <b92b824bbabc7bf187a4f0bd52e1dbd55b67f9fc.1797450110.git.fdmanana@suse.com>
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
In-Reply-To: <b92b824bbabc7bf187a4f0bd52e1dbd55b67f9fc.1797450110.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/17 06:13, fdmanana@kernel.org 写道:
> From: Filipe Manana <fdmanana@suse.com>
> 
> btrfs_qgroup_rescan_worker() runs on fs_info->qgroup_rescan_workers,
> which is currently allocated with WQ_FREEZABLE. However, the worker runs
> a single long-lived loop over the entire extent tree, calling
> btrfs_start_transaction() for each leaf and reading metadata blocks from
> disk.
> 
> When the filesystem is frozen prior to workqueue freezing (for example
> during PM suspend with filesystem freezing enabled, or userspace FIFREEZE
> followed by suspend), the rescan worker blocks in sb_start_intwrite()
> inside start_transaction() (or inside ENOSPC flushing via
> btrfs_join_transaction()). Because qgroup_rescan_workers is marked
> WQ_FREEZABLE, freeze_workqueues_busy() then stalls waiting for the
> in-flight work item to finish until the PM freezer times out:
> 
>    Freezing remaining freezable tasks
>    Freezing remaining freezable tasks failed after 20.004 seconds (0 tasks refusing to freeze, wq_busy=1):
>    Showing freezable workqueues that are still busy:
>    workqueue btrfs-qgroup-rescan: flags=0x2000e
>      pwq 48: cpus=0-11 flags=0x4 nice=0 active=1 refcnt=14
>        in-flight: 100850:btrfs_work_helper [btrfs] for 20s
> 
> Even without filesystem freezing, a long-running rescan cannot yield
> between leaves to a freezable workqueue, and its metadata reads depend
> on endio_meta_workers (which is itself WQ_FREEZABLE), so freezing
> workqueues can deadlock any in-flight rescan.
> 
> Remove WQ_FREEZABLE from fs_info->qgroup_rescan_workers, matching other
> long-lived background btrfs threads (cleaner, transaction, and uuid
> rescan kthreads). When the filesystem is frozen, the worker remains
> safely blocked in sb_start_intwrite() without modifying the filesystem
> or stalling PM workqueue freezing, and resumes transparently on thaw
> (including SysRq-j emergency thaw and freeze_super() rollback) without
> disturbing BTRFS_IOC_QUOTA_RESCAN_WAIT semantics.

Not sure if removing WQ_FREEZABLE can really solve the problem.

IIRC the real problem is, as long as rescan work is queued into a 
workqueue, even if it's sleeping, the workqueue will still be considered 
running, thus blocking PM.

The proper solution is to use kthread, other than workqueue.

That would really match cleaner/transaction/rescan kthreads.

Thanks,
Qu

> 
> Link: https://sashiko.dev/#/bug/linux-4d44a511-02f2-4b2c-b856-b2097e40033b
> Signed-off-by: Filipe Manana <fdmanana@suse.com>
> ---
> 
> V2: Change the approach, simply remove WQ_FREEZABLE from the flags passed
>      to allocate the qgroup-rescan workqueue.
> 
>      V1 had the subject:
>         "btrfs: fix PM suspend with fs freezing when qgroup rescan worker is running"
> 
>          (https://lore.kernel.org/linux-btrfs/2fd12d9ce543c8fdfedb2a824eedd7a9c90e02b0.1797447499.git.fdmanana@suse.com/)
> 
>   fs/btrfs/disk-io.c | 11 ++++++++++-
>   1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> index 20302219fa4e..7bf16c85cb8a 100644
> --- a/fs/btrfs/disk-io.c
> +++ b/fs/btrfs/disk-io.c
> @@ -2085,9 +2085,18 @@ static int btrfs_init_workqueues(struct btrfs_fs_info *fs_info)
>   	fs_info->delayed_workers =
>   		btrfs_alloc_workqueue(fs_info, "delayed-meta", flags,
>   				      max_active, 0);
> +	/*
> +	 * Do not mark qgroup_rescan_workers as WQ_FREEZABLE: the rescan worker
> +	 * runs a single long-lived loop over the extent tree calling
> +	 * btrfs_start_transaction() per leaf (which blocks in
> +	 * sb_start_intwrite() when the fs is frozen before workqueue freezing)
> +	 * and reading metadata blocks (which depend on the freezable
> +	 * endio_meta_workers workqueue). Making it freezable causes
> +	 * freeze_workqueues_busy() to stall until the PM freezer times out.
> +	 */
>   	fs_info->qgroup_rescan_workers =
>   		btrfs_alloc_ordered_workqueue(fs_info, "qgroup-rescan",
> -					      ordered_flags);
> +					      ordered_flags & ~WQ_FREEZABLE);
>   	fs_info->discard_ctl.discard_workers =
>   		alloc_ordered_workqueue("btrfs-discard", WQ_FREEZABLE);
>   

