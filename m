Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318636;
	b=qjWTDzaRlQ6y2H+73+pD5LK3O6FYdNObsQ8xJeux252uZ/P3ls0xUkL0cZ+feQUh4p6G
	 bBFmtVrY/M0PeBUWOiDTlj5z3frnWmqOXrUUXU4i61HkU/pC4hx3fAkedNKEQR3xcINtF
	 RNfTzwes/ybCguGsbUec+72cNbP7vc5Ec6W43GSQH7B35opBUK1Ud7wOwNJFMoZYwcrj+
	 h7lfYudLThnUDKqMByQzH20t8lML/8pkWVO5lFxuIFH1PvFdhwsgPJfFmVEiSucwiwfY2
	 5JoOc8IRTsySkxYNpch3uG5W/rS9UPgYdsGc73DfQp2xpcE2KdPD64/9dipQTJRGiFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318636;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TWp8+4KZKLs4cW5VHchgnvYZ8SFbyDldQSWa2CgiEXQ=;
	b=mRcWgFW/qIzR0jSsxmECcXEnWUIpZiQ/ZZ+FEFSu9EMGniVFCNvVd6wVOmk6Xfml37qF
	 m9J/giFCj6Zbzz/BUyTvkj48zVrjFbrfGZPg5/LpjXCB7ZcMzpHu86F/whUgnnidAIxmI
	 dheLt9iSChufFpT1/wvWEfRR6KaGvAvFGcN00uIGswdP5mhpugy18zAxPZP7fd4WORjdj
	 qc8VwI5PnEvyE6elPXUq437xsKIjmvehifywoenDgBXO7n3qM5ACK9kyc2hq+cOnh6Kep
	 wvOjziu8JZ5LmE3xnQ7uzU/uZuWGUB6ljV+A6mYTeKpOG0j6qTWJfZI8sY+t/vu2fUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0n2Ue7P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7709606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 17:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0n2Ue7P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 663BA1F000C1
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 17:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318636;
	bh=TWp8+4KZKLs4cW5VHchgnvYZ8SFbyDldQSWa2CgiEXQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=j0n2Ue7PbBjslxkRf6y6f1ojUKJb9yKiwnoAr5Xt6IPq4XNR9/Hm4crVOHtJkQ5GD
	 n+vHAlVn7ThX/jIlP98mVHnDnMLg4NVEqpva4LuEjKiewMuY2VTrCMft62hnhxTSwJ
	 zj10eQgyrKX1xZ8znMyp0mcuYYkylAU73Rca6+6aCZK2IIC3bUUWvyFf0eImD+aMi+
	 Qj67J6vxjICZBO803+NjhYPgTHfzv1sR9LC6DWsA3flreOJdq9xtP4IvsHLWnbKbuD
	 5VdfbgkXG/rV6pZiyz2hu4heGbhd/MhytJRsPFDx6Wm1WlBP4vr09tmZPkoFM7X3ze
	 l0PDDlieYKLCQ==
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9906a5410f5so925934241.0
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 09:23:56 -0800 (PST)
X-Gm-Message-State: APuU4Z9wP5TXjTltwrc4b6HLM6OIDTGRp97MRxd4rBa3q6T3z7MEDpNr
	ew2RC1AMZObJ4f/n9hxQh9JaX05CXW/OGojxA7S5iAH7iqz34WQHMagYe1wEfUQtXvPhG1azT+G
	LXIj8JzVfPCOUhUucAGJ83ICDYL5R2bs=
X-Received: by 2002:a05:6102:580d:b0:7cc:8e7:bde3 with SMTP id
 ada2fe7eead31-7dad664d28bmr2221055137.2.1796318635620; Thu, 03 Dec 2026
 09:23:55 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796158939.git.boris@bur.io> <34a91c18cac6a04d3b2a80c2e34ce465794cf6a0.1796158939.git.boris@bur.io>
In-Reply-To: <34a91c18cac6a04d3b2a80c2e34ce465794cf6a0.1796158939.git.boris@bur.io>
From: Filipe Manana <fdmanana@kernel.org>
Date: Thu, 3 Dec 2026 17:23:18 +0000
X-Gmail-Original-Message-ID: <CAL3q7H7mec==i_W8n25arBB7f__iJSE1zMm=Yk3ThR9=PtroLg@mail.gmail.com>
X-Gm-Features: Aa3M54rW42ZkP3RG3vnG52VUxh8CbZ2cMf1qFII5c8i-6LZ_yfK4WIdpOEeZgA4
Message-ID: <CAL3q7H7mec==i_W8n25arBB7f__iJSE1zMm=Yk3ThR9=PtroLg@mail.gmail.com>
Subject: Re: [PATCH 1/2] btrfs: arm periodic reclaim on bytes freed, not net
 bytes freed
To: Boris Burkov <boris@bur.io>
Cc: linux-btrfs@vger.kernel.org, kernel-team@fb.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:04=E2=80=AFPM Boris Burkov <boris@bur.io> wrote:
>
> Periodic reclaim is designed to avoid getting stuck in busy loops by
> having a gate (sinfo->periodic_reclaim_ready) which is opened only when
> we make forward progress or when we NET free a chunk. It also starts
> shut when periodic reclaim is enabled in the first place.
>
> However, it is quite likely on many filesystems that they will grow over
> time as users write files. As a result, it is totally normal for the net
> free counter (sinfo->reclaimable_bytes) to just sit at some huge
> negative gigabytes number and never come close to 0 much less a whole
> chunk.
>
> The *reason* I used net in the first place is that the reclaims
> themselves free space which tricked a gross counter. But I think net
> freeing is simply the wrong signal (we can net free 0 while producing
> fragmentation) so gross freeing is the signal the fs state could be
> worth sweeping and still prevent terrible loops (you do need to gross
> free still..) and the reclaiming attempts will be commensurate with
> freeing.
>
> To handle the frees from relocation itself, add a simple bg flag set
> while it is relocating and exclude those bgs from the reclaimablye_bytes

typo: reclaimablye_bytes -> reclaimable_bytes

Otherwise:

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

> counter update.
>
> This situation made it past the original testing of periodic reclaim
> because the original implementation had a signed arithmetic bug which
> left the gate always armed in the steady growth case. This was fixed by
> the patch 19eff93dc738 ("btrfs: fix periodic reclaim condition"), but
> left the current state of affairs where it never arms.
>
> So this might not be perfect in terms of its behavior in some weird edge
> case of a full filesystem constantly writing and deleting data, but it
> should be much better than the broken status quo.
>
> Fixes: 813d4c642251 ("btrfs: prevent pathological periodic reclaim loops"=
)
> Signed-off-by: Boris Burkov <boris@bur.io>
> ---
>  fs/btrfs/block-group.c | 8 +++-----
>  fs/btrfs/block-group.h | 2 ++
>  fs/btrfs/relocation.c  | 3 +++
>  fs/btrfs/space-info.c  | 5 ++---
>  fs/btrfs/space-info.h  | 8 +++++---
>  5 files changed, 15 insertions(+), 11 deletions(-)
>
> diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
> index 0736132624f8..dd13856c4b0d 100644
> --- a/fs/btrfs/block-group.c
> +++ b/fs/btrfs/block-group.c
> @@ -3594,8 +3594,6 @@ int btrfs_update_block_group(struct btrfs_trans_han=
dle *trans,
>                 space_info->bytes_reserved -=3D num_bytes;
>                 space_info->bytes_used +=3D num_bytes;
>                 space_info->disk_used +=3D num_bytes * factor;
> -               if (READ_ONCE(space_info->periodic_reclaim))
> -                       btrfs_space_info_update_reclaimable(space_info, -=
num_bytes);
>                 spin_unlock(&cache->lock);
>                 spin_unlock(&space_info->lock);
>         } else {
> @@ -3606,10 +3604,10 @@ int btrfs_update_block_group(struct btrfs_trans_h=
andle *trans,
>                 btrfs_space_info_update_bytes_pinned(space_info, num_byte=
s);
>                 space_info->bytes_used -=3D num_bytes;
>                 space_info->disk_used -=3D num_bytes * factor;
> -               if (READ_ONCE(space_info->periodic_reclaim))
> -                       btrfs_space_info_update_reclaimable(space_info, n=
um_bytes);
> -               else
> +               if (!READ_ONCE(space_info->periodic_reclaim))
>                         reclaim =3D should_reclaim_block_group(cache, num=
_bytes);
> +               else if (!test_bit(BLOCK_GROUP_FLAG_RELOCATING, &cache->r=
untime_flags))
> +                       btrfs_space_info_update_reclaimable(space_info, n=
um_bytes);
>
>                 spin_unlock(&cache->lock);
>                 spin_unlock(&space_info->lock);
> diff --git a/fs/btrfs/block-group.h b/fs/btrfs/block-group.h
> index d567ed822e55..7acc82edc1f5 100644
> --- a/fs/btrfs/block-group.h
> +++ b/fs/btrfs/block-group.h
> @@ -88,6 +88,8 @@ enum btrfs_block_group_flags {
>         BLOCK_GROUP_FLAG_NEW,
>         BLOCK_GROUP_FLAG_FULLY_REMAPPED,
>         BLOCK_GROUP_FLAG_STRIPE_REMOVAL_PENDING,
> +       /* Set while btrfs_relocate_block_group() is emptying the block g=
roup. */
> +       BLOCK_GROUP_FLAG_RELOCATING,
>  };
>
>  enum btrfs_caching_type {
> diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
> index b60d9a0c5c1d..7e8e7952f799 100644
> --- a/fs/btrfs/relocation.c
> +++ b/fs/btrfs/relocation.c
> @@ -5503,6 +5503,7 @@ int btrfs_relocate_block_group(struct btrfs_fs_info=
 *fs_info, u64 group_start,
>         if (ret)
>                 goto out;
>         bg_is_ro =3D true;
> +       set_bit(BLOCK_GROUP_FLAG_RELOCATING, &rc->block_group->runtime_fl=
ags);
>
>         path =3D btrfs_alloc_path();
>         if (!path) {
> @@ -5563,6 +5564,8 @@ int btrfs_relocate_block_group(struct btrfs_fs_info=
 *fs_info, u64 group_start,
>         }
>
>  out:
> +       if (bg_is_ro)
> +               clear_bit(BLOCK_GROUP_FLAG_RELOCATING, &rc->block_group->=
runtime_flags);
>         if (ret && bg_is_ro)
>                 btrfs_dec_block_group_ro(rc->block_group);
>         if (!btrfs_fs_incompat(fs_info, REMAP_TREE))
> diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
> index d5a84fa97462..325908da0c65 100644
> --- a/fs/btrfs/space-info.c
> +++ b/fs/btrfs/space-info.c
> @@ -2174,15 +2174,14 @@ static bool do_reclaim_sweep(struct btrfs_space_i=
nfo *space_info, int raid)
>         return will_reclaim;
>  }
>
> -void btrfs_space_info_update_reclaimable(struct btrfs_space_info *space_=
info, s64 bytes)
> +void btrfs_space_info_update_reclaimable(struct btrfs_space_info *space_=
info, u64 bytes)
>  {
>         u64 chunk_sz =3D calc_effective_data_chunk_size(space_info->fs_in=
fo);
>
>         lockdep_assert_held(&space_info->lock);
>         space_info->reclaimable_bytes +=3D bytes;
>
> -       if (space_info->reclaimable_bytes > 0 &&
> -           space_info->reclaimable_bytes >=3D chunk_sz)
> +       if (space_info->reclaimable_bytes >=3D chunk_sz)
>                 btrfs_set_periodic_reclaim_ready(space_info, true);
>  }
>
> diff --git a/fs/btrfs/space-info.h b/fs/btrfs/space-info.h
> index 0456b0d2d1b4..c4cc380edbc0 100644
> --- a/fs/btrfs/space-info.h
> +++ b/fs/btrfs/space-info.h
> @@ -244,9 +244,11 @@ struct btrfs_space_info {
>         bool periodic_reclaim_ready;
>
>         /*
> -        * Net bytes freed or allocated since the last reclaim pass.
> +        * Bytes freed since periodic_reclaim_ready was last cleared, oth=
er
> +        * than from block groups with BLOCK_GROUP_FLAG_RELOCATING set.
> +        * Periodic reclaim can try again when this exceeds one chunk's w=
orth.
>          */
> -       s64 reclaimable_bytes;
> +       u64 reclaimable_bytes;
>  };
>
>  static inline bool btrfs_mixed_space_info(const struct btrfs_space_info =
*space_info)
> @@ -325,7 +327,7 @@ void btrfs_dump_space_info_for_trans_abort(struct btr=
fs_fs_info *fs_info);
>  void btrfs_init_async_reclaim_work(struct btrfs_fs_info *fs_info);
>  u64 btrfs_account_ro_block_groups_free_space(struct btrfs_space_info *si=
nfo);
>
> -void btrfs_space_info_update_reclaimable(struct btrfs_space_info *space_=
info, s64 bytes);
> +void btrfs_space_info_update_reclaimable(struct btrfs_space_info *space_=
info, u64 bytes);
>  void btrfs_set_periodic_reclaim_ready(struct btrfs_space_info *space_inf=
o, bool ready);
>  int btrfs_calc_reclaim_threshold(const struct btrfs_space_info *space_in=
fo);
>  void btrfs_reclaim_sweep(const struct btrfs_fs_info *fs_info);
> --
> 2.56.0
>
>
