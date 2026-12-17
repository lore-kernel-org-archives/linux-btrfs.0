Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537554;
	b=sOmWNOUIt9QklVK2GhcTBQZlHE2CkslnpachpdWVmuI/vN/aITRI9WBHVXTa9oAnDM1b
	 FWRu1Jz21OX8pxLd1L8yN5SPC/dVUNdZTTnOXwc6z0CeoFEUA5fcBqm687sSqptFwmg3t
	 e4SnZnygKPoBladQ2bj3Mag5e39O0tBYHBEWUvTC9gaAGwdk4jbglCzrAeyCTTX+BiiqW
	 Zu07VBIW0vbhGFQJ3WV1odQEBQf0MAdyvgTpDmI4uKdooORExln/GCbm5j0m+GMrDo1aA
	 MbJIKuHa9/JVMP1lVoDhQqYjxmyGHTUROnLMOOPwFmzIcQzNx7/lQWA/Lp6bIw6V/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537554;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yqwczCwYzCo/7b/iOcyHp/NW4XDKxYR/7zupHD0dDik=;
	b=r3KCBPMQn1f/k9xvTs/2yOR8vZFKeBk5TYYS3BT/lDynWTR4IGsnT+/R+PnV6PgmR9XI
	 C5u5zdAsVRuF40M0WI+qn8GXk8Dqwse0c1AWvFVio8QtiPKN1ZlvhyCnQ8KyicLg8sQNX
	 mCnc9zeIvQFGUqlGIfycrI57Qmxsc+m+qNwsjFLBYal6/mV2mRrA/fC3E4WIyo3DXYdU7
	 Wzgqd36nBD7j4r9YTpJJF1lZQ57vgUMiZTspkiii/wW8vj7bak9ZIbMl2usl1hMSAnGSf
	 U177bPuRl7WPjxt17DFhditTvEcXJQMKRilFBQct8/8o7cYxaUX8v9MTOq8wSj1m04A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcZWiLCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B68B606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 19:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcZWiLCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCC691F000E7
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 19:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537553;
	bh=yqwczCwYzCo/7b/iOcyHp/NW4XDKxYR/7zupHD0dDik=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jcZWiLCV7oGfaE4dsWyzUqKzzhkW2+1NWrbPaeBKrQKEzR3zmjxvpEEtazn0FCoAH
	 dOiAOZ3F19MK2x5lK9yYy7s+tUzZeMgmk+xmDmDxlOaoGTngWdXiBWrNXK1n+lsQJ4
	 2pqyf8hoojAUSvPId2hblxxs1ZGx6OP2d7H98M2hFbXNHhw22954m++HA9L7X+yYqH
	 /vRT/jMiw2m6xEEL7evlanyeOIP2xOiznAf3nXVpj2aDl+mGlCdfNKsuVtAtQccueK
	 K9RIijSH4PVSEuw7bHnWS8GU2QG4ZLEZH8adDPNCnm4MiAuPkTVrLws5/VmIcYf6G9
	 Wpqr8h9otm9nQ==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso11942951fa.1
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 11:59:13 -0800 (PST)
X-Gm-Message-State: AB4q+uFqrd6a9UWgkBg9NOtS1o16rRrcCNkbfcmhia2Q0PsBhwedmyes
	HmkyX8m3y2h7RkOIfXVqZ0X8Vzp5GO6qtfP4RaWS4IHLJPSXFfbDVM0QTRJFNIB+PNdun2lNOuc
	Bqzd1uyJjo7W9/Qn0XGImm/DHw9dEHmY=
X-Received: by 2002:ac2:4bce:0:b0:5c5:1e96:807d with SMTP id
 2adb3069b0e04-5c55aec622amr1000117e87.61.1797537551986; Thu, 17 Dec 2026
 11:59:11 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL3q7H6BQZ_qm9jabKuvzam3MgR1VBzfVQ3ahZT5vOyNBR+opw@mail.gmail.com>
 <20261217132256.3333620-1-uaydin@amazon.de>
In-Reply-To: <20261217132256.3333620-1-uaydin@amazon.de>
From: Filipe Manana <fdmanana@kernel.org>
Date: Thu, 17 Dec 2026 19:58:35 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4zF-AVTaXvj3e-khLvGvWNCQeGWX8iTLshJCQK_UbT_A@mail.gmail.com>
X-Gm-Features: Aa3M54rhak8G68mN0GKgDPsySLgPjhjVxWtR6K9t4GVhNMyKZ2D5mbcgjtvSZ2U
Message-ID: <CAL3q7H4zF-AVTaXvj3e-khLvGvWNCQeGWX8iTLshJCQK_UbT_A@mail.gmail.com>
Subject: Re: [PATCH v3] btrfs: don't let metadata overcommit use uncommitted
 freed dev extents
To: Umut Ulas Aydin <uaydin@amazon.de>
Cc: linux-btrfs@vger.kernel.org, Filipe Manana <fdmanana@suse.com>, 
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
	Qu Wenruo <quwenruo.btrfs@gmx.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:23=E2=80=AFPM Umut Ulas Aydin <uaydin@amazon.de> =
wrote:
>
> When a chunk is removed, btrfs_remove_dev_extents() deletes its device
> extent items and subtracts their length from device->bytes_used right
> away. The per-profile available space, which calc_available_free_space()
> uses to decide how much metadata can be overcommitted, is computed from
> device->bytes_used, so the space counts as unallocated at once.
>
> The chunk allocator can't use that space yet. find_free_dev_extent()
> searches the commit root of the device tree, where the deleted device
> extents stay until the transaction commits.
>
> So if the metadata space_info is close to full when chunks are removed,
> reservations are granted by overcommitting against space that no chunk
> allocation can get in this transaction. Their allocations use up the
> remaining free metadata space, the next metadata chunk allocation fails
> with -ENOSPC, and the delayed refs run by the commit of that transaction
> can't COW the extent tree, so the transaction is aborted.
>
> We hit this on a 4 GiB filesystem made with "mkfs.btrfs -m single
> --rootdir", which leaves 64 MiB of metadata block groups with about 40
> MiB used. In one case we traced on a 7.2 kernel, the device was filled
> with data, the data was deleted, and the cleaner removed 23 empty data
> block groups (3.2 GiB) in one transaction while fio did 4 KiB writes
> with fsync. Before the removal, log tree reservations
> (BTRFS_RESERVE_NO_FLUSH) failed, every fsync fell back to a transaction
> commit, and pinned metadata stayed below 15 MiB. After the removal the
> per-profile available space was 3467640832 bytes while all the device
> extents were still in the commit root. The log tree reservations then
> overcommitted, pinned metadata grew to 21 MiB in 1.4 seconds, used +
> pinned + reserved reached the 64 MiB total, find_free_dev_extent() found
> no hole for a new metadata chunk, and the commit started by fsync
> aborted. The same happens on a 7.3 kernel:
>
>   WARNING: extent-tree.c:3429 at __btrfs_free_extent.isra.0+0x1c8/0xe50 [=
btrfs], CPU#0: fio/147390
>   BTRFS error (device loop0 state A): Transaction 38 aborted (-ENOSPC)
>   BTRFS info (device loop0 state A): space_info METADATA (sub-group id 0)=
 has -8519680 free, is full
>   BTRFS info (device loop0 state A): space_info total=3D67108864, used=3D=
41795584, pinned=3D25214976, reserved=3D98304, may_use=3D8519680, readonly=
=3D0 zone_unusable=3D0
>
> The call trace is __btrfs_free_extent() <- run_delayed_tree_ref() <-
> btrfs_run_delayed_refs() <- btrfs_commit_transaction() <-
> btrfs_sync_file().
>
> Fix this by tracking, per device, the bytes of device extents deleted in
> the running transaction, and not counting them as available when
> computing the per-profile available space. btrfs_commit_device_sizes()
> hands them over to a second counter, and they are counted as available
> again only at the end of the commit, once btrfs_finish_extent_commit()
> has unfrozen the deleted block groups (with -o discard=3Dsync they stay
> frozen until they are discarded) and space_info->full has been cleared.
> Device extents of a chunk allocated in the same transaction are not
> counted, since they are not in the commit root and can be allocated
> again right away, unless discard=3Dsync or zoned mode keeps the block
> group frozen. The counters are reset when a transaction aborts and when
> the device item is read at mount.
>
> The per-profile available space then only changes on chunk removal for a
> chunk allocated in the same transaction, so btrfs_remove_chunk() only
> recomputes it in that case.
>
> fs_info->free_chunk_space still counts the space right away. Metadata
> overcommit only uses it when the per-profile values are not available
> (zoned mode), and the reclaim heuristics use it as the space that will
> be free.
>
> Reproducer:
>
>   $ cat test.sh
>   #!/bin/bash
>
>   DEV=3D/dev/sdi
>   MNT=3D/mnt/sdi
>   SEED=3D/tmp/seed
>
>   # Seed tree for mkfs --rootdir: 20000 files, 70% of them smaller than
>   # 3000 bytes, so mkfs makes 64 MiB of metadata block groups, about
>   # 60% used.
>   if [ ! -d $SEED ]; then
>       cat > /tmp/gen_seed.py <<'EOF'
>   import os, random, sys
>   root =3D sys.argv[1]
>   rnd =3D random.Random(1)
>   text =3D b"".join(b"line %d of some compressible text\n" % i
>                   for i in range(4096))
>   for d in range(400):
>       path =3D os.path.join(root, "d%03d" % (d // 20), "d%04d" % d)
>       os.makedirs(path)
>       for f in range(50):
>           if rnd.random() < 0.7:
>               size =3D rnd.randrange(0, 3000)
>           else:
>               size =3D rnd.randrange(4096, 160 * 1024)
>           data =3D text[: size // 2] + os.urandom(size - size // 2)
>           with open(os.path.join(path, "f%02d" % f), "wb") as fp:
>               fp.write(data)
>   EOF
>       python3 /tmp/gen_seed.py $SEED
>       rm -f /tmp/gen_seed.py
>   fi
>
>   mkfs.btrfs -f -b 4G -m single --rootdir $SEED $DEV > /dev/null
>   mount -o noatime $DEV $MNT
>   btrfs filesystem df $MNT | grep Metadata
>   # Only look at kernel messages from this run.
>   start=3D$(dmesg | wc -l)
>
>   for ((i =3D 1; i <=3D 5; i++)); do
>       echo "*** Round $i: filling and emptying the filesystem ***"
>       avail=3D$(df -B1 --output=3Davail $MNT | tail -1)
>       fallocate -l $((avail - 128 * 1024 * 1024)) $MNT/fill
>       # This one stops with ENOSPC once the device is full.
>       dd if=3D/dev/urandom of=3D$MNT/fill2 bs=3D1M count=3D512 2> /dev/nu=
ll
>       rm -f $MNT/fill $MNT/fill2
>       sync
>       # Let the cleaner remove the empty data block groups.
>       sleep 15
>
>       echo "*** Round $i: 4K random writes with fsync ***"
>       fio --name=3Df --directory=3D$MNT --rw=3Drandwrite --bs=3D4k --size=
=3D128M \
>           --fsync=3D1 --runtime=3D15 --time_based --output=3D/dev/null
>       rm -f $MNT/f.*
>
>       msgs=3D$(dmesg | tail -n +$((start + 1)))
>       if echo "$msgs" | grep -q 'Transaction .* aborted'; then
>           echo "*** Transaction aborted ***"
>           echo "$msgs" | grep -m1 'WARNING: .*__btrfs_free_extent'
>           echo "$msgs" | grep -m1 'Transaction .* aborted'
>           echo "$msgs" | grep -m1 -A1 'space_info METADATA'
>           break
>       fi
>   done
>
>   umount $MNT
>
> DEV must be a device of at least 4 GiB, and python3 and fio are needed.
> Without this patch the transaction aborts in the first round:
>
>   $ ./test.sh
>   Metadata, single: total=3D64.00MiB, used=3D38.62MiB
>   *** Round 1: filling and emptying the filesystem ***
>   *** Round 1: 4K random writes with fsync ***
>   fio: io_u error on file /mnt/sdi/f.0.0: No space left on device: (...)
>   rm: cannot remove '/mnt/sdi/f.0.0': Read-only file system
>   *** Transaction aborted ***
>   WARNING: extent-tree.c:3429 at __btrfs_free_extent.isra.0+0x1fb/0xd50 [=
btrfs], CPU#1: fio/25659
>   BTRFS error (device sdi state A): Transaction 20 aborted (-ENOSPC)
>   BTRFS info (device sdi state A): space_info METADATA (sub-group id 0) h=
as -16908288 free, is full
>   BTRFS info (device sdi state A): space_info total=3D67108864, used=3D40=
812544, pinned=3D26001408, reserved=3D294912, may_use=3D16908288, readonly=
=3D0 zone_unusable=3D0
>
> With this patch all 5 rounds complete, and the metadata space_info gets
> a new block group instead.
>
> On 7.3.5 with 8 GiB gp3 EBS volumes, on x86_64 and arm64, the
> transaction aborted on all 12 filesystems tried without this patch, and
> on none of 11 with it.
>
> Signed-off-by: Umut Ulas Aydin <uaydin@amazon.de>

Looking much better.

However Sashiko has several review comments for v3 too:

https://sashiko.dev/#/patchset/20261217132256.3333620-1-uaydin%40amazon.de

The races are valid, and so is the device replace issue.

Thanks.

> ---
> Changes in v3, for the review by Sashiko:
> - Count the freed space as available only at the end of the commit, once
>   btrfs_finish_extent_commit() has unfrozen the deleted block groups and
>   space_info->full has been cleared, not in btrfs_commit_device_sizes().
>   This also keeps the allocations of btrfs_update_per_profile_avail() out
>   of the critical section of the commit.
> - Don't count device extents of a chunk allocated in the same
>   transaction.
> - Reset the counters when a transaction aborts and when the device item
>   is read at mount.
> - Only recompute the per-profile available space in btrfs_remove_chunk()
>   when it can have changed.
> - Release the counted space on all devices, not only those on the
>   alloc_list, so a failed device removal doesn't leave the space freed
>   on that device uncounted until the next mount.
>
> Tested on 7.3.5 on x86_64 and arm64 with the script above, with default
> mount options and with -o discard=3Dsync: without the patch every run
> aborted in the first round (12 runs), with it none did (16 runs). I could
> not make v2 fail with discard=3Dsync either (6 runs), so that case is fro=
m
> reading the code. After a "btrfs device remove" that failed with ENOSPC,
> bpftrace showed no space left counted on the device.
>
> The quick, enospc, volume, replace and balance groups of fstests on
> x86_64 show no new failures compared to the kernel without the patch.
>
> v2: https://lore.kernel.org/linux-btrfs/20261216143519.2744134-1-uaydin@a=
mazon.de/
> v1: https://lore.kernel.org/linux-btrfs/20261216130322.1542973-1-uaydin@a=
mazon.de/
>
>  fs/btrfs/disk-io.c     |  2 +
>  fs/btrfs/transaction.c |  8 +++-
>  fs/btrfs/volumes.c     | 90 +++++++++++++++++++++++++++++++++++++++---
>  fs/btrfs/volumes.h     | 21 ++++++++++
>  4 files changed, 115 insertions(+), 6 deletions(-)
>
> diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> index 20302219fa4e9..02f39d9629ba6 100644
> --- a/fs/btrfs/disk-io.c
> +++ b/fs/btrfs/disk-io.c
> @@ -4985,6 +4985,8 @@ void btrfs_cleanup_one_transaction(struct btrfs_tra=
nsaction *cur_trans)
>         list_for_each_entry_safe(dev, tmp, &cur_trans->dev_update_list,
>                                  post_commit_list) {
>                 list_del_init(&dev->post_commit_list);
> +               /* The aborted transaction will not free its device exten=
ts. */
> +               dev->pending_free_bytes =3D 0;
>         }
>
>         while (!list_empty(&cur_trans->switch_commits)) {
> diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
> index df3a3c78e6810..4410753feabba 100644
> --- a/fs/btrfs/transaction.c
> +++ b/fs/btrfs/transaction.c
> @@ -2635,8 +2635,14 @@ int btrfs_commit_transaction(struct btrfs_trans_ha=
ndle *trans)
>         if (unlikely(ret))
>                 goto scrub_continue;
>
> -       if (test_bit(BTRFS_TRANS_HAVE_FREE_BGS, &cur_trans->flags))
> +       if (test_bit(BTRFS_TRANS_HAVE_FREE_BGS, &cur_trans->flags)) {
>                 btrfs_clear_space_info_full(fs_info);
> +               /*
> +                * Only now, with space_info->full cleared, let metadata
> +                * overcommit count the space of the deleted device exten=
ts.
> +                */
> +               btrfs_release_committed_dev_extents(fs_info, cur_trans->t=
ransid);
> +       }
>
>         btrfs_set_last_trans_committed(fs_info, cur_trans->transid);
>
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index e7d3f7dd18a67..8d74f419751ad 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -3544,10 +3544,26 @@ static int remove_chunk_item(struct btrfs_trans_h=
andle *trans,
>         return btrfs_free_chunk(trans, chunk_offset);
>  }
>
> +/*
> + * The device extents of a chunk allocated in the running transaction ar=
e not
> + * in the commit root of the device tree, so the chunk allocator can use=
 their
> + * space again as soon as the chunk map is removed, unless the block gro=
up is
> + * kept frozen to be discarded at commit time (see btrfs_delete_unused_b=
gs()).
> + */
> +static bool dev_extents_reusable_now(const struct btrfs_trans_handle *tr=
ans,
> +                                    const struct btrfs_chunk_map *map)
> +{
> +       struct btrfs_fs_info *fs_info =3D trans->fs_info;
> +
> +       return map->alloc_transid =3D=3D trans->transid &&
> +              !btrfs_test_opt(fs_info, DISCARD_SYNC) && !btrfs_is_zoned(=
fs_info);
> +}
> +
>  int btrfs_remove_dev_extents(struct btrfs_trans_handle *trans, struct bt=
rfs_chunk_map *map)
>  {
>         struct btrfs_fs_info *fs_info =3D trans->fs_info;
>         struct btrfs_fs_devices *fs_devices =3D fs_info->fs_devices;
> +       const bool reusable =3D dev_extents_reusable_now(trans, map);
>         u64 dev_extent_len =3D 0;
>         int i, ret =3D 0;
>
> @@ -3577,6 +3593,8 @@ int btrfs_remove_dev_extents(struct btrfs_trans_han=
dle *trans, struct btrfs_chun
>                         mutex_lock(&fs_info->chunk_mutex);
>                         btrfs_device_set_bytes_used(device,
>                                         device->bytes_used - dev_extent_l=
en);
> +                       if (!reusable)
> +                               device->pending_free_bytes +=3D dev_exten=
t_len;
>                         atomic64_add(dev_extent_len, &fs_info->free_chunk=
_space);
>                         btrfs_clear_space_info_full(fs_info);
>
> @@ -3696,7 +3714,12 @@ int btrfs_remove_chunk(struct btrfs_trans_handle *=
trans, u64 chunk_offset)
>                 }
>         }
>
> -       btrfs_update_per_profile_avail(fs_info);
> +       /*
> +        * Otherwise the space of the device extents is still unavailable=
 and
> +        * the per-profile available space did not change.
> +        */
> +       if (dev_extents_reusable_now(trans, map))
> +               btrfs_update_per_profile_avail(fs_info);
>         mutex_unlock(&fs_info->chunk_mutex);
>         trans->removing_chunk =3D false;
>
> @@ -5650,16 +5673,23 @@ static int alloc_virtual_chunk(struct btrfs_fs_in=
fo *fs_info,
>         /* Go through devices to collect their unallocated space. */
>         list_for_each_entry(device, &fs_devices->alloc_list, dev_alloc_li=
st) {
>                 u64 avail;
> +               u64 used;
>
>                 if (!test_bit(BTRFS_DEV_STATE_IN_FS_METADATA,
>                                         &device->dev_state) ||
>                     test_bit(BTRFS_DEV_STATE_REPLACE_TGT, &device->dev_st=
ate))
>                         continue;
>
> -               if (device->total_bytes > device->bytes_used +
> -                               device->per_profile_allocated)
> -                       avail =3D device->total_bytes - device->bytes_use=
d -
> -                               device->per_profile_allocated;
> +               /*
> +                * Device extents deleted in the running transaction, or =
in the
> +                * one being committed, can't be allocated yet, so don't =
count
> +                * them as available.
> +                */
> +               used =3D device->bytes_used + device->pending_free_bytes =
+
> +                      device->committing_free_bytes +
> +                      device->per_profile_allocated;
> +               if (device->total_bytes > used)
> +                       avail =3D device->total_bytes - used;
>                 else
>                         avail =3D 0;
>
> @@ -6192,6 +6222,7 @@ struct btrfs_chunk_map *btrfs_alloc_chunk_map(int n=
um_stripes, gfp_t gfp)
>
>         refcount_set(&map->refs, 1);
>         RB_CLEAR_NODE(&map->rb_node);
> +       map->alloc_transid =3D 0;
>
>         /*
>          * Initialize the default stripe len, selftests and some other ca=
ll
> @@ -6233,6 +6264,7 @@ static struct btrfs_block_group *create_chunk(struc=
t btrfs_trans_handle *trans,
>         map->start =3D start;
>         map->chunk_len =3D ctl->chunk_size;
>         map->dev_extent_size =3D ctl->dev_extent_size;
> +       map->alloc_transid =3D trans->transid;
>         map->on_disk_type =3D type;
>         map->sub_stripes =3D ctl->sub_stripes;
>         map->num_stripes =3D ctl->num_stripes;
> @@ -7931,6 +7963,9 @@ static void fill_device_from_item(struct extent_buf=
fer *leaf,
>         device->commit_total_bytes =3D device->disk_total_bytes;
>         device->bytes_used =3D btrfs_device_bytes_used(leaf, dev_item);
>         device->commit_bytes_used =3D device->bytes_used;
> +       /* The device may be cached from an earlier mount. */
> +       device->pending_free_bytes =3D 0;
> +       device->committing_free_bytes =3D 0;
>         device->type =3D btrfs_device_type(leaf, dev_item);
>         device->io_align =3D btrfs_device_io_align(leaf, dev_item);
>         device->io_width =3D btrfs_device_io_width(leaf, dev_item);
> @@ -8790,10 +8825,55 @@ void btrfs_commit_device_sizes(struct btrfs_trans=
action *trans)
>                 list_del_init(&curr->post_commit_list);
>                 curr->commit_total_bytes =3D curr->disk_total_bytes;
>                 curr->commit_bytes_used =3D curr->bytes_used;
> +               /*
> +                * The device extents deleted in this transaction stay
> +                * unavailable until btrfs_release_committed_dev_extents(=
) at the
> +                * end of the commit.
> +                */
> +               if (curr->pending_free_bytes) {
> +                       curr->committing_free_bytes +=3D curr->pending_fr=
ee_bytes;
> +                       curr->committing_free_transid =3D trans->transid;
> +                       curr->pending_free_bytes =3D 0;
> +               }
>         }
>         mutex_unlock(&trans->fs_info->chunk_mutex);
>  }
>
> +/*
> + * Called at the end of the commit of transaction @transid, after
> + * btrfs_finish_extent_commit() has unfrozen the deleted block groups an=
d
> + * space_info->full has been cleared: the space of the device extents de=
leted
> + * in that transaction can now be allocated, so count it as available ag=
ain.
> + *
> + * If a later transaction already handed over its own deleted device ext=
ents
> + * (an fsync commit only waits for the previous transaction's super bloc=
k),
> + * committing_free_transid is that transaction's, and all of the device'=
s
> + * bytes are released at the end of its commit.
> + */
> +void btrfs_release_committed_dev_extents(struct btrfs_fs_info *fs_info, =
u64 transid)
> +{
> +       struct btrfs_device *device;
> +       bool released =3D false;
> +
> +       mutex_lock(&fs_info->chunk_mutex);
> +       /*
> +        * Not only the alloc_list: a device that is being removed is off=
 it,
> +        * and goes back on it if the removal fails.
> +        */
> +       rcu_read_lock();
> +       list_for_each_entry_rcu(device, &fs_info->fs_devices->devices, de=
v_list) {
> +               if (device->committing_free_bytes &&
> +                   device->committing_free_transid =3D=3D transid) {
> +                       device->committing_free_bytes =3D 0;
> +                       released =3D true;
> +               }
> +       }
> +       rcu_read_unlock();
> +       if (released)
> +               btrfs_update_per_profile_avail(fs_info);
> +       mutex_unlock(&fs_info->chunk_mutex);
> +}
> +
>  /*
>   * Multiplicity factor for simple profiles: DUP, RAID1-like and RAID10.
>   */
> diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
> index 3ccb0e0a271e8..e0f98f4d89ea2 100644
> --- a/fs/btrfs/volumes.h
> +++ b/fs/btrfs/volumes.h
> @@ -182,6 +182,24 @@ struct btrfs_device {
>         /* bytes used on the current transaction */
>         u64 commit_bytes_used;
>
> +       /*
> +        * Bytes of device extents deleted in the running transaction. Th=
ey are
> +        * still in the commit root of the device tree, which is what the=
 chunk
> +        * allocator searches, so they can't be allocated again until the
> +        * transaction commits. Protected by the chunk mutex.
> +        */
> +       u64 pending_free_bytes;
> +       /*
> +        * Bytes of device extents deleted in the transaction that is bei=
ng
> +        * committed (committing_free_transid). They stay unavailable unt=
il
> +        * that commit has finished: after the commit roots are switched,
> +        * deleted block groups may still be frozen for discard, and
> +        * space_info->full is only cleared at the end. Protected by the =
chunk
> +        * mutex.
> +        */
> +       u64 committing_free_bytes;
> +       u64 committing_free_transid;
> +
>         /* Bio used for flushing device barriers */
>         struct bio flush_bio;
>         struct completion flush_wait;
> @@ -643,6 +661,8 @@ struct btrfs_chunk_map {
>         u16 verified_stripes;
>         u8 stripe_shift;
>         u32 stripe_len;
> +       /* Transaction that allocated the chunk, 0 if read from disk. */
> +       u64 alloc_transid;
>         struct btrfs_io_stripe stripes[];
>  };
>
> @@ -904,6 +924,7 @@ static inline void btrfs_fs_devices_dec_holding(struc=
t btrfs_fs_devices *fs_devi
>  }
>
>  void btrfs_commit_device_sizes(struct btrfs_transaction *trans);
> +void btrfs_release_committed_dev_extents(struct btrfs_fs_info *fs_info, =
u64 transid);
>
>  struct list_head * __attribute_const__ btrfs_get_fs_uuids(void);
>  bool btrfs_check_rw_degradable(struct btrfs_fs_info *fs_info,
>
> base-commit: e662aa1b78fdb0fe0e664dd1692c75f1525565e8
> --
> 2.50.1
>
>
