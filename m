Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238133;
	b=BZ6T18lI6g1KokUbjeg2iAmsYLtz8vvcT7MB63tJ31K561DGOjCaF7k9f0KD5ZAuHwLR
	 2f7CKZUkso4Yjd0nnzPgIsH7gMgYY39iDpZzCpqzsoRPBmIuVbOn/eEdeO5j1KbNzeUov
	 MWlTinhy/hse0ZNy/ip7N/ezHP4PMMKzCQrA0NA7Jcos68bsSSWbWt6AKs5S1Dq+xc6Zs
	 f0N+fWwoUWmZ7pGdioy/7QZU8xx1mmPWdA5/Lx9/HKbEEmja8riTyaDEp/uaqKa7opMsP
	 e8Ul3mNOMHlv8gt3V4uOUJwo7yvP6sOBgJt2m0v5/WdSw0VRkuX8af0IxyKslGRMvOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238133;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=m2VBsrWMDg4iPRl/iF8YRQonQw3HfM+W5ai6nH8T2h0=;
	b=SBr6CdGiPqSAnyLGTqBOec985ZN4Sp9ZhP2gZ+hlMKV79C06lc9XzmyADDjPVj3XuI5I
	 +13uCVRRuKNW75m8Z2gMGelL8J/LAls6m1bIRwhADAYUshmqoLPXs2uKUS6ClYAPRU1nQ
	 5uJjDSCn4y+1q5zLZySguSFvr3WS9snQswqSvHsk0+kViJ1shq0CujmGZE8EuBq7ESNVP
	 rSh2PBDURrzCorkYADNdI/DBfzeNK3ILHb1BSKM3h6rmGpobo5hGCXyfUQPgvXjl7uSRA
	 BHW/pZ7ZVsT7Xe8MLIeL/G8skVKAChdomZvJvo+cjBeYmQHMJf4NJvsZnXM8uojWncg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=VD5TMhIB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="NZBmIK/V";
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB6F606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 19:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB6F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=VD5TMhIB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NZBmIK/V
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 165517A016E
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 14:02:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 14:02:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796238131; x=1796324531; bh=m2VBsrWMDg
	4iPRl/iF8YRQonQw3HfM+W5ai6nH8T2h0=; b=VD5TMhIB8LIhRjcgdr438kOBFF
	oR7dY2niBFyvEJetnDR5xmYpXv2J966zcq1guYJWsUe4qmNZYN7lxlv0zRIZrBs6
	rqyQW/tpmkWiBuvrVPwNhb8E1rysxWpXSSzFq38qBdGE9H06D+b/5+FUYSy4Mueo
	IPdCvLi7pKNEzDUs1OmIv3FS3ZEFWj/XsvUMb0QAmtZSZuy/NWrkF9r65GyMrUrZ
	KAmDxeEHgBUQF7XDW6mmOLgCrIzJ9eqlZQ8T8bQychBH1t2Omn3pK2M/QrA2Jd77
	2cghQtRhxdj1M9nw9MNeKM8JODeq6sCbF1Fq7rE+aUzii7q8xrzERSWIpXRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796238131; x=1796324531; bh=m2VBsrWMDg4iPRl/iF8YRQonQw3HfM+W5ai
	6nH8T2h0=; b=NZBmIK/V9xffge2Kf8/fFW9EPhgPRwvBVsQe57c+vOZo1zkKqoL
	iI71SaW9Qv797fn9G2gLTYNHEDpwB8pMfFIo4OzYbFHX+2oOTdlDUA0ZsxNswLKZ
	5a2FFLxM1JgEQR8+g+kxVLIB9mDb6U1MU0QEKGcwDw5K9p1CVIdwFzTW0sAkNg5k
	fGmq7Z+d2O2PxYprBoF/X8qFH4L1Ni3tvK5IAwpm2xkgSiIWE0TjRJpmm5YypP9b
	9yIAk8N/4B3/921d+/ZXvzCsioj914YtzxM1h9N+hrXZYjRv84YqAPcjzG8OsOFC
	059Pqyw5a9wIqPcndP3s+LgyWrmjgRGcv6A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796238131; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:FxmcXRlZYrgYfSLPlQL1lnrpjGYFYU1aDtpZsG3LiKeLjxf
	JDKYmEh05wmA0NyBLdHUOBGPjU1Q7HtMAYsJS8SaEEhFKIzCar6Xb1hIZ8r2GFUZ
	8CdgQHjEGrjTjkR+4NMbDGGQ7JRT5Fv23wpUe22O0zOtesjEvJkGKOOgEMRdBLJa
	wQ+dQ5xAAW0S/lJnh92nyF0uDcoBLikemKeCVcA2PFK5NIM+SHGfQTwg6mJx5AfH
	TblmW3fcwvwqlUSRm4tmBhzzcgI4OD8CfBFcVqzQodNgvWsOdyX6/jKsEXUwA/1K
	eqxWYumGIYz8b6p3ch9bbxrrEnEftoS3p3F0ypg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mq7bVJSjWrW0boj+yglw/OobbrZqUZ7Z6TRl6WTrczY=:HepiOqBwwSmaoaQrgH/Am5zVF30aXWlUgBERRHOLLqA=;
X-ME-Sender: <xms:M2sQayqf1pT2MEwR9g_V1Kybf3Rz8mQIC3Dun5g73l8iOYvi7ltq8Q>
    <xme:M2sQa2ogrTFUyO_tdHVcqfOt-5GhVnv5RxQEBtb_SB_lsykYeeu-rtgxGxNpsttBM
    4nhs_YYOrmd7HVxzDHeu5VS_H7QvjYimEPZszj0kTdr9WdwPMx13os>
X-ME-Received: <xmr:M2sQa03_1rPET6WRrHNcetXud2FvwFmHsIbMlLE9vncvC-NzvpYXh4NX>
X-ME-Proxy-Cause: dmFkZTGKNNEd+WF1NeJDsaLcm3mnERAmC5+msVP/O53C8D8weiwhLt5JqE/WFcyoCq3ZMG
    NnwpUpeSna/nCj5ixGBKuexHb0ahR06t3FJUxnLs9fXhKFlzXpjyj1RuEhFDlwN/tf+q4J
    ZBN3RhJyD8S1UTUiE/pSiCz8VE0EfpJOju1JIcJbH6YXpt5xVSExZBhztqz5OMVfGtAdCK
    D7RUzTg18cWiHBk9ATUC1cjwKHDcRzPP1OePGUA3f/FSWi6LAnQvwINdxk7r46ZYQdgLn4
    OqwjWzmux0hW3pIYz8jElkDCdt4rXxpaG14m/gN9oIKxlvmi5bSR9WAq2Lok69BC2VOPuC
    uj/bEJjFt9Fo7Ps2wPN49zxE/Jdq0vgtyn+AS9k0pvWDlTXIgl15SfSaRDUdvbCYGz1lQt
    Y8sDeLsIW2BCYNx5ztbIN+7uWV6lR8H3DrugxmJ1mIaChW9xfwVVltC5J5MwUk1DAlZXe/
    rN+KpQBHyicErreLRW985bx0YVNY8xIZ/RMP6LhCY0Hvg6zQDdH0M/8Fp7GIkBdFEgx8nr
    RRk5HWMK//WWR2mOnKzIRNLJ4QWt+tkV//yemasBKdwNzeXjchyTC7j36ERBthb/ra7bui
    5NwvdLiGrVK+35mSZ61tf5XeHy4P5DYSiTknX2/1occTjB4U3onqzRl+j10Q
X-ME-Proxy: <xmx:M2sQa9AqwATggXEC-sCkMP1uYXRjavzB0vAo7Vq2Ni_Rgm6CQLbwcA>
    <xmx:M2sQa0eYz21wD_W0cBI-sgVvzqJFJRuOAKzSlGDz9NvJ7UGLJKoaig>
    <xmx:M2sQa6iLP9WKI7ERKsAWTaMvSn7EGRd8_LKkRCAE0nSftOWNAzHL4w>
    <xmx:M2sQa0oZ_C1kNw0oTbj8nNTQ7DdgKzOJb6Dvp9uB4GCjYe5tNxwE4Q>
    <xmx:M2sQa2fzgc1ISfv3JqnNJsbXj-ZMKtgkzQ-fsUSHboCfhapmMPMgf4xV>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 14:02:11 -0500 (EST)
Date: Wed, 2 Dec 2026 11:03:13 -0800
From: Boris Burkov <boris@bur.io>
To: fdmanana@kernel.org
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] btrfs: verity: don't end transaction handle while having
 a path with locks
Message-ID: <20261202190313.GB73843@zen.localdomain>
References: <78a91fbf251780a13130fbebbf09784c26d0b3ff.1795717429.git.fdmanana@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <78a91fbf251780a13130fbebbf09784c26d0b3ff.1795717429.git.fdmanana@suse.com>

On Thu, Nov 26, 2026 at 06:24:21PM +0000, fdmanana@kernel.org wrote:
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

Reviewed-by: Boris Burkov <boris@bur.io>

> Signed-off-by: Filipe Manana <fdmanana@suse.com>
> ---
>  fs/btrfs/verity.c | 38 +++++++++++++++++++++++++++-----------
>  1 file changed, 27 insertions(+), 11 deletions(-)
> 
> diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
> index 79ace98714ad..cdd63af14c0d 100644
> --- a/fs/btrfs/verity.c
> +++ b/fs/btrfs/verity.c
> @@ -126,7 +126,7 @@ static int drop_verity_items(struct btrfs_inode *inode, u8 key_type)
>  	BTRFS_PATH_AUTO_FREE(path);
>  	struct btrfs_key key;
>  	int count = 0;
> -	int ret;
> +	int ret = 0;
>  
>  	path = btrfs_alloc_path();
>  	if (!path)
> @@ -154,8 +154,7 @@ static int drop_verity_items(struct btrfs_inode *inode, u8 key_type)
>  				break;
>  			path->slots[0]--;
>  		} else if (ret < 0) {
> -			btrfs_end_transaction(trans);
> -			return ret;
> +			break;
>  		}
>  
>  		btrfs_item_key_to_cpu(path->nodes[0], &key, path->slots[0]);
> @@ -171,16 +170,24 @@ static int drop_verity_items(struct btrfs_inode *inode, u8 key_type)
>  		 * items
>  		 */
>  		ret = btrfs_del_items(trans, root, path, path->slots[0], 1);
> -		if (ret) {
> -			btrfs_end_transaction(trans);
> -			return ret;
> -		}
> +		if (ret)
> +			break;
>  		count++;
>  		btrfs_release_path(path);
>  		btrfs_end_transaction(trans);
>  	}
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
>  	btrfs_end_transaction(trans);
> -	return count;
> +	return ret < 0 ? ret : count;
>  }
>  
>  /*
> @@ -233,13 +240,14 @@ static int write_key_bytes(struct btrfs_inode *inode, u8 key_type, u64 offset,
>  	unsigned long copy_bytes;
>  	unsigned long src_offset = 0;
>  	void *data;
> -	int ret = 0;
>  
>  	path = btrfs_alloc_path();
>  	if (!path)
>  		return -ENOMEM;
>  
>  	while (len > 0) {
> +		int ret;
> +
>  		/* 1 for the new item being inserted */
>  		trans = btrfs_start_transaction(root, 1);
>  		if (IS_ERR(trans))
> @@ -257,8 +265,16 @@ static int write_key_bytes(struct btrfs_inode *inode, u8 key_type, u64 offset,
>  
>  		ret = btrfs_insert_empty_item(trans, root, path, &key, copy_bytes);
>  		if (ret) {
> +			/*
> +			 * Free the path before ending transaction handle
> +			 * because we may be holding locks on a leaf and ending
> +			 * the transaction handle can trigger creation of new
> +			 * pending block groups (which takes several locks).
> +			 */
> +			btrfs_free_path(path);
> +			path = NULL;
>  			btrfs_end_transaction(trans);
> -			break;
> +			return ret;
>  		}
>  
>  		leaf = path->nodes[0];
> @@ -274,7 +290,7 @@ static int write_key_bytes(struct btrfs_inode *inode, u8 key_type, u64 offset,
>  		btrfs_end_transaction(trans);
>  	}
>  
> -	return ret;
> +	return 0;
>  }
>  
>  /*
> -- 
> 2.53.0
> 
