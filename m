Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279866;
	b=zYvVw75Tm3T5Ue7aA8Fe5L5zzAStbnTCaLGoCMaHFroy8zUmgG17P04D6xAPL8UBlRhO
	 +XxUVJl2jImFcSXgMFLJwXjyZwyrDO0inzM1Z+GurjbBQsRWRdsJA+2U2cbwebt+Pi7Nj
	 6ibtKGQfVHmbunQ6/r2SGuvXh1TIw9MWYwgPP0kNrTfeVm2Kc2Yoe9HiUC6nXCjgyyiwd
	 QuMHNzZrDJ1LOXQ2EPvE91Ror4XXDssQj6+VfHYOx0zfB4yGiAvozett78hqqX5fdZ5dA
	 qXl8AYDKIoXX9cJfDgwuxMf5hfVqQK8TlYLy1PZVZHGaCplpNhmrjeHAUDKpZ2z1pIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K8bNP66nGFS/YRzmIUgYHpef2UmnqAE56xUgsQiYwHs=;
	b=2cYmKmf8OYSFnRNYwTczQlxiUxK2E2joDzweZMOFtDqX5g3q4nnwnDnF7DRbI1spNXEQ
	 lN8v0kJCQnQ9iL0T8mz3PYA0EOY0n2D4+a7lI8EcidLNsOA/gEZBC5C83CyLHlqxRHMD4
	 QQbDw8r+7hXnyCd2npAsZhke73ajxHC1dhcI/Te+P9xme02eNYYkA1VIBJBEOQLaFUaKN
	 14gSgtRiSXdvE14qQAG1TinOXiU2BmBEOi0Pkz6KrDSN6KuDf39rD1H0leE4MWZ4eYckS
	 7giyquJYtsu9iskmqbxCvsRxu9XShzA94lMUiSlGavbM6yFj5LKIR2Ok12v/ztMBBNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EYp7j8ea;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEA7606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 20:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FEA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EYp7j8ea
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so350945e9.3
        for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 12:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797279865; x=1797884665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K8bNP66nGFS/YRzmIUgYHpef2UmnqAE56xUgsQiYwHs=;
        b=EYp7j8eaPh5y6qBUZqbL8GuJoej8y8r5sj2H085cVVMFzgSQFRmTPh4rtD+4hatCh5
         volHZ1gWrLcpPwHUMlNc6stDpXcdGacT77YAF2wU6hkiK+B+Y3vWkwTZKkJyFoXtVtFw
         p3o9w1d1N7LLJnSvSnTWrqcJZlecxWbEsqrZu3S6DrcYNncav8nbvDtc/H9HJneqdfrY
         dmh9WQ0b/TDfD6RjBeI9zs8vX9AasmrJBtD95ieH1rJDcIWudlZhkIiZaIQawL1taNtQ
         4ubEpsLOEFLArk70tqlrf9S2RBhmTJWjPJC3vxXjfrfuyEXgEiRZFr3k0PpNWgUxpY8B
         3Blw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279865; x=1797884665;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8bNP66nGFS/YRzmIUgYHpef2UmnqAE56xUgsQiYwHs=;
        b=zHjmWdUbJMZIwbwSqufTl8Jrk2WNyoWyZqjoSPaNFlfl1KXlFkGKhFN3fFQkXnh7VW
         9BpzoCy6zmkLspBc4zHy/EoCtlRkT4S4ugs1V+IhtTXk4vzdktWUOA5jKZknbNm8TQ6g
         jako+8ElN+Do5XUQVejV8bF/81xUdAwqGfTqTkZ7hXzCO46q3f03oHJiRm7jmXfbYROC
         QYCzS7q/HH5PL1JzSotbSuYxa1r1s/o9axpnV8uGt5kst1w4Y3QWerC6T5tCOCMUBAdL
         AZOS90BUratYIbgIDtlE8Imnj2HZ0pOvejVUpttAzefck6UmmmWczHjQtK57TYVZWGNH
         6fDw==
X-Forwarded-Encrypted: i=1; AL+hErFEoGRY7STjhnh3TMHxzD0br2jHxEkT1bWSGyxCx6dXrxhPk7tYY3OZ9bGiWm2kk27aCknGkg2tCe9LoQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/gnVARtqfIEGVKZM4FX2hL1QhVxsXD/OuCyqb3JR1JSLBJr0z8
	PzvO58HXsWLmcsVLIqxcNBVCRC5raqJ0JIaMOZP1KTJZrQIMwZmd7kGa4uh3KEvmb4kuOZdCX0k
	VIq0pgfdbeQ==
X-Gm-Gg: AZFdTZfP39KHyXbm2d1zTp4wug3VN9Xa6L/fj+bPqbHe/EzmakS74FY/414fn4nvJP3
	8WGs4w2XUhpDW6+wBOZTWpvQNhimJk/as7VQngEeMNYtjp5BVw0KsKvZB0E/iE653qatfpMFsTg
	fEW0HEh2617q/2lBdshIvm4ma7S8RIjwN287slTc5VwWzPEhDaQW93GU+Iw/J8ao//i6rueoq1s
	HtlRhudGIsmduJJW3gd65Tc1fl5efuuM6dwVBpFLec2XvZf7sbcDEVvrM3sqFzVEGp2l1mC9GzS
	tF03LQxB0VB5aHGfupPCKQgt3//uW6Qa2VPj9XigunA6COHmYUzEy46+945kz6FhNw3Fp4KK4I1
	sUKALsmsHZmHl10xNBe+T6Sbbo496kGZ0hHrqmJcZSmq1ndQ2S/l2ELVFQ49jHnQ4p6QrR0EFLP
	NqAY6wPnSBw42jn0rlHsi5/HhECi1x1GKQH6RKncA3JT7WKZWLWGSEBGtDI7hD5uKxyLddcyU5F
	5T/XXHqa6EH8oXbLp2gJo52uZ1sAlv/Ps5IatB4LrBbmmPAuB1tU7kMXZtegC/w1rZRfHR8isp1
	LxHMxNnEpcMJwIEyKwkD2w==
X-Received: by 2002:a05:600c:414c:b0:4bc:3399:c9bb with SMTP id 5b1f17b1804b1-4bc368765fdmr101839195e9.14.1797279864753;
        Mon, 14 Dec 2026 12:24:24 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm27377454eec.20.2026.12.14.12.24.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:24:23 -0800 (PST)
Message-ID: <c3d464e9-1f91-4722-973e-c4dacf47c9e9@suse.com>
Date: Tue, 15 Dec 2026 06:54:20 +1030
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
Subject: Re: [PATCH v2] btrfs: clear eb writeback flag before writeback tag in
 the buffer_tree
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <f72d442b1dbd12dbeed6ec51873b1fbe6b77e201.1797276428.git.fdmanana@suse.com>
 <d9dc7f323f4f02f03c693bd79afb8f58ef0ef4dd.1797278749.git.fdmanana@suse.com>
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
In-Reply-To: <d9dc7f323f4f02f03c693bd79afb8f58ef0ef4dd.1797278749.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/15 06:37, fdmanana@kernel.org 写道:
> From: Filipe Manana <fdmanana@suse.com>
> 
> We have the following race:
> 
>    Task A (fs_info->endio_meta_workers)       Task B (close_ctree)
>    ---------------------------                --------------------
>    end_bbio_meta_write()
>      for each folio in eb:
>        btrfs_meta_folio_clear_writeback()
>      buffer_tree_clear_mark(eb,
>        PAGECACHE_TAG_WRITEBACK)
>                                               btrfs_commit_super()
>                                                 btrfs_commit_transaction()
>                                                   btrfs_btree_wait_writeback_range()
>                                                     -> PAGECACHE_TAG_WRITEBACK is
>                                                        clear, misses eb
>                                               invalidate_and_check_btree_folios()
>                                                 invalidate_inode_pages2()
>                                                   folio_wait_writeback() -> no-op
>                                                   try_release_extent_buffer()
>                                                     -> EXTENT_BUFFER_WRITEBACK is
>                                                        still set, returns 0 (-EBUSY)
>                                                 xa_for_each(&fs_info->buffer_tree)
>                                                   -> extent_buffer_under_io(eb) is
>                                                      true -> btrfs_warn() and
>                                                      WARN_ON_ONCE()
>      clear_and_wake_up_bit(
>        EXTENT_BUFFER_WRITEBACK, &eb->bflags)
> 
> Fix this by chaning end_bbio_meta_write() to clear EXTENT_BUFFER_WRITEBACK
> from the eb right before clearing PAGECACHE_TAG_WRITEBACK from buffer_tree
> and do both operations while holding the fs_info->buffer_tree lock.
> 
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Link: https://lore.kernel.org/linux-btrfs/20261213062324.3679300-1-cucdylandeng@gmail.com/
> Fixes: 4bc0a3cb75c2 ("btrfs: set DIRTY and WRITEBACK tags on the buffer_tree")
> Signed-off-by: Filipe Manana <fdmanana@suse.com>
> ---
> 
> V2: Add Fixes tag and address performance problems leading to lock
>      contention due to doing the wakeup while holding the xarray's
>      spinlock and extending the window with IRQs disabled (Sashiko).

Personally speaking I'm fine with the v1 version, which looks a little 
simpler.

The split clear and wakup is never utilized inside btrfs, so this is the 
first one doing this.

Anyway, looks good to me.

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu
> 
>   fs/btrfs/extent_io.c | 37 +++++++++++++++++++++++++++++++++++--
>   1 file changed, 35 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index 47b7d80b880e..37ef5aa3d78e 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -2389,6 +2389,9 @@ static struct extent_buffer *find_extent_buffer_nolock(
>   static void end_bbio_meta_write(struct btrfs_bio *bbio)
>   {
>   	struct extent_buffer *eb = bbio->private;
> +	struct btrfs_fs_info *fs_info = eb->fs_info;
> +	XA_STATE(xas, &fs_info->buffer_tree, eb->start >> fs_info->nodesize_bits);
> +	unsigned long flags;
>   
>   	if (bbio->bio.bi_status != BLK_STS_OK)
>   		set_btree_ioerr(eb);
> @@ -2401,8 +2404,38 @@ static void end_bbio_meta_write(struct btrfs_bio *bbio)
>   	for (int i = 0; i < num_extent_folios(eb); i++)
>   		btrfs_meta_folio_clear_writeback(eb->folios[i], eb);
>   
> -	buffer_tree_clear_mark(eb, PAGECACHE_TAG_WRITEBACK);
> -	clear_and_wake_up_bit(EXTENT_BUFFER_WRITEBACK, &eb->bflags);
> +	/*
> +	 * Clear EXTENT_BUFFER_WRITEBACK before PAGECACHE_TAG_WRITEBACK while
> +	 * holding the buffer_tree lock:
> +	 *
> +	 * 1) btrfs_btree_wait_writeback_range() scans buffer_tree by
> +	 *    PAGECACHE_TAG_WRITEBACK under RCU. Clearing the flag (with
> +	 *    smp_mb__after_atomic()) before clearing the xarray mark ensures a
> +	 *    waiter that misses @eb in buffer_tree always sees
> +	 *    EXTENT_BUFFER_WRITEBACK already cleared.
> +	 *
> +	 * 2) Holding the xarray lock prevents release_extent_buffer() from
> +	 *    erasing @eb and prevents lock_extent_buffer_for_io() from setting
> +	 *    PAGECACHE_TAG_WRITEBACK for a new writeback before we clear the
> +	 *    old mark.
> +	 *
> +	 * 3) Do wake_up_bit() after dropping the xarray lock to avoid extending
> +	 *    the time with IRQs disabled and nesting waitqueue/scheduler locks
> +	 *    inside the buffer_tree's lock. Wrap in rcu_read_lock() so that @eb
> +	 *    (freed via call_rcu() in release_extent_buffer()) cannot be freed
> +	 *    and reused before wake_up_bit() finishes.
> +	 */
> +	rcu_read_lock();
> +	xas_lock_irqsave(&xas, flags);
> +	xas_load(&xas);
> +	clear_bit_unlock(EXTENT_BUFFER_WRITEBACK, &eb->bflags);
> +	smp_mb__after_atomic();
> +	xas_clear_mark(&xas, PAGECACHE_TAG_WRITEBACK);
> +	xas_unlock_irqrestore(&xas, flags);
> +
> +	wake_up_bit(&eb->bflags, EXTENT_BUFFER_WRITEBACK);
> +	rcu_read_unlock();
> +
>   	bio_put(&bbio->bio);
>   }
>   

