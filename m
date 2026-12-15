Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361422;
	b=my5Rr/FEgpsrFYpsG0Qzf3TCVCzqrKOnGtZx43VpnO7g9j9SqZtYzhrVqBSBVHAe0nyo
	 XQwkp1MBnH/wOwnGaNzi5yy6BUwYHT5KI974ZdAiNWVU6UgZzbgNtEFtClXCJvuXZ/z7V
	 2TS2CePt9e2Z48UZ+SFz7YMrI4jn95M7HjGiFLgrcden9eqdYjLyAyA0yyfjLPzWxjIiV
	 pfTawDI/kvVkeifn7+WmjkBN5vYyZcmCA+J6OC9BASP+EOxqCKfnKfsdB35s6yE0Dv+AW
	 GrJiXBX4eoVk1VH40XNjAIyWwPihPteV9WVbVuW9e2EgQzfVjW4/Avi/D8HrXhUry5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361422;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=RakUGCNfss0POC+KzPeQVyg9OfbT4Ltaxv4ZPwFBjrU=;
	b=CLUbhMt19Xbo6RBNcnuXZl8rDihbza0OUq+inY+TsXCcAfOWPv9Q9cQC1k0+OYdCANZ9
	 Z6XsNwL3ibagjm2jNYcgSA2BI1VgdHWGhsHDPQaBD0z8bQncw8GA/D0vxSBTINLJfSD9P
	 tmENgeEiL5HZi0tYi+/GVjgi8b2nFNwntRUVFzDbuTcul/esJ4uigsSOdfssDKZvwEOSS
	 MhtTlFYpjNaQp1hv3nkpjk3zYVuyusHRk6dAs6dxnl0x8GoCwtiUXTkwTmtl8PziZ8Zk+
	 mW+AoIAChGvkBUg8DvASRwWVwo8T6F1ttbmKBEvvx84PxyHTqPkuR/38FZ0Qox7pFbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=qBWRc3FJ;
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3323606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 19:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3323606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=qBWRc3FJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797361421; x=1828897421;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=RakUGCNfss0POC+KzPeQVyg9OfbT4Ltaxv4ZPwFBjrU=;
  b=qBWRc3FJjP6Ae3sCjWxXpy/AhYOw/0dNsDwV9Uhvjci9eSZC9Y3wp9jp
   fkx0GvjYUJkTvpbiQ7Tyc/xjpJNhtBjS+8ydzkPc0cqgomxkijJ1Mv4Kg
   0IyJGoRPIaKSgi7sAaX0ljVgjL5My626xO/zQqKJk/aLElO/yzXNf3ySB
   ySGTZ5bUvyWfs1gBbJo9HVjZzKOdmwqO5G/jEIyn46TEsUaJ70kJeLhLT
   ti/CcHDm6Q5F5oXtf8GGJIPvJSXKOu4vQ7OrNwG/whULRTx+fS8d0p4zb
   oX0cd+Bo7oJ58d6Jx4sRuXmk4uGBblK26Xoz7qZop43oXcB2ATyCrLFJz
   w==;
X-CSE-ConnectionGUID: e+TpL4RJQwO4Vl0v87EsgQ==
X-CSE-MsgGUID: BnXbhPhlSYytu3D/czkQpg==
X-IronPort-AV: E=Sophos;i="6.29,103,1794873600"; 
   d="scan'208";a="36906277"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 19:03:39 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:26317]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.243:2525] with esmtp (Farcaster)
 id ae7f36b1-49a3-4140-9784-42ba0e16fdf3; Tue, 15 Dec 2026 19:03:38 +0000 (UTC)
X-Farcaster-Flow-ID: ae7f36b1-49a3-4140-9784-42ba0e16fdf3
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 19:03:38 +0000
Received: from dev-dsk-uaydin-1c-f236e99d.eu-west-1.amazon.com (10.15.22.141)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 19:03:37 +0000
From: Umut Ulas Aydin <uaydin@amazon.de>
To: <linux-btrfs@vger.kernel.org>
CC: Umut Ulas Aydin <uaydin@amazon.de>, David Sterba <dsterba@suse.com>,
	"Chris Mason" <mason@kernel.org>, Filipe Manana <fdmanana@suse.com>, Jan Kara
	<jack@suse.cz>, Qu Wenruo <wqu@suse.com>
Subject: [PATCH] btrfs: don't use a 4K optimal I/O size as the writeback bio size
Date: Tue, 15 Dec 2026 19:03:21 +0000
Message-ID: <20261215190321.3915126-1-uaydin@amazon.de>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

btrfs_init_writeback_bio_size() sets the size at which writeback submits
a data bio to the largest optimal I/O size of the devices, or to the
maximum request size of a device that reports none. Some devices report
their physical block size as the optimal I/O size. Amazon EBS volumes,
for example, have 512 byte logical blocks and report an NVMe Namespace
Optimal Write Size (NOWS) of 4K, so their optimal_io_size is 4096.

With a 4K writeback_bio_size, submit_one_block() submits a bio for every
block. When writeback runs under a plug, as fsync does in
start_ordered_ops(), the block layer merges them again. Writeback that
isn't plugged sends every block to the device as its own request.
sync_file_range(SYNC_FILE_RANGE_WRITE) is such a case, and PostgreSQL
uses it to start the writeback of its WAL and data files early
(wal_writer_flush_after, checkpoint_flush_after, backend_flush_after).

Treat an optimal I/O size no larger than the sector size as no hint,
and use the maximum request size, as for a device that reports none.

On an 8 GiB gp3 EBS volume (optimal_io_size 4096, max_sectors_kb 256),
arm64, 64 MiB of overwrites with fio into a 256 MiB file, data write
requests counted with the block_rq_issue tracepoint:

  64K writes, sync_file_range() after each:
    before:  16368 requests of 4K,    230 writes/s
    after:    1023 requests of 64K,  8062 writes/s

  8K writes, sync_file_range() after every 8 (64K):
    before:  16368 requests of 4K,   1840 writes/s
    after:    1023 requests of 64K, 112219 writes/s

The numbers are for a NOCOW file; a COW file gave the same requests and
230 vs 9570 writes/s. fsync and fdatasync were not affected, their data
was written as 64K requests before and after.

Fixes: d8d89ba2e556 ("btrfs: limit size of bios submitted from writeback")
Signed-off-by: Umut Ulas Aydin <uaydin@amazon.de>
---
 fs/btrfs/volumes.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index e7d3f7dd18a67..f0ab53da9490a 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -8537,8 +8537,16 @@ int btrfs_init_writeback_bio_size(struct btrfs_fs_info *fs_info)
 		if (!device->bdev || test_bit(BTRFS_DEV_STATE_MISSING, &device->dev_state))
 			continue;
 		queue = bdev_get_queue(device->bdev);
-		io_opt = queue_io_opt(queue) ? :
-				queue_max_sectors(queue) << SECTOR_SHIFT;
+		io_opt = queue_io_opt(queue);
+		/*
+		 * Some devices report their physical block size as the
+		 * optimal I/O size. That is not a useful bio size: writeback
+		 * that isn't plugged would send every block to the device as
+		 * a separate request. Use the maximum request size then, as
+		 * when no hint is given.
+		 */
+		if (io_opt <= fs_info->sectorsize)
+			io_opt = queue_max_sectors(queue) << SECTOR_SHIFT;
 		writeback_bio_size = max(writeback_bio_size, io_opt);
 	}
 	mutex_unlock(&fs_devices->device_list_mutex);

base-commit: e662aa1b78fdb0fe0e664dd1692c75f1525565e8
-- 
2.50.1

