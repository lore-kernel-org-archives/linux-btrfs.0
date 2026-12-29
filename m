Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548938;
	b=AyYs1jE5k6+Z+d1hNA4FmIpkDxRO0jfJP52jlvp9+vq1pWRMkHPzA3rkuWd0bWqBvpi7
	 Utg4rf8Mnq9SUb5QzEO+AawWvJiFoY917EnevXVL0P3N1/k56g+dxktKvlWSRCxdclfD8
	 u4PqmS356xt/TDyqC6JkhpUT4NeuJw+xs2ik1tLf7771lcxVGN61PoIFOtNgGEfmS0e61
	 bXwebKHtSKhiPUy54SQ7ca5wPpgbUpjKTdmGTVKtcYUdi+E9mofLzEL/xN074cC0l1ySx
	 atv+mn9ckYMroRGV7Gs9aFwEiKZ1fHVpVCCUnkbrLxMXzIC3X03Vc63uvMMcdaxKyFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548938;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ud/crrTFDqHcFucuRlF3nE7NALPkXx3w5v2oNAf/buE=;
	b=GM6Jh7wVIu05CetwFqi8kUlXKEzRnP1hSmaRCccGkbddTipeCRL6L2ceoAHLgY9qjUYG
	 LXsE7NmDxPqkVVhoaC/xJm4TY6x+/ScjKodEjmFqQg69awfBiBbveOf/TTAPt8IJmbCgN
	 RXhMC0ukFKwhCLtKcGjdIDCDBARwvux9kTPkRiQ89uAI0FYZ42gqA0cFBDFgrxBHY/hfR
	 NOMfAwYHRox9V+Nc5vrQVDc+Q8L1K+mdidZ7HK/AmCt69WM/1/OTPNGHXgZJ6i87sJeqn
	 CdaOGQvFVzzWaVt4o7x19YbFgU+bJIR0tIWROhtd6h2iSBydhy8eQXdRnF4TegjQ7cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=DlEVTUMx;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10548606A689
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 12:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10548606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=DlEVTUMx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798548936; x=1798808136;
	bh=Ud/crrTFDqHcFucuRlF3nE7NALPkXx3w5v2oNAf/buE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DlEVTUMxR+84zcZQukclBoQaQcq71AwwWtz+o4G6BwK9lxgyG/6E7trIIdMkvV9Kp
	 61eYVSESVzM8W0fwq85UR3i7UpNmBDFkydHdgCjcP2v5P31byS5IL/ju6VRmrHVysw
	 XzrY/IKR0fMmhYtKMdlaJ2seRvyXPKxitjlB1v0r8OdEaRfAhaa4CBD6gfnwROdkeg
	 NyfIXcKxj1oj73Sxw3ddyjVucT0CtU6f9knIXNaRw188fY97Gx4ghRkgLye0VhePnd
	 WA3LKOxQv3TT0cODcdK95Q6XisPm7Fnk3sdjXIgIDmeEpIOxBXIa+lNQ7TuOCaoCZF
	 h4ZsHE93r3zHw==
X-Pm-Submission-Id: 4jzCqS71Z1z2ScdJ
From: Miroslav Cimerman <mc@raidlab.org>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Zhang Boyang <zhangboyang.id@gmail.com>,
	Christoph Berliner <caberliner@gmail.com>,
	Finn-Rasmus Lempert <lempert.fismus@web.de>,
	Ciro Iriarte <ciro.iriarte+software@gmail.com>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v2 2/2] btrfs: commit the transaction on fsync after a device went missing
Date: Tue, 29 Dec 2026 12:55:17 +0000
Message-ID: <20261229125517.90320-3-mc@raidlab.org>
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

An fsync skips the superblock of a missing device. The generation in the
other superblocks stays the same.

If the missing device is back after a power failure, all devices have
the same generation. The next mount can then use the old superblock. The
log is not replayed, and the fsynced data is lost.

This happens if a device goes missing while the filesystem is mounted,
and also after a degraded mount.

Commit the transaction on the first fsync after a device went missing.
The commit writes a new generation, so the old superblock is not used.
Later fsyncs use the log again.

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

 fs/btrfs/disk-io.c | 7 ++++++-
 fs/btrfs/fs.h      | 3 +++
 fs/btrfs/super.c   | 1 +
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 88be5bf37f64..8c0a6a9eeee5 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -3764,6 +3764,9 @@ int __cold open_ctree(struct super_block *sb, struct btrfs_fs_devices *fs_device
 		goto fail_sysfs;
 	}
 
+	if (fs_info->fs_devices->missing_devices)
+		set_bit(BTRFS_FS_NEW_MISSING_DEVICE, &fs_info->flags);
+
 	fs_info->cleaner_kthread = kthread_run(cleaner_kthread, fs_info,
 					       "btrfs-cleaner");
 	if (IS_ERR(fs_info->cleaner_kthread)) {
@@ -4206,6 +4209,7 @@ int write_all_supers(struct btrfs_trans_handle *trans)
 	} else {
 		/* We are called from transaction commit. */
 		max_mirrors = BTRFS_SUPER_MIRROR_MAX;
+		clear_bit(BTRFS_FS_NEW_MISSING_DEVICE, &fs_info->flags);
 		ret = backup_super_roots(fs_info);
 		if (ret < 0)
 			return ret;
@@ -4298,7 +4302,8 @@ intwrite_all_supers(struct btrfs_trans_handle *trans)
 	 * A log sync doesn't change the generation, so the next mount could use
 	 * a device that has the old log root.
 	 */
-	if (unlikely(total_errors) &&
+	if (unlikely(total_errors ||
+		     test_bit(BTRFS_FS_NEW_MISSING_DEVICE, &fs_info->flags)) &&
 	    trans->transaction->state < TRANS_STATE_UNBLOCKED)
 		return BTRFS_LOG_FORCE_COMMIT;
 	return 0;
diff --git a/fs/btrfs/fs.h b/fs/btrfs/fs.h
index de6ddb474584..4f1e16e88e68 100644
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@ -213,6 +213,9 @@ enum {
 	/* Indicate that we want to commit the transaction. */
 	BTRFS_FS_NEED_TRANS_COMMIT,
 
+	/* A device went missing and no transaction was committed since. */
+	BTRFS_FS_NEW_MISSING_DEVICE,
+
 	/* This is set when active zone tracking is needed. */
 	BTRFS_FS_ACTIVE_ZONE_TRACKING,
 
diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index a32a8a603c52..5c2ec0be3faa 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -2492,6 +2492,7 @@ static int btrfs_remove_bdev(struct super_block *sb, struct block_device *bdev)
 	}
 
 	device->fs_devices->missing_devices++;
+	set_bit(BTRFS_FS_NEW_MISSING_DEVICE, &fs_info->flags);
 	if (test_and_clear_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state)) {
 		list_del_init(&device->dev_alloc_list);
 		WARN_ON(device->fs_devices->rw_devices < 1);
-- 
2.53.0

