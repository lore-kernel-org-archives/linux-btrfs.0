Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589595;
	b=uMhUHuy00LW4tEdjbhOvmPGPMbtBrmN9R2F+la4VudUOlD0ftd2zGsFUwVSBnO0/6iCq
	 JNd24ghNRiSxLNYE3xDSEVo0xzG7V7EpOvOgWMIFYxY/HWKGzGBMwLEPKU7p95DxHIUrq
	 Xc4jnMbEZHsqcsUb7yktEHQaDgkn7uB+JujgyXSe2XLsH9Qw4QkFLdZvguLqAaEaFJzK4
	 +EMvTLjhAsowOHbWGvfQsIPgO5lj0BBjJJonpJ2doTqjR/EQAjAtQaBJh4SMwgPo1RNSd
	 Q1EqWLwSfX9WrpbPFhcAguwHkcY8vZK+tK/jbFDAI6j5FJuPJx4urI2TB17aOX+itaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589595;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z2MB5v+6lx1DFqP9lz0Tq9hwcOdi9MoXYRJPNRRQOgE=;
	b=VINOjhFO0Wohtph8jBGABu7wB4RSXGws6sycKZO3J/rDhesIiFF/de1MeVUCdKATxbu8
	 vnDjE7KKpveq+pTQ4RucUUpCVhyX3W9rBloixDFlNhdsPvxHQ3vxM7NqdNR0Ii6gqZLPY
	 CeRaFJc04XfyKYJ7jxizM6VYv8uE0I6So6OeH6PmdmqG6L7haKctOTbUeJ19fjZxzibI4
	 zPXilIt+0TOPefGzfOhdx53Ty92niWlrp/1N4swGbYOs1wW8TZ82mBgimWoO9wTfqvEHo
	 EgbUzVrC93CeClegREBcGH3OHTIeNzepb78hiUGcJzSj930+347pwIFsY8JFYBmwy4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZkQ20G0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE79606A32D;
	Fri, 18 Dec 2026 10:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZkQ20G0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0405F1F000D9;
	Fri, 18 Dec 2026 10:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589594;
	bh=Z2MB5v+6lx1DFqP9lz0Tq9hwcOdi9MoXYRJPNRRQOgE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WZkQ20G01KkKQZxaImPVFI2FHShInQMJQ2QWK+WbBQgvSWXMK2x4EcCwaGLr0cwZH
	 pFsQwsTMT9haPX+g3vrjeIMJZiUNHMb4ZqTsPInVlgLybvq/Dwky0noeIUJ1O0q3f3
	 iLK+LBUOOgk9TP2Wee+8aPLdW8J+ql84uBv4q/VPBjbaAWgbPWXe902PDPzjaZAl7e
	 kNvUqwowGJTN10KvwNTkdDAJSoFFt7T8is4CuuvsXs8vikRoRs8x9syPBQpTd+7kmw
	 ovzLS8hS1DiiV0yIocraNAmRkWwdLlNDGXrETU5Vxm0VA0QQ+v5gSfBQ4zEGLCzRIw
	 YHQ6OoXQjQ+wA==
Date: Fri, 18 Dec 2026 11:26:30 +0100
From: Christian Brauner <brauner@kernel.org>
To: Boris Burkov <boris@bur.io>
Cc: David Sterba <dsterba@suse.com>, Qu Wenruo <wqu@suse.com>, 
	Filipe Manana <fdmanana@suse.com>, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: btrfs: random 4k overwrites stall on tickets with order-0 folios
Message-ID: <20261218-flechten-teekanne-dreitausend-1f0155bb51af@brauner>
References: <20261208-busspur-umzog-exhumieren-44e90db1101f@brauner>
 <20261208170915.GA4119804@zen.localdomain>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208170915.GA4119804@zen.localdomain>

On Tue, Dec 08, 2026 at 09:09:15AM -0800, Boris Burkov wrote:
> On Tue, Dec 08, 2026 at 11:11:24AM +0100, Christian Brauner wrote:
> > Hey everyone,
> > 
> > I've been chasing a slowdown I encountered while getting libuapi16 ready
> > for 0.2.0 release. Essentially, it is a tool to generate uapi16
> > filesystem or image manifests:
> > 
> > https://uapi-group.org/specifications/specs/file_manifest/
> > 
> > It's a Rust library with a C shared library and a tool called fsmanifest
> > that can be used to write, sign, and verify uapi16 manifests. See
> > 
> > https://asciinema.org/a/1275864
> > 
> > which illustrates how I'm currently integrating this into mkfs.erofs so
> > that mkfs.erofs can generate erofs images from uapi16 manifests.
> > 
> > Or a quick demo using the command line tool appended below.
> > 
> > Basically the library was written so these manifests can be as large as
> > they want and perform linearly. So I have a external merge sort
> > algorithm, a hardlink table, all in an O_TMPFILE scratchfile.
> > 
> > /* End of Preface */
> > 
> > Part of that pattern is random 4k buffered overwrites of a large NOCOW
> > file that has been written back once. This is v7.4-rc6 with HZ=100 on a
> > fresh 16G btrfs.
> > 
> > What makes the difference is the folio size in the page cache. Same
> > file, same extents, same writes: if the overwrites land in the 256k
> > folios left behind by the 1M writes that wrote the file, a million of
> > them take 7.6s. If the page cache is dropped first, so that the
> > overwrites create order-0 folios, they take 51s to 78s. Nearly all of
> > that is spent waiting on reservations (77.8s of 81s in a traced run).
> > Reproducer below.
> > 
> > As far as I can tell every overwrite becomes a delalloc range of its
> 
> nit for the sake of thoroughness: every disjoint overwrite
> 
> > own and holds btrfs_calc_insert_metadata_size(fs_info, 1) (so 256k with
> > 16k nodes) until its ordered extent completes. On a 16G filesystem a
> > couple thousand of those use up what we may overcommit and the writer
> > starts waiting on reservations. That's the same for both folio sizes.
> > What differs is how much the ticket reclaim writes back per round.
> > 
> > shrink_delalloc() asks btrfs_start_delalloc_roots() for
> > (delalloc_bytes >> 3) >> PAGE_SHIFT pages per loop. extent_writepage()
> > charges nr_to_write one per folio:
> > 
> > 	bio_ctrl->wbc->nr_to_write--;
> > 
> > whereas writeback_iter() charges folio_nr_pages(). And
> > writepage_delalloc() raises nr_to_write to the number of pages from the
> > start of the folio to the end of the last delalloc range in it:
> > 
> > 	delalloc_to_write +=
> > 		DIV_ROUND_UP(delalloc_end + 1 - page_start, PAGE_SIZE);
> > 	[...]
> > 	if (wbc->nr_to_write < delalloc_to_write) {
> > 		[...]
> > 		wbc->nr_to_write = min_t(u64, delalloc_to_write, thresh);
> > 	}
> > 
> > So with 256k folios a single dirty block near the end of a folio lifts
> > nr_to_write back up to almost 64 and the flush keeps going: about 8200
> > ordered extents per flush round in my traces. With order-0 folios the
> > flush writes back what it asked for, an eighth of the outstanding
> > ranges, and sleeps a jiffy before the next loop: about 740 ordered
> > extents per round.
> > 
> > IOW, the large folio case only does better because the accounting
> > overshoots. And the order-0 case is slow because the budget is computed
> > from data bytes while each of those 4k ranges holds 256k of metadata.
> > 
> > On a fresh 1T btrfs both take about 3s (2.6s vs 3.0s) because the
> > writer practically never waits on a ticket there.
> 
> This is unfortunately the big pain, at least in my opinion, with our
> existing reservation logic. The performance characteristics are very
> unstable: it's free until suddenly it stalls the system.
> 
> > 
> > I'm not sure what the right fix is. Boris reworked the pacing of
> > shrink_delalloc() in [2] and reverted it again after generic/027 and
> > generic/224 broke, so I'm hesitant to suggest anything there.
> 
> Interestingly enough, the failure mode of that patch set was that it was
> making the reservation numbers more faithful to fix the problem I cared
> about, but resulted in more small fs workloads hitting the ultimate perf
> wall of going into space reservation tickets, and that was how it broke
> those tests. You have found a different way without my help to make
> small filesystems hit the ticket wall :)
> 
> This is something I would love to work on more and get to the bottom of,
> so I am very grateful for another motivating workload to think about and
> test on. My colleague Leo Martins is investing a lot of effort into
> flushing in general, so hopefully we can get this figured out sooner
> rather than later!
> 
> My hunch is that if we can make the ticket wall smoother and less painful
> for writeback workloads, then we can fix your situation and resurrect my
> old patchset.
> 
> > 
> > For now I can work around this in userspace by writing zeroes over a
> > block in one go before the random overwrites start, so btrfs keeps it
> > in 256k folios. But that relies on two implementation details I'd
> > rather not depend on.
> > 
> > Is this known? Am I misreading something?
> 
> Your observation on the folio accounting discrepancy (haven't studied
> it closely enough yet to be sure which behavior is buggy or not) feels
> very par for the course in this area of btrfs. We have a mix of
> approximations (metadata rsv ratio, delalloc flush size, overcommit
> allowed, etc etc) that all interact and can interfere with or amplify
> each other quite unpredictably. It gives me a headache I haven't had
> since differential equations problem sets in college..
> 
> It seems to me, on the surface, that the obvious "next step" here is to
> correct the nr_to_write, which will actually further regress your large
> folio case to the same baseline as the order 0, and then we want to fix
> the performance overall by attacking the delalloc stalling dynamics. But
> of course we don't want to do that and actually regress your workload..
> 
> Anyway, thanks a lot for the report and I will keep thinking about it!

Great, looking forward to patches at some point! :)
