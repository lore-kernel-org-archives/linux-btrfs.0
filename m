Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664259;
	b=xTS66X3Q1qHqOa1rgfLwXfmCat5rpcHVFRHiWUDT7oQCu4jHgtewQB2+929MIywwcSVe
	 DAxjstIS60E3ipK3dAYSkU2a0Ru6meOLLZU59K2I+4zf2l41dv2mD7tdDnP2oKIgO00au
	 12faOhUnrGd+mewRRqwNdXZVy+ETqIkrFo8QnrFQcMZ4mv+mLjqC40ivN7wPCqu0aShdY
	 sQ+Uh3k934+/0YRhE/CntwR5uliHQSsnjqRCdIe6egkf7p53Bv5/zA963uhWnPtHwhCJw
	 TvbxTLtbvLKMENKipu4tmGYpPOTMQX/yba2On8UkVcupbw3Q8LbQf4FUkHdPBpmrOlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664259;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=u0tzDPsjbBiI6EyZHRu0aCDdNa7aggknHa6llQTbx4k=;
	b=qcT/RD8Oj48FsosCmmzFDK7Xv5ZnQ+8ueVDZw6zM1W4A0NC8XC/UJ3haPXNOLWJP5/5Y
	 u3mY2VenOp84V+1r6fZjvHccqGzWcVrJqlGZcRE+01+tGUva9h7nbU037SCmfVmuPmcB7
	 T51zBTzxYBu01zivRCspC0dQRMhRUNcYaitUknVa6iUp3ZaHQav3OEArHlFuXHAsmWRwf
	 YC0R8b+Jl00RyntCfqorVdybDWqsTbwSvFu+hyeeGwa1pflvi+U/SrxqmS+PpR8Y4Urae
	 66H+dTirCS0fv1qryWApzTILHTARg4pK5y9B9VJeOE6KqWL4JdGoHTuWChSxLoecqeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d98gW3Ts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF456606A321
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 17:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d98gW3Ts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518DC1F00A12
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 17:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664259;
	bh=u0tzDPsjbBiI6EyZHRu0aCDdNa7aggknHa6llQTbx4k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d98gW3TsKl0gFFvX+Dmb763uBMnjqojO5KAqwPIY0Cd6EHAp9b74/zFxUNMxcOFU8
	 5vVjrmV8PZZ8kfBLpniuKxe/qkFbe8Bj4EsG/nf+1AyZOAexRpyAzKn/fFD/FcZ5Qq
	 cWOIbc8dhU204jUfBP+miuM1Z0CVos69UbNwPTudlyfZ+SkQUFjflx+lIYT/gGt4qS
	 jqvx49lPdbPjS3O6hxs0D+OB9etZlHfy9NDzjSZEzy/AOLk3DASxp8qQycEczD3S4p
	 dbOPEVo/kgakEG7e0NL6FcKZf/REwHyTe3CxLGtCb5mfH16s7HvMgTcUHI1P+dY4gt
	 y0g9eIyXkz7Ag==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so6519321fa.0
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 09:24:19 -0800 (PST)
X-Gm-Message-State: AB4q+uFvBHCOq/TGmwgnMcTOhIq6grxpN+v8ROao4/j8Met0BJamCUiq
	7HPR0A2+RwRoofE+Tg8sM8k87Su9XA1fo/lE2rDI3GkkZGhvrImuply8WmWs7G1P66pOPCpoBRt
	TlUgm2TtoYkg3vNrgsUksDyQciSqxgIk=
X-Received: by 2002:a05:6512:4405:b0:5c3:98ac:32ab with SMTP id
 2adb3069b0e04-5c398ac3404mr1090774e87.33.1796664257749; Mon, 07 Dec 2026
 09:24:17 -0800 (PST)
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
Date: Mon, 7 Dec 2026 17:23:41 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4cm=i3C2YzJ+9xQb56ePKC4aDRnsnp0wkRp5G=ncoY7w@mail.gmail.com>
X-Gm-Features: Aa3M54qVGbQjXv5YVyZ1QgfJCL6BBrQfo0yhNGVDO3C8-C987UQekQP_yx6jxAM
Message-ID: <CAL3q7H4cm=i3C2YzJ+9xQb56ePKC4aDRnsnp0wkRp5G=ncoY7w@mail.gmail.com>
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

Why did you remove this part of the comment?

Nothing in the patch changes how last_em_start is used.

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
