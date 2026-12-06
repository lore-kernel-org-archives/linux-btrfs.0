Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796589190;
	b=m2jccqdIPKjczkyyHGL9Q6/eNd3lr7i5pOt0+hREbPhs/4HlPEHvUQhjGdDhRwHB2da+
	 Wjik8wGS4IbxwBWG02UrnXP2MaBc3omcMo5gRoCVBt3A9Mt9fYvztXHoWhrZbctZ4apjd
	 8UrJBvVHudxCrxuUMj/0pJmcgfrOGoxxt/B+S+kcPuROuaZV9H8X1RnSL0XcviZF8jQTc
	 0u4/lvFp/S0DvFKsucJGgGa2vYYHZM2w91pVVrkxZAxmQU7k99nEaKmZm1UZk9b+ie16v
	 0vNnrxSKYGlHvKr43KAFHAwJW0c0WMsISjTOBE5A3zj5/yxA+9rkLiJ438tRxPDJ1+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796589190;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=75tr63T+j0OyiiqrpiGl2GSDVDYRnllewmQ1v7pgUMk=;
	b=2C8v1+/78G1SZ69awY5BXNEZRdPVmp5FcJ7hlzbSOmX4G9E6sBnaggLj4tVfQzPJq/0z
	 ao0BPBDsPwRo1gRnqAUvXDMiAtKsCkzcwzT2nVbDzWnDbdjpYo3A9pw21vRjXR4vnO0Wd
	 VH64WWgYkHAIaGaA7QyXqv7bdfat+gNKp1gl2jj0dVcDlQa26wCnbIDhv7NF3dNIaNmTF
	 wVkrvT7mzoJKAC2JPaQhZmXgEdLsVBvlBjGmvChDhHskKszAOpCfoP9/DqLGuETYZUqTl
	 nIQENMUvTsqWmTOVjJ7UXszplZtuCZELySZFNU31FnzvNYfKn9SveBQhaxnxTesGmmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcgYabVp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5D9606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcgYabVp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 754C41F0092B
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 20:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796589189;
	bh=75tr63T+j0OyiiqrpiGl2GSDVDYRnllewmQ1v7pgUMk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mcgYabVpK8PULeJULcxvW0Txpovlrf4Nv1WbC/SGtosAGfuiq3gAyyHrtbxy2CTzA
	 UQgcAlC6n+uWNJiqqeW4j2nTdKahZeZec/HxYK/koRvAshW351jRjsYpxc1A1cMCSg
	 bH2iuv1kNzgA4YYiBGPoK1jCBvLLHamUMUu2Grd1cISGd22Y2JFjmtCsTd2/AMrujY
	 mWojiN7zhsCEQ11Y2z0dqKhb12kAaqcTD2vBJoEhrpe0jPpKVrnOnIn/L2VOdLrDlL
	 Pv65TgC8kf0gqgARSy+hv28wZ/VdzVbIMJ/NuYxUnSczw58GJKC2f6kDpQ5SiG1FjP
	 Xo610UEyv6aqw==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b00e7fa033so13756441fa.2
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 12:33:09 -0800 (PST)
X-Gm-Message-State: AB4q+uEDb/J0r4b7pUMAlCxpfL8WlNug2UqEi20yaISAqisukdabb40E
	hz9bdnfhLxnhUUIHarucakc7Yq1+8h5BdpNUotex+hwbo3wDhC3wGU3CxiRUYSo1bSPPOmizOmH
	iZuLIlsw6pFrrkDqFqgHg/+bSv9fzqNQ=
X-Received: by 2002:a05:6512:2241:b0:5c1:57dd:513e with SMTP id
 2adb3069b0e04-5c3861b513emr2204838e87.42.1796589187848; Sun, 06 Dec 2026
 12:33:07 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <91fe909d4e6f39e0c0dec57480e7b79c746290c0.1796427372.git.wqu@suse.com>
In-Reply-To: <91fe909d4e6f39e0c0dec57480e7b79c746290c0.1796427372.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 6 Dec 2026 20:32:31 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5GhxKYSvfDqB19S_YwBNLnRe63bD6NkZnxKm+GT3VrpA@mail.gmail.com>
X-Gm-Features: Aa3M54ruJHMz9Mnn-MwPOs7kUNadJBIwsL2FfnUxjaXL_7KS8-ERrLBac2nrvY4
Message-ID: <CAL3q7H5GhxKYSvfDqB19S_YwBNLnRe63bD6NkZnxKm+GT3VrpA@mail.gmail.com>
Subject: Re: [PATCH v3] btrfs: avoid memory allocation in split_item()
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:37=E2=80=AFPM Qu Wenruo <wqu@suse.com> wrote:
>
> split_item() allocates a temporary buffer, as large as the item being
> split (up to almost a node size), only to rotate the data of the two part=
s
> of the item.
>
> That allocation has proved to fail more common than one would assume.
> Before commit b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree
> split_item()"), the allocation can fail due to high order allocation for
> 64K node size.
>
> Even after that commit, it can fail due to pending fatal signals, and
> that only got fixed by recent patch "btrfs: add __GFP_NOFAIL to the
> kvmalloc in split_item". But that still relies on __GFP_NOFAIL, which
> can introduce latency spike if memory pressure is high.
>
> Avoid the memory allocation completely by doing a block-by-block
> rotation, so that we only need on 64 bytes on-stack buffers without alloc=
ating
> extra memory.
>
> This is a rotation of two adjacent ranges of different sizes, which can b=
e
> done in place by repeatedly swapping two equal-length ranges:
>
>  - If |A| <=3D |B|, split B into [B1][B2] with |B1| =3D=3D |A|, swap A an=
d B1,
>    then rotate the remaining [A][B2].
>
>  - If |A| > |B|, split A into [A1][A2] with |A1| =3D=3D |B|, swap A1 and =
B,
>    then rotate the remaining [A2][A1].
>
> The new helper memrotate_extent_buffer() will handle such rotation.
>
> Since this is a typical more-IO-for-less-memory trade-off, the runtime is
> affected, but not huge.
>
> The workload is:
>
> - Create a bunch of 64K extents
>   Done by direct IO, with data checksum.
>
> - Punch 64K holes for some of the above 64K extents, in random order
>   This part will trigger split_item(), and use bpftrace to measure the
>   runtime. Two patterns are tested:
>
>   * dense:  1GiB file, a random half of the extents are punched
>             (around 4K split_item() calls, mostly on small items)
>   * sparse: 4GiB file, 1 of every 32 extents is punched
>             (around 2K split_item() calls, mostly on large items)
>
> The unit is micro seconds, average runtime of one split_item() call.
>
>                                  baseline            patched
> dense  x86_64 (4K ps 4K bs)      1.14                2.17
> sparse x86_64 (4K ps 4K bs)      2.23                5.75
>
> dense  arm64 (64K ps 4K bs)      1.86                1.96
> sparse arm64 (64K ps 4K bs)      3.05                3.98
>
> The cost is there, but still not reaching 10us, thus it shouldn't
> really be observable.
>
> Furthermore, considering that the runtime of split_item() is also
> depending on the kvmalloc(), the new method should be more
> deterministic when the system is under high memory pressure.
>
> Thus I still believe the trade-off is acceptable.
>
> Signed-off-by: Qu Wenruo <wqu@suse.com>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Looks good, thanks.



> ---
> Changelog:
> v3:
> - Use one single 64 bytes buffer instead of two
>   Almost all bytes swapping code use only one buffer, this also enlarge
>   the cover for tiny left/right optimization.
>
>   This also means an update to the benchmark, which makes the patched
>   version even better.
>
> - Move the buf declaration closer to where it is utilized
>   To avoid the 64*2 on-stack memory for memswap_extent_buffer() branch.
>
> - Update the comment on the kvmalloc() failure case
>   It won't fail now, but at the cost of high latency if memory pressure
>   is high.
>
> - Update the comment on the performance when memory pressure is high
>
> v2:
> - Drop the swap_bytes() call
>   That call is not really optimizaed, and shouldn't really be utilized
>   as a generic call.
>
> - Drop direct (eb->addr) checks
>   The later extent buffer accessors all have such check already.
>
> - Add tiny left/right optimization
>   So if either left/right part is very tiny (smaller than 32 bytes), it
>   would be better to do read, memmove, then write, other than doing
>   small swaps again and again.
>
> - Update the benchmark result
>   I incorrectly compared the worst case against the best baseline for
>   x86_64.
>   Now attach the result for all combinations.
> ---
>  fs/btrfs/ctree.c | 121 ++++++++++++++++++++++++++++++++++++++++-------
>  1 file changed, 103 insertions(+), 18 deletions(-)
>
> diff --git a/fs/btrfs/ctree.c b/fs/btrfs/ctree.c
> index b05fc297ebea..ee9be6964a89 100644
> --- a/fs/btrfs/ctree.c
> +++ b/fs/btrfs/ctree.c
> @@ -3918,6 +3918,91 @@ static noinline int setup_leaf_for_split(struct bt=
rfs_trans_handle *trans,
>         return ret;
>  }
>
> +#define MEMSWAP_CHUNK  (64)
> +
> +static void memswap_extent_buffer(struct extent_buffer *eb,
> +                                 unsigned long a_offset, unsigned long b=
_offset,
> +                                 unsigned long len)
> +{
> +
> +       while (len) {
> +               u8 buf[MEMSWAP_CHUNK];
> +               const unsigned long cur =3D min_t(unsigned long, len,
> +                                               MEMSWAP_CHUNK);
> +
> +               read_extent_buffer(eb, buf, a_offset, cur);
> +               memcpy_extent_buffer(eb, a_offset, b_offset, cur);
> +               write_extent_buffer(eb, buf, b_offset, cur);
> +               a_offset +=3D cur;
> +               b_offset +=3D cur;
> +               len -=3D cur;
> +       }
> +}
> +
> +/*
> + * memrotate_extent_buffer - swap two adjacent ranges of an extent buffe=
r
> + *
> + * @eb: extent buffer containing both ranges
> + * @offset: offset inside @eb of the first range
> + * @left: length of the first range, A
> + * @right: length of the second range, B, which immediately follows A
> + *
> + * Change the layout of [@offset, @offset + @left + @right) from [A][B] =
to
> + * [B][A] in place.
> + *
> + * If @left <=3D @right, split B into [B1][B2] where |B1| =3D=3D |A|:
> + *
> + *   [ A ][ B1 ][ B2 ]   swap A and B1
> + *   [ B1 ][ A ][ B2 ]   B1 is final, rotate the remaining [A][B2]
> + *
> + * If @left > @right, split A into [A1][A2] where |A1| =3D=3D |B|:
> + *
> + *   [ A1 ][ A2 ][ B ]   swap A1 and B
> + *   [ B ][ A2 ][ A1 ]   B is final, rotate the remaining [A2][A1]
> + */
> +static void memrotate_extent_buffer(struct extent_buffer *eb,
> +                                   u32 offset, u32 left,
> +                                   u32 right)
> +{
> +       /* The whole range must be inside @eb, u64 so the sum can't overf=
low. */
> +       ASSERT((u64)offset + left + right <=3D eb->len,
> +              "offset=3D%u left=3D%u right=3D%u eb->len=3D%u",
> +              offset, left, right, eb->len);
> +
> +       while (left && right) {
> +               /*
> +                * Tiny left part optimization. Read out the buffer and m=
emmove()
> +                * the remaining. This has way less extent buffer helpers=
 calls.
> +                */
> +               if (left <=3D MEMSWAP_CHUNK) {
> +                       u8 buf[MEMSWAP_CHUNK];
> +
> +                       read_extent_buffer(eb, buf, offset, left);
> +                       memmove_extent_buffer(eb, offset, offset + left, =
right);
> +                       write_extent_buffer(eb, buf, offset + right, left=
);
> +                       return;
> +               }
> +               /* The same optimization for tiny right part. */
> +               if (right <=3D MEMSWAP_CHUNK) {
> +                       u8 buf[MEMSWAP_CHUNK];
> +
> +                       read_extent_buffer(eb, buf, offset + left, right)=
;
> +                       memmove_extent_buffer(eb, offset + right, offset,=
 left);
> +                       write_extent_buffer(eb, buf, offset, right);
> +                       return;
> +               }
> +               if (left <=3D right) {
> +                       memswap_extent_buffer(eb, offset, offset + left, =
left);
> +                       offset +=3D left;
> +                       right -=3D left;
> +               } else {
> +                       memswap_extent_buffer(eb, offset, offset + left, =
right);
> +                       offset +=3D right;
> +                       left -=3D right;
> +               }
> +       }
> +}
> +
>  static noinline int split_item(struct btrfs_trans_handle *trans,
>                                struct btrfs_path *path,
>                                const struct btrfs_key *new_key,
> @@ -3925,7 +4010,6 @@ static noinline int split_item(struct btrfs_trans_h=
andle *trans,
>  {
>         struct extent_buffer *leaf;
>         int orig_slot, slot;
> -       char *buf;
>         u32 nritems;
>         u32 item_size;
>         u32 orig_offset;
> @@ -3943,13 +4027,6 @@ static noinline int split_item(struct btrfs_trans_=
handle *trans,
>         orig_offset =3D btrfs_item_offset(leaf, path->slots[0]);
>         item_size =3D btrfs_item_size(leaf, path->slots[0]);
>
> -       buf =3D kvmalloc(item_size, GFP_NOFS | __GFP_NOFAIL);
> -       if (!buf)
> -               return -ENOMEM;
> -
> -       read_extent_buffer(leaf, buf, btrfs_item_ptr_offset(leaf,
> -                           path->slots[0]), item_size);
> -
>         slot =3D path->slots[0] + 1;
>         nritems =3D btrfs_header_nritems(leaf);
>         if (slot !=3D nritems) {
> @@ -3969,19 +4046,27 @@ static noinline int split_item(struct btrfs_trans=
_handle *trans,
>
>         btrfs_set_header_nritems(leaf, nritems + 1);
>
> -       /* write the data for the start of the original item */
> -       write_extent_buffer(leaf, buf,
> -                           btrfs_item_ptr_offset(leaf, path->slots[0]),
> -                           split_offset);
> -
> -       /* write the data for the new item */
> -       write_extent_buffer(leaf, buf + split_offset,
> -                           btrfs_item_ptr_offset(leaf, slot),
> -                           item_size - split_offset);
> +       /*
> +        * Old leaf, Item X owns both parts:
> +        *
> +        *    |Item X|                       |++++++++|******************=
|
> +        *       |                           ^
> +        *       '---------------------------'
> +        *
> +        * New leaf, Item X points to part "++", the new Item X + 1 part =
"**"
> +        *
> +        *    |Item X|Item X + 1|            |******************|++++++++=
|
> +        *       |         |                 ^                  ^
> +        *       |         '-----------------'                  |
> +        *       '----------------------------------------------'
> +        *
> +        * So we need to rotate the two parts inside the eb.
> +        */
> +       memrotate_extent_buffer(leaf, btrfs_item_ptr_offset(leaf, slot),
> +                               split_offset, item_size - split_offset);
>         btrfs_mark_buffer_dirty(trans, leaf);
>
>         BUG_ON(btrfs_leaf_free_space(leaf) < 0);
> -       kvfree(buf);
>         return 0;
>  }
>
> --
> 2.56.1
>
>
