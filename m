Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278140;
	b=dicjop5JBMu+fS41/+Mye1lJ4LCF8sLkxlZvDDY/DN7KLrauAc7+LYwmRM/fxmSTv5D0
	 xgTvq0mMZOCKFT5iNl31ypi18tN5y9NRt71SeQgpzHOitGR8PglJNpIIgnovWhCdIaT0n
	 B+rtwuTLvklv0pq5Cfh8GQe8pi2NKZ7H8PSWc/hjEwmX8D1IoX0DPjkZV+FG6oK33d3Jl
	 GJVVbLrU6nBKp/4Nh6Z9Larp0zYtu8P4rn+LIP/JJUV4B6dr+gghr4PMAqssEsjR7wTGW
	 pTqwfKCMx8aq+TNB5prT3g4/giaCSyASht0cGtjS12ALf9fY511ETOYKfNeqsPGRF0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278140;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=M3p91IObJAykqUpWLa4CwuMSZ9dA0XzM9L02aVYCDaE=;
	b=oBwdlzNsQpLGwjLiGnthuqeE2GT/DECMg6QhUceCBxso5ZRoDaNg8hacoMu+9pk+3Ax/
	 U347LpeNqmpjdZiyAt+JrJNBS8+qUqEWvrk5wRTt0hhJMv5r6sU8UmXs/J3IXd9dEj5Ea
	 j77jbx3SsOhARV6/mU4uTGGAaXM9SAvOYHZNvi7l9jL50zw7T0rXTbQVR+NGmzxtTeh7d
	 +fR2oFE1BweLdKvE8fNcgViHDd3xXoYTTde4wonDzSMdrnRAgFcDs+ofW0eI9GbCO0vGW
	 NXnpJWsRNanCgsouhT0yipKtl2IqMhAZWNPfyqw3hzQVHvM5P995O19URJN7xb2uGzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=WgjwUrxc;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=WgjwUrxc;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE79C606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 09:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE79C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=WgjwUrxc;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=WgjwUrxc
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0029A1F7E0
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 09:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798278132; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=M3p91IObJAykqUpWLa4CwuMSZ9dA0XzM9L02aVYCDaE=;
	b=WgjwUrxcLNOrfCBK6nfHst6yGRzXiBUUCXybMP6f5lU4aaEYlW8dER5LHBsNYwxeesZYrf
	zvtrhXxx2hc3vp+XIWqe5b9VhnXqWA9zaZBTQ+tcER1l6vHnaZ55DmJ70R3LxpBGnDFaWT
	a2diBQvjxwMPSKWl3S/KmkDjUoR7Ve8=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798278132; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=M3p91IObJAykqUpWLa4CwuMSZ9dA0XzM9L02aVYCDaE=;
	b=WgjwUrxcLNOrfCBK6nfHst6yGRzXiBUUCXybMP6f5lU4aaEYlW8dER5LHBsNYwxeesZYrf
	zvtrhXxx2hc3vp+XIWqe5b9VhnXqWA9zaZBTQ+tcER1l6vHnaZ55DmJ70R3LxpBGnDFaWT
	a2diBQvjxwMPSKWl3S/KmkDjUoR7Ve8=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DFAF8132D3
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 09:42:10 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 3wDGDvKLL2sNNgAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 09:42:10 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: reject fs-verity for bs > ps cases
Date: Sat, 26 Dec 2026 20:11:52 +1030
Message-ID: <0857afcbfe7593298397399bbf92d2e9c23b3312.1798278104.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

[BUG]
With 16K block size and 4K page size, test case btrfs/277 crashes
reliably:

 BTRFS warning (device dm-4): support for block size 16384 with page size 4096 is experimental, some features may be missing
 BTRFS info (device dm-4): setting nodatasum
 BTRFS info (device dm-4): turning on async discard
 BTRFS info (device dm-4): enabling free space tree
 page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x7f2ca3747 pfn:0x13e55a
 memcg:ffff8e54802e24c0
 flags: 0x17ffffc0000001(locked|node=0|zone=2|lastcpupid=0x1fffff)
 page dumped because: VM_BUG_ON_FOLIO(folio_order(folio) < mapping_min_folio_order(mapping))
 ------------[ cut here ]------------
 kernel BUG at mm/filemap.c:858!
 Workqueue: btrfs-endio simple_end_io_work [btrfs]
 RIP: 0010:__filemap_add_folio+0x544/0x5d0
 PKRU: 55555554
 Call Trace:
  <TASK>
  filemap_add_folio+0xea/0x210
  btrfs_read_merkle_tree_page+0xc8/0x340 [btrfs d16ac1364b2bc777ed626460795298373ced2c58]
  fsverity_verify_pending_blocks+0x1d6/0x920
  fsverity_add_data_blocks+0xc8/0x100
  fsverity_verify_blocks+0x71/0x140
  end_folio_read+0xcd/0x1e0 [btrfs d16ac1364b2bc777ed626460795298373ced2c58]
  end_bbio_data_read+0x256/0x3f0 [btrfs d16ac1364b2bc777ed626460795298373ced2c58]
  simple_end_io_work+0x6a0/0x7f0 [btrfs d16ac1364b2bc777ed626460795298373ced2c58]
  process_scheduled_works+0x210/0x480
  worker_thread+0x1f7/0x2f0
  kthread+0x104/0x130
  ret_from_fork+0xd9/0x250
  ret_from_fork_asm+0x11/0x20
  </TASK>

[CAUSE]
Btrfs stores the Merkle tree data after the aligned EOF of the target
inode.
That means the Merkle tree data and inode share the same filemap cache.

Furthermore, for bs > ps cases, every data inode has minimal folio set
to match the block size (order 2 required for 16K blocksize and 4K page
size).

 btrfs_read_merkle_tree_page()
 |- folio = __filemap_get_folio();
 |  This is the first time reading the Merkle tree, so there is no
 |  existing cache. @folio is an error pointer.
 |
 |- folio = filemap_alloc_folio(order = 0);
 |  We allocated an order 0 (page sized)
 |
 |- filemap_add_folio(folio)
    |- __filemap_add_folio()
       |- VM_BUG_ON_FOLIO(folio_order() < mapping_min_folio_order())
          Adding the order 0 folio into the mapping with order 2
	  requirement triggering the above VM_BUG_ON_FOLIO()

[FIX]
We can not easily just alloc a folio matching the minimal folio order,
as the fsverity code, out of btrfs, still doesn't support large folio
for the Merkle tree yet.

Reject fs-verity for bs > ps cases for now:

- btrfs_begin_enable_verity() returns -EOPNOTSUPP
  So no new verity file can be created.

- btrfs_get_verity_descriptor() returns -EOPNOTSUPP
  So existing verity files (e.g. created on a system with a larger ps)
  can not be opened, as fsverity_file_open() reads the descriptor
  before any Merkle tree page.
  This also makes send fail on such files, which is acceptable.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/verity.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
index 36e74b71334e..2c65b02a8be6 100644
--- a/fs/btrfs/verity.c
+++ b/fs/btrfs/verity.c
@@ -67,6 +67,16 @@
 
 #define MERKLE_START_ALIGN			65536
 
+/*
+ * The fsverity core requires the Merkle tree pages to be order 0 (it uses the
+ * per-page PG_checked flag), but for bs > ps the page cache of the inode can
+ * only hold large folios.
+ */
+static bool btrfs_verity_supported(const struct btrfs_fs_info *fs_info)
+{
+	return fs_info->sectorsize <= PAGE_SIZE;
+}
+
 /*
  * Compute the logical file offset where we cache the Merkle tree.
  *
@@ -608,6 +618,9 @@ static int btrfs_begin_enable_verity(struct file *filp)
 	if (IS_ENCRYPTED(&inode->vfs_inode))
 		return -EOPNOTSUPP;
 
+	if (!btrfs_verity_supported(inode->root->fs_info))
+		return -EOPNOTSUPP;
+
 	if (test_bit(BTRFS_INODE_VERITY_IN_PROGRESS, &inode->runtime_flags))
 		return -EBUSY;
 
@@ -691,6 +704,9 @@ int btrfs_get_verity_descriptor(struct inode *inode, void *buf, size_t buf_size)
 	int ret = 0;
 	struct btrfs_verity_descriptor_item item;
 
+	if (!btrfs_verity_supported(inode_to_fs_info(inode)))
+		return -EOPNOTSUPP;
+
 	memset(&item, 0, sizeof(item));
 	ret = read_key_bytes(BTRFS_I(inode), BTRFS_VERITY_DESC_ITEM_KEY, 0,
 			     (char *)&item, sizeof(item));
-- 
2.98.0

