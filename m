Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972858;
	b=1RAZEs5/E2g1I7hAxfMxF0NPZyvy54rzrnjPnUWIZs+j0sB3CpnuNeF7MYdyHZqSkhtd
	 ibDLwM6n9vE68sXbeDKTqIXw46iz1CJdF66Q9IczzIXI0fPAKL/pQxNmxs+5zyqhX0WXT
	 0ghc3007Z/gS25whgAwCtmaKaLs/36Rkq07IxbLFwoKXuEFQOxX5OnnZHHaOYCMlV87ne
	 kiy9/lPHD+iE748q4OPi7PYUjPGUe5WQ7SA95xQBq85PyQUFfM5xc9VPlMDFp31IjRJUQ
	 lI/yrIPtPu6NmJzTIO+EnugpvWltbu5JLOxZYRy1G416oTMEvfvQmS9XCEvpMcswYYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QcQNDgsVlJyM399rp2psVepiNpzjltmXZmwadXwsPig=;
	b=XM5rApkQcfHEG2PZ1Vvl3VsRVEjoZOd1RpsLCvcOPMCWepIwdf9Ra1Fm7Y9VmLvd8pq6
	 aQM0PsaJ01AA9KsLcLc7W7Dg6WtHEx76brfcxwZIqFs69U7yA/1so9mfo7gqwO4872xsW
	 +Alg5KYPcVOFflPmvhDKWJ8XkhWPM0D5aXUmQGGD7+JfSzH2LHs61/O+IjHP8B81yfEjW
	 5hwy+swb9sk3Lfz6KaTi/D4L3nPuy+GT/JiSFH+CQXLwh7ImG96zNqsSj12xS96S+ld8/
	 9zAl7TEIC0a8pNUOdD84sk/aexj4U7SwTBmxxJ7X4bnVQCJf6ZwWF69sl/qBcGrX2wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=M9wcHdjz;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50580606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 20:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50580606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=M9wcHdjz
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so9140945e9.2
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 12:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797972857; x=1798577657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QcQNDgsVlJyM399rp2psVepiNpzjltmXZmwadXwsPig=;
        b=M9wcHdjzClMaDdEl5ZBe150k6FI7J5VVsMkfdK9gCDzE77jVWnV1TQcYbf4s4tdL/Z
         pFrBjDPHy82lL5mPwmM1qkH8Vn6/0BZwADD6vXiu6OOJTO0L8oMVytFTqKEpJ6h/B3tc
         yBm7QeLasVYEe8Kikn00G/qOPnJCouqscn3QcgRPqDVmfzUErOstbQY0A0Z/i3W+U9bv
         t5sene2F0K8/F8w4kkNrGIPDD+V/J7aDt6xzNwHEXYXUeqNJEM9abcd6+FOA5msWgWkN
         ISlrrNYyT+YItDEJwea9YWvKECGSErdjaSdSmv9gy8y4u2ODKDU7wzSnYxYHh6JWU5Eu
         4QQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972857; x=1798577657;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QcQNDgsVlJyM399rp2psVepiNpzjltmXZmwadXwsPig=;
        b=m/Jq+NBk7ryEZR8/CpBtNZVLTsIy/bd10d5Nu77PAlbtDiC397StUBqPpTYBSGOdh/
         2Bny70XaDKYVLbSIzsGIGatSbDqWOZSVGpwc4lIVspdm4fs0gLE2TurM31KaEP+F/FOk
         UAF85q+6D009KuZMIttmpZWtPSElJBMA6UOP5U27ONrk7qS6eqMqGvfF06M4PHto7pxA
         Pm3lUHyEoPYmk73/hM/9kIT46LnY9CYY7ckikl+4EvXkgD0oeTKW+4wNNCuVVjSJ4h/2
         0aYyw1Rq/sh82VCHdYMQgd3I0GTVx/l10uT7IjjsQ6DGhXuBZhLOINvUsspm6SF0Qd26
         FkFQ==
X-Forwarded-Encrypted: i=1; AL+hErGTyf0BaiykwGZKpkesbQbgvBxeHzcUY3yEe1U2DMojzBM3T3feLRgFEpgMbEfzQcr5bIffpBwRFn5B5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuKeJYVyYhadtTOzdQ6SBT9xWQQWYZAkVZuCiyUjzPAP4S4NSK
	wF0EBQq2vH99JP9BpDr/L+fc5VwhZ+fUjB1Ytdb5nzsgqU0Kabk3oOE1eXFuTH4FhXk=
X-Gm-Gg: AZFdTZdDARntLif22kJsUxzOUozMwQyRMgrXF/8jbAk7LqxxA2wQx0WYHh0b8YWdDdC
	KGeNZaOL0eq1Hu0Yjo69aFGKA7IU2Iqs2zyDHtlfqCoXdPd86UBvZxSYzt/ck5RKtiPO49WOoBC
	ygR3xmA8QFmAUR0cQTdGspjhqK8Avn/mfGtYKYwF1DOiy0nNzbvgOZrexIed/HLT+3LACaV6OkS
	z3mhAzkL4BDKtZF0JgTBzckByIV7YQXUTCBKTAqzN1/o/DLlWlAKB4/yuJqXMHPHJWxtZgWjlRr
	MhWkT/gr9/xPVoqPUcSwLcnYU1tusw8GdoTUeKAmbGkqGjG+m9HmnqFGNEP6h0a1hnilopN3cyL
	R/anOorqWxwEg9b2M6/8LDPYzoyKVVdxeKcfOlGHURotQDnwsfM6pVrJyagmw/ol/TLwFZGop0I
	i+xdeDfAaI5fPxnIvMOxkv93y4zIYQxIcSjnt7QICwb6LgRccYTwUApIMA9M2aUsGFN62kDJ2Uo
	m1cwfTvQxTyTCIYpihTwZ4EqipEsGx9U6icgeSn+sOdkha731In288eKUC+ZgRyC3RjLzcI5IPy
	wf5UdZw1UqWfrqi0HXvhDwrlKmGmN6cR0V31Gz8oE8c=
X-Received: by 2002:a05:600c:8508:b0:4bc:3a74:5cda with SMTP id 5b1f17b1804b1-4bdcf8ba02dmr63831985e9.10.1797972856596;
        Tue, 22 Dec 2026 12:54:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f723f39adasm55769275ad.61.2026.12.22.12.54.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:54:15 -0800 (PST)
Message-ID: <c92d0e44-f812-4bea-a56e-3ff804d717a0@suse.com>
Date: Wed, 23 Dec 2026 07:24:09 +1030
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
Subject: Re: [PATCH] btrfs: balance: fix single-value limit filter skipping
 eligible chunks
To: Teng Liu <27rabbitlt@gmail.com>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
References: <20261222141609.288577-1-27rabbitlt@gmail.com>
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
In-Reply-To: <20261222141609.288577-1-27rabbitlt@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/23 00:46, Teng Liu 写道:
> The btrfs-balance(8) manual documents limit=N as equivalent to
> limit=..N.  With fewer matching chunks than N, the two forms can
> produce different results.
> 
> I found this by letting agent run semantic test (here by semantic test i
> mean theoretically two semantically equivalent set of instructions
> should have the same outcome) and noticed this surprisingly tiny but
> long-lasting bug.
> 
> The root cause is that balance limit filter supports two forms:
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
> the range form is used.  That assumption (we can see in the comment alongside
> that piece of code) is wrong: on little-endian machines limit_min aliases
> the lower 32 bits of limit.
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
> Reproducer (run as root):
> 
>    work=$(mktemp -d)
>    mkdir "$work/mnt"
>    for limit in 10 ..10; do
>        img="$work/data-$limit.img"
>        truncate -s 2G "$img"
>        mkfs.btrfs -q -d single -m dup "$img"
>        mount -t btrfs -o loop "$img" "$work/mnt"
>        dd if=/dev/zero of="$work/mnt/file" bs=1M count=1 conv=fsync status=none
>        btrfs balance start "-dprofiles=single,convert=dup,limit=$limit" "$work/mnt"
>        btrfs filesystem df "$work/mnt" | grep '^Data,'
>        umount "$work/mnt"
>        rm "$img"
>    done
>    rmdir "$work/mnt" "$work"
> 
> On little-endian machines, limit=10 `relocates 0 out of 3 chunks and leaves
> Data, single`, while limit=..10 `relocates 1 out of 3 chunks and changes
> the data profile to DUP`.
> 
> Apply the limit_min filter only when the BTRFS_BALANCE_ARGS_LIMIT_RANGE
> flag is set would be a simple fix.
> 
> Fixes: 12907fc79818 ("btrfs: extend balance filter limit to take minimum and maximum")
> Signed-off-by: Teng Liu <27rabbitlt@gmail.com>
> ---
>   fs/btrfs/volumes.c | 19 ++++++++++++-------
>   1 file changed, 12 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index 4cd9033320f7..5c46cda57f29 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -4525,15 +4525,20 @@ static int __btrfs_balance(struct btrfs_fs_info *fs_info)
>   		}
>   
>   		/*
> -		 * Apply limit_min filter, no need to check if the LIMITS
> -		 * filter is used, limit_min is 0 by default
> +		 * Apply the limit_min filter only if the LIMIT_RANGE filter is
> +		 * used, otherwise limit_min aliases the lower 32 bits of limit
>   		 */
>   		if (((chunk_type & BTRFS_BLOCK_GROUP_DATA) &&
> -					count_data < bctl->data.limit_min)
> -				|| ((chunk_type & BTRFS_BLOCK_GROUP_METADATA) &&
> -					count_meta < bctl->meta.limit_min)
> -				|| ((chunk_type & BTRFS_BLOCK_GROUP_SYSTEM) &&
> -					count_sys < bctl->sys.limit_min)) {

I do not think this is old code is good for human readability.

> +		     (bctl->data.flags & BTRFS_BALANCE_ARGS_LIMIT_RANGE) &&
> +		     count_data < bctl->data.limit_min)
> +		    || ((chunk_type & BTRFS_BLOCK_GROUP_METADATA) &&
> +			(bctl->meta.flags & BTRFS_BALANCE_ARGS_LIMIT_RANGE) &&
> +			count_meta < bctl->meta.limit_min)
> +		    || ((chunk_type & BTRFS_BLOCK_GROUP_SYSTEM) &&
> +			(bctl->sys.flags & BTRFS_BALANCE_ARGS_LIMIT_RANGE) &&
> +			count_sys < bctl->sys.limit_min)) {

Neither is your new code.

Introduce a simple helper to do it, and multiple different "if ()" 
checks instead of squashing all into on super long condition would be 
better.

>   			mutex_unlock(&fs_info->reclaim_bgs_lock);
>   			goto loop;
>   		}

By somehow you patch can not be applied.
b4/git-am all failed to parse the patch, failing at the last line.

