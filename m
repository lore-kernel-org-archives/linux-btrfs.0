Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029878;
	b=WlC68LvWExm0MeNnxhvSvbjr1LBeJE1w10pZrEh8bWo3jcwFYxJxHpC9MTiBocuaQ/D1
	 6iOH18Y/wa+/VZpfAag7Y+dWBQmolTbtdJ+aaZp2kHZCf0G7iWTw9cu+EmSLuqqEV3Qme
	 5zWQqr7SnisdlJQjlK1sOjqHL2DdkPtfVDYzzrTz6TD2fuAPJ01KIy6/kZHEwvPzDkr+B
	 9MR5dlWpVFZ005OZ0OVaiVywFbU86Cxud0IYQXnHx0jGib8H+PudZzJ8FbnK87sXPsBAT
	 bP9k3Qi5ntISLCutPbwT+o6SGx5CdqTOO4HGbiQOkXmFxlqtA43i/6aDIevJWwseNYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=H2Tin/r126gYIfT5koh3ZCeJ/Cq/9zuplZZj9mB0w4Q=;
	b=drnWKAFaEjL0G9jJeX1cGTUxMWNTdRgMbGMOWIUg1CiPEpT/W3BockkOti2jirwTak2F
	 LdMIpII8/cNAa1S0EHZySgXf2+GkdaETLJ56SpVgcWhrjyJSemf4UI78xFvfXHMuv658i
	 gUruu0E0uOued0CMTDMjv4NfbQ2eyZu9gLZvtviBQvITIPu7nRluHt93e+iBsnplqZjQ/
	 lOEKSRuk+YacIdtn0Ah75ikGNmNo0AeeUyCAQ04R0pKSHz0+u9853GKwnic2fXvOHpENO
	 BhKwK5MTbbP8Go9ngNrVVbnPDSpX0cQVxEP3R81ZUy1V9FeFMAstuZKJRA0ByewB62g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8V0+eU2;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03590606A33B
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03590606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8V0+eU2
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so2344731a12.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 04:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029876; x=1798634676; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H2Tin/r126gYIfT5koh3ZCeJ/Cq/9zuplZZj9mB0w4Q=;
        b=O8V0+eU2z/RBtlbPX8sP1ZlqQQue/dmjZMlaLXzE2aH1ThLL53xa0Ah8xyS35jhWFN
         r6QT8ljHdxd9wK8cvVRYB+/hI0rnl/PScsEwSMV7FJp7cWvP0Xq7rVzgGM9BmUzgiQys
         /psmqOMdE0S87Y2vn/yuO96G59CBpAIvatOE7WTyTVaT0LXZ2+lc8ApXkdnSQcpqARt6
         lVqvy49eMNjutMKVUZwT9hLwuZDLGco1wyg6IovhrpweMYSZ/91+mvy1IgXE6Z3yGv7x
         NUBBKdb9kGWCPbq96YpZRUNluWRqOVcifsEfEZKQvfJtTZFhffmE0dBEkfhw5ArQXwzt
         Oa7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029876; x=1798634676;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2Tin/r126gYIfT5koh3ZCeJ/Cq/9zuplZZj9mB0w4Q=;
        b=w8NqpjaCkRyOlU6wlq7yNBMk06ksLkCJdI2rrd5XZxtfl59Mobi0NrEF1bX0pr2nxm
         nCh//8kN0VTFYhk+9WrogJlFFTelq4QiAaYQ6DiU8FnfdtdhgyNsC6Oznj9Ouhvw2TZR
         GissGrYMgip8ySPx00JYtnLuMqh4p+hedZYk2UEX1ez+4dnq+CI+tXa8s85Tqi74Lelh
         ziDJwcq7Oxp/KPe1HUdG1l0oL32N+2ovGNzHjR9veDBZ9iOd1KwYHF6/WHofPpd+goiW
         2gu9PQHrCP8Us0KlC+AAyoF5yhg+lo7geGnumnpUa+uboj82d+qhNnIc1GivQeJ7hIp0
         lgvw==
X-Forwarded-Encrypted: i=1; AL+hErGzbnqab1cIjyeHMsubdkPU2SdCb9rIILG9dn4W2tXzv7Ht8xRA7HsUu2tFk//gB5mkIO3N0aeiRz5BrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHStbIs6dlRlngRad8O+Ln+/R1U89jnVCZqJ5M63h2Prv5bnxcJ
	PsvAJGLuZ0h32gCZDm7/oiUKLxELJdTuk6MuMeD8FgBQILl3LqxrzO5SG/c21A5i
X-Gm-Gg: AZFdTZeigWZKbY8p2CnrW2j8kKZQ5qqItBkgh4G0k8NtYDzbjexMdvloC5SsR5XhMKz
	r1k4S8ADVuype2UFyhy39EfZSOVU8wFgm6PFntY4g5Zc8PFMOFU6neMChCMsVH3hNyL8yw19SXW
	Fwp93HxNtegAZYl7PmvtUR17qkxNCIDjIcdps54g8HhO6uL6o+8oo+6C5vCjbFpd93y/rPa5hXE
	smi5h/LUm64r9NH2tmQjIlPOnUmnD4iKpPHW6gATUvRQ7VmKhcMYPUSxB05tpuajGWWz0VDpL5X
	psNJxTZPgQ3c+kx5vWZF2myjBaLiSrSmidcvW1RJbqH5bz+tpuW5B/tJ4p/6BZWt3WI/Hv34LVu
	jYw4sPO1c6+XMk30kJh7MP9I+XIysvqjWwrbFMadsb8nElByIS9CrHmCf4j+6+cMeK35+58BjoX
	kGvKqXlJZ9OrMg+3BzIcVqSr9Vl4aHpJPIhnjkJkkfu0Eehxvj/TZRBavivRw+rHItppmQ5cdit
	TteBDVQiYq4AeQp7A944Ofq+XBF783w1sUornZxDAVepXvX7oeESB0Of8vUIxhukDtUwTXkXseN
	UAxWNopLspjOfIXQ3QH9B4u7hZx5Ag7k8cIpV1983rbSOxYGo1TVDBwqvg==
X-Received: by 2002:a05:6402:43cb:b0:6d4:f197:71ab with SMTP id 4fb4d7f45d1cf-6d4f1a6b713mr955038a12.23.1798029876377;
        Wed, 23 Dec 2026 04:44:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:808:8e5a:c793:918f])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44824a0csm3570750a12.20.2026.12.23.04.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:44:34 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Wed, 23 Dec 2026 13:44:22 +0100
Subject: [PATCH v2 3/4] btrfs: scrub: commit before dev-replace copies a
 raid56 block group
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
Message-Id: <20261223-btrfs-raid56-replace-parity-v2-3-d994f401eff9@gmail.com>
References: <20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com>
In-Reply-To: <20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798029868; l=2650;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=epHvcx1XMjrJQq/Qb7zvZD0lk48iYhBgjgrzPZdSFBQ=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QKByxdFmHSdfGHitAi1oucTrpnEM+8IQ74ij0zTWNIt5ir9CrerGF2cslRBcUKtDLsw6kp51aXk
 4aMer3lWdowc=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

From: Christoph Berliner <caberliner@gmail.com>

[PROBLEM]
The next patch copies the free sectors of RAID56 block groups. Without
this change, that copy could overwrite new data on the target.

This comes from reading the code. It was not seen in a test.

[CAUSE]
Dev-replace looks for extents in the commit root. A new extent of the
running transaction is not there, so its sectors look free:

  dev-replace                    transaction
                                 allocate a tree block
  set block group read-only
  read the old content
                                 write the tree block
  write the old content

[FIX]
Wait for the writes and commit after the block group became read-only, as
zoned filesystems already do. Also unfreeze the block group if this step
fails.

Signed-off-by: Christoph Berliner <caberliner@gmail.com>
[ Torstein: split from one patch, new commit message ]
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/scrub.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index a7aa41cc6fdb..daa4b3a6bf8e 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -2686,12 +2686,23 @@ static noinline_for_stack int scrub_chunk(struct scrub_ctx *sctx,
 	return ret;
 }
 
-static int finish_extent_writes_for_zoned(struct btrfs_root *root,
-					  struct btrfs_block_group *cache)
+/*
+ * Make sure everything allocated from the read-only block group is written and
+ * committed before dev-replace copies it.
+ *
+ * For zoned the target has to be written sequentially.
+ *
+ * For RAID56 we also copy sectors which have no extent in the commit root.  They
+ * must not be allocated by the running transaction, or we would overwrite the
+ * new content on the target device with the old one.
+ */
+static int finish_extent_writes(struct btrfs_root *root,
+				struct btrfs_block_group *cache)
 {
 	struct btrfs_fs_info *fs_info = cache->fs_info;
 
-	if (!btrfs_is_zoned(fs_info))
+	if (!btrfs_is_zoned(fs_info) &&
+	    !(cache->flags & BTRFS_BLOCK_GROUP_RAID56_MASK))
 		return 0;
 
 	btrfs_wait_block_group_reservations(cache);
@@ -2879,9 +2890,10 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
 		 */
 		ret = btrfs_inc_block_group_ro(cache, sctx->is_dev_replace);
 		if (!ret && sctx->is_dev_replace) {
-			ret = finish_extent_writes_for_zoned(root, cache);
+			ret = finish_extent_writes(root, cache);
 			if (ret) {
 				btrfs_dec_block_group_ro(cache);
+				btrfs_unfreeze_block_group(cache);
 				scrub_pause_off(fs_info);
 				btrfs_put_block_group(cache);
 				break;

-- 
2.53.0

