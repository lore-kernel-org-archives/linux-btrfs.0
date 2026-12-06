Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796570909;
	b=styy8a98xTVJnDdYAH7RgdZE1xbRVWs2a3zgVDbQMtY4gOm08OBMz+/kpfIIfZGCZYfx
	 yvOCYJsTKJ9r/YqbyYOz+/tc6PD2mr+M0RltJ51y/S54Dqemb9nHxUhGhoD6VzDmhmY8x
	 2mDYMcUM7O/uSlXEvR69ZwAkGGnMxS/LVVbYN4oQzsJiEVYxvHs0OOlz43pXi9fmv/Hgz
	 rKbuf9vPz/48PGh/S440qqU4BIPrujY/9e3gcizHWGpjOXZ2EeinT/V9UsxX4Y8WzzZ5B
	 NOaZWiMuSJ5IfDPRkZEOBsbVbK5mKpSCA3blJuwaPsoxdya5ehcxDP1zpfqq8Zam6Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570909;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jstxSPusVduQIro4AdN1v4V2iPD+TWXTdbpD3g7e/GI=;
	b=o6P1X+1ZlX4dvYq26UQybhlYMgcIPZbxKRfE+NFZE7hZj5xvWnH1RjaoD7Yh4v0dq8TP
	 YecEhDeiErwi5Nbk0fPZ6LdJXeP+zYDl5gBrdO8LlCkv4YGtCcpSPjdc+x9h9lv5vA/W4
	 SL9jFauJ2XtcJlLWFgkrqu9PDB6xbMle/lmEYDcWtzin+gI7wq+2bE3elRpYLgTt9Nczk
	 RxOtAUZnoYJGmpPkAG3PQebRwiR4tqyR4zd0yg98FjdF11qQlBcbEpyWH/+vtkHiU0Fgu
	 RCg8yCcHz0FgOm6dgZUPEVpCOgR4+ljZuo1S4eDAT0HK+amajivtiiW5aF/zk00SSuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q69q1Yov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A14606A326
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 15:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q69q1Yov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2694D1F00A11
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 15:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796570909;
	bh=jstxSPusVduQIro4AdN1v4V2iPD+TWXTdbpD3g7e/GI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Q69q1Yovq+hqa3E4OhJ3SJQ5U+fKcvZcG6npV0F309yDap5cG9rXLcip8sj1EwtpQ
	 AZGspc4DoRdTocKCQw1tdiOTvmitsT9ENE8RfiIJQ61h0tN3xS8Rm1MCTAwWwms6Tr
	 wKVitru26Jp8Ud8ea42NOYIPp3OUp+9+hgSjCDwzwWnYlhnU8YQxyS6/29z1rlMN7e
	 07zHyoqINI+VNmS8Vzx0zuDIDC446388bzpWX/GtU9Kf9v8CCs3FdaVA1D7+1xpNmW
	 MGp4wk8mdYQWNa4n7nwSBbdy9jhxm4PxjosvXHSipmW/ZX2UUXzDjsAgCrQbBHDCoR
	 wuoIhQWoJzydg==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so97927e87.0
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 07:28:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGlfAVo8SrFXJO3V5e/ksGCZ1ZEQSDzIuVVsnCm8gJvzhfhUJaAcIy+Lj5+Ut/pmqPrjuXHDlXjX9kSng==@vger.kernel.org
X-Gm-Message-State: AB4q+uHeSHBoFhM9iaqGFty9QtdN9oPKkXuhyLm2+W9NFbzd0Kg9SadE
	woYJcmN0iUMp4qdicei9+lZquJFhQojBKL6z0vto+LupBC7K0kwDVSmqngZLPQn5BMGmIHpeNm6
	L2NaEL3K4vxwhlNsbjeLorC3aNZW8oIE=
X-Received: by 2002:a05:6512:3993:b0:5c1:4fda:9a09 with SMTP id
 2adb3069b0e04-5c38621e73dmr1803735e87.63.1796570907499; Sun, 06 Dec 2026
 07:28:27 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206122013.496614-1-r772577952@gmail.com>
In-Reply-To: <20261206122013.496614-1-r772577952@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 6 Dec 2026 15:27:51 +0000
X-Gmail-Original-Message-ID: <CAL3q7H6YRrfTxWemVQwGVFUWw1XMC1i4gFJbdzzMXwFGtaE55g@mail.gmail.com>
X-Gm-Features: Aa3M54p6NQaUzFPcqBfc8kCXn2cdHseqXFP72JYcv7Ou9BZRTptHW6RhwM0FZ6A
Message-ID: <CAL3q7H6YRrfTxWemVQwGVFUWw1XMC1i4gFJbdzzMXwFGtaE55g@mail.gmail.com>
Subject: Re: [PATCH] btrfs: drop __GFP_NOFAIL for extent buffer allocs under PF_MEMALLOC
To: Jiaming Zhang <r772577952@gmail.com>
Cc: David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 12:20=E2=80=AFPM Jiaming Zhang <r772577952@gmail.com=
> wrote:
>
> To prevent early transaction aborts under low memory, Btrfs allocates
> extent buffers in btrfs_init_eb_prealloc() and inserts their folios into
> the btree mapping using __GFP_NOFAIL whenever blocking allocation is
> allowed, assuming the caller is not running memory reclaim:
>
>         gfp_t gfp =3D nowait ? GFP_NOWAIT : GFP_NOFS | __GFP_NOFAIL;
>
> Since commit d1b5c5671d01 ("btrfs: Prevent from early transaction
> abort"), extent buffer allocation and page-cache attachment have passed
> __GFP_NOFAIL unconditionally (now in btrfs_init_eb_prealloc() and
> attach_eb_folio_to_filemap()).  However, kswapd and direct-reclaim tasks
> run with PF_MEMALLOC set while shrinking dentries in shrink_dentry_list()=
.
>
> When dcache reclaim evicts an unlinked inode (i_nlink =3D=3D 0),
> btrfs_evict_inode() truncates its B-tree items, triggering copy-on-write
> via btrfs_init_new_buffer() and alloc_extent_buffer().  Because
> btrfs_init_new_buffer() sets supports_nowait to false, both
> btrfs_init_eb_prealloc() and attach_eb_folio_to_filemap() use __GFP_NOFAI=
L.
>
> A PF_MEMALLOC task cannot run direct reclaim for itself, so low free
> memory sends that __GFP_NOFAIL request into __alloc_pages_slowpath(),
> hitting WARN_ON_ONCE(current->flags & PF_MEMALLOC) and risking a lockup
> if reserves run out.  Triggering this requires memory pressure while
> reclaiming unlinked Btrfs dentries (CAP_SYS_ADMIN to mount an image).

I'm not sure what that observation inside the parenthesis means.
Are you saying the problem is reproduced with an fs image you have?
If so, given the technical explanation, that detail is irrelevant and
just adds confusion and noise.

>
> Omit __GFP_NOFAIL in btrfs_init_eb_prealloc() and
> attach_eb_folio_to_filemap() when PF_MEMALLOC is set on current->flags,
> and propagate non--EEXIST errors from filemap_add_folio().  Callers
> already handle -ENOMEM, and btrfs_evict_inode() stops truncation cleanly
> so mount-time orphan cleanup handles the inode later.
>
> Fixes: d1b5c5671d01 ("btrfs: Prevent from early transaction abort")
> Closes: https://lore.kernel.org/lkml/CANypQFaT-R48PR04tTZRETT+QHN2T4rUD2v=
fg2Si5gb4_W2eCg@mail.gmail.com/

Please don't spam the mailing list.
You sent an email to report this bug and then sent this patch a few
minutes later to fix it, and you did this with at least one other bug,
not just this one.
There's no need for both; sending a patch counts as a report too. You
certainly don't see developers and other people do that.

Include the stack trace you got in the changelog.

Thanks.

> Cc: stable@vger.kernel.org
> Assisted-by: Antigravity:Gemini
> Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
> ---
>  fs/btrfs/extent_io.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index b2739838c646..12918ecd331f 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -3646,6 +3646,7 @@ static int attach_eb_folio_to_filemap(struct extent=
_buffer *eb, int i,
>         struct address_space *mapping =3D fs_info->btree_inode->i_mapping=
;
>         const pgoff_t index =3D eb->start >> PAGE_SHIFT;
>         struct folio *existing_folio;
> +       gfp_t gfp =3D GFP_NOFS;
>         int ret;
>
>         ASSERT(found_eb_ret);
> @@ -3653,12 +3654,16 @@ static int attach_eb_folio_to_filemap(struct exte=
nt_buffer *eb, int i,
>         /* Caller should ensure the folio exists. */
>         ASSERT(eb->folios[i]);
>
> +       if (!(current->flags & PF_MEMALLOC))
> +               gfp |=3D __GFP_NOFAIL;
> +
>  retry:
>         existing_folio =3D NULL;
> -       ret =3D filemap_add_folio(mapping, eb->folios[i], index + i,
> -                               GFP_NOFS | __GFP_NOFAIL);
> +       ret =3D filemap_add_folio(mapping, eb->folios[i], index + i, gfp)=
;
>         if (!ret)
>                 goto finish;
> +       if (ret !=3D -EEXIST)
> +               return ret;
>
>         /* ret =3D=3D -EEXIST: a folio already lives at this index. */
>         existing_folio =3D filemap_lock_folio(mapping, index + i);
> @@ -3751,9 +3756,12 @@ static int attach_eb_folio_to_filemap(struct exten=
t_buffer *eb, int i,
>  int btrfs_init_eb_prealloc(struct btrfs_fs_info *fs_info,
>                            struct btrfs_eb_prealloc *pa, bool nowait)
>  {
> -       gfp_t gfp =3D nowait ? GFP_NOWAIT : GFP_NOFS | __GFP_NOFAIL;
> +       gfp_t gfp =3D nowait ? GFP_NOWAIT : GFP_NOFS;
>         int ret;
>
> +       if (!nowait && !(current->flags & PF_MEMALLOC))
> +               gfp |=3D __GFP_NOFAIL;
> +
>         ASSERT(!pa->eb, "unexpected non-null eb: %p", pa->eb);
>         ASSERT(!pa->bfs, "unexpected non-null bfs: %p", pa->bfs);
>         pa->needs_prealloc =3D false;
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.43.0
>
>
