Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843352;
	b=l3XiF1CrZhQgfx5jEuoMDTkFoazGJEK91YpGoXQ374GhzYbzCz5ohQbMuuYaaKe5Mluu
	 +LiwVJot/M9+fYcx3xhgb8Ek2gZDN7xBj+WfKZgasBlXYU4bVQgpMud1EDaZkn1JXvmMp
	 P3qa0I2aJNf6tIGMpt5kgpaBI8FxFC88RHWu3M+S7bY5Ri/xArWOO2QUeSzdEqE+Mbb1H
	 SOrxshGxtwOuGJhND6P/T8eW1e+qlkIEvfkYAlvVjQkeVaBwF+EC0dHNhbPXiaeJD3R8K
	 yYKkOMj2gkk6246Yd/bXcLIP8NioAjrWFqacUKDuqjkO/5z7wg9LD2ivk8UJhkDUT6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/122NmUpO0BTrBIygbbBOX3JfnZMlaup94EI+mJ6y30=;
	b=aO7Wb9VstnZmjr8mXdBktuP7RGqNIzX0PW6plQEwfSxkKcFdoXjXwmC8zZ9xeZ2UHfjL
	 MnTJh7M7Bwfyhg00UpS4nxvN7oc6rYEZPI90VIvAV2qqelNw/kMKG1N4YUmVfKAAFjaxr
	 oV01enEePaapQUR3FHRIxHW4N0bcfmrxVcvZ9AFR2IRifx+eTM6w+ynvwvZod5dKDWgh4
	 y/59Emcc46a9ipIMWjubkeDkAphb+jgGAZlkQmhr0f1rBsAYTQxTCR+EXsLjmhGaVRt8G
	 1bUPd66IlNLT8oPkM45Mjp4q/VCXshIbqORxWrgz9emxjE/fYw83E5W9uWLLCHlMW/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfRuz9pk;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9631E606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 08:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9631E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfRuz9pk
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so5266556a12.2
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 00:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843350; x=1798448150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/122NmUpO0BTrBIygbbBOX3JfnZMlaup94EI+mJ6y30=;
        b=dfRuz9pkxF4MxsGfwjeVQze2gnSaEzXA6O30YameuLJJLUJT0CuZUa6gi8lj9ss0kA
         ur5sTg3yCBNXefQPgAIjUAqBRtRevASpth7zb+VGDNSwSCSi4D7Ln1bQyJqitE1k86bj
         7vIAXbHlSRZ2h3H4mJ/+yuoTGd4TKdl01ZuO0i7XmVBfnLzd1GPWm7k7SFhZ7LELpiMs
         bLbikKL6Kuc2bheujh9a1SL8kikaCZiHsayXXZ1kHzmk8gSykVR3dsXwedsqXzGDJZ6H
         oB07h3P3YkN2dOGmN4JuMQYU8hhbidTR4sksA93q2nAjAKP6VzrFXTqhXQjcA191s3VL
         vR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843350; x=1798448150;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/122NmUpO0BTrBIygbbBOX3JfnZMlaup94EI+mJ6y30=;
        b=UOZP9/AhtZ352G7meOQhcwq8UJaZDCDYoE814isqa6JvGuyMse8pTjdwLSjLBdxF1w
         F170rH41i2CFgzkNkB5lpJvObVfbcd8YpQdK1VNZx+zOTIjd5n5sDlgU/Jidwj11yc3F
         40oLOzBsx/jSpaF09uYqV7y9diUP73YDP8F+WoF1EeweX+fFJKfPjiJkGQgwOwaXbfg2
         ZU78KVQkRhpH4wSvLnM5AsixNim02TEw3VvCaLtPf/sWh+Ts8FgUjKri5hM0a3VPlIz3
         z87sflQNX0QFQxAwCdpSuJLJCtqUHhebAHv3v3HEaTZB+fSE8QenSKqcbgN/25Q5aHzr
         /Rrg==
X-Gm-Message-State: AB4q+uFoVOhKqXBIKZX5kWYP+nozId8JEb/Xf28uoOxayJJfwmwhvIko
	QOMMUZhkERityar+tkwqZaVrG2ZJRWTMHcTD2f2Rj7FwDijLvR1z2OMMdBxAeA==
X-Gm-Gg: AZFdTZeCdDjiLLXnYPgv4g9ZXJsw24P5My5zifZJxAlb2CJ4hLx4AU+YF3JfliDMyj8
	0XYe+sNOY2pZ9YN16WOZhLgoHKfPyHwa0p/W60RsGiHE4MjkSjJq0CYQod63guiJldt0rpg3LzX
	J/EvE+W5F99hTi/3sj15WViMC6JagJi0Uhilp1lWqMBjToIcZFnmoSgCqN8FtbQ49rs9l/l3l0N
	1UnaZZpwmgIqSxoeKvHbk7tcIj/pHSiwM93QWavv03VqU07dJivMg9F45zzdY1C9abQErTZJ087
	rRefT1B/qnFFFyjPzU6mFq5c84a6k02UoEYeSi3oXl/eHaX3cxixbdSggwtGvR/2K2yZOEokELt
	Bxn7IYs6zvcMdh0EjjgzZ7h7fZOUEEvsAhEfK0E2laV5VPr3Hmo3v4SUWP3bUB7CHnVigPaWQAz
	rJQgqTZ3SQhQ2mZQ66CzemkiGZ9QwgbHmTqOJtzMVUKhZP9NKYe5T4SQtrU+c5LRC7hpFh0ndYs
	9V1eqcDKeRSrN/LSUuIw5+03ZW2PT41ioOE/JisVHqR7AX1PVoP45DNJU/uJPyGZBgYrYUZKClU
	JJ9dy6/omEOt53omGrKlZvLlywWkizldb3FN9y9ZMl+LiDeRxY7G8TOAoJJoRHFZK+xs4s0TCv7
	yNq6+4WXvQ0dNuBhQWfPOnuSPPFJiN5xtdubXUyWJF0CuBM8=
X-Received: by 2002:a05:6402:c50a:20b0:6bc:974d:37d7 with SMTP id 4fb4d7f45d1cf-6ce613e3c9amr2165382a12.4.1797843349805;
        Mon, 21 Dec 2026 00:55:49 -0800 (PST)
Received: from localhost.localdomain (host-188-122-3-146.finemedia.com.pl. [188.122.3.146])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm323282a12.32.2026.12.21.00.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:55:49 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH] btrfs: zoned: reserve the data relocation block group after log replay
Date: Mon, 21 Dec 2026 09:55:46 +0100
Message-ID: <20261221085439.m4-3f2c94e4@gmail.com>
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

On a zoned filesystem, open_ctree() calls
btrfs_zoned_reserve_data_reloc_bg() before it replays the log tree. If
no data block group has a write pointer of 0, that function joins a
transaction and force-allocates a chunk for data relocation. Creating
the transaction increments fs_info->generation. btrfs_replay_log() then
reads the log root with an expected generation of fs_info->generation +
1, one more than the generation the log was written in, and the mount
fails although the filesystem is consistent:

  BTRFS info (device frz): start tree-log replay
  BTRFS error (device frz): parent transid verify failed on logical 1006665728 mirror 1 wanted 81 found 80
  BTRFS error (device frz): parent transid verify failed on logical 1006665728 mirror 2 wanted 81 found 80
  BTRFS error (device frz): failed to read log tree with error: -EIO
  BTRFS error (device frz): open_ctree failed: -EIO

The joined transaction is never committed when the mount fails, so every
further mount fails the same way. btrfs check finds no error, log tree
included. Any zoned filesystem gets there that crashes or loses power
after an fsync while it has no empty data block group, typically
because relocation (balance or automatic reclaim) has written into the
data relocation block group that the previous mount reserved.

The log belongs to the transaction after the last committed one, so log
replay has to run before any other transaction of the mount. Nothing
between the old and the new place of the call needs the data relocation
block group: btrfs_read_qgroup_config() and btrfs_build_ref_tree() only
read trees, log replay only records extents that the logged transaction
already wrote, and relocation does not run before
btrfs_start_pre_rw_mount(). If one of them fails, the mount now fails
before the reservation and the transaction it may start. Reserve the
block group after the log replay instead. The call stays after the start
of the transaction kthread, which commit 17da926ca875 ("btrfs: zoned:
move btrfs_zoned_reserve_data_reloc_bg() after kthread start") requires,
and before btrfs_start_pre_rw_mount(), which may resume relocation
through btrfs_recover_relocation(). The choice of block group does not
change: the write pointers it is based on are loaded with the block
groups, and replay allocates no data. Read-only mounts are unaffected,
the function returns early for them.

Reproducer on a zoned null_blk device (4 GiB, 64 MiB zones), mkfs -d
single -m dup: mount, write 240 MiB, sync, balance -d, write and fsync a
file and sync (so that a data block group and the tree-log block group
exist), write and fsync a second file, shut down with BTRFS_IOC_SHUTDOWN
(NOLOGFLUSH), unmount, mount. On btrfs for-next (github.com/btrfs/linux
25ded2c60db9, 7.4-rc7), without this patch the mount fails as above in
10 of 10 runs; with it the log is replayed and the second file has its
data in 10 of 10 runs.

The analysis, the patch and this message were drafted with LLM
assistants (Claude; reviews by Gemini and Codex). I reviewed the change
and checked the test results against the logs.

Fixes: 694ce5e143d6 ("btrfs: zoned: reserve data_reloc block group on mount")
Cc: stable@vger.kernel.org # 6.18.x: 17da926ca875: btrfs: zoned: move btrfs_zoned_reserve_data_reloc_bg() after kthread start
Cc: stable@vger.kernel.org # 6.17+
Signed-off-by: Kyrylo Biryuk <illofspeed@gmail.com>
---
Base: btrfs for-next of github.com/btrfs/linux, 25ded2c60db9
(2026-12-18, 7.4-rc7), debug kernel with lockdep and BTRFS_ASSERT, zoned
null_blk in a VM, not hardware. Reproducer as in the message, one kernel
build, btrfs.ko swapped per arm, all runs in the same round:
  unpatched                   10 of 10 mounts fail
  this patch                  10 of 10 replay, content right, btrfs
                              check clean
  this patch with "btrfs: skip chunk allocation flush states when the
  space info is full" and "btrfs: zoned: fix race when pivoting the
  active metadata block group"
                              10 of 10 replay, content right, btrfs
                              check clean
  non-zoned null_blk          3 of 3 replay, content right, btrfs
                              check clean
All 33 runs had a log root in the super block after the shutdown; none
is excluded. In all 10 failing mounts the 5 data block groups had
nonzero write pointers before the mount, kprobes saw
btrfs_zoned_reserve_data_reloc_bg() and btrfs_chunk_alloc() but not
btrfs_recover_log_trees(), btrfs check --readonly of the image right
after the failure checked the log tree and found no error, and a
read-only mount of the same image replayed the log and returned the
fsynced data. With the patch the order is btrfs_recover_log_trees(),
the commit, then the reservation.
fstests -g log on zoned null_blk (8 GiB, 64 MiB zones, -d single -m
dup), one run each: without this patch generic/388, generic/475 and
generic/648 fail (3 of 98, 25 not run), with it generic/388 and
generic/648 (2 of 98, the same 25 not run). generic/648 fails in both
because mkfs.btrfs rejects its loop image as too small. generic/388
fails in both on kernel WARNINGs after its shutdowns (transaction.c:2092
without the patch; transaction.c:2610 and disk-io.c:3404 with it).
generic/475 (dm-error) fails only without the patch: its last mount
fails with the same five lines as in the message ("wanted 1494 found
1493"). One run each, so that is an observation, not a rate. In a later
round of 10 runs per test and kernel, generic/388 failed 8 times unpatched
and 6 times patched, generic/475 9 and 8 times. Its failed mounts (7
unpatched, 4 patched) end in "failed to read block groups: -EIO" or in
-ENOSPC, none in "failed to read log tree"; its other failures are kernel
WARNINGs. In both tests, every WARNING site seen with the patch also
occurred without it.
The same failure and fix were seen on the for-next of 2026-12-08
(d175eb4783a2): 9 of 9 mounts failed without this patch, 10 of 10
replayed with it.

 fs/btrfs/disk-io.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 20302219f..ae945232d 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -3779,12 +3779,6 @@ int __cold open_ctree(struct super_block *sb, struct btrfs_fs_devices *fs_device
 		goto fail_cleaner;
 	}
 
-	/*
-	 * Starts a transaction, must be called after the transaction kthread
-	 * is initialized.
-	 */
-	btrfs_zoned_reserve_data_reloc_bg(fs_info);
-
 	ret = btrfs_read_qgroup_config(fs_info);
 	if (ret)
 		goto fail_trans_kthread;
@@ -3801,6 +3795,14 @@ int __cold open_ctree(struct super_block *sb, struct btrfs_fs_devices *fs_device
 			goto fail_qgroup;
 	}
 
+	/*
+	 * Starts a transaction, must be called after the transaction kthread
+	 * is initialized and after log replay: btrfs_replay_log() expects the
+	 * log root to belong to the transaction after the last committed one,
+	 * so no transaction may be started before it.
+	 */
+	btrfs_zoned_reserve_data_reloc_bg(fs_info);
+
 	fs_info->fs_root = btrfs_get_fs_root(fs_info, BTRFS_FS_TREE_OBJECTID, true);
 	if (IS_ERR(fs_info->fs_root)) {
 		ret = PTR_ERR(fs_info->fs_root);

base-commit: 25ded2c60db9cd2ec50c505c0d6700b51deb2690
-- 
2.47.3

