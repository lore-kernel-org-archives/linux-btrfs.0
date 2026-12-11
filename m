Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985078;
	b=EsvRwsnIeE8HFiKJfbaHwmg26No4zPUuHUNJ0ukfzq1T2ZYRdNSEd0TPWrPs0+W305S/
	 LheBOaOsXyvMHBCLZB+9swhQMuG5m+6XSeWODfGfE+/l/o1dNLLHFVrAP6+oJ7HhLIa04
	 uLeHpPq9mbt+l4PaVf9JcGAdqhWcCMWczRvQ/HGGSuIrv8NFz+tUUDr6ddXUi0KbJX7+Q
	 cHxbR4pDyrcjhx/dQhy3h9VSyWW11Axy4lPmFGZLgclaHMNpwZVajm/d4ntcVsdzj75Eb
	 vfHEydzYyE9HAAPxy53eJCIPCmmSjItA2/KxNa8HQYwat9jN/S1AziKkDzi3ckltm6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985078;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=npEKlwSSmbQfXSMM1uG2RsD26lL5S3FBGqVC31nZBy4=;
	b=qsxqh7jIitW/BR+wzb0DvMZR7au6vA+g0Gy6s9CNsNiFsg8CaU2JkRwCQ1iwsLrq/nSd
	 HvBk3XdYLgchdZIT/CSWLPHDAnQCEL3Do9r4Tviy4ycz2EFlMSJPtqRTeBkefKtZg3j1z
	 rA39jCulnahBisy3uYlAiDf3+qf236N2mQ+EVvhrRbMKhDrJ+TrVu1nQ49G083yhxaZbQ
	 SrCBdtNNgNA1i+HkNLP9rUyo107LsmPgNsJY5R+/vKxW+mzCYLqmCndm7kjcs+ql72aFJ
	 nSJNFFyTE8PZke7KXtAfUyoFaNTSPEU7uRjD1A3UXgUTemjhHOwu7CRhUrFjni+/hyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orNWLSk1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD02A606A327;
	Fri, 11 Dec 2026 10:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orNWLSk1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796985078;
	b=hlbG017Bg4X7pufvDP+bVn7xJBT7rVS6vqEV1fgTs29vpIsYaVGpFndkbamgOXYEdq1K
	 Z4CmCYPkBq8hexfxj+S13v1clDFBH3TztTu3mXANetOyfpNBHhkBHvggRR6/0Vu/7ZRzI
	 uoastf9ESMNGWmxoZXQqP/yVC0pG0qEXFl/P9cI5oC4Q9hlPCi7GEEd2lABpsErykiXUx
	 fDHHjtTg+EegtuKTMtuhZHQ2g2dQsZmNSiPpVFJ2yJKdf6/restDUsbIatuZJcPpfMKSO
	 i6jA5vOLvS5zjFBW+IkIeRLyDrCB1kmHwEKaM/mkC5ZiAFGD0Jnw1ZbLGLdqvIC5XQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796985078;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=npEKlwSSmbQfXSMM1uG2RsD26lL5S3FBGqVC31nZBy4=;
	b=aocW0ISL746TklDpSaORV8NH5xKbGZkwC/nhIAB8DssJgGKLEi4uWGdmwurmj/M8hdjJ
	 3+O5NlPQWzEypbdLbQEdvjcx5bC0BRiwBW/LNKo195/ZfZR78usdJxYj+FX9JFW09q8LL
	 mWBlczpC6JRyLxAHT3jrrhK0wImjJoC3vFj5/0EW2XstBkJXdnp2AE8HsKDXBLfouRUL5
	 TsEWgEUfvm36Pb5md57hJ9V5wWDFpnEEj9w5AsG7kn2eEPblTzfkzJZp0MfM0LKiZ8NuX
	 H7ocGgJMLtmnemrzUFAmmmtgZZfTnfKLdIBx4YENxw8L4nrrfhEXE/b0yAq4pTS8XlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B82BC1F00A04;
	Fri, 11 Dec 2026 10:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985078;
	bh=npEKlwSSmbQfXSMM1uG2RsD26lL5S3FBGqVC31nZBy4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=orNWLSk1M3PE0YUJyTYY7oFUYVc+wdCn3Amxq8flAGb3CRSPGD3jwisAV529wlSG+
	 aBQtJFHCPV7ITs4F3r1ovQNc8WMzmM7zBysubQmNY4BGVopes3Uzm9JPgBAGmuC4jK
	 CcbU1YJeswOqg29z2ocZuEpCl6FLy6MGcGtgcESkrXQ3QVrRQodqvGLnVwbQ22cMg4
	 dIIGMhWTwz35rjg/LzlhZ2PJWqH1usH8J96PuUIj8BseL4IRKxuE4KabXiCQNaVGbP
	 3E1aas6yJHSuIH0mFAX0pA3zs1bUkGaI1ae1pbYgXnKMXuD8zWCmWRSYGokIrXkCvu
	 jWhvHArQg7w7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 43D0352785;
	Fri, 11 Dec 2026 10:31:17 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 10:28:13 +0000
Subject: [PATCH 6.1.y v2] btrfs: ensure no dirty metadata is written back
 for an fs with errors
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
Message-Id: <20261211-btrfs-meta-61-v2-v2-1-166de6924ea5@certik.com>
X-B4-Tracking: v=1; b=H4sIADzQG2sC/12NwQ7CIBBEf6XZs1sFdU38FeMB6GIxCobFRtP03
 wW9eZyXmTczCOfAAsduhsxTkJBiDXrVgRtNvDCGoWbQG01KK4W2ZC9452KQFE4avWHe0Z63ByK
 os0dmH15f5QmoV/0bzj8sT3tlV5quFa0RRptNdGNDwnEoKd2w8fX/DSzLB/RpqOSsAAAA
X-Change-ID: 20261211-btrfs-meta-61-v2-faee465e3766
To: stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>, 
 linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796984892; l=3928;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=a/0vVoAPdC9dVDzpJxghr9pY2gmbNahdHiTrOY19Vxo=;
 b=hM+UNmQDQhdYcvBjI5tEsLFjvSKI7GLOapSUPnsxQa7kMdeU5xMzKT8E9GTKJZEfiKDUx/5qi
 YvWTPbzWJZ2D5RLm0IxzfZYuwHTlj7kEuldK5LijGW+Da7x4XL4A7K7
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Qu Wenruo <wqu@suse.com>

commit 2618849f31e7cf51fadd4a5242458501a6d5b315 upstream.

[BUG]
During development of a minor feature (make sure all btrfs_bio::end_io()
is called in task context), I noticed a crash in generic/388, where
metadata writes triggered new works after btrfs_stop_all_workers().

It turns out that it can even happen without any code modification, just
using RAID5 for metadata and the same workload from generic/388 is going
to trigger the use-after-free.

[CAUSE]
If btrfs hits an error, the fs is marked as error, no new
transaction is allowed thus metadata is in a frozen state.

But there are some metadata modifications before that error, and they are
still in the btree inode page cache.

Since there will be no real transaction commit, all those dirty folios
are just kept as is in the page cache, and they can not be invalidated
by invalidate_inode_pages2() call inside close_ctree(), because they are
dirty.

And finally after btrfs_stop_all_workers(), we call iput() on btree
inode, which triggers writeback of those dirty metadata.

And if the fs is using RAID56 metadata, this will trigger RMW and queue
new works into rmw_workers, which is already stopped, causing warning
from queue_work() and use-after-free.

[FIX]
Add a special handling for write_one_eb(), that if the fs is already in
an error state, immediately mark the bbio as failure, instead of really
submitting them.

Then during close_ctree(), iput() will just discard all those dirty
tree blocks without really writing them back, thus no more new jobs for
already stopped-and-freed workqueues.

The extra discard in write_one_eb() also acts as an extra safenet.
E.g. the transaction abort is triggered by some extent/free space
tree corruptions, and since extent/free space tree is already corrupted
some tree blocks may be allocated where they shouldn't be (overwriting
existing tree blocks). In that case writing them back will further
corrupting the fs.

CC: stable@vger.kernel.org # 6.6+
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ adapted to 6.1.y: guard the shared metadata bio submission path ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Changes in v2:
- Sent on its own; v1 was wrongly bundled with an unrelated ALSA fix.

6.1.y has no write_one_eb() bio submission and its BTRFS_FS_ERROR()
is a boolean, so the check sits in btrfs_submit_metadata_bio(), after
the read branch and before checksumming, and ends the bio with
-EROFS. Every metadata writeback bio in 6.1.y goes through it.

Tested on v6.1.194: x86_64 W=1 builds of disk-io.o and extent_io.o,
base vs patched, no new warnings; base and patched kernels pass the
built-in btrfs sanity tests under QEMU/KVM. The error-state writeback
path was checked in the source, not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 fs/btrfs/disk-io.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index e7b7e852b7aa..bdc76c8c047d 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -760,6 +760,15 @@ void btrfs_submit_metadata_bio(struct inode *inode, struct bio *bio, int mirror_
 		return;
 	}
 
+	/*
+	 * If the fs is already in error status, do not submit any writeback
+	 * but immediately finish it.
+	 */
+	if (unlikely(BTRFS_FS_ERROR(fs_info))) {
+		btrfs_bio_end_io(bbio, errno_to_blk_status(-EROFS));
+		return;
+	}
+
 	/*
 	 * Kthread helpers are used to submit writes so that checksumming can
 	 * happen in parallel across all CPUs.

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261211-btrfs-meta-61-v2-faee465e3766

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


