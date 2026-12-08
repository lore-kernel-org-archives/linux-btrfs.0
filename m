Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755671;
	b=LRk0ENz0Umu1+bpY/jU0V78JT0XQKlCNSYdle5YtSpprBs6KybMiQx+d0RffC+SUoiOF
	 R7t/20Z71t8U+YUQLX1U9GKXbF2bOZk8GzSUfKnSm4phE2FKq1sFUcXYDkBubw4NkbSTX
	 pZaIBB9Xel7UPuer342DLqoGjZBvWRTQqYT5AOR2ux7Ohx1L9w2i/S9ctg84YcxE3L9vl
	 wQ2385e2ICNXiq60UnNaHs0Eb7xGcGSsP2OhQMdPR2PC4pzFQSkdunOKON1WP5SgVlo9/
	 fr48U2SsrtjXTfclDCoozI98FSX9t9QJx6YfFbEkWOJYyuf2eH9fXEVPPKBdoWa077Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755671;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NCTOPNJQ+m4xkd0/uSoR6nHdZDiauCvyMnrF46TX660=;
	b=5Su25Il6ugL7Fna5475YIoRvKQIgIhoTl1eOiN2Qw2ElmC3GUHA/UjzHCncvm8aa9dKB
	 kfImRJ8AlBKR17W5DywsWur+8rIwMTJoV2jIqcmkNNw6ZU820YLO8RYvv+2VlbUlLV2QR
	 QcWPbuZwzndNTq25Xfv4yOocID7rIw5rwLkZOjgTyR4fSB+1RfmAXsPLDzYX8Tgc13kl/
	 gY8wSlcPT45woXmKCn36W91VRMTo+7iqBJvEBbYQ837bWvdhZ/csSeJ6IUsfD+N+WS9DZ
	 k2taqpuC6DEoheN2hYLnQ2/fSbm8p9SF30K23NneKTbfzSiS5kHRrhQg8GvXcSvm36g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOAvYROB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1838606A31D;
	Tue,  8 Dec 2026 18:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOAvYROB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796755671;
	b=Zd7rbSinRc/ps+Omm6tX0kTnFQewBXP7HdbsUO2eHh1JjtCYqIl0VPWMog4vluQfRT9M
	 DXOk2JIIOpGjgf8Q5oXcT6+odiyfsUmbYV0GKL4puXKXiSX0VQdsUy/cObXYQxGUpfYWg
	 i3jEcSQgC+pTqOK0xutJjeRmeuvmcJdWheK6JtoLgRVHP/qihGsndGvbD+xiLFQoYvqGe
	 wygElYPhz6BnuG81Q+05Tj++5xMVRce5ush8X+vzggLLdMR3rzcA9ukx/eWgU1mEBOt69
	 rjvfaqy6zU0tyMr+nDtvpeZiE413yvCnkXbwRbyCNm1wAgzWMTNuiV9AmsD+Ifowzuw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796755671;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NCTOPNJQ+m4xkd0/uSoR6nHdZDiauCvyMnrF46TX660=;
	b=zQbsxa27KSCsKzbfWavPyWMMo6oDZHyvBucv28TUpacQfwxTBVOdhcZsPLLjCKNqKrF3
	 +mGf6AvbnefYqfYFqK+lDzIkWykcpZeGBmDVsZSoNjTMUBMcTYf+m7E0KLoGOI5NVghGP
	 iX4ejBwvHMCUoMHGfCx4US9aTRDxs25cV8KEElhb+tj+PaJkSrEfGkbPgf9Yqmz0tgD2j
	 KGhDRkd1K4GFtk1q/LXTIRjlwYMJ/cMxtGu3zNzjA1I0mAu82wF5kyyMNdoY5YxAhak3t
	 zUcM+azVmbT9aRw6cY/xbAzkHHtYkcjASfk9kl6C3j1fUMdM81MDo6Dwie4EGOWWmWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EFF991F0092B;
	Tue,  8 Dec 2026 18:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755671;
	bh=NCTOPNJQ+m4xkd0/uSoR6nHdZDiauCvyMnrF46TX660=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KOAvYROB4Le8JwU2lgAiVNfDAdp6qnWTdcyNB9IpRxx29nYESjCa4UzJs+LRBM9rT
	 Ij5zJ+WTLvrVx7VXzp4qLMnQvBpMHP1TMrJPuFL2Bi3o0QsklTv81LTrdO8Nr/DSgl
	 WXf1aN46g6Jkt9jmDyjypPROOjYIQJQhIefXPBeLRA7RmPJviayxqX1nyvyowgR2Dr
	 vh9OjUUA8pRO+B/I4U3ZP6Wn98F6LOAfWn0sBmV2QPBgVu8CNnUKkz0O36ig26FYni
	 CdnlAnz1RsASgii3rHo+vM7epCb85atXvsEuz3CaJf7a6VjQkfXPy94OMRgCZC1H+t
	 RO81DcTyDDBUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7DBC351485;
	Tue,  8 Dec 2026 18:47:50 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 19:47:50 +0100
Subject: [PATCH v5] btrfs: do not split COW direct writes at old extent
 boundaries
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
Message-Id: <20261208-btrfs-cow-dio-extent-split-v5-1-c90a64922702@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OTW7DIBCG4atErDsVYPyXVe9RdcHAuKZqwQLqp
 op890KysbKwuvxGo0fvlSWKjhI7n64s0uqSC76M9unEzKz9O4GzZTPJZSckV4A5TglM+AHrAtA
 lk8+Qlk+XQXcTtxoFR2tZAZZIk7vc8Ne3+07f+EEmV7F+oE4EGLU3cz3d7SlE8AWuD7NLOcTfW
 94qKvSvklWAgN5y7EmiRNO9LDHk4J+/iNWSVe6p9pCSheKNUQKbUU8tPlLNnuoOqQY4GBxJqX4
 cRjM+UmpPDYeUKlWD1RLbYeoHa/fUtm1/slu+WdgBAAA=
X-Change-ID: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7047;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=a62oH/AGJTZcP2XZGDOiNj+iR1NvGK6Tc4FFfEQ4W0M=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyJgKtf7TnXKHMEhafLa6qkRebNzUqP25o8V6Jk3U32T
 0ssshZ2lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCKCvowMZ32SbQxzs06vlPn3
 QsNjTv7mss9yOTOVugsOL2K4kRB6nuF/+L0tyoLn13AYslvbX+7MP6glFe1dcZjlJofe7TjFwnA
 +AA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

btrfs_dio_iomap_begin() caps every mapping at the end of the extent map
that contains its start. Reads and NOCOW writes need this, but COW
writes allocate a new extent for the whole mapped length. A sequential
direct IO rewrite of a fragmented file therefore allocates one small
extent per old extent, and pays for an extent reservation, an ordered
extent and a bio each time.

Commit f85781fb505e ("btrfs: switch to iomap for direct IO") introduced
this limit. Checksummed files avoided it from 6.15 to 7.2 because
of commit 968f19c5b1b7 ("btrfs: always fallback to buffered write
if the inode requires checksum"), and hit it again in 7.3 because
of commit e9b7b9d9e78e ("btrfs: use IOMAP_DIO_BOUNCE flag instead
of falling back to buffered IO").

Allow COW writes to extend their mapping across later extent maps,
stopping at a preallocated extent or at fs_info->max_extent_size.
Compressed extents do not stop the mapping, since the write replaces
whole blocks and never reads them. Keep the single-extent limit
for reads, NOCOW writes, and writes without a data space reservation
(NOWAIT or no space left).

Using 1 MiB direct writes to rewrite a 256 MiB file fragmented into
65536 extents allocates 256 data extents instead of 65536, and leaves
256 file extent items instead of 65536.

Fixes: f85781fb505e ("btrfs: switch to iomap for direct IO")
Cc: stable@vger.kernel.org # 7.3+
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
Test btrfs/366, in the fstests series sent after this patch, covers this
change. At 16 KiB and 64 KiB node sizes the test fails without the patch
and passes with it.

A COW direct write that starts on a compressed extent still falls back
to buffered IO, as before this patch.
---
Changes in v5:
- Stop capping later mappings at the length of a short allocation, and
  drop the zoned special case with it (Qu). With free space in 4 KiB
  holes, a 128 MiB rewrite now looks up extent maps 137422 times instead
  of 34553 and takes 0.21 to 0.25 s instead of 0.18 to 0.19 s (3 runs
  each).
- Compressed extents no longer end a COW mapping, since the write
  replaces whole blocks and never reads them (Qu). Only a preallocated
  extent ends it now. The inline extent check is gone too, since
  the tree checker only allows an inline extent at offset 0.
- Keep only the first paragraph of the function comment, and add a short
  comment at the preallocated check (Qu).
- Rebased onto for-next 37494188799.
- Link to v4: https://patch.msgid.link/20261208-btrfs-cow-dio-extent-split-v4-1-8da2b58f78dd@proton.me

Changes in v4:
- Sent on its own, without the nbytes fixes of v3.
- On a zoned filesystem, do not cap the later mappings of a write after
  a short allocation: the allocation may only have filled the rest
  of the active zone.
- Commit message: re-measured file extent item counts. The v3 counts
  also included key pointers in internal nodes.
- Rebased onto for-next c1cd84c09d57.
- Link to v3: https://patch.msgid.link/20261206-btrfs-cow-dio-extent-split-v3-3-cb9e447989c9@proton.me

Changes in v3:
- Cap a COW mapping at fs_info->max_extent_size.
- After a short allocation, cap the later mappings of the same write
  at that length (a 128 MiB rewrite into 4 KiB free space holes:
  35318 extent map lookups, against 294169 in v2 and 32768 unpatched).
- cond_resched() in the extent map walk.
- Extent counts instead of throughput in the commit message.
- Link to v2: https://patch.msgid.link/20261205-btrfs-cow-dio-extent-split-v2-1-03c41b39af5b@proton.me

Changes in v2:
- Fixes: points to f85781fb505e instead of e9b7b9d9e78e (Qu).
- Shorter commit message; no code change.
- Cc: stable stays at 7.3+ (the patch uses extent map helpers renamed
  in 6.16).
- Rebased onto for-next 14c2fa7e3d.
- Link to v1: https://patch.msgid.link/20261204-btrfs-cow-dio-extent-split-v1-1-7d0b7e2b2bc6@proton.me
---
 fs/btrfs/direct-io.c | 59 +++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 58 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index ca0311e352a..9976bb50b02 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -371,6 +371,51 @@ static int btrfs_get_blocks_direct_write(struct extent_map **map,
 	return ret;
 }
 
+/*
+ * Return how much of the range [@start, @start + @len) a COW direct write can
+ * map in one go, given the extent map @em that contains @start.
+ *
+ * A COW write allocates a new extent for the whole mapping, so it does not
+ * have to end where the extent map at @start ends. Ending there makes the new
+ * extents copy the boundaries of the old ones: a sequential rewrite of a file
+ * that was fragmented by small random writes allocates one small extent per
+ * old extent and stays as fragmented as it was.
+ */
+static u64 btrfs_dio_cow_write_len(struct btrfs_inode *inode,
+				   const struct extent_map *em, u64 start,
+				   u64 len)
+{
+	u64 cur = btrfs_extent_map_end(em);
+	u64 end;
+
+	/* Map no more than the largest extent a buffered write allocates. */
+	end = min(start + len,
+		  max(cur, start + inode->root->fs_info->max_extent_size));
+
+	while (cur < end) {
+		struct extent_map *next;
+		bool stop;
+
+		next = btrfs_get_extent(inode, NULL, cur, end - cur);
+		/* The next mapping will look up the extent map again. */
+		if (IS_ERR(next))
+			break;
+		/*
+		 * A preallocated extent may be written without COW, which needs
+		 * a mapping of its own.
+		 */
+		stop = next->flags & EXTENT_FLAG_PREALLOC;
+		if (!stop)
+			cur = btrfs_extent_map_end(next);
+		btrfs_free_extent_map(next);
+		if (stop)
+			break;
+		cond_resched();
+	}
+
+	return min(cur, end) - start;
+}
+
 static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 		loff_t length, unsigned int flags, struct iomap *iomap,
 		struct iomap *srcmap)
@@ -512,7 +557,19 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 		goto unlock_err;
 	}
 
-	len = min(len, em->len - (start - em->start));
+	/*
+	 * Reads and NOCOW writes (into a preallocated extent or an extent of a
+	 * NODATACOW inode) use the existing extent and must stay within it. A
+	 * COW write gets a new extent and can go past it. It needs the data
+	 * space reserved above: without it (a NOWAIT write, or no space left)
+	 * only a NOCOW write can succeed, see btrfs_get_blocks_direct_write().
+	 */
+	if (dio_data->data_space_reserved &&
+	    !(em->flags & EXTENT_FLAG_PREALLOC) &&
+	    !(BTRFS_I(inode)->flags & BTRFS_INODE_NODATACOW))
+		len = btrfs_dio_cow_write_len(BTRFS_I(inode), em, start, len);
+	else
+		len = min(len, em->len - (start - em->start));
 
 	/*
 	 * If we have a NOWAIT request and the range contains multiple extents

---
base-commit: 37494188799bfe4da990920396a7e2f9cefcf0d9
change-id: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


