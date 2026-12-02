Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192438;
	b=if6V0/BzbYz+inTUsE3nQhy2fxuaAkdBx1SxuHuY38ukCM5xC/2vsYPPLTbCi3zy9Jks
	 l/+iyvvmu5At28CXc6fSdTbVmvIoE4h7EPB34YPMyJRHahlxuqa2WvETZ6cgydy2JQjqV
	 REwuadwXorYgvOX94usxIaco8pB/axg98C3KOCGHktdKq8mIDRm2g7B0xS14CFvx6rykY
	 B+jlUQkb70QBBBPhDWFYJiNvjuVMKDPgaExHtNSFnWje/4eIkz5NQh4qAr6vJOxuiwR25
	 K0W4Tc6LpJedMIYagm+o6YCd7u/Gu28LuIbK4sC/Q626S4hk74VIsvqjSbcejPprzDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192438;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=a8khpzKZO0QlxVt07svxPv9Ie5DsEUFFxvhoGPEtuWU=;
	b=TjtzkJ8YjKtLoRNrQkHj5JIwIMEm13EYmNE/8/CkFcbCQrVgbzU+tDro3ujRrcU79riq
	 /+JXtlGuPgqcFxfwwGnbqw/sFYRUmhL+4o7uqz0ESl1h5Swso20uR/5h3syAGGEer3WV6
	 vsnQsRjxF+GRt8wO7rQH7R2CO+P7/tQilBg1UZerDLElIQ6Fdc5bLDtY5V5o0ix2CYkcA
	 0r7b+HsI7hx4kaXZEe/MIeuTRfW1gE7BtMC3M5Qr4NyJ/D95sYlKsS7HjI8bVRPsYrK90
	 iWGar8PkW69qFvMshn4r2mVMfv+E4KhjL5kfIifoqw/F4630jGqwQBO6TCMevo2RMTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oUNH6APE;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F252B606A31A;
	Wed,  2 Dec 2026 06:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F252B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oUNH6APE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=a8khpzKZO0QlxVt07svxPv9Ie5DsEUFFxvhoGPEtuWU=; b=oUNH6APE/+z3nPJ1HcFpfFPmhU
	Dc6WxUKpdHY5cb59Rs/Ln6NOfvsrb5kxxPf6gENT+8qeDbrwbgtoQPD8QUfDsK+bDleqpjTHR15qK
	wPfLvot4lxQFs7yLs7YpsTs0SPOHDWnX2AXrn5VicVn1rSpjii+qjfLOk2DdkBaGUkS2tgG3dHEOv
	ep/W0MwLOs2kTm2uvLs9CHLH+A8nT9D6GGo8MRQLpECfDzMcqpEfYifGOZwTrDy7IxOw/+FqKWkim
	+0asUEms6Nsha0kP0RPyFGAVSOI/2nNdZZZWKTr8cg2Htu7RT/z98uCW9y/pOFZVkCwyJpPqmkV/u
	XgDY41+Q==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdhd-0000000ANZz-3Fy3;
	Wed, 02 Dec 2026 06:20:30 +0000
Date: Tue, 1 Dec 2026 22:20:29 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Peng Huang <penghuang@google.com>
Cc: Christoph Hellwig <hch@infradead.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Waiman Long <longman@redhat.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	John Stultz <jstultz@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org
Subject: Re: [RFC PATCH v2 2/6] btrfs: untrack i_rwsem before io_uring
 encoded read completion
Message-ID: <aw-4reI2xkbqsV1x@infradead.org>
References: <20261201062738.1047159-1-penghuang@google.com>
 <20261201062738.1047159-3-penghuang@google.com>
 <aw6IE7NugiMw2-ws@infradead.org>
 <20261201174124.3578350-1-penghuang@google.com>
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
In-Reply-To: <20261201174124.3578350-1-penghuang@google.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 01, 2026 at 09:41:24AM -0800, Peng Huang wrote:
> Good point.  btrfs_uring_read_extent() and btrfs_uring_read_finished()
> already call btrfs_lockdep_inode_release() / acquire() for this handoff,
> so replacing both that and rwsem_boost_untrack() with a proper pair on
> rw_semaphore makes much more sense.
> 
> One small thing: we'd want to disown before submitting the async read
> (and re-own on error) since completion can unlock i_rwsem right away.

Yes.

> Do you or the locking folks have a preferred name, like
> rwsem_disown_read() / rwsem_own_read()?

I can live with the above.

