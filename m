Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248654;
	b=22Cf5MqFPyd5iXLktqYsXJQDcaDD50RIn6yKELzRlqUHzOhwbZUhYK5vydQmXFm/OH0S
	 pJ6YfGbfaSBlUKxRzp0ZIM3L9g4dumUqJMJui1wHJozaw3Gq787ld7Y4iYC0J3kqSHjZJ
	 VQdjLO7rq81YYkBBd4yAtyBGKeB3e1oBHm7earnsrrfEqZmCqePuX3HRfJYqELRXPwAlt
	 XOY25Ai5MQG5cFmMn3vl40ypme9qg6MycQWlC6B9GRpFm3rceQG3C85hYW6t7SitDSHqD
	 DWQhlrJgEZQ5ALBSfEWcz65ObEakqAercWpCjMTX1u5sfM9t4wGTYE0c4QcqD7e4dFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=B5jmUSPa+kkWvEwLG1jwF55mN5Em1BFp+hgVHoHCvnc=;
	b=5B4XEiehtyCMjvpjfM3T8nlcn5q4jJafmxx2JvSy+98xGJGg1VbtzvpMLAiRp7dolB5j
	 lKbZsqgF9YVW7sd+26VuthswwDxjY1r7DzfqZG29iUcLk+ANE6BeHKivVno+MH0SHoerk
	 38LyKiTao4IE6c6T6uNoSY2At2ASdEtBGq4/4JAa83fyDyIt9YFhtER6CRQOWFyLsv5xa
	 UsqCHkwpP8GvMT1A6gmogxhmMNxNKVPWXMyGv3y+clfbXgnFF54tYIhZ+3Q0ZhktZyOj/
	 /S/QcyCD2n8DafMF3dIhE3T4wbogUk4XHdBdiYLkNc+prA16+tndh8igEqHCg0eLJIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ascx3Axk;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD204606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 21:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD204606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ascx3Axk
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so15200341a12.0
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 13:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796248652; x=1796853452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B5jmUSPa+kkWvEwLG1jwF55mN5Em1BFp+hgVHoHCvnc=;
        b=Ascx3AxkdM9J7iYHjQSRiDJT0Y6j/TeQhcqwtTDWjq317O1V37bzBBfOHlAkyC7lLC
         WQJLlT03N0y+6ramaugG29Rm+CIXrNXfVPghNDKbUZmBFJTUm5Zk3WS3ZAV6+y7cEenm
         hlB0PKulwAx6xZF0QciARrfL6QaaiNeVXujwUhPG4PO8eGcMEnjmzj+Mu6VbzgHvsiDm
         4XdLVGqpSkRdoigjWBPEWzvOVb7B+PRPAi+DxmqRO8zt5lr+EPO51MsLP7AjPQkumNea
         nmgj/4GjLE194GCXtYIDoVvV/r15fIkdQd/ijQ4dg8lhu0Lfqcu1XqiijbmzNEovcSKM
         T3hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248652; x=1796853452;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5jmUSPa+kkWvEwLG1jwF55mN5Em1BFp+hgVHoHCvnc=;
        b=qh3NoQmXbOgduVR1+ytepuqdxXefXmotqBXhL9I2YPQApBHNG5m1dEty++aNbg/hRI
         bCmpzANMenkhlWqs/Vl+zOuwEw6YQUEKQ/oHWZZUXXso+z7qIKvhmYw4c9HFKqMAuoA9
         U5Cu27r2Nj1prdHxfNxW54LB+RzlBTIxl0Jr1vI3DArQ1HRaXhqhXaGQbIMR2zxg+O5t
         um3eC+YC2K7JIHxW+4en6+cGkVRPKTPArLoO0OFWiWrdjTeCEMVL9SXv4de1cGX0E08S
         iyOhEBkeMACbNDXRxUFT6YLyjJO3GtgJWR6YFgmkVoTqzIMPMB+K5gkADch+yG6TAQ56
         Vvfw==
X-Forwarded-Encrypted: i=1; AL+hErHcC1e7aQVnmcSm/Xalk2QfAA46GA2t/KeAo3d/ePxyxHoGN9gQtdLA9ln7aRi8I0zv7fdyWSAcurUmXw==@vger.kernel.org
X-Gm-Message-State: APuU4Z//rMvLBNh3fM6lPzqiv5iS3UvSYy1VobCrmCqD8dkYtFnL9QUM
	7A6ALv9AacAEwNfM54sutjsWzJ8D9fm2gmHYD7tLc7gqauqFEvi7An0OS9ldjJg+O+M=
X-Gm-Gg: AZFdTZfAdC4QA+VBLKsJ7hIZWpw1t2akVm89ko8m46Yze0PMZlBHOkyhl60ufrxL1Wn
	faxpbqhQT1MBnhOxHPESIibHlxtUY9iFUII81qYTgk7eFscdcVM7Vo29xsFRO1sdsevgtzh6rfb
	1UauvxwGBS/TXY9XH/dOF+CjHyONqbgMBdRp95cEvTjw/z26uQ/UovCkYsaBvXk6Kf4szXAC/7+
	QZvn8ZtEGNMMyNSDuxzW3wtO/c143yXjBk6BR1wBhL1aefMcV1dhk8VOEsCSCJBuRfivn/uQqYc
	w0zAnXQQ0vZIqr3GR8sNfmxZY1Y8dk00xnot3G8lX4pTylU4lxBLS7Pf82mSdlwbOKMi6WZN4L3
	1Z3CqdqsbqQrVmFH6ryLV6Bt0V3pn21c6CV3PKIYov07lZSyV5CCw55oZLO8l7iYccbr0Sxe7di
	XuGwiY6qLb4V6el/cT+WEN+1siJRuMqha2k3W1H5h7fUaWYPxG5dxg4nMqnFzG4ebIb/MVS/f/k
	l+E0Nyw07MW8HSidgJqR42NKAUqIt0lO3jXpQ8aKkuf1P4ovStCXYIOYFKzjqIOj3DaxdJ5xYFp
	haM6QoZmJgW6yo0TFT4p
X-Received: by 2002:aa7:cccf:0:b0:6b7:cc0c:945e with SMTP id 4fb4d7f45d1cf-6ba37e84fbemr24584176a12.23.1796248652071;
        Wed, 02 Dec 2026 13:57:32 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d028a54sm21130153a12.18.2026.12.02.13.57.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:57:31 -0800 (PST)
Message-ID: <ad4a7b21-6cf1-4f9f-a6b5-4f145a504787@suse.com>
Date: Thu, 3 Dec 2026 08:27:26 +1030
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
Subject: Re: [PATCH] btrfs: verity: don't end transaction handle while having
 a path with locks
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <78a91fbf251780a13130fbebbf09784c26d0b3ff.1795717429.git.fdmanana@suse.com>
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
In-Reply-To: <78a91fbf251780a13130fbebbf09784c26d0b3ff.1795717429.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/11/27 04:54, fdmanana@kernel.org 写道:
> From: Filipe Manana <fdmanana@suse.com>
> 
> We have a couple places, in drop_verity_items() and write_key_bytes(),
> where after an error we end the transaction handle while we have a path
> with extent buffers (at least a leaf) write locked.
> 
> This not only violates the invariant that no task holds a write lock on
> extent buffers after releasing its transaction handle, but it's also
> dangerous as it creates some unexpected locking dependencies that are
> prone to deadlocks if we have new pending block groups to create, as in
> that case btrfs_end_transaction() calls btrfs_create_pending_block_groups()
> and in that call chain we need to take several locks: chunk_mutex and
> device_list_mutex as well as lock extent buffers from all the trees
> involved in block group creation: chunk, device, block group, extent and
> free space trees.
> 
> Fix this by freeing the paths before calling btrfs_end_transaction(),
> which releases any locks and avoids keeping the path allocated, as if
> we happen to enter pending block group creation when ending the
> transaction handle, we will need to allocate another path to update
> the chunk, device, block group, extent and free space trees.
> 
> Fixes: 146054090b08 ("btrfs: initial fsverity support")
> Link: https://sashiko.dev/#/bug/linux-b28e7923-735f-4781-b6d9-ce76311edb53
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   fs/btrfs/verity.c | 38 +++++++++++++++++++++++++++-----------
>   1 file changed, 27 insertions(+), 11 deletions(-)
> 
> diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
> index 79ace98714ad..cdd63af14c0d 100644
> --- a/fs/btrfs/verity.c
> +++ b/fs/btrfs/verity.c
> @@ -126,7 +126,7 @@ static int drop_verity_items(struct btrfs_inode *inode, u8 key_type)
>   	BTRFS_PATH_AUTO_FREE(path);
>   	struct btrfs_key key;
>   	int count = 0;
> -	int ret;
> +	int ret = 0;
>   
>   	path = btrfs_alloc_path();
>   	if (!path)
> @@ -154,8 +154,7 @@ static int drop_verity_items(struct btrfs_inode *inode, u8 key_type)
>   				break;
>   			path->slots[0]--;
>   		} else if (ret < 0) {
> -			btrfs_end_transaction(trans);
> -			return ret;
> +			break;
>   		}
>   
>   		btrfs_item_key_to_cpu(path->nodes[0], &key, path->slots[0]);
> @@ -171,16 +170,24 @@ static int drop_verity_items(struct btrfs_inode *inode, u8 key_type)
>   		 * items
>   		 */
>   		ret = btrfs_del_items(trans, root, path, path->slots[0], 1);
> -		if (ret) {
> -			btrfs_end_transaction(trans);
> -			return ret;
> -		}
> +		if (ret)
> +			break;
>   		count++;
>   		btrfs_release_path(path);
>   		btrfs_end_transaction(trans);
>   	}
> +	/*
> +	 * We don't need the path anymore, so free it. We also may be holding
> +	 * extent buffer write locks and btrfs_end_transaction() can trigger the
> +	 * finishing phase of creating new and pending block groups, which needs
> +	 * to update several trees (chunk, device, block group, extent and free
> +	 * space trees), lock chunk_mutex and device_list_mutex mutexes, etc,
> +	 * creating unnecessary locking dependencies prone to deadlocks.
> +	 */
> +	btrfs_free_path(path);
> +	path = NULL;
>   	btrfs_end_transaction(trans);
> -	return count;
> +	return ret < 0 ? ret : count;
>   }
>   
>   /*
> @@ -233,13 +240,14 @@ static int write_key_bytes(struct btrfs_inode *inode, u8 key_type, u64 offset,
>   	unsigned long copy_bytes;
>   	unsigned long src_offset = 0;
>   	void *data;
> -	int ret = 0;
>   
>   	path = btrfs_alloc_path();
>   	if (!path)
>   		return -ENOMEM;
>   
>   	while (len > 0) {
> +		int ret;
> +
>   		/* 1 for the new item being inserted */
>   		trans = btrfs_start_transaction(root, 1);
>   		if (IS_ERR(trans))
> @@ -257,8 +265,16 @@ static int write_key_bytes(struct btrfs_inode *inode, u8 key_type, u64 offset,
>   
>   		ret = btrfs_insert_empty_item(trans, root, path, &key, copy_bytes);
>   		if (ret) {
> +			/*
> +			 * Free the path before ending transaction handle
> +			 * because we may be holding locks on a leaf and ending
> +			 * the transaction handle can trigger creation of new
> +			 * pending block groups (which takes several locks).
> +			 */
> +			btrfs_free_path(path);
> +			path = NULL;
>   			btrfs_end_transaction(trans);
> -			break;
> +			return ret;
>   		}
>   
>   		leaf = path->nodes[0];
> @@ -274,7 +290,7 @@ static int write_key_bytes(struct btrfs_inode *inode, u8 key_type, u64 offset,
>   		btrfs_end_transaction(trans);
>   	}
>   
> -	return ret;
> +	return 0;
>   }
>   
>   /*

