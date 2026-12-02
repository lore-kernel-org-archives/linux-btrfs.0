Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796202070;
	b=NYPh4Lym2XJXRTq9ZVcNpD2ulsxrNnqMdkEtpRMqJj0YHdK9qh8Amq7o233uybVkStX8
	 ZHPhMRUr0XRYT91oV0OBkHVkpwHwRuAzvfrtNpJIFFNcVBA1vbbaQB0jPijECM3xnt+oD
	 r7W/ZDt4qOutLP2eNbk4Ptu+3qQaX+ClEB5csIjYwGX1dXfh5SU2k7j5kqZRkePiBHDYK
	 kP3iCwAS6Iz8Nqhw56CX6OXMH6FV6p40ZOTTvB/L+imIxnKuboXWDkIed34mErYdJitnS
	 L+NaAFGbCKOmW/coNHjJ/BywqrE2HFlz+cwHxqUIFV0QoD7xLXUMvWBJirXeml8GHBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202070;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UijecUEjcWWwaLv1Bjjlb9f8zhbn7hJrJqIn/Gp6VT8=;
	b=hf6XyHGMGwwlXdJagY2ouw/QwNmcLLyFHGjLBeLQNozhPCzKw0/N28LsFnyu9xJLzxzu
	 uR7A3G2Zxp0Hj5/17lVN/oDqNdED7rnT1J3Q13VbIXqdKjgh8LSWNtQoWLlKy9tbE+qmy
	 X+7mzgSmjuN/A+9nk/GyA/rBOEw2cyoTy2NcQyROQ98cJB3VoUc24UgKcgAYedAGrMr45
	 lXFkSKJBdLIoWnsuWYo0X+XOztQcskvoMdOyc50e/OSY1buX2zVH6OtXuYDqhJsjtedCZ
	 bnWMbl2HOuG2tn8E9Fo/bZmYdjOwECtZhFqKDocNtpSUfhunz8prxKt/mgRct5aIUTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfQWQy3r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B3F606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 09:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfQWQy3r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796202069;
	b=Sm+9G11LMwgG7JH8rtbZCcz2BwLD7I9iDwj6id0sII04SqzTu0VO5TjmZShP/C4oxP3x
	 kcZc8QqJvWXCZBj8iIaMndXd/PCWId6LM0LEz0B3FQpGZpRU3k7SxPPKwEidmwcGktno1
	 kq1QR9k0bK5n+3sKAiHMm0B8lGiImcleVfubkWK2/D9Bl51hgPf14BI7IBjUDRIilO6rH
	 2EJplrUuEQS748Vnqvr1CjrZBUCiilHUEuXH6239v+M6G+RsuRIdvioX/0T/IxuSiCVsM
	 S7BHs023DzZMX6b4//cwcM5GO4/EkDO8KGQZhDWC9LjEbYyKifbkFxrD9fNS2qWQuVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796202069;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UijecUEjcWWwaLv1Bjjlb9f8zhbn7hJrJqIn/Gp6VT8=;
	b=tsU6eor15A428xTXq0IBt3mKnnmuq5kW+XvvINUYvD32ZRxRyb8WNGeaFkxmSJKIsGH/
	 C6duBHdiFVz478knOQVaC7qnKdmlGLl439ipPocXkXYr/CDnE59PTsNMfryzlPPMGXDw+
	 5zOb3nQQZrYyVLUQVknTUt75nLHI0qzD6ACwNTOSp3VzHxmikunlJfNDHuyPRSPOPe2sp
	 s4Tm/6I52sWxoS7JGcVqDi5vWJV6oA2RopSMqdEWMTzKnqMXB1yi/9LMbzndevyTQi5Ej
	 sxh6p05Rq8kGxF82v2+Hw6scll7okhbE9PfxKP9eSOTtdEF3ssfP5ILpqune1SBH6gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A46A1F00A2B;
	Wed,  2 Dec 2026 09:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202069;
	bh=UijecUEjcWWwaLv1Bjjlb9f8zhbn7hJrJqIn/Gp6VT8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TfQWQy3rT40lyVEKS5uCnDR+VBYoLcJ0vRmUEh49SijG/BVBvYlINGeTHWpSfUKd8
	 qCYA7F4FKy6Dq4WrbqXChcWj8Xo70jVhWVALnLgZbCcWcCj0nJsDEg6V8Q7iYqSC1T
	 hLIT9AhBa4fkCxXdOjab53RX/unZoVGX5+fquuaZ4uTkBVkyyLNdQsmlNpaQkS513R
	 8Ti2s9CsN/M1530fzo/8jamePzrXLhW9qh7MZnuDvrLAOEl47ZU/GT4rJKAxApkTvI
	 hlK8J1711Gggrw+6V1ENHOhLwaMDJX4ZggRiJIb8ROw4X9lE2AQxh/eo3x205ledUj
	 BjuX1PDEhhi0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BA7D4F320;
	Wed,  2 Dec 2026 09:00:54 +0000 (UTC)
From: Karthick Kumaran via B4 Relay <devnull+karthickkumaran.asv.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 01:00:50 -0800
Subject: [PATCH] btrfs: skip the subvol_sem write lock for a no-op
 subvolume flags change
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
Message-Id: <20261202-btrfs-setflags-noop-read-lock-v1-1-9e2152af7219@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqDMBBG4avIrDvQWFuqVyku0uSPHSqJzIgI4
 t0bunnwbd5BBhUYDc1Bik1MSq5wl4bCx+cJLLGa2mv7cDX8XjUZG9Y0+8k4l7KwwkeeS/gyAtw
 TfdfF253qY1Ek2f//13ieP30duvZvAAAA
X-Change-ID: 20261202-btrfs-setflags-noop-read-lock-ece18e944d35
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, Boris Burkov <boris@bur.io>, 
 Leo Matrins <loemra.dev@gmail.com>, 
 Karthick Kumaran <karthickkumaran.asv@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796202055; l=2624;
 i=karthickkumaran.asv@gmail.com; s=20261201; h=from:subject:message-id;
 bh=lx5Q5sCS1clhSUCa2+ZrrX38yHQr/Yz5/LGixnXNMZk=;
 b=RtKf/hsEVF71sraQUZiLjNaTCBHFkt34FW+uo5nWUnudAhsxGwWCQTuHhZft2gxgwRWvN64d5
 8Et079PWq5iCKP5Q/9ExbnNqSE9lZLKVAasqKAaW+vKtJYnuaFvaf+b
X-Developer-Key: i=karthickkumaran.asv@gmail.com; a=ed25519;
 pk=HwK16Nrj8POCgNqn86RsHS7oXoo+y5CTJNTtHf95UBQ=
X-Endpoint-Received: by B4 Relay for karthickkumaran.asv@gmail.com/20261201
 with auth_id=1715
X-Original-From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
Reply-To: karthickkumaran.asv@gmail.com
Content-Transfer-Encoding: 7bit

From: Karthick Kumaran <karthickkumaran.asv@gmail.com>

BTRFS_IOC_SUBVOL_SETFLAGS takes fs_info->subvol_sem for write and only then
checks whether the requested read-only state differs from the current one.
Subvolume and snapshot creation hold subvol_sem for read for the whole
operation, which includes flushing delalloc of the snapshot source and
committing a transaction.  So a request that changes nothing, such as
clearing the read-only flag of a subvolume that is already writable, has to
wait for every snapshot creation in progress.  While it waits, new readers
queue behind it, so new subvolume and snapshot creations are blocked too.

Tools that make sure a subvolume is writable before they use it issue such
no-op requests routinely, and on hosts that create snapshots all the time
they stall for the duration of a transaction commit.

Check the flag with subvol_sem held for read first, the same way
BTRFS_IOC_SUBVOL_GETFLAGS reads it, and return early if there is nothing to
do.  Otherwise take subvol_sem for write as before.  A read lock can't be
upgraded and the flag may change in between, so keep the existing check
under the write lock.  The early return comes after all the existing
permission and argument checks, so no-op requests fail with the same errors
as before.

Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
---
 fs/btrfs/ioctl.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 3de41987b5f5..25f791f8fd93 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -1376,9 +1376,22 @@ static noinline int btrfs_ioctl_subvol_setflags(struct file *file,
 		goto out_drop_write;
 	}
 
+	/*
+	 * Subvolume and snapshot creation hold subvol_sem for read for the
+	 * whole operation, including a transaction commit.  Check for a no-op
+	 * under the read lock first so that such requests neither wait for
+	 * creation to finish nor block new creations behind a queued writer.
+	 */
+	down_read(&fs_info->subvol_sem);
+	if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root)) {
+		up_read(&fs_info->subvol_sem);
+		goto out_drop_write;
+	}
+	up_read(&fs_info->subvol_sem);
+
 	down_write(&fs_info->subvol_sem);
 
-	/* nothing to do */
+	/* The flag may have changed while subvol_sem was not held, recheck. */
 	if (!!(flags & BTRFS_SUBVOL_RDONLY) == btrfs_root_readonly(root))
 		goto out_drop_sem;
 

---
base-commit: 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f
change-id: 20261202-btrfs-setflags-noop-read-lock-ece18e944d35

Best regards,
-- 
Karthick Kumaran <karthickkumaran.asv@gmail.com>


