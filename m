Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981899;
	b=zPxIYKdEYQgtRCtuRQhnwB6/kAsUHsdfkef8Mzf083GCOq4B02lhKF48p56ZB4Rvb8Qh
	 Uh4d4bn/lVLZaubR81DwzMT3vb7I12s6bl+onqdr9nt2QaQ2zQN3Fx67rUnlnrS8HgBbl
	 +6v5Haktj9OUiFP3waPDYmhRlUYoA0K6Jz84H9/uXc3lV3kbqx8lhaKR7/UaRlIRHxOSO
	 YJagBJU2OGpMebkN054zvMmzso2h4nn4HuMPwJwaJoslxs2GIeobGzu/jZOzTydCw6aTI
	 Z0E4c78iYv8QLL3IOrH5DtLFrwVQoeXiHnfzvOjMp7KBSYf11uo162bHDKn3ywWBhxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981899;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IvTytTlWLXzgKZyp7ne3qgAEIT3HtktAylUpLo22aUI=;
	b=rFFda7jkewFcU6U5rsiHSZTbx1OpdmKC9MH+UMkd6zdllpIyWNTrcBHfWPyg4qdQ+HxM
	 769PWJeEZ4Ugix59S3AI/4My06ZxGcjD+q1CWeHZwxzCU0kNebsX2W0ytgABs01+jmKrV
	 QSs8Irkhvm8hF1C5ObrqhGn7v077994fL8x1NmBcDQyJg6g0EL1n3oShSMG9+qFAzmaqg
	 I7Ph4M5CxLZjJGc9VBkeFt90TBV3qLGjPj2V0YWYYf+GFQMhkGUlprWSQJi+m8dqePGSl
	 O2kltuQcxFrqGd6YT3txYlFdTX7i2E6e6jOgPFFF5h0wpZ+VBXCdXJfuSf28w96Og3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iY/uFioa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3001B606A325;
	Fri, 11 Dec 2026 09:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iY/uFioa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796981898;
	b=eeZFTrZ6N2BYCsUnwOW9Irpfa8I0phZY86J34vVydmYeGE/0crXHhEaYt1f/W6+1YfO0
	 lLLnW3wFatFcNHrWNJdY99BVq/DP/Bo/e4QW8SXPPrtnwNz1Wpf9dNVcAZco5A/q2ptfo
	 PQ77n5kjUpKMMFhChBjXkCKoF4HLBL9nmfq70HQDxLvgnhQpUVtQP26LLszPkm5XXxcV0
	 nEYMEaR3xi6EfYWO1ZIiVCsQK/HphHDSMMR23bHiWJpbkfuVK2eoOpexGEWKm3Eo/VAb8
	 7DvyErWKpffv/wYaW8OK/ZjvyDYIO8GCPRy3Ey6S71z1+j5gusKzROmhw8MdMxhp72w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796981898;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IvTytTlWLXzgKZyp7ne3qgAEIT3HtktAylUpLo22aUI=;
	b=tk19lcStIRmLG21GInfHqGHYv24lQzxIZ+o1BT5/0pd3J5b7N6HsWbrDcT+/55dwfFa8
	 KGFrOJGUSTdlFV++46xCO+xJ4HSna1U17vEb3pAzl61YYuWmgF7tEavo6FI6bSjK6U/C6
	 cco3UR5sbCKf47bvD9/3TgcD6ps9gmDosCiZjHA3KA6on7HveR8sbhn94DNQSDgH43+Ui
	 +xl1uOmDenEM3KdUb6jOfvaQ/HsFI7Z8xUZ2wFG8omQncV9hk9u62AoTnStdDSyXiZsK6
	 O6akxxRvu2NNiD+UQYoPV3nQbfLl8+hWdisiyxzLTJe2BQWcAiAsDsOeqzySLh+H2Sg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 525791F0093B;
	Fri, 11 Dec 2026 09:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981898;
	bh=IvTytTlWLXzgKZyp7ne3qgAEIT3HtktAylUpLo22aUI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iY/uFioanlJnwo0p1lqQev7gby37GNjGJtqulLKDhwhRrPs4Hf0B9ncWSF8Q8VKlt
	 tYEXlxqhv0XTaqPj503Spi5oasZwCEgOzMquM8IQow0GCthpNu+oOWS7jTbi7RZBBN
	 WiwK4t/Jjq7UR5DpxkNvuL+qPXwqg00lJom9t90WBZfpY3E/6DVZs3VA0s2CsGmapS
	 vIHAu6DR9BxdffwbW/qwcKgwkc5V8zYE0RaWPHEPrptR5QPR01cOSWjQYUkfXCJov+
	 Qmcfe3jpVmcT9Wxt7o9KA6u4j4E/lEbe2jS6o8M/O5x7lgt566vXo+L+frT3/70RiV
	 YbaxwipT0RYMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD5CC52738;
	Fri, 11 Dec 2026 09:38:17 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 09:32:29 +0000
Subject: [PATCH 6.1.y 1/2] btrfs: ensure no dirty metadata is written back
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
Message-Id: <20261211-btrfs-alsa-61-v1-1-93d2ccb0b18c@certik.com>
References: <20261211-btrfs-alsa-61-v1-0-93d2ccb0b18c@certik.com>
In-Reply-To: <20261211-btrfs-alsa-61-v1-0-93d2ccb0b18c@certik.com>
To: stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>, 
 linux-btrfs@vger.kernel.org, cassiogabrielcontato@gmail.com, 
 Takashi Iwai <tiwai@suse.de>, linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796981548; l=3679;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=c/kgY9tjqWUuVjB87tGgI9AYoRuBggN5iOlFxu1HXrs=;
 b=8Gn7n/Qp4njy0hlD64SwFDPKXNfNhq1YzA6syZHfNWNfQ/REWmRAOVItFs9/C2o/94IC61+XE
 QIahGy5LHhYAdNzDD5qJH2w3V9gtkJalFFkhbni+BUw3PYY+udPMV/g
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

-- 
2.43.0


