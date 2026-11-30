Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796050867;
	b=TeNEhDoM0dws0yzRWGiiBVfe925rUAO0fEwx3M04W0vkYlXyRYdoDUtWfXpHGuDWXDj6
	 4QluI12vHgbOGigDZQM5dkoTJCVdSGFyOPVai4yl/CkelHLGR5BSZF4/+Tf1QClascsUf
	 4o9qK3bS/k8LUCzdqVAuLNPYT2wfeOerDLOx6ivnYOd+d0OVKQHUuP4Xk6FGdUly3c501
	 NkikoIYCk5c6y2v+dgElnDN12dIX1oD1l1z14I3ABtF9SKCyUOGvnfA/StRzDCy+4fL49
	 fqwlvtITyv0R/ld8xgcWVmZyx7l9U8+7sTLdOXaOtQPbN3iFDvc8Zg1kun+sTJ//K6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Nli4nQdbwFm0OkDdBasl7ozWq2a9Z3F/O9OcqQ+Ylk8=;
	b=bMA8yQCxTDwveRqJm7mOrMzJI2NLcq4umj6jnLCdzVRokK6Gya9V8LuoW4n4HpQAYCRp
	 JS1I99+397syVvAeEVvEcrpJ+MUoOiK04h1u3GAZYgJOi9/N8aXGp5upID+ZuePFDEPj/
	 KlU7VhnOOZMVk97qhb8noJB+4xfBM6Il4NuuMB3VgTmm6WxTCcNNDFYx8EHyEXDzsPnAy
	 8VuZVTXqGGAGdcifl6Bs2pz+dX+6qqmdzqqRcM3cGyPxPUI1dwGKZHzDns+IwxlDgOKSX
	 j7WpPheGby6w3JUGDfvsjYOa6FIQDt3pFz+YWb1npPnbN6OhoWQSofgB0ShaCNjfYsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JizKryn1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F101606A325
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 15:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F101606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JizKryn1
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so101253771fa.3
        for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 07:01:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050865; cv=none;
        d=google.com; s=arc-20260327;
        b=nJc1s8AUG4+sXd7JjtTcyNoDEvhEQUrtz6734xWC/h8VqduVVojZ+Pknv4+BMUl/y7
         POq8QHUtHRpphGJQe1KjgZVDtEq3C8/XN6a9mITFTMybLKykDKkQga+8qkIvr6HdVeKF
         0xhZjg/CKoiud63ocFy43v0UgyNU2vxz976kbnbYFyMjsrt5fM8fvuG9or3e9NdpG1PS
         /p5onIYaBpHEHRFsBv4hB/pTsSfb3p0QRWGjhfWpT2wur+bYqNIU9VEcDvuAsLiZU6YO
         fI/3vj/RO7B/s1QQpo3OsIrqAu0tplPHdY9moGwpLpqfzH/TWhkrwllkQWXTfPstjIhb
         l9SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Nli4nQdbwFm0OkDdBasl7ozWq2a9Z3F/O9OcqQ+Ylk8=;
        fh=Jfbb/HfBgfNCB97rIHJWGEa7KLxuaN6aUwdohP+BqT0=;
        b=Bu1BDqHtx/OciIPU+AEafzkXAHwbue2GTlTmDccUANrTTtgbYpIvXIiq9l3q7M1HB4
         TiRnOmBrK6a9bl6QEHmBB1dOyssm10O8isNJ+cSJwaxWKAv7/sYxLlb/tVTUXOMQzh3x
         Vbj8lWEFu/ZdMT9fiSRG1xm5xunoCTqKe13IxUJnb7S2wlK//dWGusyJmXdUzCUbSv1U
         u7wiKzxSxxDzFE56AEUq3gvOLyNuL5v1ZegeVmjFoJNbOptYP3WrHjHtsAGQTT2rdw66
         AbBBZaUOMV1wyh45+9Ss3ilb1uclct+TGMiIKgbd/PYhcRE5zDtHgpl0nc+cjrL/LQRE
         W8HQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050865; x=1796655665; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nli4nQdbwFm0OkDdBasl7ozWq2a9Z3F/O9OcqQ+Ylk8=;
        b=JizKryn1LAkJwQ3htTQ6s8jOgX99xELB63NUTNxElSEtaOEUmWN9Mv9HjzExyCjxiq
         dGUsn7vs0vouZvDibImURwYaZEhMIj9YMKR/wE9aX+8GxnXwuyxB/Qxqh5B5E8LLWaZD
         Ur+VHOKeDyD56/2Uo9M2oX4e1njUTpwOsJU/onO477E/1SsjfdAf/3c94dQuJSZMx3zv
         FJQOEntXL+WuzXondl9cxEIRpo8TPmUxKEL6EVyxh0Cpqouoj53rt7e3rzCJhcBSskjY
         RYJBhDYWy6yUDSYdDnW2MC5MdalSluaM/bVQlEnaVqsPkWxXbvtT5SkHU+w//zm8JeGh
         anrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050865; x=1796655665;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Nli4nQdbwFm0OkDdBasl7ozWq2a9Z3F/O9OcqQ+Ylk8=;
        b=cq0K38sZAVL0pqFMa56tknhuipv+YEyOd74KH2xm0Fg6rmaqKq/NHX6cEfRxogAyFg
         XcbcOKUahdaLAGIBfueSNOTC4HrsDMGqN5IEggcObXL2xVzC9dhvMN3Gw3d8dsAok9t+
         zhLXapbpUnSWREh5CyLjZDsoOHrYqzn4knujWNfi/7fCOlMjixY8G0iCn1Te7hQ5ajcI
         HrDej1tIFEPoTTNU3ngFknSKuC/Dj0lGawLFWPMI+ar/I2LkZJrz6nYqGVpKYfSHetbB
         TsbxR8CvUyzWweIN/4H71Ui2J5nKQ6E/FLi4jF/kyzuo6FWwfDzV5ak0nfsraiLDys8i
         eyZg==
X-Gm-Message-State: APuU4Z8eo8NZpVuDZvBRlx4Zl1RKMGhonYoI20zrTqFY+v6P8YSvWmkJ
	aCfwP2Io5J7Q62nfeHT87VLNWygUIUuqkZ/4TY4Ccg0pP3b7CGA2+I6bE/Lt50ugwOa5T+LwEWh
	hagyTESrRm8T2nhkoPdglrBMQJUi3Pys=
X-Gm-Gg: AZFdTZdYJK2CgfZs1G/E8wK5CZOJQ8ou7yZjwYVDiN5bQAtjXmpzCBQs18WuKpnti61
	f5lEKCPRtQV9nCtpLH/kWIuYi7I+qHl+p3ZJf7VYhYnuyJS4sDP6Uy8zNIA8xq9XDUyFahoLCa1
	NbKgryhSFvQ5bdPIQb2UUDAKHK5xxEB8ylN8BtvBealTtrrb0OMN4y0xXCOOVEQVfp8C3VJzTkP
	6oYaLdpZQvWhsCbDbWZHJilJkw+CLNXx3i6JUbXBAwGYxo4xflz4HUvXl8kmE2Q7kqRSJUZr8BY
	d6JtI61trPqr9V9RhwW1PrR0FictgzMnV4n/irs6y6HAMLcJMSb+bqvkjU/yVZ7h2qyahn4oS+c
	ktM0TfTe6E+So6cVc/U7Ex8w9sft76yS8VYT7eDYwGUiwFcFL8CZwoVc7B4aY8E442p0Lnh8Nnl
	S8JMzRH534r+mKX4RoQwaQ5yW7xZWWufL12E07z4nonEviyjyo+DRIiz4ypKwe21gEuI/qsOJzB
	rNb0C11O2rmTa+2Tfuc3kBpziU+NgDzI3roekVGUIyNjMudSZD0FdBf+A==
X-Received: by 2002:a05:6512:1042:b0:5bf:d6a4:a133 with SMTP id
 2adb3069b0e04-5c1bc680388mr9860358e87.3.1796050863569; Mon, 30 Nov 2026
 07:01:03 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795600611.git.zhudongjiang@fygo.io> <CAD=K2o9Pr8xBH_+ZYZM6vxCzaA_TVjHCd+oSLw+YsQ+qP5vHzw@mail.gmail.com>
 <5d809bb5-9808-4313-8a16-fd9e3bb5ec8d@fygo.io>
In-Reply-To: <5d809bb5-9808-4313-8a16-fd9e3bb5ec8d@fygo.io>
From: Jochen Philipp <a2jphilipp@gmail.com>
Date: Mon, 30 Nov 2026 16:00:52 +0100
X-Gm-Features: Aa3M54rG8m-wOgECf7xr_vADnSD-hATGytrR7mC4s148pD9wsTLww1h4vVn2F6s
Message-ID: <CAD=K2o_18N+S2ttq-rWBoxQ1Jww6LFro7Wrd7DoUtHaOBE15QA@mail.gmail.com>
Subject: Re: [PATCH v4 0/4] btrfs: zoned: fix active-zone accounting and transitions
To: Dongjiang Zhu <zhudongjiang@fygo.io>
Cc: linux-btrfs@vger.kernel.org, johannes.thumshirn@wdc.com, 
	naohiro.aota@wdc.com
Content-Type: text/plain; charset="UTF-8"

Hi Dongjiang,

I tested your standalone patch 4 diff on btrfs for-next 80bef0a
(7.4.0-rc5-p4+, untainted). Note: the diff came through with
tabs converted to spaces, so I had to apply it with
git apply --ignore-whitespace.

Results:
- after reboot into this kernel and mount: 126 closed zones
  (all previously open zones had become closed by the power cycle)
- copied ~317 GB via rsync from a USB disk, no btrfs messages
- afterwards: 5 closed + 121 implicitly open = 126 active zones,
  i.e. it stayed below max_open_zones=128 and kept working
- umount, btrfs check --readonly: no error found
- mounted again, stays rw

One correction to my earlier reports: I only counted closed
zones back then, not open ones. So "closed zones dropped from 124
to 5" most likely meant the zones went from closed to open again,
not that they were finished. Sorry for the confusion.

The fs is now at ~88% full, so I can't do many more large write
tests on it.

If it helps:
Tested-by: Jochen Philipp <a2jphilipp@gmail.com>

Thanks for your work on this
Jochen

Am Mo., 30. Nov. 2026 um 08:09 Uhr schrieb Dongjiang Zhu <zhudongjiang@fygo.io>:
>
> Hi Jochen,
>
> Thank you very much for offering to do more testing.
>
> I suspect the issue you encountered is the race addressed by
> patch 4. Would you be willing to test the standalone diff below?
>
> Some of Johannes's recent zoned work overlaps with patches 1 and 2
> and may address the same issues. I may therefore submit patches 3
> and 4 separately, as they address independent problems.
>
> The diff is based on btrfs for-next at 80bef0a:
> https://github.com/btrfs/linux/tree/for-next
>
> I've checked that it builds.
>
> Thanks,
> Dongjiang
>
>
> --------------------- git diff -----------------------------
>
> diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
> index d567ed822e55..31aca6424d54 100644
> --- a/fs/btrfs/block-group.h
> +++ b/fs/btrfs/block-group.h
> @@ -88,6 +88,7 @@ enum btrfs_block_group_flags {
>         BLOCK_GROUP_FLAG_NEW,
>         BLOCK_GROUP_FLAG_FULLY_REMAPPED,
>         BLOCK_GROUP_FLAG_STRIPE_REMOVAL_PENDING,
> +       BLOCK_GROUP_FLAG_ZONE_FINISHING,
>  };
>
>  enum btrfs_caching_type {
> diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
> index 0277b2a48a73..1eabd2a9b882 100644
> --- a/fs/btrfs/zoned.c
> +++ b/fs/btrfs/zoned.c
> @@ -2574,6 +2574,7 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
>                         (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM));
>         struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
>         enum btrfs_raid_types index;
> +       bool bg_ro = false;
>         bool zones_full;
>         int failed = 0;
>         int ret = 0;
> @@ -2585,6 +2586,11 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
>                 return 0;
>         }
>
> +       if (test_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING, &block_group->runtime_flags)) {
> +               spin_unlock(&block_group->lock);
> +               goto wait_finish;
> +       }
> +
>         /* Check if we have unwritten allocated space */
>         if (is_metadata &&
>             block_group->start + block_group->alloc_offset > block_group->meta_write_pointer) {
> @@ -2609,6 +2615,7 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
>                 ret = btrfs_inc_block_group_ro(block_group, false);
>                 if (ret)
>                         return ret;
> +               bg_ro = true;
>
>                 /* Ensure all writes in this block group finish */
>                 btrfs_wait_block_group_reservations(block_group);
> @@ -2632,6 +2639,12 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
>                         return 0;
>                 }
>
> +               if (test_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING,
> +                            &block_group->runtime_flags)) {
> +                       spin_unlock(&block_group->lock);
> +                       goto wait_finish;
> +               }
> +
>                 if (block_group->reserved ||
>                     test_bit(BLOCK_GROUP_FLAG_ZONED_DATA_RELOC,
>                              &block_group->runtime_flags)) {
> @@ -2641,7 +2654,7 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
>                 }
>         }
>
> -       clear_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime_flags);
> +       set_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING, &block_group->runtime_flags);
>         /*
>          * If the block group is allocated up to the zone capacity,
>          * everything is written and the zones should be full already. A
> @@ -2700,8 +2713,13 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
>                 btrfs_dec_block_group_ro(block_group);
>
>         spin_lock(&fs_info->zone_active_bgs_lock);
> +       spin_lock(&block_group->lock);
> +       clear_bit(BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE, &block_group->runtime_flags);
>         ASSERT(!list_empty(&block_group->active_bg_list));
>         list_del_init(&block_group->active_bg_list);
> +       clear_and_wake_up_bit(BLOCK_GROUP_FLAG_ZONE_FINISHING,
> +                             &block_group->runtime_flags);
> +       spin_unlock(&block_group->lock);
>         spin_unlock(&fs_info->zone_active_bgs_lock);
>
>         /* For active_bg_list */
> @@ -2710,6 +2728,15 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
>         clear_and_wake_up_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags);
>
>         return ret;
> +
> +wait_finish:
> +       wait_on_bit_io(&block_group->runtime_flags,
> +                      BLOCK_GROUP_FLAG_ZONE_FINISHING,
> +                      TASK_UNINTERRUPTIBLE);
> +       if (bg_ro)
> +               btrfs_dec_block_group_ro(block_group);
> +
> +       return 0;
>  }
>
>  int btrfs_zone_finish(struct btrfs_block_group *block_group)
