Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664034;
	b=wS9451k06THjRptniiIg2t0djYzGr/4Zscz6ZDZOyxGcc7ieDgVha+yTFXdMNNxRGkJZ
	 s6675aRB0AOKnj28/jfuR4iQ5Q5nM7OjnQ0S1WqqJA6DTyRSDL8l0Le2jbvKsl7mw/bQ8
	 TJZ7YkpUGOOkYvvDqll5e65M/yhkQi5cGA13iVuvJncfDgaTGgPWZEeLdTrUqbeIJyaS8
	 j3RJJKSuhqdkkX526Ij/wiP4Fo7RZ9tIrO5ZFdIwt6hYrWFHXNKfCEepvBx8QPk7pk03k
	 jTXZFlha+jCq/sbL9L8jbiVMetCdcgFab4C72rf0NzAgB9K1VW0sfpDjoySSKUTa9nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664034;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sfRFtt0WUVwrgba4sCQS68H/HftmDnC2XpKtrJumJyM=;
	b=JP44A4ZQS/1MzlCZVY9NWwq3oUN1QtPKoXI+9X0/OOpMQ1vhBoL/9Xq6HP2ZrWYdmn3x
	 Q4uQa2ijzv8ZfCRevbr9q8HADx/kPLL6mqkkZ1X61IEZUWuGb404R7ljm2J1tN2M/1/AS
	 MhgRO32VOyMraXYQ+1d4M5YIU32d3cguoIFfApG6gh/DpjkJjj0RULRAX/8VYB0hZGdve
	 AqvPWFCPXwIINaMpjntVyfUlWVQq/4tfxptuo17/7cMJlUY8ivxDDC3S1XDgfKq94OsFJ
	 yQjCJNyt1hVR8MYzZhWREgj1RrSFojGujD+vkl9zPFRZdBkL0gdslSTV+Uv+1BuerIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jl++e+gZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF20606A33F
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 17:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jl++e+gZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23A31F00A12
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 17:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664034;
	bh=sfRFtt0WUVwrgba4sCQS68H/HftmDnC2XpKtrJumJyM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jl++e+gZsfo86XXYn7ZrfSY/WldsOAcCnK4UfB8Dx6EGUtcJpHEL/p6j3LcMXQaaC
	 kdJ5TN5h1PPBl1AE6wb/3VkbKERJEzSPXe3gEWh+3ik0evhiiqwbjJBh9S/6GBUZQO
	 2QLudSlA6QMPIQ6Fjv9laJ7/qqgzvYpfHSVAdjS7AEzfibcmi70JDfasaatkmREpUG
	 26eQj98Hewr/8if+GEm7m/82473+G1aEcb8nbGEkawGlsmBbi2BorKfb9OnH6LxIK/
	 j3qu/DocX9ryHoWGlul3+6sGelJSKOMIhutPg83+MmehsmkF43O6G9xSjo06IhiTLv
	 g2cczFEtbeCWA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso95677e87.0
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 09:20:33 -0800 (PST)
X-Gm-Message-State: AB4q+uHlWGKYiPKQtlnsa1biMj4TB+d7ZXJLyWiNmGm3q2BMPTybKvci
	UZJ80V63PaNHGSO7Bl8cVp3qsAjWuZi3bF7Qij7Vrd/5JDWYfS0E12SkqGRPjK/jCoGQNc+vCsy
	lBwTe4BHn2b40pJSekFmz1Mr/Bc72F6A=
X-Received: by 2002:a05:6512:3d9f:b0:5bf:a209:f81f with SMTP id
 2adb3069b0e04-5c386182f4cmr2453386e87.37.1796664032230; Mon, 07 Dec 2026
 09:20:32 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207162756.2533351-1-vlad.wing@gmail.com>
In-Reply-To: <20261207162756.2533351-1-vlad.wing@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Mon, 7 Dec 2026 17:19:55 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4Q0987MivjEtdBWh+R9BxMVc6jZJtFcuW4UB+9LnRWBw@mail.gmail.com>
X-Gm-Features: Aa3M54rChk-ZymsqwftRltd7CGFrGjW-6zsiXr2hghch6hpqmpW02Ihd1qD87vQ
Message-ID: <CAL3q7H4Q0987MivjEtdBWh+R9BxMVc6jZJtFcuW4UB+9LnRWBw@mail.gmail.com>
Subject: Re: [PATCH] btrfs: pass the extent map to btrfs_submit_compressed_read()
To: Vlad Poenaru <vlad.wing@gmail.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Filipe Manana <fdmanana@suse.com>, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:28=E2=80=AFPM Vlad Poenaru <vlad.wing@gmail.com> w=
rote:
>
> btrfs_submit_compressed_read() looks up the extent map of the bio's
> file offset again to find the start of the compressed extent, and ends
> the bio with an I/O error, without a message, when it finds none.
> Nothing keeps the map in the inode's extent map tree after
> btrfs_do_readpage() added the blocks to the bio, and the extent map
> shrinker or the release of a clean folio can drop it before the bio is
> submitted.
>
> Readahead failures are retried and go unnoticed, but a failed
> btrfs_read_folio() returns -EIO to read(), and to write() or
> copy_file_range() when the write needs to read a partial block first.
> With compress-force on a 64K page system under memory pressure,
> stress-ng's hdd, seek and copy-file stressors hit this.
>
> Keep a reference to the compressed extent map in struct btrfs_bio_ctrl
> and pass it to btrfs_submit_compressed_read() instead of looking it up
> again. Submit the bio whenever that map changes, since a map dropped
> and read again keeps its start and the last_em_start check misses it.
>
> Fixes: ac325fc2aad5 ("btrfs: do not hold the extent lock for entire read"=
)
> Fixes: 956a17d9d050 ("btrfs: add a shrinker for extent maps")
> Cc: stable@vger.kernel.org # 6.12+
> Signed-off-by: Vlad Poenaru <vlad.wing@gmail.com>
> ---
> Tested on arm64 (64K pages) in a VM with a loop btrfs mounted
> compress-force=3Dzstd and the stress-ng hdd, seek, revio, copy-file and
> readahead stressors: most 20-minute runs failed without the fix, and
> every run passed with the same change applied to a 7.1 kernel.
> ---
>  fs/btrfs/compression.c | 17 +++++------------
>  fs/btrfs/compression.h |  3 ++-
>  fs/btrfs/extent_io.c   | 27 ++++++++++++++++++++++-----
>  3 files changed, 29 insertions(+), 18 deletions(-)
>
> diff --git a/fs/btrfs/compression.c b/fs/btrfs/compression.c
> index b12b7f1b31fdfa..fceb553de3690a 100644
> --- a/fs/btrfs/compression.c
> +++ b/fs/btrfs/compression.c
> @@ -518,12 +518,14 @@ static noinline int add_ra_bio_folios(struct inode =
*inode, u64 compressed_end,
>   *
>   * After the compressed pages are read, we copy the bytes into the
>   * bio we were passed and then call the bio end_io calls
> + *
> + * @em is the extent map of the compressed extent that @bbio reads. The =
caller
> + * holds a reference to it until this returns.
>   */
> -void btrfs_submit_compressed_read(struct btrfs_bio *bbio)
> +void btrfs_submit_compressed_read(struct btrfs_bio *bbio, struct extent_=
map *em)

This can be made const.

The patch looks good to me.
If no one else has any review points (and Sashiko too), I'll push it
to for-next after finishing fstests (and making the argument const).

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

>  {
>         struct btrfs_inode *inode =3D bbio->inode;
>         struct btrfs_fs_info *fs_info =3D inode->root->fs_info;
> -       struct extent_map_tree *em_tree =3D &inode->extent_tree;
>         struct compressed_bio *cb;
>         unsigned int compressed_len;
>         const u32 min_folio_size =3D btrfs_min_folio_size(fs_info);
> @@ -531,7 +533,6 @@ void btrfs_submit_compressed_read(struct btrfs_bio *b=
bio)
>         gfp_t gfp;
>         u64 em_len;
>         u64 em_start;
> -       struct extent_map *em;
>         unsigned long pflags;
>         int memstall =3D 0;
>         int ret;
> @@ -547,16 +548,10 @@ void btrfs_submit_compressed_read(struct btrfs_bio =
*bbio)
>         else
>                 gfp =3D GFP_NOFS;
>
> -       /* we need the actual starting offset of this extent in the file =
*/
> -       read_lock(&em_tree->lock);
> -       em =3D btrfs_lookup_extent_mapping(em_tree, file_offset, fs_info-=
>sectorsize);
> -       read_unlock(&em_tree->lock);
> -       if (!em) {
> +       if (WARN_ON_ONCE(!em || !btrfs_extent_map_is_compressed(em))) {
>                 ret =3D -EIO;
>                 goto out;
>         }
> -
> -       ASSERT(btrfs_extent_map_is_compressed(em));
>         compressed_len =3D em->disk_num_bytes;
>
>         cb =3D alloc_compressed_bio(inode, file_offset, REQ_OP_READ,
> @@ -571,8 +566,6 @@ void btrfs_submit_compressed_read(struct btrfs_bio *b=
bio)
>         cb->orig_bbio =3D bbio;
>         cb->bbio.csum_search_commit_root =3D bbio->csum_search_commit_roo=
t;
>
> -       btrfs_free_extent_map(em);
> -
>         for (int i =3D 0; i * min_folio_size < compressed_len; i++) {
>                 struct folio *folio;
>                 u32 cur_len =3D min(compressed_len - i * min_folio_size, =
min_folio_size);
> diff --git a/fs/btrfs/compression.h b/fs/btrfs/compression.h
> index 1022dc53ec51ea..6ccbcfaf3280e9 100644
> --- a/fs/btrfs/compression.h
> +++ b/fs/btrfs/compression.h
> @@ -20,6 +20,7 @@ struct address_space;
>  struct inode;
>  struct btrfs_inode;
>  struct btrfs_ordered_extent;
> +struct extent_map;
>
>  /*
>   * We want to make sure that amount of RAM required to uncompress an ext=
ent is
> @@ -94,7 +95,7 @@ struct compressed_bio *btrfs_alloc_compressed_write(str=
uct btrfs_inode *inode,
>                                                     u64 start, u64 len);
>  void btrfs_submit_compressed_write(struct btrfs_ordered_extent *ordered,
>                                    struct compressed_bio *cb);
> -void btrfs_submit_compressed_read(struct btrfs_bio *bbio);
> +void btrfs_submit_compressed_read(struct btrfs_bio *bbio, struct extent_=
map *em);
>
>  int btrfs_compress_str2level(unsigned int type, const char *str, int *le=
vel_ret);
>
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index d92dee95b290f5..b369216675fa60 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -148,10 +148,11 @@ struct btrfs_bio_ctrl {
>          *
>          * So here we need to do extra checks to only merge reads that ar=
e
>          * covered by the same extent map.
> -        * Just extent_map::start will be enough, as they are unique
> -        * inside the same inode.
>          */
>         u64 last_em_start;
> +
> +       /* Referenced extent map of the last compressed range added to a =
bio. */
> +       struct extent_map *compressed_em;
>  };
>
>  /*
> @@ -188,7 +189,7 @@ static void submit_one_bio(struct btrfs_bio_ctrl *bio=
_ctrl)
>
>         if (btrfs_op(&bbio->bio) =3D=3D BTRFS_MAP_READ &&
>             bio_ctrl->compress_type !=3D BTRFS_COMPRESS_NONE)
> -               btrfs_submit_compressed_read(bbio);
> +               btrfs_submit_compressed_read(bbio, bio_ctrl->compressed_e=
m);
>         else
>                 btrfs_submit_bbio(bbio, 0);
>
> @@ -1160,17 +1161,17 @@ static int btrfs_do_readpage(struct folio *folio,=
 struct extent_map **em_cached,
>                 bio_ctrl->last_em_start =3D em->start;
>
>                 em_gen =3D em->generation;
> -               btrfs_free_extent_map(em);
> -               em =3D NULL;
>
>                 /* we've found a hole, just zero and go on */
>                 if (block_start =3D=3D EXTENT_MAP_HOLE) {
> +                       btrfs_free_extent_map(em);
>                         folio_zero_range(folio, pg_offset, blocksize);
>                         end_folio_read(vi, folio, true, cur, blocksize);
>                         continue;
>                 }
>                 /* the get_extent function already copied into the folio =
*/
>                 if (block_start =3D=3D EXTENT_MAP_INLINE) {
> +                       btrfs_free_extent_map(em);
>                         end_folio_read(vi, folio, true, cur, blocksize);
>                         continue;
>                 }
> @@ -1182,6 +1183,20 @@ static int btrfs_do_readpage(struct folio *folio, =
struct extent_map **em_cached,
>
>                 if (force_bio_submit)
>                         submit_one_bio(bio_ctrl);
> +
> +               /*
> +                * A compressed bio must read a single extent map. A map =
read
> +                * again after being dropped keeps its start, so compare =
the map.
> +                */
> +               if (compress_type !=3D BTRFS_COMPRESS_NONE &&
> +                   bio_ctrl->compressed_em !=3D em) {
> +                       submit_one_bio(bio_ctrl);
> +                       btrfs_free_extent_map(bio_ctrl->compressed_em);
> +                       refcount_inc(&em->refs);
> +                       bio_ctrl->compressed_em =3D em;
> +               }
> +               btrfs_free_extent_map(em);
> +               em =3D NULL;
>                 ret =3D submit_one_block(bio_ctrl, disk_bytenr, folio, pg=
_offset, em_gen);
>                 /* Read submission should not fail. */
>                 ASSERT(ret =3D=3D 0);
> @@ -1412,6 +1427,7 @@ int btrfs_read_folio(struct file *file, struct foli=
o *folio)
>          * bio to do the cleanup.
>          */
>         submit_one_bio(&bio_ctrl);
> +       btrfs_free_extent_map(bio_ctrl.compressed_em);
>         return ret;
>  }
>
> @@ -3012,6 +3028,7 @@ void btrfs_readahead(struct readahead_control *rac)
>         if (em_cached)
>                 btrfs_free_extent_map(em_cached);
>         submit_one_bio(&bio_ctrl);
> +       btrfs_free_extent_map(bio_ctrl.compressed_em);
>  }
>
>  /*
> --
> 2.53.1-Meta
>
>
