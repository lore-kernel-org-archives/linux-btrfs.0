Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379825;
	b=fDgaege8C6c9soP1ColZEHU054FinEiDFksEWuaffwh7aaHR1dZOBr1V8zSGPRY3kj67
	 LeljALVpr6tbYSjzMnIoAgDGlb/sAIi9BozQ6ppFX79vQSROyEj7rTFxCqNNhl5uhH3FU
	 nFW6jFVA0b9nU0OYxIiMbSjQIMiXCk2RNpjvh5yzmoOd4fOPLSzWY3N+AII5vnpuYnMEv
	 yay28TvGJI2ZfBrqxAmgOf2ac7xnxadRgXAdVDxhNHHyVES6c0rcRccYv66hawIwWvGg7
	 lfSvA+Ut+UWEJPfjMwMiKZMw2rHWq/HziKwS2hYroUiLJ1K3sgnyfnyUKdVcZPRv58w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379825;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nMp/NSrQieu/FP/9PJnijtsOj38e4v4kLwFTbzvuRgQ=;
	b=oNPhXj9FFVySdRXMXqiFHEDQ0pzA3IM62tJ5etpZKh3Bkp2mmSy7wxVDtOzyujeUzbHO
	 cneG7gqXuxlHChLEczl8DlvyV9kIdCbs+BR3EtgpxvQmo1rNwayGylj1Omo2l2eJcD5nE
	 leVxABWrV1RF4QEGZozrY+3UOj+nZNfqCJw85HT8pE6WkaavJbM2e1MYDDRl+OjqYdAXC
	 uZfDRBuN4Ef9tEFrqRl/Qg87HIZ+CLI+COMJyH6mB7ixII/eTWvv8o0xO5fB36zV1kzE8
	 I958iV8Y1UJNz65VfFLc6vE5/SJa+79/KQKGd+47JS9NaAohSf/41zQVwNcpx/w3mwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/MjKx6t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9973D606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 10:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/MjKx6t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70CBE1F000CE
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 10:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796379825;
	bh=nMp/NSrQieu/FP/9PJnijtsOj38e4v4kLwFTbzvuRgQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=H/MjKx6tyuVSKaNu1Vvpm7AraVmyw3V94LTxbSf5gEN5PnZmASOvQ+7H8wrVBeRHN
	 HPADgD+4KChr5sdZNDswkOmLDsiSVEHi8tJd5MwOfQTgdstrue5sfgp+nq1klL3/Vn
	 qxRfx61j3ovBKCkgLerKpmCA+7ww2+S8+uXrgGnwsia00u+UOwQe+TVCPJMBlftsft
	 lZI4c0bhtbScT0nrVdYDmx0pFZNa+x+fzb2l2+2mUSxi9Ivki9xOaZusJnumxSwh/k
	 c82hJuShgJp/A4hwMo3M3NJUqJLGr8xqXemrvWvJeaY/RE6zWZKCWM9rnFz13WhkEV
	 WUgm/VzVqWW0Q==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae22dcfdc3so6001531fa.1
        for <linux-btrfs@vger.kernel.org>; Fri, 04 Dec 2026 02:23:45 -0800 (PST)
X-Gm-Message-State: APuU4Z+m+Hb1MBBhRorIAZNSFas/gDwuJec/xatNAngF4a8N3yXOuLlj
	kudmyIdPV3zlG0wevR3rpayVTri4EV8CuTTbYalz5KkSjxtniitsZOW4FwJlxpBInNsUEvMaIL3
	PoF4WDWdRn6uA16i/+NJ7ReY58UM0K/A=
X-Received: by 2002:a05:651c:4212:b0:3ac:d178:4fab with SMTP id
 38308e7fff4ca-3b00445db8amr3771751fa.15.1796379823872; Fri, 04 Dec 2026
 02:23:43 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5f88019f485ed995ddc45d3cf783e7163264e386.1796376015.git.wqu@suse.com>
In-Reply-To: <5f88019f485ed995ddc45d3cf783e7163264e386.1796376015.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Fri, 4 Dec 2026 10:23:07 +0000
X-Gmail-Original-Message-ID: <CAL3q7H77So15x-ZHjNkg6b6Z-vr4aUCcRF5tiYmK7hOGOUAxcg@mail.gmail.com>
X-Gm-Features: Aa3M54qe-Fr8sGnQW2OEQFJGAPA-HYP46ut30k4u1_rJMK85QNDsvug_mV9j7Ro
Message-ID: <CAL3q7H77So15x-ZHjNkg6b6Z-vr4aUCcRF5tiYmK7hOGOUAxcg@mail.gmail.com>
Subject: Re: [PATCH v2] btrfs: avoid memory allocation in split_item()
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 9:20=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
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
> Even after that commit, it can fail due to pending fatal signals.

Well, Sashiko has a point that this is confusing, because we already
have Boris' patch on for-next which passes __GFP_NOFAIL to kvmalloc(),
so it can no longer fail due to pending fatal signals.

Unless your intention is to replace Boris' patch, which I think is a
bad idea because that patch is simpler and less risky for backports.

>
> Avoid the memory allocation completely by doing a block-by-block
> rotation, so that we only need two 32 bytes on-stack buffers without allo=
cating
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
> dense  x86_64 (4K ps 4K bs)      1.14                4.31
> sparse x86_64 (4K ps 4K bs)      2.23                12.1
>
> dense  arm64 (64K ps 4K bs)      1.86                2.90
> sparse arm64 (64K ps 4K bs)      3.05                7.75
>
> The cost is there, but still at the lower end of 10us, thus it shouldn't
> really be obvserable.

obvserable -> observable

What if MEMSWAP_CHUNK is increased from 32 to some higher value? 40,
64, etc. Does it improve significantly?

>
> Furthermore, considering that the runtime of split_item() is also
> depending on the kvmalloc(), the new method should be way more reliable
> when the system is under high memory pressure.

Instead of "way more reliable", it should say just "reliable", since
it can no longer fail due to lack of memory; otherwise, it gives the
wrong idea that it can still fail with ENOMEM.

Thanks.

>
> Thus I still believe the trade-off is acceptable.
>
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
> Changelog:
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
> index b05fc297ebea..fa43ca30e23b 100644
> --- a/fs/btrfs/ctree.c
> +++ b/fs/btrfs/ctree.c
> @@ -3918,6 +3918,91 @@ static noinline int setup_leaf_for_split(struct bt=
rfs_trans_handle *trans,
>         return ret;
>  }
>
> +#define MEMSWAP_CHUNK  (32)
> +
> +static void memswap_extent_buffer(struct extent_buffer *eb,
> +                                 unsigned long a_offset, unsigned long b=
_offset,
> +                                 unsigned long len)
> +{
> +       u8 buf_a[MEMSWAP_CHUNK];
> +       u8 buf_b[MEMSWAP_CHUNK];
> +
> +       while (len) {
> +               const unsigned long cur =3D min_t(unsigned long, len,
> +                                               MEMSWAP_CHUNK);
> +
> +               read_extent_buffer(eb, buf_a, a_offset, cur);
> +               read_extent_buffer(eb, buf_b, b_offset, cur);
> +               write_extent_buffer(eb, buf_b, a_offset, cur);
> +               write_extent_buffer(eb, buf_a, b_offset, cur);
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
> +       u8 buf[MEMSWAP_CHUNK];
> +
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
> +                       read_extent_buffer(eb, buf, offset, left);
> +                       memmove_extent_buffer(eb, offset, offset + left, =
right);
> +                       write_extent_buffer(eb, buf, offset + right, left=
);
> +                       return;
> +               }
> +               /* The same optimization for tiny right part. */
> +               if (right <=3D MEMSWAP_CHUNK) {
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
