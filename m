Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796426127;
	b=TVzyhPdCJqc5xPB9t6fET0lPaCmEotj+zjDk2uB4CksbU+gh57LEpBNglgKWUuGG4XiA
	 K22iBVVkuxEKEYeSJsM0IO9uh09lI1oqCeAC8cjPO/NYYIpqhOFlZoPgzPRpp/XNT2tBf
	 ehLDSs4wiqq1MGo8rBGuDQzFClbSsDODQ+Ho4lg3YmalqRd0RmqXD1oDlaSHyQYiB6wSJ
	 +FLd0NRokwn9UJH46ffNNiEfMcqnbkfXZiR9SM5AGeU8fGAPFQqsEWg7RqlPEnQvoSLkh
	 1cYrZ7/VOr3ouSgFSDWy/awaoOS2HpVy56V9qSkamNPzZt/vFswiYWI1f5MGnfiKyLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426127;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sDhUJYIzTXAR9FVa/8qnGoBIIYJ984UM97UmtUo7Gh4=;
	b=ItwFXbhB6xmxvYqhpl1VW5cKK9sQDnCClDs2mZDSK4OSKT/JZIE9F9Vtz3XXZRvMz/TD
	 XU2K+9hm56jy2pk+L8W70FSQE4Zcc8BfnzZy3i+Tj1JBQo9Mv4hzwpSj2Q820VzcvFTQj
	 rSVDIf3xiEMHv6u4bYQxGT+8d/vTxo5lMQTWZs0VtLidkvjvsesb6pojd4vc5qKNopjCH
	 /5J/vce5NQEOtj8AZLgyyxzYKqPnSJIlm9eYmdyKRZ8gQmjeHiG8c4tb2PKgo1bs7xI1I
	 bj2U92dNNQFohq+LUpxNFgnIe8BlcDiUlANQ+RPksm+0q8uIQj/4zp2STZQUphqLAvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPD4JzLD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11784606A32C
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 23:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPD4JzLD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796426126;
	b=stdzsPGdkIP95AALotiVOOleWClM7XcsuIrafL1ZKQmECUsMKFI1INDmsk+HUCgjJz4H
	 5sc1poQ38M9nA4ccrikaEVWZ35qYkhJQWdUfQFpyIfhHwKJxc5xBvmaNT3GCj3CPPHpIl
	 g9hqhJkzZDMajoas8ax4acx+8reIn1Z7srqbJTUFKMXQcGW2rmJ9psIWgXnIOm9hzuL/D
	 eXWE8VxHf+jm7oeCE9u2DyzeO0LxAf0Bv2rBqfOgKw8GQjDl5CAnaTp1yM3NQXmG2+VNJ
	 Tubc5W52I48BOTSvx+8DJ7shd2xnfahzqpRDiQyyGQJhN29PEEDYaJDXK7NSlFLOXtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796426126;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sDhUJYIzTXAR9FVa/8qnGoBIIYJ984UM97UmtUo7Gh4=;
	b=YbIqT+B33plHWnq7fZSkUCWGM54V349/6lJVZwd/7mxPrSQ65DYA8enzqyQm7xGW+3Gn
	 OhfVoFvgbnPI5DAJIVZE7yPN2y8RORdIGdN5KFRZDNT0g6ILLfFUwaNdjFAqz8G+nxObP
	 Hufp4kiiEg56yjLUqVfiBnefJ/2fiOdSqYabBFbj8sCq1JhGl3XFKtMumLa2bUjMOa0As
	 Yw8qNBdd9+k4ozMEJhj6LZ1Mi35jn7cv0yN1LjEoO1uFTxfHgHfpROCC0DrTrw36juMWi
	 rW85VQ0lCjQJmy9zd/co6QhENJ8+l1OqJXsLSxiMrKWu1vlDDwuM8u6u7uZPFRDx1Ww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E4541F00936;
	Fri,  4 Dec 2026 23:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796426126;
	bh=sDhUJYIzTXAR9FVa/8qnGoBIIYJ984UM97UmtUo7Gh4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kPD4JzLDYvxC/9UFf6JsJKOpz+Wu/Misgj/BSd1SY/UiO48r1iJv0ZXovRzE4Cjma
	 l05MgwR3NoS92il8VDN6bUY3OvMBiRMAzOCrohMyN/V6ZdXqND9g7cwo6RNr2ROHnm
	 snfbT8uqnbGYo9QYdRN8mc5QzDjn1zx+fANiLLtSHAZEkYmpZ55fuf1NCpShlQtghM
	 xOnn0WABJfNcAUSDJ026DrXlUQHWA3eH8iWGUxtzoOQV5iVlq3tJa2yjLKWvZ9pH4J
	 zQLe35XXJA16qsBwCGmTCxTxK4YoF4VOvVkraXmNqJ4iGhNtkP5aZAc9LTPEG0o2eN
	 Fe+Qz6UNyWRpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7864500AF;
	Fri,  4 Dec 2026 23:15:25 +0000 (UTC)
From: Karthick Kumaran via B4 Relay <devnull+karthickkumaran.asv.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 15:15:18 -0800
Subject: [PATCH] btrfs: release path before ending transaction in verity
 item helpers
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
Message-Id: <20261204-btrfs-verity-release-path-v1-1-4ff9dd47f8e5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgO1qBSvIg61phoQlaSIIt7d4
 viH9x9QEiaFrnhA6GTlfctRlQWExW8zIU+5wRrbVtbUOCaJimdW6UahlbwSHj4t2Ljog5ucCTZ
 C9odQ5Ot/98P7fsY2A7hrAAAA
X-Change-ID: 20261204-btrfs-verity-release-path-58fac8d80c2f
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Boris Burkov <boris@bur.io>, Eric Biggers <ebiggers@google.com>
Cc: linux-btrfs@vger.kernel.org, 
 Karthick Kumaran <karthickkumaran.asv@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796426126; l=4148;
 i=karthickkumaran.asv@gmail.com; s=20261201; h=from:subject:message-id;
 bh=Dl+CQa1Glwy2XhnCbIA+6Y+n8qFgdBMNKk9Idxw1xQU=;
 b=fKlFZ8nNyROwdxAlNJSJ+bIFtfMmpwN/T+ARMaHGe725LX8KjPvDLrlCVnC8NYLSybYUVE/Q6
 ztUgK9PnMP0B9Jfn5K6GbuIZVXArq3E3Y2a3aEb8dmvEPSSD8YYwF9t
X-Developer-Key: i=karthickkumaran.asv@gmail.com; a=ed25519;
 pk=HwK16Nrj8POCgNqn86RsHS7oXoo+y5CTJNTtHf95UBQ=
X-Endpoint-Received: by B4 Relay for karthickkumaran.asv@gmail.com/20261201
 with auth_id=1715
X-Original-From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
Reply-To: karthickkumaran.asv@gmail.com
Content-Transfer-Encoding: 7bit

From: Karthick Kumaran <karthickkumaran.asv@gmail.com>

drop_verity_items() and write_key_bytes() use a BTRFS_PATH_AUTO_FREE
path that is only freed when the function returns. Both release the
path before btrfs_end_transaction() on their normal per-item path, but
not on every exit:

 - drop_verity_items() breaks out of its loop when there are no more
   items of the given type (path->slots[0] == 0, or the previous key is
   for another inode or key type) and calls btrfs_end_transaction()
   with the leaf, and possibly upper nodes, still write locked from
   btrfs_search_slot(..., cow=1). This is the normal way the loop ends,
   so it happens on every fs-verity enable and on every cleanup of a
   failed or interrupted enable.

 - drop_verity_items() does the same when btrfs_del_items() fails.

 - write_key_bytes() does the same when btrfs_insert_empty_item()
   fails with -EEXIST, where btrfs_search_slot() found the key and left
   the path locked.

Tree locks must not be held across btrfs_end_transaction(). It may
insert pending block group items, which searches and locks other trees,
and it drops the handle's writer count, which lets a waiting commit go
ahead. The commit write locks every dirty extent buffer to write it out
(lock_extent_buffer_for_io()), and the leaf we still hold is dirty in
that transaction, so the committing task blocks on our lock. Today the
functions return right after, so the commit only stalls until the path
is freed, but it is the same lock inversion that turns into a deadlock
as soon as anything that waits for the transaction runs before the path
is released. Lockdep does not report it.

Tracing drop_verity_items() with the function tracer during 100
fs-verity enables shows btrfs_end_transaction() called with the leaf
still write locked, which is only unlocked later from btrfs_free_path(),
on all 200 drop_verity_items() calls; with this patch on none of them.

Found by the Sashiko automated review of linux-btrfs patches.

Release the path before ending the transaction on all of these exits.
In drop_verity_items() funnel the error exits through the common exit
so the release is done in one place.

Link: https://sashiko.dev/#/bug/linux-b28e7923-735f-4781-b6d9-ce76311edb53
Fixes: 146054090b08 ("btrfs: initial fsverity support")
Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
---
 fs/btrfs/verity.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
index 79ace98714ad..4ef2390355ce 100644
--- a/fs/btrfs/verity.c
+++ b/fs/btrfs/verity.c
@@ -154,8 +154,7 @@ static int drop_verity_items(struct btrfs_inode *inode, u8 key_type)
 				break;
 			path->slots[0]--;
 		} else if (ret < 0) {
-			btrfs_end_transaction(trans);
-			return ret;
+			break;
 		}
 
 		btrfs_item_key_to_cpu(path->nodes[0], &key, path->slots[0]);
@@ -171,15 +170,20 @@ static int drop_verity_items(struct btrfs_inode *inode, u8 key_type)
 		 * items
 		 */
 		ret = btrfs_del_items(trans, root, path, path->slots[0], 1);
-		if (ret) {
-			btrfs_end_transaction(trans);
-			return ret;
-		}
+		if (ret)
+			break;
 		count++;
 		btrfs_release_path(path);
 		btrfs_end_transaction(trans);
 	}
+	/*
+	 * The search above can leave the path holding write locks on the leaf
+	 * (and possibly upper nodes). Release them before ending the transaction.
+	 */
+	btrfs_release_path(path);
 	btrfs_end_transaction(trans);
+	if (ret < 0)
+		return ret;
 	return count;
 }
 
@@ -257,6 +261,12 @@ static int write_key_bytes(struct btrfs_inode *inode, u8 key_type, u64 offset,
 
 		ret = btrfs_insert_empty_item(trans, root, path, &key, copy_bytes);
 		if (ret) {
+			/*
+			 * On -EEXIST the search succeeded and the path still
+			 * holds write locks, release them before ending the
+			 * transaction.
+			 */
+			btrfs_release_path(path);
 			btrfs_end_transaction(trans);
 			break;
 		}

---
base-commit: 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f
change-id: 20261204-btrfs-verity-release-path-58fac8d80c2f

Best regards,
-- 
Karthick Kumaran <karthickkumaran.asv@gmail.com>


