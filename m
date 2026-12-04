Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425559;
	b=kSxcn4JUDha3+yDlXzF8JxniNwGt/V0CMVYAU9ZrHQrddBxjEKfMcrjsdx52CVVmAh9x
	 dLItWKDU4pusP4OLC0Acd0RTnPrSfCPglxoxAOb+mDUfuJE6eyNWrLeTjWeHIqUMXYdTB
	 tCjNnXBGtds8WnNROLMyybzIp26W5TmLAFlEDmxm4F8DZB1VXTvi5yhbFmY5iIQhYOFqW
	 PKnPqmru/i62JBQZs0dfl7cCZ83c25/M2GHv4PppWpZMm2uA90MTRqUsjDRu4LXrZ3TF9
	 uSd7jgDg/cA1SpORKkRtKWax35gyzBhKkwCJ0xYVfBfP1upGK/C05BjbhyMePCgQoUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425559;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9up++k1HPNCclhYOZ7ET/oB6isEmVX5kZkNEez2CKCA=;
	b=QueWKcToO9j1dqymrHAAPYYggBBUpFyjwv9QdZ2V62eMHK5YdFbpk10GKQEgFOKYjRMx
	 /jvaZsF4GXZdD3Q9zEideRSxBPM1dUw4h/w3HHqcR2JdN+UYTWTq513a8PsooKnbnmshZ
	 rdp33jZeIK8loEn1dHM+moKeW5QLp7VkpTbBTm03PJ/oZIFaqOIi34ynGKdFllPYpnc6t
	 VQZZol0xeVYe53mqpjIrNmRNKWHbacM3n7l06xYefGloMOHR22I2DpBnTsfi23j8pheCy
	 Qz1cx4wpNgNTvbPEjLpGuL3ALXvop2xAIXyO4geGi2ojO109y+tMbxQiI4CD61MQpUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=psoJa99g;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V2z3Rq46;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B866606A32D
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 23:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B866606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=psoJa99g;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=V2z3Rq46
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 1C01F1D00044
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 18:05:58 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 18:05:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796425557; x=1796511957; bh=9up++k1HPN
	CclhYOZ7ET/oB6isEmVX5kZkNEez2CKCA=; b=psoJa99gbdV04g6WlkFlvhAleS
	9TFvILYlQ59O4GjtlRlHP2YlPmAEzJXSBxIiGNrHgtG+QjrNMHNtwlIvJknmfIKF
	xXZ25ubaJGOyF0XUhtdSjzL81d4tmblWND3ueN56CRypaW3y8oFquMMT5V+TesPG
	0LvG3uYzADmQ3x04zIwD/IYm7NtIiyhka6Ue/qfzB7lcZjizJCsY1iw3NhjmdxFR
	Vb9yKr+BCRLIqgiZVSyKcEaQ4NDp3FxTBu5poGaWAaqOPTmFKUIXh5laZJ32MikU
	yWF/ZrJFAs7G0ejDmAYipIqC4rm9DQj5Yj9/IVsBPd13IyflyKELeT3n7bUg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796425557; x=1796511957; bh=9up++k1HPNCclhYOZ7ET/oB6isEmVX5kZkN
	Eez2CKCA=; b=V2z3Rq46mCf+kNmRJ8s6V4FZmTSIlv8YFQpHTbvoBFh13INYYfM
	+mJBXcnOpK7uM6Z5xp4TSAtHHEdDuArYIchlJQg6nxsVQgrFEw7lZPsFiYLFBI5d
	WBthrslsTkcUWo9NQ48lCtm3qVoTuH4BRJUQ40Om4qCcT7bhGhZ78IjhvX/pGijb
	WccZxC0X93q8YK1HeEwZ7dOqkL49J3Vos6wsV/8hOG6mo4PUYabFUfe5Sy0+9yOA
	C25LfraWsOGQfwuQu/3fficXKB6z4dxqZJZXYDuYIAyx+EPkv2OWQggdleHmQogO
	ykiFzQUbba4RGKw6f3FPlCMGaeOnaW84E1w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796425557; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:uSXkF/TgQYYyxdENx5Z8//0zv6y7yftBus079BPdj/I/mIi
	8+CivG964kYPo2+GOQnDmpRFeqKCMWmxOKWRPYYiqTlGH09rfqHz4M2DnlkaXjDZ
	lY1XNiwEOjqh6MRR9ojyXDsrPNTnyo2ZNFSYeHkF8uGyp9lcMGflL2OnV7Osh3yt
	o9jVJlEkwRNvq0VGaiP6nyHAOTSz6b6qMAUCofRlK152ujB7PbeiMZuxY875owU5
	M7VOcsPSL4OF9xwEvVgZ02DN4pR3LGaJgo5dJg+JrZGeRraYZFkuneYKpIQa1OE/
	iQkINUc/i5TrM53ncos/fL/xZMq9LzD7YFjGrig==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:XB4ZpdZirZHtQgZMpVF+4x3jD0Apfx+QNDHMPjL5/wI=:RRHNUaF2YUf4v9wBr7m9M3sReAiyOsOQ0LDfBrp6NN4=;
X-ME-Sender: <xms:VUcTa0IsN5YVWTyq8Hhn6nCFVaZ-EloaM0XTjn7ANsV7pcNKZNZk9g>
    <xme:VUcTa76n43hjir2J2ePNYyqujyEChfz4qelz3izHeNW_FI-UzoFqcCT2138EHSQkE
    e0gFxDabuHOO_DO5ykq4l4rKLXc4o9SWBCstCRv5qYAd3L7ntFMLnJ7>
X-ME-Received: <xmr:VUcTa3ybLNOVb_vde0uh7ReFn1S5ZQUmQWbLEouzvBZMEuLUzIaFi2AL>
X-ME-Proxy-Cause: dmFkZTE+bSRPHLPzBhzl/ZV9L7eWQHi6GAetBBEjmkYcmfpltETGnB7efiFLvtjqOT/KuY
    fvFFD423745NJINJSSfJzaBrYpNv7yR5Az98Mth+/9W1nlsoYPQutDbypH7r9JGVcpM61C
    reO8zaFF4g7iOKeMPLnuwd8hmunMGOzgCiWJ21tkLV/fpJTkXmByrE7pRDL1wN8Fo7YjDc
    wC5YbQPk6L9Kc5fV42fIMwxEfs8/WP/BMCLdpr7bvcopoXuW7y/N0BXvt7h2cXmQzJ8b/J
    CTWmr29IjLqyFw0nfiBnacdd6/TnHZFg+AK0ujpvgdxtqnno0w5pKDmqInIgS6PsXu+nLB
    7aJdMLrS7hGGQnN1ARfvMtjwrANZSAPmw4JOF9z9M+QOU0dtkO44ylgHVUCGsOOtgBxP/j
    TU2M7T9mPqNoXznW9wMfKj7KI8R7W8q8nPfZzMolw1wL6D0YecuRmAPWBz6QTGGPmjKzBv
    z6L8yiFSLPS2alZDBHiqvhxMAzSGIxBku/mGYrMYLXOzy09m0Q2izacsTqTI+5nyvHzFZW
    hPi30dkgMb5TP33atfSaflQ+oQUUiJLFoIa2cZXh1HKWqXBtmdGt5V/9KyGHxP6FSceoe1
    gPSMHsi9rB2CrJ5vIlM2G4peu5wXUoK0TvzGcObFZMhUcz7hz/+WBO85RsvQ
X-ME-Proxy: <xmx:VUcTa_YckeZ6UjoUJ3SC1EH3B6Km1njjPPwWU1motfr8baJdRG8d9w>
    <xmx:VUcTa5RiaQApUdgXOSTZhbdOC0lConOUAL8aH_tVIT7v6Tk6hTVxyw>
    <xmx:VUcTa5yxDnfMsUAVv4qadfqTCXkS3JCPkNHBTza3Vc9uuD1XKwTSQg>
    <xmx:VUcTaz3VjVZ0ogffGzoFWq7sWFIx5nMHOhLkPM87uq7wSzC8v-PYrA>
    <xmx:VUcTawKbOws5VB9D9Xdn5jr615nj7DvGfjFRvd7FBjY9YAhbR7FW5-S6>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:05:57 -0500 (EST)
Date: Fri, 4 Dec 2026 15:06:55 -0800
From: Boris Burkov <boris@bur.io>
To: Zygo Blaxell <ce3g8jdj@umail.furryterror.org>
Cc: linux-btrfs@vger.kernel.org, kernel-team@fb.com
Subject: Re: [PATCH v2 0/4]  btrfs: scrub: support low bwlimits
Message-ID: <20261204230655.GA1483985@zen.localdomain>
References: <e1054d9ed9329c82ddf8466ad29af01e95c146dc.1796087540.git.boris@bur.io>
 <axJdSAXfqATtejwq@hungrycats.org>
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
In-Reply-To: <axJdSAXfqATtejwq@hungrycats.org>

On Fri, Dec 04, 2026 at 01:27:20AM -0500, Zygo Blaxell wrote:
> On Mon, Nov 30, 2026 at 05:14:32PM -0800, Boris Burkov wrote:
> > Improve the scrub throttling semantics by implementing it as a cancel
> > aware sleep wrapped in a pause.
> 
> TL;DR there is a pre-existing scrub/commit/discard race that this patch
> series makes worse, resulting in device replace failures and spurious
> scrub errors.  My LLM agent found it when checking this patch against
> fixes for one of the existing bugs, then discovered the other issues
> while testing this patch.
> 
> This patch puts the throttle sleep in a pause, so a commit can run while
> stripes are queued, and the throttle holds the remaining reads back long
> enough for the commit to discard their blocks.
> 
> Scrub cancel doesn't interrupt the pause, so under steady commits a cancel
> can be held off for minutes.  Making the pause return on cancel fixes that,
> but the scrub then submits the rest of its queued reads while a commit
> may still be running, which can hit the same read-after-discard failure.
> 
> Test failures hit 60-80% with a 32 MiB/s limit--not even particularly slow.
> discard=async lowers the failure rate, but it's still not zero.

Thanks very much for the report and sorry for the regression.

My plan is to keep patch 1 and rework the sleeping/pausing a bit in
patches 2-4 to solve this. I'll CC you when I send that.

Thanks,
Boris

> 
> 
> [curated LLM analysis follows]
> 
> The pause lets a transaction commit run while the scrub still holds stripes
> it filled from the old commit root that it has not read yet.
> 
> scrub_throttle_dev_io() is called from submit_initial_group_read(),
> which is reached from queue_scrub_stripe() and flush_scrub_stripes().
> With patch 4/4 the sleep happens between the stripes of a group:
> the stripes before it are submitted, and the ones after it were
> filled by scrub_find_fill_first_stripe() from the commit root but are
> not submitted yet.  1/4 drops the paths at the pause, but not those
> stripes.  During the sleep, a commit can switch the commit roots and
> run btrfs_finish_extent_commit(), which unpins the extents freed in that
> transaction.  The block group is read-only, so the space is not reused,
> but it is discarded.
> 
> With discard=sync, that discard happens before btrfs_scrub_continue(),
> so the scrub reads zeros for the stripes of the group that come after
> the sleep.  On for-next 4e4ea25ed954 vs 1382d88402c0 (patch 1/4 only),
> discard=sync, 32MiB/s limit, files deleted ahead of the scrub: scrub
> failed 6/10 and replace 8/10 test runs on the whole series, 0/10 with
> patch 1/4 only; 0/10 with no limit or nodiscard.
> 
> The failures are what you'd expect from reading zeros: "has bad bytenr,
> has 0" on tree blocks, data csum errors, uncorrectable errors on a
> healthy filesystem, and dev-replace canceled with -EIO on the first
> bad metadata sector.  A bpftrace probe on the discard and the reads
> put every logged bad block inside a range discarded while the reading
> thread was paused in scrub_throttle_sleep(), and read 0.4-23.5ms after
> the discard.  None of them fell in a commit at the existing pause point
> in scrub_simple_mirror().
> 
> With discard=async it is rarer, but it does not go away.  Async discard
> only puts partly used block groups on the discard list if they hold
> only data, so the exposure is data blocks, not metadata.  do_trimming()
> discards free space in read-only block groups too, and a block group on
> the list is trimmed when its discard_eligible_time comes up.  That is
> now + BTRFS_DISCARD_DELAY (120s) when the group joins the list, and again
> when a discard pass over it finishes.  So whether 120s protects the
> scrub depends on when the group last joined the list, not on when this
> commit freed the extents.  If the deadline is already partly used up,
> or a pass is running on that group, the extents freed by this commit
> can be trimmed well under 120s later, or within about a second.
> 
> The throttle is what makes the scrub slow.  The stripes after the
> sleep are read one throttle interval apart, and each interval is
> another pause and another commit.  The last stripe of a group is read
> up to 7 * 64KiB / limit after it was filled, counted from the commit
> root it was filled from.  Patch 3/4 allows limits below 512KiB/s with
> no floor.  So at about 3.7KiB/s that is past a fresh 120s deadline,
> and with a deadline that is already partly used up it takes much less.
> Anything else that holds the scrub thread up adds to that.  In a test
> with discard=async, a block group queued before the scrub reached it,
> and the limit dropped to 64KiB/s on data, the whole series failed 1 of 8
> runs (data csum errors, uncorrectable).  The bad sectors were trimmed at
> the group's first eligible pass, about 120s after it was queued, while
> the scrub was in the throttle sleep, and read 8s later.
> 
> The async tests also showed a second problem.  When commits run back to
> back (file deletion plus a sync every 50ms, about 6 commits per second),
> both scrub threads can stop reading for minutes: 2 of 8 runs in the
> first test, and all 5 runs in a test that cancels a scrub making no
> progress for 20s, with stalls of 60-205s.  For the whole time they were
> in __scrub_blocked_if_needed() called from scrub_throttle_sleep(), i.e.
> the scrub_pause_off() at the end of the sleep, waiting for scrub_pause_req
> to drop to zero.  None of the commits had to wait for the scrub, because
> it was already counted as paused.
> 
> __scrub_blocked_if_needed() does not check the cancel flags, so a cancel
> issued during a stall took effect only when the stall ended, 42-188s
> late.  On patch 1/4 only, every cancel returned within a second.  So
> under steady commit load, the paused sleep can starve the scrub and
> delay the cancel this patch is meant to speed up.
> 
> The same stale-stripe window exists without this series at the existing
> pause point in scrub_simple_mirror(), where stripes are queued but
> not read.  I reproduced that on v7.3.3 with discard=sync and fixed it
> in our tree by finishing the queued stripes before pausing.  That fix
> does not carry over here, because this sleep is reached from inside the
> submission and the flush.  A possible solution is to move the sleep out
> of the submission path, to the top of the scrub_simple_mirror() loop:
> 
> - charge each stripe against the limit when it is submitted, but never sleep
>   there;
> - at the top of the loop, sleep without pausing, and wake on a cancel or on
>   scrub_pause_req.  btrfs_scrub_pause() would need a wake_up() on
>   scrub_pause_wait for that;
> - when woken by a pause request, finish the queued stripes, drop the paths,
>   and then pause.
> 
> A commit then waits only for the reads already queued (which are
> submitted at device speed because nothing sleeps in the submission),
> and not for the throttle sleep.  That keeps the goal of this patch,
> and the scrub is not counted as paused while it sleeps, so commits
> cannot pass it indefinitely.  To keep patch 4/4's per-stripe pacing,
> submit each stripe as soon as it is queued when the device has a limit.
> 
> Separately, __scrub_blocked_if_needed() should return on a cancel.  The
> agent tested that on top of the whole series: it wakes on scrub_cancel_req
> or the sctx's cancel_req and returns.  In 19 stalls like the ones above,
> both scrub threads returned 10-26ms after the cancel, against 42-188s
> on the series alone.  But the scrub then leaves the pause while the
> commit that kept it there may still be running, and it went on to
> submit the rest of the group, 4-16 stripes per run, all filled before
> that commit.  Those reads can report errors that are not on the disk.
> So the canceled scrub also has to drop the stripes it has not submitted:
> complete them without reading, reporting, writing them to a replace
> target, or advancing last_physical.
> 
> With both changes, no read was submitted after the cancel in 10 runs.
