Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186551;
	b=lR6s+8FXHNJr44x+MEsT1HwidytwGJnXXkRQ3uhMemaloH+j1uJC8dCFx7y5+nXAHBpv
	 y+QSnn/fJfXVpuOGKN1Zpc4c11hsToBgadwAIRPExgG/O6euYK0eaboFufa1e/IpwzOXi
	 RUYpkWUdz4ktno81hahjKKvc/WxaqzBmWIPG5Zr/HGWg+UqnZPXB/M4zQEfUs0tW7OoKF
	 iA11YjX3VPuXC48a/EU3rssqayuBD1jui0OCqJIF9D7mmTdIZb7jRCaNku3OHZbze6mI/
	 VfE99J41F4M2g7qCfOZn/6OMniByqzweGIhi8TEDgDbQnztXp8XjYX/3N2g4xiNLRNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2/n7Klg88y8nLvlYLdKMFUG5yOA7OrEavvBmhfE/VVI=;
	b=XD6Ver00sGsTU/j3ZULNJiqFQ40kS5eYYXwQ7LR3aLnycX0//daEh3p3dEh5qaTUxkO/
	 CjHfL2g1ELH+Q2wuu+wOMrA3luHb1t9E1dU4+ff2YqdZE0U3vMEVdxrCvyeiiHyBIwDbb
	 Ip6bMpt1H6W/cPZT1DCBkS7CJRPZ4a2KX/BL9jMNRoxaLvq2GUDPgD8Brpea/fmT+t5a5
	 dDozOZM+TJeuMiXULecHSIWazBlvwB0t9hktmmS2YDkQhNOZxOyb4E+j0xiavbqNppDPw
	 jeNqypDITGBJTP63nzY8o5dDlZsUd10rLjgJZSXXyqTI2CSzWr1CkXBGLq5Ra1+uoBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fff+TGry;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C48E606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 08:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C48E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fff+TGry
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so30990485e9.3
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 00:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186549; x=1798791349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2/n7Klg88y8nLvlYLdKMFUG5yOA7OrEavvBmhfE/VVI=;
        b=Fff+TGryqH9DyjgAT6HXgIMN2L2FvmCbgwcLycfCaW75DW55hzPzepB9TyFfZa2AwV
         ukXCdHU4EN/0X3p9G0RREU7tiJnDg5yevfZ1g6Ly6w/Sfi0PGcBuCT/t6lkAgTXtijjU
         qg8+LYweU/NN/I8+e++nMooQ7oMq2wWgYokKfEU9BOdKg3N45+b7JPSy0qxdlqmqTxS6
         rk6rtDiQKY5d753AMvDqrnIgpXVY7O6sQA/hGpdh0veMNtxS7UIEUbhfJLSYVYi8jyMX
         5n+6qJNeVlFXVWMZIrmXCGdEIeinQhVMItAKWIqkGwONMTpKGd0TCIuTwSI4gxR8pCS2
         K7kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186549; x=1798791349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/n7Klg88y8nLvlYLdKMFUG5yOA7OrEavvBmhfE/VVI=;
        b=qWhR2lV7ZujRvooN0iNHZPFJeloDt3fajyAuGP4m3fVCCdapPvjwxKjZQZLIBkUZkx
         6XMkUz8nGZjm7VyQKSmhFuNfyg8fFcz0buogz1qPAvWI67QfnrPZkFBBPtngCv/J5yaS
         32eGgbVy/pdJMt/Cg4ymfRbmmGoyXTtZ/IHHzIYr1a0Y3y3l9AZN0iHSp4+w1OiJglyZ
         PMNogyc9YQOsgqF2S6wZ53bv9RPhCjA27W2gBITyVXaJDmBnNmzS9pbssOPh+k6k491G
         1im/hMaQ8dccQ7FIGO1vf2V8EkxatC1zbCmoseYtGHRJPozzXk5V5Gp1XH6Kb17JtPso
         tmzA==
X-Gm-Message-State: AB4q+uHgv1MOCRRb7QSoZ6BPsY1hD7jOtc4nrBCGBREJWk+77ykycy8l
	sOPAh1CrLl4lcp8YKDZxjJhPjffs34k8nmAVgFzPphz5OJbmfZOlXfkSE/yF3AKO
X-Gm-Gg: AZFdTZeNXgzyraJmLxqsqCgTWw9TTFjn/sKNbNGj8CzK4Ud+SJQTQgVSbbD9FqLJ3zR
	CNhIuYhZPwEaj50g4MYldQf3zV8LpFwbG+p0rCdgr0TSrw80I4bQp5b/5HFZpFYznKAOeBtRL9p
	a1FBJHnwKXBgC4Wl+xXa4aHhJo1de7gOl5wDZfH8hiytF4cBJL7G3sD78zavOjgGjMx6QROKa+c
	HVhrgieyPgRyB75p2e5WD6DmdCzPOQ3tP0jxILPmizfGQ2tuYgbilisbyBO0AoJIae2b/f2u8U0
	IN88zKuc2izS9GkyOjfVw60lgQR9HOzyd3kcGevAkJlb8sdg16BrFuKIkkzVKy2FVCRRLN3QNpe
	GrHkV9ICqSvRQzvqKDSHQqebsdZ5FPlgNfUE9qta5R3r4IhRgddWaXuoBLNpKUDdzYK0zpNjEKF
	v/9hJh4plZY4ALn5L7UAOLUlfKo3O7l9dzRyeHN8iux1SuXyeklBqPd3LpC20bhnDA/dn5zMxdG
	7pNgLvUC+PTHgXQ1V53Q7dfodUaBF5g4sSPwLekADVX+NAxE/r3dJhoe5m7tJDzvUWhVIy3Zjhp
	M5zEXpdRNvU2FO/hi9im0E8dsGLomZEHI9qzyilkZIPJyNXCUeI5bhS/eeBTQsIRUdBBfaYIeFQ
	6uRH/KCimDpAJVRqdYo+qDz6zGdhl+RXwR3vDninKAg==
X-Received: by 2002:a05:600c:8286:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bdcf8e6505mr182434775e9.33.1798186548700;
        Fri, 25 Dec 2026 00:15:48 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db27:1200:9ca3:21a8:6f8d:2bec])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm298552475e9.13.2026.12.25.00.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:15:48 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	Zygo Blaxell <ce3g8jdj@umail.furryterror.org>
Subject: [PATCH] Revert "btrfs: handle free space tree rebuild in multiple transactions"
Date: Fri, 25 Dec 2026 09:15:47 +0100
Message-ID: <20261225081547.329734-1-caberliner@gmail.com>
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

This reverts commit 882af9f13e830c0a4ef696bb72cd5998a5067a93.

With that commit btrfs_rebuild_free_space_tree() can end its transaction
handle between two block groups. The transaction kthread can then commit
the transaction in the middle of the rebuild.

BTRFS_FS_CREATING_FREE_SPACE_TREE is set during the whole rebuild, and
btrfs_run_delayed_refs() returns 0 without running anything while it is
set. So such a commit writes the new tree blocks and the super block, but
not the matching updates of the extent tree. New tree blocks have no
extent item, and freed ones still have theirs.

This needs a rebuild that is still running when the kthread commits, e.g.
a mount with clear_cache on a large or slow filesystem. The mount can then
fail like this, and btrfs check finds errors in the extent tree:

  WARNING: fs/btrfs/transaction.c:174 at btrfs_put_transaction+0x158/0x1c0
  BTRFS error (device dm-0 state A): Transaction 11 aborted (-EUCLEAN)
  BTRFS: error (device dm-0 state A) in __btrfs_free_extent:3419: errno=-117 Filesystem corrupted
  BTRFS warning (device dm-0 state EA): failed to rebuild free space tree: -ENOENT

That commit also relies on FREE_SPACE_TREE_VALID not being set during the
rebuild. But with clear_cache the flag is still set from before, so after
an interrupted rebuild the next mount would use an incomplete tree.

Go back to one transaction for the whole rebuild, so that no commit can
finish before the rebuild is done. The blocked task warning for the
transaction kthread can come back on filesystems with a lot of block
groups, but that is better than a damaged extent tree.

Reported-by: Zygo Blaxell <ce3g8jdj@umail.furryterror.org>
Link: https://lore.kernel.org/linux-btrfs/axPTpBvTjVRtBXoP@hungrycats.org/
Fixes: 882af9f13e83 ("btrfs: handle free space tree rebuild in multiple transactions")
CC: stable@vger.kernel.org # 6.14+
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
This is a plain revert. The BLOCK_GROUP_FLAG_FREE_SPACE_ADDED check and its
comment were added later for the split rebuild. I left them alone to keep
this easy to backport.

Sashiko pointed out that the mount may fail with -EEXIST if the rebuild
itself allocates a metadata chunk. From reading the code this can already
happen without the revert, but the revert may make it more likely. I could
not trigger it in a test.

Zygo suggested this revert as the lower risk fix for stable. Keeping
multiple transactions would need a bigger change, which could be done
later on top.

The fstest is sent separately.

 fs/btrfs/free-space-tree.c | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/fs/btrfs/free-space-tree.c b/fs/btrfs/free-space-tree.c
index 1b5e3d5e8fe..169c6e9849e 100644
--- a/fs/btrfs/free-space-tree.c
+++ b/fs/btrfs/free-space-tree.c
@@ -1374,14 +1374,6 @@ int btrfs_rebuild_free_space_tree(struct btrfs_fs_info *fs_info)
 			goto out_clear;
 		}
 next:
-		if (btrfs_should_end_transaction(trans)) {
-			btrfs_end_transaction(trans);
-			trans = btrfs_start_transaction(free_space_root, 1);
-			if (IS_ERR(trans)) {
-				ret = PTR_ERR(trans);
-				goto out_clear;
-			}
-		}
 		node = rb_next(node);
 	}
 

base-commit: 754436863abe146dd852b2fa22f12df71b07a09a
-- 
2.98.0

