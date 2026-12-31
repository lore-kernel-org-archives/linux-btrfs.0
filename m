Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697551;
	b=uTj5cUsEOBAvxH3xc5YMMNPnw9ZnP3Q6AkG7VW/fnJX+BjRGvMEqgQrPWlgax9TvCCTW
	 U2o6DjCMgPzT6gCaVQyXadvtPKh3Y8kO0X8v5tYly3ZsRVShQmWo6BjRkPX9IVUm0Ctd3
	 ns9ksACyx8+NSCFDS6Pk61p9mQaLMXAZpYjpOtveinJauQGVwiu72SQfmZw+TX5NTUx6a
	 cWclzDKW5n+hepIFWIyoXpJsIx1JI/podgvBMVv6MlyVVlVhatEyKtLjJdv0xrXKtMLMQ
	 TKzdTq4c1xAD6/H8om0gpjSAR+k/jFaf6v012o/Ewrql4y4K0bpW3H6ni1hIhusJtXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1jw0foPQY3uFVFw8zZ9rvkyGE+v+Md2zUvvIgK90GEc=;
	b=waFrDya1yRtdwqX/48Vr7sBIMWD0G8ScXAEpJBCCHJ0Vr/u0lncSEtGjKiJJdwDybgWS
	 PnpbBlANTQJsKFgU7V6Me6bhgClw9HypJfIyEM8QjoRCNW9kfXXa+YdovY4D8wejQ8Sud
	 DCzXOypJYumrOCpXedTB0jM9N1xOKwJZF70/xDj0VyVMEocsBRp2LWuHbf0DiTJbePani
	 sy/wIhKuowdbh4kV/wcmqpQSqUV7H+o3Ghuq+MdlX5EFq39NMmJOp1u3sEjFfdGKSZxWu
	 9oCApyKgbQctz9QaP2nOKwj0PslXQWWSGfA6xTRf0VirKyAOsidxiRuYEm3KXJRYt+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RoBA0I/D";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E54606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 06:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoBA0I/D
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso15706043c88.0
        for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 22:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798697550; x=1799302350; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1jw0foPQY3uFVFw8zZ9rvkyGE+v+Md2zUvvIgK90GEc=;
        b=RoBA0I/DXq34s5KZy7tD12TKoMB06KjRPGEOQuX92DKFSgS+OgJF3bd4OyzTB6GhuH
         JZxfzsFttouOqeeQP3LecP64OriX5CbmH0kQVYjxthyzbgMSDDIMri0SJ3RKAn3bKs8Q
         2VL/OqDAAqithoJnYkSFceGjJoGE3SuzJlkYKyknm7CnzgSOS1bEf8NDTK/68GDJY/uW
         jad1EdR4Y3+xtmLev3bfoIVVnKTno7cBzIKvgJM8FhTMZLcvNWrHXih5lXoUwHuboU/H
         nvwFRySg3DhRfEv2BwPcgfd67R16Pk8NsMQmpS09utV0CSM/vU6+25IOJkmJhr1oyP1Z
         O3pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798697550; x=1799302350;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jw0foPQY3uFVFw8zZ9rvkyGE+v+Md2zUvvIgK90GEc=;
        b=E5p1aAJeeW80cMg/uibWSzf+5H4qtjzJ5k1nrN6oDIeeHRG6K23wKaHKw9O5CEnPmC
         oAYQ92zMlmjEdeTCzphjGpsZEKR91i+/RBz6+kQcqWw3+U9y9Qs6C8r7J8gKMpBplWwV
         BGiC6uCTfwaYauFsXwrdW39bIAptzoDI61iyW8iEfbeOnApAhgbEDR2FAkRo9gPJ2v/4
         cEFIrZi/hqTODQbxh/nzkM0qtUPfL9WBUhycu/4Ws4AODAaN+lQhezotxdYp4qx4QArD
         V6cPPMeMbx3RGrGvQkZWuFZ9X5DaqKISCBqy3zevbkD/SOy3DjbUx2cD2g3P2v42licL
         3Fxw==
X-Gm-Message-State: AB4q+uGqT5PETXDQQ+zFHSXr0AiBRnVvCWkPDR11bSCEz9Qf8YZ/W9Nb
	jBtpqmVD70VbIDHZvBQAgrb1bKGZSBboBhDVJ0RuEw62TCCVwY46dzT7rQBiSJTYogQ=
X-Gm-Gg: AZFdTZerLyjxQ5SNfMyq1SDogi32HhkhnLTS7V02wBkBt3IQbcEOsBoCKKEy9EJBkYv
	HtFgobz3+kOne1rw+KKPd8ph+VsOOTaYtciXjEz3ZwKJEyHZZhT0E8Cr9XeeJwon8wgREVkxlJS
	EDe8Vu4MZTrY4Y2P8baOEp7buKA4rnToHGvuVN72PVLZurUMhiyDZLIoEiGN28TLdasDtOP6Nzg
	XR34K/GEGPIOe21FMu2hS7KqUetTEBk3Xqzlp4JN8Jmt1MKieZuKd2WnWf+AC8SVs8iI0WYyo/i
	IUDYiNU+ULLbHW1N5e8t5qmJpiHuTlsdVua5LfCLUl4xW7aDIFhMKJ/T72tdhk1hu0IMdij0ey5
	XYSJQo+/8+FsvADxdVnsp2mDRAWP4QmBWBulXkTw8kFQOKT2TnUtOaKm8Xs+69XbJJzSUJbWZQr
	UGXNyKW/KPHGG/79sanV1VDFKG9ee3/7P7dX2zp5QCtAirK5aF44BajhYBe0AedJUHDFRjEVfE3
	yFuLv1gqeltMz83LfgbGbLxCXsqHbMnRQbcATFBq2zTHjCT7aJKsUBmgyypWwLheU5qXdhXiQPL
	8UcGcSpBw1PpUwK73SXK4Xn0+8lhwxgbY6gMLTPiWc+km/WK5hiiuId1OFSifkKUdeGuWHtdM97
	rtdbZdqg5/f86j/O0lg==
X-Received: by 2002:a05:701a:69a1:10b0:1b2:48db:23dd with SMTP id a92af1059eb24-1c9b731b8dcmr28537908c88.16.1798697550139;
        Wed, 30 Dec 2026 22:12:30 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm111740614c88.10.2026.12.30.22.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:12:29 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Mark Harmstone <mark@harmstone.com>, Li Chen <me@linux.beauty>, Dhruva Gole <goledhruva@gmail.com>, Umer Saleem <umer.saleem.lke@gmail.com>
Subject: [PATCH 4/8] btrfs: verify checksums when relocating data with the remap tree
Date: Thu, 31 Dec 2026 03:12:04 -0300
Message-ID: <20261231031202.4-ciro.iriarte+software@gmail.com>
In-Reply-To: <20261231031202.0-ciro.iriarte+software@gmail.com>
References: <20261231031202.0-ciro.iriarte+software@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When a block group is relocated with the remap tree, copy_remapped_data()
reads the data from any mirror and writes it to all mirrors of the
destination. It does not verify the checksums, so if the mirror it reads
is damaged, the damaged blocks replace the good copy too. The next read
of the file returns -EIO, and the data is gone.

With raid1 this can be reproduced by overwriting some blocks of a file on
one device and running a data balance. With the default read policy the
mirror depends on the pid, so not every balance reads the damaged one.
Without the remap tree the same balance repairs the damaged blocks.

A failed read is not retried from another mirror either.

Look up the checksums of the range using the nominal address, which is the
one in the csum tree, and verify the data before writing it. Blocks that
cannot be read or do not match are read again from each mirror in turn.

If there is no good copy, return -EIO, so the balance fails as it does
without the remap tree. Before this change corrupt blocks without a good
copy were moved and the balance reported success. If the block group has
already been flagged as remapped, it stays partially remapped and
read-only, unlike without the remap tree, until the bad file is deleted
and the balance is run again.

Print a warning if blocks had to be read again, as the bad copy is gone
afterwards and scrub cannot find it any more. Checksum mismatches
found here do not update the device corruption counters.

In move_existing_remap() drop the path before copying data and search
again after it, as reading the csum tree may have to search the remap
tree. The entry cannot change because remap_mutex is held. The retries are
done with the mutex and a transaction handle held, like the copy before.
For metadata keep the leaf locked during the copy, as before, so that
writes of tree blocks cannot look up the old address meanwhile.

The damaged source copy is not repaired, as its block group is about to
be freed. Metadata is still copied without verification or retries.

Fixes: bbea42dfb91f ("btrfs: move existing remaps before relocating block group")
Assisted-by: Claude
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 fs/btrfs/relocation.c | 232 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 214 insertions(+), 18 deletions(-)

diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 4d4a2c3..eb3bbaf 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -4122,13 +4122,16 @@ static void reloc_endio(struct btrfs_bio *bbio)
 	bio_put(&bbio->bio);
 }
 
+/*
+ * Read or write @length bytes at logical address @addr.  The data starts
+ * @offset bytes into @pages.  @mirror_num is only used for reads, 0 means any.
+ */
 static int copy_remapped_data_io(struct btrfs_fs_info *fs_info,
 				 struct reloc_io_private *priv,
-				 struct page **pages, u64 addr, u64 length,
-				 blk_opf_t op)
+				 struct page **pages, u64 offset, u64 addr,
+				 u64 length, blk_opf_t op, int mirror_num)
 {
 	struct btrfs_bio *bbio;
-	int i;
 
 	init_completion(&priv->done);
 	refcount_set(&priv->pending_refs, 1);
@@ -4139,13 +4142,14 @@ static int copy_remapped_data_io(struct btrfs_fs_info *fs_info,
 	bbio->bio.bi_iter.bi_sector = (addr >> SECTOR_SHIFT);
 	bbio->is_remap = true;
 
-	i = 0;
 	do {
-		size_t bytes = min_t(u64, length, PAGE_SIZE);
+		struct page *page = pages[offset >> PAGE_SHIFT];
+		const u32 pgoff = offset_in_page(offset);
+		size_t bytes = min_t(u64, length, PAGE_SIZE - pgoff);
 
-		if (bio_add_page(&bbio->bio, pages[i], bytes, 0) < bytes) {
+		if (bio_add_page(&bbio->bio, page, bytes, pgoff) < bytes) {
 			refcount_inc(&priv->pending_refs);
-			btrfs_submit_bbio(bbio, 0);
+			btrfs_submit_bbio(bbio, mirror_num);
 
 			bbio = btrfs_bio_alloc(BIO_MAX_VECS, op,
 					       BTRFS_I(fs_info->btree_inode),
@@ -4155,13 +4159,13 @@ static int copy_remapped_data_io(struct btrfs_fs_info *fs_info,
 			continue;
 		}
 
-		i++;
+		offset += bytes;
 		addr += bytes;
 		length -= bytes;
 	} while (length);
 
 	refcount_inc(&priv->pending_refs);
-	btrfs_submit_bbio(bbio, 0);
+	btrfs_submit_bbio(bbio, mirror_num);
 
 	if (!refcount_dec_and_test(&priv->pending_refs))
 		wait_for_completion_io(&priv->done);
@@ -4169,8 +4173,171 @@ static int copy_remapped_data_io(struct btrfs_fs_info *fs_info,
 	return blk_status_to_errno(READ_ONCE(priv->status));
 }
 
+/*
+ * Check the data in @pages against the checksums of the @nblocks blocks and set
+ * the blocks that do not match in @bad.  Only blocks set in @check are checked.
+ */
+static void check_remapped_data(struct btrfs_fs_info *fs_info,
+				struct page **pages, const u8 *csums,
+				const unsigned long *check, unsigned long *bad,
+				unsigned int nblocks)
+{
+	unsigned int i;
+
+	for_each_set_bit(i, check, nblocks) {
+		const u64 offset = (u64)i << fs_info->sectorsize_bits;
+		u8 csum[BTRFS_CSUM_SIZE];
+		void *kaddr;
+
+		kaddr = kmap_local_page(pages[offset >> PAGE_SHIFT]);
+		btrfs_csum(fs_info->csum_type, kaddr + offset_in_page(offset),
+			   fs_info->sectorsize, csum);
+		kunmap_local(kaddr);
+
+		if (memcmp(csum, csums + i * fs_info->csum_size, fs_info->csum_size))
+			__set_bit(i, bad);
+	}
+}
+
+/*
+ * Read data that is about to be moved, and verify it.
+ *
+ * The copy gets written to all mirrors of the destination, so a bad block that
+ * is not noticed here would replace the good ones.  Blocks that cannot be read
+ * or do not match their checksum are read again from the other mirrors.
+ *
+ * @addr is where the data is now, @csum_addr is its nominal address, which is
+ * the one used in the csum tree.  Must not be called with a path into the remap
+ * tree held, as reading the csum tree may have to search the remap tree.
+ */
+static int read_remapped_data(struct btrfs_fs_info *fs_info,
+			      struct reloc_io_private *priv,
+			      struct page **pages, u64 addr, u64 csum_addr,
+			      u64 length)
+{
+	const unsigned int nblocks = length >> fs_info->sectorsize_bits;
+	struct btrfs_root *csum_root;
+	unsigned long *has_csum = NULL;
+	unsigned long *bad = NULL;
+	unsigned long *check = NULL;
+	u8 *csums = NULL;
+	unsigned int nr_bad;
+	unsigned int first_bad = 0;
+	int num_copies;
+	int ret;
+
+	csum_root = btrfs_csum_root(fs_info, csum_addr);
+	if (unlikely(!csum_root)) {
+		btrfs_err(fs_info, "missing csum root for extent at bytenr %llu",
+			  csum_addr);
+		return -EUCLEAN;
+	}
+
+	has_csum = bitmap_zalloc(nblocks, GFP_NOFS);
+	bad = bitmap_zalloc(nblocks, GFP_NOFS);
+	check = bitmap_zalloc(nblocks, GFP_NOFS);
+	csums = kvcalloc(nblocks, fs_info->csum_size, GFP_NOFS);
+	if (!has_csum || !bad || !check || !csums) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	ret = btrfs_lookup_csums_bitmap(csum_root, NULL, csum_addr,
+					csum_addr + length - 1, csums, has_csum);
+	if (ret < 0)
+		goto out;
+
+	ret = copy_remapped_data_io(fs_info, priv, pages, 0, addr, length,
+				    REQ_OP_READ, 0);
+	if (unlikely(ret == -ENOMEM))
+		goto out;
+	if (ret)
+		bitmap_fill(bad, nblocks);
+	else
+		check_remapped_data(fs_info, pages, csums, has_csum, bad, nblocks);
+
+	nr_bad = bitmap_weight(bad, nblocks);
+	if (nr_bad)
+		first_bad = find_first_bit(bad, nblocks);
+
+	/* With a single copy this still finds out which blocks are bad. */
+	num_copies = btrfs_num_copies(fs_info, addr, length);
+	for (int mirror = 1; mirror <= num_copies; mirror++) {
+		unsigned int i, end;
+
+		if (bitmap_empty(bad, nblocks))
+			break;
+
+		bitmap_copy(check, bad, nblocks);
+		for_each_set_bitrange(i, end, check, nblocks) {
+			const u64 offset = (u64)i << fs_info->sectorsize_bits;
+
+			/* Read all of a bad range at once if that works. */
+			ret = copy_remapped_data_io(fs_info, priv, pages, offset,
+						    addr + offset,
+						    (u64)(end - i) << fs_info->sectorsize_bits,
+						    REQ_OP_READ, mirror);
+			if (unlikely(ret == -ENOMEM))
+				goto out;
+			if (!ret) {
+				bitmap_clear(bad, i, end - i);
+				continue;
+			}
+
+			for (unsigned int j = i; j < end; j++) {
+				const u64 cur = (u64)j << fs_info->sectorsize_bits;
+
+				if (end - i > 1)
+					ret = copy_remapped_data_io(fs_info, priv,
+							pages, cur, addr + cur,
+							fs_info->sectorsize,
+							REQ_OP_READ, mirror);
+				if (unlikely(ret == -ENOMEM))
+					goto out;
+				if (ret)
+					__clear_bit(j, check);
+				else
+					__clear_bit(j, bad);
+			}
+		}
+
+		/* Blocks without a checksum are fine if they could be read. */
+		bitmap_and(check, check, has_csum, nblocks);
+		check_remapped_data(fs_info, pages, csums, check, bad, nblocks);
+	}
+
+	ret = 0;
+	if (unlikely(!bitmap_empty(bad, nblocks))) {
+		const u64 offset = (u64)find_first_bit(bad, nblocks) <<
+				   fs_info->sectorsize_bits;
+
+		btrfs_err_rl(fs_info,
+	"cannot relocate data at logical %llu, no good copy of %u blocks",
+			     csum_addr + offset, bitmap_weight(bad, nblocks));
+		ret = -EIO;
+	} else if (nr_bad) {
+		/* The bad copy is about to be freed, scrub will not see it. */
+		btrfs_warn_rl(fs_info,
+	"relocating data at logical %llu, up to %u blocks had to be read again",
+			      csum_addr + ((u64)first_bad << fs_info->sectorsize_bits),
+			      nr_bad);
+	}
+out:
+	bitmap_free(has_csum);
+	bitmap_free(bad);
+	bitmap_free(check);
+	kvfree(csums);
+
+	return ret;
+}
+
+/*
+ * Copy @length bytes from @old_addr to @new_addr.  For data, @csum_addr is the
+ * nominal address of the extent, which its checksums are stored under.
+ */
 static int copy_remapped_data(struct btrfs_fs_info *fs_info, u64 old_addr,
-			      u64 new_addr, u64 length)
+			      u64 new_addr, u64 length, u64 csum_addr,
+			      bool is_data)
 {
 	int ret;
 	const u64 copy_len = min_t(u64, length, SZ_1M);
@@ -4195,13 +4362,18 @@ static int copy_remapped_data(struct btrfs_fs_info *fs_info, u64 old_addr,
 		/* Limit to one bio. */
 		to_copy = min_t(u64, to_copy, BIO_MAX_VECS << PAGE_SHIFT);
 
-		ret = copy_remapped_data_io(fs_info, &priv, pages, old_addr,
-					    to_copy, REQ_OP_READ);
+		if (is_data)
+			ret = read_remapped_data(fs_info, &priv, pages, old_addr,
+						 csum_addr, to_copy);
+		else
+			ret = copy_remapped_data_io(fs_info, &priv, pages, 0,
+						    old_addr, to_copy,
+						    REQ_OP_READ, 0);
 		if (ret)
 			goto end;
 
-		ret = copy_remapped_data_io(fs_info, &priv, pages, new_addr,
-					    to_copy, REQ_OP_WRITE);
+		ret = copy_remapped_data_io(fs_info, &priv, pages, 0, new_addr,
+					    to_copy, REQ_OP_WRITE, 0);
 		if (ret)
 			goto end;
 
@@ -4210,6 +4382,7 @@ static int copy_remapped_data(struct btrfs_fs_info *fs_info, u64 old_addr,
 
 		old_addr += to_copy;
 		new_addr += to_copy;
+		csum_addr += to_copy;
 		length -= to_copy;
 	} while (true);
 
@@ -4349,12 +4522,17 @@ static int move_existing_remap(struct btrfs_fs_info *fs_info,
 	mutex_lock(&fs_info->remap_mutex);
 	mutex_taken = true;
 
-	/* Find old remap entry. */
+	/*
+	 * Find old remap entry. For metadata keep the leaf locked during the
+	 * copy, so that writes of tree blocks cannot look up the old address
+	 * meanwhile.
+	 */
 	key.objectid = old_addr;
 	key.type = BTRFS_REMAP_KEY;
 	key.offset = length;
 
-	ret = btrfs_search_slot(trans, fs_info->remap_root, &key, path, 0, 1);
+	ret = btrfs_search_slot(is_data ? NULL : trans, fs_info->remap_root, &key,
+				path, 0, !is_data);
 	if (ret == 1) {
 		/*
 		 * Not a problem if the remap entry wasn't found: that means
@@ -4369,7 +4547,15 @@ static int move_existing_remap(struct btrfs_fs_info *fs_info,
 		goto end;
 	}
 
-	ret = copy_remapped_data(fs_info, new_addr, dest_addr, dest_length);
+	/*
+	 * Reading the csum tree may search the remap tree, so drop the path for
+	 * data. The entry cannot change, as we are holding remap_mutex.
+	 */
+	if (is_data)
+		btrfs_release_path(path);
+
+	ret = copy_remapped_data(fs_info, new_addr, dest_addr, dest_length,
+				 old_addr, is_data);
 	if (unlikely(ret)) {
 		btrfs_release_path(path);
 		/* The remap tree has not been changed yet, no need to abort. */
@@ -4377,6 +4563,16 @@ static int move_existing_remap(struct btrfs_fs_info *fs_info,
 		goto end;
 	}
 
+	if (is_data) {
+		ret = btrfs_search_slot(trans, fs_info->remap_root, &key, path, 0, 1);
+		if (unlikely(ret)) {
+			btrfs_release_path(path);
+			if (ret == 1)
+				ret = -ENOENT;
+			goto end;
+		}
+	}
+
 	/* Change data of old remap entry. */
 	leaf = path->nodes[0];
 	remap_ptr = btrfs_item_ptr(leaf, path->slots[0], struct btrfs_remap_item);
@@ -5199,7 +5395,7 @@ static int do_remap_reloc_trans(struct btrfs_fs_info *fs_info,
 	 * The remap tree has not been changed for this range yet, so there is no
 	 * need to abort the transaction if the copy fails.
 	 */
-	ret = copy_remapped_data(fs_info, start, new_addr, length);
+	ret = copy_remapped_data(fs_info, start, new_addr, length, start, is_data);
 	if (unlikely(ret))
 		goto fail;
 
-- 
2.55.0

