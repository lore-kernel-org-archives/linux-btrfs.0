Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586797;
	b=3Eg3vg20MoJgZrh8E7fpKdvQdcr11MI9tq2PQm3vWzDJIgAxzfdA5xkARRtpBO6RBkFz
	 ZhK+nVNq76MbFtIanOXbTvTBYcdshh+2IQ+cfsUFu74GNqpOfmGsOkL2DEKysXbyKrv0H
	 CGDpEJuOCZOtd2Kqr32EFdpIqNsZJHEQDj75AH4UziyO20Mu9GlcTvX0OjdoPpvLvVje5
	 +skuKKmK6W8feVAI5+DHUTgnILGcMzJ21b8jTgPsUQoSS7CIiFpvQb9u6RjYr4Is7sZeZ
	 LUaJwMMXQNAHeVCXA8H121uqM20q1Vd0/rn8KhbQ+St5oSuFiI3Or5O8+IV4oi+x2og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586797;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=omS7N4xR0tu3JqRqHLIevoNh+Q6cB9zWVNBPSW1rY6Q=;
	b=lIFtcndhl4sLMWRFwxHg5VQrv6KgIq9NP3nADKFMmZG8Y+JMra43S1dmst4jzpwZmJ3k
	 NlTXKzNVUBy8paXqJBvpbRmcJuMYJEa4VwZ5Jz4mb8rSRGuJwJJ97AjVeZzgKrxkZTTj4
	 9DkNtDuP5eKbl3+ErSTwneyI3ZgksNiyKKboZY6iHheoO+eAswNnSuXu02R/Q/Ag8yWkP
	 yepBfjD+Go9l2sdTrN+tMDPDAzMPzAiigsEiryunFylofMWraST1OOB5WCKlaA1IL9Fjj
	 84eFnVtuCmM+jKCcmzFXLmIY/9TUNcpox5H4YLMsIeQT9UUGY1rZnaNeakTJ87R6W5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b62hZl6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7950B606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 09:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b62hZl6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D31E1F000DB
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 09:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586797;
	bh=omS7N4xR0tu3JqRqHLIevoNh+Q6cB9zWVNBPSW1rY6Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=b62hZl6RyQLbIv0VsCodaqFjQI2r6gROsrQMMmEA1nX+QcX//HLu9VovmoAhaowfy
	 waIje8JPJpy68dp5Rtm8CHzdp9Ctxl/BOCM1dJ4IctDHUr+2Rs3BGAIV7M8glhVHJ9
	 ouSjxTu7GADVaF1oME2rdhaQ/ozmMicDv+qrq/7qMOCx2EJ7YmRcW3BoQQ9lgtPBLr
	 BFUxHNC2zw3x+YQHyuWiAh8LFiGv0Cufq44hyi+hWgKn11TuYLo0mmisuB9txBbiZv
	 Ywak8xjPg391RPQX0TP/JM0nqnh5dIqGIkWX9NNjcAKHWrTGrTj+t9qeNotUfRqPdy
	 1yvp0aDsNLF3Q==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b8ae479cfdso3557261fa.1
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 01:39:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4u7ebFwIa/dUe5yk3IM71dFmvxQefIpS/gIDKgeSBw6VAv7+32QjSV1BTswUNrFylilyru1jcdsJg8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCRGXygfUu1yCbVqUB91xLDJ8xWr7/PdBwWwgqjfvQg3dwkiH6
	Vwdn2gCX3sixtoU8KJwBHa/b9iGQrFVPp9BqhboTCDPW0WUqJf3FKRVIiz0TE7nugseZv7invMq
	NuhwqZLSsg5JN793sqp6uJV2v5Tl/tIs=
X-Received: by 2002:a05:6512:104c:b0:5c1:4f54:a702 with SMTP id
 2adb3069b0e04-5c55ac7cef2mr1006889e87.6.1797586795359; Fri, 18 Dec 2026
 01:39:55 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218074924.3364401-1-cucdylandeng@gmail.com>
In-Reply-To: <20261218074924.3364401-1-cucdylandeng@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Fri, 18 Dec 2026 09:39:18 +0000
X-Gmail-Original-Message-ID: <CAL3q7H59GudeKjrO7u8Bpt2=JD3Zm8+wKk2Zb4DX7vZbuWEj6Q@mail.gmail.com>
X-Gm-Features: Aa3M54qWvxDGiWffSH_es7nio6I1hA9zjPdu2LvaLLu9y6Bey95PeU4ZzMSP7H0
Message-ID: <CAL3q7H59GudeKjrO7u8Bpt2=JD3Zm8+wKk2Zb4DX7vZbuWEj6Q@mail.gmail.com>
Subject: Re: [BUG] btrfs: unbalanced delayed iput in log_new_dir_dentries()
 when btrfs_alloc_path() fails
To: Yifan Deng <cucdylandeng@gmail.com>
Cc: Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org, aisec@cuc.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 7:49=E2=80=AFAM Yifan Deng <cucdylandeng@gmail.com>=
 wrote:
>
> Hi Filipe, David, Chris, Qu, and linux-btrfs developers,
>
> We found a reproducible VFS inode refcount underflow / BUG in
> log_new_dir_dentries() (fs/btrfs/tree-log.c) when btrfs_alloc_path() fail=
s
> with -ENOMEM. On cleanup at out:, log_new_dir_dentries() queues an extra
> btrfs_add_delayed_iput(curr_inode) for start_inode even though it exited
> before taking the matching ihold(&curr_inode->vfs_inode).

Thanks for the report.

Btw, that paragraph is all you need to send to report this bug.
It's a trivial bug, there's no need to come up with a C reproducer and
all the mountain of text below.

Fix sent here:

https://lore.kernel.org/linux-btrfs/9536d5783a23f394a0515ca945ea27b33113d5e=
e.1797585929.git.fdmanana@suse.com/


>
> On kernels built with CONFIG_DEBUG_VFS=3Dy, this triggers
> VFS_BUG_ON_INODE(icount_read_once(inode) < 1) / kernel BUG in dentry_kill=
()
> -> iput() (or I_FREEING | I_CLEAR on delayed iput). On kernels without
> CONFIG_DEBUG_VFS, iput() silently underflows inode->i_count from 0 to -1,
> triggering "VFS: Busy inodes after unmount" / leaking/corrupting inode st=
ate.
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> 1. Affected Versions & Introducing Commit
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> - Verified deterministically on unmodified torvalds/linux mainline:
>   7.4.0-rc6-g07aa4b02beee (Not tainted, CONFIG_DEBUG_VFS=3Dy, clean mkfs.=
btrfs).
> - Also present in kdave/btrfs-devel for-next (commit d175eb4783a2,
>   fs/btrfs/tree-log.c:5942-6061) and observed during fuzzing on
>   linux-next (7.4.0-rc6-next-20261211, commit b9e6e52465c9, crashing at
>   fs/inode.c:2063).
> - Fixes: bb10bfba7526 ("btrfs: tracepoints: add trace event for log_new_d=
ir_dentries()")
>
> Note: Commit bb10bfba7526 converted an early `return -ENOMEM;` after
> `btrfs_alloc_path()` into `goto out;` so `trace_btrfs_log_new_dir_dentrie=
s_exit()`
> would run, leaving `curr_inode =3D start_inode` from declaration while ju=
mping
> past `ihold(&curr_inode->vfs_inode)`. We audited the other 9 functions in
> fs/btrfs/tree-log.c with matching trace_*_enter/exit pairs (`btrfs_sync_l=
og`,
> `btrfs_add_conflicting_inode`, `btrfs_log_conflicting_inodes`,
> `btrfs_log_new_delayed_dentries`, `btrfs_log_inode`, `btrfs_log_all_paren=
ts`,
> `btrfs_log_all_new_ancestors`, `btrfs_log_inode_parent`, and
> `btrfs_log_new_name`); none share this issue (no other function in
> fs/btrfs/tree-log.c calls ihold()).
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> 2. Root Cause & i_count Lifecycle Walkthrough (Mainline 7.4.0-rc6)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> In fs/btrfs/tree-log.c:5886-6026:
>
>   static int log_new_dir_dentries(struct btrfs_trans_handle *trans,
>                                   struct btrfs_inode *start_inode,
>                                   struct btrfs_log_ctx *ctx)
>   {
>           ...
>           u64 ino =3D btrfs_ino(start_inode);
>           struct btrfs_inode *curr_inode =3D start_inode;   /* line 5895 =
*/
>           int ret =3D 0;
>
>           trace_btrfs_log_new_dir_dentries_enter(trans, start_inode);
>
>           path =3D btrfs_alloc_path();                      /* line 5900 =
*/
>           if (!path) {
>                   ret =3D -ENOMEM;
>                   goto out;                               /* line 5903 */
>           }
>
>           /* Pairs with btrfs_add_delayed_iput below. */
>           ihold(&curr_inode->vfs_inode);                  /* line 5907 */
>           ...
>   out:
>           btrfs_free_path(path);
>           if (curr_inode)
>                   btrfs_add_delayed_iput(curr_inode);     /* line 6014 */
>
> 1. Consider logging directory `d1` containing newly created subdirectory =
`d2`,
>    which in turn contains `d3`:
>    - `dentry(d2)` holds 1 VFS inode reference on `d2` (`i_count =3D=3D 1`=
).
>    - `fsync(d1)` -> `btrfs_log_inode(d1)` -> `log_new_delayed_dentries()`
>      (`fs/btrfs/tree-log.c:6863-6884`) calls:
>        * Line 6863: `di_inode =3D btrfs_iget_logging(key.objectid, inode-=
>root);`
>          (`d2->i_count`: `1 -> 2`).
>        * Line 6878: `btrfs_log_inode(trans, di_inode, LOG_INODE_ALL, ctx)=
`
>          logs `d2` and sets `ctx->log_new_dentries =3D true`.
>        * Line 6881: `log_new_dir_dentries(trans, di_inode, ctx)` is enter=
ed
>          with `start_inode =3D=3D di_inode` (`d2`, `i_count =3D=3D 2`).
>    (The same imbalance also happens when `btrfs_log_inode_parent()` calls
>    `log_new_dir_dentries(trans, inode, ctx)` directly at line 7713.)
>
> 2. Inside `log_new_dir_dentries()`, `btrfs_alloc_path()` (line 5900) fail=
s
>    and returns `NULL` (`-ENOMEM`). Because `curr_inode` was already
>    initialized to `start_inode` at line 5895, `goto out;` skips line 5907
>    (`ihold(&curr_inode->vfs_inode)`) and jumps directly to line 6014:
>    `btrfs_add_delayed_iput(curr_inode)`. This drops `d2->i_count` from `2=
` to
>    `1` without an `ihold()`.
>
> 3. Back in `log_new_delayed_dentries()` (line 6883), the caller performs =
its
>    own paired `btrfs_add_delayed_iput(di_inode)`. Now `d2->i_count` is al=
ready
>    `1`, so `atomic_add_unless(&inode->vfs_inode.i_count, -1, 1)` returns
>    false and `d2` is added to `fs_info->delayed_iputs` (waking `btrfs-cle=
aner`),
>    even though `dentry(d2)` still holds that sole reference in dcache.
>
> 4. Because `btrfs_log_inode_parent()` converts `-ENOMEM` to
>    `BTRFS_LOG_FORCE_COMMIT`, `btrfs_sync_file()` falls back to committing=
 the
>    transaction before returning to userspace, giving `btrfs-cleaner` (or =
later
>    `btrfs_run_delayed_iputs()`) the chance to invoke `iput(d2)`. Because
>    `i_nlink > 0` and `btrfs_drop_inode()` returns 0, `iput_final(d2)` dro=
ps
>    `d2->i_count` from `1` to `0` while keeping `d2` live and still linked=
 to
>    `dentry(d2)`.
>
> 5. Downstream consequence on dcache shrink / unmount (or delayed iput):
>    - **With `CONFIG_DEBUG_VFS=3Dy`**: When `dentry_kill(d2)` (`fs/dcache.=
c:857`)
>      calls `iput(d2)` (for instance during `MS_REMOUNT | MS_RDONLY` ->
>      `reconfigure_super()` -> `shrink_dcache_sb()` or unmount ->
>      `shrink_dcache_for_umount()`), `iput()` (`fs/inode.c:2062`) hits:
>
>        VFS_BUG_ON_INODE(icount_read_once(inode) < 1, inode);
>
>      and triggers `kernel BUG at fs/inode.c:2062!`. Conversely, if
>      `shrink_dcache_for_umount()` kills the dentry before `btrfs-cleaner`=
 /
>      `close_ctree()` runs `delayed_iputs`, `btrfs_run_delayed_iputs()` ->
>      `iput()` hits `VFS_BUG_ON_INODE` at `fs/inode.c:2056` (`I_FREEING |
>      I_CLEAR`) or `fs/inode.c:2062` / UAF.
>    - **Without `CONFIG_DEBUG_VFS`**: `VFS_BUG_ON_INODE()` compiles out
>      (`include/linux/vfsdebug.h:41`) and `iput()` (`fs/inode.c:2064`) exe=
cutes
>      `atomic_add_unless(&inode->i_count, -1, 1)` on `i_count =3D=3D 0`, s=
ilently
>      underflowing `i_count` from `0` to `-1` (leaving a non-zero `i_count=
` on
>      `sb->s_inodes`, e.g. triggering `"VFS: Busy inodes after unmount"` i=
n
>      `generic_shutdown_super()` or touching an already-freed inode if
>      `btrfs_run_delayed_iputs()` runs second).
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> 3. Suggested Fix
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Initialize `curr_inode` to `NULL` at declaration and assign
> `curr_inode =3D start_inode;` only immediately before (or after) `btrfs_a=
lloc_path()`
> succeeds and `ihold()` is taken, so jumping to `out:` before `ihold()` do=
es
> not trigger an unbalanced `btrfs_add_delayed_iput()`:
>
> diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
> --- a/fs/btrfs/tree-log.c
> +++ b/fs/btrfs/tree-log.c
> @@ -5892,7 +5892,7 @@ static int log_new_dir_dentries(struct btrfs_trans_=
handle *trans,
>         LIST_HEAD(dir_list);
>         struct btrfs_dir_list *dir_elem;
>         u64 ino =3D btrfs_ino(start_inode);
> -       struct btrfs_inode *curr_inode =3D start_inode;
> +       struct btrfs_inode *curr_inode =3D NULL;
>         int ret =3D 0;
>
>         trace_btrfs_log_new_dir_dentries_enter(trans, start_inode);
> @@ -5904,6 +5904,7 @@ static int log_new_dir_dentries(struct btrfs_trans_=
handle *trans,
>         }
>
>         /* Pairs with btrfs_add_delayed_iput below. */
> +       curr_inode =3D start_inode;
>         ihold(&curr_inode->vfs_inode);
>
>         while (true) {
>
> Note: Passing `NULL` to `btrfs_free_path(path)` at `out:` is already safe
> (`if (!p) return;` at `fs/btrfs/ctree.c:149`), and `dir_list` is empty at=
 this
> point so the error cleanup loop is a no-op.
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> 4. Decoded Mainline 7.4.0-rc6 (07aa4b02beee, Not tainted) Log
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> [   12.933541] BTRFS: device fsid 883636a6-865c-4063-b922-379614037404 de=
vid 1 transid 6 /dev/loop0 (7:0) scanned by repro_case29 (354)
> [   12.934812] BTRFS info (device loop0): first mount of filesystem 88363=
6a6-865c-4063-b922-379614037404
> [   12.934831] BTRFS info (device loop0): using crc32c checksum algorithm
> [   12.945176] BTRFS info (device loop0): deleted orphan free space tree =
entries
> [   12.945366] BTRFS info (device loop0): checking UUID tree
> [   12.945699] BTRFS info (device loop0): enabling ssd optimizations
> [   12.945703] BTRFS info (device loop0): turning on async discard
> [   12.945707] BTRFS info (device loop0): enabling free space tree
> [   12.949756] FAULT_INJECTION: forcing a failure.
> name failslab, interval 1, probability 0, space 0, times 1
> [   12.949769] CPU: 3 UID: 0 PID: 354 Comm: repro_case29 Not tainted 7.4.=
0-rc6-g07aa4b02beee #12 PREEMPT(full)
> [   12.949773] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIO=
S 1.15.0-1 04/01/2014
> [   12.949776] Call Trace:
> [   12.949778]  <TASK>
> [   12.949780]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> [   12.949848]  should_fail_ex (lib/fault-inject.c:80 lib/fault-inject.c:=
181)
> [   12.949848]  should_failslab (mm/failslab.c:46)
> [   12.949848]  kmem_cache_alloc_noprof (mm/slub.c:4675 mm/slub.c:5011 mm=
/slub.c:5047)
> [   12.949848]  ? log_new_dir_dentries (fs/btrfs/tree-log.c:5900)
> [   12.949848]  log_new_dir_dentries (fs/btrfs/tree-log.c:5900)
> [   12.949848]  ? __pfx_free_extent_buffer_clear_reading (include/linux/l=
ist.h:242)
> [   12.949848]  ? _raw_spin_lock (include/linux/instrumented.h:55 include=
/linux/atomic/atomic-instrumented.h:1301 include/asm-generic/qspinlock.h:11=
2 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:191 kernel/=
locking/spinlock.c:173)
> [   12.949848]  ? __pfx_log_new_dir_dentries (include/linux/list.h:264)
> [   12.949848]  ? btrfs_release_path (fs/btrfs/ctree.c:173)
> [   12.949848]  ? inode_logged.part.0 (include/linux/spinlock.h:401 fs/bt=
rfs/tree-log.c:3696 fs/btrfs/tree-log.c:3807)
> [   12.949848]  ? __pfx_inode_logged.part.0 (fs/btrfs/tree-log.c:1733)
> [   12.949848]  ? btrfs_iget_path (include/linux/fs.h:885 fs/btrfs/inode.=
c:5907)
> [   12.949848]  btrfs_log_inode (fs/btrfs/tree-log.c:6881 fs/btrfs/tree-l=
og.c:7250)
> [   12.949848]  ? _raw_spin_lock_irqsave (include/linux/instrumented.h:55=
 include/linux/atomic/atomic-instrumented.h:1301 include/asm-generic/qspinl=
ock.h:112 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:156=
 kernel/locking/spinlock.c:181)
> [   12.949848]  ? __pfx_btrfs_log_inode (fs/btrfs/tree-log.c:4442)
> [   12.949848]  ? percpu_counter_add_batch (lib/percpu_counter.c:101 lib/=
percpu_counter.c:93)
> [   12.949848]  ? xas_set_mark (include/linux/instrumented.h:55 include/a=
sm-generic/bitops/instrumented-non-atomic.h:84 include/asm-generic/bitops/i=
nstrumented-non-atomic.h:99 lib/xarray.c:95 lib/xarray.c:894)
> [   12.949848]  ? set_extent_buffer_dirty (include/linux/instrumented.h:8=
2 include/asm-generic/bitops/instrumented-non-atomic.h:141 include/linux/pa=
ge-flags.h:848 include/linux/page-flags.h:869 include/linux/mm.h:1948 fs/bt=
rfs/extent_io.h:346 fs/btrfs/extent_io.c:4259)
> [   12.949848]  ? __pfx_set_extent_buffer_dirty (fs/btrfs/extent_io.c:421=
9)
> [   12.949848]  ? __pfx__raw_spin_lock (??:?)
> [   12.949848]  ? btrfs_alloc_root (include/linux/slab.h:991 include/linu=
x/slab.h:1312 fs/btrfs/disk-io.c:647)
> [   12.949848]  ? mutex_unlock (include/linux/instrumented.h:55 include/l=
inux/atomic/atomic-instrumented.h:4480 kernel/locking/mutex.c:172 kernel/lo=
cking/mutex.c:579)
> [   12.949848]  ? __pfx_mutex_unlock (??:?)
> [   12.949848]  btrfs_log_inode_parent (fs/btrfs/tree-log.c:7638)
> [   12.949848]  ? __pfx__raw_spin_lock (??:?)
> [   12.949848]  ? btrfs_alloc_page_array (fs/btrfs/extent_io.c:691)
> [   12.949848]  ? __pfx_btrfs_log_inode_parent (include/linux/srcutree.h:=
305)
> [   12.949848]  ? _raw_spin_lock (include/linux/instrumented.h:55 include=
/linux/atomic/atomic-instrumented.h:1301 include/asm-generic/qspinlock.h:11=
2 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:191 kernel/=
locking/spinlock.c:173)
> [   12.949848]  ? __pfx__raw_spin_lock (??:?)
> [   12.949848]  ? kasan_save_track (mm/kasan/common.c:79)
> [   12.949848]  ? __kasan_slab_alloc (mm/kasan/common.c:354 mm/kasan/comm=
on.c:380)
> [   12.949848]  ? lockref_get_not_zero (include/linux/instrumented.h:55 (=
discriminator 7) lib/lockref.c:65 (discriminator 7))
> [   12.949848]  ? __pfx_lockref_get_not_zero (lib/lockref.c:51)
> [   12.949848]  ? btrfs_record_root_in_trans (include/linux/instrumented.=
h:82 include/asm-generic/bitops/instrumented-non-atomic.h:141 fs/btrfs/tran=
saction.c:539)
> [   12.949848]  ? start_transaction (fs/btrfs/transaction.c:829)
> [   12.949848]  btrfs_log_dentry_safe (fs/btrfs/tree-log.c:7743)
> [   12.949848]  btrfs_sync_file (fs/btrfs/file.c:1695)
> [   12.949848]  ? __pfx_btrfs_sync_file (fs/btrfs/file.c:1496)
> [   12.949848]  ? fdget (include/linux/instrumented.h:82 include/linux/at=
omic/atomic-instrumented.h:49 fs/file.c:1343 fs/file.c:1357)
> [   12.949848]  do_fsync (fs/sync.c:186 fs/sync.c:200 fs/sync.c:211)
> [   12.949848]  __x64_sys_fsync (fs/sync.c:216 fs/sync.c:214 fs/sync.c:21=
4)
> [   12.949848]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/en=
try/syscall_64.c:89)
> [   12.949848]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S=
:121)
> ...
> [   12.953544] VFS_BUG_ON_INODE(icount_read_once(inode) < 1): inode:ff110=
000031f8dc0 fs:btrfs mode:40755 opflags:0xaa flags:0x0 state:0x0 count:0
> [   12.953700] ------------[ cut here ]------------
> [   12.953702] kernel BUG at fs/inode.c:2062!
> [   12.953747] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> [   12.954332] CPU: 2 UID: 0 PID: 354 Comm: repro_case29 Not tainted 7.4.=
0-rc6-g07aa4b02beee #12 PREEMPT(full)
> [   12.954332] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIO=
S 1.15.0-1 04/01/2014
> [   12.954332] RIP: 0010:iput.part.0 (fs/inode.c:2062)
> ...
> [   12.954332] Call Trace:
> [   12.954332]  <TASK>
> [   12.954332]  dentry_kill (fs/dcache.c:857)
> [   12.954332]  shrink_dentry_list (fs/dcache.c:1317 fs/dcache.c:1334)
> [   12.954332]  ? entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64=
.S:121)
> [   12.954332]  shrink_dcache_sb (fs/dcache.c:1455)
> [   12.954332]  ? __pfx_shrink_dcache_sb (fs/dcache.c:1312)
> [   12.954332]  ? __kmalloc_cache_noprof (include/linux/kasan.h:267 mm/sl=
ub.c:5680)
> [   12.954332]  reconfigure_super (fs/super.c:1075)
> [   12.954332]  ? security_capable (security/security.c:674)
> [   12.954332]  path_mount (fs/namespace.c:3569 fs/namespace.c:4360)
> [   12.954332]  ? __pfx_path_mount (fs/namespace.c:2934)
> [   12.954332]  ? kasan_save_track (mm/kasan/common.c:79)
> [   12.954332]  ? user_path_at (include/linux/err.h:92 include/linux/fs.h=
:2598 include/linux/fs.h:2600 fs/namei.c:3646)
> [   12.954332]  ? kmem_cache_free (include/linux/kasan.h:239 mm/slub.c:27=
80 mm/slub.c:6637 mm/slub.c:6764)
> [   12.954332]  __x64_sys_mount (fs/namespace.c:4381 fs/namespace.c:4608 =
fs/namespace.c:4585 fs/namespace.c:4585)
> [   12.954332]  ? __pfx___x64_sys_mount (fs/namespace.c:4382)
> [   12.954332]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/en=
try/syscall_64.c:89)
> [   12.954332]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S=
:121)
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> 5. Standalone C Reproducer (Clean mkfs.btrfs + failslab)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Requires CONFIG_BTRFS_FS, CONFIG_DEBUG_VFS, CONFIG_FAULT_INJECTION,
> CONFIG_FAILSLAB, and CONFIG_FAULT_INJECTION_DEBUG_FS.
>
> Build and run on a freshly formatted 128 MiB Btrfs image (exact single-sh=
ot
> hit at fail-nth=3D19 on our test kernel, or sweep e.g. 1..40):
>
>   gcc -O2 -Wall -Wextra -o repro_case29 \
>     repro_btrfs_log_new_dir_dentries_iput.c
>   truncate -s 128M clean.raw
>   mkfs.btrfs -f -q clean.raw
>   cp clean.raw work.raw
>   DEV=3D$(losetup -f --show work.raw)
>   ./repro_case29 "$DEV" /mnt/btrfs_case29 clean.raw work.raw 19 19
>
> Source (repro_btrfs_log_new_dir_dentries_iput.c):
>
> // SPDX-License-Identifier: GPL-2.0
> /*
>  * Standalone reproducer for btrfs unbalanced delayed iput in
>  * log_new_dir_dentries() when btrfs_alloc_path() fails (-ENOMEM),
>  * leading to VFS_BUG_ON_INODE(icount_read_once(inode) < 1) at
>  * fs/inode.c:2062 (mainline) via dentry_kill() -> iput().
>  *
>  * Usage:
>  *   ./repro_case29 <block_device> <mountpoint> [clean_img work_img] [sta=
rt_nth [end_nth]]
>  */
>
> #define _GNU_SOURCE
> #include <errno.h>
> #include <fcntl.h>
> #include <signal.h>
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <sys/ioctl.h>
> #include <sys/mount.h>
> #include <sys/stat.h>
> #include <sys/types.h>
> #include <sys/wait.h>
> #include <unistd.h>
>
> #ifndef BLKFLSBUF
> #define BLKFLSBUF _IO(0x12, 97)
> #endif
>
> static int write_str_file(const char *path, const char *val)
> {
>         int fd =3D open(path, O_WRONLY | O_CLOEXEC);
>         ssize_t len, n;
>         int saved;
>
>         if (fd < 0)
>                 return -errno;
>         len =3D (ssize_t)strlen(val);
>         n =3D write(fd, val, (size_t)len);
>         saved =3D errno;
>         close(fd);
>         return (n =3D=3D len) ? 0 : -(saved ? saved : EIO);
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
>         if (write_str_file("/sys/kernel/debug/failslab/task-filter", "N")=
 < 0)
>                 perror("disable failslab task-filter");
> }
>
> static void restore_failslab_debugfs(void)
> {
>         (void)write_str_file("/sys/kernel/debug/failslab/ignore-gfp-wait"=
, "Y");
> }
>
> static int write_fail_nth(int fd, int nth)
> {
>         char buf[32];
>         int len, i;
>
>         if (fd < 0)
>                 return -1;
>         len =3D snprintf(buf, sizeof(buf), "%d\n", nth);
>         if (len <=3D 0)
>                 return -1;
>
>         for (i =3D 0; i < 16; i++) {
>                 ssize_t n;
>
>                 if (lseek(fd, 0, SEEK_SET) < 0 && errno !=3D ESPIPE)
>                         return -1;
>                 n =3D write(fd, buf, (size_t)len);
>                 if (n =3D=3D len)
>                         return 0;
>                 if (errno !=3D EFAULT && errno !=3D ENOMEM)
>                         return -1;
>         }
>         return -1;
> }
>
> static void safe_umount(const char *mnt)
> {
>         int i;
>
>         for (i =3D 0; i < 20; i++) {
>                 if (umount(mnt) =3D=3D 0)
>                         return;
>                 if (errno =3D=3D EINVAL)
>                         return;
>                 usleep(50000);
>         }
>         umount2(mnt, MNT_DETACH);
> }
>
> static int copy_image_file(const char *src, const char *dst)
> {
>         static unsigned char buf[1 << 20];
>         int sfd, dfd;
>
>         sfd =3D open(src, O_RDONLY | O_CLOEXEC);
>         if (sfd < 0) {
>                 perror("open clean_img");
>                 return -1;
>         }
>         dfd =3D open(dst, O_WRONLY | O_CLOEXEC);
>         if (dfd < 0) {
>                 perror("open work_img");
>                 close(sfd);
>                 return -1;
>         }
>         for (;;) {
>                 ssize_t r =3D read(sfd, buf, sizeof(buf));
>                 ssize_t off =3D 0;
>
>                 if (r < 0) {
>                         perror("read clean_img");
>                         close(sfd);
>                         close(dfd);
>                         return -1;
>                 }
>                 if (r =3D=3D 0)
>                         break;
>                 while (off < r) {
>                         ssize_t w =3D write(dfd, buf + off, (size_t)(r - =
off));
>
>                         if (w <=3D 0) {
>                                 perror("write work_img");
>                                 close(sfd);
>                                 close(dfd);
>                                 return -1;
>                         }
>                         off +=3D w;
>                 }
>         }
>         fsync(dfd);
>         close(dfd);
>         close(sfd);
>         return 0;
> }
>
> static void run_child_attempt(const char *dev, const char *mnt, int nth)
> {
>         char d1[512], d2[512], d3[512];
>         int fail_fd, dir_fd;
>
>         fail_fd =3D open("/proc/self/fail-nth", O_WRONLY | O_CLOEXEC);
>         if (fail_fd < 0) {
>                 perror("open /proc/self/fail-nth");
>                 _exit(2);
>         }
>
>         if (mount(dev, mnt, "btrfs", 0, NULL) < 0) {
>                 perror("mount btrfs");
>                 close(fail_fd);
>                 _exit(1);
>         }
>
>         snprintf(d1, sizeof(d1), "%s/d1", mnt);
>         snprintf(d2, sizeof(d2), "%s/d1/d2", mnt);
>         snprintf(d3, sizeof(d3), "%s/d1/d2/d3", mnt);
>
>         if (mkdir(d1, 0755) < 0 || mkdir(d2, 0755) < 0 || mkdir(d3, 0755)=
 < 0) {
>                 perror("mkdir");
>                 close(fail_fd);
>                 safe_umount(mnt);
>                 _exit(1);
>         }
>
>         dir_fd =3D open(d1, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
>         if (dir_fd < 0) {
>                 perror("open d1");
>                 close(fail_fd);
>                 safe_umount(mnt);
>                 _exit(1);
>         }
>
>         if (write_fail_nth(fail_fd, nth) < 0) {
>                 perror("write fail-nth");
>                 close(dir_fd);
>                 close(fail_fd);
>                 safe_umount(mnt);
>                 _exit(2);
>         }
>
>         (void)fsync(dir_fd);
>         (void)write_fail_nth(fail_fd, 0);
>         close(fail_fd);
>         close(dir_fd);
>
>         /*
>          * Remounting read-only exercises reconfigure_super() -> shrink_d=
cache_sb()
>          * (immediately triggering dentry_kill() -> iput() if btrfs-clean=
er
>          * already processed delayed_iputs during fsync()'s transaction c=
ommit),
>          * and otherwise runs btrfs_reconfigure() -> btrfs_run_delayed_ip=
uts()
>          * (fs/btrfs/super.c:1374) before unmount's shrink_dcache_for_umo=
unt().
>          */
>         (void)mount(NULL, mnt, NULL, MS_REMOUNT | MS_RDONLY, NULL);
>
>         if (umount(mnt) < 0)
>                 safe_umount(mnt);
>
>         _exit(0);
> }
>
> int main(int argc, char **argv)
> {
>         const char *dev, *mnt;
>         const char *clean_img =3D NULL, *work_img =3D NULL;
>         int start_nth =3D 1, end_nth =3D 60;
>         int nth;
>
>         if (argc =3D=3D 5 || argc >=3D 7) {
>                 dev =3D argv[1];
>                 mnt =3D argv[2];
>                 clean_img =3D argv[3];
>                 work_img =3D argv[4];
>                 if (argc >=3D 7) {
>                         start_nth =3D atoi(argv[5]);
>                         end_nth =3D atoi(argv[6]);
>                 }
>         } else if (argc >=3D 3) {
>                 dev =3D argv[1];
>                 mnt =3D argv[2];
>                 if (argc >=3D 4)
>                         start_nth =3D atoi(argv[3]);
>                 if (argc >=3D 5)
>                         end_nth =3D atoi(argv[4]);
>         } else {
>                 fprintf(stderr,
>                         "Usage:\n"
>                         "  %s <block_device> <mountpoint> <clean_img> <wo=
rk_img> [start_nth end_nth]\n"
>                         "  %s <block_device> <mountpoint> [start_nth [end=
_nth]]\n",
>                         argv[0], argv[0]);
>                 return 2;
>         }
>
>         if (start_nth < 1)
>                 start_nth =3D 1;
>         if (end_nth < start_nth)
>                 end_nth =3D start_nth;
>
>         if (mkdir(mnt, 0755) < 0 && errno !=3D EEXIST) {
>                 perror("mkdir mnt");
>                 return 1;
>         }
>
>         safe_umount(mnt);
>         setup_failslab_debugfs();
>
>         printf("Sweeping fail-nth=3D%d..%d on %s...\n", start_nth, end_nt=
h, dev);
>         fflush(stdout);
>
>         for (nth =3D start_nth; nth <=3D end_nth; nth++) {
>                 pid_t pid;
>                 int st =3D 0;
>
>                 if (clean_img && work_img) {
>                         int bfd;
>
>                         if (copy_image_file(clean_img, work_img) < 0) {
>                                 restore_failslab_debugfs();
>                                 return 1;
>                         }
>                         bfd =3D open(dev, O_RDONLY | O_CLOEXEC);
>                         if (bfd >=3D 0) {
>                                 (void)ioctl(bfd, BLKFLSBUF, 0);
>                                 close(bfd);
>                         }
>                 }
>
>                 pid =3D fork();
>                 if (pid < 0) {
>                         perror("fork");
>                         restore_failslab_debugfs();
>                         return 1;
>                 }
>                 if (pid =3D=3D 0)
>                         run_child_attempt(dev, mnt, nth);
>
>                 if (waitpid(pid, &st, 0) < 0) {
>                         perror("waitpid");
>                         restore_failslab_debugfs();
>                         return 1;
>                 }
>                 if (WIFSIGNALED(st)) {
>                         printf("[nth=3D%d] TRIGGERED kernel BUG (child ki=
lled by signal %d)!\n",
>                                nth, WTERMSIG(st));
>                         fflush(stdout);
>                         restore_failslab_debugfs();
>                         return 0;
>                 }
>                 if (WIFEXITED(st) && WEXITSTATUS(st) =3D=3D 2) {
>                         fprintf(stderr, "fail-nth interface unavailable, =
aborting.\n");
>                         restore_failslab_debugfs();
>                         return 1;
>                 }
>         }
>
>         restore_failslab_debugfs();
>         printf("Completed sweep [%d..%d] without hitting kernel BUG.\n",
>                start_nth, end_nth);
>         return 1;
> }
>
> Best regards,
> Yifan Deng <cucdylandeng@gmail.com>
> Research Center for AISecurity, CUC (CyberUniCorn Team)
> School of Computer and Cyber Sciences, Communication University of China
>
