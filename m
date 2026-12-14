Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267878;
	b=xbS3YVmkJL494SIPb8HN9Dx9VruEkCv6gAsDHzYnF0BtjDFKpbe4nyUOlmOJK/9NhkMz
	 SzTg39eBAGiHSLY3PQ6DAg5L9fRxEZ2qO1U3Iv6G4y54MrCoXwQuirzCS89zplpJIRSY5
	 WhCmWjVLzmagk2DyBcJpG0B04B5k3bLHGyWh9ggM2HAWCD7y8WBJ8DGte6+5bf6a7TWyd
	 DV+H8ADBt5WgsaNV/AGQSSujUySPBhda1+RAV3DxniLZpKdXFx55zvTRymIpfPR0tANN4
	 CvOrzo3CLpQHIoTemfFK1Q7g4yUjyB720axDbwI2Vk/I+2PQVyAmupOG3y2sHPZ/FVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c/5veegy4jebvFsQCgXhSLCz2dUr1xgx2DzcX7ayUf8=;
	b=3K8t+Afqqd4Pph52BRRTuzRpvQrXdlPuO7MK3bahfvySFOuAHEAqkDaEEltyKy4hdEoO
	 wS7r/XRsLMSKykFc7JZPMEB3kAPrh1Zb69xL8inxgyLC67//lmNNfGFJqiWA614MnMO7i
	 mhHSLcPzAB9LIr3Oi4S8n4yQeYSvRk2Jryqp47eVVkweszq+99iJNdmeCoAIpekI5c3Nq
	 G4a6kfQofh49xa6zGhHw02wCBC88M+piRqgAusOtCH1CHLnoVoQpWgFxNowmI6Z9zX7EX
	 iuEa9cNNJaKGw4XsPvqo+8JImfJjHKuFOpkdS7xYifs4tV4AGqSyRi1EHPNFjOY5XcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYSvcqIT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09DE606A31D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 17:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYSvcqIT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 389751F01567
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 17:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267878;
	bh=c/5veegy4jebvFsQCgXhSLCz2dUr1xgx2DzcX7ayUf8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kYSvcqITrirawpk8mLJ0IhQY6Yv5MnIbiyZsZV2hw/Te2771+oPahrQTI5MN2h2a+
	 XiS+mA5Ifzv4GeuwBd1dTmKH0Y9n5jRHBl2z/jvZJSmwbniHmu+JMQtygboF5aQLYm
	 3VWR9HFtR1oRE3O60LDboF//sS4gQ6Qudv4b8OJGyfEieemcJCWbNkJ3O+GZdVqbPx
	 l2nx+VOvI7CWyGktzd6gumQaSsegglbk+yH/V5/Co1IWFrVKKD7K3HiC6smQTiXxn4
	 5YTtwueol1y7UrMmGmIP4N2AVCbUceo4aYa6LPXl32CTSjBMNrD9aSiTe7hfqUtuys
	 Q/a5DOiloGHww==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so2374528e87.0
        for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 09:04:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEmCebvRwWzORDG8w4imZeEYwV088KtAVaeo730xA3nP0D2gJ2YsrQxi086tsxYYv4tebVe8CrDms3X0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEI4LpbXUASoK0geyP9RQoSD4lNsjw+das6LJ68oPjRvLiHMfAO
	vp6cABoYh9HRYBAWuwKMmwJ/BSXTApUV61rvPBE4ZTo2KFou1aPKdgYNxTqHDxoEyh740mMCrc4
	aF2JhD7meNj0f3kEUkDUP9sOND/JX3Ho=
X-Received: by 2002:a05:6512:3e1e:b0:5c3:35fb:5679 with SMTP id
 2adb3069b0e04-5c51609cfa2mr1836026e87.37.1797267876498; Mon, 14 Dec 2026
 09:04:36 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213082708.3761726-1-cucdylandeng@gmail.com>
In-Reply-To: <20261213082708.3761726-1-cucdylandeng@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Mon, 14 Dec 2026 17:04:00 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4mpJYLaYhdpaBXXCpEBPVwNuTXuRTdUaMRn2y9P9_Z4Q@mail.gmail.com>
X-Gm-Features: Aa3M54pYvRyGs53FyCdwulZyXGmUE-b4x_fXI13EFxROAkFl87nshkIjkjhjH28
Message-ID: <CAL3q7H4mpJYLaYhdpaBXXCpEBPVwNuTXuRTdUaMRn2y9P9_Z4Q@mail.gmail.com>
Subject: Re: [BUG] btrfs: inode block reserve leak in nocow_one_range() when
 ordered extent allocation fails
To: Yifan Deng <cucdylandeng@gmail.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
	Filipe Manana <fdmanana@suse.com>, linux-btrfs@vger.kernel.org, aisec@cuc.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 8:27=E2=80=AFAM Yifan Deng <cucdylandeng@gmail.com>=
 wrote:
>
> Hi David, Chris, Qu, Filipe, and linux-btrfs developers,
>
> Our customized syzkaller-based fuzzer hit WARNINGs in btrfs_destroy_inode=
()
> (non-zero inode->block_rsv.reserved and inode->block_rsv.size) followed b=
y
> WARNING in check_removing_space_info() (space_info->bytes_may_use > 0)
> during unmount on kdave/btrfs-devel for-next (7.4.0-rc6-gd175eb4783a2),
> even though that tree already includes commit ccd58750bc96 ("btrfs: fix
> error path in nocow_one_range() that leads to inode block reserve leak").

Fix sent here:

https://lore.kernel.org/linux-btrfs/70cd8b81717c3a17a8031b29551ed14d6cc8342=
7.1797266423.git.fdmanana@suse.com/

Thanks.

>
> We reproduced all three warnings deterministically with a standalone C
> reproducer on both kdave/btrfs-devel for-next (d175eb4783a2, with
> ccd58750bc96 merged) and unmodified torvalds/linux mainline 7.4.0-rc6
> (07aa4b02beee, Not tainted before the first warning).
>
> 1. Affected Versions
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> - Reproduced deterministically on:
>   - kdave/btrfs-devel for-next 7.4.0-rc6-gd175eb4783a2
>     (commit d175eb4783a29f9582e17f1a3031f1ac1dd3ccd7, including
>     ccd58750bc96)
>   - torvalds/linux mainline 7.4.0-rc6-g07aa4b02beee
>     (commit 07aa4b02beee4a457f4d96b3a26d1a51faa2538f)
> - Related commits:
>   - Introduced by 13141df705b7 ("btrfs: make nocow_one_range() to do
>     cleanup on error").
>   - Partially addressed by ccd58750bc96 ("btrfs: fix error path in
>     nocow_one_range() that leads to inode block reserve leak"), which
>     fixes the race when btrfs_alloc_ordered_extent() succeeded and
>     btrfs_reloc_clone_csums() failed, while leaving the
>     IS_ERR_OR_NULL(ordered) failure paths leaking.
>
> 2. Root Cause Analysis
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> In kdave/btrfs-devel for-next (fs/btrfs/inode.c:1910-1987 on
> d175eb4783a2; lines 1883-1946 on mainline 07aa4b02beee),
> nocow_one_range() reads:
>
>     static int nocow_one_range(struct btrfs_inode *inode, struct folio *l=
ocked_folio,
>                                struct extent_state **cached,
>                                struct can_nocow_file_extent_args *nocow_a=
rgs,
>                                u64 file_pos, bool is_prealloc)
>     {
>         struct btrfs_ordered_extent *ordered =3D NULL;
>         const u64 len =3D nocow_args->file_extent.num_bytes;
>         const u64 end =3D file_pos + len - 1;
>         int ret =3D 0;
>
>         btrfs_lock_extent(&inode->io_tree, file_pos, end, cached);
>
>         if (is_prealloc) {
>             struct extent_map *em;
>
>             em =3D btrfs_create_io_em(inode, file_pos, &nocow_args->file_=
extent,
>                                     BTRFS_ORDERED_PREALLOC);
>             if (IS_ERR(em)) {
>                 ret =3D PTR_ERR(em);
>                 goto error;
>             }
>             btrfs_free_extent_map(em);
>         }
>
>         ordered =3D btrfs_alloc_ordered_extent(inode, file_pos, &nocow_ar=
gs->file_extent,
>                                              is_prealloc
>                                              ? (1U << BTRFS_ORDERED_PREAL=
LOC)
>                                              : (1U << BTRFS_ORDERED_NOCOW=
));
>         if (IS_ERR(ordered)) {
>             if (is_prealloc)
>                 btrfs_drop_extent_map_range(inode, file_pos, end, false);
>             ret =3D PTR_ERR(ordered);
>             goto error;
>         }
>
>         if (btrfs_is_data_reloc_root(inode->root)) {
>             ret =3D btrfs_reloc_clone_csums(ordered);
>             if (ret < 0)
>                 goto error;
>         }
>
>         btrfs_put_ordered_extent(ordered);
>         extent_clear_unlock_delalloc(inode, file_pos, end, locked_folio, =
cached,
>                                      EXTENT_LOCKED | EXTENT_DELALLOC |
>                                      EXTENT_CLEAR_DATA_RESV, 0);
>         return ret;
>
>     error:
>         extent_clear_unlock_delalloc(inode, file_pos, end, locked_folio, =
cached,
>                                      EXTENT_LOCKED | EXTENT_DELALLOC |
>                                      EXTENT_CLEAR_DATA_RESV,
>                                      PAGE_UNLOCK | PAGE_START_WRITEBACK |
>                                      PAGE_END_WRITEBACK);
>         if (!IS_ERR_OR_NULL(ordered)) {
>             btrfs_finish_ordered_extent(ordered, file_pos, len, false);
>             btrfs_put_ordered_extent(ordered);
>         }
>
>         btrfs_err(inode->root->fs_info, ...);
>         return ret;
>     }
>
> Here is the accounting mismatch on the error paths:
>
> 1. Before nocow_one_range() runs, EXTENT_DELALLOC holds an
>    inode->outstanding_extents count and the corresponding metadata
>    reservation in inode->block_rsv (size, reserved) and METADATA
>    space_info->bytes_may_use (393216 bytes / 0x60000 for one 4 KiB
>    extent).
>
> 2. Normally, btrfs_alloc_ordered_extent() -> alloc_ordered_extent()
>    (fs/btrfs/ordered-data.c:189, 226-228) calls
>    btrfs_mod_outstanding_extents(inode, 1), transferring metadata-release
>    responsibility to the ordered extent (released on finish via
>    btrfs_remove_ordered_extent() -> btrfs_delalloc_release_metadata()).
>    That is why commit ccd58750bc96 intentionally omits EXTENT_CLEAR_META_=
RESV
>    before calling btrfs_finish_ordered_extent() when ordered succeeded
>    and btrfs_reloc_clone_csums() failed.
>
> 3. However, when btrfs_create_io_em() fails (ordered =3D=3D NULL) or
>    btrfs_alloc_ordered_extent() fails (IS_ERR(ordered), e.g.,
>    kmem_cache_zalloc(btrfs_ordered_extent_cache, GFP_NOFS) returning NULL
>    -> -ENOMEM at fs/btrfs/ordered-data.c:189):
>    - alloc_ordered_extent() never reaches
>      btrfs_mod_outstanding_extents(inode, 1).
>    - At nocow_one_range()'s error: label, if (!IS_ERR_OR_NULL(ordered)) i=
s
>      false, so btrfs_finish_ordered_extent() and
>      btrfs_delalloc_release_metadata() never run.
>    - Yet extent_clear_unlock_delalloc() is called with only
>      EXTENT_LOCKED | EXTENT_DELALLOC | EXTENT_CLEAR_DATA_RESV --
>      omitting EXTENT_CLEAR_META_RESV (and EXTENT_DELALLOC_NEW |
>      EXTENT_DEFRAG). Inside btrfs_clear_delalloc_extent()
>      (fs/btrfs/inode.c:2707-2716 on for-next; :2655-2664 on mainline),
>      EXTENT_DELALLOC is cleared and inode->outstanding_extents is
>      decremented to 0, while btrfs_delalloc_release_metadata(inode, len,
>      true) is skipped.
>    - Back in run_delalloc_nocow() (fs/btrfs/inode.c:2191-2194,
>      2241-2253 on for-next), nocow_end causes the error handler to skip
>      [cur_offset, nocow_end] because nocow_one_range() already cleaned
>      its range.
>    - In addition, when btrfs_create_io_em() fails on prealloc (before
>      btrfs_alloc_ordered_extent() runs), btrfs_qgroup_free_data() is not
>      called on the error path either.
>
> 4. As a result, 0x60000 (393216) bytes remain permanently leaked in
>    inode->block_rsv.size, inode->block_rsv.reserved, and
>    space_info->bytes_may_use until unmount triggers WARN_ON() in
>    btrfs_destroy_inode() (twice) and check_removing_space_info().
>
> 3. Decoded Kernel Logs
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Part A -- Unmodified torvalds/linux mainline 7.4.0-rc6-g07aa4b02beee
> (PREEMPT(full), CONFIG_BTRFS_DEBUG=3Dy, CONFIG_FAILSLAB=3Dy), fail_nth=3D=
7:
>
> [   17.994194] FAULT_INJECTION: forcing a failure.
> name failslab, interval 1, probability 0, space 0, times 0
> [   17.994201] CPU: 0 UID: 0 PID: 331 Comm: repro_case17 Not tainted 7.4.=
0-rc6-g07aa4b02beee #6 PREEMPT(full)
> [   17.994205] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIO=
S 1.15.0-1 04/01/2014
> [   17.994208] Call Trace:
> [   17.994209]  <TASK>
> [   17.994211]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> [   17.994216]  should_fail_ex (lib/fault-inject.c:80 lib/fault-inject.c:=
181)
> [   17.994221]  should_failslab (mm/failslab.c:46)
> [   17.994230]  kmem_cache_alloc_noprof (mm/slub.c:4675 mm/slub.c:5011 mm=
/slub.c:5047)
> [   17.994235]  ? alloc_ordered_extent (fs/btrfs/ordered-data.c:189 (disc=
riminator 2))
> [   17.994242]  alloc_ordered_extent (fs/btrfs/ordered-data.c:189 (discri=
minator 2))
> ...
> [   17.994299]  btrfs_alloc_ordered_extent (fs/btrfs/ordered-data.c:321)
> ...
> [   17.994310]  run_delalloc_nocow (fs/btrfs/inode.c:1907 fs/btrfs/inode.=
c:2146)
> ...
> [   17.994336]  btrfs_run_delalloc_range (fs/btrfs/inode.c:2422)
> ...
> [   17.994372]  writepage_delalloc (fs/btrfs/extent_io.c:1685)
> ...
> [   17.994381]  btrfs_writepages (fs/btrfs/extent_io.c:2965)
> ...
> [   17.994381]  do_writepages (mm/page-writeback.c:2562)
> ...
> [   17.994381]  filemap_writeback (mm/filemap.c:386)
> ...
> [   17.994381]  sync_file_range (fs/sync.c:286)
> [   17.994381]  __x64_sys_sync_file_range (fs/sync.c:356 fs/sync.c:362 fs=
/sync.c:359 fs/sync.c:359)
> ...
> [   17.994650] BTRFS error (device loop0): nocow_one_range failed, root=
=3D5 inode=3D263 start=3D0 len=3D4096: -ENOMEM
> [   17.994661] BTRFS error (device loop0): run_delalloc_nocow failed, roo=
t=3D5 inode=3D263 start=3D0 len=3D4096 cur_offset=3D0 oe_cleanup=3D0 oe_cle=
anup_len=3D0 untouched_start=3D4096 untouched_len=3D0: -ENOMEM
> [   17.994669] BTRFS error (device loop0): failed to run delalloc range, =
root=3D5 ino=3D263 folio=3D0 submit_bitmap=3D0 start=3D0 len=3D4096: -ENOME=
M
> ...
> [   18.075023] ------------[ cut here ]------------
> [   18.075031] WARNING: fs/btrfs/inode.c:8096 at btrfs_destroy_inode+0x57=
5/0x6c0, CPU#0: repro_case17/331
> [   19.122340] Modules linked in:
> [   19.123556] CPU: 0 UID: 0 PID: 331 Comm: repro_case17 Not tainted 7.4.=
0-rc6-g07aa4b02beee #6 PREEMPT(full)
> [   19.126815] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIO=
S 1.15.0-1 04/01/2014
> [   19.129724] RIP: 0010:btrfs_destroy_inode (fs/btrfs/inode.c:8096 (disc=
riminator 1))
> ...
> [   19.205898] ------------[ cut here ]------------
> [   19.205902] WARNING: fs/btrfs/inode.c:8097 at btrfs_destroy_inode+0x57=
e/0x6c0, CPU#1: repro_case17/331
> ...
> [   19.303970] BTRFS info (device loop0): last unmount of filesystem 2222=
2222-3333-4444-5555-666666666617
> [   19.308812] ------------[ cut here ]------------
> [   19.308818] WARNING: fs/btrfs/block-group.c:4329 at check_removing_spa=
ce_info+0x1a4/0x2a0, CPU#0: repro_case17/331
> ...
> [   19.388957] BTRFS info (device loop0 state I): space_info METADATA (su=
b-group id 0) has 32931840 free, is not full
> [   19.388999] BTRFS info (device loop0 state I): space_info total=3D3355=
4432, used=3D163840, pinned=3D0, reserved=3D0, may_use=3D393216, readonly=
=3D65536 zone_unusable=3D0
>
> Part B -- Confirmation on kdave/btrfs-devel for-next (7.4.0-rc6-gd175eb47=
83a2,
> with commit ccd58750bc96 already merged), fail_nth=3D7:
>
> [   49.486001]  alloc_ordered_extent (fs/btrfs/ordered-data.c:189 (discri=
minator 21))
> ...
> [   49.486021]  btrfs_alloc_ordered_extent (fs/btrfs/ordered-data.c:321)
> [   49.486045]  run_delalloc_nocow (fs/btrfs/inode.c:1934 (discriminator =
257) fs/btrfs/inode.c:2187 (discriminator 257))
> ...
> [   49.486348] BTRFS error (device loop1): nocow_one_range failed, root=
=3D5 inode=3D263 start=3D0 len=3D4096: -ENOMEM
> [   49.486360] BTRFS error (device loop1): run_delalloc_nocow failed, roo=
t=3D5 inode=3D263 start=3D0 len=3D4096 cur_offset=3D0 oe_cleanup=3D0 oe_cle=
anup_len=3D0 untouched_start=3D4096 untouched_len=3D0: -ENOMEM
> [   49.486372] BTRFS error (device loop1): failed to run delalloc range, =
root=3D5 ino=3D263 folio=3D0 submit_bitmap=3D0 start=3D0 len=3D4096: -ENOME=
M
> ...
> [   49.551053] inode->block_rsv.reserved
> [   49.551058] WARNING: fs/btrfs/inode.c:8158 at btrfs_destroy_inode+0x68=
6/0x7d0, CPU#0: repro_case17/9340
> ...
> [   50.890969] inode->block_rsv.size
> [   50.890974] WARNING: fs/btrfs/inode.c:8159 at btrfs_destroy_inode+0x69=
4/0x7d0, CPU#0: repro_case17/9340
> ...
> [   51.028579] BTRFS info (device loop1): last unmount of filesystem 2222=
2222-3333-4444-5555-666666666617
> [   51.034287] space_info->bytes_pinned > 0 || space_info->bytes_may_use =
> 0
> [   51.034290] WARNING: fs/btrfs/block-group.c:4331 at check_removing_spa=
ce_info+0x110/0x2c0, CPU#1: repro_case17/9340
> ...
> [   51.186924] BTRFS info (device loop1 state I): space_info total=3D3355=
4432, used=3D163840, pinned=3D0, reserved=3D0, may_use=3D393216, readonly=
=3D65536 zone_unusable=3D0
>
> 4. Standalone C Reproducer
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> Requires CONFIG_FAULT_INJECTION=3Dy, CONFIG_FAILSLAB=3Dy,
> CONFIG_FAULT_INJECTION_DEBUG_FS=3Dy, and CONFIG_BTRFS_DEBUG=3Dy.
>
> Build and run on a clean 128 MiB btrfs image:
>
>   gcc -O2 -Wall -Wextra -o repro_case17 repro_btrfs_nocow_block_rsv_leak.=
c
>   truncate -s 128M img17.raw && mkfs.btrfs -q img17.raw
>   DEV=3D$(losetup -f --show img17.raw)
>   ./repro_case17 "$DEV" /mnt/test17
>   # Prints:
>   #   fail_nth=3D3 sync_file_range failed: Cannot allocate memory
>   #   fail_nth=3D4 sync_file_range failed: Cannot allocate memory
>   #   fail_nth=3D7 sync_file_range failed: Cannot allocate memory
>   losetup -d "$DEV"
>
> Source (repro_btrfs_nocow_block_rsv_leak.c):
>
> #define _GNU_SOURCE
> #include <errno.h>
> #include <fcntl.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <sys/mount.h>
> #include <sys/stat.h>
> #include <unistd.h>
>
> #ifndef SYNC_FILE_RANGE_WRITE
> #define SYNC_FILE_RANGE_WRITE 2
> #endif
>
> #define NUM_FILES 40
>
> static int write_str_file(const char *path, const char *val)
> {
>         int fd =3D open(path, O_WRONLY | O_CLOEXEC);
>
>         if (fd < 0)
>                 return -errno;
>         ssize_t len =3D (ssize_t)strlen(val);
>         ssize_t n =3D write(fd, val, (size_t)len);
>         int saved =3D errno;
>
>         close(fd);
>         return (n =3D=3D len) ? 0 : -(saved ? saved : EIO);
> }
>
> static int fail_nth_fd =3D -1;
>
> static void set_fail_nth(int val)
> {
>         char buf[32];
>         int n =3D snprintf(buf, sizeof(buf), "%d\n", val);
>
>         if (fail_nth_fd < 0)
>                 return;
>         /*
>          * Retry clearing to 0 if an unconsumed fail-nth trips fail_userc=
opy
>          * inside kstrtouint_from_user().
>          */
>         for (int i =3D 0; i < 16; i++) {
>                 ssize_t w =3D write(fail_nth_fd, buf, (size_t)n);
>
>                 if (w =3D=3D n)
>                         return;
>                 if (errno !=3D EFAULT && errno !=3D ENOMEM) {
>                         perror("write /proc/self/fail-nth");
>                         return;
>                 }
>         }
> }
>
> static void setup_failslab_debugfs(void)
> {
>         if (mount("debugfs", "/sys/kernel/debug", "debugfs", 0, NULL) < 0=
 &&
>             errno !=3D EBUSY)
>                 perror("mount debugfs");
>
>         if (write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", =
"N") < 0)
>                 perror("disable failslab ignore-gfp-wait");
>
>         fail_nth_fd =3D open("/proc/self/fail-nth", O_WRONLY | O_CLOEXEC)=
;
>         if (fail_nth_fd < 0)
>                 perror("open /proc/self/fail-nth");
> }
>
> static void safe_umount(const char *mnt)
> {
>         for (int i =3D 0; i < 50; i++) {
>                 if (umount2(mnt, 0) =3D=3D 0)
>                         return;
>                 if (errno !=3D EBUSY) {
>                         perror("umount2");
>                         return;
>                 }
>                 usleep(20000);
>         }
>         umount2(mnt, MNT_DETACH);
> }
>
> int main(int argc, char **argv)
> {
>         if (argc !=3D 3) {
>                 fprintf(stderr, "Usage: %s <dev> <mnt>\n", argv[0]);
>                 return 2;
>         }
>
>         const char *dev =3D argv[1];
>         const char *mnt =3D argv[2];
>         char path[512];
>         char buf_a[4096];
>         char buf_b[4096];
>
>         memset(buf_a, 'A', sizeof(buf_a));
>         memset(buf_b, 'B', sizeof(buf_b));
>
>         setup_failslab_debugfs();
>         mkdir(mnt, 0755);
>
>         if (mount(dev, mnt, "btrfs", 0, "nodatacow") < 0) {
>                 perror("mount btrfs nodatacow");
>                 write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wai=
t", "Y");
>                 return 1;
>         }
>
>         /*
>          * Create files with committed 4 KiB extents on disk so later
>          * overwrites take the run_delalloc_nocow() -> nocow_one_range() =
path.
>          */
>         for (int n =3D 1; n <=3D NUM_FILES; n++) {
>                 snprintf(path, sizeof(path), "%s/f_%d", mnt, n);
>                 int fd =3D open(path, O_CREAT | O_RDWR | O_TRUNC | O_CLOE=
XEC, 0644);
>
>                 if (fd < 0) {
>                         perror("open prep file");
>                         goto out_umount;
>                 }
>                 if (pwrite(fd, buf_a, sizeof(buf_a), 0) !=3D sizeof(buf_a=
)) {
>                         perror("pwrite prep");
>                         close(fd);
>                         goto out_umount;
>                 }
>                 if (fsync(fd) < 0) {
>                         perror("fsync prep");
>                         close(fd);
>                         goto out_umount;
>                 }
>                 close(fd);
>         }
>
>         /*
>          * Overwrite each file (creating delalloc + inode->block_rsv meta=
data
>          * reservation), then inject a slab failure at increasing nth dep=
ths
>          * during writeback so btrfs_alloc_ordered_extent() fails in
>          * nocow_one_range() and leaks inode->block_rsv / bytes_may_use.
>          */
>         for (int n =3D 1; n <=3D NUM_FILES; n++) {
>                 snprintf(path, sizeof(path), "%s/f_%d", mnt, n);
>                 int fd =3D open(path, O_RDWR | O_CLOEXEC);
>
>                 if (fd < 0) {
>                         perror("open overwrite file");
>                         continue;
>                 }
>                 if (pwrite(fd, buf_b, sizeof(buf_b), 0) !=3D sizeof(buf_b=
)) {
>                         perror("pwrite overwrite");
>                         close(fd);
>                         continue;
>                 }
>
>                 set_fail_nth(n);
>                 int ret =3D sync_file_range(fd, 0, sizeof(buf_b),
>                                           SYNC_FILE_RANGE_WRITE);
>                 int saved =3D errno;
>
>                 set_fail_nth(0);
>                 if (ret < 0)
>                         printf("fail_nth=3D%d sync_file_range failed: %s\=
n",
>                                n, strerror(saved));
>
>                 close(fd);
>         }
>
> out_umount:
>         set_fail_nth(0);
>         if (fail_nth_fd >=3D 0)
>                 close(fail_nth_fd);
>         write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait", "Y")=
;
>         safe_umount(mnt);
>         return 0;
> }
>
> 5. Discussion on Fix Direction
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> At nocow_one_range()'s error: label (fs/btrfs/inode.c:1962-1986 on
> for-next d175eb4783a2), ownership of the metadata reservation depends on
> whether btrfs_alloc_ordered_extent() succeeded:
>
> 1. Preserve commit ccd58750bc96 when !IS_ERR_OR_NULL(ordered)
>    (alloc_ordered_extent() already incremented inode->outstanding_extents
>    and transferred metadata-release responsibility to the ordered
>    extent): keep clear_bits as EXTENT_LOCKED | EXTENT_DELALLOC |
>    EXTENT_CLEAR_DATA_RESV before calling btrfs_finish_ordered_extent() an=
d
>    btrfs_put_ordered_extent().
>
> 2. When IS_ERR_OR_NULL(ordered) (either btrfs_create_io_em() or
>    btrfs_alloc_ordered_extent() failed, so no ordered extent owns the
>    reservation), pass EXTENT_LOCKED | EXTENT_DELALLOC |
>    EXTENT_DELALLOC_NEW | EXTENT_DEFRAG | EXTENT_DO_ACCOUNTING to
>    extent_clear_unlock_delalloc() (note that EXTENT_DO_ACCOUNTING in
>    fs/btrfs/extent-io-tree.h:70-71 expands to EXTENT_CLEAR_META_RESV |
>    EXTENT_CLEAR_DATA_RESV), and call btrfs_qgroup_free_data(inode, NULL,
>    file_pos, len, NULL); -- matching cow_one_range()'s free_reserved: pat=
h
>    (inode.c:1307-1313) and run_delalloc_nocow()'s untouched cleanup
>    (inode.c:2307-2314). (btrfs_qgroup_free_data() is a no-op if
>    alloc_ordered_extent() already cleared EXTENT_QGROUP_RESERVED, while
>    avoiding a qgroup leak if btrfs_create_io_em() failed earlier.)
>
> We would be happy to test a patch or prepare one based on your preferred
> approach.
>
> Best regards,
> Yifan Deng <cucdylandeng@gmail.com>
> Research Center for AISecurity, CUC (CyberUniCorn Team)
> School of Computer and Cyber Sciences, Communication University of China
>
