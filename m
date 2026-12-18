Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598818;
	b=mAOl22vrdFw551UYIV2rHKeQdQdavqPeOs6umJJs2LhUolZy12eoCzw7ryCaXRghSufr
	 0Bowa4Y8d60fDJJwTHtx/3CKhG3ToCG870LWt9yi1YxVmNW6oOf25VHIyZy6A/5C/kH+e
	 hU6pudvUVpKuRTROxD0waews1hSrvXzw/Z9yWkdy6sDsXpuOVtMVX3WurVRXO3WtnTGpG
	 QPm55pX6UrvYx41azrRfT/XZ0F794m6z1rpGFpARw8DZfAcgqxd8VoQ1cXdocm0lcoU4F
	 acXWCHJ4A1Qe5lV6XHusTUBN2fGZRU28nNNuOQmuINz4mTiHrZ1BMYqx4jE6hv22k6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598818;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=u7nuYueewnLSg+696vdmxOqwBCZ1e3uiTm0YCuXP6Z8=;
	b=hboGGh5m70iiFWhpoat9YnjpfCW58R01I1frCNPVFpSi9bNL/m9dnvp9Ydv4yEXAsaUA
	 llU5zUcPWyJ5xbQ5X7D1xTbqXZj8x1jIDZo10ZPhKGJMBY6mAC9NvyVKiNDYmgmRhMt26
	 LUf61oKLIAJ1+jPoTzJHhocUJ/k8Ka8CJM86KpdR1i7LQpkFXyD1V+Uxo8b8Z3lFKv9gb
	 Q70lZOPiSE2oTCQd4zhFYCCVbDBtjainEeTI6lJ0h1vpQdsIxl+FBv/T54n30bmLh2O3t
	 QLpW5o9Fu+kdi9lBCF34/2e0oMAdcMHazqS1q4K3gFGqsZUZZ0uR7NhdWeFCzV+Zv0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQhoRVst;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21680606A691;
	Fri, 18 Dec 2026 13:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQhoRVst
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD70F1F000D9;
	Fri, 18 Dec 2026 13:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598817;
	bh=u7nuYueewnLSg+696vdmxOqwBCZ1e3uiTm0YCuXP6Z8=;
	h=From:Subject:Date:To:Cc;
	b=RQhoRVstrX7kv41KFWAM4s08cN4lO2czVWSh6NvJpBGn9wi2pV6LNWGtOsvohLkse
	 NN90DIKk/S9inLdlU+floFMh1DJ/Q8BrgjeijGd9CNt6qjJ6qFb8HxIATJ+5O5BNh/
	 0O7P9EfRcwvvAaiL6xzObqauzrig3LXn1qBCHnbrJ+Pw7/RFy2KU3UCvlaxZWK8B9/
	 +9mtGDUlflCidVn9aVcbT7HATK3Pr/muFq9CweS8SfHiEkwmxiUJyI7vkZoOijaRTK
	 mcpLxI3IC1+y3V5SD0+sYd7qBPzzkXPYPhdnZBYsPnj8M0Ev1TpJzqk5fOd92h3dVB
	 Kf9V3rzOuiW2Q==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH v2 0/5] namespace: treat invalidated names like removed
 ones
Date: Fri, 18 Dec 2026 13:59:51 +0100
Message-Id: <20261218-work-mount-trap-invalidate-v2-0-39cc891d60eb@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBBFr2K6dkiLoOLKexgWQxmgiq2Z1qoh3
 F2KF3D5/v95+ZPwxIa8OG0mwRSNN84ukG83Qg9oewLTLixyme9VrhS8HN/g7p42QGB8gLERR9N
 iIKhKpYvyqItGtmIRPJg6817ll/rH/tlcSYdkTIsGPUHDaPWQoth5OGRltupTPxgfHH/Wd1Elz
 19HogIJsmoRqUO569T5RmxpzBz3op7n+QuT8CpK9wAAAA==
X-Change-ID: 20261211-work-mount-trap-invalidate-951c458c4b0d
To: linux-fsdevel@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=4630; i=brauner@kernel.org;
 h=from:subject:message-id; bh=LXtnsb0GfZuAbFInoeNk6zOVh9HsrtVpidFk2V2Quvg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJS5TrwCtNR3+66HRFLUZWDbcsloxd4FyGpjqL
 IVFR0P6/r6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayUuUwAKCRCOsFbVPuyx
 LdvKEADPlLId62L+lSXmRi/RRqd9KvOt9PLWNoEU8SysPXSaEMY7O0NVB5WxF59IiA9sUEZZGAW
 5hv/BnE/ldSTAJWYbA/4TUzsT0rp4MFjS8WHLSimDO/VZtuaOduK8q+HNuvM4E7IscaC2pTTImG
 Al1DhpNU+HJY5gclI547FGDR5OQsbnZHS1CLvCHuZFDSgeClY0VQmdpNXhZpns2tGdV6RRBI6s/
 0XQvqtHcTkr74zroSkfuUkyntkI+De4aUUmdxnM8YFRK0GvEyz+/vP23nO465/rFvWcYltZs9cv
 pIVUEPDFpZIr+EtxW7gFWUQ+hgUfGaraPrBo8eXLyg68lQXnznkzewyOKpaLqHLQvZlNDvE8UpJ
 ebciQXszKfQtbypzLlr82iw0aE0nbRsaaVF0/at+S5tP5oA6Uxt82AQfzEtI/fI2kn0DgTKSuQa
 IYXbSNC6lGPZDpyhWNlC5h3DMGox3vEvx/6vO3YL/S7PbR4oZbP7WBVYd4+urQOht/X1QsWyG3V
 77ApyjxTlZTaqcLkItwUKvHNXfnjw69PNtpiTwSqXNGHXv/Zh04x111VxCaNQQWybeCsv5l1iv6
 +S2qV/Oq8JjRLZah7jRLo250eQN/HXJ1QDSEW6GK+2vXnRv91kDRy/1gwAgWgT4EPWxqojbLmCP
 tT+caHxZYU5ocXA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

DCACHE_UNCOVERED is only raised for a name if dont_mount() was called on
it before __detach_mounts() ran. But d_invalidate() gets to the name
first in a lot of cases: a failed ->d_revalidate() on a network
filesystem, FUSE_NOTIFY_DELETE, btrfs subvolume deletion, and debugfs,
tracefs and binfmt_misc removing their own files. Then a walk that found
the name before steps onto what the mounts covered. And a bind-mount of
the name shows what was mounted on its root for as long as it exists.

d_invalidate() can't tell a removed name from a stale one so I stopped
asking. Every name that is unhashed in __detach_mounts() is marked and
the mounts on the root of their parent stay. For a stale name we retry a
racing walk with LOOKUP_REVAL and a mount on the root of a bind-mount of
it stays now. Everything reached through the name goes as before.

I looked at a few other ways to do this:

(1) Mark every name but still get rid of everything on a stale one.
    That fixes the walks but the bind-mounts still show what was
    mounted on their root.

(2) Make filesystems call dont_mount() before d_invalidate() when they
    remove a name. That doesn't help when the server removed it and we
    only notice in ->d_revalidate(). And every new caller would have to
    remember to do it.

(3) Don't unmount anything in d_invalidate() at all. That changes what
    users of every network filesystem see when a mounted-on name goes
    stale and leaves mounts behind nobody can reach anymore. That's a
    lot bigger than this.

Two filesystem patches come first. fuse would otherwise fail
FUSE_NOTIFY_DELETE with -EBUSY for an entry that is the root of a
bind-mount with a mount on top. And btrfs lets a task with its current
working directory in a deleted subvolume look up the names below it
again. No mark helps with fresh lookups so btrfs refuses them now.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Changes in v2:
- Clear DCACHE_UNCOVERED in d_set_mounted() instead of in
  mnt_set_mountpoint(). A d_invalidate() that ran between the two
  skipped the name and the new mount ended up on an unhashed name.
- Make get_mountpoint() go through d_set_mounted() for a dentry that is
  a mountpoint already. The fast path skipped those checks and let a
  mount through below an invalidated directory. Retry once if the final
  mntput() of an unmounted tree freed the mountpoint in between.
- Clear the mark when a name is hashed again with nothing mounted on it
  or when its last mount goes away. A removed name keeps it until
  d_delete().
- btrfs: Refer to the right commit in the Fixes: tag.
- fuse: Refer to the right commit and drop the mountpoint line from the
  comment in fuse_i.h.
- selftests: Add tests for mounting through an fd below a stale
  directory and for a name the server replaced. Check that the
  revalidation took the mark before the unlink returned. Bind the
  loop device with LO_FLAGS_AUTOCLEAR, skip if the loop device nodes are
  missing, avoid 64-bit atomics and fix a bunch of cleanup issues.
- Link to v1: https://patch.msgid.link/20261211-work-mount-trap-invalidate-v1-0-09daaefa03f1@kernel.org

---
Christian Brauner (5):
      btrfs: refuse lookups in a deleted subvolume
      fuse: drop the mountpoint check from FUSE_NOTIFY_DELETE
      namespace: treat an invalidated name like a removed one
      selftests/filesystems: test walks racing d_invalidate()
      selftests/filesystems: test mounts on names that a filesystem removes

 fs/btrfs/inode.c                                   |  12 +-
 fs/dcache.c                                        |  17 +-
 fs/fuse/dir.c                                      |   4 -
 fs/fuse/fuse_i.h                                   |   1 -
 fs/namei.c                                         |   4 +-
 fs/namespace.c                                     |  55 +-
 include/linux/dcache.h                             |   2 +-
 .../testing/selftests/filesystems/fuse/.gitignore  |   1 +
 tools/testing/selftests/filesystems/fuse/Makefile  |   2 +
 .../filesystems/fuse/invalidate_reval_test.c       | 833 +++++++++++++++++++++
 .../selftests/filesystems/mount_cycle/.gitignore   |   1 +
 .../selftests/filesystems/mount_cycle/Makefile     |   2 +-
 .../selftests/filesystems/mount_cycle/config       |   1 +
 .../filesystems/mount_cycle/fs_removal_test.c      | 501 +++++++++++++
 14 files changed, 1403 insertions(+), 33 deletions(-)
---
base-commit: a0c7ec6d5a6c1543b624612592aa43e0fc5ad03d
change-id: 20261211-work-mount-trap-invalidate-951c458c4b0d

