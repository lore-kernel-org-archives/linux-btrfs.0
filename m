Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796413229;
	b=WPchPSdP2ME9s6cXP8xpG4ljP64+259T+VPSYWDqZmrVqwm9J/gyydYPkaa3gk2b1Qnv
	 bMy3HwYWtRZGmicw6KrYRSkU5w3jcejMChmyARYOdXBxsO6RkIrvx8sUIKKS5dO7nDvP5
	 P0mqT4OMzJepPF57lbhTfKxCbAaadK43z6MTIDSCNl5/XcCwEY8ss5JDRfMgh2YDcg/oE
	 Asyqc9vv84HiM1mJOCwIgJnmemAmHjIY6MVDe5zNl0cjIcJH3dT0RHkkfkQgbIcEQ00p1
	 1V1JhuwDW+yyBoSfHaEsjPA5/uaPcjXeNAyahg7yrcXCx2GbIjDOKD2uOTA63aYY80A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413229;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/m7c8WxYJWc0hqBTp1pg2Z4nB1EwLWuVNhE1rcXCMoo=;
	b=I/vTph9rMnHIRbJGD6aE1P8qrt4jzynRzbI9bknE9D5iEBI8mfFQKjU5duhJWNub3agz
	 MP1FNv6SJFjufInsYRNGztJZG1DSG5BuAifQyIz/YcEZjd5rPfn5boQqLneGxhgcJrNfE
	 CO8dkS45Rqnu8fhSGo/OFLfddFBp+FXcUwBw5nUUHsjbp4BOHa4w+NMTMKFvv+AkdqL42
	 orOyIMezzsEvwJ45Hm+MO4nS43UjG7tvmSNDqjIyJAt7fJL8N83JEsetucjltHYHG7q7O
	 Co9hp26VlocBwf4Q3cjg9/qrVd4niyvoljyLd99UruD9fJmM4/xtqDRpRcdVhbnzO1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnJqdjRJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A90606A693
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 19:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnJqdjRJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796413229;
	b=rC40OzTdHv7H+itNzdoTUVqDvTqNp6Eg8juL5Pbwt8N7CuY1p3hUcW1ggPOBWwmiwGQn
	 8+2W6MeKTUsp3SL6roSjCKxc7wDgPvML1O9FiZTrDS7Jq/IETDJeBhQjHWgZhH/U8h48N
	 QHb3TZPPYdc8MmuUDcNyPf9iER/49w8V8+gySdc3Tf6YR5tcXaBy/HJpEoOsDrqPN3DcN
	 SsOFMrh7UZ+3jwpnc9sbxWCnR+fvaIUpcsGM8w82lw7+4J0GtA7ebIi29SRhRkU97PHYs
	 R/Grf+UjKbqnCV+ivUAUD/jNQXmBJbip9wqM39GMd745cAB3qn/qrEsNKzhTC77d3uQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796413229;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/m7c8WxYJWc0hqBTp1pg2Z4nB1EwLWuVNhE1rcXCMoo=;
	b=xdH6ReCQ9V+vtOm3+duaazy5acnstvD9JWsrD6lbHejWv25Ers8dIkp2AgQZ5qGyXHpA
	 mpG1ZaJ4AcwDeuLhK+rZV+gG+G9VaaIu8mdG0RvQGU3PhHr1S60yFJeSJ84GT7zjvKo8u
	 WNLF/LJkS1pMYBV3VdoA3Qf8sCABCBupHHlAt4WZHHBimUwkc5IDFXLSjRw79vwvfH+en
	 KSf2hVFmcxJEnZYq12EQzq63wc6G+3EpCEcPvF55z0GOTwOt0j6Y4kS79QmwIlXw78QQ1
	 rUyj8tMm/Nq2EaB/IYHpgxToqTfr2r6271SFMg4At1xoBirwfrbwz4PugYsQCV2h9YQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B9B21F00936;
	Fri,  4 Dec 2026 19:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413228;
	bh=/m7c8WxYJWc0hqBTp1pg2Z4nB1EwLWuVNhE1rcXCMoo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UnJqdjRJrnJIvEUTh8/N+Z7eEpQM5T7hUdXNfnpYmp+988RghJuW2VYZ+eKSOiy+s
	 pvypaH3m2QWfkIYVHOa5LO3RIUa6ApjqnigwcnMnAq0QlvE7kK9yUOku01BFBZBD9j
	 BKZtejybu1rxsZ1jSMWPu2hDb0I2Al6gBrY491Xpa1eeAZmgEOwzrPo96gyBt5Fi3E
	 0F6euAu2iJpA1kpKecJzRjd4hbKD8Zcf1Boxv1Yn5mTvegTEcLS3eJThUtc/wAYaV8
	 /vnHqO4dJw7Zar3uKevolNYdW5iuC3JB7JkNALtDF0Y2YXyT/74NQh678evIDPG206
	 l7sQthxx8vHMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A2E924FFF9;
	Fri,  4 Dec 2026 19:40:27 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 04 Dec 2026 20:40:27 +0100
Subject: [PATCH] btrfs: do not split COW direct writes at old extent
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
Message-Id: <20261204-btrfs-cow-dio-extent-split-v1-1-7d0b7e2b2bc6@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywrCMBCF4Vcps3YwDdKFryIucpk0I5KUTKyF0
 nc3scv/cPh2ECpMAvdhh0IrC+fUYrwM4KJJMyH71qCVnkatbmhrCYIuf9FzRtoqpYqyvLmimYL
 yxo7Keg8NWAoF3v7443m2fOyLXO1if1gjhLaY5GKfTnuO15ALpmbDcfwA4fLEAKIAAAA=
X-Change-ID: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8046;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=JWc33yDxhjCXdQZW5CNZ8EXPJXBVKZJtDX4+22zV+jk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxhcW13pvkxAb+1Pz757fryWEHA7YbfWbvn3IyVnPVIy
 UXiqeCrjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzkxnaG/+XzPgp8PVC/4Vmd
 4YdVvSnHDfW26S41dfHnmZP3+7zexgiGv9ImD7S+R+0uEtyV9HxOiri54fGKOY05tzdsO9ISMvN
 tERMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

btrfs_dio_iomap_begin() ends every mapping at the end of the extent map
that contains its start offset. A read and a NOCOW write must stay within
that extent, but a COW write does not use it: it allocates a new extent for
the whole mapped length. Ending the mapping there makes the new extents
copy the boundaries of the old ones, so a sequential direct IO rewrite of a
file that small random direct IO writes have fragmented allocates one new
small extent per old one. The file never gets large extents again, and
every write pays for one extent reservation, ordered extent and bio per
old extent.

From 6.15 to 7.2 this only affected nodatasum files, because direct
writes to files with data checksums fell back to buffered IO after
commit 968f19c5b1b7 ("btrfs: always fallback to buffered write if the
inode requires checksum"), and writeback built large extents again.
Since commit e9b7b9d9e78e ("btrfs: use IOMAP_DIO_BOUNCE flag instead of
falling back to buffered IO") in 7.3 those writes go direct again and
keep the fragmentation.

Let a COW write extend its mapping over the following extent maps, up to
the first preallocated extent, which the write must fill instead of
allocating new space, or compressed or inline extent, for which direct
IO falls back to buffered IO as before. Reads, NOCOW writes and writes
that could not reserve data space up front (NOWAIT writes, or no space
left), which can only be done as NOCOW, keep the old limit. The walk is
capped at 256 extent maps per mapping, so that a mapping cut short by a
fragmented free space does not make the next one walk the same extent
maps again without end.

Measured in a 6 vCPU QEMU guest on a 16 GiB virtio disk (a file on the
host's NVMe drive), on a fresh btrfs mounted with noatime and
compress=zstd:1 (direct writes always create uncompressed extents): a
4 GiB file gets 20 s of 8 KiB random direct reads and writes (70/30,
queue depth 16), then 20 s of 1 MiB sequential direct writes (queue
depth 4). Three runs per kernel, alternated:

                          before          after
  rewrite MiB/s           73, 84, 82      856, 1002, 1134
  MiB dirtied (vmstat)    4060 to 5117    188 to 284

No buffered writes run in this test, so the dirtied pages are btrfs
metadata: before the fix, the rewrite dirties more metadata than it
writes data. Writes to the fresh file run at 786 to 1262 MiB/s before
and 1094 to 1451 MiB/s after, a difference within the spread between
runs.

Fixes: e9b7b9d9e78e ("btrfs: use IOMAP_DIO_BOUNCE flag instead of falling back to buffered IO")
Cc: stable@vger.kernel.org # 7.3+
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
The fstests test for this is posted to fstests@ at the same time:
"btrfs: test that a direct IO rewrite does not keep old extent
boundaries" (btrfs/366).

Tested on btrfs for-next d7a35bfad4 (github.com/btrfs/linux) in a QEMU
guest, kernel built with KASAN, lockdep and CONFIG_BTRFS_ASSERT:

- btrfs/366 fails without this patch in 3 of 3 runs: the file keeps all
  2058 file extent items after the sequential rewrite. With the patch it
  passes 3 of 3 runs, with 8 items left. A simpler version that only
  skips NODATACOW inodes fails the second half of the test (on misc-next
  4927a8fb73): it replaces the preallocated extent with a new one.
- fstests -g quick with and without the patch, on misc-next 4927a8fb73
  (the patch was rebased since; nothing in it changed, and under it
  direct-io.c changed only on an allocation error path): 951 tests
  started on each kernel, the same ones skipped. Both kernels fail
  btrfs/030, 031, 113, 116 and 318, and generic/131, 571, 786 and 787;
  btrfs/366 fails only without the patch. btrfs/142 and 143 were left
  out: they hang on both kernels here, because the test finds no stripe
  offset for the file and then retries its mirror read forever.
  btrfs/232 failed once with the patch, on the qgroup.c:1909 warning
  ("to be deleted qgroup 0/385 has non-zero numbers, rfer 126976"). It
  fails the same way without the patch: in 91 runs per kernel it failed
  4 times without and 3 times with the patch.

A COW write still stops at a compressed extent, and the next mapping
falls back to buffered IO there, as it does today. A full block COW write
does not need to read the old compressed extent, so it could go past it
too. I left that out to keep this fix small; is it worth a follow-up?
---
 fs/btrfs/direct-io.c | 65 +++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 64 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index ca0311e352..44c57d65c6 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -371,6 +371,57 @@ static int btrfs_get_blocks_direct_write(struct extent_map **map,
 	return ret;
 }
 
+/*
+ * Upper limit on the number of extent maps btrfs_dio_cow_write_len() walks.
+ * It bounds the work done for one mapping when the file is fragmented: a
+ * mapping that is cut short by the extent allocation would otherwise make
+ * the next mapping walk the same extent maps again.
+ */
+#define BTRFS_DIO_COW_MAX_EXTENT_MAPS	256
+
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
+ */
+static u64 btrfs_dio_cow_write_len(struct btrfs_inode *inode,
+				   const struct extent_map *em, u64 start,
+				   u64 len)
+{
+	const u64 end = start + len;
+	u64 cur = btrfs_extent_map_end(em);
+	int nr = 0;
+
+	while (cur < end && nr++ < BTRFS_DIO_COW_MAX_EXTENT_MAPS) {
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
+	}
+
+	return min(cur, end) - start;
+}
+
 static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 		loff_t length, unsigned int flags, struct iomap *iomap,
 		struct iomap *srcmap)
@@ -512,7 +563,19 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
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
base-commit: d7a35bfad47f033380f6f6d42d186adc1d9fe406
change-id: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


