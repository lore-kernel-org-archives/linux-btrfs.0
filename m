Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717250;
	b=sst6r4FKkJxV0UA8qPClMfJOQPqCB5D5okpFVu6QTM6bJ2+LVMLCyfEyyTttrpO6C3wz
	 Be6tTg3CnKz0uqxXSSOj8RHdCKrWLnGwrkuW9wRfHuRwwjwJZV1J8anAL67WxZSvotn/O
	 GIo8LsaQixFeooS3+/ILQ1dEcoNB2FFnt4CCa+aS/8ajOjdDj+B/+0lGH1QTl1rCKwATp
	 0VJHC2caC2mEQdesRi2cXGviZThbEgzjNwUQi5gwbamIZf42asWF6FeEpzoJE/L/mBYkh
	 fqSLNKECFMGVIsQfSrBTvADMCjZwWz9XePV+MALO7DcB8GVv8K108uv3gtIyM9NINqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717250;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=C08ZEzGhwsSs8a9dJtI8UGwsTttJqDm9dCusPDBOnKY=;
	b=tkpSjrQV8NomDfw1tWNPHF77xasavkbfkuQ5sZIdVH+tDTo6SQnbbkAZnOE/WMHZWkNL
	 WwWnHRExAP+AXbG6SM7+cxs6LOSAzkLto8R5bMz4pVrXpHJGxdweDSEasPO8KPjpgvxDj
	 TC0dZU9fOJ2MWAogarwI+eNTKTrz/JWuJ8ZDJO3Bz2vWuPqU5EsNO7475IpGR1oKkhcpI
	 a/yoB0nqOa+E/nUYLLszQF+/rAfI7l1UQVP4DbwL0tItf6nSgst9gfm08eFlhB7iG7E7D
	 jXh7vQJOWK4vIdMDLojhAPvIvI5LOmnpNU33ktDn1f3F1FJ+KxNJvgH+PMJJfs6AJBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SrB1md1g;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rEL6Io2N;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E1D606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 08:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=SrB1md1g;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=rEL6Io2N
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E477D202C5
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 08:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796717248; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=C08ZEzGhwsSs8a9dJtI8UGwsTttJqDm9dCusPDBOnKY=;
	b=SrB1md1g3FRU9Wh9pKUFdzsVPHMnJFF+4Zh4kBORFoSOvKfvJwPBYA1rcyKrtAVwfIHv7E
	QmbVkgLjtLWS6e8BSZM9csDmaiBQjL3lCP20kbGAf5xREVq1JmwZnAnJw9TG7c8akKXehs
	/1sTn1L8uFLWFWQeBCtyiJSHomB2HOQ=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796717247; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=C08ZEzGhwsSs8a9dJtI8UGwsTttJqDm9dCusPDBOnKY=;
	b=rEL6Io2Nrb47QeGXLnCvL59pwfrywnL0VqKL1WKNqXgqE3BUtShatg6CmQO+yEBnryM0zJ
	To2y+gyJXcnvfuWHun2nJWrDL/u1Df15Z4D+PsDwSCeTYTmXaVjrjXLpvdAkhxrHT4Uxp0
	Aa7NnQK3jwUTkqpbJ3XvvIr9yJ92ol4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C440D134C6
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 08:07:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id mO6/CL66F2tnDwAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 08 Dec 2026 08:07:26 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: always bounce direct reads for inodes with data checksum
Date: Tue,  8 Dec 2026 18:37:08 +1030
Message-ID: <95ab7e00c65fe7ecc21278a359b0173a631d94bb.1796717222.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Level: 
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
X-Spam-Score: -11.80

Currently btrfs direct reads go directly into the user pages. If user
space modifies the buffer while the read is in flight (e.g. a Windows VM
with cache=none), the data checksum verification may fail even though
the on-disk data is fine.

A false csum mismatch does not only output warnings, but also increases
the device read error counter, which is persistent thus should be avoided.
The write side is already handled by IOMAP_DIO_BOUNCE.

Avoid such false alerts by:

- Always bounce direct reads for inodes with data csum
  Unlike the XFS lazy bounce, we can not afford a false alert to
  persistently increase the error counter.

Some extra changes to support the bounce of direct reads:

- Reject NOWAIT direct read with bounce
  The same as bounce write path.

- One extra bioset
  The original bio is from btrfs_bioset until the bounced read is
  finished. Utilizing the same bioset for bounced read can drain the
  bioset and block forward progress.
  Use a dedicated bioset to avoid draining the same btrfs_bioset.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/direct-io.c | 119 ++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 118 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index ca0311e352a5..48f86737e234 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -35,6 +35,12 @@ struct btrfs_dio_private {
 
 static struct bio_set btrfs_dio_bioset;
 
+/*
+ * Separate bioset for bounce bios, as the original dio bio is held until all
+ * its bounce bios finished, allocating both from one bioset can deadlock.
+ */
+static struct bio_set btrfs_dio_bounce_bioset;
+
 static int lock_extent_direct(struct inode *inode, u64 lockstart, u64 lockend,
 			      struct extent_state **cached_state,
 			      unsigned int iomap_flags)
@@ -737,6 +743,101 @@ static void btrfs_dio_end_io(struct btrfs_bio *bbio)
 	iomap_dio_bio_end_io(bio);
 }
 
+static bool need_read_bounce(const struct btrfs_inode *inode)
+{
+	return !(inode->flags & BTRFS_INODE_NODATASUM);
+}
+
+static void btrfs_dio_bounce_end_io(struct btrfs_bio *bbio)
+{
+	struct btrfs_dio_private *bounce_dip =
+		container_of(bbio, struct btrfs_dio_private, bbio);
+	struct btrfs_dio_private *dip = bbio->private;
+	struct bio *orig_bio = &dip->bbio.bio;
+	struct bio *bio = &bbio->bio;
+
+	if (bio->bi_status) {
+		cmpxchg(&orig_bio->bi_status, BLK_STS_OK, bio->bi_status);
+	} else {
+		struct iov_iter to;
+		struct bio_vec *bv;
+		int i;
+
+		/*
+		 * The original bio is never submitted, thus its bi_iter is
+		 * still untouched.
+		 */
+		iov_iter_bvec(&to, ITER_DEST, orig_bio->bi_io_vec,
+			      orig_bio->bi_vcnt, dip->bytes);
+		to.iov_offset = orig_bio->bi_iter.bi_offset;
+		iov_iter_advance(&to, bounce_dip->file_offset - dip->file_offset);
+
+		bio_for_each_bvec_all(bv, bio, i) {
+			if (WARN_ON_ONCE(copy_to_iter(bvec_virt(bv), bv->bv_len, &to) !=
+					 bv->bv_len)) {
+				cmpxchg(&orig_bio->bi_status, BLK_STS_OK, BLK_STS_IOERR);
+				break;
+			}
+		}
+	}
+	bio_free_folios(bio);
+	bio_put(bio);
+
+	bio_endio(orig_bio);
+}
+
+static void btrfs_dio_bounce_orig_end_io(struct bio *bio)
+{
+	btrfs_dio_end_io(btrfs_bio(bio));
+}
+
+static void btrfs_dio_submit_bounce_read(struct btrfs_dio_private *dip)
+{
+	struct btrfs_bio *orig_bbio = &dip->bbio;
+	struct bio *orig_bio = &orig_bbio->bio;
+	struct btrfs_inode *inode = orig_bbio->inode;
+	const u32 sectorsize = inode->root->fs_info->sectorsize;
+	u32 cur = 0;
+
+	/* The original bio is not going to be submitted, thus can't be polled. */
+	orig_bio->bi_opf &= ~REQ_POLLED;
+	orig_bio->bi_end_io = btrfs_dio_bounce_orig_end_io;
+
+	while (cur < dip->bytes) {
+		const u32 remaining = dip->bytes - cur;
+		struct btrfs_dio_private *bounce_dip;
+		struct bio *bio;
+		unsigned int nofs_flag;
+		int ret;
+
+		bio = bio_alloc_bioset(NULL, min(remaining / sectorsize, BIO_MAX_VECS),
+				       orig_bio->bi_opf, GFP_NOFS, &btrfs_dio_bounce_bioset);
+		nofs_flag = memalloc_nofs_save();
+		ret = bio_alloc_bounce_folios(bio, remaining, sectorsize);
+		memalloc_nofs_restore(nofs_flag);
+		if (ret) {
+			bio_put(bio);
+			cmpxchg(&orig_bio->bi_status, BLK_STS_OK, errno_to_blk_status(ret));
+			break;
+		}
+
+		bio->bi_iter.bi_sector = orig_bio->bi_iter.bi_sector + (cur >> SECTOR_SHIFT);
+		bio->bi_ioprio = orig_bio->bi_ioprio;
+
+		bounce_dip = container_of(btrfs_bio(bio), struct btrfs_dio_private, bbio);
+		bounce_dip->file_offset = dip->file_offset + cur;
+		bounce_dip->bytes = bio->bi_iter.bi_size;
+		btrfs_bio_init(&bounce_dip->bbio, inode, bounce_dip->file_offset,
+			       btrfs_dio_bounce_end_io, dip);
+		cur += bounce_dip->bytes;
+
+		bio_inc_remaining(orig_bio);
+		btrfs_submit_bbio(&bounce_dip->bbio, 0);
+	}
+
+	bio_endio(orig_bio);
+}
+
 static int btrfs_extract_ordered_extent(struct btrfs_bio *bbio,
 					struct btrfs_ordered_extent *ordered)
 {
@@ -789,6 +890,11 @@ static void btrfs_dio_submit_io(const struct iomap_iter *iter, struct bio *bio,
 	dip->file_offset = file_offset;
 	dip->bytes = bio->bi_iter.bi_size;
 
+	if (!(iter->flags & IOMAP_WRITE) && need_read_bounce(BTRFS_I(iter->inode))) {
+		btrfs_dio_submit_bounce_read(dip);
+		return;
+	}
+
 	/*
 	 * Check if we are doing a partial write.  If we are, we need to split
 	 * the ordered extent to match the submitted bio.  Hang on to the
@@ -826,6 +932,11 @@ static ssize_t btrfs_dio_read(struct kiocb *iocb, struct iov_iter *iter,
 {
 	struct btrfs_dio_data data = { 0 };
 
+	/* For now no support for NOWAIT with bounce buffer allocation. */
+	if (need_read_bounce(BTRFS_I(file_inode(iocb->ki_filp))) &&
+	    (iocb->ki_flags & IOCB_NOWAIT))
+		return -EAGAIN;
+
 	return iomap_dio_rw(iocb, iter, btrfs_dio_iomap_next, &btrfs_dio_ops,
 			    IOMAP_DIO_PARTIAL | IOMAP_DIO_FSBLOCK_ALIGNED, &data, done_before);
 }
@@ -1193,11 +1304,17 @@ int __init btrfs_init_dio(void)
 			offsetof(struct btrfs_dio_private, bbio.bio),
 			BIOSET_NEED_BVECS))
 		return -ENOMEM;
-
+	if (bioset_init(&btrfs_dio_bounce_bioset, BIO_POOL_SIZE,
+			offsetof(struct btrfs_dio_private, bbio.bio),
+			BIOSET_NEED_BVECS)) {
+		bioset_exit(&btrfs_dio_bioset);
+		return -ENOMEM;
+	}
 	return 0;
 }
 
 void __cold btrfs_destroy_dio(void)
 {
+	bioset_exit(&btrfs_dio_bounce_bioset);
 	bioset_exit(&btrfs_dio_bioset);
 }
-- 
2.56.1

