Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797766262;
	b=q3skkCeRA7Olkx4DSrosmC3UwzSGTfT5U3yP9fFFmuWCQQF7AcDciFDE8Sqffuf5/0Er
	 6J8dy3h4xO1Ao6ASOzAC0yCPs7m1MmMa0qsbqTI7kE6gL1mHqFAV1nJ/gCV5di/EzT873
	 bK7X8K/ZfCsjsJvb1THIEpKvynDzfM4pLc44v56HIlRlj5tt/0B1MKp47bd1VNR8KJ7ZK
	 7FuwHD7DDJC4MlWz25YrxhEIIOrA9OBGQGDz2gx9EY4oc0fCa4m5PQD3NRUVUgygUhsve
	 Hvd1juXSLuZkjyCDp63ExOi1MNKvBfnc1+dtj2rCy4nGj1a4Ngw4sBWDsBTQ5Ic01tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766262;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZJ+rtBk6Lfc9aOCI+nPmmN2U8XWRRMLaqkNg/Kc59Qs=;
	b=G2Rr3LvAaC8CvJw1yHAbujxvYDXjEvak9sFe+1XC+Sh41m3FNpGuNlkpyAwB60v1eGmL
	 xc2c9M3jB0gl7HaQIavd+UxobEor/IMy4FH2TpunQbOk0ROy9jgbO0kJbyvL2vTwB7nLf
	 WKlZdlI8gcbyVXYObbYeJ9T8IpQJXTGMYTr1g9PSB47lbOnk5wg6ZWyutvIAdhE9REHmX
	 Dh+cj2g3vpHx5yJkUH0SzxkzaxPEAly8kHvJXLIeWO6173OBRlRjTY6M7tWrkUKBBrGKT
	 jghuHNuJYKRWwu5Te3g9cU4u9qLLOxAT4dN5o7OrLcsxgHI7L45g+UwjRZJoSZVlL0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh8myNS+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69603606A335
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 11:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh8myNS+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797766262;
	b=CI9a10U3P7F8w8eksZjPPYQ8WvBLoSkz6hK76A4XomED3B4tDn9WY3htiOeDexm98il0
	 E5kVFHLzcArbSKPpEdsFpuFKq6Sef6otakW4r00cjT2XbP4403erBMlVX8cIRHnMWcwOV
	 j8vEXAR+ZzhB5W9yJ8D5kyUjlKZP5AwFeCXROKEnqJABotb3NExAsfBrwDGB4pKjEq5TS
	 jIbqYEyDgB0ebVeWVaNJ5gGF4dQ0wWuGRGN8ZWr/qzBHRB4z1mxLhl+FrbTBKvoKTTkP3
	 kspyX0sxFAYZJoBTngD7tIBQNSYmIaiw/xOx8L9QHiAvdO+Nb5ZlLrzx/pJKW4cfGLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797766262;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZJ+rtBk6Lfc9aOCI+nPmmN2U8XWRRMLaqkNg/Kc59Qs=;
	b=EWu5smIW0vyo/bdyl8P/fWpifSHrbSUeoBHCbtOyofJneRCzCyfwWJ3siuQhFzFpinPN
	 xWy5pXG32sjcJqGikftH98lU2shdHOS48svXRjOW1nOtst6h9c2j2iFsbTp3wARZo5KMf
	 m0cNUAHZp6pdn5CuKU3ejrPfzE8avcu9qou1FJu/ZrfXy2Je9AMUtwYQLEVzXg6LMsXQy
	 tImrXcsBiJSM/Rou50D6QczfBcOih3C2VCHcQAUsZcnwUOy+aQasDgpaPkVzRZVWnbXvE
	 sBIBXu/8SeFseeyxmlSj9TKJ8cRZnPx9lKfzdroow/Xkr7RqyDwH66Ske6tBe/VRF/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A7B931F000DC;
	Sun, 20 Dec 2026 11:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766262;
	bh=ZJ+rtBk6Lfc9aOCI+nPmmN2U8XWRRMLaqkNg/Kc59Qs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kh8myNS+Ia5/JiagSqDk/Ke0NA3mF5cIT78VZLVs+A4kcn3pksN1QN1U+B0V/5gtq
	 RXy8/XKuotiv7G8hb+NgUpP34WjvW+Q10vF0Ft0w0qHY+ZlWBG8npCh8hC4veZnCmD
	 MUlNnwqYYNQgyMeirfwrqwvV6DguBvHlpKOKfWKtHysez7foDg4SNseF3Z+Slc0wrV
	 ZUujpCdwu+CYuhFDajDmjjsxAKgCdrm3g7yX5gGrUlXQJ8EViBK/ds5FEBqdMY7CGL
	 Kx1HH7oe7nqAKiK8+pd3beGH50EIItpdOaLLRJu8OzXIeYu6i9iO9t+m8o0pyB+g4J
	 /Pq413mFumjkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BDF255C90;
	Sun, 20 Dec 2026 11:31:01 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 12:30:57 +0100
Subject: [PATCH 3/3] btrfs: send: reuse the clone source leaf for
 consecutive extents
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
Message-Id: <20261220-perf-btrfs-send-clone-source-v1-3-471cfc8a64a4@gmail.com>
References: <20261220-perf-btrfs-send-clone-source-v1-0-471cfc8a64a4@gmail.com>
In-Reply-To: <20261220-perf-btrfs-send-clone-source-v1-0-471cfc8a64a4@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797766259; l=4058;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=Ay48BveLcb8iRxemqFGx7BBWQZKHlzmdcdsc6U20nDk=;
 b=gyDMTiFaQHthIRbGzR0MiJDu720Kaz+/5zh2mEOKvt6lsGjhV1osPoifKinpkwrO9LdWNb48P
 tRh/meGjaQfA9WzOr5x4UreYxnVTy6LurPHGydI2R1goczlQh4xs8Lc
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

When successive clones read consecutive file extent items from the
same source inode, clone_range() searches the tree and copies the
same leaf for each item.

Keep the path from the previous lookup. A search with need_commit_sem
leaves a private copy of the leaf with no tree locks held. Release it
when the cached inode or commit root changes.

Use the next slot only when its key exactly matches the source inode,
type and offset. Otherwise fall back to the full search, including the
previous slot check for an extent covering the requested offset. Keep
the existing checks on extent contents, source size and how far the
receiver has progressed when cloning within the send root.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 fs/btrfs/send.c | 43 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 38 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/send.c b/fs/btrfs/send.c
index 6daf6a2f3d1c9f..d1e38bf0f41a47 100644
--- a/fs/btrfs/send.c
+++ b/fs/btrfs/send.c
@@ -94,6 +94,7 @@ struct clone_source {
 	u64 root_gen;
 	u64 size;
 	struct fs_path *path;
+	struct btrfs_path *extent_path;
 };
 
 #define SEND_MAX_NAME_CACHE_SIZE			256
@@ -5758,6 +5759,8 @@ static int prepare_clone_source(struct send_ctx *sctx, const struct clone_root *
 
 	if (src->path)
 		fs_path_reset(src->path);
+	if (src->extent_path)
+		btrfs_release_path(src->extent_path);
 	src->root = root;
 	src->ino = clone->ino;
 	src->root_bytenr = start;
@@ -5767,11 +5770,37 @@ static int prepare_clone_source(struct send_ctx *sctx, const struct clone_root *
 	return 0;
 }
 
+/*
+ * Searches with need_commit_sem leave a private copy of the leaf and no
+ * tree locks. When cloning consecutive extents, the exact source key is
+ * often in the next slot. Otherwise do the normal search, including the
+ * check for a covering extent in the previous slot in clone_range().
+ */
+static int find_clone_extent(const struct clone_root *clone, const struct btrfs_key *key,
+			     struct btrfs_path *path)
+{
+	struct extent_buffer *leaf = path->nodes[0];
+	int slot = path->slots[0] + 1;
+
+	if (leaf && slot < btrfs_header_nritems(leaf)) {
+		struct btrfs_key next;
+
+		btrfs_item_key_to_cpu(leaf, &next, slot);
+		if (btrfs_comp_cpu_keys(&next, key) == 0) {
+			path->slots[0] = slot;
+			return 0;
+		}
+	}
+
+	btrfs_release_path(path);
+	return btrfs_search_slot(NULL, clone->root, key, path, 0, 0);
+}
+
 static int clone_range(struct send_ctx *sctx, struct btrfs_path *dst_path,
 		       struct clone_root *clone_root, const u64 disk_byte,
 		       u64 data_offset, u64 offset, u64 len)
 {
-	BTRFS_PATH_AUTO_FREE(path);
+	struct btrfs_path *path = sctx->clone_src.extent_path;
 	struct btrfs_key key;
 	int ret;
 	u64 clone_src_i_size;
@@ -5795,9 +5824,12 @@ static int clone_range(struct send_ctx *sctx, struct btrfs_path *dst_path,
 	    len == sctx->send_root->fs_info->sectorsize)
 		return send_extent_data(sctx, dst_path, offset, len);
 
-	path = alloc_path_for_send();
-	if (!path)
-		return -ENOMEM;
+	if (!path) {
+		path = alloc_path_for_send();
+		if (!path)
+			return -ENOMEM;
+		sctx->clone_src.extent_path = path;
+	}
 
 	/*
 	 * There are inodes that have extents that lie behind its i_size. Don't
@@ -5833,7 +5865,7 @@ static int clone_range(struct send_ctx *sctx, struct btrfs_path *dst_path,
 	key.objectid = clone_root->ino;
 	key.type = BTRFS_EXTENT_DATA_KEY;
 	key.offset = clone_root->offset;
-	ret = btrfs_search_slot(NULL, clone_root->root, &key, path, 0, 0);
+	ret = find_clone_extent(clone_root, &key, path);
 	if (ret < 0)
 		return ret;
 	if (ret > 0 && path->slots[0] > 0) {
@@ -8356,6 +8388,7 @@ long btrfs_ioctl_send(struct btrfs_root *send_root, const struct btrfs_ioctl_sen
 
 		kvfree(sctx->clone_roots);
 		fs_path_free(sctx->clone_src.path);
+		btrfs_free_path(sctx->clone_src.extent_path);
 		kfree(sctx->send_buf_pages);
 		kvfree(sctx->send_buf);
 		kvfree(sctx->verity_descriptor);

-- 
2.56.1


