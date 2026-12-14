Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280058;
	b=HSNaiHgJF8fHhHTnYINYT4vrrrLDvejBnbl/WRptG22aa7tvk86zumc15BF9qCm1pvEY
	 91vxPgrYB5XpdytzpH8dwzof37SaUgNDwa68Fp6jieRud6sGt+hZUmczO5ekRfybDA//8
	 fUgCWDnirXNzh7iasw3nMByG3H7pwZBsm4B6NhbFciB4PlKgMTQ7ApFsgViRt8a5en5q7
	 AzESAKwzPZoA8oZiRaRGMd/Xmzhc6swhSc21j3mujQJVTcjzm+2mExdoVYcyM7OlYZdmD
	 9zrcihtcKRC2jW9rGaHYUQWv0HGpYGFoUaTM+5I7SfRSQ17EbEbJX5pkywihJmh1Ebg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280058;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2LessqvyzVXfSANHE9tr1rfDHnxMVsJsuqrNfPfs5L4=;
	b=CAparsIaCh7u0qIOYivEmRREWzzKqn06lOLCQsvTtuJ0p4fEa8lc2BPXuauSGMgtgB6K
	 IMIyb3TR6l0GdZGDJ5GWpxiIdLgBi9TbTAQsZVlGnePU8PYvrDjABlHFQRDtA+98vdNWf
	 D0D+4sfS4NlUqAiNdd1u4O40EWwsQVRyVn9kpIMa+bKmrZCS5e9CF3IsUdyeBSAbowuxr
	 zvdS7tfzud08X38JVbDgNBeuLudk7/A2V83eH2ZFumr/5bwzYQO5MIKP7gH86iZpS58aO
	 dKSL4InN+g/MPyD1el9zDv9pTtk6XuGv9duyHGhIf9OxDqnsZ7o3UEVdmLKlJpQ5GWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdwKje3h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC6E606A6B9
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 20:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdwKje3h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB5B1F00936
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 20:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280058;
	bh=2LessqvyzVXfSANHE9tr1rfDHnxMVsJsuqrNfPfs5L4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UdwKje3hukqUsKKzl9qkpflwD70TqzHIJkP0NXSzp2V0jueEObR0nNkhW1tnFR3K+
	 800tk9LfnDQ6nz9RMf37gtaM8PuvMyvhVhd3JyWWqdvFg8eVm+s8ih+Tc7cmVOZ3aD
	 8A3yLCHmfxnqjiuD18qJQLiwXCh80dmMe4b72F0GzUiAcMp3FDPGxhhnNaOagEJJDt
	 P07oY7og/nZTzSUMa6hrdCiwuLh8fyOEtrN2ho6UBNqZJKiYgWQvU1AVq0Ng9kv6P2
	 6I+uPzGHTowOyavp+vnYDD0f5DwZCxKE0fESNzzxvxqY/oz35b403PV+RYJdy8yjBn
	 5JmRcWFpyH//g==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso3017505e87.2
        for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 12:27:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFDMiJMRi6OqWOVHGY1WPiJRU7RrR7/i1KPgSAZMI27ALFpEWNo+lAB1s0D1+Xqhi2OlSbAjk25nYvWMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeHtIp7/lwZQGeEX3cy68a/orLUUXj30HqPWHYKSeE4hoKtel9
	JqmdEVluu8F/z0dW9XTJ7jWYIIJ6Dtk+Nwn8E+qbIYxbeDD/H2kP0MXo3fU0iPYDYex2+VUjUnw
	DaN3FRs59yPsmDukfIw6wZWv7DaU3Ppk=
X-Received: by 2002:a05:6512:3d1f:b0:5c1:5c55:2d2d with SMTP id
 2adb3069b0e04-5c51892186cmr2093269e87.26.1797280056412; Mon, 14 Dec 2026
 12:27:36 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213062324.3679300-1-cucdylandeng@gmail.com>
In-Reply-To: <20261213062324.3679300-1-cucdylandeng@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Mon, 14 Dec 2026 20:27:00 +0000
X-Gmail-Original-Message-ID: <CAL3q7H42Nvrjay=h2xzFCiDkz5W+kP1E7epcKmiour3-NnoK1g@mail.gmail.com>
X-Gm-Features: Aa3M54r6quBx5wibpCB5ZIUwH0NExxbFCWU_C8VISAuVDkzthGWjthUCZdPdGTM
Message-ID: <CAL3q7H42Nvrjay=h2xzFCiDkz5W+kP1E7epcKmiour3-NnoK1g@mail.gmail.com>
Subject: Re: [BUG] btrfs: race between end_bbio_meta_write() and
 btrfs_btree_wait_writeback_range() / invalidate_and_check_btree_folios()
To: Yifan Deng <cucdylandeng@gmail.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
	Filipe Manana <fdmanana@suse.com>, linux-btrfs@vger.kernel.org, aisec@cuc.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 6:23=E2=80=AFAM Yifan Deng <cucdylandeng@gmail.com>=
 wrote:
>
> Hi David, Chris, Qu, Filipe, and linux-btrfs developers,
>
> Our customized syzkaller-based fuzzer hit a WARNING in
> invalidate_and_check_btree_folios() during a clean unmount on
> kdave/btrfs-devel for-next (7.4.0-rc6-gd175eb4783a2) with zero fault
> injection and zero IO errors. Because for-next includes Qu Wenruo's
> commit 604ea5c1c93f ("btrfs: make sure the eb debug info is before the
> WARN_ON_ONCE()"), the log captured the extent buffer state directly
> before the warning:
>
>   BTRFS warning (device loop1 state I): unable to release extent buffer 3=
0670848 owner 2 gen 11 refs 2 flags 0x15
>
> Decoding flags 0x15 (EXTENT_BUFFER_UPTODATE | EXTENT_BUFFER_TREE_REF |
> EXTENT_BUFFER_WRITEBACK) with refs =3D=3D 2 pinpoints a writeback-complet=
ion
> ordering race in end_bbio_meta_write().
>
> 1. Affected Versions
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> - Fuzzing capture (kdave/btrfs-devel for-next): 7.4.0-rc6-gd175eb4783a2
>   (commit d175eb4783a29f9582e17f1a3031f1ac1dd3ccd7, including 604ea5c1c93=
f)
> - Still present by inspection and diagnostic confirmation in:
>   - torvalds/linux mainline 7.4.0-rc6-g07aa4b02beee
>     (commit 07aa4b02beee4a457f4d96b3a26d1a51faa2538f; checked at HEAD
>     09a36f3815fa)
>   - kdave/btrfs-devel misc-next (commit 91efb6ce6546)
> - Earlier pre-604ea5c1c93f sightings on 7.4.0-rc3 (where printing the
>   WARN_ON_ONCE() stack trace first gave end_bbio_meta_write() time to
>   finish clearing EXTENT_BUFFER_WRITEBACK before btrfs_warn() ran):
>   - refs 2 flags 0x5 (EXTENT_BUFFER_UPTODATE | EXTENT_BUFFER_TREE_REF)
>   - refs 2 flags 0xd (UPTODATE | TREE_REF | STALE)
> - Related commits:
>   - 4bc0a3cb75c2 ("btrfs: set DIRTY and WRITEBACK tags on the buffer_tree=
")
>     placed buffer_tree_clear_mark(eb, PAGECACHE_TAG_WRITEBACK) before
>     clearing EXTENT_BUFFER_WRITEBACK in end_bbio_meta_write() (alongside
>     the pre-existing btrfs_meta_folio_clear_writeback() before clearing
>     EXTENT_BUFFER_WRITEBACK).
>   - 5e121ae687b8 ("btrfs: use buffer xarray for extent buffer writeback
>     operations") switched __btrfs_wait_marked_extents() to
>     btrfs_btree_wait_writeback_range(), which scans fs_info->buffer_tree
>     by PAGECACHE_TAG_WRITEBACK.
>
> 2. Root Cause Analysis
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> In fs/btrfs/extent_io.c (lines 2388-2406 on mainline 07aa4b02beee;
> lines 2407-2425 on for-next d175eb4783a2), end_bbio_meta_write() runs:
>
>     static void end_bbio_meta_write(struct btrfs_bio *bbio)
>     {
>         struct extent_buffer *eb =3D bbio->private;
>
>         if (bbio->bio.bi_status !=3D BLK_STS_OK)
>             set_btree_ioerr(eb);
>
>         for (int i =3D 0; i < num_extent_folios(eb); i++)
>             btrfs_meta_folio_clear_writeback(eb->folios[i], eb);
>
>         buffer_tree_clear_mark(eb, PAGECACHE_TAG_WRITEBACK);
>         clear_and_wake_up_bit(EXTENT_BUFFER_WRITEBACK, &eb->bflags);
>         bio_put(&bbio->bio);
>     }
>
> This leaves a race window between clearing folio/XArray writeback state
> and clearing EXTENT_BUFFER_WRITEBACK:
>
> 1. Metadata write bio completions are dispatched asynchronously to
>    fs_info->endio_meta_workers (fs/btrfs/bio.c:338-344, 374, 430).
>
> 2. end_bbio_meta_write() clears folio writeback (L2400-2401) and clears
>    PAGECACHE_TAG_WRITEBACK in fs_info->buffer_tree via
>    buffer_tree_clear_mark() (L2403, calling xas_unlock_irqrestore())
>    BEFORE calling clear_and_wake_up_bit(EXTENT_BUFFER_WRITEBACK,
>    &eb->bflags) (L2404). Under PREEMPT(full) or CONFIG_PREEMPT_RT
>    (especially with LOCKDEP/KCOV instrumentation), xas_unlock_irqrestore(=
)
>    is preemptible (and unlocks a sleeping rt_mutex on PREEMPT_RT),
>    opening a window between L2403 and L2404 where PG_writeback and
>    PAGECACHE_TAG_WRITEBACK are clear while EXTENT_BUFFER_WRITEBACK is
>    still set.
>
> 3. Concurrently during unmount, close_ctree() calls btrfs_commit_super()
>    (fs/btrfs/disk-io.c:4590) -> btrfs_commit_current_transaction() ->
>    btrfs_commit_transaction() -> btrfs_write_and_wait_transaction()
>    (fs/btrfs/transaction.c:2601) -> btrfs_wait_extents() ->
>    __btrfs_wait_marked_extents() (fs/btrfs/transaction.c:1256) ->
>    btrfs_btree_wait_writeback_range() (fs/btrfs/extent_io.c:2501-2523).
>    Because btrfs_btree_wait_writeback_range() looks up buffers using
>    buffer_tree_get_ebs_tag(..., PAGECACHE_TAG_WRITEBACK, &batch)
>    (L2513-2514), it misses eb completely and returns without calling
>    wait_on_extent_buffer_writeback(eb), even though
>    EXTENT_BUFFER_WRITEBACK is still set on eb->bflags.
>
> 4. After writing the superblocks cleanly (without draining
>    endio_meta_workers), close_ctree() calls
>    invalidate_and_check_btree_folios(fs_info) BEFORE
>    btrfs_stop_all_workers(fs_info) (fs/btrfs/disk-io.c:4642-4643 on
>    mainline; :4631-4632 on for-next).
>
> 5. Inside invalidate_and_check_btree_folios() (fs/btrfs/disk-io.c:
>    3367-3421):
>    - invalidate_inode_pages2() (L3373) calls folio_wait_writeback()
>      (mm/truncate.c:775), which returns immediately because folio
>      writeback was already cleared in step 2; however,
>      try_release_extent_buffer() (fs/btrfs/extent_io.c:5028) sees
>      extent_buffer_under_io(eb) true (EXTENT_BUFFER_WRITEBACK is still
>      set) and returns 0, so invalidate_inode_pages2() fails (-EBUSY).
>    - The fallback xa_for_each(&fs_info->buffer_tree, ...) loop
>      (L3382-3418) waits only on EXTENT_BUFFER_READING (L3391-3393), not
>      EXTENT_BUFFER_WRITEBACK.
>    - At L3408 (L3392 on for-next), refs =3D=3D 2 (1 in buffer_tree, 1 hel=
d
>      by the loop) and extent_buffer_under_io(eb) is true with
>      flags =3D=3D 0x15, logging "unable to release extent buffer" and
>      firing WARN_ON_ONCE(IS_ENABLED(CONFIG_BTRFS_DEBUG)) (panicking
>      systems configured with panic_on_warn=3D1).
>
> Race timeline:
>
> Thread A (endio_meta_workers)         Thread B (close_ctree())
> -----------------------------         ------------------------
> end_bbio_meta_write(bbio):
>   btrfs_meta_folio_clear_writeback()
>   buffer_tree_clear_mark(
>     eb, PAGECACHE_TAG_WRITEBACK)
>   <-- preempted / concurrent -->
>                                       btrfs_commit_super() ->
>                                         btrfs_btree_wait_writeback_range(=
)
>                                         (sees no PAGECACHE_TAG_WRITEBACK)
>                                       invalidate_and_check_btree_folios()=
:
>                                         invalidate_inode_pages2():
>                                           folio_wait_writeback() -> no-op
>                                           try_release_extent_buffer() -> =
0
>                                             (EXTENT_BUFFER_WRITEBACK set!=
)
>                                         xa_for_each(&fs_info->buffer_tree=
):
>                                           waits only on READING
>                                           btrfs_warn(... refs 2 flags 0x1=
5)
>                                           WARN_ON_ONCE(...)
>   clear_and_wake_up_bit(
>     EXTENT_BUFFER_WRITEBACK, &eb->bflags)

Good catch.
Fixed here:

https://lore.kernel.org/linux-btrfs/d9dc7f323f4f02f03c693bd79afb8f58ef0ef4d=
d.1797278749.git.fdmanana@suse.com/

Thanks.

>
> 3. Observed Kernel Log (for-next, commit d175eb4783a2)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
> Captured during clean unmount with zero fault injection and zero IO
> errors (flags 0x15 =3D BIT(0) EXTENT_BUFFER_UPTODATE | BIT(2)
> EXTENT_BUFFER_TREE_REF | BIT(4) EXTENT_BUFFER_WRITEBACK; refs 2 =3D
> buffer_tree ref + loop ref):
>
> Unmount timeline from console log:
>
> [  820.242068][T11949] BTRFS info (device loop1): last unmount of filesys=
tem f1c61385-1ae8-44cc-8172-8a301d7af084
> [  820.324307][   T14] BTRFS info (device loop1): qgroup scan completed (=
inconsistency flag cleared)
> [  820.421593][T11949] BTRFS warning (device loop1 state I): unable to re=
lease extent buffer 30670848 owner 2 gen 11 refs 2 flags 0x15
>
> Symbolized report:
>
> BTRFS warning (device loop1 state I): unable to release extent buffer 306=
70848 owner 2 gen 11 refs 2 flags 0x15
> ------------[ cut here ]------------
> IS_ENABLED(CONFIG_BTRFS_DEBUG) && found_err
> WARNING: fs/btrfs/disk-io.c:3404 at invalidate_and_check_btree_folios+0x7=
44/0x750 fs/btrfs/disk-io.c:3404, CPU#1: syz-executor/11949
> Modules linked in:
> CPU: 1 UID: 0 PID: 11949 Comm: syz-executor Tainted: G        W          =
 7.4.0-rc6-gd175eb4783a2-dirty #1 PREEMPT_{RT,(full)}
> Tainted: [W]=3DWARN
> Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/0=
1/2014
> RIP: 0010:invalidate_and_check_btree_folios+0x744/0x750 fs/btrfs/disk-io.=
c:3404
> RSP: 0018:ffa000000bc7fc30 EFLAGS: 00010293
> RAX: ffffffff841a8e73 RBX: 1fe2200005b80197 RCX: 0000000000000000
> RDX: ff11000023004b80 RSI: 0000000000000000 RDI: 00000000ffffffff
> RBP: 0000000000000001 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000100 R11: 0000000000000003 R12: ff1100002dc00cb8
> R13: dffffc0000000000 R14: ff1100002dc00000 R15: ff1100002dc02670
> FS:  000055558d481500(0000) GS:ff1100012a416000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 0000565340b1e858 CR3: 000000000e18a000 CR4: 0000000000751ef0
> PKRU: 80000000
> Call Trace:
>  <TASK>
>  close_ctree+0x7af/0x10c0 fs/btrfs/disk-io.c:4631
>  generic_shutdown_super+0x154/0x2f0 fs/super.c:723
>  kill_anon_super+0x40/0x70 fs/super.c:1315
>  btrfs_kill_super+0x46/0x60 fs/btrfs/super.c:2139
>  deactivate_locked_super+0xc8/0x120 fs/super.c:558
>  cleanup_mnt+0x21d/0x2c0 fs/namespace.c:1396
>  task_work_run+0x1ac/0x220 kernel/task_work.c:233
>  resume_user_mode_work include/linux/resume_user_mode.h:50 [inline]
>  __exit_to_user_mode_loop kernel/entry/common.c:70 [inline]
>  exit_to_user_mode_loop+0x211/0x7d0 kernel/entry/common.c:101
>  __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline=
]
>  syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:230 [=
inline]
>  syscall_exit_to_user_mode include/linux/entry-common.h:343 [inline]
>  do_syscall_64+0x340/0x560 arch/x86/entry/syscall_64.c:107
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
>  </TASK>
>
> 4. Diagnostic Confirmation on Mainline 7.4.0-rc6 (07aa4b02beee)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Without LOCKDEP/KCOV instrumentation, the natural window between
> buffer_tree_clear_mark() and clear_and_wake_up_bit() is very narrow:
> nearly 4,000 unpatched mount/dirty/umount stress cycles across
> PREEMPT(full) and CONFIG_PREEMPT_RT=3Dy on mainline 7.4.0-rc6
> (07aa4b02beee) did not trigger it naturally.
>
> To deterministically verify the exact race window on mainline
> 07aa4b02beee (SMP PREEMPT_DYNAMIC booted with preempt=3Dfull,
> CONFIG_BTRFS_DEBUG=3Dy, clean mkfs.btrfs, zero fault injection, zero IO
> errors), we temporarily inserted a single diagnostic msleep(200);
> strictly between buffer_tree_clear_mark(eb, PAGECACHE_TAG_WRITEBACK)
> and clear_and_wake_up_bit(EXTENT_BUFFER_WRITEBACK, &eb->bflags) in
> end_bbio_meta_write(). Mounting a clean image, creating 10 small files,
> and immediately running umount reproduced the exact warning and flags
> 0x15 on the very first unmount (with no sleeping-in-atomic/lockdep
> warnings and no IO errors):
>
> Diagnostic probe dmesg excerpt (with temporary msleep(200) between
> L2403 and L2404):
>
> [   19.379889] BTRFS info (device loop0): last unmount of filesystem 16b1=
d2d2-e97c-4763-b595-43b919c7a303
> [   19.384048] ------------[ cut here ]------------
> [   19.384055] WARNING: fs/btrfs/disk-io.c:3409 at invalidate_and_check_b=
tree_folios+0x2ae/0x650, CPU#0: umount/275
> [   19.388961] Modules linked in:
> [   19.390127] CPU: 0 UID: 0 PID: 275 Comm: umount Not tainted 7.4.0-rc6-=
g07aa4b02beee-dirty #4 PREEMPT(full)
> ...
> [   19.423663]  <TASK>
> [   19.424245]  ? __pfx_free_extent_buffer_clear_reading+0x10/0x10
> [   19.425938]  ? __pfx_invalidate_and_check_btree_folios+0x10/0x10
> [   19.427550]  close_ctree+0x6c7/0xbd0
> ...
> [   19.438163]  btrfs_kill_super+0x37/0x50
> [   19.440046]  deactivate_locked_super+0xa3/0x150
> [   19.441570]  cleanup_mnt+0x9a/0x130
> [   19.443296]  task_work_run+0x134/0x1f0
> ...
> [   19.475195] BTRFS warning (device loop0 state I): unable to release ex=
tent buffer 30605312 owner 10 gen 7 refs 2 flags 0x15
> [   19.475246] BTRFS warning (device loop0 state I): unable to release ex=
tent buffer 30621696 owner 5 gen 7 refs 2 flags 0x15
> [   19.475263] BTRFS warning (device loop0 state I): unable to release ex=
tent buffer 30638080 owner 1 gen 7 refs 2 flags 0x15
> [   19.475277] BTRFS warning (device loop0 state I): unable to release ex=
tent buffer 30654464 owner 4 gen 7 refs 2 flags 0x15
>
> 5. Discussion on Fix Direction
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> Notice two subtleties that make naively reordering operations in
> end_bbio_meta_write() unsafe:
>
> 1. Extent buffer lifetime / UAF and refs_lock synchronization:
>    Unlike read_extent_buffer_pages_nowait(), write_one_eb()
>    (fs/btrfs/extent_io.c:2436-2490) does not take an eb->refs
>    reference across bio flight; instead it relies on
>    EXTENT_BUFFER_WRITEBACK to prevent try_release_extent_buffer()
>    (fs/btrfs/extent_io.c:5028) from freeing eb. Simply clearing
>    EXTENT_BUFFER_WRITEBACK before buffer_tree_clear_mark() without
>    holding a reference on eb could cause a use-after-free on eb inside
>    buffer_tree_clear_mark(). Conversely, if an eb->refs reference is
>    held across writeback and dropped after clearing
>    EXTENT_BUFFER_WRITEBACK, clearing EXTENT_BUFFER_WRITEBACK and
>    dropping that reference must be synchronized under eb->refs_lock
>    (mirroring commit 690c2accacb1 / free_extent_buffer_clear_reading()
>    for EXTENT_BUFFER_READING), otherwise invalidate_and_check_btree_folio=
s()
>    could observe a refs > 2 false alert.
>
> 2. Concurrent writeback re-submission:
>    lock_extent_buffer_for_io() (fs/btrfs/extent_io.c:2126-2154)
>    serializes a new writeback on the same eb by waiting on
>    EXTENT_BUFFER_WRITEBACK, then sets EXTENT_BUFFER_WRITEBACK (under
>    eb->refs_lock), sets PAGECACHE_TAG_WRITEBACK (under
>    xas_lock_irqsave()), and write_one_eb() sets folio writeback.
>    Clearing EXTENT_BUFFER_WRITEBACK before
>    btrfs_meta_folio_clear_writeback(), or clearing
>    EXTENT_BUFFER_WRITEBACK before buffer_tree_clear_mark() without
>    synchronizing with lock_extent_buffer_for_io(), would allow a
>    subsequent writeback to race and have its newly set writeback flags
>    or PAGECACHE_TAG_WRITEBACK cleared by the earlier endio.
>
> Two complementary fix directions address both the unmount warning and
> the underlying wait contract cleanly:
>
> 1. In invalidate_and_check_btree_folios() (fs/btrfs/disk-io.c:3391-3393):
>    wait on EXTENT_BUFFER_WRITEBACK via wait_on_extent_buffer_writeback(eb=
)
>    alongside the existing EXTENT_BUFFER_READING wait before inspecting
>    refs and extent_buffer_under_io(eb).
> 2. In end_bbio_meta_write(): ensure btrfs_btree_wait_writeback_range()
>    cannot observe PAGECACHE_TAG_WRITEBACK cleared while
>    EXTENT_BUFFER_WRITEBACK is still set (fixing the wait contract for all
>    callers, including transaction and tree-log commits), while respecting
>    both the eb lifetime/refs_lock invariant and
>    lock_extent_buffer_for_io()'s xas_lock_irqsave() ordering.
>
> We would be happy to test a patch or prepare one based on your preferred
> approach.
>
> Best regards,
> Yifan Deng <cucdylandeng@gmail.com>
> Research Center for AISecurity, CUC (CyberUniCorn Team)
> School of Computer and Cyber Sciences, Communication University of China
>
