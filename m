Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429954;
	b=RO8qbMrRhwiYM5mUN+tQwZ0U/kbtuozMX/U6+7uBgwg4Jc5Nx3xSoQyL9kxjZdGdfAaM
	 TGyCZCjzfR3kwouY9ewO2oKwlZSSv7SdlLu7zXoujDcQJJHdWPjKjejORJ0A4EaQ0Aos7
	 Ly5ACu50UNgdlYFYYvvcJx3zr/WB8LOnqg6/8ycMKC3nq29k+loU49aupHWdtAQdYOlbn
	 FiwWwAnpIN31ZSBCPAZOOqcYkBJ/mpIkLsKbnN67S7Ab4Z+VuMnJrJpfU3yd1o9LYPja2
	 mN4tDe4AJbtI1oTZOfMk0wW4q90W1aqxJqU4Qx9y52OEySOsdhRw3oP93gq4wt1eLXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429954;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TpjIkbfFZseUzE4RTE/sMnOXE8NQW8I0cdCIBQA2xm0=;
	b=jaZyZxnxWXYAT6nWLfSeWbFvucUMRoxdvVLMM26fX9nOPQNRfHmXri7U5sb6Y20Aq1+k
	 HtWIBErE5b38JCRsH+MWfS4vHVUvzXB8DF/8mnqxWcwafomXddlzVJY8SQDvOyMJJKWZ+
	 Yrw2LCCGP1ihQclf5NyAIwduerAjS2mcx3Ge6vpIVe7RNIpYCbcEGpTDm1Se/worHYQTg
	 DGxTDTrWD6VhxM5RiFgQODZQ0DepSdCcSr8F0spdfqZXbzDHHNYG0GSRL6I4ETSMczJLW
	 GtQC4bvrUFBeFLkMTTei0Jsb8yT3EL+Mz9A6T14JAHuLC/FU1TfaxtxRXpTSpHs7uBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jb2WPOc7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C63C60A6F5B
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 14:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jb2WPOc7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04B031F0156D
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 14:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429954;
	bh=TpjIkbfFZseUzE4RTE/sMnOXE8NQW8I0cdCIBQA2xm0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jb2WPOc7S+Te4urRevuGo9TMsrI/IQl71/raabTEyrBb6X69RXCEjC/YE7BeOUzxQ
	 w7woz6hPEMm8ShCg5RgEY6TByMSYllotpdHpS8PlN5dTSGPp+dFGRF0yZ5YFdfy+ep
	 Hbu5I5H0YWARfDKBL1ZSZ7l6zze8D5Tsa7wLxVIWHNduw2nhvrV9Ux86rPnTGqRxtZ
	 LatjLJqQKM+bPdQncvXWk3uFaOBUmwhbOVuwH6jceh/i4PDA2/YdQvlqDyZwCSA0Gq
	 tJrCe/D24gnHOGkj7sfrWTyRtJjyR3wKiGY2ICWZPdwndUahJF541HiRbkOOuFYLIS
	 cfbJa3CKQjIeg==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3aff917a861so17404091fa.2
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 06:05:53 -0800 (PST)
X-Gm-Message-State: AB4q+uFJXFuQ9HJBA26oHMJkzNPfOHt7Nwb05+GZLLIymbfvS0SEj6AH
	ZEMfZ2+0NHagcL0iz2dKwPjC13l6ebQrTpAwgJ7Ol+g3YbAaafSuhQDCoirwOrv0qO4XLBMvtaH
	ApczxFJ6N+xY/HFuh6ToBOKqxqXBO0ls=
X-Received: by 2002:a05:651c:a1a9:b0:3b0:1d19:699a with SMTP id
 38308e7fff4ca-3b9c99e156fmr8989091fa.21.1797429952388; Wed, 16 Dec 2026
 06:05:52 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216130322.1542973-1-uaydin@amazon.de>
In-Reply-To: <20261216130322.1542973-1-uaydin@amazon.de>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 16 Dec 2026 14:05:15 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4mCu1bBoe7D04apPHVRmX13UMCCaDDsao29MPSEotTGg@mail.gmail.com>
X-Gm-Features: Aa3M54pTWKYMUeft38E0wQjbjk-Cm9myZIvXfiRr0WTRHiin5amdDmCoBTkUN6s
Message-ID: <CAL3q7H4mCu1bBoe7D04apPHVRmX13UMCCaDDsao29MPSEotTGg@mail.gmail.com>
Subject: Re: [PATCH] btrfs: don't let metadata overcommit use uncommitted
 freed dev extents
To: Umut Ulas Aydin <uaydin@amazon.de>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Chris Mason <mason@kernel.org>, Filipe Manana <fdmanana@suse.com>, Qu Wenruo <wqu@suse.com>, 
	Qu Wenruo <quwenruo.btrfs@gmx.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:03=E2=80=AFPM Umut Ulas Aydin <uaydin@amazon.de> =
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
> Reproducer, as root, on a 4 GiB image file:
>
>   # Seed tree: 20000 files, 70% of them smaller than 3000 bytes, the
>   # rest 4K to 160K. Metadata is 39 MiB used of 64 MiB after mkfs.
>   mkfs.btrfs -f -m single --rootdir $SEED $IMG
>   mount -o noatime $(losetup -f --show $IMG) $MNT
>   # Repeat until the transaction aborts (5 rounds at most):
>   avail=3D$(df -B1 --output=3Davail $MNT | tail -1)
>   fallocate -l $((avail - 128 * 1024 * 1024)) $MNT/fill
>   dd if=3D/dev/urandom of=3D$MNT/fill2 bs=3D1M count=3D512
>   rm -f $MNT/fill $MNT/fill2; sync; sleep 15
>   fio --name=3Df --directory=3D$MNT --rw=3Drandwrite --bs=3D4k --size=3D1=
28M \
>       --fsync=3D1 --runtime=3D15 --time_based

So when adding a reproducer to a changelog, please make it more friendly.

Example:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3D016bbc403305b3d5d61e5a1b543bd69dc7c813c3

See, there you have a full reproducer that can be copy pasted into a
file, and then you just change a couple of variables at the top, and
ready to run...

When I look at this, I have no idea what $SEED, $IMG, $MNT, etc., are
supposed to be or how I should run it...
More comments below.

>
> On 7.3.5 kernels with an 8 GiB gp3 EBS volume, the transaction aborted
> on all 8 filesystems tried (4 on x86_64, 4 on arm64), within 3 rounds.
> With this patch none of the 8 aborted in 5 rounds, and the metadata
> space_info got a new 256 MiB block group instead.
>
> Signed-off-by: Umut Ulas Aydin <uaydin@amazon.de>
> ---
> Notes:
> - The seed tree for the reproducer, generated with a fixed seed:
>
>   import os, random, sys
>   root =3D sys.argv[1]
>   rnd =3D random.Random(1)
>   text =3D b"".join(b"line %d of some compressible text\n" % i for i in r=
ange(4096))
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

Placing this under --- loses important information about how to
reproduce the issue...

My suggestion:

Place this in the bash script.
The bash script should create a Python file with this code under /tmp,
run it to generate $SEED, and then delete the Python file.

Like this we get a clear and concise reproducer that anyone can copy
from the changelog into a local file, change a couple of variables,
and it's ready to run...

Also, having a reproducer in a changelog is great, but it won't
prevent a regression... unless someone runs it regularly...
Would you consider making a test case for fstests? That's the test
suite we all use frequently (daily) to test btrfs (and other
filesystems).

The change itself, the code looks good to me, no objections there.

Thanks.


>
> - With an image made the same way from a copy of /usr and /etc, the
>   stock module aborted on 21 of 24 filesystems and this patch on 0 of 24.
> - Tested on 7.3.5. The patch applies to for-next and builds there; I did
>   not run the reproducer on a for-next kernel.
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
