Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580173;
	b=jlsUuH+0dKzlaLroDN3wMPo1SJTHiKPRt8L3loRwBnS1A10SnUej8RKFlYM+MuuW6uL0
	 0Trvib7XMzD9ajHQmgnD3fkMgrfHSD4MfiKVfV/VvmHFhKPUAEmh7Tl8hl6nSicEoPNSd
	 iB8OSSdIi/6T5PLIVYJa7JNjeSjTfhCRT8pzSl7ii5NTJXUaSu57njBVzVJ2LdfribcTc
	 xYMxACuxT+EXPH1EdCjSgA32AWRGj3oUQqH+WbaTqwpo2yTUmtgY9KCIO6OVK2XF8SP/w
	 bsB4MytKxeCyimFaHlVSrhUJAuBiNjAMAsH+ZxW5+JVw046Ny3AUM0TB+ctBqNPeCpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FwRs5Abi4Tx5nLNgLk4wzu1CFRKtfJ8n/2drZUpV154=;
	b=hZB2b/q7ilyI69CMVvjOIkHBPcJ2AzaQTRrwQ4mSYdiYVoAnswtVqcLgYFSM/5uE/+Nl
	 p14msdpn5qvsuN94pJqTFVyR+uFe9Iqc6BF550ZZyCvEZtlU1+BQ3k5LYPT8J8pUX06fW
	 nLk3v8rvOJsi7O+4XnTSA9hyb3RxyCdE3kyAxn7XhFZo+fVjczAYtCpL7A89Ok0vpIxtJ
	 xtstoDumbIkDvuAUlEWnc3PxtHOq8c8aY3hZLBp8qJnmFwNEtOjO1vYSLIO3vfDKBjv1d
	 N6yEPLfJfkPKU2EkL9XUCHKWlp5Sf1XLbGiLZSozkPOPSbg9faXjCE043GlUM8wsIog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N39k1U+C;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEEE606A32F
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 07:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EEEE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N39k1U+C
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so6236405ad.1
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 23:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580172; x=1798184972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FwRs5Abi4Tx5nLNgLk4wzu1CFRKtfJ8n/2drZUpV154=;
        b=N39k1U+CYp61ruxPBqjHdZbRwXA16C+zgJP1kHEB3sqt919wWN1WwKIxSucJnGngTK
         jTXcqhJmy+8DI2BpL4rtHgLxMYwZhMPHsTtlrnJYBUrBYaTJXr8HZxbs9u7UXW8oNAsk
         ITSpdyrPT1NiqKEVwqmUkPf7tnrPj1OOdIPPeGXDjH/QQMUd04dac+itkUrqCYICAj3p
         YHpKMOxwmh96VmjmcvbyjJK1kLq9QMyJKbnp5mT2cjy3fH+BhNVWsQryBQf4rYd3cfWw
         039vVlGstP4xzKLZtNYJd66gFfa29tq64dW04YN8PI/NBo45w5VBabe4kncmHm/NFqQo
         ecyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580172; x=1798184972;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FwRs5Abi4Tx5nLNgLk4wzu1CFRKtfJ8n/2drZUpV154=;
        b=YHlbKOrOiWfDmtAmoG8Ijnkk4YaGqtrDZQR/5evdJItQRu37p3814QkqpalR0AA59G
         9tAHXPDFInstHtezQYwCQ8L9onRyjGBfwoh/Z42X5ZaFEwz8/DM6BFvtwrPX0QMyxXhq
         +TjwAuIV6y3Ma9utDoVjIqswlK9ZIb0L8ifqrr8JsvcxefUNlhusdZmiMAihf8NtBUf9
         ffLHDHkpgrZgc5LNlL2qKdkCIZ6FYk1WhI2CSw3wjBZpXHPD3xCs1umB3XR4pmGf485+
         8moZwww33g4PK6TNFeg9LMeSXVKl6oq01dyPkPf8LFTV/MQ0mWApek01IEVbcC09IfJh
         7RQQ==
X-Gm-Message-State: AB4q+uFA2D5GunYY+2uXlDn5gCkJ9h3wsaVNWlWL29P2twao/Ndf3N69
	0dwAKCeNj3jO4vfKPzVXHljnBTLkFlza/hsUrxt4d8liUBEviS/5dJKHf6tpU82X+mYG+pB8
X-Gm-Gg: AZFdTZdsR+9+1iZ4cROH5lI2XH++ARA1XnOc2rXp10EVpQxN2uTwm4RxwHtRk5YHvJM
	j3KfZ/BW5gy97m5u/DtnmHzISdQwYJXSAMLXBKOn+ydixcODK/8L9wf+hTpo0bQkxs2sNKSPIL+
	SXiiMsnywBDLqy1YnIx+NYu7pZ0CkEoMh/wkOLca00gPzrteyj8zHKi9sffeBhP0En+noZTI7Uh
	IjbSPoZuk11y072NevuiPF2qWaFKkFyWDN2UdvqaUxgNNn8bJ+e+1VP7IVFyK5w1mQHgCKmWmCo
	GhHjbIYMsu5zf44AvByWnB61GePuYskzkNVvM4H9yF6ndhuqiLpCuUAhGRFjqVqkxB4u48zlRxk
	GHdfdN6yS6DkcMKMDn0bpLB3+K1dxFtQf76AuIC1bi7M+KLZ2yO9D4ePA/rEipfdtChEl+N5TMd
	Jx82U+0WaZoea8KMMwptsddckFh4D7jcehSuKifsYINFwINOG8yPHO9Pfcz5fWf7adRSkjL4Jq6
	r+NfqVTVU2wFSqxGVc33Jq0cseWWd64LGTV7ygZg0mpTfJLp0MFg/9rM6ReRitSIw8LkVKyttD3
	+edM+e6yclRZAHDrhArNcDZKwf0uU/9UeV0y1ACyJfRFXj5+e1do89NJYmfs3ks+/KiBcZRZ+Ce
	q4viMjvsASGEQs/5SesAPgOJxOUejKu3qzXDwi3PddhikL5OlUnT3YBCKYII=
X-Received: by 2002:a17:902:e551:b0:2f3:fc8e:25ba with SMTP id d9443c01a7336-2f548fd6001mr36900425ad.71.1797580171025;
        Thu, 17 Dec 2026 23:49:31 -0800 (PST)
Received: from r2fuzz.b903.lab ([75.127.12.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5731b0475sm5716455ad.21.2026.12.17.23.49.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:49:30 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] btrfs: unbalanced delayed iput in log_new_dir_dentries() when btrfs_alloc_path() fails
Date: Fri, 18 Dec 2026 15:49:24 +0800
Message-Id: <20261218074924.3364401-1-cucdylandeng@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi Filipe, David, Chris, Qu, and linux-btrfs developers,

We found a reproducible VFS inode refcount underflow / BUG in
log_new_dir_dentries() (fs/btrfs/tree-log.c) when btrfs_alloc_path() fails
with -ENOMEM. On cleanup at out:, log_new_dir_dentries() queues an extra
btrfs_add_delayed_iput(curr_inode) for start_inode even though it exited
before taking the matching ihold(&curr_inode->vfs_inode).

On kernels built with CONFIG_DEBUG_VFS=y, this triggers
VFS_BUG_ON_INODE(icount_read_once(inode) < 1) / kernel BUG in dentry_kill()
-> iput() (or I_FREEING | I_CLEAR on delayed iput). On kernels without
CONFIG_DEBUG_VFS, iput() silently underflows inode->i_count from 0 to -1,
triggering "VFS: Busy inodes after unmount" / leaking/corrupting inode state.

========================================================================
1. Affected Versions & Introducing Commit
========================================================================

- Verified deterministically on unmodified torvalds/linux mainline:
  7.4.0-rc6-g07aa4b02beee (Not tainted, CONFIG_DEBUG_VFS=y, clean mkfs.btrfs).
- Also present in kdave/btrfs-devel for-next (commit d175eb4783a2,
  fs/btrfs/tree-log.c:5942-6061) and observed during fuzzing on
  linux-next (7.4.0-rc6-next-20261211, commit b9e6e52465c9, crashing at
  fs/inode.c:2063).
- Fixes: bb10bfba7526 ("btrfs: tracepoints: add trace event for log_new_dir_dentries()")

Note: Commit bb10bfba7526 converted an early `return -ENOMEM;` after
`btrfs_alloc_path()` into `goto out;` so `trace_btrfs_log_new_dir_dentries_exit()`
would run, leaving `curr_inode = start_inode` from declaration while jumping
past `ihold(&curr_inode->vfs_inode)`. We audited the other 9 functions in
fs/btrfs/tree-log.c with matching trace_*_enter/exit pairs (`btrfs_sync_log`,
`btrfs_add_conflicting_inode`, `btrfs_log_conflicting_inodes`,
`btrfs_log_new_delayed_dentries`, `btrfs_log_inode`, `btrfs_log_all_parents`,
`btrfs_log_all_new_ancestors`, `btrfs_log_inode_parent`, and
`btrfs_log_new_name`); none share this issue (no other function in
fs/btrfs/tree-log.c calls ihold()).

========================================================================
2. Root Cause & i_count Lifecycle Walkthrough (Mainline 7.4.0-rc6)
========================================================================

In fs/btrfs/tree-log.c:5886-6026:

  static int log_new_dir_dentries(struct btrfs_trans_handle *trans,
                                  struct btrfs_inode *start_inode,
                                  struct btrfs_log_ctx *ctx)
  {
          ...
          u64 ino = btrfs_ino(start_inode);
          struct btrfs_inode *curr_inode = start_inode;   /* line 5895 */
          int ret = 0;

          trace_btrfs_log_new_dir_dentries_enter(trans, start_inode);

          path = btrfs_alloc_path();                      /* line 5900 */
          if (!path) {
                  ret = -ENOMEM;
                  goto out;                               /* line 5903 */
          }

          /* Pairs with btrfs_add_delayed_iput below. */
          ihold(&curr_inode->vfs_inode);                  /* line 5907 */
          ...
  out:
          btrfs_free_path(path);
          if (curr_inode)
                  btrfs_add_delayed_iput(curr_inode);     /* line 6014 */

1. Consider logging directory `d1` containing newly created subdirectory `d2`,
   which in turn contains `d3`:
   - `dentry(d2)` holds 1 VFS inode reference on `d2` (`i_count == 1`).
   - `fsync(d1)` -> `btrfs_log_inode(d1)` -> `log_new_delayed_dentries()`
     (`fs/btrfs/tree-log.c:6863-6884`) calls:
       * Line 6863: `di_inode = btrfs_iget_logging(key.objectid, inode->root);`
         (`d2->i_count`: `1 -> 2`).
       * Line 6878: `btrfs_log_inode(trans, di_inode, LOG_INODE_ALL, ctx)`
         logs `d2` and sets `ctx->log_new_dentries = true`.
       * Line 6881: `log_new_dir_dentries(trans, di_inode, ctx)` is entered
         with `start_inode == di_inode` (`d2`, `i_count == 2`).
   (The same imbalance also happens when `btrfs_log_inode_parent()` calls
   `log_new_dir_dentries(trans, inode, ctx)` directly at line 7713.)

2. Inside `log_new_dir_dentries()`, `btrfs_alloc_path()` (line 5900) fails
   and returns `NULL` (`-ENOMEM`). Because `curr_inode` was already
   initialized to `start_inode` at line 5895, `goto out;` skips line 5907
   (`ihold(&curr_inode->vfs_inode)`) and jumps directly to line 6014:
   `btrfs_add_delayed_iput(curr_inode)`. This drops `d2->i_count` from `2` to
   `1` without an `ihold()`.

3. Back in `log_new_delayed_dentries()` (line 6883), the caller performs its
   own paired `btrfs_add_delayed_iput(di_inode)`. Now `d2->i_count` is already
   `1`, so `atomic_add_unless(&inode->vfs_inode.i_count, -1, 1)` returns
   false and `d2` is added to `fs_info->delayed_iputs` (waking `btrfs-cleaner`),
   even though `dentry(d2)` still holds that sole reference in dcache.

4. Because `btrfs_log_inode_parent()` converts `-ENOMEM` to
   `BTRFS_LOG_FORCE_COMMIT`, `btrfs_sync_file()` falls back to committing the
   transaction before returning to userspace, giving `btrfs-cleaner` (or later
   `btrfs_run_delayed_iputs()`) the chance to invoke `iput(d2)`. Because
   `i_nlink > 0` and `btrfs_drop_inode()` returns 0, `iput_final(d2)` drops
   `d2->i_count` from `1` to `0` while keeping `d2` live and still linked to
   `dentry(d2)`.

5. Downstream consequence on dcache shrink / unmount (or delayed iput):
   - **With `CONFIG_DEBUG_VFS=y`**: When `dentry_kill(d2)` (`fs/dcache.c:857`)
     calls `iput(d2)` (for instance during `MS_REMOUNT | MS_RDONLY` ->
     `reconfigure_super()` -> `shrink_dcache_sb()` or unmount ->
     `shrink_dcache_for_umount()`), `iput()` (`fs/inode.c:2062`) hits:

       VFS_BUG_ON_INODE(icount_read_once(inode) < 1, inode);

     and triggers `kernel BUG at fs/inode.c:2062!`. Conversely, if
     `shrink_dcache_for_umount()` kills the dentry before `btrfs-cleaner` /
     `close_ctree()` runs `delayed_iputs`, `btrfs_run_delayed_iputs()` ->
     `iput()` hits `VFS_BUG_ON_INODE` at `fs/inode.c:2056` (`I_FREEING |
     I_CLEAR`) or `fs/inode.c:2062` / UAF.
   - **Without `CONFIG_DEBUG_VFS`**: `VFS_BUG_ON_INODE()` compiles out
     (`include/linux/vfsdebug.h:41`) and `iput()` (`fs/inode.c:2064`) executes
     `atomic_add_unless(&inode->i_count, -1, 1)` on `i_count == 0`, silently
     underflowing `i_count` from `0` to `-1` (leaving a non-zero `i_count` on
     `sb->s_inodes`, e.g. triggering `"VFS: Busy inodes after unmount"` in
     `generic_shutdown_super()` or touching an already-freed inode if
     `btrfs_run_delayed_iputs()` runs second).

========================================================================
3. Suggested Fix
========================================================================

Initialize `curr_inode` to `NULL` at declaration and assign
`curr_inode = start_inode;` only immediately before (or after) `btrfs_alloc_path()`
succeeds and `ihold()` is taken, so jumping to `out:` before `ihold()` does
not trigger an unbalanced `btrfs_add_delayed_iput()`:

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5892,7 +5892,7 @@ static int log_new_dir_dentries(struct btrfs_trans_handle *trans,
 	LIST_HEAD(dir_list);
 	struct btrfs_dir_list *dir_elem;
 	u64 ino = btrfs_ino(start_inode);
-	struct btrfs_inode *curr_inode = start_inode;
+	struct btrfs_inode *curr_inode = NULL;
 	int ret = 0;
 
 	trace_btrfs_log_new_dir_dentries_enter(trans, start_inode);
@@ -5904,6 +5904,7 @@ static int log_new_dir_dentries(struct btrfs_trans_handle *trans,
 	}
 
 	/* Pairs with btrfs_add_delayed_iput below. */
+	curr_inode = start_inode;
 	ihold(&curr_inode->vfs_inode);
 
 	while (true) {

Note: Passing `NULL` to `btrfs_free_path(path)` at `out:` is already safe
(`if (!p) return;` at `fs/btrfs/ctree.c:149`), and `dir_list` is empty at this
point so the error cleanup loop is a no-op.

========================================================================
4. Decoded Mainline 7.4.0-rc6 (07aa4b02beee, Not tainted) Log
========================================================================

[   12.933541] BTRFS: device fsid 883636a6-865c-4063-b922-379614037404 devid 1 transid 6 /dev/loop0 (7:0) scanned by repro_case29 (354)
[   12.934812] BTRFS info (device loop0): first mount of filesystem 883636a6-865c-4063-b922-379614037404
[   12.934831] BTRFS info (device loop0): using crc32c checksum algorithm
[   12.945176] BTRFS info (device loop0): deleted orphan free space tree entries
[   12.945366] BTRFS info (device loop0): checking UUID tree
[   12.945699] BTRFS info (device loop0): enabling ssd optimizations
[   12.945703] BTRFS info (device loop0): turning on async discard
[   12.945707] BTRFS info (device loop0): enabling free space tree
[   12.949756] FAULT_INJECTION: forcing a failure.
name failslab, interval 1, probability 0, space 0, times 1
[   12.949769] CPU: 3 UID: 0 PID: 354 Comm: repro_case29 Not tainted 7.4.0-rc6-g07aa4b02beee #12 PREEMPT(full)
[   12.949773] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   12.949776] Call Trace:
[   12.949778]  <TASK>
[   12.949780]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
[   12.949848]  should_fail_ex (lib/fault-inject.c:80 lib/fault-inject.c:181)
[   12.949848]  should_failslab (mm/failslab.c:46)
[   12.949848]  kmem_cache_alloc_noprof (mm/slub.c:4675 mm/slub.c:5011 mm/slub.c:5047)
[   12.949848]  ? log_new_dir_dentries (fs/btrfs/tree-log.c:5900)
[   12.949848]  log_new_dir_dentries (fs/btrfs/tree-log.c:5900)
[   12.949848]  ? __pfx_free_extent_buffer_clear_reading (include/linux/list.h:242)
[   12.949848]  ? _raw_spin_lock (include/linux/instrumented.h:55 include/linux/atomic/atomic-instrumented.h:1301 include/asm-generic/qspinlock.h:112 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:191 kernel/locking/spinlock.c:173)
[   12.949848]  ? __pfx_log_new_dir_dentries (include/linux/list.h:264)
[   12.949848]  ? btrfs_release_path (fs/btrfs/ctree.c:173)
[   12.949848]  ? inode_logged.part.0 (include/linux/spinlock.h:401 fs/btrfs/tree-log.c:3696 fs/btrfs/tree-log.c:3807)
[   12.949848]  ? __pfx_inode_logged.part.0 (fs/btrfs/tree-log.c:1733)
[   12.949848]  ? btrfs_iget_path (include/linux/fs.h:885 fs/btrfs/inode.c:5907)
[   12.949848]  btrfs_log_inode (fs/btrfs/tree-log.c:6881 fs/btrfs/tree-log.c:7250)
[   12.949848]  ? _raw_spin_lock_irqsave (include/linux/instrumented.h:55 include/linux/atomic/atomic-instrumented.h:1301 include/asm-generic/qspinlock.h:112 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:156 kernel/locking/spinlock.c:181)
[   12.949848]  ? __pfx_btrfs_log_inode (fs/btrfs/tree-log.c:4442)
[   12.949848]  ? percpu_counter_add_batch (lib/percpu_counter.c:101 lib/percpu_counter.c:93)
[   12.949848]  ? xas_set_mark (include/linux/instrumented.h:55 include/asm-generic/bitops/instrumented-non-atomic.h:84 include/asm-generic/bitops/instrumented-non-atomic.h:99 lib/xarray.c:95 lib/xarray.c:894)
[   12.949848]  ? set_extent_buffer_dirty (include/linux/instrumented.h:82 include/asm-generic/bitops/instrumented-non-atomic.h:141 include/linux/page-flags.h:848 include/linux/page-flags.h:869 include/linux/mm.h:1948 fs/btrfs/extent_io.h:346 fs/btrfs/extent_io.c:4259)
[   12.949848]  ? __pfx_set_extent_buffer_dirty (fs/btrfs/extent_io.c:4219)
[   12.949848]  ? __pfx__raw_spin_lock (??:?)
[   12.949848]  ? btrfs_alloc_root (include/linux/slab.h:991 include/linux/slab.h:1312 fs/btrfs/disk-io.c:647)
[   12.949848]  ? mutex_unlock (include/linux/instrumented.h:55 include/linux/atomic/atomic-instrumented.h:4480 kernel/locking/mutex.c:172 kernel/locking/mutex.c:579)
[   12.949848]  ? __pfx_mutex_unlock (??:?)
[   12.949848]  btrfs_log_inode_parent (fs/btrfs/tree-log.c:7638)
[   12.949848]  ? __pfx__raw_spin_lock (??:?)
[   12.949848]  ? btrfs_alloc_page_array (fs/btrfs/extent_io.c:691)
[   12.949848]  ? __pfx_btrfs_log_inode_parent (include/linux/srcutree.h:305)
[   12.949848]  ? _raw_spin_lock (include/linux/instrumented.h:55 include/linux/atomic/atomic-instrumented.h:1301 include/asm-generic/qspinlock.h:112 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:191 kernel/locking/spinlock.c:173)
[   12.949848]  ? __pfx__raw_spin_lock (??:?)
[   12.949848]  ? kasan_save_track (mm/kasan/common.c:79)
[   12.949848]  ? __kasan_slab_alloc (mm/kasan/common.c:354 mm/kasan/common.c:380)
[   12.949848]  ? lockref_get_not_zero (include/linux/instrumented.h:55 (discriminator 7) lib/lockref.c:65 (discriminator 7))
[   12.949848]  ? __pfx_lockref_get_not_zero (lib/lockref.c:51)
[   12.949848]  ? btrfs_record_root_in_trans (include/linux/instrumented.h:82 include/asm-generic/bitops/instrumented-non-atomic.h:141 fs/btrfs/transaction.c:539)
[   12.949848]  ? start_transaction (fs/btrfs/transaction.c:829)
[   12.949848]  btrfs_log_dentry_safe (fs/btrfs/tree-log.c:7743)
[   12.949848]  btrfs_sync_file (fs/btrfs/file.c:1695)
[   12.949848]  ? __pfx_btrfs_sync_file (fs/btrfs/file.c:1496)
[   12.949848]  ? fdget (include/linux/instrumented.h:82 include/linux/atomic/atomic-instrumented.h:49 fs/file.c:1343 fs/file.c:1357)
[   12.949848]  do_fsync (fs/sync.c:186 fs/sync.c:200 fs/sync.c:211)
[   12.949848]  __x64_sys_fsync (fs/sync.c:216 fs/sync.c:214 fs/sync.c:214)
[   12.949848]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   12.949848]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
...
[   12.953544] VFS_BUG_ON_INODE(icount_read_once(inode) < 1): inode:ff110000031f8dc0 fs:btrfs mode:40755 opflags:0xaa flags:0x0 state:0x0 count:0
[   12.953700] ------------[ cut here ]------------
[   12.953702] kernel BUG at fs/inode.c:2062!
[   12.953747] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
[   12.954332] CPU: 2 UID: 0 PID: 354 Comm: repro_case29 Not tainted 7.4.0-rc6-g07aa4b02beee #12 PREEMPT(full)
[   12.954332] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   12.954332] RIP: 0010:iput.part.0 (fs/inode.c:2062)
...
[   12.954332] Call Trace:
[   12.954332]  <TASK>
[   12.954332]  dentry_kill (fs/dcache.c:857)
[   12.954332]  shrink_dentry_list (fs/dcache.c:1317 fs/dcache.c:1334)
[   12.954332]  ? entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   12.954332]  shrink_dcache_sb (fs/dcache.c:1455)
[   12.954332]  ? __pfx_shrink_dcache_sb (fs/dcache.c:1312)
[   12.954332]  ? __kmalloc_cache_noprof (include/linux/kasan.h:267 mm/slub.c:5680)
[   12.954332]  reconfigure_super (fs/super.c:1075)
[   12.954332]  ? security_capable (security/security.c:674)
[   12.954332]  path_mount (fs/namespace.c:3569 fs/namespace.c:4360)
[   12.954332]  ? __pfx_path_mount (fs/namespace.c:2934)
[   12.954332]  ? kasan_save_track (mm/kasan/common.c:79)
[   12.954332]  ? user_path_at (include/linux/err.h:92 include/linux/fs.h:2598 include/linux/fs.h:2600 fs/namei.c:3646)
[   12.954332]  ? kmem_cache_free (include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:6637 mm/slub.c:6764)
[   12.954332]  __x64_sys_mount (fs/namespace.c:4381 fs/namespace.c:4608 fs/namespace.c:4585 fs/namespace.c:4585)
[   12.954332]  ? __pfx___x64_sys_mount (fs/namespace.c:4382)
[   12.954332]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   12.954332]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

========================================================================
5. Standalone C Reproducer (Clean mkfs.btrfs + failslab)
========================================================================

Requires CONFIG_BTRFS_FS, CONFIG_DEBUG_VFS, CONFIG_FAULT_INJECTION,
CONFIG_FAILSLAB, and CONFIG_FAULT_INJECTION_DEBUG_FS.

Build and run on a freshly formatted 128 MiB Btrfs image (exact single-shot
hit at fail-nth=19 on our test kernel, or sweep e.g. 1..40):

  gcc -O2 -Wall -Wextra -o repro_case29 \
    repro_btrfs_log_new_dir_dentries_iput.c
  truncate -s 128M clean.raw
  mkfs.btrfs -f -q clean.raw
  cp clean.raw work.raw
  DEV=$(losetup -f --show work.raw)
  ./repro_case29 "$DEV" /mnt/btrfs_case29 clean.raw work.raw 19 19

Source (repro_btrfs_log_new_dir_dentries_iput.c):

// SPDX-License-Identifier: GPL-2.0
/*
 * Standalone reproducer for btrfs unbalanced delayed iput in
 * log_new_dir_dentries() when btrfs_alloc_path() fails (-ENOMEM),
 * leading to VFS_BUG_ON_INODE(icount_read_once(inode) < 1) at
 * fs/inode.c:2062 (mainline) via dentry_kill() -> iput().
 *
 * Usage:
 *   ./repro_case29 <block_device> <mountpoint> [clean_img work_img] [start_nth [end_nth]]
 */

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

#ifndef BLKFLSBUF
#define BLKFLSBUF _IO(0x12, 97)
#endif

static int write_str_file(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY | O_CLOEXEC);
	ssize_t len, n;
	int saved;

	if (fd < 0)
		return -errno;
	len = (ssize_t)strlen(val);
	n = write(fd, val, (size_t)len);
	saved = errno;
	close(fd);
	return (n == len) ? 0 : -(saved ? saved : EIO);
}

static void setup_failslab_debugfs(void)
{
	if (mount("debugfs", "/sys/kernel/debug", "debugfs", 0, NULL) < 0 &&
	    errno != EBUSY)
		perror("mount debugfs");

	if (write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "N") < 0)
		perror("disable failslab ignore-gfp-wait");
	if (write_str_file("/sys/kernel/debug/failslab/task-filter", "N") < 0)
		perror("disable failslab task-filter");
}

static void restore_failslab_debugfs(void)
{
	(void)write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "Y");
}

static int write_fail_nth(int fd, int nth)
{
	char buf[32];
	int len, i;

	if (fd < 0)
		return -1;
	len = snprintf(buf, sizeof(buf), "%d\n", nth);
	if (len <= 0)
		return -1;

	for (i = 0; i < 16; i++) {
		ssize_t n;

		if (lseek(fd, 0, SEEK_SET) < 0 && errno != ESPIPE)
			return -1;
		n = write(fd, buf, (size_t)len);
		if (n == len)
			return 0;
		if (errno != EFAULT && errno != ENOMEM)
			return -1;
	}
	return -1;
}

static void safe_umount(const char *mnt)
{
	int i;

	for (i = 0; i < 20; i++) {
		if (umount(mnt) == 0)
			return;
		if (errno == EINVAL)
			return;
		usleep(50000);
	}
	umount2(mnt, MNT_DETACH);
}

static int copy_image_file(const char *src, const char *dst)
{
	static unsigned char buf[1 << 20];
	int sfd, dfd;

	sfd = open(src, O_RDONLY | O_CLOEXEC);
	if (sfd < 0) {
		perror("open clean_img");
		return -1;
	}
	dfd = open(dst, O_WRONLY | O_CLOEXEC);
	if (dfd < 0) {
		perror("open work_img");
		close(sfd);
		return -1;
	}
	for (;;) {
		ssize_t r = read(sfd, buf, sizeof(buf));
		ssize_t off = 0;

		if (r < 0) {
			perror("read clean_img");
			close(sfd);
			close(dfd);
			return -1;
		}
		if (r == 0)
			break;
		while (off < r) {
			ssize_t w = write(dfd, buf + off, (size_t)(r - off));

			if (w <= 0) {
				perror("write work_img");
				close(sfd);
				close(dfd);
				return -1;
			}
			off += w;
		}
	}
	fsync(dfd);
	close(dfd);
	close(sfd);
	return 0;
}

static void run_child_attempt(const char *dev, const char *mnt, int nth)
{
	char d1[512], d2[512], d3[512];
	int fail_fd, dir_fd;

	fail_fd = open("/proc/self/fail-nth", O_WRONLY | O_CLOEXEC);
	if (fail_fd < 0) {
		perror("open /proc/self/fail-nth");
		_exit(2);
	}

	if (mount(dev, mnt, "btrfs", 0, NULL) < 0) {
		perror("mount btrfs");
		close(fail_fd);
		_exit(1);
	}

	snprintf(d1, sizeof(d1), "%s/d1", mnt);
	snprintf(d2, sizeof(d2), "%s/d1/d2", mnt);
	snprintf(d3, sizeof(d3), "%s/d1/d2/d3", mnt);

	if (mkdir(d1, 0755) < 0 || mkdir(d2, 0755) < 0 || mkdir(d3, 0755) < 0) {
		perror("mkdir");
		close(fail_fd);
		safe_umount(mnt);
		_exit(1);
	}

	dir_fd = open(d1, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
	if (dir_fd < 0) {
		perror("open d1");
		close(fail_fd);
		safe_umount(mnt);
		_exit(1);
	}

	if (write_fail_nth(fail_fd, nth) < 0) {
		perror("write fail-nth");
		close(dir_fd);
		close(fail_fd);
		safe_umount(mnt);
		_exit(2);
	}

	(void)fsync(dir_fd);
	(void)write_fail_nth(fail_fd, 0);
	close(fail_fd);
	close(dir_fd);

	/*
	 * Remounting read-only exercises reconfigure_super() -> shrink_dcache_sb()
	 * (immediately triggering dentry_kill() -> iput() if btrfs-cleaner
	 * already processed delayed_iputs during fsync()'s transaction commit),
	 * and otherwise runs btrfs_reconfigure() -> btrfs_run_delayed_iputs()
	 * (fs/btrfs/super.c:1374) before unmount's shrink_dcache_for_umount().
	 */
	(void)mount(NULL, mnt, NULL, MS_REMOUNT | MS_RDONLY, NULL);

	if (umount(mnt) < 0)
		safe_umount(mnt);

	_exit(0);
}

int main(int argc, char **argv)
{
	const char *dev, *mnt;
	const char *clean_img = NULL, *work_img = NULL;
	int start_nth = 1, end_nth = 60;
	int nth;

	if (argc == 5 || argc >= 7) {
		dev = argv[1];
		mnt = argv[2];
		clean_img = argv[3];
		work_img = argv[4];
		if (argc >= 7) {
			start_nth = atoi(argv[5]);
			end_nth = atoi(argv[6]);
		}
	} else if (argc >= 3) {
		dev = argv[1];
		mnt = argv[2];
		if (argc >= 4)
			start_nth = atoi(argv[3]);
		if (argc >= 5)
			end_nth = atoi(argv[4]);
	} else {
		fprintf(stderr,
			"Usage:\n"
			"  %s <block_device> <mountpoint> <clean_img> <work_img> [start_nth end_nth]\n"
			"  %s <block_device> <mountpoint> [start_nth [end_nth]]\n",
			argv[0], argv[0]);
		return 2;
	}

	if (start_nth < 1)
		start_nth = 1;
	if (end_nth < start_nth)
		end_nth = start_nth;

	if (mkdir(mnt, 0755) < 0 && errno != EEXIST) {
		perror("mkdir mnt");
		return 1;
	}

	safe_umount(mnt);
	setup_failslab_debugfs();

	printf("Sweeping fail-nth=%d..%d on %s...\n", start_nth, end_nth, dev);
	fflush(stdout);

	for (nth = start_nth; nth <= end_nth; nth++) {
		pid_t pid;
		int st = 0;

		if (clean_img && work_img) {
			int bfd;

			if (copy_image_file(clean_img, work_img) < 0) {
				restore_failslab_debugfs();
				return 1;
			}
			bfd = open(dev, O_RDONLY | O_CLOEXEC);
			if (bfd >= 0) {
				(void)ioctl(bfd, BLKFLSBUF, 0);
				close(bfd);
			}
		}

		pid = fork();
		if (pid < 0) {
			perror("fork");
			restore_failslab_debugfs();
			return 1;
		}
		if (pid == 0)
			run_child_attempt(dev, mnt, nth);

		if (waitpid(pid, &st, 0) < 0) {
			perror("waitpid");
			restore_failslab_debugfs();
			return 1;
		}
		if (WIFSIGNALED(st)) {
			printf("[nth=%d] TRIGGERED kernel BUG (child killed by signal %d)!\n",
			       nth, WTERMSIG(st));
			fflush(stdout);
			restore_failslab_debugfs();
			return 0;
		}
		if (WIFEXITED(st) && WEXITSTATUS(st) == 2) {
			fprintf(stderr, "fail-nth interface unavailable, aborting.\n");
			restore_failslab_debugfs();
			return 1;
		}
	}

	restore_failslab_debugfs();
	printf("Completed sweep [%d..%d] without hitting kernel BUG.\n",
	       start_nth, end_nth);
	return 1;
}

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
