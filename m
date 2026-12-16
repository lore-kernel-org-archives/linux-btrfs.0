Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414581;
	b=krhE2RRcNDEl7r4/UTKJW9/kp1tbkoehO1xlDDYphQ3LRF6Vf0m9Wud7LDZURS8MkLuP
	 6sIT8R3Gxns6H1QqSu3gvwsWE+/H8dY68C92C2Wzg5EMxDQz9CMABR9hOiiUXhl+hMmAI
	 J2Z4hfpTOzcxh5jDFLGTHsOjBRC1KRAFMIUEycghZk3HDVb+l0YtXvDY77KM/piCSggeg
	 f0t72eNbVFNbo/EtCJo9Xom5dZy5Tduq0qV4vp4H0HV3/glyznnP5GhfJcUP92AOKINyv
	 Y6gKJWICuN0XjGIK7/VQ5eG5XYZmLxM42ufFfvr12rzLYQzrj0Mju/+e5P0hTET9uzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414581;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=dkT1weMWb3zGnM2csne8tZWFCuVh0enUDa1RUCAVvbw=;
	b=AFcPFIOaikXREx3BALsHJI5c++jAr1us9g4Ox9P+56c/SKxWO0jDL76EDFYuosupmKz5
	 Em2PS+SzKsJHzIHQ62oxeXDmTKJfx5nT1Q54XxmzWXoT5rEWu5r8c3N9ECmt70iUubxjb
	 pYZTS2D9WfvLIKkrdEB3Y0z260HSupNfVw8i9cuCASxD4Ni+dNHYoqrccjTFklWJcQvg8
	 he1jg52pi4HyNaAtDADE4YT9bJHhLkdRAxTpt5rJJ0jACoruqmeCa7aCGSA7R7ntyditF
	 uzy1cDs/UJJ6xowqTQ4vI9UvJM2os+eIDdpvxtHiwg3QBLNKwqPMeiG43usxCYJQbSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b="O9S8/Abr";
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9611F606A31F
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 09:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9611F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=O9S8/Abr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797414580; x=1828950580;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dkT1weMWb3zGnM2csne8tZWFCuVh0enUDa1RUCAVvbw=;
  b=O9S8/AbrI0yWD+snJwqaubDassABx/RCihaRvDglfEP7sfz2lliQMf5d
   d5FsdFTzJcN+FMdQKUKg78poExSJyfwtMuhZjlvoIuI5JHTjtIe3a3tby
   n1iNVIsU/G9zvyHTAxvhQTb/EPv9F0ZnPthMnIaZA2jcy71moWxT+/umM
   s4na+jnzzQXs4+kWgfxOxJnnqt4W6jXWf1Hb3pzO+/bnmkudSk3c/iOxu
   SLifxD62NzYENSA+8pTC7l+Mqpz0zsKbWZEP+xn0Ff6FN982JNrVzSCHv
   1gHc4GnCXSptwtjgRjP0CMD5mnuRtkVDaW+k23YtMW4ctGohI/OK5ujaH
   A==;
X-CSE-ConnectionGUID: 0fmjHMH5Sxmy9HAffwsjEg==
X-CSE-MsgGUID: Ifk2bwIxQTK5FydL71X6yA==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36852229"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:49:38 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:9394]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id b3f04315-843e-4666-b407-ae7764f3aa16; Wed, 16 Dec 2026 09:49:38 +0000 (UTC)
X-Farcaster-Flow-ID: b3f04315-843e-4666-b407-ae7764f3aa16
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:49:37 +0000
Received: from dev-dsk-uaydin-1c-f236e99d.eu-west-1.amazon.com (10.15.22.141)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:49:36 +0000
From: Umut Ulas Aydin <uaydin@amazon.de>
To: <linux-btrfs@vger.kernel.org>
CC: Umut Ulas Aydin <uaydin@amazon.de>, Qu Wenruo <quwenruo.btrfs@gmx.com>,
	"Qu Wenruo" <wqu@suse.com>, David Sterba <dsterba@suse.com>, Chris Mason
	<mason@kernel.org>, Filipe Manana <fdmanana@suse.com>, Jan Kara
	<jack@suse.cz>
Subject: [PATCH v2] btrfs: don't use an optimal I/O size below 64K as the writeback bio size
Date: Wed, 16 Dec 2026 09:48:28 +0000
Message-ID: <20261216094851.283976-1-uaydin@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <2dc4934a-101e-4253-bb16-81a25797806b@gmx.com>
References: <2dc4934a-101e-4253-bb16-81a25797806b@gmx.com>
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
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

btrfs_init_writeback_bio_size() sets the size at which writeback submits
a data bio to the largest optimal I/O size of the devices, or to the
maximum request size of a device that reports none. Devices don't agree
on what the optimal I/O size means. Some report their physical block
size there. Amazon EBS volumes, for example, have 512 byte logical
blocks and report an NVMe Namespace Optimal Write Size (NOWS) of 4K, so
their optimal_io_size is 4096.

With a 4K writeback_bio_size, submit_one_block() submits a bio for every
block. When writeback runs under a plug, as fsync does in
start_ordered_ops(), the block layer merges them again. Writeback that
isn't plugged sends every block to the device as its own request.
sync_file_range(SYNC_FILE_RANGE_WRITE) is such a case, and PostgreSQL
uses it to start the writeback of its WAL and data files early
(wal_writer_flush_after, checkpoint_flush_after, backend_flush_after).
A device that reports 8K, 16K or 32K has the same problem with requests
of that size.

Treat an optimal I/O size below 64K (BTRFS_STRIPE_LEN) as no hint, and
use the maximum request size, as for a device that reports none. A
device that reports 64K or more keeps it as the writeback bio size.

On an 8 GiB gp3 EBS volume (optimal_io_size 4096, max_sectors_kb 256),
arm64, 64 MiB of overwrites with fio into a 256 MiB file, data write
requests counted with the block_rq_issue tracepoint:

  64K writes, sync_file_range() after each:
    before:  16368 requests of 4K,    230 writes/s
    after:    1023 requests of 64K,  8827 writes/s

  8K writes, sync_file_range() after every 8 (64K):
    before:  16368 requests of 4K,   1840 writes/s
    after:    1023 requests of 64K, 75851 writes/s

The numbers are for a NOCOW file; a COW file gave the same requests and
230 vs 11010 writes/s. fsync and fdatasync were not affected, their data
was written as 64K requests before and after.

Fixes: d8d89ba2e556 ("btrfs: limit size of bios submitted from writeback")
Signed-off-by: Umut Ulas Aydin <uaydin@amazon.de>
---
Changes in v2:
- Use 64K (BTRFS_STRIPE_LEN) as the threshold instead of the sector size,
  so devices that report 8K, 16K or 32K are covered too (Qu Wenruo).
  A device that reports 64K or more is unchanged.
- Measured again with v2; the request counts are the same as with v1.

v1: https://lore.kernel.org/linux-btrfs/20261215190321.3915126-1-uaydin@amazon.de/

 fs/btrfs/volumes.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index e7d3f7dd18a67..b93fba0000c39 100644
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
+		 * optimal I/O size. A bio size that small is not useful:
+		 * writeback that isn't plugged would send every few blocks to
+		 * the device as a separate request. Below 64K, use the
+		 * maximum request size, as when no hint is given.
+		 */
+		if (io_opt < BTRFS_STRIPE_LEN)
+			io_opt = queue_max_sectors(queue) << SECTOR_SHIFT;
 		writeback_bio_size = max(writeback_bio_size, io_opt);
 	}
 	mutex_unlock(&fs_devices->device_list_mutex);

base-commit: e662aa1b78fdb0fe0e664dd1692c75f1525565e8
-- 
2.50.1

