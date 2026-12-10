Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796902822;
	b=JIDKl1u7ZDACBjksusT9IlbQkMZvoRAuABhMaMrSRMlea5xUGRMzfbm89DKQdEQjhnH6
	 ZAK3zigxENIC8OByFlN+3gi78sOjC67coDNyoKGTqR4tuW92LNdh+DY9s42pwxEFKF4Pa
	 MtuOycZpqeSBn4b0e77Jsr86XQ/g4Xn1APrPOSh5+i56yfA8PmhzgNvxUXlW6GD3MS3Td
	 d7R/LCUixg3laZa5tqx97Oe8GuprKONAtjHGHLbfHFzpQeHvuERf1p95NNi6uATWptKuq
	 mISdRwR2hpN9oFzDt0O2uGl+JNgnz96PmVrH59f2A/FS0E13TbEgKjFdIMA2zklXAlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6szpWkhXB/3HTC2xkAseArDd0Yfck7MFk8YoSZA2xLU=;
	b=WLsNNtFMt/kT7c6VqN+2EwU9oJ2J8AgMBv40l0UaiQ5RGL3UFPIjmz2lPbAiliawInrp
	 GsTYWBMTnnFbytSxg9vvvxRookVF2xXTdlMPsKjUG1jYlecPFLbOoHummja1grxBPwLEJ
	 vFeCeL0VwEx6SS+5Rob139zMWngDRd5PpBaDSy3XMr+UjHpptCC7BJMUcxIb9hDYui47l
	 yoMLN39N8iyHPXpMn855xDmpxviV4S0NpVA7FzK85f75GtVSR4ZTjMpQmYbBbcdeQvE2d
	 DCi9ccenJ6p/c5RWqjz1NIW6udtQSZC6wmd0F6Vcr7iM0LLAsiakMAOrTRUMwsQYqIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NsQrJa1O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95357606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 11:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95357606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NsQrJa1O
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1356990f8f.2
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 03:40:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796902820; cv=none;
        d=google.com; s=arc-20260327;
        b=P2bkE1qHsA3iqSwfS/kijWqB7Hv7QA2+FC8x8B03edn/Rnnvr8GCbBZIOBW2sucEFo
         aHFoQoV0XhvLmtuH/DzyNi/HNonAFHdX1UJjVIjyIWcTipf+hsvN8dsJndihKNqnS50b
         Rnq6F0VTh8ebeJIrqIx7eOaOIS9hsvqkhudYmwAeDI02orO4oUX7ca4Kq7SIGfMJUgvZ
         OcQLVnsX9Vlp73ABXeAc66/+RWEv7Qs40ofOFmef3onzeBPgnTtZwy77mzUp//rFDS7A
         D4XTrmF8PeMPfjcCPwRwyBZxFvIuB74JJngJME2ee1kVY6WIn7f5jlNe+s6VlDMtLEMP
         k6/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6szpWkhXB/3HTC2xkAseArDd0Yfck7MFk8YoSZA2xLU=;
        fh=potrxOYZAqY7ZR4u110uZcYA2OQKrpnoqzDu8MkTEJg=;
        b=BvR5QPJgNsIThDVRJtVjw3sxyuQkZpkqL/wNb0lWJciiFQ35Een73FuZKAovj8nev6
         9AUsHkt3wagqUJJvirBNQiboQsIwElD8h6fd8mzCAWEal7sif6tuJaES8tr2q/dgT38l
         VZJQNFhv8CD5RoTmBJb5WfVk/euE8O9iX+OmGSV6fq+KMksncxtaUxZeTFEwkcXbtMUl
         PkdqXH/0u7K4i8bSgQ2YrAwC1wh94s2QFDmuNE465OwSWuww5X1TcdZayIxQYycmhi/R
         /lzi2A6KRAi8PWNKFTJ7xjrELXv5Eh+j4u32F89uNKgMC29DMi6VgmqkpjlfwnufGtFe
         UALA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796902820; x=1797507620; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6szpWkhXB/3HTC2xkAseArDd0Yfck7MFk8YoSZA2xLU=;
        b=NsQrJa1Ow5D8BMCpTVZF1t62/d8MC863GgFiFmFM31GP8oB0IL6dcqYViYcq1Nffp/
         VXS9F4mufiVRBIJif7F+Do/QiG7tI11MKzPUsIN6hLYMTtCOvf5L7X1Osi/sow4L+LV7
         MnFqQk3VKRtx+Pwxb3Q4vyg+YhUZtELbCOd7tAdORQxM4T7pDuWR0yyU0qcJJw4ru+n0
         FlAptarz5lkgT5recU5/cK9lcxZuvCvQsxeVpLp6BjgaZdK9gXczRedyI5qrIfSbUtuP
         sBCfjqSZnjhq3O4NxY0r+BseYAXnTvSQXGe3/li8KWSlxlr9kb02vcj/qZ9PSdAGpHpu
         TWCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902820; x=1797507620;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6szpWkhXB/3HTC2xkAseArDd0Yfck7MFk8YoSZA2xLU=;
        b=vmOdRFChgJsVSN9tHHr1tjGIaBxiS0Vo47NxhjsITe4z1m5iDLW8Xwu6ZkJItiRxKT
         WxAc0102X7XbBQzZX/HWX5OM5IjM9afNW2ja6fNHDzPlGn32XfXlVxety+Zjh7sqgmqv
         dMcL/yRuuRngYh2EHqfv8KBb9QmpQ52OP1FTCL41dWPr0y38VmB/OBf4TBZ3YY88HOZa
         r7cNm+pvF9Z95vnq05O8y9r58VmwVRZ9YZBgvbhSkNu7zgpaIV6qj3upyc8R0asb5glk
         oZGB83F3SGobkDoyG0ylZNZSDgk1iOsepCJ0wbT4meG95hQpUjM3+mm9Mh82fNIXA2Vj
         xmmw==
X-Gm-Message-State: AB4q+uFeGN2zkzBBQ1mPJ235DAXMOI2R2zGNG/yL3DOG5NhYvP8CNC6o
	GhiHMc8thtBAt6/6OC/UWOVRfw667EuRtE+TQB8MP/MTW24cqidG2lqX7JBhvmvy433a7gEK9h9
	atIQ1j6EjfAKkjddJCutOb1xJ0Jn+xFEHnes+AlhwAw==
X-Gm-Gg: AZFdTZdl45bbSSoHk414kdkyJgnXaSf6Rw1Y+EmqYZlsleNDYQ+apRqmpW+kxqCG2R7
	8j9VN9OPPgOf47XWp1sHcBDNIqlHLBcqRLuTNtZhorp2i1i68WCScAo2kguo0gSQaA//tHnosPm
	lMoc47+GXg//4LYhhlTCRk0QVyeP3nOZ+ZdH2CUf9cmThOxgK8+evvKCVNnrM5IHV+m7U+vmCej
	jHa5dzXmJg/tMkqeQyuAVGVpy4GJGbLZ3YVGG4D/hgZ32F2n7x+zNpOiSZUZZT1HsLdxkeUtx4M
	spGA48sKgwCgQFKePsUN9ADQ1EWbjysz6k4WNptuSlngvq6IlRWlsMHywMzB2c2ovpSu1ocKHEj
	d4jWDDM35tmsq7LROE9aautan1eroxUZDXu3xrf9vFDfWuIOXOuuMDM3dFKstWhhNLqbkfIce/k
	aBEFij32a7NaRgdfuBQyZQ2xRqqLGqB7qRSg==
X-Received: by 2002:a05:6000:24c7:b0:49d:1ce3:1849 with SMTP id
 ffacd0b85a97d-4e04bf2be1fmr10299180f8f.21.1796902820043; Thu, 10 Dec 2026
 03:40:20 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204143939.2275221-1-johannes.thumshirn@wdc.com> <20261204143939.2275221-2-johannes.thumshirn@wdc.com>
In-Reply-To: <20261204143939.2275221-2-johannes.thumshirn@wdc.com>
From: Daniel Vacek <neelx@suse.com>
Date: Thu, 10 Dec 2026 12:40:09 +0100
X-Gm-Features: Aa3M54oCDi8YWoFibv0N2M4iNreFd2IdgcsC6_tkGxcctr7EBQ8O3cgJNbb_5yU
Message-ID: <CAPjX3FeVeJwzPSeCGjwk0bS7yA3zhFOGkE2aB+ofCMfixKExpA@mail.gmail.com>
Subject: Re: [PATCH 1/2] btrfs: zoned: keep active zones for a metadata
 block-group switch
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Damien Le Moal <dlemoal@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>, Qu Wenruo <wqu@suse.com>, 
	Boris Burkov <boris@bur.io>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 15:40, Johannes Thumshirn
<johannes.thumshirn@wdc.com> wrote:
> btrfs_can_spare_active_zone() lets data take a new block-group as long as
> one zone is left on top of the reservation and the GC spare. With the
> metadata, tree-log and system block-groups active the reservation is zero,
> so data keeps activating zones until only one is left.
>
> Switching to a new DUP metadata block-group needs two zones, while the full
> one keeps its zones until its zone finish has completed. Activating the new
> block-group fails and the transaction commit aborts:
>
>   BTRFS error (device vda): error while writing out transaction: -EAGAIN
>
> Also keep back the zones needed to switch the metadata block-group, two for
> DUP and one otherwise. Clamp a negative reservation like
> btrfs_zone_activate() does, it holds nothing back.
>
> Fixes: 61653f46ee23 ("btrfs: zoned: allocate a new block-group per file")
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>  fs/btrfs/zoned.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
> index 23c79191a7d8..046bd120b4fc 100644
> --- a/fs/btrfs/zoned.c
> +++ b/fs/btrfs/zoned.c
> @@ -2763,22 +2763,32 @@ bool btrfs_can_spare_active_zone(struct btrfs_fs_info *fs_info, u64 flags)
>  {
>         struct btrfs_device *device;
>         const int needed = (flags & BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
> +       int meta_switch;
> +       unsigned int seq;
>         bool ret = false;
>
>         if (test_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags))
>                 return false;
>
> +       /* Keep enough zones to switch to a new metadata block-group. */
> +       do {
> +               seq = read_seqbegin(&fs_info->profiles_lock);
> +               meta_switch = (fs_info->avail_metadata_alloc_bits &
> +                              BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
> +       } while (read_seqretry(&fs_info->profiles_lock, seq));

What's the lock good for here? I fail to see any justification. What
could possibly race here? What do I miss?

--nX

>         rcu_read_lock();
>         list_for_each_entry_rcu(device, &fs_info->fs_devices->devices, dev_list) {
>                 struct btrfs_zoned_device_info *zinfo = device->zone_info;
> +               int reserved;
>
>                 if (!device->bdev || !zinfo || !zinfo->max_active_zones ||
>                     !test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state))
>                         continue;
>
> +               reserved = max(READ_ONCE(zinfo->reserved_active_zones), 0);
>                 if (atomic_read(&zinfo->active_zones_left) >=
> -                   READ_ONCE(zinfo->reserved_active_zones) + needed +
> -                   BTRFS_ZONED_GC_SPARE_ZONES) {
> +                   reserved + needed + meta_switch + BTRFS_ZONED_GC_SPARE_ZONES) {
>                         ret = true;
>                         break;
>                 }
> --
> 2.56.1
>
>
