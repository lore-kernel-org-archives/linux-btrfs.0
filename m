Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797888111;
	b=tWSVKzsC/+gwBqKT2KMb48VTmnn5xyV08ruJC2S/TVYGt7Urx70HfvI4y9defYoXsojs
	 AyZGELY2DPwUv7y4pqDOHaTty6fMYxja/CNA6KJBjunyUXnv4gw0bI77bBMuM6Du7HMyZ
	 l/dbYwMZLVPWcB2jBhIxmRAVeOCwwZqXAPwKQkTw8asvR2hqHppsx1i65mCarf6fNHTX2
	 bAS/3yaV2EeihxwB+My4FCGo0R9YxoDldNMRlcpRLzezRNkAIKeDGE1wS5WzDuBDqdrxm
	 ap8vZyc4F2fphcY6UrryaFWRwb3zJnri7SQAQSncce7Vd6aT3qrpqqCUvMwhrAljw4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888111;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1nI+qs9x/5UG2nw/iWL4DyANYulWP8p3HjtGfaAYgOA=;
	b=ijMIH85ewR9EF/sRwhS154TyCaMEPmyBMXNTsvtXlwbemlWa7g+t7h9Vps/rg60IuSez
	 GjVVVfT/ssEcDa8Jz5BY3IeYi9EMfLXeldL5L3Mgg5p3FVlgBDiI9wRnFV4BWiZ/sIw5z
	 FV6KcHws53SjBL8qZl5JviXTRvbyoi3eUsHT8BUrelphRQta5hlcfCKYvwcY9JD02P92V
	 nXd9fYsEfPiqJuODudyFP6zcUl2smzx486Zur3RVCeiOn4YYvc8octQISfu4LDlEmw9mR
	 hicUJe7NxydEaxreCRyJOcAXE0tgHEXcsfafdeXEVEiF7Heyv8tjpvg0kEa2JLHAATg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iikd4WN8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCFD606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 21:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iikd4WN8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797888111;
	b=jCRubtUYCZcR7EQcP11c3pzpZwstHtkdPjrrhRcoDqqYg6C3PVjW/NfS9IhzZ9yfHbU/
	 tIloDQHyOwTte0L2bKoF9HySSjPdvvvKrnXJ9GvTFBwdtXIGwfEf/giPGtFuz4qDieegu
	 mZrJL3rBWCagktlN3oujKbo6HZDyIXUD38B31Wx6ZQFE87DMqi49wl0WCLMpq0I9BSb9z
	 MAikgTzr5WtT73hsRWm0J1wK0xsZResOn8+zQHeulA2W5Lrp7UKcdd6EFPOqD0umXNO7a
	 Kc23NTpKLUJnYRA6o1krZf6hYzp+OMuYyJdKbQxcjZOer9IMKijr6lAYMW8AFrnJdqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797888111;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1nI+qs9x/5UG2nw/iWL4DyANYulWP8p3HjtGfaAYgOA=;
	b=f5h83AWimx7QAxPCrH5nD5rUqHK/ntVv/VJed/ukQJe6Nl5uuZawRucXQVGiJjommjya
	 +3vhdh1jE9RjhLr5dy3N1JNhu8pCKL4+V2Tr8FclIRitDeyzRKGb3gOImWQ8KgyKnShEj
	 JN0aBXKH9nUGtnKvgDKR5dOXBZWP2O0xyJ9y0J1PVyZpCWGtY5AqBOAhCczbyCjZSxLGB
	 3H4DSR1/vEYxz9WIm9ByA7INZieJoQSb4Ye9LK1tkd9T96M3J1F2oiNW4dWL0YqAZZZm/
	 fhX4LJisbT083nVm2uv8YgwGvhcIl9Lbs19Nzq8cjWrTY/WGUuIlaLOy9VQtnK7v3Bw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4E6D1F000D9;
	Mon, 21 Dec 2026 21:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888111;
	bh=1nI+qs9x/5UG2nw/iWL4DyANYulWP8p3HjtGfaAYgOA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Iikd4WN8gaOTiOWK25fjUTOCq4BRJkSc6x3uKMdyzIeC/jS+HuMD0p8PtXQLiIUvA
	 6ujhC3EfO8F6WMCQnaMJylV7Kw8BgMERTMeGVGqP8q2o/bGTNWJ2JzWToJWTRJVeaJ
	 qchruunB6GW5Z7VhWP4VTjD4CSea/iOSWAO3OzIARl24pRZhGZd5NmPOwwCwXzWbEn
	 4Kly4PGJoCBG1p3qbPvYR4+GyA1ZShfP/HZo09grs0xR+WUF2nc92ak947TBOGwiqr
	 Jpwdb4soX+1zl1yk20+vN7eLts6sJRPHMLlkL7LFYufmHgOG3w9DIhhc+WIq6oMATw
	 ub/+sKgDGOrCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5AAC356472;
	Mon, 21 Dec 2026 21:21:50 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Subject: [PATCH v2 0/4] btrfs: speed up defrag of files with many extents
Date: Mon, 21 Dec 2026 22:21:40 +0100
Message-Id: <20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAGSYKWsC/3WOQQ6CMBBFr0K6dpQ2IMGV9zAsOu0UahBIi42Gc
 HdbcOPC5Zu8efkL8+QseXbJFuYoWG/HIYI4ZEx1cmgJrI7MRC7OXPAaJnIGcHbGgybjZAt7AUx
 RiVpQXhQaWXyfHBn72tK3Zmf/xDupOfWSgdIToJOD6tJpHl2Qvfann3qSktxZH4X3NjTwFP1uE
 vn/TYFDDmiwwpIqVZd0bR/S9kc1PlizrusHGkV2nv8AAAA=
X-Change-ID: 20261219-perf-btrfs-defrag-series-f47292e044db
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797888109; l=2729;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=dmYQDzYbRbni8Ux93VKlH+bhACp7idHhG25Qqn9nvqc=;
 b=4lAL/Au17rh7xjhfFooIo4Id/QPU9NVPqUVUBLYn/OzWJW72yb9Pt86V3P4MR6ixzO9gvzlpM
 ngy497RskNvCLbxfQdHdHjlubZq6PvPDc2GHSAJjwjU9XSAUX3H0ZW2
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com

This series cut the time to run btrfs filesystem defragment on a
cached 32 MiB file by 49% with 4 KiB extents and 53% with 64 KiB
extents. Including a subsequent fsync, the time saved on those
files was 10% and 11% respectively.

                         Base       Patched    Time saved
  Cached,  4 KiB         3.05 ms     1.55 ms       49.1%
  Cached, 64 KiB         1.99 ms     0.94 ms       53.0%
  Cold,    4 KiB        21.96 ms    20.49 ms        6.7%
  Cold,   64 KiB         9.35 ms     8.23 ms       12.0%

Patch 1 skips the next extent lookup when the current extent can
extend the last target. Patch 2 reuses the result of a lookahead
on the next iteration of the same scan.

Patch 3 avoids walking overlapping readahead windows until the
first gap in the page cache. Patch 4 checks for ordered extents
once per target when all folios are ready. This helps when a
target spans several folios.

I compared the series with a7074f67f842 in two-vCPU KVM guests
using a virtio disk backed by NVMe with the host page cache
bypassed. I wrote alternating blocks in two passes separated by
fsync, dropped caches and read the file back for the cached runs.
The table shows command times before fsync, using geometric means
of per-boot medians from three trials per layout in 12 paired
rounds.

All 16 tests in the Btrfs defrag group and six related fstests
passed on the patched kernel. I also checked file contents after
concurrent writes, forced compression and decompression, partial
defrag and defrag with mixed folio sizes.

---
Changes in v2:
- Restore the early jump for compression in patch 1 and adapt the
  lookahead in patch 2 to the revised control flow.
- Use filemap_get_folio() in patch 3 and include timings against
  its parent.
- Explain the effect of large folios in patch 4 and include lookup
  counts for folios from 4 KiB to 2 MiB.
- Repeat the benchmarks on the revised series.

Thanks to Qu Wenruo for the review and the large folio test case.

Link to v1: https://patch.msgid.link/20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com

---
Peder Bergan (4):
      btrfs: defrag: skip the next extent lookup when extending a target
      btrfs: defrag: reuse the extent map from the lookahead
      btrfs: defrag: skip readahead until the first page cache gap
      btrfs: defrag: check ordered extents once for ready folios

 fs/btrfs/defrag.c | 235 ++++++++++++++++++++++++++++++++++--------------------
 1 file changed, 150 insertions(+), 85 deletions(-)
---
base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
change-id: 20261219-perf-btrfs-defrag-series-f47292e044db

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


