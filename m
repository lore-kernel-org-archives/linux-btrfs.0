Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385052;
	b=YgE7XqCx5Pm6JRQdnliw9I2Zrymu13hNtzO1oGCrGh4aIhHkAkFwGXcARThYt0CEublM
	 1yuhAJIKaeJpP41rN+T4OSon+0ul54yJPrb2dHpw45skRijydUShj4gOS+0tp6FvFrVIH
	 /qZN7dV4M5betb8vtdAUttdtJ5gdiwMvkXq7rsk0THOsBiX9Em6l70RElz+6jAPnjmN/X
	 aZGoGqrZzSrd2RLc76lvRTQyOieh4fxHRsY5F7XrdGWxVeH6RJ0P2AvioeR5koaRyLtQ8
	 moyvPpu6/Fj625+XRIWk4KEh3ywuuA4+8TIekgO0+KMEYl+ZpNXH5QqAjyMUHer+cDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385052;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sr6AIQOGJo8i7oIQkh7KDNsGa77rQA8k+Yhl+I9T3RU=;
	b=1ODWhSs4u97gBpCCQq8veH7JabAHgUlcgUkd9nd2rPOxXjlTmzoqhLgLlemHrgt1vCt2
	 j2cI/nfTSoz6xBEDBZo0s0bZCpnehp5Ptu7nFcCu1BRoRfxW7anV5gDQp6N2zqlBJKwz4
	 jz0DiB1Wwfa8Ce/ZzIpu+HCTnMGlhEuzIyNA4VHVJP7bnBvG0qi+uOnQQBykLkGKDneIQ
	 c86kPzpM7RmHHFC/+bgddx1TCZlxWPr62bEee4G0Avg2+gyQKTDM6KD9jF1u1Gskie+Xy
	 w5ez8wAx37JmA+LrnAbQXO193pyRGaR+ixFRWm3xc5Br6peIrH1FxjmhxBCUteDXX/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ic+zdPvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BB4606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 11:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ic+zdPvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C25431F00936
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 11:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385051;
	bh=sr6AIQOGJo8i7oIQkh7KDNsGa77rQA8k+Yhl+I9T3RU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ic+zdPvDhyEspqqVOlp1dGt/IAcZ7DlxGmbvItv7uqQ2DK9n7jybA3Pnn84dUXCWg
	 9kf5BLefK4vswNRzspY3F8Hv5UqdjPDDOnSYRZCxSXWYA1Yvu/zPY1mz9IN+Fof9dp
	 b6Okao3g10YhslCtH7pi6caNXFwXNfn129jQmQwxlCgWxy8oNo68j2eT//PKN/iGmg
	 oed/Ua1RSSwZY/D54kfsGksAbJwdUdt/xzLGP2Z7TIExBkhaenrkYrISkyAeRqHnHY
	 /tFWWdf9Sb1qjYNO023TAQLYCv0Fd5uZa2j1tZkt0U9RNp/1E3I/XOOnxy0q1ZqwuW
	 u4iCjXipNRFdA==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so790358e87.1
        for <linux-btrfs@vger.kernel.org>; Fri, 04 Dec 2026 03:50:51 -0800 (PST)
X-Gm-Message-State: APuU4Z/lS2wqDoHq4rH890cKneOvjGn3D3W9SNlmlHGStCZKcXLbTMBb
	+TrBJY+km7irBhsdkKCVEaiaEf6Wz+dQC5Y91TNlKjjYfZ9IJ5ycHCxA/oXEz5u2GqKoWeiUHf2
	qIXF9T1zGLjTnx/Rpaj9mCAKDPWSm7HY=
X-Received: by 2002:a05:6512:251f:b0:5bb:7923:207e with SMTP id
 2adb3069b0e04-5c3861f60cfmr468041e87.52.1796385050086; Fri, 04 Dec 2026
 03:50:50 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796341585.git.loemra.dev@gmail.com> <892505f71250015b3278f457266c49d7565e51ec.1796341585.git.loemra.dev@gmail.com>
In-Reply-To: <892505f71250015b3278f457266c49d7565e51ec.1796341585.git.loemra.dev@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Fri, 4 Dec 2026 11:50:13 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4qFqG06paPDSgm6kDxgHTneLVmT6+z-25sPy-SZk6BAg@mail.gmail.com>
X-Gm-Features: Aa3M54rd84R2d8sahSqHHTvXVcr28vo6R3b4bwP48b9LTo2jUdBgZxkvmkT61Jg
Message-ID: <CAL3q7H4qFqG06paPDSgm6kDxgHTneLVmT6+z-25sPy-SZk6BAg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] btrfs: fix loss of fsynced data when ordered
 extent completion fails
To: Leo Martins <loemra.dev@gmail.com>
Cc: linux-btrfs@vger.kernel.org, kernel-team@fb.com, 
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:57=E2=80=AFPM Leo Martins <loemra.dev@gmail.com> =
wrote:
>
> A fast fsync waits for the data I/O of its ordered extents, but not for
> them to complete. It logs the new extents from their extent maps, with
> the checksums attached to the ordered extents, and syncs the log. For a
> COW write, the file extent item and the checksums are inserted only when
> btrfs_finish_one_ordered() joins a transaction to complete the ordered
> extent. Until then, the synced log is the only on-disk record that maps
> the file range to the new extent.
>
> If the transaction aborts after the log is synced but before
> btrfs_finish_one_ordered() joins it, the join fails and the error path
> returns the new extent, X, to the free space cache while the synced log
> still points to it. Writeback keeps running after an abort, so writeback
> of another dirty page can allocate X and overwrite it:
>
>   fast fsync            ordered extent completion   writeback
>
>   wait for I/O to X
>   log file range -> X
>   sync log, return 0
>
>   ------------------- transaction aborts -------------------
>
>                         join fails
>                         return X to free space
>                                                     allocate X,
>                                                     write X
>
> At the next mount, log replay points the file range at X again, with the
> logged checksums, and reads of the fsynced range fail checksum
> verification.
>
> Fix this in btrfs_finish_one_ordered(). If a COW ordered extent that a
> fast fsync logged (BTRFS_ORDERED_LOGGED) fails, release its space
> reservation, but keep X out of the free space cache and skip the
> synchronous discard, as clean_log_buffer() does for a log tree block
> when it has no transaction. Log replay allocates X again at the next
> mount. Until then X is neither free nor reserved, which is fine because
> the filesystem has an error by then, as described below.
>
> The transaction that logged X must not commit either, because its commit
> drops the log. It can't commit before the ordered extent completes,
> since the fsync registered the ordered extent as pending and the commit
> waits for it. Any failure after joining the transaction aborts it. If
> the filesystem has no error yet, for example because allocating the
> transaction handle failed, call btrfs_handle_fs_error() before
> btrfs_remove_ordered_extent() wakes the commit. With the filesystem in
> error, the commit fails to write its tree blocks and never writes a
> superblock, so the superblock written by the log sync keeps pointing at
> the log.
>
> A logged PREALLOC or NOCOW write needs the error too, although its
> blocks are never freed. Until the ordered extent completes, only the log
> records that a PREALLOC range was written, and only the log has the
> inode update of any write: the new i_size of a write that extended the
> file, and the new mtime and ctime.
>
> Ordered extent completion can also fail while fsync is still logging. If
> the error path checks LOGGED before fsync sets it, it frees X although
> the log tree already points to it. To close that window, have
> btrfs_log_changed_extents() check BTRFS_ORDERED_IOERR and set LOGGED
> under ordered_tree_lock. The error path sets IOERR before it checks
> LOGGED under the same lock, so either it sees LOGGED and keeps X, or
> fsync sees IOERR. In that case btrfs_log_changed_extents() returns -EIO,
> which makes btrfs_log_inode_parent() mark the transaction for a full
> commit, so the log is never synced and fsync returns the error.
>
> The failed ordered extent keeps LOGGED clear, so its error path doesn't
> force the filesystem read-only. A failed NOCOW write relies on this: a
> fast fsync doesn't wait for it to complete, so without the check a plain
> write error would force the filesystem read-only. Ordered extents that
> fsync logged before the failed one keep LOGGED, so if one of them fails
> as well, the filesystem still goes read-only, although the log is never
> synced.
>
> This relies on "btrfs: make fsync wait for all incomplete COW writes"
> and "btrfs: wait for ordered extent IO in fast fsync". With them, a fast
> fsync waits for BTRFS_ORDERED_IO_DONE, which is set after IOERR if the
> write failed, and when a write that isn't NOCOW fails, it waits for the
> ordered extent to complete instead of logging it. So a plain write error
> can't reach the new error path with LOGGED set. Stable backports need
> both commits, which go back to 6.10.
>
> Fixes: 487781796d30 ("btrfs: make fast fsyncs wait only for writeback")
> CC: stable@vger.kernel.org # 6.10+
> Signed-off-by: Leo Martins <loemra.dev@gmail.com>
> ---
>  fs/btrfs/inode.c    | 75 ++++++++++++++++++++++++++++++++++++---------
>  fs/btrfs/tree-log.c | 26 +++++++++++-----
>  2 files changed, 79 insertions(+), 22 deletions(-)
>
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 402bbba0b11a..c31b96082686 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -3173,6 +3173,23 @@ static int insert_ordered_extent_file_extent(struc=
t btrfs_trans_handle *trans,
>                                            update_inode_bytes, oe->qgroup=
_rsv);
>  }
>
> +/*
> + * A synced log may point to this extent. Release its reservation, but k=
eep it
> + * out of the free space cache, so it can't be reused before log replay =
at the
> + * next mount allocates it again. The caller has made sure the filesyste=
m has an
> + * error, so no transaction commit can write a superblock that drops the=
 log.
> + */
> +static void keep_logged_extent(struct btrfs_ordered_extent *oe)
> +{
> +       struct btrfs_fs_info *fs_info =3D oe->inode->root->fs_info;
> +       struct btrfs_block_group *bg;
> +
> +       bg =3D btrfs_lookup_block_group(fs_info, oe->disk_bytenr);
> +       ASSERT(bg);
> +       btrfs_free_reserved_bytes(bg, oe->disk_num_bytes, true);
> +       btrfs_put_block_group(bg);
> +}
> +
>  /*
>   * As ordered data IO finishes, this gets called so we can finish
>   * an ordered extent if the range of bytes in the file it covers are
> @@ -3192,6 +3209,7 @@ int btrfs_finish_one_ordered(struct btrfs_ordered_e=
xtent *ordered_extent)
>         u64 logical_len =3D ordered_extent->num_bytes;
>         u64 unwritten_start;
>         bool truncated =3D false;
> +       bool logged =3D false;
>         bool clear_reserved_extent =3D true;
>         unsigned int clear_bits =3D 0;
>
> @@ -3352,10 +3370,32 @@ int btrfs_finish_one_ordered(struct btrfs_ordered=
_extent *ordered_extent)
>                 if (ret)
>                         btrfs_mark_ordered_extent_error(ordered_extent);
>
> +               /*
> +                * A fast fsync may have logged this ordered extent and s=
ynced
> +                * the log, which is then the only record of what the ord=
ered
> +                * extent should have added to the subvolume tree: the ex=
tent of
> +                * a COW write, the written state of a PREALLOC range, an=
d the
> +                * inode update of any write, such as a new i_size or mti=
me. A
> +                * transaction commit drops the log, so if the filesystem=
 has no
> +                * error yet, set one, which keeps any commit from writin=
g a
> +                * superblock.
> +                *
> +                * IOERR is set by now. Testing LOGGED under ordered_tree=
_lock
> +                * pairs with the end of btrfs_log_changed_extents(): eit=
her
> +                * fsync sees IOERR and never syncs its log, or we see LO=
GGED.
> +                */
> +               if (ret) {
> +                       spin_lock(&inode->ordered_tree_lock);
> +                       logged =3D test_bit(BTRFS_ORDERED_LOGGED, &ordere=
d_extent->flags);
> +                       spin_unlock(&inode->ordered_tree_lock);
> +                       if (logged && !BTRFS_FS_ERROR(fs_info))
> +                               btrfs_handle_fs_error(fs_info, ret, NULL)=
;
> +               }
> +
>                 /*
>                  * Drop extent maps for the part of the extent we didn't =
write.
> -                * On error the written part is freed below as well, so d=
rop
> -                * its maps too.
> +                * On error the written part doesn't make it into the sub=
volume
> +                * tree either, so drop its maps too.
>                  */
>                 unwritten_start =3D start;
>                 if (truncated && !ret)
> @@ -3371,23 +3411,30 @@ int btrfs_finish_one_ordered(struct btrfs_ordered=
_extent *ordered_extent)
>                  * If we made it past insert_reserved_file_extent before =
we
>                  * errored out then we don't need to do this as the accou=
nting
>                  * has already been done.
> +                *
> +                * If a fast fsync logged the ordered extent, keep the ex=
tent out
> +                * of the free space cache instead, see keep_logged_exten=
t().
>                  */
>                 if ((ret || !logical_len) &&
>                     clear_reserved_extent &&
>                     !test_bit(BTRFS_ORDERED_NOCOW, &ordered_extent->flags=
) &&
>                     !test_bit(BTRFS_ORDERED_PREALLOC, &ordered_extent->fl=
ags)) {
> -                       /*
> -                        * Discard the range before returning it back to =
the
> -                        * free space pool
> -                        */
> -                       if (ret && btrfs_test_opt(fs_info, DISCARD_SYNC))
> -                               btrfs_discard_extent(fs_info,
> -                                               ordered_extent->disk_byte=
nr,
> -                                               ordered_extent->disk_num_=
bytes,
> -                                               NULL, true);
> -                       btrfs_free_reserved_extent(fs_info,
> -                                       ordered_extent->disk_bytenr,
> -                                       ordered_extent->disk_num_bytes, t=
rue);
> +                       const u64 disk_bytenr =3D ordered_extent->disk_by=
tenr;
> +                       const u64 disk_num_bytes =3D ordered_extent->disk=
_num_bytes;

These are declared here but only the else statement below uses them.

We have other places in the function that use those fields, so we
could declare these at the top of the function and change those other
places to use the variables.
But that would make the diff larger and maybe harder to backport.

> +
> +                       if (logged) {
> +                               keep_logged_extent(ordered_extent);
> +                       } else {
> +                               /*
> +                                * Discard the range before returning it =
to the
> +                                * free space pool.
> +                                */
> +                               if (ret && btrfs_test_opt(fs_info, DISCAR=
D_SYNC))
> +                                       btrfs_discard_extent(fs_info, dis=
k_bytenr,
> +                                                            disk_num_byt=
es, NULL, true);
> +                               btrfs_free_reserved_extent(fs_info, disk_=
bytenr,
> +                                                          disk_num_bytes=
, true);
> +                       }
>                         /*
>                          * Actually free the qgroup rsv which was release=
d when
>                          * the ordered extent was created.
> diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
> index 2a014087dd83..1a4367ce8202 100644
> --- a/fs/btrfs/tree-log.c
> +++ b/fs/btrfs/tree-log.c
> @@ -5456,19 +5456,29 @@ static int btrfs_log_changed_extents(struct btrfs=
_trans_handle *trans,
>          * before it commits and wipes out the log trees, otherwise we wo=
uld
>          * lose data if an ordered extents completes after the transactio=
n
>          * commits and a power failure happens after the transaction comm=
it.
> +        *
> +        * btrfs_finish_one_ordered() sets IOERR and then tests LOGGED un=
der the
> +        * same lock. If we see IOERR, its completion may already have fo=
und
> +        * LOGGED clear and freed an extent we just logged, so this log m=
ust
> +        * never be synced: return an error, which makes
> +        * btrfs_log_inode_parent() mark the transaction for a full commi=
t.
> +        * Leaving LOGGED clear also keeps a failed NOCOW write, whose
> +        * completion a fast fsync doesn't wait for, from forcing the
> +        * filesystem read-only.
>          */
>         list_for_each_entry_safe(ordered, tmp, &ctx->ordered_extents, log=
_list) {
> -               list_del_init(&ordered->log_list);
> +               spin_lock(&inode->ordered_tree_lock);
> +               if (test_bit(BTRFS_ORDERED_IOERR, &ordered->flags)) {
> +                       spin_unlock(&inode->ordered_tree_lock);
> +                       return -EIO;
> +               }
>                 set_bit(BTRFS_ORDERED_LOGGED, &ordered->flags);
> -
>                 if (!test_bit(BTRFS_ORDERED_COMPLETE, &ordered->flags)) {
> -                       spin_lock(&inode->ordered_tree_lock);
> -                       if (!test_bit(BTRFS_ORDERED_COMPLETE, &ordered->f=
lags)) {
> -                               set_bit(BTRFS_ORDERED_PENDING, &ordered->=
flags);
> -                               atomic_inc(&trans->transaction->pending_o=
rdered);
> -                       }
> -                       spin_unlock(&inode->ordered_tree_lock);
> +                       set_bit(BTRFS_ORDERED_PENDING, &ordered->flags);
> +                       atomic_inc(&trans->transaction->pending_ordered);
>                 }
> +               spin_unlock(&inode->ordered_tree_lock);
> +               list_del_init(&ordered->log_list);

So there's one problem with this that Sashiko reported, and it's valid:

https://sashiko.dev/#/patchset/cover.1796341585.git.loemra.dev%40gmail.com

Thanks.

>                 btrfs_put_ordered_extent(ordered);
>         }
>
> --
> 2.53.1-Meta
>
>
