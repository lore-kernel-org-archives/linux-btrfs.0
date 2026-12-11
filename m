Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998978;
	b=r50EATqrP37NqFiUXcus2ZYUSCTh6jP9HWDDBPQ58niPvYU5d8y0iqbRYB6hlYEzWRDS
	 lbKZ1rzIV7Fe9H+DfAKft4xwHYaSEDJOt6V+r49d0sTITnKt/rhizpbMdTNZ69Gj7UBb3
	 XyUn6uZ2MIpr0vKbeF9mds899pq5bZzKZFa/aTczoXATdNw2VhBCPSvqW0Y5Ny3slMTxo
	 kTJtrL5bhsDLJNbjIzDpXJ9N06bdP8CYlQk/JN6/bNbck/jkQ/oNghdlX1lrAtk5wOFqt
	 aw2txKOcsReTwUQqsdTaSN77aqe7mHWj06MvtRVFd1qPphfTZX2C5txOS7BvCU7cGoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998978;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5grWYGGB565T2JctvGOY0dx7h3OXv3hMDSdXF5AmBFg=;
	b=ENd2Xq7UoGTD63idtt9FYHtOy8U5h4Ecw8mZH9Pqjg5PNLczM80sePHbxhhzc9Vrh027
	 EJSBtjrXDtlpUFewyUQC2fTQbe2vRkIqcDYtnqbJ88w4dacQ9oLNbBGzSIdFggYfRWbRF
	 6Ho5z9QmTxh/zFzDGxeWe8o7v4qvXYq3D/RtxGEdT2oEPZTpJ/7E1zOCNaxCAMrWnmalu
	 ez7UUdBrZP1fPoEzCzYAxE0XhYtQCRnPwDQHSEHeJR71yuxoRqrraZwZDU9OGEWEByTXP
	 XjToDrPD22cSiH17Y4HsoduLCrol0ccP6WPb1cNM6gfWeL9gGbYVLWrSh5jyeNGuKIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkM7abIX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0F5606A329;
	Fri, 11 Dec 2026 14:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkM7abIX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1B81F00A1C;
	Fri, 11 Dec 2026 14:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998978;
	bh=5grWYGGB565T2JctvGOY0dx7h3OXv3hMDSdXF5AmBFg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kkM7abIXxh9LRlSIcB3PD6Wn7wys0mcMTWepyDFDI6VGXg0G0n7ne5j1O5P4QBnYO
	 ZQU8kQPwBFr62DgsmNuttRl0cnyyPuqmFqoWR9reyXa1FFXuB67oJS5ZKaaNBpjoSP
	 wdzbAIfDFOk51F0OHoC1fRP2a23I2DcqM1CuHJQ3SaPLqsCO9ykbUtsudeJF501itt
	 JZM0vYnYPHRTXbdBdTGu7sip1oMqclbCEbqgJb8AjnxvnJK0jR6hw8WmMlpkwelH8F
	 EwtI8keYPUQNgQOWX0mV/f3J1E19/fZEUcHZgqn4VCNmKsh4l4oeIK4Id0WKa7iGLP
	 IdMgoeXocpneg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 11 Dec 2026 15:22:19 +0100
Subject: [PATCH 3/5] namespace: treat an invalidated name like a removed
 one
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-work-mount-trap-invalidate-v1-3-09daaefa03f1@kernel.org>
References: <20261211-work-mount-trap-invalidate-v1-0-09daaefa03f1@kernel.org>
In-Reply-To: <20261211-work-mount-trap-invalidate-v1-0-09daaefa03f1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6646; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Y1w1n9hxBKhc9qdulcKhUhg5X1VHfHvMsQWUrk6Gk0w=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrHAczJgksTCkejXqmizwVAWzK4RKXn/I05Cmbo
 PV+gBgRBGCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxwHMwAKCRCOsFbVPuyx
 LV9EEADQrNnxUgk5+JOIeHUmYE99IR1xKvJBmMod2i2MbtxkzkDWmYq8PVp0oDM314kTYzNetUc
 PrLWM6Ow3VRAoOltt+QFS+s+5te2DNAjW0ugpBUyes9eT6CaEdt3JV5m7Cm0xTs5gPbpIScyM6a
 bE+EleSWiTkC3xRpHX3tZzGB+f/YEPW5vd+QmemqbWdlxP0qvZk84glzDluY+7qS04bTYnLyqd1
 5+y8q5Cjn7UsI54wz4aPhH+i50mLZ/vtp/WINM9VgKSgIxEzN2l8nIAWnf0Z1Wzu91/Q3lwAz75
 /a17shAJtM6oJRJpGAkWT9VoaZh0ofsJ8Po7N6iPb7CAtVSMDepS8nTebUsjBp9idGTt23BGRhE
 e/UeukDNgYKQE63ykaM4Zyj1oLS64E52nVeApmaNG6YmscGTEWt79AqE73dL9tpSf+Ai80ot6jp
 F3r2tN3U6WN+7so0KnJpKD4yoX8gSqM+T0O/mzZ1xNiSuzHrSYtFMphFTnyXX6Yh+XH0CBCnSYG
 AfBE6OkGRM7e5n1jKZlEL16rwGHXx+Rl3YqXr7/0S5+kcrfoAdU3tT74RUOXLFCdtPJzztZm//j
 LMWSDpJ6ElTs3E38sldTCNq+mbDUySZGmho//28PdirTv8f4S+sOrITuN6a3joor4SRzi1Ortun
 xKw1lwac5MpUh8Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Currently, __detach_mounts() only marks a name with DCACHE_UNCOVERED and
leaves the mounts on the root of their parent alone if dont_mount() was
called before. But d_invalidate() gets rid of mounts as well and in a
lot of cases it gets to the name first:

- a ->d_revalidate() that fails because the name is already gone on the
  server
- FUSE_NOTIFY_DELETE
- btrfs subvolume deletion and the kernel removing its own files through
  __simple_recursive_removal()
- a d_invalidate() that looked at cant_mount() before dont_mount() was
  called

Then nothing is marked and all mounts on the name go. A walk that found
the name before steps onto what the mounts covered. And the mount on the
root of a bind-mount of the name goes away too and the bind-mount shows
what it covered for as long as it exists. That doesn't even need a race.

d_invalidate() can't tell a removed name from a stale one. So stop
asking. Mark every name that is unhashed in __detach_mounts() and leave
the mounts on the root of their parent alone no matter who calls it.

For a stale name a walk that races with d_invalidate() now gets -ESTALE
and we retry it with LOOKUP_REVAL which finds whatever the name is now.
And a mount on the root of a bind-mount of the stale object stays. The
mounts reached through the name go as before.

find_submount() now skips marked names instead of cant_mount() ones as
whatever is left on them is mounted on the root of a parent. A marked
name only gets a new mount through it once it is hashed again and
mnt_set_mountpoint() clears the mark then so the next d_invalidate()
takes it.

Fixes: 8ed936b5671b ("vfs: Lazily remove mounts on unlinked files and directories.")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/dcache.c            |  4 ++--
 fs/namei.c             |  4 ++--
 fs/namespace.c         | 25 ++++++++++++++++++-------
 include/linux/dcache.h |  2 +-
 4 files changed, 23 insertions(+), 12 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 976d3a48aa31..b2a2c0156213 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1884,8 +1884,8 @@ void shrink_dcache_for_umount(struct super_block *sb)
 static enum d_walk_ret find_submount(void *_data, struct dentry *dentry)
 {
 	struct dentry **victim = _data;
-	/* Skip mounted and removed but still mounted dentries. */
-	if (d_mountpoint(dentry) && !cant_mount(dentry)) {
+	/* what is left on an uncovered name sits on the root of its parent */
+	if (d_mountpoint(dentry) && !(dentry->d_flags & DCACHE_UNCOVERED)) {
 		*victim = dget_dlock(dentry);
 		return D_WALK_QUIT;
 	}
diff --git a/fs/namei.c b/fs/namei.c
index a30c63d1fd48..41873bb39c33 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -1580,7 +1580,7 @@ enum walk_flags {
 };
 
 /* see __detach_mounts() */
-static inline bool mountpoint_removed(const struct path *path)
+static inline bool mountpoint_uncovered(const struct path *path)
 {
 	return unlikely(READ_ONCE(path->dentry->d_flags) & DCACHE_UNCOVERED) &&
 	       d_unhashed(path->dentry) && !path_mounted(path);
@@ -1633,7 +1633,7 @@ static int __traverse_mounts(struct path *path, unsigned flags, bool *jumped,
 			}
 		}
 
-		if (!(walk_flags & WALK_HELD) && mountpoint_removed(path)) {
+		if (!(walk_flags & WALK_HELD) && mountpoint_uncovered(path)) {
 			ret = -ESTALE;
 			break;
 		}
diff --git a/fs/namespace.c b/fs/namespace.c
index 0d7447db40f7..078b1e8a52d3 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -1110,10 +1110,19 @@ void mnt_set_mountpoint(struct mount *mnt,
 			struct mountpoint *mp,
 			struct mount *child_mnt)
 {
-	child_mnt->mnt_mountpoint = mp->m_dentry;
+	struct dentry *dentry = mp->m_dentry;
+
+	child_mnt->mnt_mountpoint = dentry;
 	child_mnt->mnt_parent = mnt;
 	child_mnt->mnt_mp = mp;
 	hlist_add_head(&child_mnt->mnt_mp_list, &mp->m_list);
+	/* mounted on through the name again, see find_submount() */
+	if (unlikely(READ_ONCE(dentry->d_flags) & DCACHE_UNCOVERED) &&
+	    reached_by_name(child_mnt)) {
+		spin_lock(&dentry->d_lock);
+		dentry->d_flags &= ~DCACHE_UNCOVERED;
+		spin_unlock(&dentry->d_lock);
+	}
 }
 
 static void make_visible(struct mount *mnt)
@@ -2127,12 +2136,15 @@ static int do_umount(struct mount *mnt, int flags)
  * A cover on the root of its parent dies with the parent like an fd
  * would for regular mounts.
  *
+ * Only the mounts reached through the name go. The ones on the root of
+ * their parent and their covers stay with the parent, whether the name
+ * was removed or d_invalidate() took it.
+ *
  * The caller may hold dentry->d_inode->i_rwsem.
  */
 void __detach_mounts(struct dentry *dentry)
 {
 	struct pinned_mountpoint mp = {};
-	bool removed = cant_mount(dentry);
 	struct hlist_node *node, *n;
 	struct mnt_cover *cover;
 	struct mount *mnt;
@@ -2145,20 +2157,19 @@ void __detach_mounts(struct dentry *dentry)
 
 	/*
 	 * The name goes first, what covered it goes second. A walk that
-	 * found a removed name before won't find the mounts anymore and
+	 * found the name before won't find the mounts anymore and
 	 * DCACHE_UNCOVERED makes it fail instead of stepping onto what
 	 * they covered.
 	 */
 	spin_lock(&dentry->d_lock);
-	if (removed)
-		dentry->d_flags |= DCACHE_UNCOVERED;
+	dentry->d_flags |= DCACHE_UNCOVERED;
 	__d_drop(dentry);
 	spin_unlock(&dentry->d_lock);
 	event++;
 	/* the mounts after the pin still need a look */
 	while ((node = mp.node.next)) {
 		mnt = hlist_entry(node, struct mount, mnt_mp_list);
-		if (removed && !reached_by_name(mnt)) {
+		if (!reached_by_name(mnt)) {
 			/* it stays, move the pin past it */
 			hlist_del(&mp.node);
 			hlist_add_behind(&mp.node, node);
@@ -2169,7 +2180,7 @@ void __detach_mounts(struct dentry *dentry)
 	}
 	hlist_for_each_entry_safe(cover, n, &mp.mp->m_covers, pin) {
 		/* same rule as for the mounts above */
-		if (removed && cover->root)
+		if (cover->root)
 			continue;
 		drop_cover(cover, &ex_mountpoints);
 	}
diff --git a/include/linux/dcache.h b/include/linux/dcache.h
index 8d2cd58de947..933cef70af26 100644
--- a/include/linux/dcache.h
+++ b/include/linux/dcache.h
@@ -239,7 +239,7 @@ enum dentry_flags {
 	DCACHE_DENTRY_CURSOR		= BIT(25),
 	DCACHE_NORCU			= BIT(26),	/* No RCU delay for freeing */
 	DCACHE_PERSISTENT		= BIT(27),
-	DCACHE_UNCOVERED		= BIT(28),	/* Removed name that lost its mounts */
+	DCACHE_UNCOVERED		= BIT(28),	/* Name that lost its mounts */
 /* 29, 30 free */
 	DCACHE_PRIVATE			= BIT(31)	/* fs-specific flag */
 };

-- 
2.53.0

