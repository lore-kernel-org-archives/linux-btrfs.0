Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227817;
	b=HfMlKBsoqetN3Wm9uwdBSQHeI8xjWyC1FBqRjcXkuAqqQeoGP3mVKWrWv6OOAwtMkQ1W
	 2U5viUPUAh6jFghSNQmh4lJv2s/HOfnALZlkNz8QgkjHNzAqgXYL1XjaCi4vkhkhr2RDh
	 IImwveAV2xAnQ33/HG+N1zcgmoCBnEZWRDEmUlFArVGyD8B1cVJKXoJtTiLB+86l3O7fH
	 8EeOl3PuqHgzUGnRqtPsWQ07Vt0Wg++dl/B8ioKB1QOB5dGqLAadChW1JpcUMnv6/BEee
	 vuZFeF/HDfbFKvl4wKwW9Hie1gcHVJsHZqZpFqtWa7UOZ6akocZUHN3V15tHkAy6+ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FIvQz1iJPiwgvblcxikQjBmwK8DOGsohqeeiDL8WEgo=;
	b=ExFQ/QvQ+/O8S5QFPOWEbxpSqVb25VCGTlrL8xhmqnbroZGbMMmYujX1T5gXiNpbuls5
	 DFzVTXk4Kol80vX5SEdeASvzWG0boO8it+q9Mwy1aCqwuaUAKfpUIP9mv0u0r6qBNaQHf
	 VAw7Jl8eKJgiv7QNN6qxb8Zvkb/BovS2I34ndeYaTPcJWSC48ZqGrAZNVlJeSbb6ELIju
	 Gmd/B2jXjh0Agp8/l05JTwE4hDklpsLpVxnMUCMG9QYKaYy0oTREuWJtNJcJR9NnhORtJ
	 eSWmJCNWkbzsRusyrahpii2ZNNshCqFU3Ah5JmiK/vzsklVQST6kTCegMLlFefOA2Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="Q9i/GZnt";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07DF606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 05:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F07DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Q9i/GZnt
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so24434465e9.1
        for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 21:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797227815; x=1797832615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FIvQz1iJPiwgvblcxikQjBmwK8DOGsohqeeiDL8WEgo=;
        b=Q9i/GZntn+1kGV7Tk2KzKelfRuq/YBcHLenBejYgqSgLLhbdAZBeGnBSixNr4AP/5Y
         6qghGJoH6X+SAcs218nyMpqPt/DVOLpQsgOfXxYculndjgRQOqWyprnrZCC8iLQHcAnj
         MSXFMHPDxvImPSXcWvk48pwPKpxT6oERIUNeJtM9GAe4qXj4Tfvgz8RH7TDJG+VN6MEN
         6XJS5i1reOS213WPhEWe27APsdgv6zgsrM8zIDd5iOevXG8E48bupPgJDjKS82HGzx+C
         5YcayDPfT/5W3AdVXoj6kwNGGPS69+j1D1KcYRD3ZEQ8dMU/Xm1YwS2VTalyIcjd/Bw+
         oNXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227815; x=1797832615;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FIvQz1iJPiwgvblcxikQjBmwK8DOGsohqeeiDL8WEgo=;
        b=zSdlhGxbAPnun6/tMsWLIsVyCR2sH7+pgHnetV+NvaFqQqaO9PGN1a5TTFtHiDqj4w
         rMJV34gn6JoqiqDV38Z/qpRzPLyYwB5zzjGGNQZVmZiqGTCrWc8oebpeFAid8KSYDA/T
         op40dMMMox2x1vYeUrEp1XKRnG/IGuWEJRGuNnnQOFISdWwVaYHJoZk57aqJpvxBQ4+q
         h1Nv4UnY9rAuHfQ23tBtMWycqAvDCPIu8uipzIpTLZT70npAwoVKJJbI5ChyM0jPF+9M
         De0qr9p3MGOrSldY/tWR2cvrfT3NLEke9PnLUO+JQQFrsUjA2HOk0Vfl742wuoWvDruy
         lxGA==
X-Gm-Message-State: APuU4Z+oL/0IiALPsKTK88aOqvmVh1BG6wNNn8P8/cUG/quID2baPfNF
	UWIQQCAm1zJpntCT6ttTS5505WKsSIO/hYbfJAiGEIJxpgOunZ0d2PVIW1z9oGr2qbw=
X-Gm-Gg: AZFdTZcJKPriE5RPFE4wubVIIGCA2kOsew8XVmDtTZFFwrzKQTEvXPmrbQvtyqdD5kl
	4kxtnvUywwxPlw7Y7iWb5bTGZxpWDM8wnTEUKXCJK5rGZFkRv5TamcTa6NjDfzm5j3KstULnSnW
	KqFPP9u2kP9wBFfgAA8Eh3jz4Z4VXay3R5f9SOI9TgpP93sSunueA2TfpmlbQ2aPm8EMLVk7cA6
	TXKhCYuXFzP63Ub8v9t2aKtsgAt1mzzOnAoUtqqXBV7RWxscJCH+xZU8zgaXmUYWUMhPcA/1Aro
	ijTtcluLaZQ1y2BbhfJgfpieEPehdNS/rmf5q2NZr+triT47/iqoPxIX9jUDdLldrbIAjVswMkO
	gzzlj3QCDV3tIv8ABzIgKN7tukzkC1S1rSkIJD71Jst+TmHKg/DUwlho4aavR+oJ5ZnQAKPh8nB
	5cDOY6S5C+T5is2rONuUZcdNcaUAm2Eg6QQVWypz8+LDQ8wEfkNq6c5eBDKoNNyo6zcKZxrzZWz
	91jxth2lfsC4inBu5rwPk+yHBz/Xnj529oShQlHb8YqdJFn2Zap+4GrSGT8WHcNlc6qf3OeExmX
	K554q2tX3C6R1WFoJ0rEbeYe5RajfmvkdRAe/gt5O6s=
X-Received: by 2002:a05:600c:1987:b0:4bd:8377:c249 with SMTP id 5b1f17b1804b1-4bd8377c3c6mr22209305e9.3.1797227815160;
        Sun, 13 Dec 2026 21:56:55 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm9264464a91.3.2026.12.13.21.56.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:56:54 -0800 (PST)
Message-ID: <5a0bbf8e-1651-4a27-8e37-b40222764d9b@suse.com>
Date: Mon, 14 Dec 2026 16:26:48 +1030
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
Subject: Re: [BUG] btrfs: uncommitted transaction left in close_ctree() when
 btrfs_commit_super() fails
To: Yifan Deng <cucdylandeng@gmail.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>, Filipe Manana <fdmanana@suse.com>
Cc: linux-btrfs@vger.kernel.org, aisec@cuc.edu.cn
References: <20261213092517.3942363-1-cucdylandeng@gmail.com>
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
In-Reply-To: <20261213092517.3942363-1-cucdylandeng@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/13 19:55, Yifan Deng 写道:
> Hi btrfs maintainers,
> 
> We found a reproducible kernel BUG in close_ctree() ->
> warn_about_uncommitted_trans() when btrfs_commit_super() fails (for instance
> with -ENOMEM under slab fault injection), leaving an uncommitted dirty
> transaction in fs_info->trans_list until unmount hits ASSERT(!found).
> 
> This was initially hit during fuzzing on kdave/btrfs-devel for-next
> (7.4.0-rc6-gd175eb4783a2), and we have reproduced it deterministically with a
> standalone C reproducer (without syzkaller) on both:
>    - unmodified torvalds/linux mainline 7.4.0-rc6-g07aa4b02beee (Not tainted)
>    - kdave/btrfs-devel for-next 7.4.0-rc6-gd175eb4783a2
> 
> ========================================================================
> 1. Root Cause Analysis
> ========================================================================
> 
> In close_ctree() (fs/btrfs/disk-io.c), btrfs_error_commit_super() is only called
> early at line 4470 (mainline) / line 4456 (for-next):
> 
>      if (unlikely(BTRFS_FS_ERROR(fs_info)))
>          btrfs_error_commit_super(fs_info);
> 
> After qgroup rescan work (btrfs_qgroup_wait_for_completion() at line 4417 (mainline) / line 4403 (for-next)) or
> other activity leaves an uncommitted dirty running transaction on
> fs_info->trans_list, close_ctree() later calls btrfs_commit_super(fs_info) at
> line 4590 (mainline) / line 4579 (for-next):
> 
>      if (!btrfs_is_shutdown(fs_info)) {
>          ret = btrfs_commit_super(fs_info);
>          if (ret)
>              btrfs_err(fs_info, "commit super block returned %pe", ERR_PTR(ret));
>      }
> 
>      kthread_stop(fs_info->transaction_kthread);
>      kthread_stop(fs_info->cleaner_kthread);
>      ...
>      warn_about_uncommitted_trans(fs_info);
> 
> When btrfs_commit_super() fails, there are two failure paths that leave the
> open dirty transaction in fs_info->trans_list through kthread_stop() and trigger
> ASSERT(!found) inside warn_about_uncommitted_trans():
> 
> Path A (reproduced directly by our standalone C reproducer on mainline & for-next):
>    btrfs_commit_super()
>      -> btrfs_commit_current_transaction()      (fs/btrfs/transaction.c:2074 mainline / 2075 for-next)
>        -> btrfs_attach_transaction_barrier()    (fs/btrfs/transaction.c:928 mainline / 929 for-next)
>          -> start_transaction(..., TRANS_ATTACH) (fs/btrfs/transaction.c:736 mainline / 737 for-next)
>             kmem_cache_zalloc(btrfs_trans_handle_cachep, GFP_NOFS) returns NULL

I'm not very happy with this error injection path.

The biggest problem is, if we just blindly do transaction cleanup, we 
lost the running transaction during umount.

What's worse is, there is really no way to pass the error to user space, 
so it will be a slient data loss.

Anyway, I'll try to do a cleanup, but this still leave a very bad taste.

> 
>    Because allocation failed before joining/aborting the transaction,
>    BTRFS_FS_ERROR(fs_info) is NOT even set (device remains in state I [BTRFS_FS_STATE_NO_DELAYED_IPUT], not EAI).
>    btrfs_commit_super() returns -ENOMEM, close_ctree() only logs
>    "commit super block returned -ENOMEM", stops transaction_kthread, and leaves
>    fs_info->running_transaction dirty on fs_info->trans_list.
