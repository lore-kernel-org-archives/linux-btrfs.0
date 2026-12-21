Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875341;
	b=mN+hk0qFF3JYoNZVqzC/GYK/xNRLbGQLQCkdoQcZWulpQv21rpGX9P/pxwxNEGer+X3/
	 RgzDlEqwTw/qtACSdnAYKIoOSO600BARkgO7Zix3177kNrhE1omRZ9pTvWAxVaYXS6A5t
	 Gp9tt/RQo+5AyvA/3gutPv+iV6+v15NOy7rKcG+VW1MHnZuQotFoqvZNe667CzUolpBT+
	 Ba64S0SKMXZgFPK/qGzsDHDKHVisZTE/qSpMx0pFdQi2h4J8kCj3fvFLLvUZwMxtHYUe4
	 s84mg3OxvSzvv0bGpTU1bkQI7WKtbHmVuHRgkxWVOrdc0GRz8+/26olep080tw6KWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875341;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=0C/UjUSLo7X8kKgMm1mnL5YvE+Th/RbF/8EhM4xMqH0=;
	b=I6nTJMcQWb4vaRz0ZIBKeQD8mzd4xXs91lGX4mHen3VbPRVqx33++0tFkQAtuskaFMPX
	 vpdqDv/odvT0XBYbwrqpIb31fCXm98pvEpMOCiOP/ONUXcwfg8cwJBeqGtOu8JqUV/oN9
	 Ipn7Wv70EaWpomQbso8QbHmaBvJS+x3cUkj2A05NlueeWM2DiJ/H/zqE2zK3xyTqk4wP8
	 Gm0Jmzpwf61JZe1+1QgByaAWqbUoX56dHNUyTyaecgd1cUY8fWp7Jj7I9m1aSryfeJbnz
	 ZlxNCrMMb5WOHF6VIA6e9i9soEAijJ+EIBoCjP3km4p93X3xOBZxgf33XA5kwMURNAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b="AUPTjt/W";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RvkjWYHn;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDC260D7430
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 17:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDC260D7430
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=AUPTjt/W;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RvkjWYHn
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 67CFD1400239
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 12:49:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 12:49:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1797875340; x=1797961740; bh=0C/UjUSLo7
	X8kKgMm1mnL5YvE+Th/RbF/8EhM4xMqH0=; b=AUPTjt/WfLy/QiO8qrzUpV5QMY
	CbP+4FE93Hm9udUjjvORzVQqzCSzhMu2BHBpAQnH88A9LtRihfFw0E0+EXd358EU
	x55Cxyp4mQsqfRG5hRWWmrChXdyH7ZMtbDODrpqKcrvVF2nzs+lIzaiIL72H16H+
	MmhYa+WhcvXySSyquX2yjKnvqA3UkMmnmS0m1AEYfH38pXX88r2R85RNsdNp9WFy
	kpe2IS4+dZmyBVMtInPTEO9esZvj6hi49py5u4ltugux5rAealtLhYnoaM37ITxe
	9TRkUcDJmjnvNID6YoMUaEZ6L+pRtuyPUJHeWRHew8aSkf1OHzuvCXzyVvNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797875340; x=1797961740; bh=0C/UjUSLo7X8kKgMm1mnL5YvE+Th/RbF/8E
	hM4xMqH0=; b=RvkjWYHnwgRiLSe2UXpgTdGQBjK230naAfkGvxwsAf5ElgP8p3M
	vAZ3bl7w/VDuTfGSGAH9qEPXmC97nscdPkNSbsbhSyT5VK3Vy22uXMA28DfJlI+q
	Jpa6wBjRBXCKJ2IytaryU4fLTMWLiDWD7MKmKYK/YUz3/n4dj//kXsotOlgwGjQx
	hFyFiFhPHACPV6RP6JM424aLP6aX4HIUu5OoHuTF2Cl5asnD59lo/gYOguXruHEh
	mcNulu73NXSUcrIXoLLhtkyQXXt9KnAZjUNlj9VHMa+AZgwWMg+mAX4QBWSIQJC6
	BnaGJlLBg9u6CEyQiO+rOE0kIq8Qzi37ZYw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797875340; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:B0v1NP9hfOd3OqV1bI9Pe5zWVnbvNGnaQZvwrj4evwK/DkN
	cdGd8vvQdDK0bpDd2NGeyUTQAXKzIfP9WhR+Fpc+UzZ5wc+JQd4tdjd1NqdO9iz0
	dK1q7ksP4KvTq7OoVn5I1tv96222ehYWpSLDPFB+LdeEYck83RjEqa8bHrQtt9nU
	gdeJWVPjVEEkUpA/oxOTwXOpIWzCYy0sN1VMiDUuzsQgZju7bfvensZZH+l7hSel
	1ZMfYOloWfm0ZyiPO18NLSM633ZUsWCORsc1a6ztn9ruCL1oIkHY0akxlafyKnV6
	gEtc0ipITmac1DpzgoOOdnmX/9kMHBfdP5thtuw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IDvp2ORTWvFtgm5C17pBMeOskTXtH4LPOtMrTEGdL1w=:6l53716FdmSFPhs3tpvNXK24J0HAvjGF1sp96yCFQQ8=;
X-ME-Sender: <xms:jGYpa3wBVRPjtJDti5Jg7ubwtw2P0pEACTBUWDiI0oL2CR_ILNSRmw>
    <xme:jGYpa1Spall0Yua0vcDH5Ihz5wG2_TMOk2Id0_ucXvGsKZHFGhia72o5d0-doiB7V
    S051MQzePCq_bXsDdmXycfDcTJBgdiIKsxEgHhlFAhUbsC_-Uoxlw>
X-ME-Received: <xmr:jGYpa--GRAy6fetIYMn6fUzSKCvD-HAm1JzS-dAPhx9_u3q-61davtJM>
X-ME-Proxy-Cause: dmFkZTF/fCleaUU2RwPyRA3XW+FYhupzYLNbI1YQVSe8MJgyMbqgIPBPb4nfxUd//7OnDp
    AicAYslRi7dV5trZxvhDm5BIn5AkiEXrufoAT3d6yIPpxwPQU0yupEHipm92l5PEfr3OSf
    mEz5U4EapBkNcdm/sJV14CX9HsZTFTsUj53DF0oJtx303+gI5v5Wwkjbc3lqqd6+GFKRG3
    ZhWfikFstAjSD0nEDy5cI9orfnrlgkoe24AfAm8ER24IXRYBxvX6l6yLHbigmj/4fFRn5n
    BFCCdfVnnEQtHtsexc8YUKNuVexfG/QwLx7/B08r1WFm1usLgqie6ulN8zhmLalmwFTgSw
    XqCIbs8pe4izcLVqt7c6BWZqkylMycKyky8I/HTExnFhtpAOto7wFnqCJ5Dn4U41RBY7S5
    JiSeLZkEPWiM2W8Rw/sLJU2f27pNkJoL6rjMsO4GEQgg/21NI41PzLVlPCPP4WPOSnk9AI
    /MfQAek5y8osGETl9M+p9NG27+zMvy6EUmqH/mrefNpbHySxSJJMmgbjwfD+JQbEI5PjC2
    iaQaWMokV0/TGGFNcKpRRN5x2Pl6hyvRjdwuPl+7einqcY1WMAVKU5LC70oamNWajEwFHj
    NpmvvP+4KNTs4Dr+HaWN+YbxHe7nbXoOnV8N2zvCfaDuHHsfTgTZPyl8Vq+w
X-ME-Proxy: <xmx:jGYpa8p2lpgMzsG4THPxyrmZ0gmk68e-m49GTs2ImHBN0CusmxlnLA>
    <xmx:jGYpa7mNyL6sMzkTWnnVF-lBJrYnAo6a7CV9Wws3cKDu13NjcY5amA>
    <xmx:jGYpazJ53Bxl9vErUDEhG17pmkDKwJtdc7dRw_k3B5JheOOBwCi5DA>
    <xmx:jGYpaww5b1A26x0ckz5HnXHTqK1GTFUjYsY0WQEMKZcfmGQOwJWoCg>
    <xmx:jGYpa_8RFqkU1zFXyXIl9U2deMc2ligLiXxrWm7B-XJmf3nYmC8dBIQG>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 12:49:00 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH v2] btrfs: tree-checker: validate char/blk/fifo/sock
 files' size
In-Reply-To: <f4d967ed3b8bb33e30cc6bae17e53ab3a42a3294.1797546501.git.wqu@suse.com>
References: <f4d967ed3b8bb33e30cc6bae17e53ab3a42a3294.1797546501.git.wqu@suse.com>
Date: Mon, 21 Dec 2026 09:49:29 -0800
Message-ID: <87y09iwml2.fsf@bur.io>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Qu Wenruo <wqu@suse.com> writes:

> For char/blk/fifo/sock files, they should not have any data on-disk,
> thus their size should all be zero.
>
> In theory their nbytes should also be zero, but log tree is an
> exception, where nbytes is left untouched.
> So skip the nbytes check for tree-checker.
>
Reviewed-by: Boris Burkov <boris@bur.io>
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
> Changelog:
> v2:
> - Drop the nbytes check
>   For log tree the inode's nbytes is not filled intentionally, only size
>   is properly set.
>   Drop the nbytes check to avoid false alerts for log tree blocks.
> ---
>  fs/btrfs/tree-checker.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
> index 6ad9fbe7bfdd..ed29444147d4 100644
> --- a/fs/btrfs/tree-checker.c
> +++ b/fs/btrfs/tree-checker.c
> @@ -1373,6 +1373,15 @@ static int check_inode_item(struct extent_buffer *leaf,
>  			return -EUCLEAN;
>  		}
>  	}
> +
> +	if (unlikely((S_ISCHR(mode) || S_ISBLK(mode) || S_ISFIFO(mode) || S_ISSOCK(mode)) &&
> +		     btrfs_inode_size(leaf, iitem) != 0)) {
> +		inode_item_err(leaf, slot,
> +	"invalid inode size: size %llu expect 0 for char/blk/fifo/sock files",
> +			       btrfs_inode_size(leaf, iitem));
> +		return -EUCLEAN;
> +	}
> +
>  	if (unlikely(S_ISDIR(mode) && btrfs_inode_nlink(leaf, iitem) > 1)) {
>  		inode_item_err(leaf, slot,
>  		       "invalid nlink: has %u expect no more than 1 for dir",
> -- 
> 2.56.1
