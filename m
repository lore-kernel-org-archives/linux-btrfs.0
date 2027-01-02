Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798863153;
	b=tHHkwFf8I7U2vF0NPTLBOy0/zzAh01D1KU54pTtXUdHDkY59wcptnn9jGOyBbuzf9N5X
	 e0LTNfib48DgsK5q5aRzEp2hwAaSEEtQLjauQ1w46SyLtUsIlWZoinxx/r9Ynkym1EPFw
	 +2GjgrlNBWuHS21OBN0b9uQx6XjGneDdfr6hNSp+5H54ffftr+6GSIDFmlv0Y6R9En5kW
	 A40K7aP6YpoC97PwKUN4junj8RqCy8Cd9VbwsFZqhkXKx9Dxx03Eqz+P3WW1oZ6VUUJEY
	 P1cEs2dDjCW02LN3U/aQ4GkA600hiczCt2NEJ3HDBJP8HuAlpMl1wfbn5P0A4s4dDWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798863153;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Jplh+0ATEShmfRHOmiOBYWNA+vtelWdUud8mGxxgL4=;
	b=aLZ1HsnpDy7QPb6yEfCF1TuwlZ1FR8GdkSRkqwKuiSaAioJbOUJFnb/QaoJ+V5BZfcwd
	 u8UV+783HwxdvQ1+l95XFNxp+eEHOGuXokaJLdWspCIUUVWtrNXlSxto7qym2f6ABtGi0
	 pxsOMSfYKVlpw+1EVF48WyNpzM1JE+xEMF6zLbIIaBZbyvB2JZYC0kiyajHoU0T/+7it3
	 G9leVOegMbhiOd1ogoNiUdvE0vFDvDTIG3OIX9Oew4mxpoBYUZJJ7/qcOlBK4ie7oEQp9
	 I283OGQVuSD7zb21pfXbagVOGEZmqebSFMkRMKtz3GHJuCGF6usc+qoE5HXlf+c/1EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=DNHSGyMS;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89B5606A68D
	for <linux-btrfs@vger.kernel.org>; Sat,  2 Jan 2027 04:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89B5606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=DNHSGyMS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798863150; x=1799122350;
	bh=/Jplh+0ATEShmfRHOmiOBYWNA+vtelWdUud8mGxxgL4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DNHSGyMSRtXCr+WbEkm4oqW+SSEbsfKrsu+aAf1zAGj5NYIs80I6AaHWrrzD8ZVfc
	 AKDWNilYQSbwmsYBa+U6c4devIO7d+Dwyvi5DkZRjxuWiPBpK9Jpmw61wZJWb3GkGA
	 LpVSW+BzlO+G8ZduSSsjrZg4EHDmdTIW+XgEpMs6RIhkveZslcjkS4J6mmPtJPUFzW
	 W/PbkOVBBYh5V8T0RHuBZzN/IHd48XLo2kCIKWpQuKyVpXwbt56DmZVk0alN9SmuNw
	 xOrMfrT7WH8GZsk7bIgEixFsTo3VdDL8B287UTIoJXRK9hpYggzeOC+nTGg0ffDAs4
	 HoTXalDUPLxyA==
X-Pm-Submission-Id: 4k1S252dG6z1DDLf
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
Subject: [PATCH v3 2/2] btrfs: commit the transaction on fsync after a device went missing
Date: Sat,  2 Jan 2027 04:10:22 +0000
Message-ID: <20270102041022.3700441-3-mc@raidlab.org>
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

An fsync skips the superblock of a missing device. The generation in the
other superblocks stays the same.

If the missing device is back after a power failure, all devices have
the same generation. The next mount can then use the old superblock. The
new log is not replayed, and the fsynced data is lost.

This happens if a device goes missing while the filesystem is mounted,
and also after a degraded mount.

Commit the transaction on the first fsync after a device went missing.
The commit writes a new generation, so the old superblock is not used.
Later fsyncs use the log again.

At mount, check for missing devices under the uuid_mutex. A device scan
can find the device again later in the mount and change the counter, but
the filesystem still runs without it.

The counter doesn't include a missing target of an interrupted replace.
Check for it separately.

Fixes: e02119d5a7b4 ("Btrfs: Add a write ahead tree log to optimize synchronous operations")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261227024106.2931963-1-mc@raidlab.org?part=1
CC: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Reproducer. It prints "old" without the patch and "new" with it:

  modprobe null_blk nr_devices=0
  cd /sys/kernel/config/nullb
  for d in n0 n1; do
    mkdir $d; echo 1 > $d/memory_backed; echo 512 > $d/size
    echo 1 > $d/power
  done
  mkfs.btrfs -q -d raid1 -m raid1 /dev/n0 /dev/n1
  mount -o device=/dev/n1 /dev/n0 /mnt
  echo old > /mnt/foo; sync

  # n0 goes missing
  echo 0 > n0/power
  echo new | dd of=/mnt/foo conv=fsync && echo "fsync succeeded"

  # power failure, then both devices are back
  echo 0 > n1/power
  umount /mnt; btrfs device scan --forget
  echo 1 > n0/power; echo 1 > n1/power
  mount -o device=/dev/n1 /dev/n0 /mnt
  cat /mnt/foo

I used an LLM for help with this patch.

 fs/btrfs/dev-replace.c | 3 +++
 fs/btrfs/super.c       | 1 +
 fs/btrfs/volumes.c     | 7 +++++--
 3 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index 0a69d279a02a..9256e64297f5 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -211,6 +211,9 @@ int btrfs_init_dev_replace(struct btrfs_fs_info *fs_info)
 			set_bit(BTRFS_DEV_STATE_IN_FS_METADATA,
 				&dev_replace->tgtdev->dev_state);
 		}
+		/* missing_devices doesn't count the target, it has no device item. */
+		if (!dev_replace->tgtdev || !dev_replace->tgtdev->bdev)
+			set_bit(BTRFS_FS_MISSED_SUPER_WRITE, &fs_info->flags);
 		break;
 	}
 
diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index f5d43ae0d682..ed55d422a8e8 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -2503,6 +2503,7 @@ static int btrfs_remove_bdev(struct super_block *sb, struct block_device *bdev)
 	}
 
 	device->fs_devices->missing_devices++;
+	set_bit(BTRFS_FS_MISSED_SUPER_WRITE, &fs_info->flags);
 	if (test_and_clear_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state)) {
 		list_del_init(&device->dev_alloc_list);
 		WARN_ON(device->fs_devices->rw_devices < 1);
diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 8918143f5800..39407a2bb5e6 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -8346,8 +8346,8 @@ int btrfs_read_chunk_tree(struct btrfs_fs_info *fs_info)
 		return -ENOMEM;
 
 	/*
-	 * uuid_mutex is needed only if we are mounting a sprout FS
-	 * otherwise we don't need it.
+	 * uuid_mutex is needed if we are mounting a sprout FS, and for the
+	 * check of missing_devices below.
 	 */
 	mutex_lock(&uuid_mutex);
 
@@ -8445,6 +8445,9 @@ int btrfs_read_chunk_tree(struct btrfs_fs_info *fs_info)
 		ret = -EINVAL;
 		goto error;
 	}
+	/* Only valid under the uuid_mutex, a device scan changes the counter. */
+	if (fs_info->fs_devices->missing_devices)
+		set_bit(BTRFS_FS_MISSED_SUPER_WRITE, &fs_info->flags);
 	ret = 0;
 error:
 	mutex_unlock(&uuid_mutex);
-- 
2.53.0

