Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797755331;
	b=USzjJlJpoGgzFsNdy9y34HgWt0Z3fjw1p38IJg7y918AqxTmdEVcxLe6cexOrxENtIpn
	 1287U9J+RA6B3h710CRmeZJNPXYAzZbLhzpqXY4SMAkuA2H2Mp28oEdOvr++DbEaBOE0w
	 nEKDj2rvnRs2fhyYSUlkcHJ92jw6mSeoLVLcA4e/Cvi2Ju5ARiSNtojl0HAgxfgfOUcVI
	 qyGMWj3y4waxn5ppthaZIxRzWZ15Y3C8SijXPH5ImCEYaJNgw4MxMwLeeFEBdJI6HvF6P
	 BrvbHmBK98rvjS7lB7nHgvMum3kL0ahLCNYgl8X2TAWiwyc4YWsdE4/Cu+uGSDeeoew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755331;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gbL6n6qe+C3YsIsGmdD3hHMp+6WJzawPRk/WJTVfNqk=;
	b=bUb9JV4nogc9nrdRh0o6rInoIGk+dTUDqVZk84YP4ALl1f07UWYjMD4Egi1XRM2mCpSI
	 tjMqroA9dDfiMeTA2VkPQjMVQgR62I5T/XAON6pjHdJb5RFPec0Xt6OFmbKYXa1HFuYP2
	 +xpOfbXHY82E+OWefX+KOR59sbbpishdqaR0/QTzP+i5LUB/2J/R4fnJkbgkJ9nk313a3
	 U7PepCM7CuaHpxEMP/Y551FRVB4udGcAQcU1P/mRU/XH2ZKfxn3cfxkbBDcJGrgTJlY/L
	 szp44MLIgunpf2TuEBtPX2cir1M4GIEcMBS4h9SzyR/FJeb6k2HOrkxkjZvWL5tbOfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIVZNXsg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2850606A33A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 08:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIVZNXsg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797755330;
	b=O4mnK5CU7fqdxhyhIsnEj3ahjcIbpH1Kr+jwElLNEjuCCkvyg2MsE5Kupwe3MbC3TrbF
	 QdHfwo9fOKXqgX/sxf29K7pX9Vvdskc0/JmLqpxKKXtVwgCX3TtvZ7rkB3w710pvQLKKA
	 OUnhGh036715zj+pCJJ5FZClWdhaAxpvfRiceqBFqeYARS1RhQIVcz5zdgw8Bwd0nqPTa
	 V/ygIqsq3Rc9RY6x6ug2k+STFMEO9QhWjSWkukutEfHFc+yuCOll8BSgCSEpVxHb4Obv3
	 k6CXcju73XAxZDizitaH1feIiickgrPBRSMnzpCdHtPDGp5+OP/Wvu0VZZhyoK03EGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797755330;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gbL6n6qe+C3YsIsGmdD3hHMp+6WJzawPRk/WJTVfNqk=;
	b=mkZPBR4Y1A8Fe4RQeWNnSSX/a8QyO9i1S+pdWtryPLkr5OqkPtO29Ryjok4jtyPE568I
	 IbnBpHYkHoBRC6A0DFKxH7eo7nw3loe5yx3w32UZnCh6M4rrVsldgOTmWCtuluS4HzxNC
	 naaiAMTXSrm0/8R/V78/AauipCuuET3g/l1ej97o9lYJ4PRhJyEwsdwjfSx0CX2Q6fgm0
	 aBG6TvPZHETLEqAymvPTdyEsNJecNKuHeHIN5+nfJlYJyG/e4O9LhCoDr3JUOy8Tpksm7
	 /aV4eegKyhO3ukpVcQ03YFa++2yclTerpqI9oz9xWbmzfBlC0e205onpnsR4uWCdMnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A4C81F000DC;
	Sun, 20 Dec 2026 08:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797755330;
	bh=gbL6n6qe+C3YsIsGmdD3hHMp+6WJzawPRk/WJTVfNqk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fIVZNXsgiSMeIPvING2lMH+/8k4LrsyEpBmHAzoAPX8cz7/JD6AwtkILKSoobgB7U
	 XXlXXqER10bru2BEkktE8dgubctOTAMoIGcv6jRTb2fLxaCvisQdPXIm8YxI6JuK1n
	 yQgflc40FCga5wTCiw9a8NZqz7LqsQIn3q6sLE5kYFvuEB43YsDyA8zawKvRSYt9WC
	 woEoXGA2ydiX+xk2tpQmISK9l4a92F5Vu3NuJYvk3GmLLnOBmCs6rJkdI7mSlEPvxE
	 qi/Co8apJeHAjz/MAiYoUIPqFd7bBEpr+JO1EwoM/SZovymzfaAZgb5diEFMJfRQHC
	 tMeD0IOGY2QRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A6B6055BAC;
	Sun, 20 Dec 2026 08:28:49 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:25:51 +0100
Subject: [PATCH 3/4] btrfs: defrag: skip readahead until the first page
 cache gap
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-perf-btrfs-defrag-series-v1-3-bfb7b5e7c95e@gmail.com>
References: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
In-Reply-To: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797755328; l=4267;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=gLl9pvsVD2pSXqWZBdqOI3PaieldRPK6mt/ZPzoFbBI=;
 b=cXHXYHLuWKubCJ69bzCsnav2aw2noSRCy5+4ZYowzvzDDUy6YsOMyuyKVRxOb+0tMhcvvLx5L
 eCidOuTFPWLAV7NYGXGAZBxaHUUcp24zO67mgHstBfgwCQUwQjvyoNZ
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

Defrag requests readahead for every target. When the file is cached
we repeatedly walk the same folios because the readahead window can
be much larger than the 256 KiB cluster.

Check the target and one page beyond it for a gap in the page cache
before starting readahead. Probe each page index independently so
that an unaligned target can start or end inside a large folio.
Only test for presence. We still verify the folios when preparing
the range.

After the first gap, keep issuing readahead for every target. A
cached target may be the result of earlier readahead, and advancing
the window here lets us read ahead while processing that target.
Keep this decision local to the defrag call. Leave autodefrag alone
as it can process a single stream in several batches.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/btrfs/defrag.c | 59 +++++++++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 49 insertions(+), 10 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index 87aa7b1d36b907..cf59dd23344b33 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -1227,8 +1227,45 @@ static int defrag_one_range(struct btrfs_inode *inode, u64 start, u32 len,
 	return ret;
 }
 
+struct defrag_ra {
+	struct file_ra_state *ra;
+	bool check_cache;
+};
+
+static void defrag_readahead(struct address_space *mapping, struct defrag_ra *state,
+			     u64 start, u32 len)
+{
+	const pgoff_t index = start >> PAGE_SHIFT;
+	const unsigned long nr_pages = ((start + len - 1) >> PAGE_SHIFT) - index + 1;
+
+	if (state->check_cache) {
+		unsigned long i;
+
+		/*
+		 * Check one page past the target so we can start readahead
+		 * before reaching a gap. This is only a hint, as we still
+		 * check each folio when preparing the range.
+		 */
+		for (i = 0; i <= nr_pages; i++) {
+			void *entry = xa_load(&mapping->i_pages, index + i);
+
+			if (!entry || xa_is_value(entry))
+				break;
+		}
+		if (i > nr_pages)
+			return;
+
+		/*
+		 * Once we start reading, even a fully cached target can
+		 * advance the readahead window for the following targets.
+		 */
+		state->check_cache = false;
+	}
+	page_cache_sync_readahead(mapping, state->ra, NULL, index, nr_pages);
+}
+
 static int defrag_one_cluster(struct btrfs_inode *inode,
-			      struct file_ra_state *ra,
+			      struct defrag_ra *state,
 			      u64 start, u32 len, u32 extent_thresh,
 			      u64 newer_than, bool do_compress,
 			      unsigned long *sectors_defragged,
@@ -1269,10 +1306,7 @@ static int defrag_one_cluster(struct btrfs_inode *inode,
 		if (entry->start + range_len <= *last_scanned_ret)
 			continue;
 
-		page_cache_sync_readahead(inode->vfs_inode.i_mapping,
-				ra, NULL, entry->start >> PAGE_SHIFT,
-				((entry->start + range_len - 1) >> PAGE_SHIFT) -
-				(entry->start >> PAGE_SHIFT) + 1);
+		defrag_readahead(inode->vfs_inode.i_mapping, state, entry->start, range_len);
 		/*
 		 * Here we may not defrag any range if holes are punched before
 		 * we locked the pages.
@@ -1317,6 +1351,11 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
 {
 	struct btrfs_fs_info *fs_info = inode->root->fs_info;
 	unsigned long sectors_defragged = 0;
+	struct defrag_ra state = {
+		.ra = ra,
+		/* Autodefrag can resume an existing stream across batches. */
+		.check_cache = max_to_defrag == 0,
+	};
 	u64 isize = i_size_read(&inode->vfs_inode);
 	u64 cur;
 	u64 last_byte;
@@ -1409,11 +1448,11 @@ int btrfs_defrag_file(struct btrfs_inode *inode, struct file_ra_state *ra,
 			inode->defrag_compress = compress_type;
 			inode->defrag_compress_level = compress_level;
 		}
-		ret = defrag_one_cluster(inode, ra, cur,
-				cluster_end + 1 - cur, extent_thresh,
-				newer_than, do_compress || no_compress,
-				&sectors_defragged,
-				max_to_defrag, &last_scanned);
+		ret = defrag_one_cluster(inode, &state, cur,
+					 cluster_end + 1 - cur, extent_thresh,
+					 newer_than, do_compress || no_compress,
+					 &sectors_defragged,
+					 max_to_defrag, &last_scanned);
 
 		if (sectors_defragged > prev_sectors_defragged)
 			balance_dirty_pages_ratelimited(inode->vfs_inode.i_mapping);

-- 
2.56.1


