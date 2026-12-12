Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063597;
	b=L+ecvZrjyzmmW3of1IbwbMwhykOjQorBx0x0WiweYgdD5LIHn/8RD3OwyBTMuF3iAcoT
	 c41fa5yn6NbOF8wQk7nnWJfcIKn80t5K7qZbgo77KBXREtowxy4S6SfW/bl2ExXhQDBFn
	 pTQXpo0mK30ECUCcMGLkGw2kF5h5U6svIKax9ZL3JldsdmFAK+RVQtHcxm/kBkTOZUX9P
	 xtitSKikJ+YSNUALtnc0N3zdp7ip503UW1td5+bfolpDwkhzrBRyaP/rYg4EKHeQ43o/5
	 pSG7OhydW6pBMh13ddk/WlfBvuMJC4zdpECMQ7hGYVVS7EKOI1qSKZgYP+lTA0QLJ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063597;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Date:From:To:Subject:Cc:
	 In-Reply-To:References:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=tGt9kCJHsGA0j1VIdiypFXyBbFxemQed2JJEoAb8gpI=;
	b=I8vaCq+z419PriOEInfS5MI3YPLXZh1Apit/cvFkSZeEu8OlxmDjrY3y64g8ch07kiGh
	 eS3cMfjy9b/kcA9J49Gtjs+a3EQ+AJUHUX0CGsm3bB+DL12fLoCKNMrvPuiGx+FYQAJ/d
	 AsOkzPWvqpK8hnYoPcKAxi3QT331yqkuazwqVee2dy+Lm/i3yf8Ees2MUXGHyYlLFCkiu
	 Y7oabiqCB88S5aAFyS4/HEzvpXOFkYD8CcqcCB/IxEjilScS4pCEoW3uCUGjt7FQANxg0
	 UnDVJ8sGlyAKEC9as8lvN8TK2B3KUXWCc33GUBMESSKVvZPyr5qNWZBo5dROHsmzmgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=e16-tech.com;
	spf=pass smtp.mailfrom=e16-tech.com;
	arc=none smtp.remote-ip=115.124.28.42
Received: from out28-42.mail.aliyun.com (out28-42.mail.aliyun.com [115.124.28.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE098606A6B1
	for <linux-btrfs@vger.kernel.org>; Sat, 12 Dec 2026 08:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE098606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=e16-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e16-tech.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04436532|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0437562-6.28959e-05-0.956181;FP=8431811706415193722|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=wangyugui@e16-tech.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kMB05pD_1797063585;
Received: from 192.168.2.112(mailfrom:wangyugui@e16-tech.com fp:SMTPD_---.kMB05pD_1797063585 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 12 Dec 2026 16:19:46 +0800
Date: Sat, 12 Dec 2026 16:19:48 +0800
From: Wang Yugui <wangyugui@e16-tech.com>
To: Qu Wenruo <wqu@suse.com>
Subject: Re: [PATCH v2 9/9] btrfs: introduce extra limits on btrfs_chunk::stripe_len
Cc: linux-btrfs@vger.kernel.org,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <0d2cdb855f5858b4b0b242853dc7d8acb612ff21.1792553748.git.wqu@suse.com>
References: <cover.1792553748.git.wqu@suse.com> <0d2cdb855f5858b4b0b242853dc7d8acb612ff21.1792553748.git.wqu@suse.com>
Message-Id: <20261212161947.3A65.409509F4@e16-tech.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-Mailer: Becky! ver. 2.85.02 [en]

Hi,

> The new limits are:
> 
> - Stripe_len must be no smaller than sectorsize
>   As sectorsize is still the minimal unit.
> 
> - Stripe_len must be no larger than BTRFS_STRIPE_LEN
>   We still have a lot of things requiring on BTRFS_STRIPE_LEN alignment,
>   e.g. dev extent and chunk allocation.
>   A stripe_len larger than BTRFS_STRIPE_LEN will cause problems for the
>   existing chunk allocator.
> 
> Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
>  fs/btrfs/tree-checker.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
> index 503b6be90dda..61ea8f42c9f2 100644
> --- a/fs/btrfs/tree-checker.c
> +++ b/fs/btrfs/tree-checker.c
> @@ -1044,7 +1044,18 @@ int btrfs_check_chunk_valid(const struct btrfs_fs_info *fs_info,
>  			  logical, length);
>  		return -EUCLEAN;
>  	}
> -	if (unlikely(!is_power_of_2(stripe_len) || stripe_len != BTRFS_STRIPE_LEN)) {
> +
> +	/*
> +	 * For now the "stripe_len != BTRFS_STRIPE_LEN" will cover all cases,
> +	 * but the power_of_2 and stripe_len >= sectorsize and
> +	 * stripe_len <= BTRFS_STRIPE_LEN are the requirements for future
> +	 * stripe_len support.
> +	 *
> +	 * In the future, "stripe_len != BTRFS_STRIPE_LEN" will be removed.
> +	 */
> +	if (unlikely(stripe_len != BTRFS_STRIPE_LEN ||
> +		     !is_power_of_2(stripe_len) || stripe_len < sectorsize ||
> +		     stripe_len > BTRFS_STRIPE_LEN)) {
>  		chunk_err(fs_info, leaf, chunk, logical,
>  			  "invalid chunk stripe length: %llu",
>  			  stripe_len);

Is BTRFS_STRIPE_LEN(SZ_64K) the min value for stripe or the max value for stripe?

for hardware raid, the default stripe size is 64K for SSD, and 256K for HDD in
broadcom raid card.

And we may run btrfs raid0 on hardware RAID56, so we need bigger stripe value?

if we run btrfs raid0 on two HDD RAID6( 8+PQ) with 256K hardware stripe, 
should we use btrfs raid0 stripe size of 256K*8=SZ_2M?

Best Regards
Wang Yugui (wangyugui@e16-tech.com)
2026/12/12

