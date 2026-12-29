Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548936;
	b=pOcRemastr34cNCsCERtdj94kLeO2uN2mzKrVzPoPb4QZ6LCmd0hpanBBXQm+nDBQfD9
	 OxzbDUbrjZaAQY8FlgLm9EYahA3XQMn+Gn02yL1anjsPtI8t+Gm21KCMKlGNqBCIUMpg3
	 Mu91N2greody07/ZNBKFHx2XuOKHKpcrI+NEi905kem5w2btKG13d1TP3msdRcBk1fYZH
	 Jcb13cDdMUPK/NhK//kI3ZX8Dz/42o/EIrBN+lJg+XOj2qQIiuztODFTxWfkqSGj9T05D
	 CF9wkueBvmP8Xj3SHTigTtU8EaOufHXZa5+P5MIVv5/9l+P/4IFloJKEV5CAeP47rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548936;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=saAHJ3CvdAvE4lm4UUu78zgOVUvdGyNtdCuTKMwYM34=;
	b=itz9UitWLPEE6zahGr2Gff2+Lzsvwszc0GhT7NRhhiOMtUIBiu1v79eYlz49EHUWyHj6
	 ivNnt1OljGc1rVCBV56Ed9LrWwtZ57NPpXvzrNU2tLHOL3PiFNxKtKrIhyk3pIGzmGpLF
	 vzDxw4sOam5IF7ev3fvorymUL+qtueqGkGmkaRn/srWmiqG+i5xs0p+F0pSVpoDVMmxwi
	 C+uXVBBHLJQH4o7ZjefkNk+/SEvGp+ITuksOJoviug9M70zMbRX4FW/KD5A8fIMU3LuKC
	 nBioRTUoKsILEu1nP5tdW1TFyUY+dAkSWoTTQj1dLj0Fxt2dWXwAzHv1KPXLKGgIdIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=VALz495b;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC8E606A330
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 12:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC8E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=VALz495b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798548933; x=1798808133;
	bh=saAHJ3CvdAvE4lm4UUu78zgOVUvdGyNtdCuTKMwYM34=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=VALz495b8WOXpb6W/X4a3ezA8mgF5u+gO0sS4FyPdmAACmeOfZdE1tgQIYlsjIdbK
	 9F7BCJIDHZ7iWjw3lKHQb8MUe0QhNOeru52FuqQdHPSIxvMt2XtmiQFGooX1kFH5TL
	 vL/Q/KPOfirQiPFa6GuuE70Y8PIKGF3vaVqaRgpZAtOYAXBqsXs7H5Ihdq1F4n64aM
	 E2knVAEx8xEueMcpJ9HXkH/oYiPg6BlgGxMqNkAr8dIP0d9+GOR0VjVzCy9o0CGZhi
	 WMngOM+QUu6geufrmtdvgcvGkOrt6iU4r4VbL+VXdqLyjOWU0sGVgKOBM7EQjX8/Kz
	 +sj7SsA07fojA==
X-Pm-Submission-Id: 4jzCqR27bqz2SccR
From: Miroslav Cimerman <mc@raidlab.org>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Zhang Boyang <zhangboyang.id@gmail.com>,
	Christoph Berliner <caberliner@gmail.com>,
	Finn-Rasmus Lempert <lempert.fismus@web.de>,
	Ciro Iriarte <ciro.iriarte+software@gmail.com>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v2 1/2] btrfs: fix lost fsync data after a failed superblock write
Date: Tue, 29 Dec 2026 12:55:16 +0000
Message-ID: <20261229125517.90320-2-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229125517.90320-1-mc@raidlab.org>
References: <20261229125517.90320-1-mc@raidlab.org>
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

An fsync writes the new log root to the superblocks of all devices. It
succeeds even if the superblock write fails on one of two devices. The
generation in the superblocks stays the same.

The device with the failed write then has an old superblock with the
same generation. If the next mount after a power failure uses it, the
log is not replayed, and the fsynced data is lost.

Write a new generation with a commit if a superblock write fails during
an fsync. With the newer generation present the old superblock is not
used.

Fixes: e02119d5a7b4 ("Btrfs: Add a write ahead tree log to optimize synchronous operations")
Reported-by: Zhang Boyang <zhangboyang.id@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20260605102607.23786-1-zhangboyang.id@gmail.com/
Link: https://lore.kernel.org/linux-btrfs/20260714161044.7330-1-zhangboyang.id@gmail.com/
CC: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Hit with FuzzyRAID, a fault injection tester for RAID.

Reproducer. It prints "old" without the patch and "new" with it:

  modprobe null_blk nr_devices=0
  cd /sys/kernel/config/nullb
  for d in n0 n1; do
    mkdir $d; echo 1 > $d/memory_backed; echo 512 > $d/size
    echo 1 > $d/power
  done
  S=$(blockdev --getsz /dev/n0)
  dmsetup create a --table "0 $S linear /dev/n0 0"
  mkfs.btrfs -q -d raid1 -m raid1 /dev/mapper/a /dev/n1
  mount -o device=/dev/n1 /dev/mapper/a /mnt
  echo old > /mnt/foo; sync

  # writes to the superblock of n0 fail
  printf "0 128 linear /dev/n0 0\n128 8 error\n136 $((S - 136)) linear /dev/n0 136\n" | dmsetup load a
  dmsetup suspend --nolockfs a; dmsetup resume a
  echo new | dd of=/mnt/foo conv=fsync && echo "fsync succeeded"

  # power failure
  echo 0 > n0/power; echo 0 > n1/power
  umount /mnt; dmsetup remove a
  echo 1 > n0/power; echo 1 > n1/power
  mount -o device=/dev/n1 /dev/n0 /mnt
  cat /mnt/foo

I used an LLM for help with this patch.

 fs/btrfs/disk-io.c  | 7 +++++++
 fs/btrfs/tree-log.c | 3 ++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 20302219fa4e..88be5bf37f64 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4294,6 +4294,13 @@ int write_all_supers(struct btrfs_trans_handle *trans)
 		btrfs_err(fs_info, "%d errors while writing supers", total_errors);
 		return -EIO;
 	}
+	/*
+	 * A log sync doesn't change the generation, so the next mount could use
+	 * a device that has the old log root.
+	 */
+	if (unlikely(total_errors) &&
+	    trans->transaction->state < TRANS_STATE_UNBLOCKED)
+		return BTRFS_LOG_FORCE_COMMIT;
 	return 0;
 }
 
diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 5841ed538022..48e924c479b3 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -3566,7 +3566,8 @@ int btrfs_sync_log(struct btrfs_trans_handle *trans,
 	if (unlikely(ret)) {
 		trace_btrfs_sync_log_exit(trans, root, ctx, ret);
 		btrfs_set_log_full_commit(trans);
-		btrfs_abort_transaction(trans, ret);
+		if (ret != BTRFS_LOG_FORCE_COMMIT)
+			btrfs_abort_transaction(trans, ret);
 		goto out_wake_log_root;
 	}
 
-- 
2.53.0

