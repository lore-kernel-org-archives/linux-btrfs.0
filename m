Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712054;
	b=mLiwwBB11BjO+xoxKvjZ6jpOGFWT43huNP9dzchRjqgYlrezrj6i0j3S4l5ushAYBb2b
	 CdWB2VWszGBWW98iKTb3DKLnLYsC7nIUXrgguJG/H3J2wqAZXM54avOFyLg2Ib37O2ZMg
	 gvhoacYVg8/69F73zGJ5UlXcNmxil6Rw3O366iIqEkSr+h9loT7GzRT7Iqv8/+95ZjRpm
	 biUQ4O5REdKPplHIJ6HQIbIC3hXVnKP6jhcI2l4x8ahDdqJjZWMUc+YU3OpVD93xfRGt3
	 cSyQfMDQ7H/1QBgZQ/UY09u785YCeJafC/MO9F+jpKgPsEqpOuretgWQatkzeLVetYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4FBGKR9fYEFgbEAtMypeoGnD6ztBWRkI3GOh501R4q4=;
	b=Mefv3iaGI+RrqnJ/pcb9sLPgALCa00Unh7NtgWi6Fc88Y1MfOMakehsxwAlkQOUbQWwg
	 VUT7AJpn/yOMkXww6WUg0kABbaH87msDgcfUMYCT+NgFVliz7Fo+XIUJommo6WuGCYkLw
	 bATBjeFQ04o09v7nRqGWLKCpcNTAssN7HsMnmfgIdczST6pQsk7hP0cpe3AEH34gu/5Rv
	 mwf8mRsdkIDt5uW6+bPY3TW5DeEqpdGahC3moa6tE04t2KA/PSyPkNWL+nVQ4ryD3/dAt
	 LzGkA2fooQJ2iWXUSjX6chdyhZAPWFxNwwMKb0qFZy+71RNFLd4AmcSue7l67lHeTaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np8ibwD8;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6911606A684
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 10:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6911606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np8ibwD8
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-865be8e64d5so5137951a34.0
        for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 02:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798712053; x=1799316853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FBGKR9fYEFgbEAtMypeoGnD6ztBWRkI3GOh501R4q4=;
        b=np8ibwD8HnCaFeXibtWQ303mU3yrdGGVIt1+ddnaZw9XFH2Rgaxm392Cl6yrd0iJEC
         aanXPyCcJat7L843jx2Dm5HH/SWrlpXvFp5/v441HuhZ8SOs8oQIYcF0OBZ+s+6C2wlo
         lrwF/YBC5RpMJywngO6X6+SPA6NVWWOYrZ32bGsAJIzzICqBfpYh9sXjSUJq4yjjZNWo
         Vyl8P8Qqu0JR6+D6XkeHRjHeNKFrnXdhxGOQca8EfZ9XC8Z0eZBmoHZopA7UJRtJLP2G
         TL8D8cLuMzm2tbbje76LwwB1lFI0X4xTij11zYicCWiQpMhY1jjAm+EEa+QskVjftGfM
         0xdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712053; x=1799316853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4FBGKR9fYEFgbEAtMypeoGnD6ztBWRkI3GOh501R4q4=;
        b=h3HXGFwiSlJmIygUgamAJE+X4oLVD6mSs4gL8ZUZwTw9oG56FvuGoYAIqjeGXJq/fJ
         4MzHrdoOwf0vDqdCC6ZnG0JtJ50e5ap78iuy5o9QNGyK1g1V6SjrbskAXSvlkyOzpqsf
         Pvwz12XfWHvR8vGwgPCjiiC/SiKaO6W9TbBDHxBsVu1sX4fWDwVN05rCY1z9EBiWHlj+
         rU+DctryreLbgHW+4M89zKQKshVXt1G/aMcpEeJA3QASRd1T9wJeZzMnD9OUQnCn/3vp
         WmuPorJco4kb30mp1k7c2soYfmeydKWtrPFvKmUIzMQ5iME77ItHzfnuUZv9UQ5WF2Ou
         xHPQ==
X-Gm-Message-State: AB4q+uEWIQAJYNB5d7pSpsOgA9ApUrZEhG7PS5QGba/5jLhpU5O5Hpnt
	2xzvq7L5gzZJ+pjVXIHf4U7Xxux8fQUUqgi+LcqIqhKi4noL6KUWrwNVYgG5Aaz9DuuUrw==
X-Gm-Gg: AZFdTZfcdCtXm/KYra7rQKgD0Sh3VLiovF5Pqma6S1pxDyK4CrX2QnyqNxanzmEyKIV
	7aPU311aUy/uNBQPojMYvHOMYkVsKudIjY2qyPi0BPjxkrdn7sN0leDwxnD8GoH40YULiYZ4N/N
	OZluO4G+c0TXvFa/5ZmkHCqczcNf8izW+9IW+7vq/0kd91KQDfW2XSiHVaVU6cANm8g40S3gkMY
	IInzsOP7LXEufztkV0S04b6ePiTBq52gZekotk7XyhAinD9dmVduXJexz6toIx8hC5Os/IpZFls
	Wr/ojQzsJg2xx5iBZ5g3Zkk896J+8t7DtGtDF9DJsAOEkBqXVCycxCeQ6yKwtnaH99qhLdH3zFY
	99+Zd4UTUp4MJV/umNgCCvuMMHIojQU9KXpRdd91z6vY9eeVeYkCa1rpiU+mZrhiGerPMHGDb7c
	YFziNn47wpoOy/XAJ/oEFOR8MQPGpepkHq/b56eUm37DspjNpabt9Hp2g5RxdCfRHwRfpIsDcLj
	xT97CNLzChBI+u+rW1qk6PoulzP4gYM8hduiaPoaM7DgtTRLUMwNsUBjEuStJhPztOUuDaNfgec
	h3Y72C94B23KmYb6DIcEnpsYEABZAj1AuMrSMLA/Cz32UZuDG0K1SuNO6RLUFQlS2oJxc1KjL70
	eyjKqd9c/H23mnsA=
X-Received: by 2002:a05:6820:4dee:b0:72f:bb26:420e with SMTP id 006d021491bc7-73ac49a2022mr20992740eaf.23.1798712052576;
        Thu, 31 Dec 2026 02:14:12 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e6f57sm27603264eaf.6.2026.12.31.02.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:14:12 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	mason@kernel.org,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	boris@bur.io,
	hch@lst.de,
	josef@toxicpanda.com,
	illofspeed@gmail.com,
	mc@raidlab.org,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] btrfs: zoned: do not commit a tree block that was never written
Date: Thu, 31 Dec 2026 10:13:29 +0000
Message-ID: <20261231101330.3556192-3-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231101330.3556192-1-gdgaidarov+lkml@gmail.com>
References: <20261231101330.3556192-1-gdgaidarov+lkml@gmail.com>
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

btree_writepages() skips a tree block that is behind the write pointer of
its block group, because somebody else may be writing it already. But if the
block is still dirty, nobody has written it, and nobody ever can. The commit
succeeds nevertheless, and the super block points to a block that is not on
disk. This is how "btrfs: zoned: drop freed tree blocks when removing a
block group" could lose the filesystem without any error.

Return -EIO for such a block if it is a data integrity write. A transaction
commit then aborts before it writes the super block, and the filesystem can
still be mounted. An fsync commits the transaction instead of writing the
log.

Without the patch named above, a balance after some fsyncs now fails like
this. That happened in 18 of 24 runs, and all 24 filesystems could be mounted
afterwards, with all files:

  zoned: dirty tree block 2684370944 is behind the write pointer 2684502016 of block group 2684354560
  Transaction 31 aborted (-EIO)

This can not hit a block that somebody else writes: the write pointer moves
past a block only after its dirty flag was cleared, both with
fs_info->zoned_meta_io_lock held. Freed blocks do not matter, nothing points
to them.

flush_active_meta_bg() can skip such a block, too. The walk after it in
btree_writepages() finds it again: in the 18 runs both reported the same block.

Fixes: 13bb483d32ab ("btrfs: zoned: activate metadata block group on write time")
CC: stable@vger.kernel.org # 6.12+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
v2: Only comments changed.

 fs/btrfs/extent_io.c |  9 +++++----
 fs/btrfs/zoned.c     | 22 +++++++++++++++++++++-
 2 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index be39ce9d03c1b..96c87b958124c 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -2611,10 +2611,11 @@ static void flush_active_meta_bg(struct address_space *mapping,
 
 			/*
 			 * If the eb is behind the write pointer (-EBUSY, e.g.
-			 * already being written by someone else) skip it and
-			 * carry on. Only a hole at the write pointer (-EAGAIN)
-			 * stops the flush. The main walk in btree_writepages()
-			 * then deals with it.
+			 * already being written by someone else, or -EIO, it can
+			 * never be written) skip it and carry on. Only a hole at
+			 * the write pointer (-EAGAIN) stops the flush. The main
+			 * walk in btree_writepages() finds the eb again and
+			 * returns the error.
 			 */
 			if (write_meta_extent_buffer(ctx, wbc) == -EAGAIN) {
 				eb_batch_release(&batch);
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index fbda8dd3f1404..ac2ddf3d1673c 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2276,6 +2276,7 @@ static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
  *   0:        @ctx->eb is at the write pointer. You can write it.
  *   -EAGAIN:  There is a hole. The caller should handle the case.
  *   -EBUSY:   There is a hole, but the caller can just bail out.
+ *   -EIO:     The write pointer is past @ctx->eb, it can never be written.
  */
 int btrfs_check_meta_write_pointer(struct btrfs_fs_info *fs_info,
 				   struct btrfs_eb_write_context *ctx)
@@ -2326,9 +2327,28 @@ int btrfs_check_meta_write_pointer(struct btrfs_fs_info *fs_info,
 	/*
 	 * Since we may release fs_info->zoned_meta_io_lock, someone can already
 	 * start writing this eb. In that case, we can just bail out.
+	 *
+	 * The dirty flag is cleared before the write pointer moves on, both
+	 * under fs_info->zoned_meta_io_lock. So nobody has written a block that
+	 * is still dirty here, and nobody ever can. Do not let the super block
+	 * point to it.
+	 *
+	 * If the block group was removed while the lock was released, the block
+	 * is in a new one and gets written with that.
 	 */
-	if (block_group->meta_write_pointer > eb->start)
+	if (block_group->meta_write_pointer > eb->start) {
+		if (unlikely(wbc->sync_mode == WB_SYNC_ALL &&
+			     test_bit(EXTENT_BUFFER_DIRTY, &eb->bflags) &&
+			     !test_bit(EXTENT_BUFFER_ZONED_ZEROOUT, &eb->bflags) &&
+			     !test_bit(BLOCK_GROUP_FLAG_REMOVED, &block_group->runtime_flags))) {
+			btrfs_err_rl(fs_info,
+	"zoned: dirty tree block %llu is behind the write pointer %llu of block group %llu",
+				     eb->start, block_group->meta_write_pointer,
+				     block_group->start);
+			return -EIO;
+		}
 		return -EBUSY;
+	}
 
 	/* If for_sync, this hole will be filled with transaction commit. */
 	if (wbc->sync_mode == WB_SYNC_ALL && !wbc->for_sync)
-- 
2.56.1

