Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924765;
	b=glHDv3lA42aRPuPv6Krs8AdJ+MPnla6xt8m4xrl8+NYG30CRCPTMIO8n65yhB9Nf5lp3
	 mu0ccEEZ3Lmhhqph2kWnQXMrEFBG9mDH1rShJeKaHYBHtmg4nxMQa/1Rn6G06a/joW9ia
	 8aIWJ892iXAXp3opbn1uU6mg3yvLqq9/Bm/tPcWs4Tc07KG83CiTMywee2UuZVFmxNkth
	 NMoDSz4r35l3XDA2KfGF3/0f553UuwRXpfpC2rxF5/kfvp2Cv4wYFLk/TwOKJXMRt51Z9
	 3llxzFkoxdt6tuMwh+UuKCu0SsuuYUlcFlVUNPpdY5PWs7xFZKdfe/3RvYKxH5zUJxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924765;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=olnRJAdYlQAvHQ0G4aDdVnkx9fzpNHooSVlb/dMrIWM=;
	b=MOr5ee6yXHIQL43vIg1Iimq5l/yUNrc84J4eE04sUrHdGUHcaXJEyKecOz41Nu/BdKpO
	 dyeGcez6BuEkhz4DX1vD5Tvf4caam6KLhTbaBeKq1O3KgFSAKMVWelSMwXzrFqDIBxsIO
	 /W9ktbnZJDVN5cjE4eGI1wEbGXk2u2NeLrCYLUOgoUXWF47sGnEsHVX6tLYinafyqcEPr
	 uNddVbMpsKqfTb1WNxdqnqRgeN7YNA1jr9k5+yaVObgIjMBxdF0mZaRiak0AYhDgRt9dP
	 ULE1erb1mlavkQbql9Gk7r8YWcCsprt8rqaEfNMOm1BnLwQJv9hGg+NNGPdSwS8qhJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiWus6H+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6711D606A327
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 17:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiWus6H+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04CDF1F0092B
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 17:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924765;
	bh=olnRJAdYlQAvHQ0G4aDdVnkx9fzpNHooSVlb/dMrIWM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WiWus6H+b+pnf2q6RI5XvUxEzxzK7hSC14UBn0T8a/7Kph6aw1JHlK13Gm4ye9K0I
	 TnWSCwW0SKDOSWg9V4L9Qh/iRTlvNZ5Mq4zQLg6Hm4tr7mdTD8Iq7W5zJQObSyGNlP
	 u4O1TyuURhLN63kDWwf/73x+hNJrLmn1e5mE3mjOLcuxgsa6r4/JZ2r98eK2mu/6wf
	 eEKxj5KAmbRPZNOrCmcogHP75VphYHj76mBsaFsWUxMi+GP337NHGtM0lf57azAV7B
	 wEpD8ZP60MfMNYhKd2ZzVwapHkeIyhYsNwzOgVlyLK9mdcEkVAHZDFrOC2Sjyj4lc/
	 jjz8fxZP9Q5aw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so903661fa.0
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 09:46:04 -0800 (PST)
X-Gm-Message-State: AB4q+uHZKTu45t38s3UTfYVtHUZmLFReGIdQrp6KPPMJSH0+o5EafvUo
	6imuCXi+juEdSN+IWzRtg9nfEy9zkYtxfXsRtWtqJU+Csayo7C6j6NOYMMVsr51f4oh/1IgueJz
	p+Mt80804fsozzuJwZx6aE6KsdtZktBY=
X-Received: by 2002:a05:6512:2241:b0:5c3:4a63:c4ab with SMTP id
 2adb3069b0e04-5c3b4bac3f5mr1805835e87.63.1796924763418; Thu, 10 Dec 2026
 09:46:03 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796883795.git.wqu@suse.com> <ccdcfc3919e6fbd56a0ab78601539a9b05a55872.1796883795.git.wqu@suse.com>
In-Reply-To: <ccdcfc3919e6fbd56a0ab78601539a9b05a55872.1796883795.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Thu, 10 Dec 2026 17:45:26 +0000
X-Gmail-Original-Message-ID: <CAL3q7H778HJEhfofZesKD5nabL68AGoJd8guMEoz1H-yemGpxg@mail.gmail.com>
X-Gm-Features: Aa3M54o5g7y_DRNpiDKdYLaea9mWc3Q89B6xC6q3_mXu684UReLvcPwGA5VjBoE
Message-ID: <CAL3q7H778HJEhfofZesKD5nabL68AGoJd8guMEoz1H-yemGpxg@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] btrfs: remove device in a single transaction
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:27=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>
> Currently btrfs_rm_device() shrinks the device to 0 first, which commits
> a transaction with the device item's total_bytes being 0, then starts
> another transaction to remove the device item:
>
> btrfs_rm_device()
> |-btrfs_shrink_device(new_size =3D 0)
> | |-btrfs_start_transaction()
> | |-btrfs_update_device()
> | | Now the total bytes is set to 0
> | |
> | \-btrfs_commit_transaction()
> |
> |-btrfs_start_transaction()
> |-btrfs_rm_dev_item()
> \-btrfs_commit_transaction()
>
> If a power loss happened before the second transaction committed, the
> device item will have 0 total_bytes on disk. The user needs to remove
> such empty device again.
>
> And this is the only reason why tree-checker has to accept 0 sized
> device item.
>
> To fix the window, let btrfs_shrink_device() skip the final device update
> transaction, which is what writes the 0 total_bytes.  And let the caller,
> btrfs_rm_device() to do the device update and dev item removal in one
> transaction.
>
> There are some extra changes to support it:
>
> - Add two undo_* parameters to btrfs_shrink_device()
>   The new parameters, @undo_old_size and @undo_free_chunk_space_diff are
>   utilized for the caller to revert the shrink if something went wrong.
>
>   And only btrfs_rm_device() will pass those two parameters.
>
> - Do extra revert inside btrfs_rm_device()
>   If the shrink to zero succeeded but later we failed to start a
>   transaction, we need to revert the device to the old size.
>
> - Still commit the transaction at the end of btrfs_shrink_device()
>   The commit flushes the pending changes, following the chunk relocation
>   behavior, so that nothing in the transaction refers to the device.
>
>   The device item and the super block total_bytes are not changed by
>   that commit, so the 0 sized device item is never committed.
>
> - Avoid race with fsync() -> write_all_supers()
>   There are two possible races:
>
>   * Changing BTRFS_DEV_STATE_IN_FS_METADATA without protection
>     This can make write_all_supers() to skip wait of a submitted write.
>
>   * For failed super block writes, submitted writes are not properly
>     waited
>
>   Both cases can lead to the super block write endio to be executed
>   after the device is freed.
>
>   To avoid race:
>
>   * Set clear BTRFS_DEV_STATE_IN_FS_METADATA bit with device_list_mutex
>     held
>
>   * Always wait all super devices before unlock device_list_mutex in
>     write_all_supers()
>
>   This ensures the deleted device won't have its super block submitted,
>   and any submitted super writes will end before unlocking
>   device_list_mutex, close the race with btrfs_rm_device().
>
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
>  fs/btrfs/disk-io.c | 39 ++++++++++++++-------
>  fs/btrfs/ioctl.c   |  2 +-
>  fs/btrfs/volumes.c | 87 +++++++++++++++++++++++++++++++++++++++-------
>  fs/btrfs/volumes.h |  3 +-
>  4 files changed, 104 insertions(+), 27 deletions(-)
>
> diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> index a7d81d04c773..077d796faa13 100644
> --- a/fs/btrfs/disk-io.c
> +++ b/fs/btrfs/disk-io.c
> @@ -4047,6 +4047,26 @@ static int wait_dev_supers(struct btrfs_device *de=
vice, int max_mirrors)
>         return errors < i ? 0 : -1;
>  }
>
> +static int wait_all_dev_supers(struct btrfs_fs_info *fs_info, int max_mi=
rrors)
> +{
> +       struct btrfs_device *dev;
> +       int total_errors =3D 0;
> +
> +       lockdep_assert_held(&fs_info->fs_devices->device_list_mutex);
> +
> +       list_for_each_entry(dev, &fs_info->fs_devices->devices, dev_list)=
 {
> +               if (unlikely(!dev->bdev))
> +                       continue;
> +               if (!test_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &dev->dev_s=
tate) ||
> +                   !test_bit(BTRFS_DEV_STATE_WRITEABLE, &dev->dev_state)=
)
> +                       continue;
> +
> +               if (unlikely(wait_dev_supers(dev, max_mirrors)))
> +                       total_errors++;
> +       }
> +       return total_errors;
> +}
> +
>  /*
>   * endio for the write_dev_flush, this will wake anyone waiting
>   * for the barrier when it is done
> @@ -4261,6 +4281,12 @@ int write_all_supers(struct btrfs_trans_handle *tr=
ans)
>                         total_errors++;
>         }
>         if (unlikely(total_errors > max_errors)) {
> +               /*
> +                * A failed write_dev_supers() may still have a bio in fl=
ight,
> +                * which references the device. Wait for it before the de=
vice
> +                * can be removed and freed once the mutex is dropped.
> +                */
> +               wait_all_dev_supers(fs_info, max_mirrors);
>                 mutex_unlock(&fs_info->fs_devices->device_list_mutex);
>
>                 /* FUA is masked off if unsupported and can't be the reas=
on */
> @@ -4269,18 +4295,7 @@ int write_all_supers(struct btrfs_trans_handle *tr=
ans)
>                 return -EIO;
>         }
>
> -       total_errors =3D 0;
> -       list_for_each_entry(dev, head, dev_list) {
> -               if (unlikely(!dev->bdev))
> -                       continue;
> -               if (!test_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &dev->dev_s=
tate) ||
> -                   !test_bit(BTRFS_DEV_STATE_WRITEABLE, &dev->dev_state)=
)
> -                       continue;
> -
> -               ret =3D wait_dev_supers(dev, max_mirrors);
> -               if (unlikely(ret))
> -                       total_errors++;
> -       }
> +       total_errors =3D wait_all_dev_supers(fs_info, max_mirrors);

Perhaps this part, a mix of refactoring super block writing and making
it wait for inflight IO after an error, could go into a separate
patch.
Just to make this patch smaller, and since that part is somewhat separate.

Anyway, that's just optional

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Looks good, thanks.


>         mutex_unlock(&fs_info->fs_devices->device_list_mutex);
>         if (unlikely(total_errors > max_errors)) {
>                 btrfs_abort_transaction(trans, -EIO);
> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> index c85f874bfe06..2ff3f169f984 100644
> --- a/fs/btrfs/ioctl.c
> +++ b/fs/btrfs/ioctl.c
> @@ -1177,7 +1177,7 @@ static noinline int btrfs_ioctl_resize(struct file =
*file,
>                 ret =3D btrfs_grow_device(trans, device, new_size);
>                 btrfs_commit_transaction(trans);
>         } else if (new_size < old_size) {
> -               ret =3D btrfs_shrink_device(device, new_size);
> +               ret =3D btrfs_shrink_device(device, new_size, NULL, NULL)=
;
>         } /* equal, nothing need to do */
>
>         if (ret =3D=3D 0 && new_size !=3D old_size)
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index e7d3f7dd18a6..f2a1e4f51678 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -2348,6 +2348,25 @@ int btrfs_remove_dev_stat_item(struct btrfs_trans_=
handle *trans, u64 devid)
>         return 0;
>  }
>
> +static void undo_shrink_device(struct btrfs_device *device, u64 old_size=
,
> +                              u64 free_chunk_space_diff)
> +{
> +       struct btrfs_fs_info *fs_info =3D device->fs_info;
> +       u64 diff;
> +
> +       mutex_lock(&fs_info->chunk_mutex);
> +       diff =3D round_down(old_size - btrfs_device_get_total_bytes(devic=
e),
> +                         fs_info->sectorsize);
> +       btrfs_device_set_total_bytes(device, old_size);
> +       if (test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_state)) {
> +               device->fs_devices->total_rw_bytes +=3D diff;
> +               atomic64_add(free_chunk_space_diff, &fs_info->free_chunk_=
space);
> +       }
> +       btrfs_clear_space_info_full(fs_info);
> +       btrfs_update_per_profile_avail(fs_info);
> +       mutex_unlock(&fs_info->chunk_mutex);
> +}
> +
>  int btrfs_rm_device(struct btrfs_fs_info *fs_info,
>                     struct btrfs_dev_lookup_args *args,
>                     struct file **bdev_file)
> @@ -2357,6 +2376,10 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
>         struct btrfs_fs_devices *cur_devices;
>         struct btrfs_fs_devices *fs_devices =3D fs_info->fs_devices;
>         u64 num_devices;
> +       u64 old_total;
> +       u64 old_size;
> +       u64 free_chunk_space_diff;
> +       u64 diff;
>         int ret =3D 0;
>         bool free_cur_devices =3D false;
>
> @@ -2414,16 +2437,30 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info=
,
>                 mutex_unlock(&fs_info->chunk_mutex);
>         }
>
> -       ret =3D btrfs_shrink_device(device, 0);
> +       ret =3D btrfs_shrink_device(device, 0, &old_size,
> +                                 &free_chunk_space_diff);
>         if (ret)
>                 goto error_undo;
>
>         trans =3D btrfs_start_transaction(fs_info->chunk_root, 0);
>         if (IS_ERR(trans)) {
>                 ret =3D PTR_ERR(trans);
> +               undo_shrink_device(device, old_size, free_chunk_space_dif=
f);
>                 goto error_undo;
>         }
>
> +       /*
> +        * btrfs_shrink_device() didn't touch the super block total_bytes=
, do it
> +        * in the same transaction removing the device item.
> +        */
> +       mutex_lock(&fs_info->chunk_mutex);
> +       old_total =3D btrfs_super_total_bytes(fs_info->super_copy);
> +       diff =3D round_down(old_size, fs_info->sectorsize);
> +       WARN_ON(diff > old_total);
> +       btrfs_set_super_total_bytes(fs_info->super_copy,
> +                       round_down(old_total - diff, fs_info->sectorsize)=
);
> +       mutex_unlock(&fs_info->chunk_mutex);
> +
>         ret =3D btrfs_rm_dev_item(trans, device);
>         if (unlikely(ret)) {
>                 /* Any error in dev item removal is critical */
> @@ -2445,7 +2482,18 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
>                         bdev_allow_freeze(device->bdev);
>                 return ret;
>         }
> +       /*
> +        * Clear the bit under device_list_mutex, so that a concurrent
> +        * write_all_supers() from fsync sees the same state in both its =
submit
> +        * and wait loops.
> +        *
> +        * This must be done before btrfs_scrub_cancel_dev(): scrub refus=
es
> +        * to start on a device without IN_FS_METADATA, otherwise a new s=
crub
> +        * could start between the cancel and the bit clearing.
> +        */
> +       mutex_lock(&fs_devices->device_list_mutex);
>         clear_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &device->dev_state);
> +       mutex_unlock(&fs_devices->device_list_mutex);
>         btrfs_scrub_cancel_dev(device);
>
>         /*
> @@ -2538,6 +2586,8 @@ int btrfs_rm_device(struct btrfs_fs_info *fs_info,
>                 list_add(&device->dev_alloc_list,
>                          &fs_devices->alloc_list);
>                 device->fs_devices->rw_devices++;
> +               /* The dev is added back for allocation, clear full flag.=
 */
> +               btrfs_clear_space_info_full(fs_info);
>                 btrfs_update_per_profile_avail(fs_info);
>                 mutex_unlock(&fs_info->chunk_mutex);
>         }
> @@ -5366,8 +5416,15 @@ int btrfs_cancel_balance(struct btrfs_fs_info *fs_=
info)
>   * shrinking a device means finding all of the device extents past
>   * the new size, and then following the back refs to the chunks.
>   * The chunk relocation code actually frees the device extent
> + *
> + * If @undo_old_size and @undo_free_chunk_space_diff are not NULL, the c=
aller is
> + * going to remove the device and must have @new_size as 0.  In that cas=
e the
> + * on-disk device item and the super block total_bytes are not updated, =
the
> + * caller is responsible to do that in the same transaction that removes=
 the
> + * device item.
>   */
> -int btrfs_shrink_device(struct btrfs_device *device, u64 new_size)
> +int btrfs_shrink_device(struct btrfs_device *device, u64 new_size,
> +                       u64 *undo_old_size, u64 *undo_free_chunk_space_di=
ff)
>  {
>         struct btrfs_fs_info *fs_info =3D device->fs_info;
>         struct btrfs_root *root =3D fs_info->dev_root;
> @@ -5526,6 +5583,19 @@ int btrfs_shrink_device(struct btrfs_device *devic=
e, u64 new_size)
>         }
>
>         /* Shrinking succeeded, else we would be at "done". */
> +       if (undo_old_size) {
> +               ASSERT(new_size =3D=3D 0);
> +               ASSERT(undo_free_chunk_space_diff);
> +               *undo_old_size =3D old_size;
> +               *undo_free_chunk_space_diff =3D free_diff;
> +               /*
> +                * Flush all pending changes, like the chunk relocation, =
so that
> +                * nothing in the transaction refers to the device anymor=
e.
> +                */
> +               ret =3D btrfs_commit_current_transaction(root);
> +               goto done;
> +       }
> +
>         trans =3D btrfs_start_transaction(root, 0);
>         if (IS_ERR(trans)) {
>                 ret =3D PTR_ERR(trans);
> @@ -5560,17 +5630,8 @@ int btrfs_shrink_device(struct btrfs_device *devic=
e, u64 new_size)
>         }
>  done:
>         btrfs_free_path(path);
> -       if (ret) {
> -               mutex_lock(&fs_info->chunk_mutex);
> -               btrfs_device_set_total_bytes(device, old_size);
> -               if (test_bit(BTRFS_DEV_STATE_WRITEABLE, &device->dev_stat=
e)) {
> -                       device->fs_devices->total_rw_bytes +=3D diff;
> -                       atomic64_add(free_diff, &fs_info->free_chunk_spac=
e);
> -               }
> -               btrfs_clear_space_info_full(fs_info);
> -               btrfs_update_per_profile_avail(fs_info);
> -               mutex_unlock(&fs_info->chunk_mutex);
> -       }
> +       if (ret)
> +               undo_shrink_device(device, old_size, free_diff);
>         return ret;
>  }
>
> diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
> index 3ccb0e0a271e..231f3ca37d67 100644
> --- a/fs/btrfs/volumes.h
> +++ b/fs/btrfs/volumes.h
> @@ -773,7 +773,8 @@ int btrfs_grow_device(struct btrfs_trans_handle *tran=
s,
>                       struct btrfs_device *device, u64 new_size);
>  struct btrfs_device *btrfs_find_device(const struct btrfs_fs_devices *fs=
_devices,
>                                        const struct btrfs_dev_lookup_args=
 *args);
> -int btrfs_shrink_device(struct btrfs_device *device, u64 new_size);
> +int btrfs_shrink_device(struct btrfs_device *device, u64 new_size,
> +                       u64 *undo_old_size, u64 *undo_free_chunk_space_di=
ff);
>  int btrfs_init_new_device(struct btrfs_fs_info *fs_info, const char *pat=
h);
>  struct file *btrfs_open_device_deny_freeze(struct btrfs_fs_info *fs_info=
,
>                                            const char *path);
> --
> 2.56.1
>
>
