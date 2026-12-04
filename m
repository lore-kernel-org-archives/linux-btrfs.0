Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378047;
	b=5L8eDonthIKxq/1gUsIOKo5k03qij469OEJUYrOGrO5/1+Hi1a/omKO4TEvLCT6DtbVL
	 OEytsrRJL21CVY8H6tGaS6ekAuZA0dBEV0kmeGyE3Mn9w9D+ZGgFoonKCP9sLn0fdYt8K
	 8GQV1vORlYevcrnRUVydBN4lS3Q9AE7wD72rqQQblqJ/PM5KCu407Cf/QMIp9f5/DEf3l
	 YDqBGeKT5tri6aZgsRsmIp1QbO88Alr4dYzd19n8pOD8DY8rpXCPX7B+94dTXo7Z21/gG
	 mS0o/6FBcbjcwZjZT+ppa5amyecmCXBN0lz7nBNmMU/hC2GNxDjBwpNc6K1SnO0Y1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378047;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4fwEaGXRbXdozIeVyp5RFcVmUIfkifJxHvqKvoeDusU=;
	b=32U9ARc9jEP2FtZuKr37R7bQnaZkAMjXpoNECKHaWnQkY5neGzXUsHFVttHSoef+yoeW
	 SBH8Lyp81m3Z3o+orNmDBcdkR/0HGOKWQkv8OBGLE8LmbenIdXk3ScB/wbji8DzYLhZoO
	 8L2+3Dim+Z7oypUJ0PnR8EeH9MLRqKbXnR5D/Nkvogidw2WbfjxFmsBAP39iOyEtduQJg
	 G873eyarZZObmTIXoz08UQ83V693CTKVE6ZjuxTl8AmaiF6dBJM5bmXwqpie8FrTOuEi/
	 9X2k3b5JrSOmylB1ILcDgXRm2pk6R87jjMKfCMZUhf/qrq4gVKrjD5CqAj0wO4p3LuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGq5TXXz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1247606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 09:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGq5TXXz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A6551F000C2
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 09:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796378047;
	bh=4fwEaGXRbXdozIeVyp5RFcVmUIfkifJxHvqKvoeDusU=;
	h=References:In-Reply-To:From:Date:Subject:To;
	b=BGq5TXXzMWiyf4Dok2rvgmPE4iCvy7L0/Qw4m8N1PVTUiJDEpdCq/0Qc8sRg1ZMr9
	 nJ/3zfMpve30raqQXw2zIMGcPMb8c2yWM1PyHvm4P31jGuQPKdLA7Dl9JrQZOSfSVX
	 Td2iDRsrBNzVdPfwuDH/dH2od1cAgYyvf5MBna3NswTazs1Ca2IFFmoVFqJBwnHfX5
	 wBI4lOwDWmB8NbXFqUe+ZJS5Fj0hrRltMNH0bjJKPsNaWljEJfcO8+p+ax61lhY+2B
	 XDdiVlUrVPIBudzMcvnZ2dtCm4vdvrjX4eIqmv4H/enkLUyXxrCK7O00KZYbRjTAkl
	 3BlNzdj52qYhA==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ada7d53082so8835471fa.0
        for <linux-btrfs@vger.kernel.org>; Fri, 04 Dec 2026 01:54:07 -0800 (PST)
X-Gm-Message-State: APuU4Z8ZImuy5nui7kmP2NRpyNDp/MCdKx0mKfl822C5rBcA2prql48k
	8KYxohQZW/JJyAKm7wkExUI7JhEC4XXfWD5Y279RiI9wOFlO3c+7/UzfM9xA0o5qjBepHazUX0Y
	ntBCphhoisEkBB/Jx3RXN08a69lM/IzU=
X-Received: by 2002:a2e:958f:0:b0:3b0:796:8d0e with SMTP id
 38308e7fff4ca-3b007968eaamr1235501fa.12.1796378045803; Fri, 04 Dec 2026
 01:54:05 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <be79da3d9b33a421f84a8d23c19612d8318588af.1796319861.git.fdmanana@suse.com>
 <3a6d8884bdf54fd6928297bbb9292313ba86f0e5.1796335078.git.fdmanana@suse.com>
In-Reply-To: <3a6d8884bdf54fd6928297bbb9292313ba86f0e5.1796335078.git.fdmanana@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Fri, 4 Dec 2026 09:53:29 +0000
X-Gmail-Original-Message-ID: <CAL3q7H6LpOBAed1mtqJJKJXzLqxiW_UQ__KM+YGwR8TtKPt6pg@mail.gmail.com>
X-Gm-Features: Aa3M54qjSJeMR-NvDsZpuf0MlUkIAwW9BP1N2xlOW6JjLJmuyiYxoNk44Ze536g
Message-ID: <CAL3q7H6LpOBAed1mtqJJKJXzLqxiW_UQ__KM+YGwR8TtKPt6pg@mail.gmail.com>
Subject: Re: [PATCH v3] btrfs: detect and warn if we don't log all csum items
 for an extent
To: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:30=E2=80=AFPM <fdmanana@kernel.org> wrote:
>
> From: Filipe Manana <fdmanana@suse.com>
>
> Currently we don't check if we logged all the csums for an extent, and
> it's bad if we replay a log with missing csum items, as reads will fail
> with -EIO. We recently found a few races that could result in logging
> extents while the ordered extents had their IO still in progress, which
> means their csums were often not yet available, neither in the ordered
> extent nor in the csum root. So detect how many bytes of csums we log for
> an extent and trigger a warning if we log less than expected, falling
> back to a transaction commit as well.
>
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

There is one complaint from Sashiko:

https://sashiko.dev/#/patchset/3a6d8884bdf54fd6928297bbb9292313ba86f0e5.179=
6335078.git.fdmanana%40suse.com

But it's not valid, as Sashiko for some reason is either not using
for-next or is using and outdated for-next branch.

It mentions setting BTRFS_INODE_COW_WRITE_ERROR to prevent a fast
fsync from finding an ordered extent without csums (and logging an
invalid extent map).
However we don't have that flag anymore, it got recently replaced with
BTRFS_INODE_INCOMPLETE_COW_WRITE by Josef's patch "btrfs: make fsync
wait for all incomplete COW writes".

Also, after that patch btrfs_mark_ordered_extent_truncated()  sets
BTRFS_INODE_INCOMPLETE_COW_WRITE, and a fast fsync will always wait
for ordered extent completion when that flag is set (resulting in
extent maps for truncated range to be removed when ordered extents
complete). So what Sashiko is suggesting as a fix, is already done in
current for-next.


> ---
>
> V3: Also check if an in flight ordered extent has all expected csums
>     attached to it. Refactor code to avoid duplication.
>
> V2: Addressed Sashiko's review points.
>
>  fs/btrfs/tree-log.c | 207 +++++++++++++++++++++++---------------------
>  1 file changed, 108 insertions(+), 99 deletions(-)
>
> diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
> index 4c7cd9059ee8..00941a3e88ab 100644
> --- a/fs/btrfs/tree-log.c
> +++ b/fs/btrfs/tree-log.c
> @@ -4777,6 +4777,52 @@ static bool log_extent_needs_stripe_tree(struct bt=
rfs_fs_info *fs_info,
>         return btrfs_need_stripe_tree_update(fs_info, map->type);
>  }
>
> +static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
> +                                   struct btrfs_inode *inode,
> +                                   u64 start, u64 len)
> +{
> +       struct btrfs_root *csum_root;
> +       LIST_HEAD(ordered_sums);
> +       u64 logged_len =3D 0;
> +       int ret;
> +
> +       csum_root =3D btrfs_csum_root(trans->fs_info, start);
> +       if (unlikely(!csum_root)) {
> +               btrfs_err(trans->fs_info,
> +                         "missing csum root for extent at bytenr %llu",
> +                         start);
> +               return -EUCLEAN;
> +       }
> +
> +       ret =3D btrfs_lookup_csums_list(csum_root, start, start + len - 1=
,
> +                                     &ordered_sums, false);
> +       if (ret < 0)
> +               return ret;
> +       ret =3D 0;
> +
> +       while (!list_empty(&ordered_sums)) {
> +               struct btrfs_ordered_sum *sums;
> +
> +               sums =3D list_first_entry(&ordered_sums, struct btrfs_ord=
ered_sum, list);
> +               if (!ret) {
> +                       logged_len +=3D sums->len;
> +                       ret =3D log_csums(trans, inode, inode->root->log_=
root, sums);
> +               }
> +               list_del(&sums->list);
> +               kfree(sums);
> +       }
> +
> +       if (!ret && WARN_ON(logged_len < len)) {
> +               btrfs_warn(trans->fs_info,
> +"did not find all csums for inode %llu (root %llu), wanted %llu bytes fo=
und %llu bytes, falling back to transaction commit",
> +                          btrfs_ino(inode), btrfs_root_id(inode->root),
> +                          len, logged_len);
> +               return BTRFS_LOG_FORCE_COMMIT;
> +       }
> +
> +       return ret;
> +}
> +
>  static noinline int copy_items(struct btrfs_trans_handle *trans,
>                                struct btrfs_inode *inode,
>                                struct btrfs_path *dst_path,
> @@ -4844,10 +4890,6 @@ static noinline int copy_items(struct btrfs_trans_=
handle *trans,
>         dst_index =3D 0;
>         for (int i =3D 0; i < nr; i++) {
>                 const int src_slot =3D start_slot + i;
> -               struct btrfs_root *csum_root;
> -               struct btrfs_ordered_sum *sums;
> -               struct btrfs_ordered_sum *sums_next;
> -               LIST_HEAD(ordered_sums);
>                 u64 disk_bytenr;
>                 u64 disk_num_bytes;
>                 u64 extent_offset;
> @@ -4921,28 +4963,9 @@ static noinline int copy_items(struct btrfs_trans_=
handle *trans,
>                         extent_num_bytes =3D btrfs_file_extent_num_bytes(=
src, extent);
>                 }
>
> -               csum_root =3D btrfs_csum_root(trans->fs_info, disk_bytenr=
);
> -               if (unlikely(!csum_root)) {
> -                       btrfs_err(trans->fs_info,
> -                                 "missing csum root for extent at bytenr=
 %llu",
> -                                 disk_bytenr);
> -                       return -EUCLEAN;
> -               }
> -
>                 disk_bytenr +=3D extent_offset;
> -               ret =3D btrfs_lookup_csums_list(csum_root, disk_bytenr,
> -                                             disk_bytenr + extent_num_by=
tes - 1,
> -                                             &ordered_sums, false);
> -               if (ret < 0)
> -                       return ret;
> -               ret =3D 0;
> -
> -               list_for_each_entry_safe(sums, sums_next, &ordered_sums, =
list) {
> -                       if (!ret)
> -                               ret =3D log_csums(trans, inode, log, sums=
);
> -                       list_del(&sums->list);
> -                       kfree(sums);
> -               }
> +               ret =3D log_csums_from_csum_root(trans, inode, disk_byten=
r,
> +                                              extent_num_bytes);
>                 if (ret)
>                         return ret;
>
> @@ -5033,6 +5056,35 @@ static int extent_cmp(void *priv, const struct lis=
t_head *a,
>         return 0;
>  }
>
> +static int log_ordered_extent_csums(struct btrfs_trans_handle *trans,
> +                                   struct btrfs_inode *inode,
> +                                   struct btrfs_root *log_root,
> +                                   struct btrfs_ordered_extent *ordered)
> +{
> +       struct btrfs_ordered_sum *sums;
> +       u64 logged_len =3D 0;
> +
> +       list_for_each_entry(sums, &ordered->csum_list, list) {
> +               int ret;
> +
> +               ret =3D log_csums(trans, inode, log_root, sums);
> +               if (ret)
> +                       return ret;
> +               logged_len +=3D sums->len;
> +       }
> +
> +
> +       if (WARN_ON(logged_len < ordered->disk_num_bytes)) {
> +               btrfs_warn(trans->fs_info,
> +"did not find all csums for inode %llu (root %llu), wanted %llu bytes fo=
und %llu bytes, falling back to transaction commit",
> +                          btrfs_ino(inode), btrfs_root_id(inode->root),
> +                          ordered->disk_num_bytes, logged_len);
> +               return BTRFS_LOG_FORCE_COMMIT;
> +       }
> +
> +       return 0;
> +}
> +
>  static int log_extent_csums(struct btrfs_trans_handle *trans,
>                             struct btrfs_inode *inode,
>                             struct btrfs_root *log_root,
> @@ -5040,115 +5092,72 @@ static int log_extent_csums(struct btrfs_trans_h=
andle *trans,
>                             struct btrfs_log_ctx *ctx)
>  {
>         struct btrfs_ordered_extent *ordered;
> -       struct btrfs_root *csum_root;
> +       const u64 em_end =3D btrfs_extent_map_end(em);
>         u64 block_start;
>         u64 csum_offset;
>         u64 csum_len;
>         u64 mod_start =3D em->start;
> -       u64 mod_len =3D em->len;
> -       LIST_HEAD(ordered_sums);
> -       int ret =3D 0;
>
>         if (inode->flags & BTRFS_INODE_NODATASUM ||
>             (em->flags & EXTENT_FLAG_PREALLOC) ||
>             em->disk_bytenr =3D=3D EXTENT_MAP_HOLE)
>                 return 0;
>
> +       /* block_start is already adjusted for the file extent offset. */
> +       block_start =3D btrfs_extent_map_block_start(em);
> +
>         list_for_each_entry(ordered, &ctx->ordered_extents, log_list) {
>                 const u64 ordered_end =3D ordered->file_offset + ordered-=
>num_bytes;
> -               const u64 mod_end =3D mod_start + mod_len;
> -               struct btrfs_ordered_sum *sums;
> -
> -               if (mod_len =3D=3D 0)
> -                       break;
> +               int ret;
>
>                 if (ordered_end <=3D mod_start)
>                         continue;
> -               if (mod_end <=3D ordered->file_offset)
> +               if (em_end <=3D ordered->file_offset)
>                         break;
>
>                 /*
> -                * We are going to copy all the csums on this ordered ext=
ent, so
> -                * go ahead and adjust mod_start and mod_len in case this=
 ordered
> -                * extent has already been logged.
> +                * Log csums from the csum root for any subrange before t=
his
> +                * ordered extent. This avoids double-counting or masking
> +                * missing csums if an interior ordered extent hasn't com=
pleted
> +                * yet or completes concurrently.
>                  */
>                 if (ordered->file_offset > mod_start) {
> -                       if (ordered_end >=3D mod_end)
> -                               mod_len =3D ordered->file_offset - mod_st=
art;
> -                       /*
> -                        * If we have this case
> -                        *
> -                        * |--------- logged extent ---------|
> -                        *       |----- ordered extent ----|
> -                        *
> -                        * Just don't mess with mod_start and mod_len, we=
'll
> -                        * just end up logging more csums than we need an=
d it
> -                        * will be ok.
> -                        */
> -               } else {
> -                       if (ordered_end < mod_end) {
> -                               mod_len =3D mod_end - ordered_end;
> -                               mod_start =3D ordered_end;
> -                       } else {
> -                               mod_len =3D 0;
> -                       }
> -               }
> +                       const u64 gap_len =3D ordered->file_offset - mod_=
start;
>
> -               /*
> -                * To keep us from looping for the above case of an order=
ed
> -                * extent that falls inside of the logged extent.
> -                */
> -               if (test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered-=
>flags))
> -                       continue;
> +                       csum_offset =3D mod_start - em->start;
> +                       ASSERT(!btrfs_extent_map_is_compressed(em));
> +                       ret =3D log_csums_from_csum_root(trans, inode,
> +                                                      block_start + csum=
_offset,
> +                                                      gap_len);
> +                       if (ret)
> +                               return ret;
> +               }
>
> -               list_for_each_entry(sums, &ordered->csum_list, list) {
> -                       ret =3D log_csums(trans, inode, log_root, sums);
> +               if (!test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered=
->flags)) {
> +                       ret =3D log_ordered_extent_csums(trans, inode, lo=
g_root,
> +                                                      ordered);
>                         if (ret)
>                                 return ret;
>                 }
> -       }
>
> -       /* We're done, found all csums in the ordered extents. */
> -       if (mod_len =3D=3D 0)
> -               return 0;
> +               if (ordered_end >=3D em_end)
> +                       return 0;
> +
> +               mod_start =3D ordered_end;
> +       }
>
>         /* If we're compressed we have to save the entire range of csums.=
 */
>         if (btrfs_extent_map_is_compressed(em)) {
> +               ASSERT(mod_start =3D=3D em->start);
>                 csum_offset =3D 0;
>                 csum_len =3D em->disk_num_bytes;
>         } else {
>                 csum_offset =3D mod_start - em->start;
> -               csum_len =3D mod_len;
> -       }
> -
> -       /* block start is already adjusted for the file extent offset. */
> -       block_start =3D btrfs_extent_map_block_start(em);
> -       csum_root =3D btrfs_csum_root(trans->fs_info, block_start);
> -       if (unlikely(!csum_root)) {
> -               btrfs_err(trans->fs_info,
> -                         "missing csum root for extent at bytenr %llu",
> -                         block_start);
> -               return -EUCLEAN;
> +               csum_len =3D em_end - mod_start;
>         }
>
> -       ret =3D btrfs_lookup_csums_list(csum_root, block_start + csum_off=
set,
> -                                     block_start + csum_offset + csum_le=
n - 1,
> -                                     &ordered_sums, false);
> -       if (ret < 0)
> -               return ret;
> -       ret =3D 0;
> -
> -       while (!list_empty(&ordered_sums)) {
> -               struct btrfs_ordered_sum *sums =3D list_first_entry(&orde=
red_sums,
> -                                                                 struct =
btrfs_ordered_sum,
> -                                                                 list);
> -               if (!ret)
> -                       ret =3D log_csums(trans, inode, log_root, sums);
> -               list_del(&sums->list);
> -               kfree(sums);
> -       }
> -
> -       return ret;
> +       return log_csums_from_csum_root(trans, inode, block_start + csum_=
offset,
> +                                       csum_len);
>  }
>
>  static int log_one_extent(struct btrfs_trans_handle *trans,
> --
> 2.53.0
>
>
