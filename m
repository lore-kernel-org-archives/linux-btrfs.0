Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931356;
	b=A8ArjHmWazO31om/lcVrBl8b53RzeF1eUougoc4+8cEdZgqXiR378nmttkLx0syTehtI
	 khLozlOghEqoDjy1RYITPYRccPkCrk6LjAz0Z0gPXHgaim5yf52rzi2Xxn4Gyu+R93fQp
	 xCYq5ewNV05/6aEbANQv1RIisPuX1dJ7IE/gvNF7S/2pKvNWBBmeQz/g9BO1yq29gfxPo
	 L6o08fgFJYhhUIKfZ5q4rT1bkFLKj19EuoyX/hmbbU+HG746E4vxrfF3IIq9DjqznqvHs
	 xly2MLQhmW1OLGyEv1Zii8w1nnuw3q4dLhKtcTAgYlbdj/QCbchLPJtUmh7zSPd/Fiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931356;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=OIiHuqXzUyojLwuEVTc45QkgwA4wS0jbalgQnm7Dl0c=;
	b=1M5UOwJnFESbkvWWscNEaSsja9dZZIUR122S2Vr48/q3oJGd8mKQZvFk3WtRU/Oej1FC
	 eOgdevO+uaccHqRylpbEskExmJQZLw51TX2ezI3Su+RMYzr2nLrYVtc0YOOw5b5VZKqZT
	 ZsXspu66epoiZjYnF1KAUByjh3gOrjgolcppnD1mE/GBZyA2vy/ZspHQ0BVKrmjSO6Llw
	 Q/cu1yKfW8dVK/+UoPflvkyKDJNqFbWAOP+wwbTCnopurnjg+Uy/YSJ4a1eGBzldo6ZAU
	 Aw+pqM0L+n+qRij/Y7QENp32wSeQoVL87/HXWQ9LMRrI0lBPRxkn5RN8+2J4tRp9ZsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=A6FJaRO6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HwF0xe8O;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0081F606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 19:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0081F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=A6FJaRO6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HwF0xe8O
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 2357C7A02B3
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 14:35:55 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:35:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796931354; x=1797017754; bh=OIiHuqXzUy
	ojLwuEVTc45QkgwA4wS0jbalgQnm7Dl0c=; b=A6FJaRO63tHfS3XLoNJdr7FmfD
	aaBvnX/f9rcPEZqLFCLayjqtguEDeRVCaeYrcZr8sazhnGkri8cifQ1oaPJPFbyE
	NI4ih6IcP1YSUgpArwE++EHlGJEVTQ3dU/Orm2Ydgj+bUclmYiAu8ZRIFbutXvCA
	WaSvyjF7a2b1T0eEmnKW6WRgE2jghF0CxhRJmKGfg3JRb4ADgY0y4XfamwaHh63C
	7DVl7V/GgetooXSq3upPYwm02ToxVagkVmzCNcds+v9RcXRyrlJhQO0H9L1Hbdlv
	MGqBbDdncAeYKzNacpkr9aD1SjQseXf8kZzLrUnhGeNPTy6vSKpU/9XJvUVw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796931354; x=1797017754; bh=OIiHuqXzUyojLwuEVTc45QkgwA4wS0jbalg
	Qnm7Dl0c=; b=HwF0xe8ONe+OobNKGbJyfJW4R5ulcJoHzS4DiY8XbK+4K3Kh3hq
	CdBRFaR58d9kCuHRsyVIMzhexXsM97W5dpC9qyZrYwY0LeWk2hNxSc+OzFkljsUI
	G9vgibjSudHLORZXEay4Nv0bNg03P6XcDB9q4xR8tF7hyZQrfyIlx2BNjrwnLnZU
	XuH6IhONQbW//qXjxsPsjFeLEfAmIDqWZAiXqi0xbb2PVsGnFjsbF5sBZZPpD/rU
	A8+TrhA1m9+TAzGcBk/SELYga6lr+39Rb1LBLyphh5PmdlTVZIIIdKLIloWON8lK
	BIpjiNx0YMIImz6crbmg2zUVpDEK3SASh/A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796931354; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:kHG65IAK0sOBcfDKAepzsoYTCfdk3SzYD/B+a1CS1jFsqcx
	+1bbbyPUPhoxkkW+PiIuGuehsNsxw+dLZ4sUsDuvpJKM4QmHd96VDagdtKaOcODb
	GPVfgA/7I4wOAOfaU6XylAuhsF+IBflM5h8ZTE2asbQaLBlpCEKvwxXCx3WRMqtg
	HAFST2P0B3TTli/Dqk08RFbPQoU5vjdkWnftxf+yZKuNDv3TyfOXumFQnYCQJ6ys
	b9Ihfb4MCbtB4VdcoMmd9owDWJ+OhDLk1IZkzLjkQZ5ADh1t4FQkQusFnRG45b37
	5iwuuowEUQ9EH6V4Hc7dMXo2Vb718yDVUlcPRVQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:NZI8NmtlEB3+g+6yqAyzok40vYCUafYU5Be2YT6cKD4=:BYHAA3UBNkQQJ0NwanaLcyD0coHEihpzMbBBKWe3feU=;
X-ME-Sender: <xms:Gv8aa5r0Hc8ferB1TtBdc5gic0JMHzQRzycqaCT4nYbeLpB4RrhA8Q>
    <xme:Gv8aaxohD_x3jx0QC5-gVuowsKoIbwSNU9I2NPo7eVtxgcWqH61FhlHyHpIqOGXEQ
    8F6yh3MZZ4spEwJ4lggIBKE7zdueqtnviL2cv0GW_usLyiq97w1d_gerg>
X-ME-Received: <xmr:Gv8aaz1qby5GwTv_GyiNjEXqHHMm1qgwZKICmGEh1X7O7g5gWXjJIRr1>
X-ME-Proxy-Cause: dmFkZTFovq19JPi72zhFvxh5tClwz4xwPs8ldiJeISzHDXjHGhG/npFuSVFCl4QIBWM0Xs
    JUsyqiN5t+nOP2dqwwLh93msLYoRYaQIH50ujvF2TEouy9CisKRW54oKgXy03jPPmGtFCd
    GoDKyHaal5yxQ7BZeu82DXLNADhFUsaI5Mmid3XzrDPq81x5KRsOgvw4kZ7v/tmi93BYFe
    meC6QjRUwV0b8UJN2quet10TsAc9bai/P9VDjw8dp/XVuxhl8eMxut59KKqS7ruJY+OYkl
    9Comjf9P59oKIvC5MexdSJuSa6GlXk0ogNMqPe/rfgy87wLMBony4Re4SVfdHxje21amIO
    uVTsfRAqpRTGxQMonIfqU6LVNQwUU15HqhaeKmY8km6e9UYfnzyO2o5FuW2Kq8w0MorDOE
    Py/j3aqV8qFhWCa91giYf33qn9frwaFF6GcmYzfQb9T3Xm8ho+VDsp1h/f/yZrWywwT9D8
    VE7XNLIvI/Mk79+z8RVE/j26Wy7bfI6lzpAMCtLuLvV7qOzc8aAfLEsV1bkvQBP0fWyYOh
    UiFChE1nAwLMdbTRB5VDPDHHCtIjxbYuBM8LBSdrGCSrekKIdGjKCXl+RI5tVFPhNaekA7
    L7kmMaibQOhe5UjCXpDg4JzbLjWjbD+rr4TcToP1kyETcWYL6aKu7DbvEpvA
X-ME-Proxy: <xmx:Gv8aawBT-dwOZ1Rh1pl9IvxRPY1gQJKmyH86njE2HXK1q7--WRc_fg>
    <xmx:Gv8aa7fUgIR6yrfGoVbfOBzkCquk_Kz0vu6jAesjAnORMQ4gaBpL3A>
    <xmx:Gv8aa1jnQpJkpqq-d9KWSPvq8sVSxIeCLlSYHZWkGwVhBrddFwqGMw>
    <xmx:Gv8aazpDCtNriRJFs4ZvnSNv_8xDN2UrYhZ2FH3q07qi9OrzK4h2Xg>
    <xmx:Gv8aa1fVG0gmsX5OJQZ0MKbI1W0oTTcP0XLCf22AN9r-KOWJbo5mGi3x>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 14:35:54 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] btrfs: fix race between removing a qgroup and sysfs access
In-Reply-To: <ffb49b107b0173961c3b217702a86170d27eb934.1796924502.git.fdmanana@suse.com>
References: <ffb49b107b0173961c3b217702a86170d27eb934.1796924502.git.fdmanana@suse.com>
Date: Thu, 10 Dec 2026 11:36:42 -0800
Message-ID: <87ecbpx705.fsf@bur.io>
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
> Sashiko reported that we have a race between freeing a qgroup (which
> happens when disabling qgroups, in an error path when enabling qgroups and
> during unmount and when removing a qgroup) and accessing qgroup sysfs
> files:
>
>   CPU 0 (qgroup removal)              CPU 1 (sysfs access)
>   ----------------------              --------------------
>                                       [sysfs operation]
>                                         kobject_get(&qgroup->kobj);
>   btrfs_free_qgroup_config()
>     btrfs_sysfs_del_one_qgroup()
>       kobject_put(&qgroup->kobj);
>     kfree(qgroup);
>                                         kobject_put(&qgroup->kobj);
>                                         qgroup_release()
>                                           memset(&qgroup->kobj, 0, ...);
>
> The problem is that we kfree the qgroup while someone else is still
> holding a reference on its kobject.
>
> Fix this by initializing the qgroup's kobject when inserting it into the
> rbtree, having btrfs_sysfs_add_one_qgroup() and
> btrfs_sysfs_del_one_qgroup() only add/remove the sysfs entry, and dropping
> the kobject reference with kobject_put() instead of calling kfree()
> directly. This way qgroup_release() frees the qgroup once its reference
> count drops to 0 instead of zeroing the kobject with memset().
>
> Link: https://sashiko.dev/#/bug/linux-53782f02-9e26-4c3d-b2de-467c4f019609
> Fixes: 49e5fb46211d ("btrfs: qgroup: export qgroups in sysfs")
Reviewed-by: Boris Burkov <boris@bur.io>
> Signed-off-by: Filipe Manana <fdmanana@suse.com>
