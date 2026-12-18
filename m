Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598822;
	b=HtyyXkxXnecfaepUIsXYbzE+FLMWoUQUUXaBEQ11ZqPKNtTWZZ61XGOJLq9Xds52itQl
	 P7PyvYXD6USdEna65tYljve9kCyvrUd4CBYrIvj73KpKp6SE+E4GxTHAz1kft8ThzNq+X
	 HEc7uVjo6GeESaiIMBn3LgJ8mOGJoVZ9fTegSihRAM++uP1v/1ZTejTu+0E+MlifSAIDH
	 GToZ4RemH551DsjNZAEBg9F941WP1swqoNLzmx7b2zC5wNGq5fbR0GzBVIuPQhduwbHCp
	 lOHUmWkZUF9zxuu82hHFf8NzIWC09Hf5NaJu88wPepCgAw4POLMmBWsq9GB7+as8YmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598822;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zcS9jKhTSgE1u+ZKk9CjFW4Mg71oujhSSyBeS264BhE=;
	b=KzXXqJ8Ak0bD2PLA+uvXzppR4PkxvJQAV+zIZA0fZPy9+yzn/sUEhZZYnw484SINPlCD
	 F1j00jJfqVqOG41qahAASXunXX1xGmauj8wISEQ23YBDgiNdJrkC1HgNnEYfiHjL0Fz4D
	 /rTidYeVibMgvUTtNmCy7S5l0WT/Wdp6HFbxF9U7I0Jt8WU2k3A6095lIrTdbQu8FqBO0
	 UgarLuG20C7yhrDlO3G6fRw0sTAO3T6NfafIo20FPRLT66s+87/5E8ClL41rhVAmZPLbe
	 I0fSa56aRwcMWKS0fLu7krs6hKp4KDSEi+R7+sW1ERtdUIVo8A7WJh9x/BdMqhoD5Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Slvcs52g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25539606A69B;
	Fri, 18 Dec 2026 13:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Slvcs52g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3291F000D9;
	Fri, 18 Dec 2026 13:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598821;
	bh=zcS9jKhTSgE1u+ZKk9CjFW4Mg71oujhSSyBeS264BhE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Slvcs52gKIpCYsJeUKkGebMCHJ+NXEjzt5idkNamyS07cYMGNoNUwqJFapMnRepl1
	 xqIHBRitxfS4pLJEDS0RJg+MZQgXTtv7k/wwA5H4my93odGqWXonJuxb7c9pvp0wmj
	 5VCcLQ648xh02ICy7S02aSxZmFn0YWLgkyKt1dmFg8l6hBWWbMbjB8zNBOJn4zc21s
	 K+i5jC9qxcNPk3jArmzegAlXJ0pYLTagu34plqIsUZ8/82y37c64FuhWAZ1KavgCr8
	 bz4MJdMNFAXvPX+zctPZggJh4qtuztfFqLyuczb54UYm8oUI1EEXQ4NGJdBIOunaxU
	 yST1z22LHOxXg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 13:59:53 +0100
Subject: [PATCH v2 2/5] fuse: drop the mountpoint check from
 FUSE_NOTIFY_DELETE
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
Message-Id: <20261218-work-mount-trap-invalidate-v2-2-39cc891d60eb@kernel.org>
References: <20261218-work-mount-trap-invalidate-v2-0-39cc891d60eb@kernel.org>
In-Reply-To: <20261218-work-mount-trap-invalidate-v2-0-39cc891d60eb@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2012; i=brauner@kernel.org;
 h=from:subject:message-id; bh=gnDJcCReJ12zRs9BU+m6xjNJH2lhJk/i4nz61z2AgJw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJS5WLTIVWCkYKnxZhY9ow5rdzKc6PTHszkqHS
 xh86x5Tjl+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayUuVgAKCRCOsFbVPuyx
 LSglEACF3O3xlh33SQ4fVo4W7Y7EujgY/z9Pk8Fpzarw4X7VjsdDnsUd+Ub9+yhsJefBl/MJQqb
 HPqw+YMlMItbBtQ37ofWkb15zwhDxiqKZgPCBnsjKqmsscAlL4GJMELfuhmUnC/gqq4AWnT2e3L
 /R02ooyHFDo8nwNaWbpPZNKOAI7+4dvxYAmr8qpHp2BsFENcOUg5VGFX1OyWWoBgZ4M4XK87XPY
 Jk4MP49tlsWwxM/xzL5oPZTdIEKcRzlT2NMIXU5q12li+JUHCcmN1+LPMaWlT3+qSniErutWQ8u
 H+3E2KvO7IH+8Ghid9T7X/gOsJQXkaL30IktQHW43CU6Se0XnPmMAsQ8YH2VXbqMH23pJlMoj3O
 9WvSmv1U/l+tXCfmggqE6t7IQag6cCyjC02fh+Y/e+Dewky6jFyP4nzkZE7jcLBp87et10uw8yY
 tt6+Xp6SeBcagmA2M+0B/59i1Krubt/CvDYiBjxYb0127GURyC2x2LYQcVhPNxD1Jq7kxjEDYFc
 LWLlo1T5cAocAc4ZNyGffj45/9D3LHiIyrEN+S1Rd/1sHIYJWebERXRy4/nIsHy3sd3VYmXHqH3
 7JR1XS2bv21eSqU1Nk2MjaoAYOSdIWo3Hwg4T9kyLUOZFEy3lkM0/Bk5X4dyNGFFebERNwjCML1
 AH7B/nZXk72Ju3Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

fuse_reverse_inval_entry() calls d_invalidate() on the entry before it
checks anything else. Since commit 8ed936b5671b ("vfs: Lazily remove
mounts on unlinked files and directories.") d_invalidate() gets rid of
everything mounted on and below the entry. So the d_mountpoint() check
that follows can only trigger if the entry was removed before, the
server handed it out again and there's still a mount on the root of a
bind-mount of it.

The next patch keeps a mount that is mounted on the root of a bind-mount
of the entry when d_invalidate() removes the name, just as unlink() and
rmdir() already do. The check would then fail FUSE_NOTIFY_DELETE with
-EBUSY for an entry that has nothing mounted on it by name. So drop it.
Miklos wanted that whole block gone anyway (cf. [1]).

[1]: https://lore.kernel.org/CAJfpegs+o01jgY76WsGnk9j41LS5V0JQSk--d6xsJJp4VjTh8Q@mail.gmail.com

Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fuse/dir.c    | 4 ----
 fs/fuse/fuse_i.h | 1 -
 2 files changed, 5 deletions(-)

diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index da23ccd8685c..a2dfbff40922 100644
--- a/fs/fuse/dir.c
+++ b/fs/fuse/dir.c
@@ -1636,10 +1636,6 @@ int fuse_reverse_inval_entry(struct fuse_conn *fc, u64 parent_nodeid,
 			err = -ENOENT;
 			goto badentry;
 		}
-		if (d_mountpoint(entry)) {
-			err = -EBUSY;
-			goto badentry;
-		}
 		if (d_is_dir(entry)) {
 			shrink_dcache_parent(entry);
 			if (!simple_empty(entry)) {
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index ec5ccdf18a25..23c2a42ee53b 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -1196,7 +1196,6 @@ int fuse_reverse_inval_inode(struct fuse_conn *fc, u64 nodeid,
  *
  * If the child_nodeid is non-zero and:
  *    - matches the inode number for the dentry matching parent/name,
- *    - is not a mount point
  *    - is a file or oan empty directory
  * then the dentry is unhashed (d_delete()).
  */

-- 
2.53.0

