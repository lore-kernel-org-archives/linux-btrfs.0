Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749706;
	b=q2+WDF0uAy/656UdjOt8RNxaPx4jQzRTh1Zg3r5DrlLnYhuiYwDbrTlWXMchO3SqF37c
	 Cda8Z3rmhaaVXzW48BrPIquGZP5/LzbAtw/PnG7mkY+c7cYx+H7G9NzHGHSH4Q0ajhRSi
	 Wbijm0UauFsA7KyFkJVGaJ9Ukipv6ieYeUldsYTzPBKQ8jLmvQgh/FpOcmRmvqq/xI06E
	 l7LDtVgZVG1xCLMVNgQQWcpnA628BZLJqXcC9DFfyR5tbpqPqOdUsyUkYmq1yfTRoNnPj
	 nEmjAGOhvoIR7hqZpxBagmTmhwfD/tO6GeCzRONHYULJI76dLGmb4fAVRZLiMYP9Aig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749706;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=W9oFXkvjhx8wXJzMVeORkEw0wCiMM/opxacz5TDCyNc=;
	b=grLQgtRIGs8tpkmtBQRaKkh6RNq4SC3MIiVQWsOV3xEzMsXrvRK82oEbeT6jVY13MKU5
	 7bQH3p+STqlN9cgA9ViwI9bEm3Tbgif7OK+CMYO3G+I3p/zSPYn59oX4PP0J6CUbQ7Jmb
	 C1Y5z3ZxUolfkE9VMhOQje6s4vWBxEusZ/yLmSw1/hODqvRyy3v0Eg7wELGu5sE1s38+r
	 JgiW1hch0gOcZo0KI4EsN+rFtdLTp0fxQHga8ID/5nGEHt21dTyyvVN2QM/R846+NYYDI
	 Egwa3Cn1WmTcwEkQDYx3uENutBzY0X5N6rN5H1lUPXT/M33/m+KTGcjm6/1fV5LaSZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=YEXOI8Jf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c6MRBOA3;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9492606A330
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 17:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9492606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=YEXOI8Jf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c6MRBOA3
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 2069A1D0029D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 12:08:25 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 08 Dec 2026 12:08:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796749704; x=1796836104; bh=W9oFXkvjhx
	8wXJzMVeORkEw0wCiMM/opxacz5TDCyNc=; b=YEXOI8Jf5S3VHigkymboqsVtZa
	isNIs6ij0VmBLIM1z4YTO+7dLyWbudfS/XSsAION3/mrOXAYt6R4Nd6mGYIvkcxX
	ieSWs0WI6T7Oe0EohyS0xVeQUA+RE57j4bc6GQV4VNwux69mmOYO9WgTpz7LBLkp
	ORTOp6nswEx5wUT18lyCP+Kqjb4pPuayNrWa6Nmit2rNk0zT+FWJv6tWKghCjWkJ
	v2N/6GKFJ1dIHeGDlfRgf5jQvRB2IkRP3WiLkAs2OQ7+mW9IQbxSTITLBXzurbhz
	bpQeQ0ZlYC7RrHMi8z8llKYsLFVOT4wquvnYRoI3sJkRPu2Ag39luNSTOnhg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796749704; x=1796836104; bh=W9oFXkvjhx8wXJzMVeORkEw0wCiMM/opxac
	z5TDCyNc=; b=c6MRBOA3PbzMqNFqdOcbXhaECUMk2tjZaf8J9C2yEUkqDgpt4A3
	jZSk6FPLqZWn73ac31TxzyVUJ4N5Q7amskXQGPi9gqGXKg85BeSY1dOFXPW/ShMw
	iLSx4an1q3lWrS/+SZiNl2v2L18xO1ZDn6YPyTTEITooXAagB7R1LUQNLXQ5j+wf
	buByozSJDMnkzpEWS4Sl5rVeOS6+vtlr8YBMSwzFbxO3au4vCfmRHY74IzaaRqlK
	UZVxgx6PwIlGITikTW5ptz/rJL35fKy2MaUoRBY3a499Fij6hj5uVBTThrpReTqi
	OOlu+2XqkFIIADCAy0s19K8+tB7xEH6+xZw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796749704; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:Cvyp0Msm/8Pbqgz9XR9J5Z8TY2/rcdf4C4S+nxH37pRiXqC
	SNu9ddKVmKyNwPYepedZN7aNXn29eSu1j4QecG5P8xFD0bUpNmtGmJsE3NOMfii8
	42bzJMfywFCdtons9xdjZdXE6I+lxO1ER4zk+k73cZsaFkOWasgVQsXAlP6texwg
	HEw9Z0On3gnlBtBUNXTn4lrJHZRCxed0/yopipKSHRxi7MZIq9BQeqaJN5BcaxKp
	vXmD+TJDT5xUcB5ARpQPCC06LXLYW0Nsod5xJrbxxI+Cq/xmYa4Gt2fNGFAD7m2w
	byiSixB8uEMG5n6mJS1/cxFkBZnMcbs4pHN2aTw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jmUOYLKn2h31m3YU41ws12SQuK5Tq/fEK3AeMcn06Ck=:mZMk7k7tD2jw8hKGscz1Ldqq4KMTZr78y4nBi6mFG7A=;
X-ME-Sender: <xms:hzkYaz13N5dyoVs4sGEHrK7kC7GjweEnRfTxJLVsfu6x9jexmDW_kw>
    <xme:hzkYa8Gw4353jGiMIqeVuiI3sBiCH9We_EXBU2EwrZqI-yvj-warK-vtLTldcI_bQ
    u_5ab7yHjH1Wr40Fz9gtwyOvlNx0k50oj1glyMvIZZ0c-3wXOoov8t7>
X-ME-Received: <xmr:hzkYa6g26g9FAqDYjhpzo_RFe0udQHAQttrQ88d1tlv6HWroS7tHLQyd>
X-ME-Proxy-Cause: dmFkZTGpyFdM4/dVwP3jIsvYW2bJOTRlbOXdUM8jnAirGPrpwy7g7QGDiwk3opSW/uVHNl
    2COr1z1jPCAh9Wz5Vto4i/zyFrw+nCdCdLxRVK66UAoJPYQGsEYP17pD/s+ECgxLLWt0k2
    9ZGWvnG8G7CoTY0edz+W1kQvz3p5XeEsrOiegqAu62qVJx1hPSh0UM9yO3vG8kr96YZ5PT
    Crk8W2d37QLYp2BJW5W/jfi3Izcc7TFzRvihVjA1QGdNrYdeTZLq6v+ghtjLhu4pBC7W3d
    msBAX2Z/fvJapYI1NyN5VXgv7VAhGaBkwasBlaDAyV1wbQ5LboWgMlK3o953TnQIoFx/Mi
    LTEtdzeo6SeO1AMYRuZ71dtosabA+HrXyd5+sm4EQNZSaCympUNj3BLAaYKOpiw7a4lNQ3
    HVthJfFXdBE6ntWzC2jXAKmczpNjzh6RUrEIWUSCRG3L2Qh+EK5DTlzu/r+I3w2XD2YhNf
    FJgXBnH2thaNwvzhOoIAxymGh62F3IRG6tyewfdl0+b9wX083cPpRivZgfMIOono2XHbhY
    MJcmow+G2umcw0D2VPQ5eM4KKy0jEqRc7z0yojoy2f2eN8EU5J76gQ0r3O0vT3uTJ3uyt5
    Mqco+bDKET5wzxwWBERpjIc9N/2Z7lazZ2ltgGHU1z9xfQwwLrtZ7VYxCSRg
X-ME-Proxy: <xmx:hzkYa3AzbCeK_gHEE1R44yZTsXo5W2qKeu8EasjS4hLPi-Z4mrgmBQ>
    <xmx:hzkYa0TXSw0eDD0Hp8-HSVAGqbm0QgUo5YNvl-DWjywVu2TCjgcl7Q>
    <xmx:hzkYa0WgFWpkJtRy8Fmvmkm5V7q-ZVFzANDkpNUrGI7G_XKA2bVPhQ>
    <xmx:hzkYa1cQ7bWAb8-MoQb8-WbGQ-EFmsfltCuMdM3u7lpYrzaFFHpkJw>
    <xmx:iDkYa0TEaFUJbEvcehjuYFm-_0Dd80v9JQMBGClEwhLKq3cnKYT2pCG2>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 12:08:23 -0500 (EST)
Date: Tue, 8 Dec 2026 09:09:15 -0800
From: Boris Burkov <boris@bur.io>
To: Christian Brauner <brauner@kernel.org>
Cc: David Sterba <dsterba@suse.com>, Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: btrfs: random 4k overwrites stall on tickets with order-0 folios
Message-ID: <20261208170915.GA4119804@zen.localdomain>
References: <20261208-busspur-umzog-exhumieren-44e90db1101f@brauner>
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
In-Reply-To: <20261208-busspur-umzog-exhumieren-44e90db1101f@brauner>

On Tue, Dec 08, 2026 at 11:11:24AM +0100, Christian Brauner wrote:
> Hey everyone,
> 
> I've been chasing a slowdown I encountered while getting libuapi16 ready
> for 0.2.0 release. Essentially, it is a tool to generate uapi16
> filesystem or image manifests:
> 
> https://uapi-group.org/specifications/specs/file_manifest/
> 
> It's a Rust library with a C shared library and a tool called fsmanifest
> that can be used to write, sign, and verify uapi16 manifests. See
> 
> https://asciinema.org/a/1275864
> 
> which illustrates how I'm currently integrating this into mkfs.erofs so
> that mkfs.erofs can generate erofs images from uapi16 manifests.
> 
> Or a quick demo using the command line tool appended below.
> 
> Basically the library was written so these manifests can be as large as
> they want and perform linearly. So I have a external merge sort
> algorithm, a hardlink table, all in an O_TMPFILE scratchfile.
> 
> /* End of Preface */
> 
> Part of that pattern is random 4k buffered overwrites of a large NOCOW
> file that has been written back once. This is v7.4-rc6 with HZ=100 on a
> fresh 16G btrfs.
> 
> What makes the difference is the folio size in the page cache. Same
> file, same extents, same writes: if the overwrites land in the 256k
> folios left behind by the 1M writes that wrote the file, a million of
> them take 7.6s. If the page cache is dropped first, so that the
> overwrites create order-0 folios, they take 51s to 78s. Nearly all of
> that is spent waiting on reservations (77.8s of 81s in a traced run).
> Reproducer below.
> 
> As far as I can tell every overwrite becomes a delalloc range of its

nit for the sake of thoroughness: every disjoint overwrite

> own and holds btrfs_calc_insert_metadata_size(fs_info, 1) (so 256k with
> 16k nodes) until its ordered extent completes. On a 16G filesystem a
> couple thousand of those use up what we may overcommit and the writer
> starts waiting on reservations. That's the same for both folio sizes.
> What differs is how much the ticket reclaim writes back per round.
> 
> shrink_delalloc() asks btrfs_start_delalloc_roots() for
> (delalloc_bytes >> 3) >> PAGE_SHIFT pages per loop. extent_writepage()
> charges nr_to_write one per folio:
> 
> 	bio_ctrl->wbc->nr_to_write--;
> 
> whereas writeback_iter() charges folio_nr_pages(). And
> writepage_delalloc() raises nr_to_write to the number of pages from the
> start of the folio to the end of the last delalloc range in it:
> 
> 	delalloc_to_write +=
> 		DIV_ROUND_UP(delalloc_end + 1 - page_start, PAGE_SIZE);
> 	[...]
> 	if (wbc->nr_to_write < delalloc_to_write) {
> 		[...]
> 		wbc->nr_to_write = min_t(u64, delalloc_to_write, thresh);
> 	}
> 
> So with 256k folios a single dirty block near the end of a folio lifts
> nr_to_write back up to almost 64 and the flush keeps going: about 8200
> ordered extents per flush round in my traces. With order-0 folios the
> flush writes back what it asked for, an eighth of the outstanding
> ranges, and sleeps a jiffy before the next loop: about 740 ordered
> extents per round.
> 
> IOW, the large folio case only does better because the accounting
> overshoots. And the order-0 case is slow because the budget is computed
> from data bytes while each of those 4k ranges holds 256k of metadata.
> 
> On a fresh 1T btrfs both take about 3s (2.6s vs 3.0s) because the
> writer practically never waits on a ticket there.

This is unfortunately the big pain, at least in my opinion, with our
existing reservation logic. The performance characteristics are very
unstable: it's free until suddenly it stalls the system.

> 
> I'm not sure what the right fix is. Boris reworked the pacing of
> shrink_delalloc() in [2] and reverted it again after generic/027 and
> generic/224 broke, so I'm hesitant to suggest anything there.

Interestingly enough, the failure mode of that patch set was that it was
making the reservation numbers more faithful to fix the problem I cared
about, but resulted in more small fs workloads hitting the ultimate perf
wall of going into space reservation tickets, and that was how it broke
those tests. You have found a different way without my help to make
small filesystems hit the ticket wall :)

This is something I would love to work on more and get to the bottom of,
so I am very grateful for another motivating workload to think about and
test on. My colleague Leo Martins is investing a lot of effort into
flushing in general, so hopefully we can get this figured out sooner
rather than later!

My hunch is that if we can make the ticket wall smoother and less painful
for writeback workloads, then we can fix your situation and resurrect my
old patchset.

> 
> For now I can work around this in userspace by writing zeroes over a
> block in one go before the random overwrites start, so btrfs keeps it
> in 256k folios. But that relies on two implementation details I'd
> rather not depend on.
> 
> Is this known? Am I misreading something?

Your observation on the folio accounting discrepancy (haven't studied
it closely enough yet to be sure which behavior is buggy or not) feels
very par for the course in this area of btrfs. We have a mix of
approximations (metadata rsv ratio, delalloc flush size, overcommit
allowed, etc etc) that all interact and can interfere with or amplify
each other quite unpredictably. It gives me a headache I haven't had
since differential equations problem sets in college..

It seems to me, on the surface, that the obvious "next step" here is to
correct the nr_to_write, which will actually further regress your large
folio case to the same baseline as the order 0, and then we want to fix
the performance overall by attacking the delalloc stalling dynamics. But
of course we don't want to do that and actually regress your workload..

Anyway, thanks a lot for the report and I will keep thinking about it!
Boris

> 
> Thanks!
> Christian
> 
> [1]: https://github.com/systemd/uapi16
> [2]: https://lore.kernel.org/r/cover.1775756789.git.boris@bur.io
> 
> Demo:
> 
>     $ PATH=~/src/git/uapi16/target/release:$PATH
>     $ cd "$(mktemp -d)"
>     $ openssl req -x509 -new -newkey ML-DSA-65 -nodes \
>           -keyout mldsa.key -out mldsa.crt -subj "/CN=fsmanifest demo" \
>           -days 365 -addext keyUsage=critical,digitalSignature \
>           -addext extendedKeyUsage=codeSigning
>     -----
>     $ PATH=~/src/git/uapi16/target/release:$PATH
>     $ cd "$(mktemp -d)"
>     $ openssl req -x509 -new -newkey ML-DSA-65 -nodes \
>           -keyout mldsa.key -out mldsa.crt -subj "/CN=fsmanifest demo" \
>           -days 365 -addext keyUsage=critical,digitalSignature \
>           -addext extendedKeyUsage=codeSigning
>     -----
>     $ mkdir -p tree/sub
>     $ echo hello > tree/hello.txt
>     $ echo world > tree/sub/world.txt
>     $ ln -s hello.txt tree/link
>     $ fsmanifest generate --private-key=mldsa.key --certificate=mldsa.crt \
>           tree tree.manifest
>     $ fsmanifest check --verify=mldsa.crt tree.manifest && echo verified
>     verified
>     $ jq --seq -c 'if .data then .data |= .[:40] + "..." else . end' tree.manifest
>     {"gid":1002,"mediaType":"application/vnd.uapi.16.manifest","mode":509,"order":"codepoint","uid":1002}
>     {"gid":1002,"mode":436,"name":"hello.txt","sha256":"5891b5b522d5df086d0ff0b110fbd9d21bb4fc7163af34d08286a2e846f6be03","size":6,"uid":1002}
>     {"contents":[{"literal":"aGVsbG8udHh0"}],"gid":1002,"name":"link","size":9,"type":"lnk","uid":1002}
>     {"gid":1002,"mode":509,"name":"sub","type":"dir","uid":1002}
>     {"gid":1002,"mode":436,"name":"sub/world.txt","sha256":"e258d248fda94c63753607f7c4494ee0fcbe92f1a76bfdac795c9d84101eb317","size":6,"uid":1002}
>     {"data":"MIIjwwYJKoZIhvcNAQcCoIIjtDCCI7ACAQExDTAL...","key":"259b6064ae89a041391dc0d969348aae67e710b8c7b830ad8e41ab1258a3b17f","mechanism":"pkcs7","mediaType":"application/vnd.uapi.16.sign
>   ature"}
>     {"mediaType":"application/vnd.uapi.16.trailer"}
>     $ jq --seq -r 'select(.data).data' tree.manifest | base64 -d |
>           openssl cms -cmsout -print -inform DER | grep -A1 signatureAlgorithm
>             signatureAlgorithm:
>               algorithm: ML-DSA-65 (2.16.840.1.101.3.4.3.18)
>     $ sed 's/"size":6/"size":7/' tree.manifest > bad.manifest
>     $ fsmanifest check --verify=mldsa.crt bad.manifest || echo refused
>     fsmanifest: bad.manifest: no pkcs7 signature verifies against the keys of mldsa.crt
>     refused
> 
> Reproducer:
> 
>   # truncate -s 16G /var/tmp/btrfs.img
>   # mkfs.btrfs -q /var/tmp/btrfs.img
>   # mount -o loop /var/tmp/btrfs.img /mnt
>   # gcc -O2 -o rw4k rw4k.c
>   # ./rw4k /mnt/f keep
>   # ./rw4k /mnt/f drop
> 
> // SPDX-License-Identifier: GPL-2.0
> /*
>  * Random 4k overwrites of a 1G NOCOW file. The file is written with 1M
>  * writes and fdatasync()ed first. With "keep" the overwrites land in the
>  * large folios those writes left in the page cache. With "drop" the page
>  * cache is dropped first, so the overwrites create order-0 folios over
>  * the very same extents.
>  */
> #define _GNU_SOURCE
> #include <errno.h>
> #include <fcntl.h>
> #include <linux/fs.h>
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <sys/ioctl.h>
> #include <time.h>
> #include <unistd.h>
> 
> #define FILE_SIZE (1ULL << 30)
> #define NR_WRITES 1000000
> 
> static void die(const char *what)
> {
> 	perror(what);
> 	exit(EXIT_FAILURE);
> }
> 
> static double now(void)
> {
> 	struct timespec ts;
> 
> 	clock_gettime(CLOCK_MONOTONIC, &ts);
> 	return ts.tv_sec + ts.tv_nsec / 1e9;
> }
> 
> int main(int argc, char *argv[])
> {
> 	static char buf[1 << 20];
> 	uint64_t x = 1;
> 	int fd, flags = 0;
> 	double start;
> 
> 	if (argc != 3 || (strcmp(argv[2], "keep") && strcmp(argv[2], "drop"))) {
> 		fprintf(stderr, "usage: %s FILE keep|drop\n", argv[0]);
> 		return EXIT_FAILURE;
> 	}
> 
> 	fd = open(argv[1], O_RDWR | O_CREAT | O_TRUNC, 0600);
> 	if (fd < 0)
> 		die("open");
> 	if (ioctl(fd, FS_IOC_GETFLAGS, &flags))
> 		die("FS_IOC_GETFLAGS");
> 	flags |= FS_NOCOW_FL;
> 	if (ioctl(fd, FS_IOC_SETFLAGS, &flags))
> 		die("FS_IOC_SETFLAGS");
> 
> 	for (uint64_t pos = 0; pos < FILE_SIZE; pos += sizeof(buf))
> 		if (pwrite(fd, buf, sizeof(buf), pos) != sizeof(buf))
> 			die("pwrite");
> 	if (fdatasync(fd))
> 		die("fdatasync");
> 	if (!strcmp(argv[2], "drop")) {
> 		errno = posix_fadvise(fd, 0, FILE_SIZE, POSIX_FADV_DONTNEED);
> 		if (errno)
> 			die("posix_fadvise");
> 	}
> 
> 	start = now();
> 	for (int i = 0; i < NR_WRITES; i++) {
> 		off_t pos;
> 
> 		x = x * 6364136223846793005ULL + 1442695040888963407ULL;
> 		pos = (x >> 33) % (FILE_SIZE / 4096) * 4096;
> 		if (pwrite(fd, buf, 4096, pos) != 4096)
> 			die("pwrite");
> 	}
> 	printf("%s: %d random 4k overwrites in %.1fs\n", argv[2], NR_WRITES,
> 	       now() - start);
> 	return EXIT_SUCCESS;
> }
> 
> -- 
