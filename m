Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278879;
	b=kxhxTRVh5quOCoTgs8ofscjZ4NBeUhZ+0sZjrHjydHhg8A8Mo64/tL0Lrab9LFl+B2Zs
	 5Ow2kp2KbriUaxFOQTjhyIONhLefOHUPvL0Cl4bqtrAe/1mcwpCDT1y/F3sVD2EamfjEG
	 9gaThnfes6gQxpxIARrii5ejqNZGT2v24bITDJmxz1j1QD7pyk0VhOPBwQo89GC8SrtgV
	 WGKFx4OGpsQ4iYdsWVegBA9lpSrKTH3/1gL25KUqu7z0fRoq7Wv3qAGRF8DQAU5gaavsd
	 skSOJB6FNNheva1RumlzCCDTo/bMnTEMKKRojD27SBHD3JymFKcUHEusLyBAwUK5c+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278879;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PQkxhpVtLeapIR5d/dedQif+rlgcUzu2W++254B0wb8=;
	b=dFXMbOUV09M79HKrIEgpgmVyASq8bbJtZwQ5lTnZbOFM9E5ATh2BqLLiYipCLt0IKBxH
	 iufdeexH1cvMn8/Sn82oHy6Fygz9TlDNw6tYwpHGcory0ZbOpOOseLdmkdGf4STnmsHgl
	 ehBUg/sy9bNNxQNdNrl22h4L+WIkdi9MbfKXsMopXjfNr0JIYYOl4pH6lEkm6mwvXZIWU
	 hbQKuZdcqtsmAwtld+cohUnNhVFD0iivYW4RwrvL/lab9Mt4fbtLArs9y4Cw8fL/ZSca8
	 0JlsKZw8EHsrcOiR8g6z15uFW/zUkJDvWJuUIB+0+vGBcaOHQsmIRD4apbNs3L/iLdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JylAyaLo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B32606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 20:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JylAyaLo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A234F1F01564
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 20:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278879;
	bh=PQkxhpVtLeapIR5d/dedQif+rlgcUzu2W++254B0wb8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=JylAyaLo7/CNNM9Soivl0mPfI0mdqFOn5ds21m077uuVg+8+Kw2mp9gCdvLy+kvtj
	 FllG5kskhgYdtyAhE/6Z4UU9gHMKNxQ5xQ5KqkJ86pjjcoSuFEsq3M6U8ggWFFDXNs
	 978xbYjQZc6VXhxDffhR4fPIY10fW3G2vCHB5DcRweNC/2q/RK+d7K/n1ZWjL0LHsw
	 gB5w4emcZMyodjqUxGspNM5SpTx3bjsy6kZqR8Pi6zy6gzJZtKp1IA422q7F3/QMKj
	 L+uGmEqbgadt+DoUsXl6PT6TdCpAGL0klUuqot94e1gVN/bTJ6sFsf/1PjhHpKVEu+
	 +F1liOQPHjl9w==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: clear eb writeback flag before writeback tag in the buffer_tree
Date: Mon, 14 Dec 2026 20:07:53 +0000
Message-ID: <d9dc7f323f4f02f03c693bd79afb8f58ef0ef4dd.1797278749.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <f72d442b1dbd12dbeed6ec51873b1fbe6b77e201.1797276428.git.fdmanana@suse.com>
References: <f72d442b1dbd12dbeed6ec51873b1fbe6b77e201.1797276428.git.fdmanana@suse.com>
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

From: Filipe Manana <fdmanana@suse.com>

We have the following race:

  Task A (fs_info->endio_meta_workers)       Task B (close_ctree)
  ---------------------------                --------------------
  end_bbio_meta_write()
    for each folio in eb:
      btrfs_meta_folio_clear_writeback()
    buffer_tree_clear_mark(eb,
      PAGECACHE_TAG_WRITEBACK)
                                             btrfs_commit_super()
                                               btrfs_commit_transaction()
                                                 btrfs_btree_wait_writeback_range()
                                                   -> PAGECACHE_TAG_WRITEBACK is
                                                      clear, misses eb
                                             invalidate_and_check_btree_folios()
                                               invalidate_inode_pages2()
                                                 folio_wait_writeback() -> no-op
                                                 try_release_extent_buffer()
                                                   -> EXTENT_BUFFER_WRITEBACK is
                                                      still set, returns 0 (-EBUSY)
                                               xa_for_each(&fs_info->buffer_tree)
                                                 -> extent_buffer_under_io(eb) is
                                                    true -> btrfs_warn() and
                                                    WARN_ON_ONCE()
    clear_and_wake_up_bit(
      EXTENT_BUFFER_WRITEBACK, &eb->bflags)

Fix this by chaning end_bbio_meta_write() to clear EXTENT_BUFFER_WRITEBACK
from the eb right before clearing PAGECACHE_TAG_WRITEBACK from buffer_tree
and do both operations while holding the fs_info->buffer_tree lock.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261213062324.3679300-1-cucdylandeng@gmail.com/
Fixes: 4bc0a3cb75c2 ("btrfs: set DIRTY and WRITEBACK tags on the buffer_tree")
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---

V2: Add Fixes tag and address performance problems leading to lock
    contention due to doing the wakeup while holding the xarray's
    spinlock and extending the window with IRQs disabled (Sashiko).

 fs/btrfs/extent_io.c | 37 +++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 47b7d80b880e..37ef5aa3d78e 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -2389,6 +2389,9 @@ static struct extent_buffer *find_extent_buffer_nolock(
 static void end_bbio_meta_write(struct btrfs_bio *bbio)
 {
 	struct extent_buffer *eb = bbio->private;
+	struct btrfs_fs_info *fs_info = eb->fs_info;
+	XA_STATE(xas, &fs_info->buffer_tree, eb->start >> fs_info->nodesize_bits);
+	unsigned long flags;
 
 	if (bbio->bio.bi_status != BLK_STS_OK)
 		set_btree_ioerr(eb);
@@ -2401,8 +2404,38 @@ static void end_bbio_meta_write(struct btrfs_bio *bbio)
 	for (int i = 0; i < num_extent_folios(eb); i++)
 		btrfs_meta_folio_clear_writeback(eb->folios[i], eb);
 
-	buffer_tree_clear_mark(eb, PAGECACHE_TAG_WRITEBACK);
-	clear_and_wake_up_bit(EXTENT_BUFFER_WRITEBACK, &eb->bflags);
+	/*
+	 * Clear EXTENT_BUFFER_WRITEBACK before PAGECACHE_TAG_WRITEBACK while
+	 * holding the buffer_tree lock:
+	 *
+	 * 1) btrfs_btree_wait_writeback_range() scans buffer_tree by
+	 *    PAGECACHE_TAG_WRITEBACK under RCU. Clearing the flag (with
+	 *    smp_mb__after_atomic()) before clearing the xarray mark ensures a
+	 *    waiter that misses @eb in buffer_tree always sees
+	 *    EXTENT_BUFFER_WRITEBACK already cleared.
+	 *
+	 * 2) Holding the xarray lock prevents release_extent_buffer() from
+	 *    erasing @eb and prevents lock_extent_buffer_for_io() from setting
+	 *    PAGECACHE_TAG_WRITEBACK for a new writeback before we clear the
+	 *    old mark.
+	 *
+	 * 3) Do wake_up_bit() after dropping the xarray lock to avoid extending
+	 *    the time with IRQs disabled and nesting waitqueue/scheduler locks
+	 *    inside the buffer_tree's lock. Wrap in rcu_read_lock() so that @eb
+	 *    (freed via call_rcu() in release_extent_buffer()) cannot be freed
+	 *    and reused before wake_up_bit() finishes.
+	 */
+	rcu_read_lock();
+	xas_lock_irqsave(&xas, flags);
+	xas_load(&xas);
+	clear_bit_unlock(EXTENT_BUFFER_WRITEBACK, &eb->bflags);
+	smp_mb__after_atomic();
+	xas_clear_mark(&xas, PAGECACHE_TAG_WRITEBACK);
+	xas_unlock_irqrestore(&xas, flags);
+
+	wake_up_bit(&eb->bflags, EXTENT_BUFFER_WRITEBACK);
+	rcu_read_unlock();
+
 	bio_put(&bbio->bio);
 }
 
-- 
2.53.0

