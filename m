Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244649;
	b=EF72IrOLx/UHTEMtW0gq6IP13YSpWILVXR2gQuWdRb+mIYe77RZaSwlroixi0mhRZJkW
	 EUgb1jGFGKNk/TyJaka6FwriM75RHVdYGcTZRYESz6aXOraLG8VhGbkLjL6zD7UwN6C6B
	 SATjMO0ar2f79pqbirrBhPASbSk8EmmBMRzaIaBaO2fX6pCt5idEG5ntgiETLEAHeikbI
	 E0yr4pibRqgI0CRmiGhOdr971ZeqvIMaBqRrjs6nBecQ87e1xWSVz/sLyushvKyqNLepB
	 /jDIqTobmOo1HcxAeqhGsVudSFrJ0T/JhCtplozqAUa486SxWSpTLI0cI+B5CibTqFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vx7ApYUoeNryHd4FHKbA9LsdPZowqtMpCXPi3i3SMCU=;
	b=R2VqdOMFMzmbmIXOHtUEc2HjiYkk/vl7CYBPevknF7TMMiKuyDpn8mHIB5yRn4ztcC/e
	 ZJyVvH3RoMBV2GuHsOf0KRa4r3SYJWU6oRNOS+mYhiwTLwLZ9Zm8Cuoi3Kv7Ou4/6OrCg
	 JKEciYFlAKxoaJXpOPZbco/6UMa5icExPk/LvNkM6BU1B3w8CxqVx3BoatpAkoer0PoTI
	 50hof5zbiickYI9h4vI/NREGN5EYMEXehHC1QR5LLi1GwL8TUN9IpaSrKhHzyo4M63xxr
	 opwcL+4NydASMsl0YqH05BU940zIHkCgdBNW/srH59Sajvp+DdeO2d0rRy320/Ubo6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYdwJiSN;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F19606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 00:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYdwJiSN
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-58b241fef78so1634793b6e.2
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 16:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244648; x=1798849448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vx7ApYUoeNryHd4FHKbA9LsdPZowqtMpCXPi3i3SMCU=;
        b=uYdwJiSNe1kuqF2tMhJVfbciY9GvYX1TjtpmlWHsd7ns96MU72raZ3A4mvblpU2eaq
         7vRCw1SJKqWaiBBjJES5vBl6AUjulKpkOgNXMuZX2LSojRoZrbJLfM18UDullOBgAULP
         p2f6fxR6h931Fas2JMErjDWzmMTnDp3VIzhrWnhXWG1zLFkWw9aJPdVugZVYKBuldW4G
         WMHKnhmZW75GZF0THoCabTcROnG7ONw0lGfxUO0ow3YTtG2krKhTfeSm7qzCMPBSWfUl
         LGo9D9KZ8H8mA+5keTVSCgZ/aSmAu0hiKGHMODAa4zsCFQdmjCPPdGzUwP1GkAbw5GM/
         H7Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244648; x=1798849448;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vx7ApYUoeNryHd4FHKbA9LsdPZowqtMpCXPi3i3SMCU=;
        b=chHmE2NZ/hhJYonc9aQpEXuZLdiTS1qahnyC0KqERalN2K0AE4AYRGRZsBAR2R55XY
         bnRoSB2HTmoci/ghzh9Hs9txExP3REH2XRErcEDLpxRvRnbzL8MoT+1wmxnnQ3hJzT67
         CPOhln4xQEIGZKSnJ5H+jCkapJRB7RGQITDsbKQ2QNIMaB3BKEzMaeUYiwIMdYyiFZ7U
         PUkTdVSEI50mT+dZjgU80/aIaCJJiYeJZ9sQYT9CETa/T8+aOTU+SSDEzW2gxKXBUbim
         P1E7/SJ1D5zsRy2kIXLdSDHyo+YboWTADWCwKU62Me0woabefz6/dFmRld4eajEft+3d
         qNuw==
X-Gm-Message-State: AB4q+uEdUK86VzDQ2JPXPcC+BXhQ8wCvvj7UTnnPCCSuDFlh09ewuxRS
	0imhcTbE1S4isw1P74bvZVGvgVmP1gSSEUGhMkaj1Y2Q19kWBmORdO3h5wt5ymrd
X-Gm-Gg: AZFdTZdGSZ5vW5GBhaOccTrZMmTT7I6ygt6gUyODWUU/bviltdmc7uBJBOReczV7LtM
	QAclTCrzCPBs6ffWCoLNrXNgMz7+F1l81+i0HHEf5I+/As0WYQWo4l3pNB0j7Lgi8Xy8fcMfZUm
	mGqEiHrr6tpT3+tMaH0/Y07rpwGcuGZb36LLSV36M8LhFlw0pCLpOla0478JCViP4N+NqkgJH3K
	7r1eu0ZGenD7VSuGGzwp5q5GcwvGXCHAlhMeT/pYWNbnuYsB1fEzu2AAjT2oXlxjnkGua9pg0yu
	M1a8Dmlt7WAGF3FCCZdDJmLxBPst/9TLCRaiJ4Mn+W0AhK1gDXjNW1/Xoj3Dck3+c5qmAuNdqbF
	+CmkND3bNQJZW1K2Bd6aj29rCsvZIn0uuJDkWEx28oq8QVPhNr/90ZWo1L4Zt4ela04n0/Q4fc8
	LmdlM/rTcwQjbd9pLeutTmItmIHkXnkmnz4WctKCGvxvfQ6KgiGkzb1waPSaCna8gz/5M3w//ob
	wPB6U45MyVoFnbJS90FtxKVzJksg2mQHZVJiNv0bD/QkmG3RHoCZsageFwPuAm+oaKsqHcCffRO
	/NCeQT87nrhiQhXzXUh/6yDp4M2YWGZ40cziI3Ww5LtotMShuDr9zug0nWs3Fxs/POKH5Zh8E2z
	XUGNpvaAQewpTf4tOhIgq+l+JVPX1UdbDSkrTVG+igvfAir027GUEZ/M79AEavJnzAN1YJsqNZe
	4hYFdig+RFP2Up3zmZtbc=
X-Received: by 2002:a05:6808:1486:b0:4d6:9153:295c with SMTP id 5614622812f47-5899e5b5cf5mr12529097b6e.45.1798244647767;
        Fri, 25 Dec 2026 16:24:07 -0800 (PST)
Received: from starforge.tail297c8a.ts.net ([2601:801:180:e310::8e34])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-589c14881c7sm8967754b6e.7.2026.12.25.16.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:24:07 -0800 (PST)
From: "Randall P. Embry" <rpembry@gmail.com>
To: dsterba@suse.com
Cc: linux-btrfs@vger.kernel.org,
	mason@kernel.org,
	brauner@kernel.org
Subject: [RFC PATCH 0/2] btrfs: skip the intermediate name copy in atomic readdir
Date: Fri, 25 Dec 2026 19:24:04 -0500
Message-ID: <20261226002406.24-1-rpembry@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

This builds on patch 15/32 of Christian Brauner's December 10, 2026
readdir series [1], now commit d369f5dbc83c ("btrfs: don't buffer
directory entries for actors that don't sleep"). When ctx->atomic
is set, Btrfs can now call dir_emit() while it still holds the tree
path. That keeps the leaf stable until the actor returns.

One copy remains before that call. btrfs_real_readdir() copies the
name from the leaf into filldir_buf, then the getdents actor copies
it into the directory record.

Patch 1 skips only the first copy. read_extent_buffer_view() returns
a pointer into the leaf if the extent buffer has a linear address or
the name fits in one folio. Otherwise it copies the name into
filldir_buf as before. Actors that can sleep still get buffered
entries after Btrfs releases the path. Patch 2 tests a range ending
at a folio boundary and one crossing it by a byte.

Christian reported 33% less time to list 200,000 entries with a
32 KiB buffer and 40% less with a 4 KiB buffer for his change.

The baseline here is mainline 19ccdec18fd3, which already includes
d369f5dbc83c. With patch 1, warm getdents64() scans used 9.52% less
CPU time per record for 10,000 mixed-length names and 7.54% less for
100,000 short names. These are median changes over ten alternating
boot pairs per workload on x86-64 KVM with 32 KiB read buffers and
16 KiB nodes. Nine pairs improved in each case. Recursive find and
ls on the kernel tree changed by less than 1%, within run variation.

Additional benchmarks targeting directory-intensive agentic development
workloads were attempted but could not be completed due to an automated
safety restriction in the AI-assisted testing environment. Those results
are therefore omitted.

Is the measured saving worth a separate extent buffer helper for
this caller? Using only the whole buffer's linear address came close
on mixed names but gave up more of the gain on the larger directory.
Using only the single-folio check also saved less on both workloads.

The comparison covered 310,887 entries with matching output digests,
including short buffers, seek and resume. It also covered arm64 QEMU
with 64 KiB pages and 4, 16 and 64 KiB nodes, plus concurrent updates
and a merged OverlayFS directory on an x86-64 debug kernel. Full
fstests and bare-metal measurements remain outstanding.

Asked to look for a widely useful Linux performance improvement,
Hermes using OpenAI found the copy and drafted the change. OpenAI
Codex refined it, wrote the boundary test, ran the follow-up tests
and helped draft this RFC.

[1] https://kernelthread.org/t/20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57%40kernel.org

Based on 19ccdec18fd37b0d8444f1eccf231f2e344450a2.

  [1/2] btrfs: avoid copying contiguous names before dir_emit()
  [2/2] btrfs: tests: check extent buffer reads at a folio boundary
