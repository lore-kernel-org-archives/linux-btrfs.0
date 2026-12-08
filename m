Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750734;
	b=1/vHdO3/I36hvT+mIHjuOgqwCDbZ6BSi7zvVV/5J0RKuZq55OfukFE5S6wi99TmP++ZN
	 IG+DAaAElJAuUne92yTdkgC6TRxYFhGU9U9WJAPpO1hxDdjhLpQfCwwwiENuJWs4Wa+4n
	 B85KT5fZMUM1ARwsX1njMy6/edpJN0h5tjous9rKFibaSEGvk7qPRcms+P8xDOBvivbWb
	 axUJ3W0tp3QjotyftilIbQfsQNio8HSypeXDsbLaf9kqNBwtKDBa7JT4pDc0z0ty6hFC8
	 klLh0z5GTjp5Ke+feSl2PAbgtVbxvy6YBiiSqKpq9JqbmxE2zvp9PCn8ofMjQnZReNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750734;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rPtyf7h2/hcA0Xzxh9nhJUjdrDVom8O/07pqp8sZ3Dg=;
	b=KDoxUdl4wgKQ889RZ+IC0tMBxNq6xUCvAXQIC211LfHk9aWDqjtR/Taq+sUW6KHZ0Y0i
	 qWYLamq47HPQXkBVdSrSIVAI7I/oQSmV7kSYoKPbSiGEeJc35/cn1Ybskb/EWGWu5pM0u
	 xqaxB8Jk5kjL2f4igAqRFIXherqJ8X7X7MDkheXBZt/Js+p4oUWtLfu3zNUKc/QrxL9iy
	 yYxcpvgcwRLVRsP/xUzokp8bhfb9lB/sgPajZNMFczdCrIxzPjRAnvKKg8iTq3mHXlbBv
	 2WfLJY/+4Y0UXuqaEchOItZB0OVEpKbq2ClBJLZ5Fk7wtTrGoVVQlMrFV+EA2qY8gfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=bOrjAkzz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JG8tH+fJ;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039FD606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 17:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=bOrjAkzz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JG8tH+fJ
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 29AA61D00294
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 12:25:33 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Tue, 08 Dec 2026 12:25:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796750732; x=1796837132; bh=rPtyf7h2/h
	cA0Xzxh9nhJUjdrDVom8O/07pqp8sZ3Dg=; b=bOrjAkzzTkPOCFyWCIBKqPAnPm
	yoiYNBECfulE1VJMxG+4dm4biYtGLSFQ5+I9THBs7xXE+1fTDkmqwnf/TWk0ARtu
	vjwNpLtOSLC7LpjOxUfSW+vp0J0ZT8KghiGd/tlGEKMae3WeNqcCEiGZ137MkY4J
	FP7SO7hXa/bcm6QTxe4C20lekHBTYumSaUWki+V98bDSWZBurA41u1ODK8a8XL1e
	ajNB/mpQmlCDKvrfB67B/1bw+DLEPiL9oqK4ptFYQwnLFznNyJnAYCFhL6jJdCTe
	eC9M8ZuOpI4ackd4+8M9U09Ms8mszDb8puOxNqBBsRL+BZhWvq0aHhqg3fmg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796750732; x=1796837132; bh=rPtyf7h2/hcA0Xzxh9nhJUjdrDVom8O/07p
	qp8sZ3Dg=; b=JG8tH+fJjgx24mcmBO4jt63HjCd1fIINx7rAU1RuK8lHt/3cO8C
	orboe301Qito+jKF+O6mCZOADRmZTrzm95ksHJVvKFWcUl6yu+CjmnYnaL6zzw3I
	Ayv+fguzWUaaUg7jdNCvhUip7SOKQ97StYgHXrEQbHLH02389K+03OUnKO7/1KpC
	Cq/dgdRMjv/IUVJuvu6gN8WrRxnHWuoQzAYsQvI8r72BlhblgNBWtJXfw4/75ERx
	M5RwN7LV+MMntwTBXiip81Og6yfLmEODtZ/7ZU6zFTL4iwTP5ft06xadQN+Rpu2R
	y8ulmN1QfhgJlvCkPbmxtUR1np91a2E0lpA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796750732; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:AnW/tLoO8pr5AGO8zjtFcNm4w5iF0wlF5Sj6XuJUEduvKnN
	jQmprNm3i1nMBvpK1xhozuuoNBCQRt30Vnhz8HSMU1Hh/yHlgM2df5WsJhfY9Y2i
	zb4GhBXHcYY7s24zF6UT53gPLlaLjupEAT4UQjt0k6Nwo9A983Fu3Qhj43xoB8S6
	kxtGx21Jpk6csifFRWfeVLOczlXnBsdjgfrQ8qTeBdYRbfQBEjP9oFuwgs6CTk7J
	FIvIG5nbN9tYbZhxcGaL/csnoJZS44cSh1yqmKFBYhFrWl2S8c+tCfFacVaym5hl
	pr5z7y7kXumxjWyw/ZCAMwOY89fQSSE9p3l4Ngw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Xiwo1CYE4uSu0iToHtqPKlkRHi0oNb8kDMeSImTQqTk=:EQu4MutqflUH3Go2fCko5iSWTnH3Zicjto+TGqtZhQo=;
X-ME-Sender: <xms:jD0Ya4FTLNgIEO0fuBjcR3kYFMabKSky-xUyidUMWBNthxCXFOb7xQ>
    <xme:jD0Ya5H3m5-9qsk0D0dDu4n5r0XQaN-zEfOnqTxM2KUfbv497kpgfwQT8eD-ku_cj
    NhZsGVlrkSJ3RU9GoqmG1kHSogNhsGjxhHKw4LDa8VbrkvTnXru3qo1>
X-ME-Received: <xmr:jD0Ya1Mq4nenFVfbU6Fk5XOf2n4uu7J-GrBejgrokerpGiYCXeetlahi>
X-ME-Proxy-Cause: dmFkZTEeoKVHPN5ATdK5QE/VAF0fK54y+ONoRog+lyjQDUMAYaT1q6scI8BLnpwkyTC6er
    31zNtOLdL6/HDYG2bgQ1qpLPmRRfo85QMGYvNeapQZhhYfQQ47rLoEGR6oPxO1eAtizhzA
    qkgfqqCr9/lmT6ycrcprK4tEobCI7A+yDYbQxtMHgatwnx2V4rRS5HXZVauppvefJQaDl8
    KDOTovCcCH+aVZh2onA5561Rvz/SsrovJ6lcekkkCVboZoB59S2q6NOfcLYl2EWItoahPA
    LYCN8o3M0xU7Odad50PMihJiAHz3na2nRSPsoZ/8831SjJxEymCKI9jP1yoKjPMH2XWChK
    jpGnON++Npji5erIHs8p7yfbRcd2VOcLNi0RovgyNUPLS9xuIasRV5iUzwaSXyQq8ZiCgR
    i4vHZMDD91kkAmo5TmAHfkYtYALu0DraQHZD2FDibAaO895SlPmScN7DlulCHTEYaTs8eV
    bdqoINDJZKseWH0PE/ZqqNMVq586zvFdRXzEYhZ8I1fnHk8nUHIF1JxBEMDFYvjakFdwQO
    zal3X4w1MSlrUcVVaYOpiHbufqNh6wm4A/O8ssTIBSsbXBJ9jxFIrwQGgDpZYNlV15MoRc
    lZ8THhXcpEAMisc7i0tCZGirViVSCCC6hV2Sf/Ly1PvWrIQnCvWwKGf0mCYg
X-ME-Proxy: <xmx:jD0Ya4EYaEbDRbrDdQZWXh5HzEw2e8ReGH8OWpD3-e0GsDT2rOYVMQ>
    <xmx:jD0Ya8NeFWN0CebPLExvlsxjFrNLol2tSI8JfpmN-6TZPeu9tzlLBQ>
    <xmx:jD0Ya59LLzyy56DGf_NO5HBQeSmS51s005PoxW9C41q2vjXjcJllWw>
    <xmx:jD0Ya4QakiTx8rdyCRW5L_K3oQYF71xs1hFGwrjoTIRdWV0rHlS-Dw>
    <xmx:jD0Ya8W2fENAUyXNEk14Re70d3JKbRX9uOdEp_iDmBaaDInVDLlKjn9o>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 12:25:32 -0500 (EST)
Date: Tue, 8 Dec 2026 09:26:24 -0800
From: Boris Burkov <boris@bur.io>
To: Zygo Blaxell <ce3g8jdj@umail.furryterror.org>
Cc: linux-btrfs@vger.kernel.org, kernel-team@fb.com
Subject: Re: [PATCH v2 0/4]  btrfs: scrub: support low bwlimits
Message-ID: <20261208172624.GB4119804@zen.localdomain>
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
> 

small update: I think I have figured out a reasonable way forward with
the throttling, I am going to revert the 3 throttling patches (leaving
the one fix which I don't believe regresses your workload at all) then
submit a new series which I think does the right thing.

Basically I am going to shift around where we do the throttle and assert
that there are never any stripes queued when we pause.

Boris
