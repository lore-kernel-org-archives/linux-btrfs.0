Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508626;
	b=fm5CWWIRtcMYnxsTZs55gCwcb3rL+BFZNbYc6+PXPkeQSoTavvwy84qFoXGCqMDMD4mY
	 O/Ns6+1Zmh/lehjOhg0J2aEzJlV+CPXySDMW6wi7VQ0fOZupXJ9uszxPqmxd9f7Eki84W
	 IolLxQ49nQCZ2zx2sgx0KOupNc6G3aW3PvemdeSJ6cSwhCl/aKaR3tVY7Uxyu/sxkVjHy
	 4sY0+6bD4Jkp8bJv1SWjejiShevPK/a0Qt4cPRmcRHxzj1/E1JYPPzyRLhw67F3Rv23Ur
	 ddAKQKyx5/cI5O7rRnm9R+utgVnpueohd18cXQ3edbnY6/mdtcurUss8o5EQ8frdNTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TxvVAEe9CHXTYucoYkTStcaGdCCjtKdRcfYWZyYF/Vs=;
	b=jnyiZtLQx9Jjqfbg7b1tdFcdNUPZI/LXSVB2hOcssXG+tIDYteDDscmclwsDOc8E664p
	 Q/lDI5Huo/8VWCwGknzXY8sHpEBdYNB/oo9r5UhRgwvmApmyNiv/dwXfFCjiBJKONNgeA
	 +dwsClRndh+GrnUwwwE+gylhCeCIvVvylWUM8gw5NQxUsavKqQkEm9CIBPaPpHNZpnqBa
	 TEyomqTqcDaZdIi1odTSyoHbE3p+46KfoGSPpI61wSJ6JN8VRVGLNop6TQ14vsb3mFfeQ
	 R/wxhTFg3V7Q0aCljJPneJc5shlHWUD+OESR9rn+qlHkKCj1YnBoXllnWm0Bwv9yLGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=V2SYL6oo;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A546606A31F
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 22:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A546606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=V2SYL6oo
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c554563b826so57881266b.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 14:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796508624; x=1797113424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TxvVAEe9CHXTYucoYkTStcaGdCCjtKdRcfYWZyYF/Vs=;
        b=V2SYL6ooQEnqIp8Zt+lCNgJYkUKWrVypgSBN4qX1J98vYl/O+BPwFwOZl8BYDAeP2x
         8KWFSoQTLDTC09o3sDn3zLmBsDNTYvRnfv2Odikq3mlI4ZTGjGSmPeJWBhmIkax+im7i
         875HuRRyx5bk5tKtqvnha4kAbVgW1jrNMkaK4HnK3NTxuGWeLfgURq3cYeuihMGy1Qfo
         yQTE5K5djAFXLDkCP1JUaMK4bj6o4OkDfm5odAi4sZelSTuG0qXfhkg8GM+O/FFbqUSc
         SlFaT+COjM+HtehrggHALxl6tUV5bCrW2cDtpvL497vf6KSiUj7/G82SCEyYgrfZMGe8
         jIcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508624; x=1797113424;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TxvVAEe9CHXTYucoYkTStcaGdCCjtKdRcfYWZyYF/Vs=;
        b=KfmR7eFM7Pibr1/r6cbhyBbM+0cPOKj+68kDagip+FMBT0BLx5NCAN33t3u/M89Pnk
         eaL6XBYXDAn6cVYUeh/25T2VP1gOxtx9Vy94LqSHhQphovJhaoqAySfZ6mGd6QrKme55
         Q4QsHE5SwyH76bV5q2F1BC02qbsyZub/g6+ZmZ1iXevjaoJcT6olRbs6zXb7N0a9s4w4
         rGFCFay+wfAixHlaRV/RUjmGlGkvRbdJi5XC7EWUKRbnc+DzeKhT3CBquoIdc1FQsrMs
         Iuc3V5X9diIoHqDG6zsUGQaNd3fxtFtTJMDatuR9u0eNIsYyGFxzL9pf2Ef9oqMfoz3R
         VwTg==
X-Forwarded-Encrypted: i=1; AL+hErGabrGVp2expX4uG7aTICIf78Uu2WndrDOBpngNEVtDcEVtLP68qxKJjqvEPJXeBhIE9y5XxI+/02kIFw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/3ipQLARJr7fkMbCl9l5CM1huSELC+4R6H9QxQ/OSi9SwGlFcF
	pXCs1jBqDKbPuMXjph5WFlp41YwKSlOto2I+qFh5KSy3f8k4ABisguh6XhCFHZIDmKk=
X-Gm-Gg: AZFdTZdlLKxMZM6QMDDH5511B18WioQra5+0KcL6u3vVCPjk0ou7SdCKuyKB0tHZo8t
	PEez6jf460LGQwR3M5YFLSl86i7AM4fZsagWeCSMZFy3eExunrlBVrqV9l9NVjMo7NzX8Z4WDv7
	PaT9LlrE/hHR2oyuqAw/LgBCeTBCIpjMTcQxbXr9xo46OlXlvjA6DE/Yt3EjVMiSk0J3GONU9hT
	UGsGyhRFVr3cKUf4AytEJfLLUKVPqDWscyBtuRNoLvyDPWuGJoDFJNZTlmMe8D3rAY7F4WmkXuq
	OsZinQK/IklPsEXUrPXZG2/ugJ/waEsJI8K1mU8zsffr4iySvKoP8m+d7y/Mxv0PikwsJmltiuk
	SKDIC+lizofyBQon7eVuF5yDyam0NgwTHkgl1mqSGAHDG/yD5rhnx4uGXqL3VDHDxdqHr3T4eqs
	iqV9sRlBY8fu0VJLEcmN6m0uXPWfSVP/HLKsibcaI+zUiEdXbkyomRZF9y/0xTasWqyjDcebbSF
	pxes4miaZ178BgllClYpPSXFwtx+qmaDHEOygJWvubJs5T4qCphl2eRTmPhwc9Sz+AhAhE/wwy+
	awPMU+sNSEVLEUnRljXb
X-Received: by 2002:a17:907:3e1e:b0:c51:5384:eb0a with SMTP id a640c23a62f3a-c5248f58683mr680920466b.3.1796508623964;
        Sat, 05 Dec 2026 14:10:23 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54cc1sm9933366a91.12.2026.12.05.14.10.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 14:10:22 -0800 (PST)
Message-ID: <68efd4e3-bf51-4f2f-a43c-8db5b7065c11@suse.com>
Date: Sun, 6 Dec 2026 08:40:16 +1030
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
Subject: Re: [PATCH] btrfs: remove pointless prealloc in
 btrfs_add_inode_to_root
To: Linus Torvalds <torvalds@linux-foundation.org>,
 David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs <linux-btrfs@vger.kernel.org>
References: <CAHk-=wj=0HmkDTTNoa-BrzVs3cTM_S8r=NnabGGRw35Pbrfy-A@mail.gmail.com>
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
In-Reply-To: <CAHk-=wj=0HmkDTTNoa-BrzVs3cTM_S8r=NnabGGRw35Pbrfy-A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/6 08:00, Linus Torvalds 写道:
> From: Linus Torvalds <torvalds@linux-foundation.org>
> Date: Sat, 5 Dec 2026 13:20:14 -0800
> Subject: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_root
> 
> That pre-allocation only exists because the function used GFP_ATOMIC
> when inserting the xarray entry in the past due to running under the
> btrfs inode_lock spinlock.  See commit 310b2f5d5a94 ("btrfs: use an
> xarray to track open inodes in a root") that introduced the code.
> 
> But that spinlock was then removed in commit e2844cce75c9 ("btrfs:
> remove inode_lock from struct btrfs_root and use xarray locks") and the
> separate xa_reserve() call makes no sense any more.  Remove it, along
> with the now pointless 'prealloc' argument.
> 
> This was found because the code got the the xa_lock spinlock twice as
> much as it really needed, and it showed up in profiles.
> 
> Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
> ---
> 
> I have not done any scientific testing of the result, but a quick
> test does seem to say that spinlock contention drops with this patch
> on my 32-core (64-thread) machine.
> 
> Testing was done by doing
> 
>    echo 3 > /proc/sys/vm/drop_caches
> 
> to force cold-cache behavior and then doing "git status" on the
> kernel tree and doing profiles. Don't ask why I do these things.
> 
> I'm not going to claim this is worth it, and I don't really know
> this code anyway, but I did the profiles, wondered why the heck
> btrfs did what it did, and now that I wasted time on this, I felt
> I should send out this patch.
> 
> It does seem a worthy cleanup: simpler code and (maybe) faster.
> 
> The patch seems completely obvious, but somebody who really
> knows btrfs should still double-check me.
> 
> Because even CompletelyObvious(tm) can be CompleteGarbage(tm).
> 
>   fs/btrfs/inode.c | 15 ++++-----------
>   1 file changed, 4 insertions(+), 11 deletions(-)
> 
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 95c9530554d0..65e1c9cd7f2b 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -3946,7 +3946,7 @@ static int btrfs_init_file_extent_tree(struct
> btrfs_inode *inode)

This line wrap breaks the patch.

Similar line wraps happen for several more locations, thus neither 
Sashiko nor git-am is able to apply the patch.

Although the change looks good to me, would you please re-send the patch 
in a correct format so that Sashiko can give it one extra review?

Thanks,
Qu

>   	return 0;
>   }
> 
> -static int btrfs_add_inode_to_root(struct btrfs_inode *inode, bool prealloc)
> +static int btrfs_add_inode_to_root(struct btrfs_inode *inode)
>   {
>   	struct btrfs_root *root = inode->root;
>   	struct btrfs_inode *existing;
> @@ -3956,18 +3956,11 @@ static int btrfs_add_inode_to_root(struct
> btrfs_inode *inode, bool prealloc)
>   	if (inode_unhashed(&inode->vfs_inode))
>   		return 0;
> 
> -	if (prealloc) {
> -		ret = xa_reserve(&root->inodes, ino, GFP_NOFS);
> -		if (ret)
> -			return ret;
> -	}
> -
> -	existing = xa_store(&root->inodes, ino, inode, GFP_ATOMIC);
> +	existing = xa_store(&root->inodes, ino, inode, GFP_NOFS);
> 
>   	if (xa_is_err(existing)) {
>   		ret = xa_err(existing);
>   		ASSERT(ret != -EINVAL);
> -		ASSERT(ret != -ENOMEM);
>   		return ret;
>   	} else if (existing) {
>   		WARN_ON(!(inode_state_read_once(&existing->vfs_inode) &
> (I_WILL_FREE | I_FREEING)));
> @@ -4186,7 +4179,7 @@ static int btrfs_read_locked_inode(struct
> btrfs_inode *inode, struct btrfs_path
> 
>   	btrfs_sync_inode_flags_to_i_flags(inode);
> 
> -	ret = btrfs_add_inode_to_root(inode, true);
> +	ret = btrfs_add_inode_to_root(inode);
>   	if (ret)
>   		goto out;
> 
> @@ -6791,7 +6784,7 @@ int btrfs_create_new_inode(struct
> btrfs_trans_handle *trans,
>   		}
>   	}
> 
> -	ret = btrfs_add_inode_to_root(BTRFS_I(inode), false);
> +	ret = btrfs_add_inode_to_root(BTRFS_I(inode));
>   	if (WARN_ON(ret)) {
>   		/* Shouldn't happen, we used xa_reserve() before. */
>   		btrfs_abort_transaction(trans, ret);

