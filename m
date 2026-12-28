Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798491994;
	b=rnxk9oWsQIv2wM9iUOWS1fELXMvJSxlRbbcmq3FCh/rOFvg9WSGb4Z021qEn86y6nCHf
	 zIgeAtrZWlw/GzY14f+sR/eufdD/89kz6FEncPGxumFd0lCpiKAGmwH5CSF5xDQjvu562
	 dXKS+Jz0x4I4Nvls+QKYO6C6AesTWLBwceRm4gcfloIeAcJK0+LaV9TPWMlbDKvznfR2s
	 czPmapLYHH7/I6p0cyFvqcrUUTM331P2+xSkozNdx/MO/ElFXPsDpDilGOPXWcqRMsxa2
	 TEqhsZvkWMTyp1FnwH3UD8ClD0BFM8b0NvajXfW8peDwvY1gyYh5dp8FXgFMnzpAh0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491994;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=O1a5TGumGmJ1vrfK9W5InmsKI1ujMFGL2FPpAaDn3Ug=;
	b=0yX10QQdavcGG4auQd+/+D9IM/Wqrr+bw1h0cbvL/V+CWilEedQeWky7SQt/zyxly0rN
	 0IXI0iiXizzwcGyzRk7WZEkfG85zkPKTXCUViLikPZDk7wZbDqMVW+o35m+2euZKDuEtD
	 6kdln84PxOi5XwTmeBs1Pu3z4dZM0O0rx6BsK2SzISEFV+jVoc+QW9fQpYOiPOge0tRE6
	 Xtfe752zu7TfHW+AaaaUxqU5mwHBCKVK5YuRQHX8Nl+EDkvpTiHDFMTbC94bvh4nHSq5r
	 xmwFxt07BAyLxeQWXkGy/WgO2wXd96W/wZp5EFdUAxoBjMHHqDJPIB/sAzMnZ3pLCWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj056y1W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF310606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 21:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj056y1W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798491994;
	b=c6M1YGu2fgd2SqaDBsa7WTFNCJyNObKAsth0ZB/J7HdzX9fbdjiEaA3Ht7ND3S02GSw0
	 6ungeskPi52OQ2T/EG2p4/OP5weudw+NtPiLPA2nQZYF/qSayqVa8Rv68wIz46aVCGeix
	 81FYZ+r1hVjDw+O1GhVQyuZyDdvjsLBYbGNP5hk6cOa4qj1bHtutQuMExdonOCf+fq1Mb
	 fBTQd1luS9CGOJM2MJ5Gwvf1s0YRGX/wxz9NAe2jAdG0LAYzWI/ADPRKvdWblf9N9Ct2n
	 ybjosvFkfHzwrQhvw7p7NFuLeN/JpLBgA/CVA34inFG+eGBbOBDf7vUasohPC4iO4NA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798491994;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=O1a5TGumGmJ1vrfK9W5InmsKI1ujMFGL2FPpAaDn3Ug=;
	b=aL7yQR6ZZgPq8pJZOK4UusclYnETTX3Ce/+rf+ZbArhu9NWBY/lug1+1LMpIMMhEySPI
	 azYjeqoC90hWXKonczWALvgGMWC65qCp7SFf9pN/Tbz+3+yE82EfE8+p+e7Iz884Agsxz
	 cKTgbEg6fzYARdSGkI4haa7WenXP+QXrh4X9ajKdfaXE7Wn4oK/Euop9BPMStvO57JUw5
	 JfGqBZMUG4hQdRD1rhILbMRd0wWyo+vd6kCOkA1jklacvxP5G/0OXOUX5di0aKnbr54f2
	 vDnCzrGzNhZZqmZuCge190DOgimbYAop5Sw7lmiF2rr3dr/ElINtwFD/2FTWsx/8vBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD11C1F000D9;
	Mon, 28 Dec 2026 21:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491994;
	bh=O1a5TGumGmJ1vrfK9W5InmsKI1ujMFGL2FPpAaDn3Ug=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Qj056y1WlA0g4WnsmPx7ro5REsQ+z3GaLTlYF156/DzuDQGgOglxWIBQZrFlftGPz
	 Ep4GD49cC7YzsHAWOd7ZKkIh/7lSRB4xKIhNl15Ts8zr3iUuPynMBjpmv0UqBgpf9Y
	 CIM4CcGt/xCreXq2L7JTlS1ocuRUFVH34JSUzMjK979cTLhWzq1WYXAYCDRLqjXW62
	 kiT+LmK+rs2IVnwAh8CPlvKczmxEAJ7UiQo+mXEtz8kaE/3kpFh3ywziWzMRXqgI10
	 f/fPINdh+saunz+/gpAia5yv8XCS/7sc6HXxhpn2wynVqBW2JT4aLaBUGZwS6JBCuq
	 sJgObz64Rue0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5AFB858485;
	Mon, 28 Dec 2026 21:06:33 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] btrfs: speed up defrag of files with many extents
Date: Mon, 28 Dec 2026 22:06:25 +0100
Message-Id: <20261228-perf-btrfs-defrag-series-v3-0-3e1332ffd9fa@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFHPMmsC/33Oyw7CIBAF0F8xrB0tiJK68j+MCx5Di+krUInG9
 N8F66IudHknd07ukwT0DgM5rp7EY3TB9V0Ku/WK6Fp2FYIzKRNWsANltIQBvQU1ehvAoPWyglk
 AywUrGRacG0XS++DRuvubPl/mHG7qinrMXm4oGRCUl52u82nsfZSNCdsvPZdyuXYhFR7voZFm9
 LOJFb83RQoFKKuE2qPQ5R5PVStds9F9S/KmyJYQ/QOxBElbCmq40Pygl9A0TS+H0TEySAEAAA=
 =
X-Change-ID: 20261219-perf-btrfs-defrag-series-f47292e044db
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798491992; l=2495;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=+Jjheqx1UHt5hzN7V7CLYxJ2s05CGlgulaE60S8y8Q8=;
 b=ZDcrWAFZ6LkOZxIUtOqcS7rVJh5qkgRnkD2x2qTJJHuyhsWSqlKZ0KkHLvRGret1S++/WXHz1
 zi05vEIcBncA7wev7uuop2phINyvtUbC9igg0MRSMenPx5KQfPkXVTU
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com

The first two patches avoid repeated extent lookups when selecting
defrag targets. Patch 3 skips overlapping readahead windows on
cached data. Patch 4 checks for ordered extents once per target
when all its folios are ready.

In v2, readahead from one defrag ioctl could make the next range
look cached. With a 4 MiB readahead limit on a cold 32 MiB file,
only 13 of 128 successive 256 KiB requests reached page_cache_sync_ra().
In v3 all 128 did, as before patch 3. A single whole-file ioctl on
the cached file still triggered just one readahead call and no
block requests.

I timed whole-file defrag in v2, excluding fsync. The table shows
the geometric mean of 12 per-boot medians for each extent size.

                        Before patch 3    After patch 3
  Cached,  4 KiB             2.58 ms          1.69 ms
  Cached, 64 KiB             1.98 ms          1.06 ms
  Cold,    4 KiB            21.65 ms         21.30 ms
  Cold,   64 KiB             9.24 ms          9.40 ms

---
Changes in v3:
- Separate inline extent conversion from target extension in patch 1.
- Move the extent map comment to the lookup in patch 2.
- Skip the cache probe for nonzero offsets and disabled readahead
  in patch 3.
- Link to v2: https://patch.msgid.link/20261221-perf-btrfs-defrag-series-v2-0-af971d47c46c@gmail.com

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

 fs/btrfs/defrag.c | 231 ++++++++++++++++++++++++++++++++++--------------------
 1 file changed, 147 insertions(+), 84 deletions(-)
---
base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
change-id: 20261219-perf-btrfs-defrag-series-f47292e044db

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


