Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755330;
	b=ZuBbYhuMndq5HxQJ6bSHkNoldLWtR/B/kKdbIHi8K04wlZGJhTSCwj7jJFEyos3I6U+i
	 5eInFZ2xrGFmociC8h5lQg2ls0BWZ8uQcf1CTbN3UQxzpg2PyR6Eqbwlu212eaZ9OiEQ8
	 VFKtUJj53ZzETD0gxlcvKmwI8H1tjq4qhOMqZTHyPATMnMQd5jthkxREUmg+HgWcdxz7Z
	 ayfjPsbW80rAGh9Cl/aOjP9X+urdPaVnSh7rKmDA71iOwNoTAInYt0j0pnocjYe9rZkI5
	 fV+gQxV8+uoGdUamU46tYGT65oc/2IQSw5ZoimWrysJbzGukt/YvoExiAO8bpK0gIvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755330;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lYSaZlP5t/Kl1+pFq0seTReLYD7WB9X/1s/PVA9wDQE=;
	b=3azNO3g8gSdAu+FZuRAxo/UjB7eeG9WkEM2rKhmRHcPb660DePmSxWfSlMGONhjT34Sx
	 +qhaIC+5t/e0TSfCwl3bJ+P2jVE1tw6+5Bzs63MuXmNheRlG4gNciyDKbzFn5U9y1mYEY
	 dBUJLMvO7sT2/5LuuUHNkMoCkcP7p5GOIHxZV0894e5JQWclBMjzfhPoEAy6dglGNq3xJ
	 Wgd2cmc4NPqVxleThFP90IumA/sjTbHAZ/1F6fQVYcEHWJhlKT25JymTod24Sll1oUKLE
	 hWsLT24pqU2+lrHnsKBbNMm+UtCgAIrjxhMAbEH5ZAhKae89nbOOeaHGTQSLAcSLFCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OapP5HmY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F42A606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 08:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OapP5HmY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755329;
	b=ZlAVFi0tqqGBcHHPJ66zh7KooIqk9tj6fxaMsS9HVPs6dhapxQ95AHLEat7YuTFJR+Rk
	 SSLHq0rhnEkuVumB+uiJSSWH5EGr+qAyYoXPN5Q1RCSaRhtNeXZIABxAO7TE9k9RmdQx/
	 wfoHNzQ7cCE6AthX0H21aKl+bShvZnr8izsQNCeFiUlu84JV4Tk+vzpC2GY9oqyASPzHw
	 DJBYPNCZmV97Zewz8/ojKT4e0TtdwsK/h6+D6Q66xvtDC6kUxCZ+2KO1wG0qE1ZfGJx8t
	 BGXk/n6QZPVSu/qH7nbu1hILZ048RNS5u3I9EhlAJBP7EISj+BcWPQAPzHPD21PDAsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755329;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lYSaZlP5t/Kl1+pFq0seTReLYD7WB9X/1s/PVA9wDQE=;
	b=fJ6nElaN7iBZKEkIZxsOEi9uSfW7CI50aXN8A9jmDI93J0nv7OMTL5AUC3iOmc4wJz66
	 hbDrM/QIa4pvfpQZCwdpyjPJEXQdmWMp2+Elkg6blKz/7i8bMvrfRYYsZF2n7zeII6lbw
	 vh3rdjdWawe4bgt94IHPDXVx7Kxh4uFfe6BJ5S4v2b1w7/w2dc7zgXkrTQ+OHf8Qv6qCg
	 S0Rff2lFw5LixUj/pfbx4VSsjy0lQGFE0tRTHCSjBj7goi2XTvyD0HUgjVoD7KDV/JErU
	 cajd9WQupOsZq5lyH05IE2IUtDZSVPlMVbIfvUef0IONorexijAnzFXGF70lKliFIsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E6C41F000D9;
	Sun, 20 Dec 2026 08:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755329;
	bh=lYSaZlP5t/Kl1+pFq0seTReLYD7WB9X/1s/PVA9wDQE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OapP5HmYiHpYe3nxpHz/RV9v3X/opOetM4wdL0Eg6rwUUWQfVG/kX2fx6orpIYoEc
	 KRG+mNctMisNM6LHpmb/DEVZ472UUHbHr6IIrq+oQsj/v2FtTkvgtoVe7gRwBQ0QIX
	 oFItuQ7N09kX1dQwbpuAND4RQKB6UEGLxlCDkli2dDwMUI4HVcLUO0Qa6fywVqeFZZ
	 o/RtWPS11W2vKXbHrGImCOtX48ADIKns6krQ9WK8My6tGvmvKv5K4fI0cI+qrb2PKC
	 BvRRzEoYHVdponurPze8JaRFbCKEeWYO+yicYY/UbyNK6GpMnyjOiDKqmYUZ+OySxm
	 bVh/tusX2MelA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5CBA55BA4;
	Sun, 20 Dec 2026 08:28:48 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Subject: [PATCH 0/4] btrfs: speed up defrag of files with many extents
Date: Sun, 20 Dec 2026 09:25:48 +0100
Message-Id: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAyRJ2sC/1WMywrCMBBFf6XM2sEmBKX+irjIY9JGJC0zsQil/
 25iVy7P5dyzgRAnErh1GzCtSdKcK6hTB36yeSRMoTLoXl+UVgMuxBFd4SgYKLId8ShgNFc9aOq
 NCQ7qfWGK6fNL3x8Hy9s9yZfWa4azQujYZj+1qcy82leQ81+9SbDvX7CG1rCpAAAA
X-Change-ID: 20261219-perf-btrfs-defrag-series-f47292e044db
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755328; l=2558;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=4xL4alBm/96KsdLiVrvbWPINtK22Oqj7MsW1KBupiFk=;
 b=qoGpPb3t4FIGg4G0yMXwRTmNvwapHPpqBvCy1jfFjM4g1PlRjNRdzy+5/QeVZWngRhL4adt89
 4kBMQprlVZeCHKYL9bYIAjxs8X2xFOZ/4CPZxN2/g1+8DVJ9yS3HKwj
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com

This series cut the time to run btrfs filesystem defragment on a
cached 32 MiB file by 48% with 4 KiB extents and 53% with 64 KiB
extents. With a cold cache, the command took about 6% less time
on both layouts.

                          Mainline     Patched    Time saved
  Cached,  4 KiB extents   3.09 ms     1.62 ms       47.8%
  Cached, 64 KiB extents   2.06 ms     0.97 ms       52.9%
  Cold,    4 KiB extents  22.59 ms    21.25 ms        5.9%
  Cold,   64 KiB extents   9.46 ms     8.93 ms        5.6%

I also timed the command through a subsequent fsync of the file.
On the cached files, the median time saved across paired runs was
11.3% with 4 KiB extents and 6.3% with 64 KiB extents.

Defrag looks ahead to the next extent when choosing a target.
Patch 1 skips that lookup when the current extent already extends
the previous target. Patch 2 reuses the extent map from a lookahead
on the next iteration of the same scan.

Patch 3 skips readahead until it finds a gap in the page cache.
From then on, even a cached target can advance the readahead window
while defrag processes the current range.

Patch 4 checks for ordered extents once across the locked range
when all folios are ready. If a folio is missing or busy, or the
range lock fails, defrag falls back to the per-folio checks.

I compared the series with mainline 1e61db4fe7c3 in two-vCPU KVM
guests using a virtio disk backed by NVMe with the host page cache
bypassed. I wrote alternating blocks in two passes separated by
fsync, dropped caches and read the file back for the cached runs.
The table shows geometric means of the per-boot medians from three
trials per layout in each of 12 paired rounds.

All 16 tests in the Btrfs defrag group and six related fstests
passed on both mainline and the patched kernel. I also checked
file contents after defrag with concurrent writes, compression,
partial ranges and mixed folio sizes.

---
Peder Bergan (4):
      btrfs: defrag: skip the next extent lookup when extending a target
      btrfs: defrag: reuse the extent map from the lookahead
      btrfs: defrag: skip readahead until the first page cache gap
      btrfs: defrag: check ordered extents once for ready folios

 fs/btrfs/defrag.c | 259 ++++++++++++++++++++++++++++++++----------------------
 1 file changed, 155 insertions(+), 104 deletions(-)
---
base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
change-id: 20261219-perf-btrfs-defrag-series-f47292e044db

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


