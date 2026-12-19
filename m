Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664088;
	b=QlPtKqpRpamcBVwi8mwCrp6Y3/I5yN85OYEKXY6GAsCWmmW80OdpjMBYJMnA7lsUJO/S
	 VGIGR39XYKrZSqDYTsirn4zj0+YGzIog7EgxBNV2HiVhb2Xlsu1Gxn9DYKpe5jzB6kP+/
	 Jafy/HyovCcMyy/3uH0VxwIifSiAtRWXMj+W0LTXkSzdRu7HvcJvdx0OK14VmW9Nq50jy
	 FgC2DiWdHNvDSIYr0KH6pkGWeqlNVPKawGr31kFdY6+UjMoKKocwrdKXiJ7FRmU6AYMsP
	 0VrjGMcEno5/kR1CB5A15sESybIyPT+oEtS5gKJ5d1lZV3Suit22lNaDcDLarqkfNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fNqcm/M7qFVZMPLeV4OVJsoYafl2YqUFcSA+ZD4dt9o=;
	b=F9himLnlKKF0zkHFARfsvdGi+3ibK/jWZmZpB6naUKSQ7rq+Il3hkrxn4z46sUlDt/kF
	 +besF/8xrLx4jpCSr+B4/GoRRjZ1g21N0KryUoMrHMAczCcrCb7nI41YIP50mDF+hmj0E
	 ftg70YTMjcyMrJImSAMvMfm6RaHn80BLzhhb0TRYBWwQ0FZxqXzPizdUT0jIYDRwbh/vX
	 hSNbl4Uf7XfrHe0Es4Uuw5K4iYvWmDkOSKyrTRMwBct9Wv8GDNKutXrhdmsSh0kxet9J4
	 RH9yhvh5PG9aPrBYuH6i+bmAE1uZuOaLIMbh9iVAg2zJPGmpkkhbZb8JGaR/6KX/92Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JRhIB+r;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79ED7606A32D
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 07:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79ED7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JRhIB+r
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5198302d38so420197866b.0
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 23:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664087; x=1798268887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fNqcm/M7qFVZMPLeV4OVJsoYafl2YqUFcSA+ZD4dt9o=;
        b=0JRhIB+r7xh2kW50+NXY2wNp1ZjTtPZ3kJQQPbZDMJEU1zusVIMd4qAR/RiQUCbwwD
         Gbz4TbApbpHaQ8/I425sQbNVE4qbarERsxcTDThnwhA61K4YY/kXjodNyxBUc5dF08C0
         JOt9Q19X18z2W/Bkht4qozSTavZGTv1i+2nlJHmafgAmLJ7cxz7woEfGOr6B0BsywmaX
         Cm1vSe35RJn0WPs833g/0Rk4EaLb9DSeiWNCZG9DbYA34aJ1+G66hToBS1BXOqPD32GY
         ZZXDqaW8O5FwQlVhFSPQlBqibKBJQL+AzE7prBHJ4f4W7SHHsvTNHaUO/Gl/X3ce9KRZ
         NYjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664087; x=1798268887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNqcm/M7qFVZMPLeV4OVJsoYafl2YqUFcSA+ZD4dt9o=;
        b=Opqf+kj5izbKR1susS5IP9uXK+TY/DldV6UwOzpReag1O27QV5+mLmh7f8UrVbG59j
         sI4zoiOtW1wMfdNqjcw+eDHckWV8EdnKViPReosQDj30Wm1Jbrptht/vpH696EeBahXT
         c9N4vPGpLlbGGVLBHcYKRahME2tdwEzwOl0vr3vkSfVBzPE9Jk9ZVvBnQZhLw69sTeDb
         uBCMsXpPJNlAM1Gj+NawYQoPGC0sfb6kuuBzRs3A99JUKjLcj6VOXKlQRKfK9tCXcgQE
         GBYxT3wc520l1tXxsscoZ0tpNRGCyrZ+Les1k7SCgp7K9BRuFnaeN+EE4FAvHyrMsGBz
         9EiQ==
X-Gm-Message-State: AB4q+uFOvOZsq2reWH/C5F86YaRfFFrJ9uEhGsqw3/+VomSCT/HyHPmP
	BBUgL2EtUPVSn0RToIclhidqB5+Agnj0TAb2B0oK74/ZQdtcIuLDBES2vEjcUQ==
X-Gm-Gg: AZFdTZepm1QHKS16JnkT+k17RyF0P3EKNb2ZEzKorJ4OwWoLkKF88dybDWOF1aJAsTW
	41zcOQN1IGq+wJlwhlXJ+tJtbM/D2HYW3oAdjRR/ooDGPR6uKAv20gjYlFengPnWeiXOq4tdbaP
	qurraeK+nVEnMAsNELs14woeLMu+QradohmAmNvCko6xFUpQRpVKSpceu6MYc5oUVKsRYqRq8zS
	Dn5T7P7cQExcZBVNdLaC4HzVjzv4GKrwiZTvojiuFIzsjA77w/d8XdGhU1Y8T4yJduyjcrdCwPa
	korEGQT5DArWIqKWFIa1hOMwfqQPEg3r/HWhfO3TuAz3fFbLSVEeDYeSGo13djON1kmRK5kyhCp
	Gtu/bOEHBLQBgnlO2Veoug/Iq5UgEoGHICuzlvS4wBLU8ANzXA+exGLGu1lJuo7QQo3vK71F+HY
	FZbbH9xD9zSYsCzJyNjqvDGPd4//ft3PJ7vlhJGK+j+UkjQ+5D94wJm/seqDxH7n4ZpVFO1Kb4N
	55Ae/LEp1Dgc3zuAO68riJxlN15bXBGX1nPEgiuahWG2Ma5rBE1iGsdQlaz0skqa1PiuPe+pdgO
	Atggbhgx8C1+1lsT7CzmLqNSu0KVelfPVFkxzfgjrN++9Oxbq4+vdmy9VTUoBSUAr+znJZtXck6
	7c1FmwwQTNlFwdGD5l6T0nd2mLg==
X-Received: by 2002:a17:906:4789:b0:c51:de44:dcdf with SMTP id a640c23a62f3a-c599c6e172bmr37804266b.43.1797664086581;
        Fri, 18 Dec 2026 23:08:06 -0800 (PST)
Received: from localhost.localdomain (host-188-122-3-146.finemedia.com.pl. [188.122.3.146])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440391sm22514466b.3.2026.12.18.23.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:08:06 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH] btrfs: skip chunk allocation flush states when the space info is full
Date: Sat, 19 Dec 2026 08:08:02 +0100
Message-ID: <20261218210705.m1-5b70e4ff@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The chunk allocation flush states can start a transaction even when the
allocator will not allocate a chunk. In flush_space(), ALLOC_CHUNK and
ALLOC_CHUNK_FORCE join a transaction before calling
btrfs_chunk_alloc(), which returns 0 or -ENOSPC without allocating once
the space info is full, whatever the force mode. flush_space() ignores
both. The join starts a transaction when none is running, and a later
commit state can then commit that transaction.

Under sustained reservation failure on a zoned filesystem, old tree
blocks freed by these commits become unusable until zone reset,
reducing the writable metadata space left. generic/449 on a zoned
null_blk device (256 MiB, 16 MiB zones, -d single -m single) ends in an
aborted commit, here on v7.4-rc5:

  WARNING: extent-tree.c:3425 at __btrfs_free_extent+0x1fc/0x1030 [btrfs]
  Workqueue: events_unbound btrfs_async_reclaim_metadata_space
   __btrfs_run_delayed_refs
   btrfs_run_delayed_refs
   commit_cowonly_roots
   btrfs_commit_transaction
   flush_space
   do_async_reclaim_metadata_space
  BTRFS error (device s18s state A): Transaction 184 aborted (-ENOSPC)

In a trace of that test on v7.4-rc5, 38 failed tickets coincided with
110 commits, and zone-unusable space grew by 109 x 64 KiB. Each of these
commits but the last, which aborted, allocated four new 16 KiB tree
blocks, and the four blocks they replaced became zone-unusable at the
end of the commit. A second traced run shows that the metadata in use
stayed the same. The traces do not show which trees the blocks are in.

Skip the transaction join when the target space info is already full.
This applies to both allocation states and is not limited to zoned
filesystems. The check is a sample under space_info->lock: if the space
info stops being full right after it, this invocation skips one
allocation attempt, and a later pass sees the change.
btrfs_chunk_alloc() tests the same flag one call deeper with the same
race. This avoids these unnecessary joins; it does not correct global
reserve accounting or suppress commits of transactions that are already
running.

Tested on btrfs for-next (github.com/btrfs/linux 25ded2c60db9, 7.4-rc7)
with a debug kernel with lockdep and BTRFS_ASSERT, generic/449 on the
device above, 5 runs per kernel: without this patch 5 of 5 runs aborted
the transaction, with it 5 of 5 passed.

The join in the chunk allocation states is not specific to zoned
filesystems; what makes these commits costly is the zone_unusable
accounting of zoned filesystems (v5.12). Before v6.6 and
commit 2ee70ed19ccd ("btrfs: avoid starting and committing empty
transaction when flushing space"), the COMMIT_TRANS flush state started
a transaction by itself, so this patch alone would not stop the commits
there. Hence no Fixes: tag, and stable from 6.6 on.

The analysis, the patch and this message were drafted with LLM
assistants (Claude; reviews by Gemini, GPT and Codex). I reviewed the
change and checked the test results against the logs.

Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Kyrylo Biryuk <illofspeed@gmail.com>
---
Base: btrfs for-next of github.com/btrfs/linux, 25ded2c60db9
(2026-12-18, 7.4-rc7), debug kernel with lockdep and BTRFS_ASSERT,
generic/449 on zoned null_blk (256 MiB, 16 MiB zones, -d single -m
single) in a VM, not hardware. 5 runs per kernel, all in the same round:
  unpatched              5 of 5 abort with -ENOSPC
  this patch             5 of 5 pass (two-sided Fisher exact p = 0.0079)
The same result was seen on the for-next of 2026-12-08 (d175eb4783a2).

There is no Fixes: tag on purpose, the message says why.

 fs/btrfs/space-info.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
index 325908da0..4eb4dc185 100644
--- a/fs/btrfs/space-info.c
+++ b/fs/btrfs/space-info.c
@@ -897,6 +897,22 @@ static void flush_space(struct btrfs_space_info *space_info, u64 num_bytes,
 		break;
 	case ALLOC_CHUNK:
 	case ALLOC_CHUNK_FORCE:
+		/*
+		 * Once the space_info is full, btrfs_chunk_alloc() returns 0
+		 * or -ENOSPC without allocating, with or without force, and
+		 * both are ignored below. Joining here would start a new
+		 * transaction just for that, and the COMMIT_TRANS state then
+		 * commits it. On zoned filesystems every such commit turns the
+		 * tree blocks it COWs into zone_unusable space, so a failing
+		 * ticket would consume the metadata space that is left.
+		 */
+		spin_lock(&space_info->lock);
+		if (space_info->full) {
+			spin_unlock(&space_info->lock);
+			break;
+		}
+		spin_unlock(&space_info->lock);
+
 		trans = btrfs_join_transaction(root);
 		if (IS_ERR(trans)) {
 			ret = PTR_ERR(trans);

base-commit: 25ded2c60db9cd2ec50c505c0d6700b51deb2690
-- 
2.47.3

