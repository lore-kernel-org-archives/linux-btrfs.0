Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.189.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959631;
	b=cVjQ3YSJxJMl+AMbTd1PS4EmItdtCTh5lXj9D/eq0emNCjgi/za+85biyFImU2Fx85if
	 EP1DvwBL0yr7TSNQcnIv+WIm8xGmMWUi9YnkbkU9eMTCExpYGtbNl2lfBuWoDqBjbN5jd
	 Xg1R43Zsf9GK6o55F0pf0NJiJUmA6gv56BZ4S6nxlEwPpiAZbqeh9Iq85Q3PjD4LjzBVT
	 03vQj+sP3JxDKZ0hplCNd771yudexV9/0U8HaWNY+L/76RXNzjh4tFzDvMGurPtUW+PXn
	 a5pwg1d16lSy8zOkTDRT8ZMZi54v/eoLpYh5UIac8qv/cF+8AnTmnvmML/CY2G89t8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959631;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wo2tj51obbn+rNwHk8nxUh9Li3sWd17w2xekpycRal4=;
	b=ANKJMvcy3q7/y1ewJ8PNVa7ECZSyR60RVe5cpwNwCXuwxuh9IvMYsNq676xy/jDs50v2
	 ZjCIojoGBZFeNY2OPtCavkGzJ5X73PndEJUk3DmakOgIXU0oBcTQShgDNnUXIYLxq0ARs
	 hLBtVmOzwLWs3P4ctjjdVZ5mrmo2WlipXKPev2OTtKmJoglI2s6ugIoMbD57dBLN3Fpot
	 uNQDoI7v9rVjGrevB2e1YRh3rbYb9FvAxn/uO0xF12W4L1GtbPxt0Ofzt5OdsZ2uLsA7A
	 6WVzTYL7vfbLZ+Iv48Myuf07/Y9zoVSR7imulQy6a94B3A3vOkIcY8IqxGhUAgsAHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iodev.co.uk;
	spf=pass smtp.mailfrom=iodev.co.uk;
	arc=none smtp.remote-ip=46.30.189.100
Received: from iodev.co.uk (iodev.co.uk [46.30.189.100])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A9B5606A332;
	Sun, 29 Nov 2026 13:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9B5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iodev.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iodev.co.uk
Received: from localhost (unknown [79.116.217.174])
	by iodev.co.uk (Postfix) with ESMTPSA id 054065F0BA4;
	Sun, 29 Nov 2026 14:31:54 +0100 (CET)
From: Ismael Luceno <ismael@iodev.co.uk>
To: linux-btrfs@vger.kernel.org,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Ismael Luceno <ismael@iodev.co.uk>,
	linux-kernel@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH 5/6] btrfs: retry a block group that references survive the update stage
Date: Sun, 29 Nov 2026 14:31:18 +0100
Message-ID: <20261129133125.3293-6-ismael@iodev.co.uk>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129133125.3293-1-ismael@iodev.co.uk>
References: <20261129133125.3293-1-ismael@iodev.co.uk>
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

A reference added during the update stage can survive it. Its bytes were
not moved, and the block group keeps used bytes. Failing the balance
right away is safe, since the chunk is kept, but it throws away the work
already done for a case that is rare.

Move the leftover bytes again instead. The pass runs with a fresh data
reloc inode, because the mappings of the first pass are keyed by the same
logical offsets. Up to RELOC_MAX_LEFTOVER_PASSES extra passes are made.
If the block group still has used bytes after them, it is kept and the
balance fails with -EUCLEAN, with an error message naming the block group.

Signed-off-by: Ismael Luceno <ismael@iodev.co.uk>
---
 fs/btrfs/relocation.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 75300c21fe06e..9bf0f9bc794c4 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -5751,6 +5751,9 @@ static int do_nonremap_reloc(struct btrfs_fs_info *fs_info, bool verbose,
 /*
  * function to relocate all extents in a block group.
  */
+/* Extra passes over a block group that a reference left behind. */
+#define RELOC_MAX_LEFTOVER_PASSES 3
+
 int btrfs_relocate_block_group(struct btrfs_fs_info *fs_info, u64 group_start,
 			       bool verbose)
 {
@@ -5873,7 +5876,30 @@ int btrfs_relocate_block_group(struct btrfs_fs_info *fs_info, u64 group_start,
 
 		btrfs_delete_unused_bgs(fs_info);
 	} else {
+		unsigned int pass = 0;
+
 		ret = do_nonremap_reloc(fs_info, verbose, rc);
+		/*
+		 * A reference added during the update stage can survive it. Its
+		 * bytes were not moved, so move what is left again with a fresh
+		 * data inode. Only this rare case pays for another pass.
+		 */
+		while (ret == -EUCLEAN && pass++ < RELOC_MAX_LEFTOVER_PASSES) {
+			iput(rc->data_inode);
+			rc->data_inode = create_reloc_inode(rc->block_group);
+			if (IS_ERR(rc->data_inode)) {
+				ret = PTR_ERR(rc->data_inode);
+				rc->data_inode = NULL;
+				break;
+			}
+			rc->stage = MOVE_DATA_EXTENTS;
+			rc->found_file_extent = false;
+			ret = do_nonremap_reloc(fs_info, verbose, rc);
+		}
+		if (ret == -EUCLEAN)
+			btrfs_err(fs_info,
+				  "block group %llu kept: references still point into it after %d passes",
+				  rc->block_group->start, RELOC_MAX_LEFTOVER_PASSES + 1);
 	}
 
 out:
-- 
2.56.0

