Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797766261;
	b=U7DOb4sTenO4QouQojmXHs2SEMBh74/Z1ox/FWYaxXSnprNIdm2Q02ME4M4hnBpdxlb1
	 v2SQNYuAtqwEEfDsoj7PVr0z9TE3T5X+BZ+JvSvbwQvxrqEpITrgly000zRBAPkaOhKmm
	 5R1bwFAuJk1fvTWre4AszJx6CvrEnwFC9gIHvpQxPYXvq2xfxvFwlcMmB/TDsRpACcdw5
	 S0qCpbsJAneQF4i++Lbv+yYTzKEkGJxWTrm802tzqyWcdypNSExNirmG1AVTMAtnl80e0
	 rb3Ak9eQlJ1sUSQ4Q5UY1XsgjYK581aIVrwiB7V4Ts5MHqk55QhycWd7QjJjFZilFdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766261;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7oAfusJtlpdcG1eLFZV+U791/Y/ebKk/JOAvbSB3v1w=;
	b=JZTXkJw20rqB0jY6K4NVGUQPWDuPvpz1Yi3r5rqTU7c2wsajy5rqCGr1CR24J1yB7vXs
	 /xtl5UQ5HI2LPPGIRJDdFq3T4Jxjr4rFCS/y/BQu0qfQpt8vOLq/I6k8TAGf/Xm5AMeA4
	 93k0d8xDOs+ltSPbF1y41qps/7bi/KMrh7EGij4XN5hoC8QFVFpm26r1sMJTVXnxeioEb
	 TFPJ+wIAcnW3p6GxVyGeO7BgmjtNe76/GB3g9HSOrR5okyg6rOFLprdbXf0uZuO6yrQHa
	 sJDMG/hNYk/sO6vokFySvjph51f0ydhASkGO/WM0ht0pjmlhshn0i/0pomf3N8cONpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxPlmbhK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9FA606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 11:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxPlmbhK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797766261;
	b=jYir+741ixauj1S0q+wTR3l5G70quPMbCEm1u3/s0GdKnDdxP+SkKTQL+Y6pByCXMg1b
	 9WDssqBPMQ/EmEuZTOBu1wqZr3Rnu9rntd00FVTAzOpCmv9+QVg4a45pnz9vhBqBMnuuB
	 F9duDO6F4G7UsfWtpucreynNN9CtZehGFX36CynYKFewGzjWhiAXn2tQ6hlghWjJsLH+q
	 3aICf6Up7JvLiuNhRDDNbe9l+EdGSkB4QdLnq6eUHiQhQsSwYM3Th2SAcB/znYoqsjVj1
	 1zFOdoWe0IK45BPN0WWCpW2IXSdf5rBf0vZSYziYhXjv3JGJj1E9hLdPMBrB1i/lUKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797766261;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7oAfusJtlpdcG1eLFZV+U791/Y/ebKk/JOAvbSB3v1w=;
	b=cPhEwc4uzAG1FXmpcE2amFuU5JUVqtODL/erNJAH9oBj2VoZcPGuHSHY/uOkAvLXXZiE
	 l66qmlA4TzGLQU/jrlsev9mi4eDaKmeyGm+yC0UmJt+vzkmTP5xgcgj+tqxgUUWzaRxCJ
	 DYq6wf7X8PdQ5ce8jpZ8ScoDPQoaschITaulNaagNIUsx7a9xvlOsBRxs5EvvKAJyCmnB
	 6Pm3OUV2h0bw+weBB7R8Tv0KoXPr7jQp0zdezIlwGBU5a039OLzjd79XFeUFKE1mKM54O
	 PVKHdrnUXlCG7eU1Lum/Rw2kg2hzjD4hj3v9h6E+lcybmjSSIx9Anxxdi8y9/10iFsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA11F1F000DA;
	Sun, 20 Dec 2026 11:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766261;
	bh=7oAfusJtlpdcG1eLFZV+U791/Y/ebKk/JOAvbSB3v1w=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JxPlmbhKUVCWr54WkFCIApIDd+Wpm4asWc+fbOs+7ZsEZCjVc/I3TB0gFfk5chna/
	 KebI5RypYctztRiSejik3Ka5JOY9zJdHIBB/50NsscsKku9JN5hu2cD18fU+tfRtbo
	 N9V7RgdINxsqVvdVOApM9c1E+VnaSiwEBkvcJNYPLhFmpaFvkuz3jQZ2Q1PGKtpqsh
	 LolIx3PYUQljeKLJ0PHJHeRAu9nBet8DGqrNgu7mqyE4/1RtZ185mSRqG39px9jfTT
	 bWtftHZzk8spd/mUT+4wQRlU7rMyO2sngibC//NTPcIkfTD/OJNXQvj9yqdfykHy/5
	 Zi8bTsED+HKrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 65B0E55C88;
	Sun, 20 Dec 2026 11:31:00 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Subject: [PATCH 0/3] btrfs: send: avoid repeated clone source lookups
Date: Sun, 20 Dec 2026 12:30:54 +0100
Message-Id: <20261220-perf-btrfs-send-clone-source-v1-0-471cfc8a64a4@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAG68J2sC/03MQQ6CQAyF4auQrm2EwTjBqxgXM0ORGiykBWNCu
 LuMblz+Ly/fCkbKZHApVlB6sfEoe1SHAlIf5E7I7d7gSneuXNXgRNphnLUzNJIW0zAKoY2LJsI
 21b4Mzcn72sNOTEodv7/89fZrW+KD0pzN/IjBCKMGSX2ech7/9GdgGVgItu0DAQ1MUKsAAAA=
X-Change-ID: 20261219-perf-btrfs-send-clone-source-dc370a947737
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797766259; l=3016;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=FAA1ecoe6rPtHoHndLmLTeMfpymo5einVqXRZCwYy4U=;
 b=goQNcHhlOa9OMeNfDTFobHnCgzU5ZJ1gXrqJ14r9zM84aY7xOFyULN0zXJYvBbXauVHR8weVV
 NQ1tZ8h+QJmDxXos9l6D5lpmu/t/WECaiWX1dT623MHoAe8QaSOKRfZ
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com

This series cut the time to send a fragmented file with one matching
clone source by 55% with warm caches and 50% with cold caches. With
2048 sources and the match last in root ID order, the warm send took
45 ms instead of 77 ms. These times include fsync of the output file.

                                      Mainline   Patched   Time saved
  One source, warm                    50.56 ms   22.92 ms      54.7%
  One source, cold                    57.57 ms   29.03 ms      49.6%
  2048 sources, match last, warm      77.30 ms   44.62 ms      42.3%
  2048 sources, match last, cold     353.67 ms  317.72 ms      10.2%
  Clones within the send root, warm   65.81 ms   46.71 ms      29.0%

A file can share thousands of extents with a single inode. For each
extent, send resets the candidates in all clone roots, walks the
backrefs and scans the roots for the best match. Even with just one
source, send repeatedly looks up the same inode and path and often
searches the same leaf for consecutive file extent items.

Patch 1 picks the best source during the backref walk.

Patch 2 keeps the last source inode's size and generation and reuses
the path for external sources. Within the send root we still resolve
the path for each clone to account for renames on the receiver.

Patch 3 keeps one private copy of the source leaf per send and uses
the next slot if its key matches exactly. Otherwise we search the
tree as before.

I wrote 4096 runs of 8 KiB separated by 4 KiB holes. For incremental
sends I used an empty parent and either one or 2048 explicit clone
sources (-c). One source shared all the data. For the last row I
sent a full snapshot containing the file and a reflink of it, with
no external sources.

Both kernels issued 4109 clones in the full send. In a separate
profile of that workload, calls to get_inode_info() fell from 8231
to 14 and calls to btrfs_clone_extent_buffer() from 12393 to 88.

I ran btrfs send in a two-vCPU KVM guest with input and output on
separate virtual disks backed by the same NVMe drive. Cold runs
started after dropping guest caches and remounting. The table shows
geometric means of the per-boot medians of three runs. I used 12
paired rounds for incremental sends and 16 for full sends.

All 81 tests in the btrfs send group passed, including btrfs/277
with experimental stream v3 support. The benchmark streams had the
same sizes and SHA-256 digests as on mainline.

---
Peder Bergan (3):
      btrfs: send: select the clone source during backref walking
      btrfs: send: reuse the last clone source inode and path
      btrfs: send: reuse the clone source leaf for consecutive extents

 fs/btrfs/send.c | 248 +++++++++++++++++++++++++++++++++-----------------------
 1 file changed, 145 insertions(+), 103 deletions(-)
---
base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41
change-id: 20261219-perf-btrfs-send-clone-source-dc370a947737

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


