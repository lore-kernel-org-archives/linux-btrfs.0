Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699700;
	b=FW6LJlXhAIP+6hpUC2Ts9oHfy4/TmeqI8Zw2cesp/rJAiXajojmcN45W9UBuKOOpjl8O
	 507QRcASv95H8V1fo4ou00rveMnXlZ39ukuxm4JyIh3vH3Shc25h5XfP624kmIdtSRIUA
	 MhXzprTOBVbQmOpJUmrUXDYYQO/I1nTAvlHPwGVfug510ujsMLWKaRpMmhrz4OFFACADP
	 bsPaz/Pw2O+OTr1dGL0dwrNQCH4nfVX9aqUrc7X7kbRPL6V1rX9VmGcWEUkvw6i7bFgUX
	 54Rf2WGUkY9GSFeqNDzLUkLNmrwMmTCsFxY06I/VdAs1MY6Q46b/x6k5stvDo8UTw5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699700;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xozadYOVhgvpMqVfiZPRYlusWr/bBtl+UkEYCt2/vOg=;
	b=mJvQlNAQAfuZIT9TrJZ8a1407QtoP40unzZU9+QSVg7OAs0zZHvizKjk4foS+c+kAuXx
	 wf6Zdml1MvPZQxZxWIUFHgQxW8xOz2Rshdd/5RrMos19GbeAXXtKE1oZMV7/Lz/wOT7cc
	 WSYwOsyn6ka1hDfMrpH6BBJ1LMGS9fZY4YhAFfuYUzDMhXEMWcjlgfCvgnaoK5tq6znOP
	 PNFQjGVGbLKGN3Ft1h1hFSPx+A0+JXHLC39RVXD3gNhQRNNOKtDDDjUnZj10Nth8R7xRJ
	 AnMEWPaohbkVjOlq0VQuF7IVlSpV0sdl0Nb1ITiXVXHWkh+NLbtMimlM+BaE3nwhckQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDbGhrn5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6742606A32F
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 17:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDbGhrn5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FEAB1F000DA
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 17:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699700;
	bh=xozadYOVhgvpMqVfiZPRYlusWr/bBtl+UkEYCt2/vOg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JDbGhrn5kIWOwtJUSwJ7BdlVk0eGIUJb4Jag5ltVUFZOVQ+3+6n8qm8O0W0IgutoJ
	 1P9ui2TJ872xgQBen0mZzWpBe0ZnZT/ZhZgIRijkC78pkI3DLI8b05Fy5hiXAV96cS
	 TsiMpfSYS3rMmbKOzYnLu2LlinQH35FayrcvfPknoRlN7NF/B1h3xFyDyh/50DVOhL
	 BlZS4JjRjl3rf30h6unimtNTRc+wK5+ZV4/9QJKd6NAuN5+j8xrwy8xuDwFfYAnygS
	 XvbUOb4lORmhq4i8JTahRFURwlf6XlufPWebhA0RyaTG9nqFb63RjAfhoxUZKWEOZZ
	 SSZPCsbAjzRDw==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b035644debso28022011fa.3
        for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 09:01:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFilLH0ZAMwl1fcuPKaN//gYfvNgC/nmpnM2TujlcDdrJEFpHAO1qIse6BmPddEe8bHsWi+eSRZWsjwrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGia1LkiGp8sf5O2Hojw79QOiCFGgPcPRwtJCoJxHFXjPjGO4rO
	Ngy6aHXhIFR9Fkaw8BDl7lhlND379m8nUxVZMfixeFMz/VF6mvityzjZy6s2cv2L2Kjs1SM/CIA
	gvAt/UvDRYwYdTpogcWZetb3dKe0LiSM=
X-Received: by 2002:a05:6512:3e29:b0:5c3:a7a5:883f with SMTP id
 2adb3069b0e04-5c580a50c2emr379088e87.39.1797699698615; Sat, 19 Dec 2026
 09:01:38 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219061416.3847724-1-cucdylandeng@gmail.com>
In-Reply-To: <20261219061416.3847724-1-cucdylandeng@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sat, 19 Dec 2026 17:01:02 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5WE3Hw04zsmpr3MgHqCohrFiL_=vygrHLC+touM3t1fg@mail.gmail.com>
X-Gm-Features: Aa3M54p0czRDrdpfUHG8tVGLZJhVLY7Vhu27uElZp7b-rbD7af02kX6nFvVt0Mw
Message-ID: <CAL3q7H5WE3Hw04zsmpr3MgHqCohrFiL_=vygrHLC+touM3t1fg@mail.gmail.com>
Subject: Re: [BUG] btrfs: KASAN slab-use-after-free read of info->trim_state
 in btrfs_remove_free_space()
To: Yifan Deng <cucdylandeng@gmail.com>
Cc: Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org, aisec@cuc.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 6:14=E2=80=AFAM Yifan Deng <cucdylandeng@gmail.com>=
 wrote:
>
> Hi Filipe, David, Chris, Qu, and linux-btrfs developers,
>
> We found a reproducible slab-use-after-free read in
> btrfs_remove_free_space() (fs/btrfs/free-space-cache.c:1615-1641 on
> mainline 7.4.0-rc6-g07aa4b02beee, also present in btrfs-devel/for-next).

Fix here:

https://lore.kernel.org/linux-btrfs/7785a08ef649ed5266dfa45d85895b976ab2178=
f.1797698884.git.fdmanana@suse.com/

Thanks.

>
> When removing a middle range from a non-bitmap free space entry
> (info->offset < offset and offset + bytes < old_end), btrfs_remove_free_s=
pace()
> shrinks `info` to the prefix, re-inserts it into `ctl` via
> link_free_space(ctl, info) (line 1619), and unlocks `ctl->tree_lock`
> (line 1633) before passing `info->trim_state` (line 1638) to
> __btrfs_add_free_space():
>
>     info->bytes =3D offset - info->offset;
>     ret =3D link_free_space(ctl, info);
>     ...
>     spin_unlock(&ctl->tree_lock);
>
>     ret =3D __btrfs_add_free_space(block_group,
>                                  offset + bytes,
>                                  old_end - (offset + bytes),
>                                  info->trim_state);
>
> Once `ctl->tree_lock` is dropped, a concurrent btrfs_find_space_for_alloc=
()
> (fs/btrfs/free-space-cache.c:1873) can allocate that exact `info` extent
> and free it with kmem_cache_free() before `info->trim_state` is read.
> Saving `enum btrfs_trim_state trim_state =3D info->trim_state;` before
> link_free_space() / spin_unlock(&ctl->tree_lock) prevents the UAF.
>
> We reproduced this cleanly on unmodified mainline 7.4.0-rc6-g07aa4b02beee
> (Not tainted) on a clean mkfs.btrfs image with -o nossd,fragment=3Ddata
> while running concurrent writes/fallocate (caching_thread() sets
> block_group->cached =3D BTRFS_CACHE_FINISHED before calling
> fragment_free_space()). Note that btrfs_remove_free_space() is also
> used in non-debug kernels via log replay (btrfs_pin_extent_for_log_replay=
()
> and __exclude_logged_extent()).
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> BUG: KASAN: slab-use-after-free in btrfs_remove_free_space (fs/btrfs/free=
-space-cache.c:1635)
> Read of size 4 at addr ff11000004a35e28 by task kworker/u16:5/361
>
> CPU: 3 UID: 0 PID: 361 Comm: kworker/u16:5 Not tainted 7.4.0-rc6-g07aa4b0=
2beee #12 PREEMPT(full)
> Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/0=
1/2014
> Workqueue: btrfs-cache btrfs_work_helper
> Call Trace:
>  <TASK>
>  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
>  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
>  ? btrfs_remove_free_space (fs/btrfs/free-space-cache.c:1635)
>  kasan_report (mm/kasan/report.c:595)
>  ? btrfs_remove_free_space (fs/btrfs/free-space-cache.c:1635)
>  btrfs_remove_free_space (fs/btrfs/free-space-cache.c:1635)
>  fragment_free_space (fs/btrfs/block-group.c:535)
>  caching_thread (fs/btrfs/block-group.c:936)
>  btrfs_work_helper (fs/btrfs/async-thread.c:312)
>  process_one_work (kernel/workqueue.c:3512)
>  worker_thread (kernel/workqueue.c:3595 kernel/workqueue.c:3676)
>  kthread (kernel/kthread.c:436)
>  ret_from_fork (arch/x86/kernel/process.c:158)
>  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
>  </TASK>
>
> Allocated by task 361:
>  kasan_save_stack (mm/kasan/common.c:57)
>  kasan_save_track (mm/kasan/common.c:79)
>  __kasan_slab_alloc (mm/kasan/common.c:354 mm/kasan/common.c:380)
>  kmem_cache_alloc_noprof (include/linux/kasan.h:257 mm/slub.c:4720 mm/slu=
b.c:5033 mm/slub.c:5047)
>  __btrfs_add_free_space (fs/btrfs/free-space-cache.c:1375)
>  btrfs_add_new_free_space (fs/btrfs/block-group.c:592)
>  btrfs_load_free_space_tree (fs/btrfs/free-space-tree.c:1625 fs/btrfs/fre=
e-space-tree.c:1752)
>  caching_thread (fs/btrfs/block-group.c:917)
>
> Freed by task 554:
>  kasan_save_stack (mm/kasan/common.c:57)
>  kasan_save_track (mm/kasan/common.c:79)
>  kasan_save_free_info (mm/kasan/generic.c:599)
>  __kasan_slab_free (mm/kasan/common.c:267 mm/kasan/common.c:299)
>  kmem_cache_free (include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:6637=
 mm/slub.c:6764)
>  btrfs_find_space_for_alloc (fs/btrfs/free-space-cache.c:1873)
>  find_free_extent (fs/btrfs/extent-tree.c:3979 fs/btrfs/extent-tree.c:400=
2 fs/btrfs/extent-tree.c:4200 fs/btrfs/extent-tree.c:4745)
>  btrfs_reserve_extent (fs/btrfs/extent-tree.c:4900 (discriminator 3))
>  cow_file_range (fs/btrfs/inode.c:1204 fs/btrfs/inode.c:1391)
>  btrfs_run_delalloc_range (fs/btrfs/inode.c:2432)
>  writepage_delalloc (fs/btrfs/extent_io.c:1685)
>  extent_write_cache_pages (fs/btrfs/extent_io.c:2081 fs/btrfs/extent_io.c=
:2834)
>  btrfs_writepages (fs/btrfs/extent_io.c:2965)
>  do_writepages (mm/page-writeback.c:2562)
>  filemap_writeback (mm/filemap.c:386)
>  start_delalloc_inodes (fs/btrfs/inode.c:8917)
>  btrfs_start_delalloc_roots (fs/btrfs/inode.c:8977)
>  flush_space (fs/btrfs/space-info.c:773 fs/btrfs/space-info.c:883)
>  do_async_reclaim_metadata_space (fs/btrfs/space-info.c:1211)
>  btrfs_async_reclaim_metadata_space (fs/btrfs/space-info.c:1278)
>
> The buggy address belongs to the object at ff11000004a35dc8
> which belongs to the cache btrfs_free_space of size 104
> The buggy address is located 96 bytes inside of
> freed 104-byte region [ff11000004a35dc8, ff11000004a35e30)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Best regards,
> Yifan Deng <cucdylandeng@gmail.com>
> Research Center for AISecurity, CUC (CyberUniCorn Team)
> School of Computer and Cyber Sciences, Communication University of China
>
