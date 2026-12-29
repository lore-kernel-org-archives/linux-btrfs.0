Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521913;
	b=HLQzpa7iLmmC/2i1IQMkvgClfDh99Dxh0HGVnXJARlgk6zkltSkSAKT1bDDeu8NWk+BF
	 X0oUTx8ichywoJ3xh8J577v2wjxFHWZtGxf1eJApCQX5RYkm1eRXnQHJKA8iObFSFe+9C
	 K2RnbiIYiSA5k9hSMHRH2KC+XMHpUPXIFwuAV4rYEUrD7iistnNCUQHCFlMsvI5oExpgT
	 PG0i195a4331DaWqiNeHuFfEKnSo38v94Coeou3QSHRRP1vwFbxXIcWap8CeiNoaUs4rS
	 aRRWbn6dOLg+Djrl8DiAtpPnsjuoEYsFNKk0ca+myMG1NgoNkZkGLLikdUXxKaCqXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521913;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+vsUP2s/x12Diw9EJuVQzuOtlynE90MeTnSduI/Q6YA=;
	b=ip6K2xErbv/9VAbrWMmxwK1m7ASNkzdFx2dYoG0ogXqrLB9KZyKC4xY6frZbOF8OKwL9
	 e1arc7VGDTK8yRiqDqiFLijFlxkWl7al9XrKoPMjnkoJO7PWpzXwd2WaVyRQix/is3jHJ
	 m2OskGGRSru8InYTC1XFjv0jmP45ifntN+jQc9wvPu4GeCJsFodhhVWycWnZ5qd9sJ5xz
	 nIDoatG2fJFDU8QiBy7Ytf9RJzQsNpJHEjagQY0DiDhM/3EFh1MpwJ6T/0ItMcHUoJ2mS
	 85e47D5I0W9xCR7WMJM03xyGWc6IXLmdAujBjV5DMemnSMxSt9zYc8EvGh2RXgFeojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=NN484QlB;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEEB606A31F;
	Tue, 29 Dec 2026 05:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DEEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=NN484QlB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798521913; x=1830057913;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=+vsUP2s/x12Diw9EJuVQzuOtlynE90MeTnSduI/Q6YA=;
  b=NN484QlB6E52I77DCfyH7gt2S6yi0rVNThDW/Qs1bOvmM3EzvizA2LvG
   X64Y3E9L8+4kTllHerQ9t5l+ULGITr9n1fMEJWjEWT8K1i87iu7r+hacP
   YMj9Kh8ouwnktcdgj/kXcxl/fhkRA1Y+dD1LelgNH7JJkRepTaHQhHCxK
   Nh1KsEq+DR1/Vy1AVQM3eQySlt3Q868eP6GHdf2GG4K0VYif69NXLxFc3
   k//2LGahgipYs32b1PbFVv9+sYj7bGVEvMPFkglY9VI5rhe6vGkJQ3S3c
   bHFBabw6VBYDjdfl2vHODipSnRGZJZ99UgWk0T5XkUH/9hkFdnk/vvIUp
   Q==;
X-CSE-ConnectionGUID: FvVP19rITMC1HCYGJa+KYQ==
X-CSE-MsgGUID: ncEFvxqjSmal3qXOwDv8ZA==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38227158"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 05:25:12 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:21377]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.54.169:2525] with esmtp (Farcaster)
 id 59664d07-f409-4502-8c46-e1e08a406acc; Tue, 29 Dec 2026 05:25:12 +0000 (UTC)
X-Farcaster-Flow-ID: 59664d07-f409-4502-8c46-e1e08a406acc
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 05:25:12 +0000
Received: from dev-dsk-wanjay-2c-d25651b4.us-west-2.amazon.com (172.19.198.4)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 05:25:12 +0000
From: Jay Wang <wanjay@amazon.com>
To: <linux-btrfs@vger.kernel.org>, David Sterba <dsterba@suse.com>
CC: Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, Filipe Manana
	<fdmanana@suse.com>, Boris Burkov <boris@bur.io>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] btrfs: keep empty block groups with pinned bytes on the unused list
Date: Tue, 29 Dec 2026 05:25:11 +0000
Message-ID: <20261229052511.23580-1-wanjay@amazon.com>
X-Mailer: git-send-email 2.47.3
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

When the last extent of a block group is freed, the block group is added
to fs_info->unused_bgs while the freed bytes stay pinned until the
transaction commits.  If the cleaner processes the list before that,
btrfs_delete_unused_bgs() takes the block group off the list and skips
it.  Nothing adds it back when the bytes are unpinned, so it stays
allocated and empty until new extents are allocated in it and freed
again, a balance, or the next mount.

This has been so since commit 437944465487 ("btrfs: Don't remove block
group that still has pinned down bytes"), which noted it as a minor side
effect.  It is not minor when all unallocated space belongs to data block
groups: after a big file is deleted no metadata chunk can be allocated,
and creating files fails with ENOSPC while df reports gigabytes free.

Keep an empty block group with pinned bytes on the list, so that a later
run of the cleaner deletes it, as is already done for block groups that
tasks may still need.

Tested on an 8 GiB filesystem: fill it with one file, delete the file,
sync, wait 45 seconds, create small files.  To hit the window every time,
a test-only change woke the cleaner and slept 3 seconds in
btrfs_commit_transaction() right after the delayed refs were run:

                        data chunks after delete    small files
  without this patch    7663 MiB, 0 MiB used        ENOSPC at ~85000
  with this patch       12 MiB                      all 300000 created

The failure was first hit by a full-disk stress test, where it shows up in
some runs only.

Fixes: 437944465487 ("btrfs: Don't remove block group that still has pinned down bytes")
Signed-off-by: Jay Wang <wanjay@amazon.com>
---
 The block group could also be queued again from unpin_extent_range() once
 it has no used, reserved or pinned bytes.  I kept the change next to the
 existing retry in btrfs_delete_unused_bgs(); tell me if you prefer that.

 fs/btrfs/block-group.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 3c8230e629f0..b9b6be587376 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -1669,6 +1669,15 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 			 * system_space_target() relies on to ensure head room for
 			 * mass deletion.
 			 */
+
+			/*
+			 * An empty block group can have pinned bytes until the
+			 * transaction commits, and nothing queues it again when
+			 * they are unpinned. Keep it on the list until then.
+			 */
+			if (block_group->used == 0 && block_group->pinned > 0)
+				btrfs_link_bg_list(block_group, &retry_list);
+
 			trace_btrfs_skip_unused_block_group(block_group);
 			spin_unlock(&block_group->lock);
 			spin_unlock(&space_info->lock);

base-commit: 791134590b0174913efc2207f4c44329769c4802
-- 
2.47.3

