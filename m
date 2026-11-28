Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795899111;
	b=a1Gwn125HCuRFtygu8Wyquuw71OEbw0HZadaTka8LacJJYTCfQ5bD8w38uKlfJ8oOBIc
	 H7O5D/BrKEURmzmWyO4IMCaVSNEQeFRmp+ebkHAAUnzSXa0T8Ctgz5IDr98N0DLUXnLuu
	 iAgnHGxBny0UBrb4dWFt5OAzTA1ppDuA0Ys0/IhlzG4aBTlYsEqc71PZb/Yad9+hG2wdd
	 ZbRSMrZNulM/cyVHq5g6POevZYxSMp/jdhVkMoptHWjQNoUIPXXyTXRn0yGi1aMh9Vf+D
	 XjY3qIa0igyQ9I0UGOIRuCUNfThNhR2bfeKQsZgn0zKoyVdSN/YoCHNp28dJ4jJ9iAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899111;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uK+e7Q4c8V0gGnPTlwcgvhu3DGva2s4iFG8xHd6RmFg=;
	b=2W0Wb4DR/g00waMQq6zygUeTen48AGjWcX0GRuU+Y9qlYUClE9M7XhUPhtjkhjqjOu8f
	 nRV6mfz2oTIA70fGXoQEmYEQUcpkfQtyuSt9/VkfZxTtbngTqNfYhJ0TQmw0HbFvqIcW+
	 sqIhgX4s2qQ1SIuZsjSe2VzwN3esH2r8vK8xNhe6sJfSWzVkTGH+MRdel2bpWzj6qvFnf
	 i8RqnWO7I4M3JJP01aOr3w0AIlZf5ti3gYioNQXQdUgYDFo/CiHKYCAsRs8/kbPDEM3tw
	 0YR+1nPudy/4GWja87pZYokMz9A1zZZq77/kpJhSvE0lcUJyuKEUO8G9a9emqi2UGOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOut6iXX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BDD606A31C;
	Sat, 28 Nov 2026 20:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOut6iXX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795899110;
	b=KbmTyL46kslpUvKxOs7XFSHXjNdHcJz2f+vDa4ktNIRf0suoTHgOIj5hDDMuEF3pp1NT
	 c1hdElMUUnAvorQUBHYu30BVyQ0X03NnGISXfzrgHb9SMPZiwjRW5z5g3bbhuF+HeIeBu
	 40Pw64MY/t4r2vWl5m+//ClVd6BI1vtEWaVGYnIih9j+uxHReh/0cYgTXVrSeAHiFvO9u
	 9ehCbQvzsFfuRgk1gwrgz2kXXLULVnvZxcVO49OdE043MsldsMRTjEBWiIuNE8EKohDYW
	 z+/zSMH7yH0NoIxYTDHPStGXmQPnl+I1OclJYB1Bu6dv8CaiMNlpFq6+M9mMh0BIrRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795899110;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uK+e7Q4c8V0gGnPTlwcgvhu3DGva2s4iFG8xHd6RmFg=;
	b=kFbFtVIcUwFutD+ecraMoU72/7h7kEeZrOy9rfgKx4/TXnmi/jhk5SaypawelS2/ilmB
	 TZENWXnjJH87iJeX0XJjRBf1fcLSL9gxND922/3gfSitd98eSWqHeAyZftZD/yGB/GWdp
	 WRYFV+dB0s1bezUZcT0uxsHCSgmjTd/s+5LJCgCMUzKlCwrTOG7DUcmZP1DQndDLFRf3c
	 KNMIWtfguti0BVQnK7T8oqA55qmC7qbpu8PeHTUMT1VvJQ9kyi4GS+0BfC7npdIEZ2SiT
	 x5GN9F1uwSkT/jBwRgPiEAPPlAuFASTrv/buQDqmblnKsk2XkxdVxyc8gPQhMlJDHNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D45F1F000C1;
	Sat, 28 Nov 2026 20:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795899110;
	bh=uK+e7Q4c8V0gGnPTlwcgvhu3DGva2s4iFG8xHd6RmFg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UOut6iXXW8jYU5hYkGZccEPnBlzFliSr3H3WhafM3lQwF2Vj0KPwhz3HrFbl21eUd
	 FbqC1UL/NvjvhCl1/G+0YozO8bVZiVukUMdydLDT/vBOIPzDjqP4J7LuICEh7rMceL
	 oRAfkJOq7KyM/XvsND7FxTxOysBKuzBi8CSHwuwMXCPSQ06LOpjmoI0xBK/j+ag0dj
	 AIC0C7ALDfi5eQhmJbM1vjWJb14mg0hCrrrRDEsai14sE4kNrek0CHGq+O6sHavcz1
	 29FLClmKNtrtSvqNnuefQ9U1c+lv6FSSMfFS45nYqSZGkpirmfRtuQiKM9cyECHJg5
	 GXwHF3Gog85oQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 904734E222;
	Sat, 28 Nov 2026 20:51:49 +0000 (UTC)
From: Wesley Atwell via B4 Relay <devnull+atwellwea.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 13:51:50 -0700
Subject: [PATCH] btrfs: count failed RAID1 scrub repair writes as
 uncorrectable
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
Message-Id: <20261128-btrfs-scrub-write-error-revalidated-v1-1-be9f21eede17@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/03NQQrCMBBA0auEWWcgCdJqriIuJsnEDkgqk1qF0
 rtLXbn+8P4GnVW4QzQbKK/SZW4QjbcG8kTtzigFooHgwuB9OGNatHbsWV8J3yoLI6vOisorPaT
 QwgWzc+THIVxKGMEaeCpX+fwu15s1kKgzJqWWp8P+J/0pVTw67PsXhgIBhJ0AAAA=
X-Change-ID: 20261128-btrfs-scrub-write-error-revalidated-c00a17629d27
To: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>, 
 Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Wesley Atwell <atwellwea@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795899109; l=4128;
 i=atwellwea@gmail.com; s=20261127; h=from:subject:message-id;
 bh=dlY6Hgy4Y/2HK0M1uDDAUTBohfq3S/cIXhDMd7g5OCs=;
 b=fsC7Ak+TCqg3MbmCSXRyY9IuSyt7dKu8JNHQeyNArnqRisGnRzxQm+d1EnfP9RsRxkm9uy3mH
 m+hID/xlR3kA+H9hRdqrjm4zSOAGRV1t+E7GfOyGZlwqjc1nRPrNHqY
X-Developer-Key: i=atwellwea@gmail.com; a=ed25519;
 pk=Buny5Y3000rYoA3OYcxvjG5W3dpuSWh28lf8IVDjANo=
X-Endpoint-Received: by B4 Relay for atwellwea@gmail.com/20261127 with
 auth_id=1671
X-Original-From: Wesley Atwell <atwellwea@gmail.com>
Reply-To: atwellwea@gmail.com
Content-Transfer-Encoding: 7bit

From: Wesley Atwell <atwellwea@gmail.com>

When scrub reads a damaged sector from one RAID1 mirror, it can recover
that sector from the other mirror and attempt to write it back. If the
repair write fails, scrub currently reports the sector as corrected:
the final read-error bitmap is clear, while the separate write-error
bitmap is ignored by the ordinary stripe reporter.

In a QEMU guest on the Btrfs for-next tree, btrfs scrub start -B on a
local RAID1 filesystem returned success and reported 16 corrected,
zero uncorrectable sectors after targeted read and repair-write EIO.
The damaged mirror sector remained unchanged on disk, even though the
file was still readable from its good copy. A healthy scrub reported no
errors, and a writable-repair control restored the damaged sector.

Include failed repair writes in the reporter's final error bitmap and
clear the write-error bitmap when a scrub stripe is reused. With the
same failed-write workload, scrub now exits 3, reports 16
uncorrectable and zero corrected sectors, and no longer logs those
sectors as fixed up. The healthy and successful-repair controls still
pass. This change addresses the tested mirror-based reporting path;
RAID56 parity scrub aggregates errors separately.

OpenAI Codex identified the reporting omission, drafted this change
and changelog, and prepared the QEMU scrub workload. The task asked it
to find software-only crypto and filesystem defects, prove a failure
during a legitimate Linux workload on an unmodified kernel, and fix
only findings that passed the real-user evidence gate. The unmodified
and changed kernels were tested on the Btrfs for-next base with healthy,
failed-write and successful-repair cases; an independent review checked
the source paths and raw on-disk result.

Fixes: 0096580713ff ("btrfs: scrub: introduce error reporting functionality for scrub_stripe")
Cc: stable@vger.kernel.org
Signed-off-by: Wesley Atwell <atwellwea@gmail.com>
---
The patch makes ordinary mirror scrub accounting include sectors whose
repair writes fail after a successful read from another mirror.

The task asked Codex to investigate filesystem defects, prove real-user
impact on an unmodified kernel, and fix only findings that passed that gate.
---
 fs/btrfs/scrub.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index c8da03e14094..b6dc7b5ec763 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1023,7 +1023,9 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 	struct btrfs_fs_info *fs_info = sctx->fs_info;
 	struct btrfs_device *dev = NULL;
 	const unsigned long extent_bitmap = scrub_bitmap_read_has_extent(stripe);
-	const unsigned long error_bitmap = scrub_bitmap_read_error(stripe);
+	unsigned long error_bitmap;
+	unsigned long read_error_bitmap;
+	unsigned long flags;
 	u64 physical = 0;
 	int nr_data_sectors = 0;
 	int nr_meta_sectors = 0;
@@ -1063,6 +1065,12 @@ static void scrub_stripe_report_errors(struct scrub_ctx *sctx,
 	}
 
 skip:
+	read_error_bitmap = scrub_bitmap_read_error(stripe);
+	spin_lock_irqsave(&stripe->write_error_lock, flags);
+	bitmap_or(&error_bitmap, &read_error_bitmap, &stripe->write_error_bitmap,
+		  stripe->nr_sectors);
+	spin_unlock_irqrestore(&stripe->write_error_lock, flags);
+
 	for_each_set_bit(sector_nr, &extent_bitmap, stripe->nr_sectors) {
 		const u64 sector_logical = stripe->logical +
 					   ((u64)sector_nr << fs_info->sectorsize_bits);
@@ -1796,6 +1804,12 @@ static int scrub_find_fill_first_stripe(struct btrfs_block_group *bg,
 
 static void scrub_reset_stripe(struct scrub_stripe *stripe)
 {
+	unsigned long flags;
+
+	spin_lock_irqsave(&stripe->write_error_lock, flags);
+	stripe->write_error_bitmap = 0;
+	spin_unlock_irqrestore(&stripe->write_error_lock, flags);
+
 	scrub_stripe_reset_bitmaps(stripe);
 
 	stripe->nr_meta_extents = 0;

---
base-commit: 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f
change-id: 20261128-btrfs-scrub-write-error-revalidated-c00a17629d27

Best regards,
-- 
Wesley Atwell <atwellwea@gmail.com>


