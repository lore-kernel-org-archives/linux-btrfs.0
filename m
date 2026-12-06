Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796580849;
	b=jSb0YdmxLmPhichyOxvZSBUiVeOIg3Mao/7UZhXrEi7acZ5B2jzFSXmdsGWzJHcPd+4Y
	 vBcXRZK1h7bbz6poLgf62m84NzWpqpwJa+Ezl7O6SF3n0Dz+HVqCuSsOIFvwdeVU/dP1+
	 44HC0YHHs00UPhKX7Y5wESXtIZo3XQOoDzkwj+QB5lc1ZJ4Ly9pLCR7sFAGdSNo3k8aD1
	 Arsb/sFLkfrmfSpbFvHD+dhB2kdjGR/DiydSXSsEZGW0coV0+UW+DDozxdE2ZWXe9IHtS
	 ok3uFD4/Vt/x/uFpDVwPTudbAI5xgqHwOXdhAzGwrwgnZfpgju/IIyUUxMwG04SWyYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580849;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=UK+eZNZbWSpTLaHqC5vOgU04bT3ASJjtYstW5qr9K8Y=;
	b=edHJZeDwD+DJHqJ28G26QNcl1Xhjt2kT44M3bR+4mcIOiL1az1h7luY6ri5jpo0C+s2o
	 EBWuHQu5Rgs9r+1yL/3w4vKFueldoKWijsSUygGMhYW+QQTpX2fd0fU8yhQyVlz6k1Gpr
	 wCO0hobcaY+bA6mdDqs+kirtzh76ZAA9VnnO0450X35q8g5v82SoR8xxeqOfx6SuxWePz
	 E2oUCGJ+QMiGjn/nUzKVfBQFVKkYTVJ+CMgSl//OHUMp/AhU/kSE2CiDaqbN0Q4BiWgfI
	 LDEJTtZCyrInt7ckMPH8QDYg3zDTqN2kHgGD4CYd2foTLfWZam83yRtO/Nw+Xehmw0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/wXNLdH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F64A606A31F;
	Sun,  6 Dec 2026 18:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/wXNLdH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796580849;
	b=GjCN5hWLv3yll4ElHlbsX9+5SgoEVMNWlVOGqIZFfP/V1Yf7vTp9AepJlklFwKm41g+W
	 bZVh601YBOlPqvyu9ClRGdnP8PDN8t7C6mq0iv5IXHqFOtdsitV+IziI9WoXe34b2AhRx
	 KA7Su34LOu0r3eotbAaWIR2LP52dOVVSlOn6fOKS+VDpzsrw6IqXnE/7PG0NIeSQfUx1C
	 VwCr+8RnuusNtE/7JEO9OCe2WrN44tJEr/nqroEAXFJ/Ihs3Pag2+KaR+BznwCY8evuom
	 yNLXXBUlEz49ruOanS3F/Vu+lo9a5Wg70jkehlooqoXATj7fiGZup6S9JGg9bDSA5XQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796580849;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=UK+eZNZbWSpTLaHqC5vOgU04bT3ASJjtYstW5qr9K8Y=;
	b=ni+tDmdBEr2y1sgVMs0sFJpmXZz/lXZRTiASTIQUI/jJWfH2WR4ck5vqj3Nb+lZiGX2X
	 7Nzgj9rb/OOFGJ3lkLDTJa89ikPaL6id6fYK4r1ydnQhb0ByLRUCsqnZlI0PnZbMjmEL2
	 fyg6WRK8D3lfFspvVzYQJyKbjIe2zq/js/Sgmhqd/OzVk+0l2cUAxxOvqxyrQLvP61gPx
	 aOAWuB1Aax4jyI+q/EtruYyyxqseCi5qsdxQ7I9MQrWouxdh07DRvDC6/6FgT3WE/0YZo
	 vXMYql5M1jb4vMd6ph00pT+ABJncPmfoj1tJ8cCNPwsMTt82HSyfy5QnYyrZ0zMp9xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B706F1F0092B;
	Sun,  6 Dec 2026 18:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580849;
	bh=UK+eZNZbWSpTLaHqC5vOgU04bT3ASJjtYstW5qr9K8Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=K/wXNLdHrsqWiI5jcVwkySbXXRw8nciAzHicHORMbXsLfBWfJpaGMMjnWXqI0ekHV
	 QpqvNgJnUGEDYOTHbnnwkgtktkQlg/41+zqpDUZH6qiOKENRytrwhzVYSPIXJ3qG83
	 Mu8I6o6iEgiH3tAiv/QLCiq9/W/9QNuj25TUONaF1N3OmJHkc4+OVaTe0dAsDFl0tD
	 c2quGEF9wNEnmEm4tdO74erAky7wZPlc75hN0ZoIOfaSIAKOcV812aO+Ph/p5IieKz
	 IFaAaFvh6pBkr8UDye7vk6JjH2a+wEn0gLVtJrgUNztIznwsIcq105bc2v615cmx0n
	 A+NUNZ4Reo+oQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 46DA050841;
	Sun,  6 Dec 2026 18:14:08 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v3 0/3] btrfs: fix two nbytes over-counts, do not split COW
 direct writes
Date: Sun, 06 Dec 2026 19:14:06 +0100
Message-Id: <20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OQQ7CIBQE0KsY1n4FqjW68h7GBR8+FqPQANYa0
 7sLunFlXM5k8jJPlig6Smw3e7JIg0su+BKa+YzpTvkTgTMlM8llKyRfAeZoE+hwB+MC0JjJZ0j
 9xWVQreVGoeBoDCtAH8m68Y0fjp+cbngmnatYF6gSAUbldVerj33qljZE8MWum86lHOLj/XAQ1
 frrzCBAwMZw3JBEibrd9zHk4BdXYvXMIL+p9U9KFoo3eiWw2Sq7xm9qmqYXLh0oi0UBAAA=
X-Change-ID: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3014;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=0Z0vPzDnVwW8GyyOs6GHMHAb/mVv2sCUUoGtgEXQTGA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzRpe8/BvLly3w77eU13fvOjoKO49vXJ3YseWbU+KH5+
 sYJpw91d5SyMIhxMciKKbJ0/L8R4hPy7dOyOK0+mDmsTCBDGLg4BWAiLeqMDL3+195/sMqdn3FT
 dEcZ2z1DLg9G9VdNFdy9TJWLC/LO3mb4n7Tjvm3272odmTcpgey3VuUJsRUn2v1Qrnv2u9S9KuI
 3NwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

v3 adds two nbytes over-count fixes before the direct IO patch of v1
and v2. Both make "btrfs check" report "nbytes wrong" and date back to
commit 2766ff61762c ("btrfs: update the number of bytes used by an
inode atomically").

Patch 1: a reflink whose source starts with a hole drops destination
extents across several transactions; the bytes dropped in a
transaction that inserts no extent were never subtracted.

Patch 2: a shrinking truncate failing with -EDQUOT can leave extent
items past EOF, and a later write past EOF then over-counts nbytes.
btrfs/232 failed 11 of 360 runs without it and 0 of 384 with the
series.

Patch 3: the direct IO change from v2, updated as listed below.

Tests on fstests@: btrfs/366 (patch 3), btrfs/367 (patch 1) and
btrfs/368 (patch 2). Each fails without its patch and passes with it.

Tested on btrfs for-next 14c2fa7e3d in QEMU with KASAN, lockdep and
CONFIG_BTRFS_ASSERT: 953 tests (the quick group without btrfs/142 and
143, which hang here, plus btrfs/366 to 368) across 16 VMs. Only
btrfs/366 to 368 differed between the kernels; no KASAN, lockdep or
assertion reports.

A COW write still stops at a compressed extent and falls back to
buffered IO. A full-block write does not read the old data, so it
could extend past compressed extents. Is that worth a follow-up?

---
Changes in v3:
- New patch 1: update nbytes in every round of
  btrfs_replace_file_extents().
- New patch 2: do not enforce qgroup limits on truncate transactions.
- Patch 3: cap a COW mapping at fs_info->max_extent_size.
- Patch 3: after a short allocation, cap the later mappings of the same
  write at that length (a 128 MiB rewrite into 4 KiB free space holes:
  35318 extent map lookups, against 294169 in v2 and 32768 unpatched).
- Patch 3: cond_resched() in the extent map walk.
- Patch 3: extent counts instead of throughput in the commit message.
- Link to v2: https://patch.msgid.link/20261205-btrfs-cow-dio-extent-split-v2-1-03c41b39af5b@proton.me

Changes in v2:
- Fixes: points to f85781fb505e instead of e9b7b9d9e78e (Qu).
- Shorter commit message; no code change.
- Cc: stable stays at 7.3+ (the patch uses extent map helpers renamed
  in 6.16).
- Rebased onto for-next 14c2fa7e3d.
- Link to v1: https://patch.msgid.link/20261204-btrfs-cow-dio-extent-split-v1-1-7d0b7e2b2bc6@proton.me

---
Ernest Borowski (3):
      btrfs: update nbytes for every round of btrfs_replace_file_extents()
      btrfs: do not enforce qgroup limits on truncate transactions
      btrfs: do not split COW direct writes at old extent boundaries

 fs/btrfs/direct-io.c | 83 ++++++++++++++++++++++++++++++++++++++++++++++++++--
 fs/btrfs/file.c      | 14 +++++++++
 fs/btrfs/inode.c     | 12 ++++++--
 3 files changed, 104 insertions(+), 5 deletions(-)
---
base-commit: 14c2fa7e3ddfa035a7c1521050bd8d94c3d37f05
change-id: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


