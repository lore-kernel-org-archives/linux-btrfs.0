Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346696;
	b=MrQSuy3FAQzR/rXglTyRQmg1eDQVfw1+4jkH7tm/JGFuYwg3I8OPnUIyhF5CAwJjrn05
	 Pa6xrlqvUv4ASp6ouovE52PysYrab3pU9hCftTS2DLnyVvZ9Mks98J/HvkMYJIHhCBc2j
	 t63sXD42FD+ZflGkh5oc42GXMjUxgtb/qp49pHEvg50XS+LaohnBhQYaclFjXihDU76yk
	 guhocQVD21dr9b0cbooLqEG70218RiZUPVJJiF7JxAnzh4as38oRFkFZYfsRRNsyrDwa6
	 8e+EEMF8j1Nf4/0hdvDrOt+z+aviG61gvOwtgfkZ0sG6Cm4K3vIdGua4cbQQp1Zncaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346696;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=i2IcNYng0z8EzUR2sLSN/RC+m+juF8DjdyNUN4Jgj6Q=;
	b=4nwgE7S8ElJESwTPytQN2x8UgcUTSAggogw6g4F4Opuzlu1qa5QW8SUuGLP7nr1jy9Al
	 QS3lODleHqKXbW90ILFaqUYgzNofCSLpk7SApS+uliSja9tkj2EiwhFJxpoZiH7QdS7fA
	 EFx9eWxwiZsFFNKgRfy9qcwmOM8bEP4XzAisOXddAXQO3VN4fGbHv7jYCv2GLCDvdd5+l
	 lgk6Qxm6Qq2s4jy6UeqLJ2Oi7tcKDmpyU8qyQbp+05OmCqe1V04FKpo3H7tisR9AKmT1K
	 hPIvH4/p1qz4CUDmhDi+on3LeqtkgWlHdPJA23I/hgbl2ZLuAgdFudD1i71/3O34sGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b="Ox3bKdh/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="b9px6ry/";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDDC606A32C
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 01:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDDC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=Ox3bKdh/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=b9px6ry/
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id 19174EC0105
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 20:11:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Thu, 03 Dec 2026 20:11:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796346695; x=1796433095; bh=i2IcNYng0z
	8EzUR2sLSN/RC+m+juF8DjdyNUN4Jgj6Q=; b=Ox3bKdh/U9BsdLHEv0Zj7wa3ol
	R9bcH/JsZFElBjMaVzyVCfUgOWcUWsEIVmKgPBP7TxwuRnfsbgKtxGtVx+e/V8cR
	+eAFyEhvBzw3dCx62CwgGdPLNTR+5i4ekK/eWLmOb39r/yxZksvgPxILUhh6T2jD
	Y6LZLLAERuTq0DYOGv5R0vz9mIB12j0OG6sgfMwSuDeFyAqhGxWjwPTNtj7YiViI
	8mXplhxFc37h5BKDupuU7vb92vgZfxX2dE+J6tZnF6Qed06YJm/+UCf3VW5fDxpN
	6yIZ6k19Q2N9uCU3u1NyOynBwgldUWCT7M367PxyFKZQWdLNyVrF9ZtiY1WQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796346695; x=1796433095; bh=i2IcNYng0z8EzUR2sLSN/RC+m+juF8DjdyN
	UN4Jgj6Q=; b=b9px6ry/+7qm1gm0ihHoAamkJ7iIh794BT9pSyoeaClqZmTvECI
	Aw6M03heqdgvnyBuJbOdHm44qaP53YKtSfr+GvPdzyRTTQeqcz69slMeqI0uOq3U
	mNCtf3noFgJrdngHcoNdDyzMplDRi2zdAkvBdMdWrU2ISDytRF11iB/8JBiWBRiw
	8dtKVzUu0aiwEnz9O94b6/LkTA0XwMkNYABQj9UOcJ2ma+DYtH9/XVjQKCQ5uhVm
	CbFqHDizCunqwOIBanRMJUS7l2qQpYE5QgIl1KgHdLy6yvoDBFZZgpzEnDBoTFyO
	4ZMq0Uf7txFjHpLHeHVTHntihewWkMz3eog==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796346695; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:NPhi2e1bT0sNjcEySVpaxFoOZMcbL0r0BFQQ49j3hyoMCkV
	4RjKO19QAgDZAxHS/xvCsShVOU8MHnKneb6k7zL32O84dPZYxAGwd1ZQBxlf26Fv
	cJNNN2GSzg8BamQ/5ieX3CtvfQRxDncCV3XoSkdAIr7kxzrklMpfNL9OyNLioZtJ
	mKqGChJYA43btHvTR3ehfSgENL4HgTy2e+QwjnZXMvpdE6zKT8I+HHXCAa3y0GN2
	yrCj6dcJMuyeSOMkch4GGNyhnGYmKJt+Jf+33Yy9y69N4MsuQCvzELlSUMAflA2m
	dS09kAUvaDmlMf+ByCKbAQcIsiUxNe2tR9AbeEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:GExbYYhCmr+rIlVN2FqPonQIsvrzI0aOwxxxA/UHNfs=:Wmkc09zxCWu0idpJ74T3q+P9nFK3qDqmYSCsL2LjptU=;
X-ME-Sender: <xms:RhMSa8zJ1t625739BJmnwNUK0dTWlQj4ybZlX6sAZoYeU5AMwdfsug>
    <xme:RhMSa2TTZKNreudVxBR8Bc--qS2ir4c377xbEWED-BBLPc9DpbJWBb-aEoAx11Zf9
    gEtyd_ZeD4_aSE4Cpe0kjb1VPkZ3aNKKBalP6MWawx5M6dVKiefOGcG>
X-ME-Received: <xmr:RhMSa7_PUvS1ZqjmgkGky4b74GeO3JN6-PxWzUoY-045k0sbYIUIHsgz>
X-ME-Proxy-Cause: dmFkZTGt3gdT/xcea05dXr04fhIYFSPzCU7EP6P5BD0cR2H8UthW/H2uP30joUVdp+EWb9
    NtR6DTVA292QazcG3eKzZI73bG4Vv2gaJq7cskJAZeMJuXDqk4NZVnk5ivh8aE6x4AoI0o
    CLfD7JyRWCTZMMAFkeRGJw2iPCzqgBo6eyVFpmMiKaXe8n9Q3/wPmolhmExXtZtd+Z/vVf
    Aadpk/UMTQ4vVTTXfd0UuIsK6zP56VpXFCW35mN/CwfgjyNvFLOs9USWjFKx1EbAWTFHSt
    FAxdw42SLvk4Y1NIU04Sqx3NIaQotPcSWYw82R1AU5LtR0ATVC3r/497gR6OgWXLJTL5PU
    /QbsfsiMVwSyrUYi7Ta5e9tM5nukOL37/39XE0CJN+61ZsmnHSlDYeHJBLe1xxZClhxZ+z
    zneFjexbPIffhUT1pBgB1ltn5MsTKyH3zhpWQ/s/R+tO5+Mu6Qzdnx0w7W+NRTMKrRGovK
    nNJ1kYSG0G4g2kLBl8vC+tgIRZTAPaNc5FkJ8WTSae9L4dt+UewUZb+Q+IiQJGvYseThX/
    RoJOdJTsklnbpQp/t/JxCKJr0fJndt0Vg9/5vKHXyOq239FOg96MX3PCzpPQJx/CjynXjf
    8ht3pE4oUgsi4NYIzK7POJCcS8KuOVXw0nZ55GJQfd6p0J2qgveLfFJeA0VQ
X-ME-Proxy: <xmx:RhMSa1pX1rstZ_aA6SCeW6k9L2MR5ThzQZ9zSN-9bop3F1QAtf5E4Q>
    <xmx:RhMSawmLfAmXLffbg_kKW_8lCTj-AAv-xM5KiswIxgvsyXdvE9BYIw>
    <xmx:RhMSa0I01YaxnWMNWirVgtF08tN-Q92y5MXckJx6x7o9A7ykrLnMbQ>
    <xmx:RhMSa9w-JzrZHAJyujBp1zYxvRxU6JNlzeUPWKcLn5qWWS8J-AXvzg>
    <xmx:RxMSa8_4wLeNyuB9vtxpBgT4FU1T9PVus4rWZYyqFhKUEWP8UovbKoLo>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 20:11:34 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH v3 0/3] btrfs: prepare and move async csum generation
 out of experimental feautres
In-Reply-To: <cover.1795770362.git.wqu@suse.com>
References: <cover.1795770362.git.wqu@suse.com>
Date: Thu, 03 Dec 2026 17:12:34 -0800
Message-ID: <87qzfxyhkt.fsf@bur.io>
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

Sweet, looks good to me.
Reviewed-by: Boris Burkov <boris@bur.io>

> [CHANGELOG]
> v3:
> - Rebased to the latest for-next branch
>   Which has all the extra ordered extent IO waiting to address the
>   possible race with fast fsync.
>
> - Update the last patch to show more reasons why the existing metadata
>   csum offloading is not beneficial
>
> v2:
> - Introduce a patch to fix a potential data loss with async direct
>   writes
>   This is an existing bug, not only affecting the async data csum
>   generation. Introduce a dedicated fix for it.
>
> - Introduce a patch to fixx an ASSERT() false alert race
>   Again an existing bug.
>
> For the last iteration, the only remaining concern is the fast sync path
> race with async data csum generation.
>
> That is already fixed by Josef's fixes that added extra ordered extent
> IO wait, so it's no longer a problem.
>
> Now there should be no more blockage for enabling async data csum
> generation.
>
> Qu Wenruo (3):
>   btrfs: fix an ASSERT() race with async csum generation
>   btrfs: make btrfs_fs_info::workers to be a regular workqueue
>   btrfs: move async data csum generation out of experimental features
>
>  fs/btrfs/Kconfig     |   2 -
>  fs/btrfs/bio.c       | 139 +------------------------------------------
>  fs/btrfs/disk-io.c   |  47 ++++++---------
>  fs/btrfs/file-item.c |  15 ++---
>  fs/btrfs/file-item.h |   2 +-
>  fs/btrfs/fs.h        |  17 +-----
>  fs/btrfs/super.c     |   2 +-
>  7 files changed, 32 insertions(+), 192 deletions(-)
>
> -- 
> 2.56.1
