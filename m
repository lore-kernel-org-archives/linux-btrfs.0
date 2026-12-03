Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331240;
	b=BSHGO8WoC8/VhSA69cGibzAetN977JTmIYo7g4NWVJtOmkBVRXtEaMRnFHPZPppl26Oc
	 u3t3s4go6nlYhpyMd5CvGnSZ/+xBAzssHJ4IgN1r+LcpOwLC2fkbZFSSsxTAdW+6OhQ/K
	 OXxDc+6J2fmEvZStEoSaTWvJqiSIgZk5xmNurkK00u3zsc9KZZ4Ys4vprboaK/V1Rm7+C
	 S09eL+Rzc+RN1LBDzQ5MrbQzsZ94DnOBHFVB/IhUVSNT4QQR8hV9yBSYbYV7vSl2y3KMw
	 PTF01oOEQUGVmsIinnf2nKDOZNFlEh32xA5Oh9cVawzGcPoRQSKpnGFhzkLhCvDaQCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SDOH28bAgWIjip+DrLj01pHGR/SyRsGcgBmPwLGs8Wk=;
	b=GwWPWN1l0ycuFcOQBZ7Lgn37uLrT/QdlwA72As5MGNC8ogollR3kDX9aoixXZ/YM2So1
	 U5iqxIllL88Gd0a9V6jKd0HvJqRjDnpK0FJffF2q4/VhzmSu8+MAktsgQ4lL+uiviqo3i
	 WWmYefxTkA1jsvfQcUKox49oef+7lZ+266HNPAjX5QBv2Tu6UKMfiu1fik7NJH5X8yZoh
	 5unwGlXPpHB+cE4u1OOXIeQDJQrTJUEj7QHIo1uzK1fMwxtR75foxTv3Y0302rUPhZy8m
	 rQcX6bJfUisXAh1eCZ3Yz9D7nKqQH5LOPt77OnyJdyn3NvUIwJR9FJ9YAebT4h0mfag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IfrkAi5+;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32D5606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 20:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32D5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IfrkAi5+
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso257071a12.3
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 12:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796331238; x=1796936038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDOH28bAgWIjip+DrLj01pHGR/SyRsGcgBmPwLGs8Wk=;
        b=IfrkAi5+RryekrR4dHIIzu5VwEp8w7xKK0At+EL/OGfUdrJsk0mpaAYDhWED9HV0GB
         Hujbb1uVEImHt9EzdzOqFUK3m4V+K6jBBAvxB6qaMVlOzcsHZc9ERl/mna6QCo0Iiz5V
         7v4YRM9jurWUo4kdsGTXwhR+Cu/cNadSsc0KvRYMU2EbhIv1bzC1w/9T9jiaFh3et+PN
         00yusPGAiU78MeauK3LqzZEwn0CvBFULIGKSAkUfCtQo7NIXZmZYWkB9PjIRM886av75
         +qKlvgk95LHKNLvykPB3nJlnlVzmuCRud8FEQzaSYUeFi34gNW3Ad6TzlPe+vsLiegOs
         EfhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796331238; x=1796936038;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDOH28bAgWIjip+DrLj01pHGR/SyRsGcgBmPwLGs8Wk=;
        b=Sd553bqkhnqIe3ee0lmDGx+nVyk5W/d7dcB5W7Lfc2fOfiIqqeLH0TAO58Z6a9lIti
         rPCBQLqtl+07G3gr04RozYd3i7nb1vwBhBU1lSl5dNyRDliXxGjgMqMU5SKTJ/RUJ15+
         auyArPeX4kEnXsIMzryA832H07zVO0gATwY+9ZrQlVQgboxGVdEFjUWcT2N/703saHzE
         /ERYLhwXlErJy8tXC28db9aP6KvPHUN9/g2UubDKQPRqSBF+A2XLdZ9BdF3Z8ymu49/A
         rId3L7TrWvPg9AyFGDx7uMttyikJuWQJeL1RqrouTpelhaRwZ0BJnpFHMzRDnqz3uZdP
         f6VA==
X-Forwarded-Encrypted: i=1; AL+hErFVPnnY2MwiMdUg87uadkDFIy++/sLugFRL9TC4UmB721wbdqqu9Nu0aFXICA1pAzcScotmx7CJSRGzNQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9L3vUDk++JLlTZuC6E8oIGuVwRbIw5fN7iwLgAx0+9uTAeLw17
	Pf0Xx7+cCPvgGqKLFP6IDrlGxZYLfwHrcOwrc9XK8cBqLXM4FB2Fs8S192OfRcto8Y0=
X-Gm-Gg: AZFdTZdWr2lq10BMJ2G4jsk59SeFRiMGrAUwip2oxADXkXbVgoycRynby3YEUWYtFil
	zvA24l4SPKy/tbOENZR/899F1qZIxA/jP+0MQFMUwiaNEocnRLRbqqA01lqJMOHE4FqtAXTCOxd
	LVSOPvVunc+iwYsXg8NRzEVJDaODaOKfnLuu/F9vpWQLZJyAistGNe3RiR6AZxg7XhkOuGYRagn
	Dqbl3XPIbEqjOJfKEPi+njtmeAOlRJmYipiu0kJEyxWwAarj7BF/MN3rnh+oIORGZ2q9268YOBx
	W0sZouurktjsuI4uIhPGoD3ZhMt8ttjbfut0bKRGlxNW4fzrhBF+IGXPrYzz8mjSKwGeNJ3BUR2
	ldMg5a/Isiy82myaNIYh6wPbFYbPpujHnOAU/h1jfAHomwfoPnnrfUnCS2V11/dNGmanLWT5XWE
	WVyVYT3RmxDYDbhjpPXZ6JT5UOa5xtRKxXXYtu3cCs5XbuRdRQ0fgaspCf6SzVJVmCS8H5Q+/aI
	xQLc7JK/Q+IXtgabp2y90x5Rwwp7YMT30qrkY/6GIbDpasqYfNqwaL+CCGxRRJybqnCRRrly1HI
	+nImIaBm/VSqO124/xbW
X-Received: by 2002:a05:6402:1ed6:b0:6bc:4fa6:1eec with SMTP id 4fb4d7f45d1cf-6bcc0c29d55mr40257a12.9.1796331238146;
        Thu, 03 Dec 2026 12:53:58 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15bc2sm453170a91.3.2026.12.03.12.53.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 12:53:57 -0800 (PST)
Message-ID: <ab5f4ef3-4843-459f-b85d-b5c48482443d@suse.com>
Date: Fri, 4 Dec 2026 07:23:52 +1030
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
Subject: Re: [PATCH] btrfs: initialize qgroup rescan completion once
To: Kyuwon Cho <kyuwon.cho@skku.edu>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: Jan Schmidt <list.btrfs@jan-o-sch.net>, Josef Bacik
 <jbacik@fusionio.com>, linux-btrfs@vger.kernel.org
References: <179611520877.292090.16698464078538256785@skku.edu>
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
In-Reply-To: <179611520877.292090.16698464078538256785@skku.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/4 03:21, Kyuwon Cho 写道:
> qgroup_rescan_init() calls init_completion() every time a new rescan is
> started.  complete_all() can have woken rescan waiters from the previous
> scan without all of them having removed their waitqueue entries yet.
> Starting another rescan in that window reinitializes the waitqueue head
> under those entries.  The waiters then unlink through a detached list and
> corrupt the completion waitqueue:
> 
>    BUG: spinlock already unlocked on CPU#1, test/220
>    Call Trace:
>     _raw_spin_unlock_irq (kernel/locking/spinlock.c:229)
>     __wait_for_common (kernel/sched/completion.c:121)
>     wait_for_completion_interruptible (kernel/sched/completion.c:221)
>     btrfs_ioctl (fs/btrfs/ioctl.c:3924)
> 
> Initialize the completion with the other qgroup state when fs_info is
> set up.  Use reinit_completion() for subsequent rescans so that only the
> done count is reset and the waitqueue head remains intact.
> 
> Fixes: 57254b6ebce4 ("Btrfs: add ioctl to wait for qgroup rescan completion")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

https://sashiko.dev/#/patchset/179611520877.292090.16698464078538256785%40skku.edu

> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.  The reproducer enables qgroups on
> a fresh Btrfs image, starts many QGROUP_RESCAN_WAIT callers, and starts
> new rescans as old waiters return.  Reinitializing the completion
> detaches live waitqueue entries, producing list corruption and a
> spinlock failure.  With the patch repeated rescans and waits complete
> without a kernel report.
> 
> Found and tested on mainline fe6ff8d5d675 (v7.4-rc5, with lockdep);
> the patch is against the Btrfs for-next tree at 418f7723b545.
> 
>   fs/btrfs/disk-io.c | 1 +
>   fs/btrfs/qgroup.c  | 2 +-
>   2 files changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> index fde9f4c4ea11..b02d29d6bfdb 100644
> --- a/fs/btrfs/disk-io.c
> +++ b/fs/btrfs/disk-io.c
> @@ -2045,6 +2045,7 @@ static void btrfs_init_qgroup(struct btrfs_fs_info *fs_info)
>   	fs_info->qgroup_rescan_running = false;
>   	fs_info->qgroup_drop_subtree_thres = BTRFS_QGROUP_DROP_SUBTREE_THRES_DEFAULT;
>   	mutex_init(&fs_info->qgroup_rescan_lock);
> +	init_completion(&fs_info->qgroup_rescan_completion);
>   }
>   
>   static int btrfs_init_workqueues(struct btrfs_fs_info *fs_info)
> diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
> index ab382f41957f..18e07b46e165 100644
> --- a/fs/btrfs/qgroup.c
> +++ b/fs/btrfs/qgroup.c
> @@ -4068,7 +4068,7 @@ qgroup_rescan_init(struct btrfs_fs_info *fs_info, u64 progress_objectid,
>   	clear_bit(BTRFS_QGROUP_RUNTIME_BIT_CANCEL_RESCAN, &fs_info->qgroup_flags);
>   	clear_bit(BTRFS_QGROUP_RUNTIME_BIT_NO_ACCOUNTING, &fs_info->qgroup_flags);
>   	fs_info->qgroup_rescan_progress.objectid = progress_objectid;
> -	init_completion(&fs_info->qgroup_rescan_completion);
> +	reinit_completion(&fs_info->qgroup_rescan_completion);
>   	mutex_unlock(&fs_info->qgroup_rescan_lock);
>   
>   	btrfs_init_work(&fs_info->qgroup_rescan_work,

