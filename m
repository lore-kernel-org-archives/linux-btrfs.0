Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598823;
	b=PaQuPMWhuUIVa9meqInoGD03mZmnjqbSZp//dAs+BG7VE6oZmF7gbpWFturjBJ30Xjm7
	 Jy5trrVB7acWoI2aWYoQ9kReLnrAEwdgfot/yyyRaJ8/CINodU6V16ZB7eBZHP+lNxMOP
	 urXcLf59h8qjKDnFyiHV0DVOxH65Uk05ibV9NqaVJx8qt/ljWp0U4HbyJFP+5QcWmMIdA
	 U47hpKin5cD6sZ6HN2o3iHi+BNLBq9p3WIPEQYxjpKTzsKb3owWwet+vXjUgJoBVMRXdi
	 zvTZ4O6EmqginlWuKThhLL1/cYdHsgrt2vjNfPoPFKwrLVrTPjwxmVfDvR4Q9O0p6tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598823;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NnSROZS27KeIlJetpXf9z9uHuJARkpf2irSlAe1/lhA=;
	b=j9ZwvCYi2RjmKn5YInmlnvp/y+FrmzWxogEsDMhEsRj2dMX1rR0/VrD7DN2aLfBdawAE
	 s800cBbiFug8UGzI8BiUBQY6QKHugsS0mhX9evSzdsyg3ZMxBXRAPJ3HL8AzXtld/S40T
	 y8iLLaokKe0dG6tg8Bxbo8erSa+za1rlri5g6+o+bn6pJUM4WzJIQFWNZYqc0ubON3Gha
	 QjAkdACo3y8B7VFuEfDtT7Qavtq1qwznY1xzlNrpIep2gezYz6uBGhmnTYmcQxu7SEGiY
	 8Le4kNF3S0YrtNYkQh3p0QgJCM4vGvGmYBFXeBsNFDevIhW/xBp2GSXKJBH49z/tYLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOIuklIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D884A606A6BA;
	Fri, 18 Dec 2026 13:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOIuklIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5CE1F000DB;
	Fri, 18 Dec 2026 13:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598823;
	bh=NnSROZS27KeIlJetpXf9z9uHuJARkpf2irSlAe1/lhA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lOIuklIGXjrPAeD2DWh36YHoWKkDALrKqYG7MEiwQLjItmz4jZSqRMDq9plLjJGFY
	 QHPNBHNQI5JMj6pkg1AVCLZmONvVU+/r1p5UJ3EN2ljf+ibc693fBJ/YsLpSqfj98d
	 uDuk8nO0fgshLujP6DQXkIi/wJeHKd0JzwzUcZxQIFb7Z6qymoBCkDuJeVHEEeA16H
	 3/IklPDzuclCxOmW1giYoJDOMDwBYOslZceO00DG3JneL9c7UQjEAaSMgu14hXstmD
	 vJc+up6aSLzPqQOx8pqmvONWc2F2hXBZkYB5JsOVEDDmtHJHIf0vKyS2WqBxMcH7JX
	 cwixQtRpaif/Q==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 13:59:54 +0100
Subject: [PATCH v2 3/5] namespace: treat an invalidated name like a removed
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
Message-Id: <20261218-work-mount-trap-invalidate-v2-3-39cc891d60eb@kernel.org>
References: <20261218-work-mount-trap-invalidate-v2-0-39cc891d60eb@kernel.org>
In-Reply-To: <20261218-work-mount-trap-invalidate-v2-0-39cc891d60eb@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=9385; i=brauner@kernel.org;
 h=from:subject:message-id; bh=P6VPzif5isOUkrNUMeIFQIfxM1rvI7UJgL9it88flnE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJS5YJpzHbD44UksuQH1sLrLzr0ppRUQyeIGqR
 ZL3X1LyzemJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayUuWAAKCRCOsFbVPuyx
 LUq7D/9Xw27vlVuRJVxF033yGkJalZNOHjCs7ftN92bSlWYStArACcpHBxjvTxDvwTSuoYhnG6F
 U4BsUBpB/sqO91sdb8BZ95Z4harJQ90pXAPDkAaFZxJRMH9xIUcoRTIkAE3BHlfRx5w0DHMyMAz
 h3ouQKoCFQPMKLl+Xm2RYncMM2JngyCDx5ManNo+naxzRhDFxJs5RNMHfZ1Z5EqqV1eX24zd19T
 l3NQHhR724fCE2rNTYDmOCCxckRXH8TCKjCMpVhU6idNQdCV0hhKbYtp9vDXVk5V+ER6NgLXuKn
 RIo5p2Rcf0WcxpIV5onAFKAR81bbJYfQIhaLO747dPZrzlJFByWO0HfSewKde/1v9LRMRBey5rS
 l3VTc6h+IyGxamCDQevWDBdPBcbmZkU928+e/FadspfeV8hAPUWIkuNORlIJbkcoS1bw8/DVqQD
 AcBROa/urv3p7zPgO/rAdn5qWjUN1K6Uddo7vd6IWNa+u5UEkV1fNDOuTSc1NGAw4QfFv6RD7nM
 TuYkLJFk2JM6xMbj4Fb2Dq050M/JOGaza8k+LXdt3XN1qZlpRd5VUgETPt2N1JgH7uIV9E5PMfG
 OPbi1zXsYnVuLp+FphmXIqg3xbpz2lawxX5eJdlQ2XTHHTxdoltcegUpkrd8ZJVx9kyO2x/vQC9
 Kqnt7GHC9ZhMs/w==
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
whatever is left on them is mounted on the root of a parent. We clear
the mark when the name is hashed again with nothing mounted on it. A
removed name keeps it until d_delete().

The mounts that stay keep DCACHE_MOUNTED on a name that is unhashed or
below an unhashed directory. So get_mountpoint() can't skip the checks
in d_set_mounted() for a dentry that is a mountpoint already anymore.
Do them for every mount and clear the mark in there so the next
d_invalidate() takes the new mount. Leave the mark of a removed name
alone in there as well. d_set_mounted() still fails for those here but
not anymore after commit aad0a8ec0312 ("namespace: allow bind mounts of
ephemeral procfs files again").

Fixes: 8ed936b5671b ("vfs: Lazily remove mounts on unlinked files and directories.")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/dcache.c            | 17 ++++++++++++++--
 fs/namei.c             |  4 ++--
 fs/namespace.c         | 55 +++++++++++++++++++++++++++++++-------------------
 include/linux/dcache.h |  2 +-
 4 files changed, 52 insertions(+), 26 deletions(-)

diff --git a/fs/dcache.c b/fs/dcache.c
index 976d3a48aa31..a512739ad4c2 100644
--- a/fs/dcache.c
+++ b/fs/dcache.c
@@ -1643,6 +1643,9 @@ int d_set_mounted(struct dentry *dentry)
 			dentry->d_flags |= DCACHE_MOUNTED;
 			ret = 0;
 		}
+		/* it gets a mount again, see find_submount() */
+		if (!cant_mount(dentry))
+			dentry->d_flags &= ~DCACHE_UNCOVERED;
 	}
  	spin_unlock(&dentry->d_lock);
 out:
@@ -1884,8 +1887,12 @@ void shrink_dcache_for_umount(struct super_block *sb)
 static enum d_walk_ret find_submount(void *_data, struct dentry *dentry)
 {
 	struct dentry **victim = _data;
-	/* Skip mounted and removed but still mounted dentries. */
-	if (d_mountpoint(dentry) && !cant_mount(dentry)) {
+	/*
+	 * What is left on an uncovered name sits on the root of its parent.
+	 * If the name comes back d_set_mounted() clears the mark for the
+	 * next mount on it.
+	 */
+	if (d_mountpoint(dentry) && !(dentry->d_flags & DCACHE_UNCOVERED)) {
 		*victim = dget_dlock(dentry);
 		return D_WALK_QUIT;
 	}
@@ -2815,6 +2822,12 @@ static void __d_rehash(struct dentry *entry)
 {
 	struct hlist_bl_head *b = d_hash(entry->d_name.hash);
 
+	/*
+	 * Nothing left on it for find_submount() to skip. A removed name
+	 * keeps the mark until d_delete() clears it.
+	 */
+	if (!d_mountpoint(entry) && !cant_mount(entry))
+		entry->d_flags &= ~DCACHE_UNCOVERED;
 	hlist_bl_lock(b);
 	hlist_bl_add_head_rcu(&entry->d_hash, b);
 	hlist_bl_unlock(b);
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
index 0d7447db40f7..c985b0c40c58 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -932,27 +932,35 @@ static int get_mountpoint(struct dentry *dentry, struct pinned_mountpoint *m)
 
 	rwsem_assert_held_write(&namespace_sem);
 
-	if (d_mountpoint(dentry)) {
-		/* might be worth a WARN_ON() */
-		if (d_unlinked(dentry))
-			return -ENOENT;
-		read_seqlock_excl(&mount_lock);
-		found = lookup_mountpoint(dentry, m);
-		read_sequnlock_excl(&mount_lock);
-		if (found)
-			return 0;
-	}
-
 	mp = kmalloc_obj(struct mountpoint);
 	if (!mp)
 		return -ENOMEM;
 
-	/* Exactly one processes may set d_mounted */
+	/*
+	 * Exactly one processes may set d_mounted. A dentry that is a
+	 * mountpoint already goes through the same checks. The mounts left
+	 * on the root of a bind-mount keep DCACHE_MOUNTED on a name that
+	 * d_invalidate() took, or on one below it. And d_set_mounted()
+	 * clears DCACHE_UNCOVERED so the next d_invalidate() doesn't skip
+	 * what is mounted here.
+	 */
 	ret = d_set_mounted(dentry);
+	if (ret == -EBUSY) {
+		read_seqlock_excl(&mount_lock);
+		found = lookup_mountpoint(dentry, m);
+		read_sequnlock_excl(&mount_lock);
+		if (found)
+			return 0;
 
-	/* Only we set DCACHE_MOUNTED and namespace_sem is held. */
-	if (WARN_ON_ONCE(ret == -EBUSY))
-		return -ENOENT;
+		/*
+		 * The final mntput() of an unmounted tree dropped the last
+		 * cover without namespace_sem. DCACHE_MOUNTED is gone with
+		 * it and only we can set it again.
+		 */
+		ret = d_set_mounted(dentry);
+		if (WARN_ON_ONCE(ret == -EBUSY))
+			return -ENOENT;
+	}
 
 	/* The dentry is not available as a mountpoint? */
 	if (ret)
@@ -980,6 +988,9 @@ static void maybe_free_mountpoint(struct mountpoint *mp, struct list_head *list)
 		struct dentry *dentry = mp->m_dentry;
 		spin_lock(&dentry->d_lock);
 		dentry->d_flags &= ~DCACHE_MOUNTED;
+		/* the mark is for a name that is gone, see __d_rehash() */
+		if (!d_unhashed(dentry) && !cant_mount(dentry))
+			dentry->d_flags &= ~DCACHE_UNCOVERED;
 		spin_unlock(&dentry->d_lock);
 		dput_to_list(dentry, list);
 		hlist_del(&mp->m_hash);
@@ -2127,12 +2138,15 @@ static int do_umount(struct mount *mnt, int flags)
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
@@ -2145,20 +2159,19 @@ void __detach_mounts(struct dentry *dentry)
 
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
@@ -2169,7 +2182,7 @@ void __detach_mounts(struct dentry *dentry)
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

