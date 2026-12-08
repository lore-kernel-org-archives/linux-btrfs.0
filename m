Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704629;
	b=zdn/IzlTeKE8PpMJntP3GX2uBcsr3zf2NUsvVfCkDOWQ8cH7umq8/KIAOub6E7w4y6e1
	 NFJHBptB8HduJk6KNDCJE8GaI8gUkjlnO957Ahi/q3T8b8es0Bsn4h9kgfhVkGCPMwacd
	 Lw7eJmk0ruFwc7/h2RQPyFNpqrn2XIm/J4xGBD8fzw1Kvu/2akIAqkvPEh0oMJ/13LUs2
	 MHnXV4OQrvFaH531sgsNRTJCMVgBpUNJYNB1NNNIhtJbXakT+bl+DSK9G8F7AyQIwUVNY
	 ADx8IyRTtN+/32LRS6ydstFFWFWsxqkRX6LTfo1GtHIyhvN1O85/hvLgCsZ7wbH8Erw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WC7PG1UlnlfbUmkhcLRA6J1q8F7qvfph8ESTWf1r5fU=;
	b=ljSCoSk+JynDRWoVYiR9dajM1IE2Se3hWFFzDErg6CZlI9uQrd1J6miCS9sOr0/tcLrF
	 /qPVNnZENdZSTRlgEU9nP3N9tYOeZYwKpjTs6OEPQd45DNAZznCwPztLsiQi7iWZd/YTZ
	 F5XfJ2JKvtcX0jlFddru9xi+FKOKk9pVPHl/ZRxtX0DcpfFjvfVP5sJie0Cso3+19PAOn
	 OSnaO9EEHwgIwztxXG5aseK7W53qXVzgP995PGNWKpmE8HCSp+VxU8l3BKbJ826LXE1Uk
	 0RrEAZrVSsE3WyY6IAOM7i/R2unKx/I5JmvOfj9BtmrqKx4Z4zFSDNVQZOZQ5yI5eUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FQm2hDKO;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C114A606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 04:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C114A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FQm2hDKO
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55435ba668so72668466b.0
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 20:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796704627; x=1797309427; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WC7PG1UlnlfbUmkhcLRA6J1q8F7qvfph8ESTWf1r5fU=;
        b=FQm2hDKO7sfPLLhvwgFjc1opp2yNrI9yk8/6XpTewKULMhd4c/2HDqdG/6JcgDAk0N
         9aMMGmXGrFGtap8kCZHvicHCFBLyhr1kwGPilmNS9qwQnSHdECfasVNDs0MUn1z0lAHa
         eZpEdfR3BUdo75CXUvCb+nATmNOnNe7heZ8kroJrw4kEtJpqM+oNnChODuywc4LRte5i
         TXLB+ELUFDQmB5QUlamR999KYO+H6htl/td154xyFq/ecuX9BIh3F43lhdJQo7n/htt9
         Xiv3//TPVxzflAf5jeIE8wAspvpCiDPKYZHRf6UxhqNHNK6YRsumCeNZdnmYazaUVHgt
         VBAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704627; x=1797309427;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WC7PG1UlnlfbUmkhcLRA6J1q8F7qvfph8ESTWf1r5fU=;
        b=VYR0WRgIjwh8Z2U3enZpMMFMnE+T//R46xN78tcf5vLyQheiLbM+pA3m8eE6nGjf8w
         i+u+NBi4ovMckcWXc0wfBPEm4bW7zlydZFs9GdIsWScEYNjsjDvPtJeasx6cyrgXBZQw
         NK50VcWM5rzt4/JLkSpJd35kRUe7kSKyku5SOEc7AZnAVMEShPgzmFwSePYrFsLLfQC/
         KocWzE53d/GF3pKBwFkGCH3ifJGCnDpOnwhpp7N9oxvbQpuSc5VdgjaBNMylPtW+j9UV
         5pivEQW7v5q4GM2WY5UVml4ppTkhrB7hBtHEEcHKCvdvH+aYy+Jm0dywRtggjC4blvcO
         1rGg==
X-Gm-Message-State: APuU4Z8OUpqxm9B3QuBtSSX3k722UYw+O6HOiZv+CTOAw6kjgAE4KOB8
	8+A63iTxMSki4HtQcVsc8+YiaeGtWnGV7SDiEk8KbtEOVk2nS//a7JxHgVGfHwOMNzkRHiiiApe
	QM3zkQwxGsg==
X-Gm-Gg: AZFdTZcV2T9bvpdpwxg5Nk9UiXQh4QDRrJEJr1GNgdWontTJHj7wR5kIWX3lJkgIrpf
	ij9nsqKxY+FUmvD+65HTfZcmurHPkBxZ3lE7bSEH8P5QsyNphmIFS7TMN8HNniRw1OBGd9WhaCl
	ioHZfOqmtc0GVXD7yti+YbUbEk9Ug2QI4RXh0J9Sr4ZCjI3mlkjCZQ+7qGuFicbTHUZvOp6iC9A
	0w7dDYPI1qqDpN4afPFF3JpWLd0OzFuo0ARAuHj60r3LIPAsDPjQ9Yl4b/Gxet4gij/lYGvjwWr
	gAiDiWDJ2a7zaPR75jDWRbYfT1RRen6A3rgmMwbW/qRvkSLezkP7csKGnt0uaOv5RDoGJ0mqzid
	HPUl0bGshhwvqtrk99pYPNuFrSnTGE1wW6lRiPPpByR6p7TuPzspuFwKqvf6YNB/I7PgLYQNpf7
	cSU+LL8pLne1LxnATK3ErnOMa8tIo0zG3XzbedUJJ3jaztbXxt4cH4qoKMdAUmzRWHkYkI4JPmF
	izVcqJmbsadnQ6UNWODoPQ7/Hux339JXLzNf1tyaeTJGYTRqUvvATar2pnlkks5qMbgS8nQ7yj0
	03P5eYHSkNPXOGt2ipl0
X-Received: by 2002:a17:907:94c7:b0:c55:5645:dd03 with SMTP id a640c23a62f3a-c555645df56mr325221666b.37.1796704626959;
        Mon, 07 Dec 2026 20:37:06 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7961aa5sm59469435ad.61.2026.12.07.20.37.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:37:05 -0800 (PST)
Message-ID: <d7eeaa5e-08b8-4b13-a2a0-a7ef3ef376db@suse.com>
Date: Tue, 8 Dec 2026 15:07:00 +1030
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
Subject: Re: [PATCH v2] btrfs: tree-checker: ensure chunk stripes layout
 matches the profile
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Piyus Kedia <piyus@iiitd.ac.in>
References: <06241ebabae1513e11304ed0f4f1c5f191dea5f9.1796693183.git.wqu@suse.com>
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
In-Reply-To: <06241ebabae1513e11304ed0f4f1c5f191dea5f9.1796693183.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/8 11:56, Qu Wenruo 写道:
> For multi-stripe profiles (everything other than SINGLE), they all have
> some requirements on where the stripe can land:
> 
> - For DUP, all stripes should be on the same device
> 
> - For RAID*, all stripes should be on different devices
> 
> Add such check to tree-checker, so that we can reject stupid chunk
> layout, e.g. RAID1C3 with all stripes on the same device.
> 
> Reported-by: Piyus Kedia <piyus@iiitd.ac.in>
> Link: https://lore.kernel.org/linux-btrfs/20261207140632.2586581-1-piyus@iiitd.ac.in/
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
> Changelog:
> v2:
> - Fix the condition before calling valid_stripes()
>    As partially remapped chunks can still have stripes, but will skip the
>    valid_stripes() checks.
> 
>    Change the check to "num_stripes" so that partially remapped chunks
>    will still go through the devid checks.
> ---
>   fs/btrfs/accessors.h    |  4 ++--
>   fs/btrfs/tree-checker.c | 47 +++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 49 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/btrfs/accessors.h b/fs/btrfs/accessors.h
> index 8938357fcb40..4f35c46bf1a1 100644
> --- a/fs/btrfs/accessors.h
> +++ b/fs/btrfs/accessors.h
> @@ -187,7 +187,7 @@ BTRFS_SETGET_STACK_FUNCS(stack_chunk_sub_stripes, struct btrfs_chunk,
>   BTRFS_SETGET_STACK_FUNCS(stack_stripe_devid, struct btrfs_stripe, devid, 64);
>   BTRFS_SETGET_STACK_FUNCS(stack_stripe_offset, struct btrfs_stripe, offset, 64);
>   
> -static inline struct btrfs_stripe *btrfs_stripe_nr(struct btrfs_chunk *c, int nr)
> +static inline struct btrfs_stripe *btrfs_stripe_nr(const struct btrfs_chunk *c, int nr)
>   {
>   	unsigned long offset = (unsigned long)c;
>   
> @@ -215,7 +215,7 @@ static inline void btrfs_set_stripe_offset_nr(struct extent_buffer *eb,
>   }
>   
>   static inline u64 btrfs_stripe_devid_nr(const struct extent_buffer *eb,
> -					 struct btrfs_chunk *c, int nr)
> +					const struct btrfs_chunk *c, int nr)
>   {
>   	return btrfs_stripe_devid(eb, btrfs_stripe_nr(c, nr));
>   }
> diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
> index 89eaf7e724a5..eee3c089129d 100644
> --- a/fs/btrfs/tree-checker.c
> +++ b/fs/btrfs/tree-checker.c
> @@ -956,6 +956,48 @@ static bool valid_stripe_count(u64 profile, u16 num_stripes, u16 sub_stripes)
>   	}
>   }
>   
> +static u64 get_stripe_devid(const struct extent_buffer *leaf,
> +			    const struct btrfs_chunk *chunk,
> +			    u16 stripe_nr)
> +{
> +	if (leaf)
> +		return btrfs_stripe_devid_nr(leaf, chunk, stripe_nr);
> +	return btrfs_stack_stripe_devid(btrfs_stripe_nr(chunk, stripe_nr));
> +}
> +
> +static bool valid_stripes(const struct extent_buffer *leaf,
> +			  const struct btrfs_chunk *chunk,
> +			  u64 type, u16 num_stripes)
> +{
> +	/* Dup stripes should be on the same device. */
> +	if (type & BTRFS_BLOCK_GROUP_DUP)
> +		return get_stripe_devid(leaf, chunk, 0) ==
> +		       get_stripe_devid(leaf, chunk, 1);

Sashiko had a comment on that for partially remapped DUP, the stripe 
number check is bypassed thus we can have a partially remapped DUP with 
more than 2 stripes.

This is an existing problem, not introduced by this commit.

Ignore it.

> +
> +	/*
> +	 * Other multi-device raid profiles should all have their stripes
> +	 * on different devices.
> +	 */
> +	if (type & (BTRFS_BLOCK_GROUP_RAID0 |
> +		    BTRFS_BLOCK_GROUP_RAID56_MASK |
> +		    BTRFS_BLOCK_GROUP_RAID1_MASK |
> +		    BTRFS_BLOCK_GROUP_RAID10)) {
> +		for (int cur = 0; cur < num_stripes; cur++) {
> +			const u64 cur_devid =
> +				get_stripe_devid(leaf, chunk, cur);
> +
> +			for (int prev = 0; prev < cur; prev++) {
> +				const u64 prev_devid =
> +					get_stripe_devid(leaf, chunk, prev);
> +
> +				if (prev_devid == cur_devid)
> +					return false;
> +			}
> +		}
> +	}
> +	return true;
> +}
> +
>   /*
>    * The common chunk check which could also work on super block sys chunk array.
>    *
> @@ -1143,6 +1185,11 @@ int btrfs_check_chunk_valid(const struct btrfs_fs_info *fs_info,
>   			type & BTRFS_BLOCK_GROUP_PROFILE_MASK);
>   		return -EUCLEAN;
>   	}
> +	if (unlikely(num_stripes && !valid_stripes(leaf, chunk, type, num_stripes))) {
> +		chunk_err(fs_info, leaf, chunk, logical,
> +			  "invalid stripe(s) found for type 0x%llx", type);
> +		return -EUCLEAN;
> +	}
>   
>   	return 0;
>   }

