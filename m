Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374279;
	b=ZhMc2doIbFy9PAd6fKt4x6vH7bzezPgEodkJNY3xoSTtpU5JRJwGlAo4OR43pZyMarkJ
	 KICrzshqT7V8drK0RAw5oOAJd4pwhxF6yUoLGxR+wlIfvGVmpb1xhNIDrJqP5klJY4bWH
	 eQeVrCW4UyE7kaUxIz3JDyyJQW3eKARd10Fqt0XwzwAkXdE5CRtEKePgPAu8MFPLwR22M
	 R6x7Eqda5odn6WuuRike9PFRDctJHisqyd1SKDtNHQs9uWXCgnvxClqAwsa4N5YdQ4B9h
	 rYiLYEmPNGxCgVUSOjvgfnR7bebf6NBYTGVnvDmRJBcqelGiE6vFJasUmmouq5cIRrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374279;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=BiuQW3HLEZIof0ErkrUpLxodnSO9w5W/pUGsXYNWIt8=;
	b=c9wzsxu1YuQI+3SYPo9PcuVcKLdBtGZTT9srVW4Xuyxpe909GqqCmXJ9q+PF+u44FdMC
	 hERRdu9o7d/y9nUEB9ONsBM4GyDmB7qOU76YCCj6aN8BFfd/kgF8Xq2A/QLIv7oJlY3L8
	 Hfg+r3FkmtvkzDrDGsu80lHUryYe0mnnAV158065LssBrsO0xevznkVL9TnSXYOoqM2Ky
	 lH6Tf2sBY6g6Vx3AQsXojdQwy1agf6PBCkWRs+3GBbPHsE7cJYlSjQ0HqtadfzUFnFpKk
	 qfa9dC9WnfVHigfMj9ttrB/2kdLqeFpsmqBbHmCNen87Gr2AbUJhjk1vJWwOWmZuaqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=laXXa1e4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gVpeM8Nl;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59632606A326
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 22:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59632606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=laXXa1e4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gVpeM8Nl
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5EBEA140019F
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 17:37:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 17:37:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1797374277; x=1797460677; bh=BiuQW3HLEZ
	Iof0ErkrUpLxodnSO9w5W/pUGsXYNWIt8=; b=laXXa1e4zdDtigXu9TNY1+iF2N
	f2nTdQbaF3hNGsTTlJKtq6P3gnnZ6nv9KgGy7YpToYaJKuiA4y+D5bfZxO3bqgDZ
	SHA3xSXkZDxe0Sj/1toKKwRcNkijJb4r0xR8KmVkIFfh5SnVnqvyCY8+vK3MMC5R
	xZQDrEegOLieOprNWDr7j2tvV4eMutkN5wnoFz0Ag/s+j21zDwXVkXBRXTmWXBgR
	Q+o0iQIWJuZ88z8io3ESGl/cEoGWI7mqqUsrZO3nqgOaqjttk3CVH48z/BhAhcdu
	GKpabXIUd4pfpv3TYb34E4bIVb7qft0grEmARFlKgPzMqIDQIbif33atnTOg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797374277; x=1797460677; bh=BiuQW3HLEZIof0ErkrUpLxodnSO9w5W/pUG
	sXYNWIt8=; b=gVpeM8Nlp4mAJbPWgaye1d80ocpdQTIv7bhlzsZ+AlECs+lrowv
	AXeoR/nXjcnHx9WwpAPNx1B1VCOP6DXVnhScMk9vftzG67PDBg9WgUQidVLyt1pM
	w0TKY3IXDjdpAVmIXpmG6aI0UPbaneUREpAIVLqFHcjln6gj3ETavgh6n4qKwlDW
	JVqHFYhnsmQRnp4GGyTNFmm9HJLDQtvDGLToU+Tg7l/IoZM4EhO0Kd8pO1G6S2ue
	iFbP//4g9b3N9ghIyMbFxLOh7q54r75fNSlFvUx1poPScgMmM5pGZYlLFqS7Tk+3
	EdHessL0fM5zJVa8yZjEEdXWfItGE0mDHfQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797374277; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:t9ikAb5WVxRyNP5ku7y2aJHs+v2/5zJgxi0omNcnkyDzi1g
	XLFf5FiJO2/TntcNsV6L+rVAPq2IHpEKrviKCxPB19ptZHGLSzXd19jZzdhvHox0
	ZSITYrrnm8tSjt7WdsOl+aiWa3hAyvU2GgiU0ojDiC55vnra0RdL4Bxa0mb0w22v
	cSWJfSLSsRniDc+hMJvrNpHYUmX1U+vqf3PAZ2DYTFJs7GHuUlrridDFte+3r6a8
	3QJyUo/XrsZF/0ZZpWgBK6gbHbtRp0SqcPaivjT5pYJuPZ+zT5+GEbmFi0vMUQ5M
	Fngq/6WQLFAo/4xajonSjNCduIx5HlhyCeEuHhw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QqVqm0CCK5i0SouTgwz9yfXuhcwqgaKa78eHq1KHR5Y=:JHT8BPAUe7AFM8Lnkjrx8fQEVr5434lpb2mU/+avF9U=;
X-ME-Sender: <xms:RMEha8ua4S15eZPW495imNT7c0vax81fIjdkrb_do-EDMmeHADlu3g>
    <xme:RMEha3RYZdAWzAI1IewETryxOjRiOWVJ3dZC2F5zmbD8mBe7urpKdMIkMYYNX01t0
    _VFJW_Ij6lT9ZE9_EhCLd3tPzIXDae9E5Cqyrt5QnMy15LDn7SVDV_E>
X-ME-Received: <xmr:RMEhayMX0JijfBstuwHHyWkxnEE5zy_4cXcdrgMWYRukVFemCQaMhuOl>
X-ME-Proxy-Cause: dmFkZTFCWxyztAyCjqWNoScFJNp+zYW7U3vQKX/LUgQtslPb6F9G611mkkvzPOS5GB1Fz8
    Ue9Aq26ViGY6FWxhN6hXemdgfwGIcP6pwFva3TlHAcVy5Ip+GicrSKm71HCpgr4ns9Jz6S
    /lHzKnjPt/xXK6a1AAIOggeQE+aSXOGfHWoKMQduP8wn2bEnb+cG3WdPymm5YG82jzqrrm
    TgtqFpv7BeBIBrs8QQ5s/uF1dYOLgqj00LCiaAuKpeuHPUVWeL6+zJ+2U4pfF/5ocFxcSD
    dioHGgjW0QcnnRTpoSpmXDP0lv+89KHQR0gXurdLz65BER9xuats4pesGakKNeAVeEtxYg
    wPGJZvtlZUE6A/WtVIBPXhSty77435ozL/8KDKfupChJ2IDmr8hZsWc5h0MXOoa1TWQ28o
    l0GQYKhsw39nuZQWh+w550BiiJjJP5zk3HbuH2UUzjsNwDmUBUmkN8G/u0CM5EN8TrwOEe
    Ln0tkHH+XtpaKmVBwHY3Z1A/LmThZ5nAJWuniTsxPUyYanSUhBi5ItRoaY8V15sVDoWTq3
    Z7tFIWuvwla+8jPpav9AzRUGa4caQTBAESIgfV7r/nFWSbRdaE26H3IoNENamINfB++eMq
    BDZ7qTO6hU1akP6n/jGXfhmraOOli9I3mruu6oGJgQBa1kh2XKPeD5jL7Gow
X-ME-Proxy: <xmx:RMEha8aZPQK6Si78GE8m62MzAkII135YUgl_9uQKw2eDd3IoDmV7rA>
    <xmx:RcEha8xw1UqAofXkAvN98oOzpVa8i4TX4eyu2zm4REFi8gFd9FqQSQ>
    <xmx:RcEha3I1dZ9veqo4O9wTHdUJMs4DelMdN3QNfoD6QRxRQJGCQaaDXw>
    <xmx:RcEha2rAFveBWifLVPpgxEBRNFuniniRXULRf6PypbNgnwemt_EGmA>
    <xmx:RcEha8NYVk7kFUi22TXooyRcGgdb3hvJnhRgdKRpcUW_cb2UbZ6asSE0>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 17:37:56 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: fdmanana@kernel.org, fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Filipe Manana <fdmanana@suse.com>
Subject: Re: [PATCH] btrfs: test rename exchange with subvolume stubs
In-Reply-To: <35ae48a4921b42b89843f00b24608eba25f4647b.1795799439.git.fdmanana@suse.com>
References: <35ae48a4921b42b89843f00b24608eba25f4647b.1795799439.git.fdmanana@suse.com>
Date: Tue, 15 Dec 2026 14:38:36 -0800
Message-ID: <87bj6mxj83.fsf@bur.io>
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

fdmanana@kernel.org writes:

> From: Filipe Manana <fdmanana@suse.com>
>
> Test rename exchange using subvolume stubs found in snapshots.
> These operations should fail and the filesystem should continue in RW
> mode (no transaction aborts happened).
>
> This exercises a bug in btrfs that is fixed by the patch:
>
>   btrfs: reject rename exchange operations with subvolume stubs
>
Reviewed-by: Boris Burkov <boris@bur.io>
> Signed-off-by: Filipe Manana <fdmanana@suse.com>
> ---
>  tests/btrfs/365     | 49 +++++++++++++++++++++++++++++++++++++++++++++
>  tests/btrfs/365.out |  5 +++++
>  2 files changed, 54 insertions(+)
>  create mode 100755 tests/btrfs/365
>  create mode 100644 tests/btrfs/365.out
>
> diff --git a/tests/btrfs/365 b/tests/btrfs/365
> new file mode 100755
> index 00000000..5d493451
> --- /dev/null
> +++ b/tests/btrfs/365
> @@ -0,0 +1,49 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 SUSE S.A.  All Rights Reserved.
> +#
> +# FS QA Test 365
> +#
> +# Test rename exchange using subvolume stubs found in snapshots.
> +# These operations should fail and the filesystem should continue in RW mode (no
> +# transaction aborts happened).
> +#
> +. ./common/preamble
> +_begin_fstest auto quick rename subvol snapshot
> +
> +. ./common/renameat2
> +
> +_require_renameat2 exchange
> +_require_scratch
> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +	"btrfs: reject rename exchange operations with subvolume stubs"
> +
> +_scratch_mkfs >> $seqres.full 2>&1 || _fail "mkfs failed"
> +_scratch_mount
> +
> +_btrfs subvolume create $SCRATCH_MNT/subvol
> +_btrfs subvolume create $SCRATCH_MNT/subvol/inner_subvol
> +
> +mkdir $SCRATCH_MNT/subvol/dir
> +touch $SCRATCH_MNT/subvol/file
> +
> +_btrfs subvolume snapshot $SCRATCH_MNT/subvol $SCRATCH_MNT/snap
> +
> +# Source is a directory, destination is subvolume stub, should fail with -EPERM.
> +$here/src/renameat2 -x $SCRATCH_MNT/snap/dir $SCRATCH_MNT/snap/inner_subvol
> +
> +# Source is a file, destination is subvolume stub, should fail with -EPERM.
> +$here/src/renameat2 -x $SCRATCH_MNT/snap/file $SCRATCH_MNT/snap/inner_subvol
> +
> +# Source is a subvolume stub, destination is directory, should fail with -EPERM.
> +$here/src/renameat2 -x $SCRATCH_MNT/snap/inner_subvol $SCRATCH_MNT/snap/dir
> +
> +# Source is a subvolume stub, destination is file, should fail with -EPERM.
> +$here/src/renameat2 -x $SCRATCH_MNT/snap/inner_subvol $SCRATCH_MNT/snap/file
> +
> +# Test that the filesystem did not turn into RO mode due to a transaction abort.
> +touch $SCRATCH_MNT/foo
> +
> +# success, all done
> +_exit 0
> diff --git a/tests/btrfs/365.out b/tests/btrfs/365.out
> new file mode 100644
> index 00000000..390f4458
> --- /dev/null
> +++ b/tests/btrfs/365.out
> @@ -0,0 +1,5 @@
> +QA output created by 365
> +Operation not permitted
> +Operation not permitted
> +Operation not permitted
> +Operation not permitted
> -- 
> 2.53.0
