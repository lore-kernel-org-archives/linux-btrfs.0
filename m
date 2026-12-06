Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796580850;
	b=MjrswcXnHJk0G/fRisf1F6cEFSQmCeP3xTCmWFwxyLj72yOkh7buLAAMaYChBgGnmWI3
	 C0TOSPrKm729L0SUEI/Z8g6MisWpdvPJNXC0gxXJYgP9T6P3gbZ8dn/SNRyfpYR+VtelM
	 Hhm/lJzjlYBGidVBHWCz0emvglS5IusOQHYrygkFQLxQsKGaS5x491UEhYrpbyUorF7Xf
	 Cjd3mB8CpVW7j7swrmN/ssj7O3MpE0Y7KVvmMWC6muinhe/mM5kxJrGENxVPkg/1TmyiH
	 gpR+jfusdtKLfb+tqJ6ixAvh2MqBLLo9CC1rRvpqciSWeAD7kujmyRfO4MVLTAn1WLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580850;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gw+ILwARPE1Ui1QEhK9FQ+01qwAnRImbcTd+1DjC0mQ=;
	b=FSPuM4z/6qUz4f/7yQHjgIFYDJKhCcTGKGTlqpQezJ8pfB5bTOiCgjmkHLDFKCbvJKWG
	 xgqHYHJMnCclXEy/C7YYBeLF8OD/zlFgoC1VdJSegDVjx8EUEmdLIqurb6cBy+UwPa/Re
	 VKDZ9QlCyJFP24d4HRdnStMkPTxl06oRRTrBtH9Bn4SfzbwvYcM8Y5CeQLS0F3BX+5YmT
	 UoBF/Z+MCHJY8TQoKf7wbQfq0pMgM/M/iluWVfM57tBfVBD977Yo68T5gaWGBmzgpyVSG
	 HJMplnGduErxKUAak7PBvNom4Vnbc4YkMSwoTZ8klmQq1ETkp04pTZYU0/v+lke+/9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flhKJFCR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F488606A337;
	Sun,  6 Dec 2026 18:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flhKJFCR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796580850;
	b=j9ytpRr9HoPVVCaPRi1d2m3aAPCt77+bSCt8K6VQie3oWNrYuwtQ4SqFEAl9Qk9roYQ9
	 I+/SEZiuXSGl8XolzApwRLPmzlPpBM1P49ZXsCFBNYVn8yxn6FQVI4rHgZWZt8fyceoBu
	 GieCvuzWsTbjJwGH3ZsnNCBvU6kRE3HmAk6ijTvOGCSVzoD2SXg8ESolrBOC5NQ+6HUME
	 4RmzQbbL86wgCb7Tc4hoMlDDAGLYTD+L+kPUpAu5s3oMOux4WyLuw9BzGowRRhAY3bmuE
	 Oz5psOWKreTyZje47akXACpGrUtckgSAsgnkfgxQyXB1HycbQeNY0v8v/iMcwIDUfnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796580850;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gw+ILwARPE1Ui1QEhK9FQ+01qwAnRImbcTd+1DjC0mQ=;
	b=Bplv87jMOQ61NuJUvMmGAO4t6sV9S7bnYU8IFz/1SY1ybHaNIT2bmnS+SkqrH4IvtiT2
	 NZ+esrgFmXneW1CLvzVMIhGv8ZG0gHBzaRRwzX8and1TUkQVGkfwVGuwZ4G9hF8j8kq/g
	 FjRMv+c6Q1LLtCDqks95jyLFgnMurFPuNI6JMh8R9UmIOL0spRDIdyXlpD6f3I1Y642Fi
	 Oz7iitQA4z3rT/CMex1pbahuuQs/TEL+muc4qY/dpg/xPSZ4qJ/9vNV0aJQ4y6E4pZnX2
	 quljZUiY0mifFrGzThVjmBA3yrFjE3TP7ky7Sx3YjHMZS75WNHUR32WcqPLw16mqKmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 928D81F0092B;
	Sun,  6 Dec 2026 18:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580850;
	bh=gw+ILwARPE1Ui1QEhK9FQ+01qwAnRImbcTd+1DjC0mQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=flhKJFCRc1RzsKxQXuioJV25p2GEbAKN4bJZCNElvN5RsCaxHNWuhdgqyycVwX0c7
	 PkbRGgcMVpq9X0Ky/8Z1rXuBbuWFFTOngjzGl0sonCy9OcFt2btncIL5j9n3dqhX9Y
	 9C0HG05/rmv+4DlBNadcy90CC6CE7WRZTtyB+dBUA11KopwqAcYnEwaftG9OwrDrhb
	 oAmrQGjAf8QU72wABuxyu0Ui5NCa+zbwms0wWRRngO/v25QVwwDzB7FWjPLyfg2EBZ
	 GrE3xemrdovrOwa0vNVCrvRxFxG9v2mluWdzKyNIcX3eimrh5s95BrVOQRO8u9LtZw
	 eihW1b+d+BDYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1DE1A50849;
	Sun,  6 Dec 2026 18:14:09 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 19:14:09 +0100
Subject: [PATCH v3 3/3] btrfs: do not split COW direct writes at old extent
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
Message-Id: <20261206-btrfs-cow-dio-extent-split-v3-3-cb9e447989c9@proton.me>
References: <20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me>
In-Reply-To: <20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6580;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=KTAcZNzfSCMlQNci1svQtT2mvq/yNVbxBWdMZ/6/sDE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzRpe8bsgJPRc2WMpsX7LQ/VPdJU1Iwn/lCyzIHT+fT/
 Mv82D50lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCJxqowMt5e688lsKzkpsOny
 5/1x0zXUhY992OTxJ+HO7+upclpi/xgZrlRKM/V/0p1+KfhsR+fxE47tu++xbIwQE7CbkuY6W86
 NGQA=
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
this limit. Checksummed files avoided it from 6.15 to 7.2 through
commit 968f19c5b1b7 ("btrfs: always fallback to buffered write if the
inode requires checksum"), and hit it again in 7.3 through
commit e9b7b9d9e78e ("btrfs: use IOMAP_DIO_BOUNCE flag instead of
falling back to buffered IO").

Allow COW writes to extend their mapping across the following extent
maps, stopping at preallocated, compressed or inline extents and at
fs_info->max_extent_size. After a short allocation, cap the later
mappings of the same write at that length, so fragmented free space
does not cause repeated extent map lookups and failed allocations. Keep
the single-extent limit for reads, NOCOW writes, and writes without a
data space reservation (NOWAIT or no space left).

Rewriting a 256 MiB file fragmented into 65536 extents with 1 MiB
direct writes allocates 256 data extents instead of 65536 (257 file
extent items afterwards instead of 65851).

Fixes: f85781fb505e ("btrfs: switch to iomap for direct IO")
Cc: stable@vger.kernel.org # 7.3+
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/direct-io.c | 83 ++++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 81 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index ca0311e352a..b09a442eba7 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -22,6 +22,12 @@ struct btrfs_dio_data {
 	bool data_space_reserved;
 	bool nocow_done;
 	bool updated_isize;
+	/*
+	 * Length of the last COW allocation of this write that came back
+	 * shorter than its mapping, 0 if none did. It survives the reset of
+	 * the other fields for each mapping, see btrfs_dio_cow_write_len().
+	 */
+	u64 cow_len_limit;
 };
 
 struct btrfs_dio_private {
@@ -339,9 +345,11 @@ static int btrfs_get_blocks_direct_write(struct extent_map **map,
 		}
 		*map = em;
 		len = min(len, em->len - (start - em->start));
-		if (len < prev_len)
+		if (len < prev_len) {
 			btrfs_delalloc_release_metadata(BTRFS_I(inode),
 							prev_len - len, true);
+			dio_data->cow_len_limit = len;
+		}
 	}
 
 	/*
@@ -371,6 +379,61 @@ static int btrfs_get_blocks_direct_write(struct extent_map **map,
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
+ *
+ * The mapping still ends before a preallocated extent, which the write must
+ * fill instead of allocating new space, and before a compressed or inline
+ * extent, for which btrfs_dio_iomap_begin() falls back to buffered IO.
+ *
+ * It also ends after fs_info->max_extent_size, the largest extent a buffered
+ * write allocates, and after dio_data->cow_len_limit once an allocation of
+ * this write came back shorter than its mapping. Free space is fragmented
+ * then, and a longer mapping would only cost extent map lookups and failed
+ * allocation attempts. Neither limit ends the mapping before the end of @em.
+ */
+static u64 btrfs_dio_cow_write_len(struct btrfs_inode *inode,
+				   const struct btrfs_dio_data *dio_data,
+				   const struct extent_map *em, u64 start,
+				   u64 len)
+{
+	u64 limit = inode->root->fs_info->max_extent_size;
+	u64 cur = btrfs_extent_map_end(em);
+	u64 end;
+
+	if (dio_data->cow_len_limit)
+		limit = min(limit, dio_data->cow_len_limit);
+	end = min(start + len, max(cur, start + limit));
+
+	while (cur < end) {
+		struct extent_map *next;
+		bool stop;
+
+		next = btrfs_get_extent(inode, NULL, cur, end - cur);
+		/* The next mapping will look up the extent map again. */
+		if (IS_ERR(next))
+			break;
+		stop = (next->flags & EXTENT_FLAG_PREALLOC) ||
+		       btrfs_extent_map_is_compressed(next) ||
+		       next->disk_bytenr == EXTENT_MAP_INLINE;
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
@@ -386,6 +449,7 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 	u64 len = length;
 	const u64 data_alloc_len = length;
 	u32 unlock_bits = EXTENT_LOCKED;
+	u64 cow_len_limit;
 
 	/*
 	 * We could potentially fault if we have a buffer > PAGE_SIZE, and if
@@ -443,7 +507,9 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 		}
 	}
 
+	cow_len_limit = dio_data->cow_len_limit;
 	memset(dio_data, 0, sizeof(*dio_data));
+	dio_data->cow_len_limit = cow_len_limit;
 
 	/*
 	 * We always try to allocate data space and must do it before locking
@@ -512,7 +578,20 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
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
+		len = btrfs_dio_cow_write_len(BTRFS_I(inode), dio_data, em,
+					      start, len);
+	else
+		len = min(len, em->len - (start - em->start));
 
 	/*
 	 * If we have a NOWAIT request and the range contains multiple extents

-- 
2.56.1


