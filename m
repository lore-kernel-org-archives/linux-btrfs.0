Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238060;
	b=xxeStkUOExiA7tK3RKMvgloKZ+uWV/O7Q7M9KUpeiIxI6ZMET/c4WMVHQ6P7ruRAm5N0
	 tHgEn/coXMrhZytz8B26e+WooheSmRXU1pHmE5JmxTCEBtJW7+n5wBHHsFQ3FPGDN6P7y
	 GuBulEaI6yd+UDByCYm51Z81aHr6XKU0I0nOVSHNuPaasfTuqZSWuPY8Bmeo0hWHnUleU
	 05DsVniA9vHXuhZjhScL/tVqJdmWzprqgTNhNxYQhH6VM6YyWFZ4C4IbXHZyTutsXv3mo
	 dYcxHUl6eKJclPSgnpi88FUfe5UNEsK/buk9sgfwxiAQvSoa/xsa7IeMTucsilKjAJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238060;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ej+HEpPOEYAqE5rpjAR7bHZsc/ruiv7X7+vxO4Yqse8=;
	b=nrpm23iDh93mxhI2uxz3Nip7auHL8kheZ2iFruhY//VvpImtOcNXRwzc+fpxfKpv4r3l
	 8hSOakGKGKBagL3uGKBVkIHCGoM6jQNJ4NihI8YOK3HnYa2qlXxmd1wN1pzmisXjfVf4e
	 pV4egUF4WU7sLkk9ahtaxTQ2+jJyOnwYVhfumX5DMC0PiVG6CXtB1nPA7L9wcWIjbWmTj
	 zxTSPIcYNKkFMhhnAazXzH14xsNkzBmY8cZdYvffOZi9ryWldJ2r8P6T6CvBZu4Kme+XW
	 SrVYTtFlTiCnV0rgXQ81vwrKjj4PJzfsYYxQD2yamdQzN87EOzi6XeXl3WiDNq9tPLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=Blbqmur4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=lESnKRQy;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA0F606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 19:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA0F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=Blbqmur4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=lESnKRQy
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 138F51D00189
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 14:00:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Wed, 02 Dec 2026 14:00:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796238057; x=1796324457; bh=ej+HEpPOEY
	AqE5rpjAR7bHZsc/ruiv7X7+vxO4Yqse8=; b=Blbqmur4IURI8PmOvpOql+2rhd
	/CDuBVYc5jIuC7TfkqoY2YjUD1oG+kdioLkkgefM5reUygS+1iagIyLJTEhA81IZ
	8Ze1+pfbX55fyqBZjvEdolxSRU/qlqbdWVSQntowaz3YalOHH6xOj1+fgUvvMBxg
	23ASrWRZwS9kH37ot/LuVmnUzOl1Y0Q8WZ0Ggeujpu4PA5FE8aSjUFO4fwWElCQv
	zLhS/rmGJbGR9j78DYacpYa7z6pgSaKEvJfQKmI5Nl3fl/4XLTMtyqzmcOJ+NW4y
	3z08AVsHnhJsJc0goAIfQlMgEGuBLFclxHSNl8ytwtFKl7omULykU6Roaqwg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796238057; x=1796324457; bh=ej+HEpPOEYAqE5rpjAR7bHZsc/ruiv7X7+v
	xO4Yqse8=; b=lESnKRQy3H4jNYMtBll/8VY7WfkBUnlM9Ldxr4HVDzX2pBBD8GZ
	dr81CZj6QEGww5cHnz1OB8pU1IqRcjsKW2pfCofA9sq9VwLNCT6xKk1b0A+lS11z
	aGuZx/nncurMOEzxnf9V3eYMqQdOX/0hvKiSF798HHijmplMuRW8dJBtW0xtgFAb
	pIJ8ED+oAdp5J4JraQLuTyZRh1pfgKW+/wcnz+tJ8JpiWw30CH7yeI/Twbo0s2n0
	boeYv6nh1FfYM5+qlINvp4M8GWn/oSFh0wUmyAZuUzvW5CRkZ/yeZw/VPbHqk89r
	IiSdDI0l1iANditL72RKOaWk70yFoT2FT6Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796238057; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:HypRM3r3IqE8FU2Uk+HJ3EUwt4+BgCexynmZDONxf5ytBQC
	bo6ekRSeDeqN7dvm0PlgGTy03JyMd1BHwdFF2KUPPkZ4as5h4Wt8dQGN2KFQnagh
	hn1hKJdv/759iUggz+R2yydGHIPjCcAxq7m35Gk1K7VRVwWgIIor4ikT7p5jly63
	aBIBbl0I6NoxL0T+x0+iCqR13YYviWcHlJpt4mNz7Eug5ZA8uYJiZ6PnvkvJTCEe
	OBNOR/D0juALN5LrfnjG2N2iLHsNSqYfbj0AlrswDycqGKLLBr2uyZOTgkBNkDOU
	WslsOmUbbcg9JHsy0rCFNezL6wgPduLCcjTczOw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7IlanobGXDbKMz9+QglGhZNpeezVdYJSvbtmK0Tq9Y0=:aTmS+9A9KvFeTFTK9hwaU9+31OuPvt1obJ0UXPgt1GM=;
X-ME-Sender: <xms:6WoQa6v7KvTQsmGp_Mfd9l_hoJC9xGwZTFjbMz8VOBvEeDC_OqmRLQ>
    <xme:6WoQa1dpoLiyBhO26x4s62LJ0z15uy_jTs3lWDC9rVgRqaPF3AddWv-xz2t9H2GtK
    TRUJdWBM0yplr7qMaCCY9uQP66ixk4lvTvaOIvrANZsy1bN4BMje6o>
X-ME-Received: <xmr:6WoQazb6bX36ZAJWCxKnk7FZ2JfWRt3POSkvcLuye6FI67Fs8_4i6vSv>
X-ME-Proxy-Cause: dmFkZTERjhEGORmhCQ9HMbe9EhT0OKlu++NDQi0JRiATYc74cqWESPC5U68NLN0eZppK3i
    sNfrQn8k1PSKHLg5qg7fwjJdlZXYOp//XUSgfvpxpOcZC6ylePdFuoiv1Cx3x4TFPVN24U
    UqULRY/hofB8JrdE6uhwHUcN8RKYAqSOouQt7NGiII7z07GoOABMiCIJZmBHMYb7hOVf1y
    0Lm/cZ3RXvvJLrOODqlfkp1/omjc6VQvms+YP83BScU/MFFupdbP9TDQ4BAJ3BYk8wRw7b
    a3+AeygOZ3tb3D7B3s6ei3ir+NGgtcZc9C01bf0uT6gS3JIQUoz2Z6s3uOcq4rPZpFd9Bk
    0/pHgYUEBYYzdK19b2BmRp0ld0E5jZm/15QOispI7GZddzSdkNIKoBIGGp3eWZRj6sYztS
    +IZcrd7WGJl0j7GoXJ1+irWhiaZrc0xnF6d/9pS/ss9PdlVlgPRa9KesvxjgIuZW1j1RrB
    MVGPP+UIotqQvBiwbbJP/KMV2WlY9vsGPh9GoVRXaDbN7lLChVrJkRg0QeFIJCJKAmUQc9
    wMtBoFLzNGkSIRJp040w2ZbGI2Cifo1tUwDR2awnSjWzjEN3sZZcJoRVSUUSyUn2Cq7xyn
    lILeEhhtny3bzlrr27SlwDRGm850Apydlf1OKMw897yKJiDeBDZ8isqzV5Aw
X-ME-Proxy: <xmx:6WoQawVWQty5lyg6MsrSMtqgaOHS3ZmNJZaaDcPx-DYHNzZK5qV9PA>
    <xmx:6WoQa9ib6e0ZqaCQDkr2HgoMY7SkwwsCIjy2birzlidQMeIS12BPLw>
    <xmx:6WoQa2VWM8f-WDPXvTABV9hVOndYby3sCpPuyUzFtq36VjVWFSheFg>
    <xmx:6WoQa8M5KwdB_0MdewNNqifBDPTv2jBSx4DZYLDEsyGEWJp88SNlMg>
    <xmx:6WoQa2DEz3YvDJkByLwNweDiBcWzmRknJD1UZW-EcnmbiOnrnzH4-Ny7>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 14:00:57 -0500 (EST)
Date: Wed, 2 Dec 2026 11:01:59 -0800
From: Boris Burkov <boris@bur.io>
To: fdmanana@kernel.org
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] btrfs: fix inconsistent state after failure to delete
 orphan in finish_verity()
Message-ID: <20261202190159.GA73843@zen.localdomain>
References: <11a351167825b335d04c258000331108b0e8b02a.1795717416.git.fdmanana@suse.com>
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
In-Reply-To: <11a351167825b335d04c258000331108b0e8b02a.1795717416.git.fdmanana@suse.com>

On Thu, Nov 26, 2026 at 06:24:36PM +0000, fdmanana@kernel.org wrote:
> From: Filipe Manana <fdmanana@suse.com>
> 
> If del_orphan() fails we remove the BTRFS_INODE_RO_VERITY flag from the
> inode but only in memory (in the btrfs_inode structure), while we
> previously persisted it in the delayed inode when we successfully called
> btrfs_update_inode(), and we return from finish_verity() without setting
> the COMPAT_RO_VERITY bit in the super block.
> 
> This means that after we release the transaction handle, someone can
> commit the transaction and we persist an inode on disk that has the
> BTRFS_INODE_RO_VERITY flag set but we don't have COMPAT_RO_VERITY set in
> the super block.
> 
> Fix this by aborting the transaction if del_orphan() fails.
> 
> Fixes: c349b233d6ab ("fsverity: Set S_VERITY only after rollback is no longer possible")
Reviewed-by: Boris Burkov <boris@bur.io>
> Signed-off-by: Filipe Manana <fdmanana@suse.com>
> ---
>  fs/btrfs/verity.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
> index cdd63af14c0d..8bd9f141f2f6 100644
> --- a/fs/btrfs/verity.c
> +++ b/fs/btrfs/verity.c
> @@ -567,8 +567,10 @@ static int finish_verity(struct btrfs_inode *inode, const void *desc,
>  	if (ret)
>  		goto end_trans;
>  	ret = del_orphan(trans, inode);
> -	if (ret)
> +	if (ret) {
> +		btrfs_abort_transaction(trans, ret);
>  		goto end_trans;
> +	}
>  	/* Now that rollback is no longer possible, set S_VERITY. */
>  	btrfs_sync_inode_flags_to_i_flags(inode);
>  	clear_bit(BTRFS_INODE_VERITY_IN_PROGRESS, &inode->runtime_flags);
> -- 
> 2.53.0
> 
