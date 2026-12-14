Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220255;
	b=n25/jpPJ9YoUUW1wYLMxINNk9NsKUod0xCj8WC5wrzQg38HEKCnlGRHfzAYp8az+6xtM
	 /FER8Cn4G+BHhNAbiYW8faePT1wuo2+ymdpfdqXWBo4QxUufOqSirArFhzJCaGorwsLt7
	 tKJH2iYxzR8SB2HbfLVEh37uCK1+pTMnAJJVY/jy6h/fJnkZ6uhkh9BWkPrbJzWSbIcMb
	 nS4PCrkitlYNd4J6db6pCd5y2aHUX9fNux0M07P0t4e8rr5xl2kBe0FyYdXZyrpEO9RrX
	 LoCgXOcX1v+kXWikE89jGq6QG/cfpCzDmVQ+xObPQGIOTUgCSmmFz+uMX85u/GupT8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220255;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:
	 X-Spam-Level;
	bh=LIA5JAmGQSAh87GPV14BwIrKtK+ZnhQcPysRX+MgtFU=;
	b=fFo7AO5UjaKoKjnJGWNLC0ezjOX0xhMqrxDbwWd068b9ni1DW7/TqWN2JYu4S8wE6b7l
	 lxFXgp2FKnxHPDMTk5Xk3A6UfpJLi60yuZp9UPMGqZpXF+IOxc5LxWE5orQBJM+NM23pD
	 A/ky5J84I+pGBgG/BMorZaoc35aitJnuwPXCglfsdrHxUAYQtlk7/PPt2IL0vLNUPHr44
	 nP1Oc8SP/IsuARxzq2CeF2dqgOO+UPGCPdnratQ9j17POTHqpmteaRU77UETk8ZPkRWp/
	 +hI7jCwPb4xmjZdgkKjbmYN6as95Yz+ER/oYnNE99jCPD86GHt+kmvrGHOsKsztCngw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZhF18JAd;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZhF18JAd;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF3E606A327
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 03:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF3E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZhF18JAd;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ZhF18JAd
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 01697227A6
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 03:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797220246; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=LIA5JAmGQSAh87GPV14BwIrKtK+ZnhQcPysRX+MgtFU=;
	b=ZhF18JAdD9kv1ZeX4RpvXPhAL+kgw0JfDc5KmXPVgDDtMKLoQmBoEiAWG8STDMdMCEbKaI
	DUX3lA82Gi2D+z9gvOSUu3z9bQfkGgKBK3ioC5A+x1idpNewrV9O6ldqxImi955uFnQ2X4
	5H4avB6sySP6ODRakK2gwxEXDdinnIk=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797220246; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=LIA5JAmGQSAh87GPV14BwIrKtK+ZnhQcPysRX+MgtFU=;
	b=ZhF18JAdD9kv1ZeX4RpvXPhAL+kgw0JfDc5KmXPVgDDtMKLoQmBoEiAWG8STDMdMCEbKaI
	DUX3lA82Gi2D+z9gvOSUu3z9bQfkGgKBK3ioC5A+x1idpNewrV9O6ldqxImi955uFnQ2X4
	5H4avB6sySP6ODRakK2gwxEXDdinnIk=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B95801344F
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 03:50:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Q5PpBZRnH2v/DAAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 03:50:44 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v8 0/6] btrfs: delay compression to bbio submission time
Date: Mon, 14 Dec 2026 14:20:05 +1030
Message-ID: <cover.1797220143.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

[CHANGELOG]
v8:
- Rebased to the lateset for-next
  Some minor conflicts due to recent ordered extent changes

- Fix a missing lockdep acquire for the parent OE
  Where we didn't call btrfs_lockdep_acquire() for the parent OE.

- Only account the parent OE for ordered_bytes
  To avoid double accounting.
  Although I think this should not be a huge problem.

- Add small comments to address the false alerts from older Sashiko
  Although I believe the older comments are not completely false alerts,
  as at that time we indeed had some problems racing between OE and
  incoming buffered writes.

v7:
- Fix the error handling of run_delalloc_delayed()
  Again exposed by Sashiko and looks correct.

  Where other delalloc functions all lock the whole range, then alloc
  EM/OEs with extent locked.
  And the error handling is already assuming the full range has extent
  lock held.

  Follow the common behavior by locking the whole range first.

v6:
- Fix a bitmap race which is not protected
  This is reported by Sashiko and looks correct.

  There can be multiple bios submitted for the same delayed OE.
  Thus the child_cleanup_bitmap needs to be protected from races.

  Re-use btrfs_inode::ordered_tree_lock to prevent race.

- Release qgroup reserved space on error path

- Release EXTENT_DELALLOC_NEW and EXTENT_DEFRAG flags on error path

- Call btrfs_drop_extent_map_range() during error handling
  The point here is even if we failed to create the real child EM, there
  is still a delayed EM created at run_delalloc_delayed().

  Since the parent OE cleanup will not cover the error range, we also
  need to drop the delayed EM.

- Drop a duplicated xmpchg() call
  btrfs_bio_end_io() is already doing it for us.

The remaining comments from Sashiko are incorrect:

- Double metadata delalloc releaseing
  The out_free_reserve tag of try_submit_compressed() is only reached
  when an error happens before an OE created.
  So there is no child OE to do the cleanup. Furthermore
  btrfs_removed_ordered_extent() won't release metadata on delayed
  parent OE.

  Thus the situation mentioned in the review is incorrect.

- Data space leak
  The data space is already converted from bytes_may_use to
  bytes_reserved at a succesful btrfs_reserve_extent().

  And later on error path btrfs_free_reserved_extent() will decrease
  bytes_reserved.
  Furthermore no parent OE will cleanup the range, so there is no
  leak on data reserved space.

  Although the io tree bits (EXTENT_DELALLOC_NEW and EXTENT_DEFRAG) is
  still leaking.

v5:
- Fix an error handling path when compression writes failed after reserved
  data extents
  The current fallback behavior is different than the old async path,
  and can lead to reserved space inbalance.

  Follow the old async behavior that if an error is hit after reserved
  a data extent, error out without falling back to uncompressed writes.

- Fix an error handling path that both parent and failed child OEs are
  doing the same cleanup twice
  If a delayed child OE range hits some critical error without creating
  an OE, e.g. failed to allocate the child OE itself, the child OE range
  will be cleaned up.

  But later parent OE will also cleanup any range that has no child OE,
  it will clean the range again.

  Fix it by changing the btrfs_ordered_extent::child_bitmap to
  child_cleanup bitmap, which is initialized to all 1 when allocating
  the OE, then cleared when:
  * A new child OE is added
  * A child OE range is already cleaned up
    In either try_submit_compressed() or
    submit_one_uncompressed_range().

  So that the parent OE cleanup will skip any range that is covered by
  an child OE or already cleaned up.

- Fix reserved metadata space leak in child OE error path
  If the child OE range failed to allocate an OE, the reserved metadata
  space is not released, thus will require manual cleanup.

- Fix a lockdep warning where the aquire and release is not paired

- Mark the mapping as error when end_bbio_delayed() hit an error
  To follow end_bbio_data_write().

v4 RESEND:
- Fix a conflict due to some rewording in for-next
  Which prevents Sashiko to review the series.

v4:
- Fix a possible write path deadlock during reclaim
  The delayed_bio_private structure is allocated during writeback, it
  needs GFP_NOFS to avoid deadlock.

- Use a dedicated workqueue for WQ_MEM_RECLAIM ability

v3:
- Various fixes to error handling
  Mostly reported by LLM.

- Use delayed bbios' pending_io to tracking child bbios
  Which reduces the structure size of delayed_bio_private.

- Extra full sync requirement for delayed writes
  To avoid fast sync path to grab a delayed OE, which has no reliable
  on-disk bytenr.

v2:
- Rebased to the latest for-next branch
  Several minor conflicts:
  * The removal of folio ordered flag
  * The refactor of btrfs_mod_oustanding_extents()

- Fix a random failure in btrfs/260
  It turns out that the original filemap_flush() only triggers writeback
  of dirty pages, but since our new compression happens after the bios
  are submitted, there can be a race between inode->defrag_compression
  clearing and compression path reading inode->defrag_compression.

  This can cause btrfs to use the mount option other than the specified
  defrag compression algo to do the compression.

  Fix it by using filemap_write_and_wait_range(), which also avoids the
  quirky double flush behavior.
  
- Fix a use-after-free bug where bio->bi_status is accessed after
  bio_put()

- Remove a mapping_set_error() call when try_submit_compressed() failed
  As we still have uncompressed fallback, we should not set the mapping
  as error.

- Drop all allocated OEs along with the extent maps when
  run_delalloc_delayed() failed
  
- Slightly reword the cover letter

PoC->v1:
- Fix the ordered extent leak caused by incorrect ref count of child OEs
- Fix the reserved space leakage in ranges without a real OE
- Fix the hang caused by incorrect extent lock/unlock pair
  All exposed by fsstress runs

- Fix the OE range check in btrfs_wait_ordered_extents() that affects
  snapshot creation
  All exposed by fstests runs


Qu Wenruo (6):
  btrfs: add delayed ordered extent support
  btrfs: add skeleton for delayed btrfs bio
  btrfs: introduce the skeleton of delayed bbio endio function
  btrfs: introduce compression for delayed bbio
  btrfs: implement uncompressed fallback for delayed bbio
  btrfs: enable experimental delayed compression support

 fs/btrfs/bio.c          |   1 +
 fs/btrfs/bio.h          |   7 +
 fs/btrfs/btrfs_inode.h  |   3 +
 fs/btrfs/defrag.c       |  27 +-
 fs/btrfs/disk-io.c      |   8 +-
 fs/btrfs/extent_io.c    |  36 ++-
 fs/btrfs/extent_map.h   |   9 +-
 fs/btrfs/fs.h           |   5 +
 fs/btrfs/inode.c        | 607 +++++++++++++++++++++++++++++++++++++++-
 fs/btrfs/ordered-data.c | 180 +++++++++---
 fs/btrfs/ordered-data.h |  28 ++
 11 files changed, 853 insertions(+), 58 deletions(-)

-- 
2.56.1

