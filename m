Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433438;
	b=jNI+9CLj4vSKCr9bMXG1w/j5x87YwduqJujmeEFOeGEVyLB8HwvJELILBPxFbOC4XE7I
	 swpGuJtoNhw0YZdhCqCLJfGjanyAp/WYXBTVcazsRw3ijyz3Zq2R5gpYeCYqDlgnCnFpV
	 /0SKxV+KyE2PWG/E5LSdIsL48HqPTMmkdW6IiKPFvVrKz96Lgd0MMyDUbZ5WF+ff1RAOT
	 BXk/u3OCv9xOjSlffnPQNFjieBGOWpHXKsKQZ1XzUX2FNsx4MjJ+/wJlsX0VE4Wyg0u1N
	 cITN8xJ2dB+LAeccAtBW74rRdRv4pOApx2CT/6ehTA+eZJw56eHxwt7BZzm1ZdILmRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433438;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4SI4Ihmqs6Fs9yOwYdfNhTotB+d7Xrv62pv3w/IE3GU=;
	b=3i2PC3Ofv3NLhcsF4ttiuzdWecM3ir7Yw+eHLPlG5zxmFb2hAvflxrYVnBq1894mdKmP
	 KfNIm/axL5JQDM2nxdYkEobDE6h3ObNUlS5JWGvXfxh8f+wzRsiZrwOGNbkmayM5YDoEG
	 GJ8ccHL5NNuH0yAOeFzXIB/PVbcNMipYOGTwevdZYLA8MaodiJR7ubKL2cX1hBf6V1YRR
	 jtz4IUz93yy6V0aVNg4aSvadk+pIqJ3hTcmivGOoBPRtjZY3UdliEIQnx4Xr/otVubqfR
	 zL3Q4EhIGCefQEIGWj3Vl6G4fjQO99x5UcEMHEJo3qH8Ldf9Hs9pxctI7e6hCXQywFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyPBMpSK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DDE606A320
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 15:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyPBMpSK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10D081F01569
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 15:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433438;
	bh=4SI4Ihmqs6Fs9yOwYdfNhTotB+d7Xrv62pv3w/IE3GU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FyPBMpSKP1C/YGRok7m7ibeNNBwKbVkXiu/ENMa67VtptUYjhCOMvsp+ozjQfPn+S
	 YmQvZt+R+rABnUTRHsmHpTbfns/j2lv7vuf6/a/d+y1TXi6ers0s6mY4JKQxucK8BY
	 GZo4PKtEZ6dLqevjgLMIOWMa+A3cTMHs50f5l5Qy2PlbWiYl9oHpkGvpAtked/gq3r
	 8YJX+8fhadMiFLTEfsPFssK+ZrFfA3JMig6+mRG29AoINKf7Y5GhajDI7AvJlqCil3
	 Ok0Km0vz9J+/+5IMIIx1QAthWd601wFJkfIuivFa7OcfHkhdRgAtfXzya9r6glumGW
	 TMcIg3PBJqlIw==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1664423e87.3
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 07:03:57 -0800 (PST)
X-Gm-Message-State: AB4q+uEwgu9uH1iHy4zfc0/ETBSGUeeFkugUXfbUgdb8FyOWj6FzW6vT
	7xeG/bk0Pg+eYrOVJTHaOLfzR5bmDMN3n5Fm0OAkKca6qTT7LYqsVjBhOdmU2qrPJGEcejrJF5N
	NaK8nQM2RbqFxDwux13AO/dyKCQ181ec=
X-Received: by 2002:ac2:5bc7:0:b0:5c1:56f2:fdb0 with SMTP id
 2adb3069b0e04-5c54dd26851mr655283e87.34.1797433436377; Wed, 16 Dec 2026
 07:03:56 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL3q7H4mCu1bBoe7D04apPHVRmX13UMCCaDDsao29MPSEotTGg@mail.gmail.com>
 <20261216143519.2744134-1-uaydin@amazon.de>
In-Reply-To: <20261216143519.2744134-1-uaydin@amazon.de>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 16 Dec 2026 15:03:20 +0000
X-Gmail-Original-Message-ID: <CAL3q7H6BQZ_qm9jabKuvzam3MgR1VBzfVQ3ahZT5vOyNBR+opw@mail.gmail.com>
X-Gm-Features: Aa3M54qQLDD6Jz3zYvUvIarDDEDvEUsOB6RtRLr43i2-0inbImy0-6jDVyVOeyw
Message-ID: <CAL3q7H6BQZ_qm9jabKuvzam3MgR1VBzfVQ3ahZT5vOyNBR+opw@mail.gmail.com>
Subject: Re: [PATCH v2] btrfs: don't let metadata overcommit use uncommitted
 freed dev extents
To: Umut Ulas Aydin <uaydin@amazon.de>
Cc: linux-btrfs@vger.kernel.org, Filipe Manana <fdmanana@suse.com>, 
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>, 
	Qu Wenruo <quwenruo.btrfs@gmx.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:35=E2=80=AFPM Umut Ulas Aydin <uaydin@amazon.de> =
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
> the running transaction, not counting them as available when computing
> the per-profile available space, and recomputing it in
> btrfs_commit_device_sizes(), which runs after the commit roots have been
> switched.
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
> ---
> Changes in v2:
> - Make the reproducer a complete script that can be copied into a file
>   and run after setting DEV and MNT. It generates the seed tree itself
>   with a temporary Python file, as suggested by Filipe Manana.
> - Show the output of the script without the patch.

Thanks! That's much better.

Sashiko (our review AI) has some comments which seem valid on a quick glanc=
e:

https://sashiko.dev/#/patchset/20261216143519.2744134-1-uaydin%40amazon.de



> - No code changes.
>
> I'll write an fstests test case for this and send it separately.
>
> v1: https://lore.kernel.org/linux-btrfs/20261216130322.1542973-1-uaydin@a=
mazon.de/
>
>  fs/btrfs/volumes.c | 25 +++++++++++++++++++++----
>  fs/btrfs/volumes.h |  8 ++++++++
>  2 files changed, 29 insertions(+), 4 deletions(-)
>
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index e7d3f7dd18a67..a303125b83c09 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -3577,6 +3577,7 @@ int btrfs_remove_dev_extents(struct btrfs_trans_han=
dle *trans, struct btrfs_chun
>                         mutex_lock(&fs_info->chunk_mutex);
>                         btrfs_device_set_bytes_used(device,
>                                         device->bytes_used - dev_extent_l=
en);
> +                       device->pending_free_bytes +=3D dev_extent_len;
>                         atomic64_add(dev_extent_len, &fs_info->free_chunk=
_space);
>                         btrfs_clear_space_info_full(fs_info);
>
> @@ -5650,16 +5651,21 @@ static int alloc_virtual_chunk(struct btrfs_fs_in=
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
> +                * Device extents deleted in the running transaction can'=
t be
> +                * allocated before it commits, so don't count them as av=
ailable.
> +                */
> +               used =3D device->bytes_used + device->pending_free_bytes =
+
> +                      device->per_profile_allocated;
> +               if (device->total_bytes > used)
> +                       avail =3D device->total_bytes - used;
>                 else
>                         avail =3D 0;
>
> @@ -8773,6 +8779,7 @@ int btrfs_get_dev_stats(struct btrfs_fs_info *fs_in=
fo,
>  void btrfs_commit_device_sizes(struct btrfs_transaction *trans)
>  {
>         struct btrfs_device *curr, *next;
> +       bool freed =3D false;
>
>         ASSERT(trans->state =3D=3D TRANS_STATE_COMMIT_DOING, "state=3D%d"=
 , trans->state);
>
> @@ -8790,7 +8797,17 @@ void btrfs_commit_device_sizes(struct btrfs_transa=
ction *trans)
>                 list_del_init(&curr->post_commit_list);
>                 curr->commit_total_bytes =3D curr->disk_total_bytes;
>                 curr->commit_bytes_used =3D curr->bytes_used;
> +               /*
> +                * The commit roots have been switched, so the device ext=
ents
> +                * deleted in this transaction can now be allocated.
> +                */
> +               if (curr->pending_free_bytes) {
> +                       curr->pending_free_bytes =3D 0;
> +                       freed =3D true;
> +               }
>         }
> +       if (freed)
> +               btrfs_update_per_profile_avail(trans->fs_info);
>         mutex_unlock(&trans->fs_info->chunk_mutex);
>  }
>
> diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
> index 3ccb0e0a271e8..ca03999f92e59 100644
> --- a/fs/btrfs/volumes.h
> +++ b/fs/btrfs/volumes.h
> @@ -182,6 +182,14 @@ struct btrfs_device {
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
> +
>         /* Bio used for flushing device barriers */
>         struct bio flush_bio;
>         struct completion flush_wait;
>
> base-commit: e662aa1b78fdb0fe0e664dd1692c75f1525565e8
> --
> 2.50.1
>
>
