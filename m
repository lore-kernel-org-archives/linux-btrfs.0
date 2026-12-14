Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278602;
	b=l3sKFWx7mxIjq+GZEbXWOEkJv4tPLtvxVvRVBup5JIuznTsY3i0LXdKJ1m/sZjOL2nuS
	 894ZWgpyF7UNLzXCRMBiF1HFDONh0IaF+3diSPSfI1Q47Ptq7YjLtf7IW9GJS9O0zyCyn
	 ke5HPucCfZT+1m+GHk+FucaMtG9iQbONhb3RetW57jP9lZaO+cTRLD/EAFfcoIj3w5gME
	 7nFEzfiQrDFRy6o6PeZ891bl0OjEfR21sXk9SJQcvVl4MKXpAxoI3srgG3Q3dAk0PSQbN
	 bZ9p/qVoVLXE/3bkBmSealmbZ5M9mH2i5h8vpfIZcQrMy/sNP3H7FLhlKbOfAE5a2kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JCxsh3I71MO9MdFKz9p71lP4556HJg9lXdL+u+fWGmQ=;
	b=PjrlIfFLGsh6ccxZyiFQIrKa4v555r68xgYXDkB7+wmjmZtUL1a2MZd/0Nb2YpO87sk6
	 c0ngXw8K1V7i/usUiIdd3ystx5kVoXgb1BPus/G6JFjFSzTs7AtXOMZzS02AFksMdHOvJ
	 pvyQ1D7dkkUJTeTjFZw3/pRpHrfJ6iPt3RLffW0V9xizQqf5bHZxe04gFsGDSpBgPzvr6
	 K4UUmkX5UDV9VgGDToP7gq/KNdLWp9vnEFW2ChtluieK+kanh/xxoikr7fditai8RVRb3
	 18fVWZ7fyRhAj1iB7FNUFBxxvPIP4a0KUS2QCx8WOJfqUu8PBYl4JRFpzjvORWhrFhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=X7JlXllM;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E901B606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 20:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E901B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=X7JlXllM
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2282043f8f.3
        for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 12:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797278600; x=1797883400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JCxsh3I71MO9MdFKz9p71lP4556HJg9lXdL+u+fWGmQ=;
        b=X7JlXllMMT20TYHsn7EjWWtoeWkcS64m/hlLpthpPj73hygbVh7Lfkhlp18TcJrPbx
         q7cjk4jnwHxrZbpv60yH6lTh3l3mV4jt2XvuMvmppeiR1zkTk9NtUrfoWkhJrATExjQT
         1BeDpEepgLtnzp8ANpwEt8sWOz4uE/WyJKvghPWb28T4dLTVyGS5y0Jn435jyMKedc24
         zCBC4iW01c1640jzXocmL7EIYUOzZtYFKXwbgIsdhkEF6sLFFogFS0oiur42i+UILZPQ
         jX6J7xJxEv+JfUti53tKxvljUaPEZWIOqjUTsBz0kxbQjXDVjHQze6jog2X4ZYpUJ+IZ
         yIHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278600; x=1797883400;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCxsh3I71MO9MdFKz9p71lP4556HJg9lXdL+u+fWGmQ=;
        b=W/MMoe1W8dTQoslxiWB2UWkIvtazRmKtVFj0z7u5N7RLlnnD+Imrf1zmvvNIDqD4bR
         hhueA+2/OCW0h4So/XaXUanKjSOc+dcN7MfhppsWPYhs5m5mp58TYRlwJ0ZahKwiTZCh
         9ktn3paZ5SmOUaFJPfKyk7Rs9ExToa//3wUqueusZpAYIv47vZsSWVVPI7IeHHiuppDR
         o1Ko9NUM8qCXj3zVia7GtmnSrI+vVrxtbyonNUbuQaymMl0HwVTDLqqim144XR9aXgwM
         C+LorypLo9jeJsAsd3XzQmjkCR7/IBuPrhjRnqRiSyb+SdQ14S3l1geIPbK0j7fFB14P
         gScw==
X-Forwarded-Encrypted: i=1; AL+hErHnprHmXldMQ12Jp2wKZjHJXb4fiIBtpgf01f7zc7Y9bvq88WKCij/GoMQrGYPsPD5xmoG7yHd8Nmqf/g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8k0p620X2Zha0Go3NNh2RxNaT5Cok8KO9/xL1pu00EaIVZ6dpp
	uveE9WhWITGTtVn+ApG8g5p89LG8B1fjBLlMnJHtmBRBLjSr3HaGfFh1c8xZkGeuC89ipqITq3y
	fP2w6Vs7QqA==
X-Gm-Gg: AZFdTZfkQBrSNSmzeb4FgyyaJkOM1A0RkgAAHo8e3QhB+pdTEzniRVdO5H0pO1SQVMB
	ZvXS7NtqK+9wWCQzq9mrk04Ip9PTMrs+ttCu0PpJ4KQPI7lZ6tHvdLM76hDS+DetKvC1OL2nfsA
	UB0BDvOXXjh9qmQoYLpkOj+HzEgjHq3ySclmZFDtnJ7UQVK2vT8w58v9aZf+MwOolTcDLveNTM4
	bRyHTP30azPm0xqVHqSyYtRI4drjB2QLtDXiLuRrc/DglVJynzgLIwASOxGC8991dKSpho4gU0P
	UruAZr2moKcZ9ef1chMsfkVujHvlTYpA7HLhxo+huAfhkk9HILY16UJP+/WwNeDlJIY16jfn0T0
	qaq3I33zNSy9ZTzlmIhk9W/DIvvjWGfhw36Fen0LBMz4tOG1T4bNnxdYqSPfIuZOZucaw4HtBqH
	NOhA9Hr7xaMMcxqP6BDqWmGOO57Etcq2RWVglQLBiYQOBiIoI2MMqkn04kSnLh2pX5IXUU0tKnQ
	xdtSX21TlWnTfWPFt6P0FeEWjdWGZXPJJbDCQvq3CgZZkGVgkhxD0PekhbCDHFnBS7MH2TsDuIQ
	xmgX2kJ3XE0vfvWx+dVbGw==
X-Received: by 2002:a05:600d:82f1:b0:4bd:812a:58f with SMTP id 5b1f17b1804b1-4bd812a071emr91691785e9.4.1797278600184;
        Mon, 14 Dec 2026 12:03:20 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535d066sm4346413b3a.37.2026.12.14.12.03.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:03:19 -0800 (PST)
Message-ID: <0b2b1f25-b1ae-4f71-8014-35da6b679f52@suse.com>
Date: Tue, 15 Dec 2026 06:33:15 +1030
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
Subject: Re: [PATCH v3] btrfs: fix delalloc handling on error in
 nocow_one_range()
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <325279265186ab90a3ecf5dad0a501c8ba71f185.1797257037.git.fdmanana@suse.com>
 <70cd8b81717c3a17a8031b29551ed14d6cc83427.1797266423.git.fdmanana@suse.com>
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
In-Reply-To: <70cd8b81717c3a17a8031b29551ed14d6cc83427.1797266423.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/15 03:11, fdmanana@kernel.org 写道:
> From: Filipe Manana <fdmanana@suse.com>
> 
> In nocow_one_range() if we fail before creating the ordered extent, we
> end up having two problems:
> 
> 1) We leak space in the inode's block reserve.
>     This is because when we don't have an ordered extent, which after
>     decrementing outstanding_extents releases space reserved in the
>     inode's block reserve with btrfs_delalloc_release_metadata() when
>     btrfs_remove_ordered_extent() is called, we are not passing
>     EXTENT_CLEAR_META_RESV to extent_clear_unlock_delalloc() so when
>     it enters btrfs_clear_delalloc_extent(), it skips its call to
>     btrfs_delalloc_release_metadata(), leaking space in the inode's
>     block reserve.
> 
> 2) We are not freeing qgroup data space.
>     When we create an ordered extent for a nocow (or prealloc) write,
>     we release the qgroup data space when creating the ordered extent
>     in alloc_ordered_extent(). So if we fail before entering
>     alloc_ordered_extent(), we never free qgroup data space.
> 
> Fix these by doing the following:
> 
> 1) Pass EXTENT_CLEAR_META_RESV to extent_clear_unlock_delalloc() if we
>     were not able to create the ordered extent.
> 
> 2) Explicitly call btrfs_qgroup_free_data() if we don't have an ordered
>     extent.
> 
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Link: https://lore.kernel.org/linux-btrfs/20261213082708.3761726-1-cucdylandeng@gmail.com/
> Fixes: 13141df705b7 ("btrfs: make nocow_one_range() to do cleanup on error")
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
> 
> V3: Address one more issue reported by Sashiko.
> V2: Free qgroup data before unlocking range (Sashiko).
> 
>   fs/btrfs/inode.c | 30 +++++++++++++++++++-----------
>   1 file changed, 19 insertions(+), 11 deletions(-)
> 
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 9f75a0bef4e4..53853407c037 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -1915,6 +1915,7 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
>   	struct btrfs_ordered_extent *ordered = NULL;
>   	const u64 len = nocow_args->file_extent.num_bytes;
>   	const u64 end = file_pos + len - 1;
> +	u32 clear_bits = EXTENT_LOCKED | EXTENT_DELALLOC | EXTENT_CLEAR_DATA_RESV;
>   	int ret = 0;
>   
>   	btrfs_lock_extent(&inode->io_tree, file_pos, end, cached);
> @@ -1943,11 +1944,6 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
>   	}
>   
>   	if (btrfs_is_data_reloc_root(inode->root)) {
> -		/*
> -		 * Errors are handled later, as we must prevent
> -		 * extent_clear_unlock_delalloc() in error handler from freeing
> -		 * metadata of the created ordered extent.
> -		 */
>   		ret = btrfs_reloc_clone_csums(ordered);
>   		if (ret < 0)
>   			goto error;
> @@ -1955,11 +1951,24 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
>   
>   	btrfs_put_ordered_extent(ordered);
>   	extent_clear_unlock_delalloc(inode, file_pos, end, locked_folio, cached,
> -				     EXTENT_LOCKED | EXTENT_DELALLOC |
> -				     EXTENT_CLEAR_DATA_RESV, 0);
> +				     clear_bits, 0);
>   	return ret;
>   
>   error:
> +	if (IS_ERR_OR_NULL(ordered)) {
> +		/*
> +		 * No ordered extent was created, so we must release the
> +		 * delalloc metadata ourselves.
> +		 */
> +		clear_bits |= EXTENT_CLEAR_META_RESV;
> +		/*
> +		 * If btrfs_alloc_ordered_extent() failed, it has already freed
> +		 * the qgroup data.
> +		 */
> +		if (!ordered)
> +			btrfs_qgroup_free_data(inode, NULL, file_pos, len, NULL);
> +	}
> +
>   	/*
>   	 * Clear EXTENT_DELALLOC (decrementing outstanding_extents) and finish
>   	 * folio dirty/writeback state before marking the ordered extent
> @@ -1970,10 +1979,9 @@ static int nocow_one_range(struct btrfs_inode *inode, struct folio *locked_folio
>   	 * released.
>   	 */
>   	extent_clear_unlock_delalloc(inode, file_pos, end, locked_folio, cached,
> -				     EXTENT_LOCKED | EXTENT_DELALLOC |
> -				     EXTENT_CLEAR_DATA_RESV,
> -				     PAGE_UNLOCK | PAGE_START_WRITEBACK |
> -				     PAGE_END_WRITEBACK);
> +				     clear_bits, PAGE_UNLOCK |
> +				     PAGE_START_WRITEBACK | PAGE_END_WRITEBACK);
> +
>   	if (!IS_ERR_OR_NULL(ordered)) {
>   		btrfs_finish_ordered_extent(ordered, file_pos, len, false);
>   		btrfs_put_ordered_extent(ordered);

