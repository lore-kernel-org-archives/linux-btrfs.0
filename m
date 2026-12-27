Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798339358;
	b=pIKYatiuJrNI49LvAkys3mYJdZwvo3fjbtA0NDFqw4JRYARVVvvo+PwIZbGT3FO1ASH8
	 lHOoN9xeYnI14YqG9TSvoNOX7XmPgmZiFhrKbNYQ+2towPlKWkiC60RGMiYFnxQuc5LrZ
	 m8C62jb7E9xscZEPs3QACrDBHJ6r/x4PdQ5r2l259ik+tTHNeiw9+8ZBLFMnVxXVKa8bQ
	 VEEX2Rj2xQu14rFKWZKk72RtGVE6BF00aqgTvjw9CiQxNukYxkMI7YT5HH/bAXyopdPtW
	 nwTHr9eBkpWP8xClXFy25TKRreOlYEAteCNXRXzdj/TKsoe+PeIWkvKPCd0oUzHRfPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798339358;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=G0Qea8o9AnBrPXS1A+92DDGwrRAwAAKGNAOVvehLUvM=;
	b=4jfl9kzcuTSjPCylhdFKxGVs0oW72B6I6rOUt7s2cUNEOQAOl+yOppwUSqf+Zzd4sK4x
	 RuR9npijQ6sQgN9UXlGlKxh+d2aJD5Qy5m4MofOq6lRm+s+IHBIkYeFfKmLqPTcGjdyC4
	 yrx5xN2qo6YIpmhuj2pCU5UikS/IgQ+rkS13hlAg5Mmgtogz84f5u/aNwRqS/TnNrhEqg
	 eXGlfn2QBr6JNQT0Wi0t1iLNvxTn9yH+N49elqKzV+35IDV+PMQTHeZFrD7rYXAu6/792
	 wj+IgzulDMFOsTumfsgATbW1OJnWsFE8sFYcgMYd3y4DweI2AH/bMP049daTlqOOUKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=utXRwQPP;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219CC606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 02:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=utXRwQPP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798339354; x=1798598554;
	bh=G0Qea8o9AnBrPXS1A+92DDGwrRAwAAKGNAOVvehLUvM=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=utXRwQPPr63rCvGo8yB5uGyucJ9b5+jY3ebf7e8WqOXy5CM33awe1p4HGfhhhiN3o
	 jhbtJvzH/HtLlF+kCsD3o2QiETXfshY2U/gNTXSXQTXQMdmYDGigM5FslAzTdtVEOn
	 3OspWJM5+fHAcyxBQS0ULh4gmm77WE2sIZ96RWvIyPJPK8SEFaLGgkOGmOflWSPNvi
	 g3JPB8x++EXMR3p7PLbFeB2piCF6M3C59SwqGDugIj8rMHYQM9C+1w7rLtPOf4AFJ2
	 aKTZc4zTFcITzazMObnwmDrQ+GLWuydw1O4xODEFhRCnIOyK3Ba044JnI/FYKL6eMS
	 p0kwzuEcx9rBA==
X-Pm-Submission-Id: 4jxkK35Z0Tz2Scpg
From: Miroslav Cimerman <mc@raidlab.org>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Zhang Boyang <zhangboyang.id@gmail.com>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: fix lost fsync data after a failed superblock write
Date: Sun, 27 Dec 2026 02:41:06 +0000
Message-ID: <20261227024106.2931963-1-mc@raidlab.org>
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
  echo new > /mnt/foo

  # writes to the superblock of n0 fail
  printf "0 128 linear /dev/n0 0\n128 8 error\n136 $((S - 136)) linear /dev/n0 136\n" | dmsetup load a
  dmsetup suspend --nolockfs a; dmsetup resume a
  sync /mnt/foo && echo "fsync succeeded"

  # power failure
  echo 0 > n0/power; echo 0 > n1/power
  umount /mnt; dmsetup remove a
  echo 1 > n0/power; echo 1 > n1/power
  mount -o device=/dev/n1 /dev/n0 /mnt
  cat /mnt/foo

If one device keeps failing its superblock writes, every fsync now
commits the transaction, which is slower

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
 

base-commit: 754436863abe146dd852b2fa22f12df71b07a09a
-- 
2.53.0

