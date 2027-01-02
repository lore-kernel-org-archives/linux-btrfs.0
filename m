Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863152;
	b=u0uRCQQlxeeMgfJQCxBV9zZWkY2UEcRT+KBByETWuy+S18ene7SE6g8fr7fn8YTuB50r
	 HJ/hEtYtitT+TNqtt5m4dqySHoUd7LYu64oH4ybt7JOr+HGpdls/1r+t6o3cIB5A4jHnC
	 x2jH9rKgpBVO5taNbXDSRISF2SpYdmz+VSPcBuQwdxOatC8v7R/SvYXL/KHMA2BLUgMSP
	 PjfeO9DjrksLMsb8NvIPZP6RifnTqL/Pwn5YoazNhzUutJSQUwoHMPoS88le3vPg+z/ak
	 lFccnQWGOhERX2l5C4cK6WRoCgrlG9e81IFb0q8fpipZMt72/O90bCny6yp1NMoholQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863152;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=anM3HTbrR1aL+nN9Jy2Bwzfs6tlaoEmZyDyKkO41zfA=;
	b=QRCpX5Qv4t/TejHGPonIuYjJDh0LEHbcDc0TmL7quPE9KJqyy3bg8uy+F1VCIsB1fvB2
	 CobaE6XTKnlt8OKwfRFGozEpzh84O25ja2J6S3epu9D/TLeFb/KCk9vvHrhncn/gOf5/h
	 0lzjeLyjqGTUiIHaLxx1q9CdZpJCzFWePqIQe86o07CtiEweFxtGFRnH4i2O4TgfJnV8d
	 RPMOuyI9YwBi//QJXQ0c63mjT0u6pti+VDkAgC+iEkoavoxO+vssJVUn/aba0s9tnIdUw
	 0UoxV8Jszt072gTZXyKHf65f64TvFrcesyeJkNvsIHlu791D1pgXNww3sAl+DpK7UYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=KaO0slqc;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF406606A688
	for <linux-btrfs@vger.kernel.org>; Sat,  2 Jan 2027 04:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF406606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=KaO0slqc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798863149; x=1799122349;
	bh=anM3HTbrR1aL+nN9Jy2Bwzfs6tlaoEmZyDyKkO41zfA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=KaO0slqcd3H48cXEQSY79mnY8b04mMTXlmczylgHSdhJ3DUgXf6XghuTCv2BdTGrj
	 ItILUj32kALDCjwOkjT4LG4RcwaK1b8hWIxlALUgz+rEU9mGssXwIDIyK3Wtm/sUzN
	 mSdlOtd9oAS7pp3ZmxbTBC4mhuWqizYA1bj91R0YszU4treEKj6KQ86axWqFE4yWW1
	 jLXKXWRNtFq9O1gGe/7lHzxtiGuaPdkpTkudww94R3ivD2WdRxAs52BB2g7KFuOprr
	 i94p4OAx6POqkJKB3P6KQCEINkIn82OWxrCzQgIRlfwpVU+ldQ/TCOK33KlvozcJWp
	 0j6hsE0+8lnWA==
X-Pm-Submission-Id: 4k1S226GNTz1DDLh
From: Miroslav Cimerman <mc@raidlab.org>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <quwenruo.btrfs@gmx.com>,
	Zhang Boyang <zhangboyang.id@gmail.com>,
	Christoph Berliner <caberliner@gmail.com>,
	Finn-Rasmus Lempert <lempert.fismus@web.de>,
	Ciro Iriarte <ciro.iriarte+software@gmail.com>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v3 1/2] btrfs: fix lost fsync data after a failed superblock write
Date: Sat,  2 Jan 2027 04:10:21 +0000
Message-ID: <20270102041022.3700441-2-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102041022.3700441-1-mc@raidlab.org>
References: <20270102041022.3700441-1-mc@raidlab.org>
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
new log is not replayed, and the fsynced data is lost.

Write a new generation with a commit if a superblock write fails during
an fsync. With the newer generation present the old superblock is not
used.

Set a flag when a superblock write fails, in an fsync or in a commit.
The next commit that writes all superblocks clears it. While it is set,
every fsync commits directly, without writing the log first.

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

 fs/btrfs/disk-io.c  | 11 +++++++++++
 fs/btrfs/fs.h       |  3 +++
 fs/btrfs/tree-log.c | 14 +++++++++++++-
 3 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 20302219fa4e..ed133f6a9f96 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4288,12 +4288,23 @@ int write_all_supers(struct btrfs_trans_handle *trans)
 		if (unlikely(ret))
 			total_errors++;
 	}
+	if (unlikely(total_errors))
+		set_bit(BTRFS_FS_MISSED_SUPER_WRITE, &fs_info->flags);
+	else if (max_mirrors == BTRFS_SUPER_MIRROR_MAX)
+		clear_bit(BTRFS_FS_MISSED_SUPER_WRITE, &fs_info->flags);
 	mutex_unlock(&fs_info->fs_devices->device_list_mutex);
 	if (unlikely(total_errors > max_errors)) {
 		btrfs_abort_transaction(trans, -EIO);
 		btrfs_err(fs_info, "%d errors while writing supers", total_errors);
 		return -EIO;
 	}
+	/*
+	 * A log sync doesn't change the generation, so the next mount could use
+	 * a device that has the old log root.
+	 */
+	if (unlikely(test_bit(BTRFS_FS_MISSED_SUPER_WRITE, &fs_info->flags)) &&
+	    trans->transaction->state < TRANS_STATE_UNBLOCKED)
+		return BTRFS_LOG_FORCE_COMMIT;
 	return 0;
 }
 
diff --git a/fs/btrfs/fs.h b/fs/btrfs/fs.h
index de6ddb474584..4b4879cac508 100644
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@ -213,6 +213,9 @@ enum {
 	/* Indicate that we want to commit the transaction. */
 	BTRFS_FS_NEED_TRANS_COMMIT,
 
+	/* A device missed a superblock write, fsync has to commit. */
+	BTRFS_FS_MISSED_SUPER_WRITE,
+
 	/* This is set when active zone tracking is needed. */
 	BTRFS_FS_ACTIVE_ZONE_TRACKING,
 
diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 5841ed538022..e359c7e56b65 100644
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
 
@@ -7672,6 +7673,17 @@ static int btrfs_log_inode_parent(struct btrfs_trans_handle *trans,
 		goto out;
 	}
 
+	/*
+	 * A device missed a superblock write. Commit and don't write the log.
+	 * Also mark the log for a full commit: a rename or link ignores the
+	 * return value, and the log doesn't have the new name.
+	 */
+	if (unlikely(test_bit(BTRFS_FS_MISSED_SUPER_WRITE, &fs_info->flags))) {
+		btrfs_set_log_full_commit(trans);
+		ret = BTRFS_LOG_FORCE_COMMIT;
+		goto out;
+	}
+
 	if (btrfs_root_refs(&root->root_item) == 0) {
 		ret = BTRFS_LOG_FORCE_COMMIT;
 		goto out;
-- 
2.53.0

