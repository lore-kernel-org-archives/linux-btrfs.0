Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060598;
	b=TkDa/G0rF6pMBlapiPhY+u+7sxlup4HOFIQrtFQ6QwyoHrrrfvBM7Ks9oCxnVm7zGrqN
	 9BLJLmAU/1ckvIxOx1eVAuRVhM3tUTrI3MBP3B8INjeKDzQU+fc2B2agT/gNRXc3VmT+G
	 yxzQmu6aciIIzLB9CyYqUBzS+P9OT2MsQjoZWk+JIKtqKffGTtri9l17erm1n+oivZ/bI
	 YsVWaS4Of3zJ9OCCQeqH2NfDRkP9s7BetFp2+DCkhiBAwlYZMU6DhWNqzScnuCrTETalZ
	 xAwF7gvUnVnxfYUo+sT1S+7sq4//l7j9Qj9HbfAV0531sVMP1iTbWIlQIriVU00gXRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vBkm55aj9bYwvuZY/d2jhon+ewaWP3VSjX+epTvsO1M=;
	b=4AbHT1RlTSDVpbkcqXaDJX/3LYQwI3VZ72LK4yFppynM7+pIivLQvFSRoWsT8+WOZMlG
	 DG8VcrVOED5odWlh1K77xwsF2cPHE/j9pdvkob3mq00Z2339qOLbibcEd2US2mCHzeG5c
	 ZPFRyRgunWk1DBI1AOkehCW4hd2SiS/nUZWNzhTOtfnHYAWiu/gSdJQmSm/6eRCUO3eSh
	 +qGzOGI/XnUM0hWeMRAkPBspb7ObsW0mPB4ywz1JzA2zG76TD01IleqlIBdYJqhtH3Lkr
	 pSsNq+7Ur3lFtHHIPfkzz1HRVA8aEbDiHSRbZw9r+P0ZBb8LTSNsFkruqqhe9twGP+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BzszWQji;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE70E606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 21:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE70E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BzszWQji
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so21205545e9.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 13:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798060596; x=1798665396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vBkm55aj9bYwvuZY/d2jhon+ewaWP3VSjX+epTvsO1M=;
        b=BzszWQji23Q5/OFmwPQN/StKfvkkY91FWtQONIUavNF6s1zYl6xtzuxTRB1hhJauTW
         gJvkXuRJbdV+eicqhGtFVvtvwDQBStaUsVDVTEfXNBv1oDeAkrXLL1ko402Nes3ACBf9
         EY6SvhQdC1V32cx3o59Hbih7ObXQgdu4V9GG9Yz7Tfyg7vDBx9Z1a2AoDbe8IDlGr7Rq
         VFd41/R+U9oOnrKIvXEVFWHhAhx9tY/HAYgOUoONrQhCbBqu0Z2iXeFrvEwJFLYnvZKL
         SFamraD4v6jzAt/K38Z35M4Gk7o4Dh7VaCdnKimPVnGWRVyLjwa3frxoxVResD09bE2z
         z4TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060596; x=1798665396;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vBkm55aj9bYwvuZY/d2jhon+ewaWP3VSjX+epTvsO1M=;
        b=UOMavxxwEKY62HK9VeR5W750zheqXqpYZ/grp1/5fWr2ApoPjp9ZR2YX1K8mm+CtiB
         AwTYHAybHz7K9hCaL9m56LdaGsl2TiPuBu03pKlzcBeHhHl2gMSDVVnzYCn574oe9Bd7
         0lO2qnlQACBaw4vLEZ1zdUXIwQk31iZCySo+YSr23haiMp79ZjfURe4xn/hqLMSs8iHq
         H/3CGOWAPNVvQ/q/zmIldjAcQ7EzahI7oEQuW7yNOPd5wqv+cnvbJwOexH8xrb5kOLJR
         hQ6VjwXFkLU436IK5d23cgMXSQBhu8sMv8evtK4xTtrQsMBH0PnSxhJQ2WOs2IKdpFx6
         01+g==
X-Forwarded-Encrypted: i=1; AL+hErHNY4fPfaLY/S5oQdCO1PR7LBPpMudowuI6IkQ7ngtro9+NsRzUyYbHO0di1KH4j18u4ltUtgKi57r3tg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXLZXqwR1fS/O+nNDVjh18OfjGoXXmy6e4KH1DmGwFvE76Vm9i
	keL94tm/4cfVJ6iH2Y/WYu4aWJmK4phuRNuVtTksuBjIgSW6wQmW5ZUDHVhBlFQe+V0=
X-Gm-Gg: AZFdTZftxWMc2fZ5e/EBrUW0gkAnfObHJdzkB+xjuRxMh1OXWa6vZ/RbQGp4zDOrGgo
	ygRXIaHzhpu3ujQqZVbQm2HRWN+svTx1gXjf/ZljP8kciwQqpltitcnbjE1vy9Ngf2bHi/6yvjj
	P5mEqhwg1bRN5gh2jPvi6yZDoX+azG3xhv7Xu1vnPv5/YORkLPsZzY7EGxM/WL2D6BQykjIdc6I
	GDibXnFS6KXGrb3Js9rN0YQ1jJ84Hh9GzoyiOQNTNsgpjmW1/PJbX2adsgqO6n+jjCrwN5C7Z7B
	aZ0cTHD3gETGrBSbnfnzG3+L2o946K7LLohJy2HWruZ7xzz/rsHTsTH2oFdDLA7vX32QkMyMFbO
	n0PvxdLjOIt+DGef5XQ/QjnhhraFHSytAn+pIjnXW8x+95yBdk4TI5bFwN6LUEhBPyfcLnR9geY
	PkPd+nufzUxC+/Nuf4PznkhI0Nk972Dx2Sd1j+WXxZ+VcgbOY3hm5Q9bzjJoF5Tde7nLVpKuUnm
	KV5j7kfsIFi9qKuGrfyD49IvHh5xKUVgrYJNZWlpWTKmbAYeN2y/EQvk/Q+I0dbViR9ebLvjJtz
	4t2XuindvhU93BJl9HpEUmUUwnCcPT/k9yJj5dV/Cy4=
X-Received: by 2002:a05:600c:42d1:b0:4bd:b781:bde9 with SMTP id 5b1f17b1804b1-4bdccf5d10dmr106292295e9.13.1798060595818;
        Wed, 23 Dec 2026 13:16:35 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm94534865ad.49.2026.12.23.13.16.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 13:16:34 -0800 (PST)
Message-ID: <0a138e77-d897-44f3-83fa-2e78118bc2b7@suse.com>
Date: Thu, 24 Dec 2026 07:46:29 +1030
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
Subject: Re: [PATCH v2] btrfs: balance: fix single-value limit filter skipping
 eligible chunks
To: Teng Liu <27rabbitlt@gmail.com>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
References: <20261222141609.288577-1-27rabbitlt@gmail.com>
 <20261223133245.412104-1-27rabbitlt@gmail.com>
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
In-Reply-To: <20261223133245.412104-1-27rabbitlt@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/24 00:02, Teng Liu 写道:
> The btrfs-balance(8) manual documents limit=N as equivalent to
> limit=..N.  With fewer matching chunks than N, the two forms can
> produce different results.
> 
> An AI assistant identified this mismatch during source review and
> helped draft the fix and reproducer. The reproducer was verified on
> Linux 7.3.9 in QEMU.
> 
> The balance limit filter supports two forms sharing the same u64:
> 
> 	union {
> 		__u64 limit;
> 		struct {
> 			__u32 limit_min;
> 			__u32 limit_max;
> 		};
> 	};
> 
> with BTRFS_BALANCE_ARGS_LIMIT selecting the single-value form and
> BTRFS_BALANCE_ARGS_LIMIT_RANGE the range form.
> 
> During the second pass of __btrfs_balance(), the limit_min filter is
> applied unconditionally under the assumption that limit_min is 0 unless
> the range form is used.  That assumption is wrong: on little-endian
> machines limit_min aliases the lower 32 bits of limit, which
> should_balance_chunk() decrements for every chunk that passes the other
> filters.
> 
> For example, with -dlimit=10 and a filesystem having a single eligible
> data chunk:
> 
> 1. The first pass counts one matching chunk;
> 2. The original limit is restored before the second pass;
> 3. should_balance_chunk() decrements limit from 10 to 9;
> 4. Reading limit_min yields 9;
> 5. The check count_data < bctl->data.limit_min evaluates 1 < 9;
> 6. The chunk is skipped and balance returns success without
>     relocating anything.
> 
> Run the following as root.  Each limit form gets a fresh filesystem
> containing one data chunk:
> 
>    work=$(mktemp -d)
>    mnt="$work/mnt"
>    mkdir "$mnt"
>    for limit in 10 ..10; do
>        img="$work/data-$limit.img"
>        truncate -s 2G "$img"
>        mkfs.btrfs -q -d single -m dup "$img"
>        mount -t btrfs -o loop "$img" "$mnt"
>        dd if=/dev/zero of="$mnt/file" bs=1M count=1 conv=fsync
>        filters="profiles=single,convert=dup,limit=$limit"
>        btrfs balance start "-d$filters" "$mnt"
>        btrfs filesystem df "$mnt" | grep '^Data,'
>        umount "$mnt"
>        rm "$img"
>    done
>    rmdir "$mnt" "$work"
> 
> On an affected kernel, limit=10 relocates 0 out of 3 chunks and leaves
> Data, single, while limit=..10 relocates 1 out of 3 chunks and changes
> the data profile to DUP.  Both runs have one eligible data chunk.
> 
> Use a helper to check limit_min only for range filters, and handle
> data, metadata and system chunks in separate checks.
> 
> Fixes: 12907fc79818 ("btrfs: extend balance filter limit to take minimum and maximum")
> Signed-off-by: Teng Liu <27rabbitlt@gmail.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
> Changes in v2:
> - Use a helper and separate checks for data, metadata and system chunks,
>    as suggested by Qu Wenruo.
> - Regenerate the patch from the commit to correct the malformed v1 hunk.
> 
>   fs/btrfs/volumes.c | 33 +++++++++++++++++++++++----------
>   1 file changed, 23 insertions(+), 10 deletions(-)
> 
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index 4cd9033320f7..64faa5418532 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -4384,6 +4384,16 @@ static int balance_remap_chunks(struct btrfs_fs_info *fs_info, struct btrfs_path
>   	return ret;
>   }
>   
> +static bool chunk_limit_min_filter(const struct btrfs_balance_args *bargs, u32 count)
> +{
> +	/*
> +	 * The single-value limit shares storage with limit_min, so only the
> +	 * range filter has a meaningful minimum.
> +	 */
> +	return (bargs->flags & BTRFS_BALANCE_ARGS_LIMIT_RANGE) &&
> +	       count < bargs->limit_min;
> +}
> +
>   static int __btrfs_balance(struct btrfs_fs_info *fs_info)
>   {
>   	struct btrfs_balance_control *bctl = fs_info->balance_ctl;
> @@ -4524,16 +4534,19 @@ static int __btrfs_balance(struct btrfs_fs_info *fs_info)
>   			goto loop;
>   		}
>   
> -		/*
> -		 * Apply limit_min filter, no need to check if the LIMITS
> -		 * filter is used, limit_min is 0 by default
> -		 */
> -		if (((chunk_type & BTRFS_BLOCK_GROUP_DATA) &&
> -					count_data < bctl->data.limit_min)
> -				|| ((chunk_type & BTRFS_BLOCK_GROUP_METADATA) &&
> -					count_meta < bctl->meta.limit_min)
> -				|| ((chunk_type & BTRFS_BLOCK_GROUP_SYSTEM) &&
> -					count_sys < bctl->sys.limit_min)) {
> +		/* Apply limit_min filter for each type */
> +		if ((chunk_type & BTRFS_BLOCK_GROUP_DATA) &&
> +		    chunk_limit_min_filter(&bctl->data, count_data)) {
> +			mutex_unlock(&fs_info->reclaim_bgs_lock);
> +			goto loop;
> +		}
> +		if ((chunk_type & BTRFS_BLOCK_GROUP_METADATA) &&
> +		    chunk_limit_min_filter(&bctl->meta, count_meta)) {
> +			mutex_unlock(&fs_info->reclaim_bgs_lock);
> +			goto loop;
> +		}
> +		if ((chunk_type & BTRFS_BLOCK_GROUP_SYSTEM) &&
> +		    chunk_limit_min_filter(&bctl->sys, count_sys)) {
>   			mutex_unlock(&fs_info->reclaim_bgs_lock);
>   			goto loop;
>   		}

