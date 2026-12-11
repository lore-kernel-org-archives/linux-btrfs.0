Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969698;
	b=BPQLt9RWvQGAOlIo56R5p7rUU+g0fTAz3wcL9TpySNXzwo8XQEm4OcMNJ2w9UewLh/Mi
	 d/OpsVzRQjOpnUS74M0OnV47+E6pWkM+rC1MA97u8H3ZyfqmAC4ZSDSXVqbyCYNyS+hNv
	 z0coSeZIbKiNs3nDMXL++xXDw8LvOEMlpGX00yvSibWzGz6tqUfG4rgkia3ERaLKj6FFk
	 LtekXNbWHLWQQ2ecQPdRizcbYdK4aK5kJJwVAm7pTrIEzNXcaTOVlwWq40jkItv2DYI4b
	 ONaJ8KAvjRNxGQFcELosmar1asEJDiLClbBsExvNL64ZHXC98XU8N6f9f+hx9Tngn5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969698;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=yas6gITeIwr8dmiH9QwKeWGgP8hCsLV8ENJZJxOLEnw=;
	b=De7GgLQo19SfME8uxDDc3wR4lULwfph8mfmPMLJdqc1uIfDmM29OYeQ1sG67OyxbgQ2/
	 r5FyGgsVdt6TO9dTsmwICxq33EQfaj7r79FGFMWelrsmSzHJTTZpaWTBhQW5EKqDac8mQ
	 XdSwWJO63KijLqozignaVFnzwjs9ayzEscY+7MbQSKQpIvYlaW7pn9KydRUPeMLxNXNXI
	 gxvSPmQRdQ3hyQPFXmG9CVE3CP/97clfa0p12tByElIg90qjQWxm1W1k84qmdZB4Kt5KW
	 Jh3F0b7fyP+5KOxgnkVC1M8XQc1Cqxf4m15G+jum3ehGYcvOUCjbNFv0phKxCZS/yhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rp6aqflN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2284606A6B0;
	Fri, 11 Dec 2026 06:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rp6aqflN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796969697;
	b=joFjNudq2P3NBGePGQIO2V5yfYIRdyW+jYiJ9T7G2dTv7inR8rMyrs2mNkYUC5PyD8/c
	 dzCeOd/d1a66TmXYR/Cbj5gSXeO1+rdai3M/qcVXatJDJGthpjfS/Gm1Go2TTxknPddM2
	 RkxBF7sXvQQHR1flYTJKGjOs/oSf0+CcSaJ7vG8f9/Ns3lJhYty6FrMm/GIZbK/H5iS/+
	 +EejGN6VCJMcAMfzw5vO9n8QCQI0sXELhABjsHuqK7S7klVBvmZuYFtDIrpUC+Wthb22l
	 n3TRU/xlJ7q0CcUAxmI0kazadNWfVGFJc0mboEhVmPM9EiWHGBpveELP/18Poh9kGrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969697;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=yas6gITeIwr8dmiH9QwKeWGgP8hCsLV8ENJZJxOLEnw=;
	b=C4FkQgFxKKr9vO4zTQECk8wyZFf1eOe0EE0KmO5yvf/K9tbNyDTSGwDaCC2oZNqzswSJ
	 fH4x391Kc0XDQd7kRPYhW/4pb23UCoZMEicMyFtQWVuWyVMQKdZxGh+5/kT0/gj+geJzp
	 9qpKPpht1vxxJoeJmPrsdMJN0FnLxReG3qkkebOrHMC6ccS0FQTemn0z1jLxUa72cDo50
	 JQP4VL7njpDqPLaREaLgciQ7C7fxMsMmCoKkjVRJkss/19fimBngwe11Uj5RiAzkQdT91
	 YD0hpy57upSNmiKpWMsAUxJ4xc1+fqQDMugGDS4r+FggW/4xSzdsuazSfE8CzYFP+Hw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E5E11F00A07;
	Fri, 11 Dec 2026 06:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969697;
	bh=yas6gITeIwr8dmiH9QwKeWGgP8hCsLV8ENJZJxOLEnw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Rp6aqflNmFI7YNv3LJKO2fdVsdfEuliG4dvp92ZU9qXKGTcfNXu9PWXt/MwJadLG7
	 0Xn7nYKXaz2+3C+548qlUwgClDYNiVvoFnRS3Qk4QFTwt1WSPgaBwPMH97sSAR7GYu
	 bPUlCXizneYIq3qj2gO5iRczY+xWOwiPckR2N7Abqmn4JtFulqNe4xB8mt420WklQx
	 /ZlPm0f99qun7uCy0AEf1t+3sPIjVu3TGSksRBQXUI6dLHLYtGUcG/hWd9RFbQ3q0D
	 6H4ZLKmu8wqUKrn+W/mV/OK25SSI7fU1JTjsvJylPQp+zKDvS3BGU7NgdrJFiHED90
	 I8XOrHSZhpgKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF6E752551;
	Fri, 11 Dec 2026 06:14:56 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 06:07:30 +0000
Subject: [PATCH 6.1.y 1/2] btrfs: zstd: fix lost wakeup when waiting for a
 workspace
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
Message-Id: <20261211-btrfs-tipc-61b-v1-1-e04d65f24c25@certik.com>
References: <20261211-btrfs-tipc-61b-v1-0-e04d65f24c25@certik.com>
In-Reply-To: <20261211-btrfs-tipc-61b-v1-0-e04d65f24c25@certik.com>
To: stable@vger.kernel.org
Cc: FAN YE <fy15309206903@gmail.com>, David Sterba <dsterba@suse.com>, 
 Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 Jakub Kicinski <kuba@kernel.org>, Jon Maloy <jmaloy@redhat.com>, 
 netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796969249; l=2745;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=Z0hLzoa3TMCG5Bzuc3K7ii7JYYKmm6t9cBQwI08g9Aw=;
 b=Px3hjxXqYaX9qV3twqgEiIORka9lpb1Lzh7Cpcbp15FJq4AdavVezJNvyLwXTGuccIfgzjzwA
 QEnClFNgqU5AorG+DS3IOxjV275XLU7g3U5mFzPuB+dAQoY0blpon5Q
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: FAN YE <fy15309206903@gmail.com>

commit 2acb9f3d1cc8f65dc81ed55e238cbf8e5b60bff7 upstream.

A writer can sleep forever in zstd_get_workspace() even though a workspace
is free.  When zstd_alloc_workspace() fails, the task is queued on
zwsm->wait and schedules unconditionally, never re-testing the pool.
zstd_put_workspace() publishes the workspace and then calls cond_wake_up(),
which only wakes when a sleeper is already visible, so a workspace returned
between the failed allocation and prepare_to_wait() wakes nobody.  The
window is wide: zstd_alloc_workspace() goes through kvmalloc() and may
enter reclaim.

Only a max level workspace triggers the wakeup and one is deliberately kept
allocated as the fallback every waiter waits for, so once its wakeup is
lost the writer stays in TASK_UNINTERRUPTIBLE until some other task happens
to return one.  Re-check the pool after prepare_to_wait() has published the
waiter, and use the workspace if one turned up.

Fixes: 3f93aef535c8 ("btrfs: add zstd compression level support")
Assisted-by: Claude:claude-opus-5
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: FAN YE <fy15309206903@gmail.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ adapted to 6.1.y: use the global zstd workspace manager API ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1.y has a single global zstd workspace manager (wsm) and
zstd_find_workspace() takes only the level, so the re-check uses those.
The logic is the upstream one.

Tested on v6.1.194:
- x86_64 allmodconfig W=1 build of fs/btrfs/zstd.o, base vs patched,
  no new warnings
- base and patched kernels under QEMU/KVM: btrfs sanity tests, then a
  loop-mounted btrfs image with forced zstd level 3, four concurrent
  writers, contents verified after remount. The lost-wakeup race was
  not reproduced.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 fs/btrfs/zstd.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zstd.c b/fs/btrfs/zstd.c
index 35a0224d4eb7..9dde3ed74d9c 100644
--- a/fs/btrfs/zstd.c
+++ b/fs/btrfs/zstd.c
@@ -286,8 +286,17 @@ struct list_head *zstd_get_workspace(unsigned int level)
 		DEFINE_WAIT(wait);
 
 		prepare_to_wait(&wsm.wait, &wait, TASK_UNINTERRUPTIBLE);
-		schedule();
+		/*
+		 * Re-check after being queued: zstd_put_workspace() only wakes
+		 * a queue that already has a sleeper, so a workspace returned
+		 * since the failed allocation woke nobody.
+		 */
+		ws = zstd_find_workspace(level);
+		if (!ws)
+			schedule();
 		finish_wait(&wsm.wait, &wait);
+		if (ws)
+			return ws;
 
 		goto again;
 	}

-- 
2.43.0


