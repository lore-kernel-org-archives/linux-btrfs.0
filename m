Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351494;
	b=5gQQw7/90qJTAqse+6SzAqn0klbyz+LfZFZFSAYz/Dh4lo5wm/zkA3DXRZAO8wDzmXMY
	 9yk8XEB/sM/MbaQT14kK6XHrFxiBHOs7DE4d8fuG7NCmVv3GIAwNiS9XwPGPYrNKLDIbv
	 Y7rIveUhRA4jnUa74PZE6t0NQ+44CJtz336BeJnGCEpDpoDvHWNCZ0fGqa2MnlyWahk9g
	 DA7VFM5P07AQMoWQ+eUT+Kosb9fYr9kw2dfpboeGoGW3AFMGkiBtVH3/U3LB/kTmANtYe
	 tQRnwvA2E+ctae5Flie395dTlTasyXOIvGAyV6UvUEfL9dm5WxsadFPREaCZREyVmKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351494;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=X3nZ6GPCCCya7G1d3Ud7W6/pyOHGqaTtbl0zKK5uIUc=;
	b=BR/QD572AzpOmSkFMip7RFjmSzL4nTFH4R6q1tEltFYR58nqInDrd9S362GAkImCItj2
	 jVTAiBuT3jM7SmbgzYIAfdyBuVIsioEcoFQMCr0jXTPz5mccK9di1guD7nWy830L2EgYm
	 Wm6eu1f1pzfbjzly2FhKgiOYotnm2Fly850h7hpEHCN1HoX9laZpEPoWA1kkIXDsqdU+3
	 trLF25+pyRjbFojs44XsM3ivU4DdmeumkeaXuhfIiFQ6ULOnYIsXGs6wnle2/37WgXoEu
	 FZ3eGF1SOlZzeeOmGvt4Xv9aHhK3fOS5QoKZICTSm7bTOJHjpapM7TwB8W+MguaA8bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLQ1OPSu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33ECF606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLQ1OPSu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57FC1F00936
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351493;
	bh=X3nZ6GPCCCya7G1d3Ud7W6/pyOHGqaTtbl0zKK5uIUc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jLQ1OPSubzq0JCGuj0aF2hHoJu2ouE9RMURnYuwyekStBHu036VLUtopTsO3bnDh2
	 K+Llrd1V5gUE76JA82BfKmJsS7HSmqvDdsAw1UwV8NVIKemvNwJA0gZ7/WCZcpz6NZ
	 eud3VHmhfWwjoVurFrS7IdLdHXOnJaEk6hn8RyrhzNqqkonYucG2EpYMM8Zq8VNi2p
	 40YEAdAP3b9FEFSNi0gFBuwHfWpgfglAZf15sFwN+v6WlnMNZ8zSJv144a1zA4pIZ4
	 E6vvmZaompYs/b1ChsME+lgXqxTmKrNm8eW/N7x8Ik05Uo7iLOrW2WySa1kwbpvVKb
	 mu6a/q/zN6DcA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c51a145899so877466e87.1
        for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:18:13 -0800 (PST)
X-Gm-Message-State: AB4q+uGMsxo4CnADz8vmKcMVhkmrmldI4lR//rl3Xi2YRKTidHYz2Fko
	hPSGENORfTQ26z3X7BCAAuH79eKZf5UD1HyZnigN+Q/GSRGdOIsn1RpXcEwxh5XiVeM4D4qlP0u
	SZy9xRtbg8XepLbyd6cIhjmNQHZRs9LI=
X-Received: by 2002:a05:6512:1090:b0:5c3:2656:b79f with SMTP id
 2adb3069b0e04-5c53e94ed97mr993974e87.33.1797351492222; Tue, 15 Dec 2026
 08:18:12 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797307802.git.wqu@suse.com> <360d51b444778c9e7aed18d97cb91d2dcb98b7d2.1797307802.git.wqu@suse.com>
In-Reply-To: <360d51b444778c9e7aed18d97cb91d2dcb98b7d2.1797307802.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Tue, 15 Dec 2026 16:17:35 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5e3skcmAgEkGbzka7xfCs+6kZjzP4726oSwW5ygyXZ9Q@mail.gmail.com>
X-Gm-Features: Aa3M54ruTYgqq30I-SSPX96vbUMMi__fMoD-gKIuTnhgyeVQRm5-Q_8lhnO-vVc
Message-ID: <CAL3q7H5e3skcmAgEkGbzka7xfCs+6kZjzP4726oSwW5ygyXZ9Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] btrfs: fix double free of reserved extent when
 prealloc replace fails midway
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:12=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>
> [BUG]
> btrfs_replace_file_extents() can split the replacement across several
> transactions, when btrfs_drop_extents() runs out of the temporary block
> reserve for a fragmented range.
>
> If anything fails after the first transaction already inserted the new
> prealloc extent, the callers free the reserved extent and the qgroup data
> reservation that now belong to a delayed ref:
>
>   btrfs_prealloc_file_range()
>   |-btrfs_reserve_extent()
>   |-insert_prealloc_file_extent()
>   | |-btrfs_qgroup_release_data()
>   | |-btrfs_replace_file_extents()
>   | | |-btrfs_drop_extents()
>   | | | Failfast rsv exhausted, returns -ENOSPC.
>   | | | The operation will still continue, falling back to do the file
>   | | | extent replacing in different transactions.
>   | | |
>   | | |-btrfs_insert_replace_extent()
>   | | | \-btrfs_alloc_reserved_file_extent()
>   | | |   The extent and qgroup_reserved now belong to a delayed ref.
>   | | |
>   | | |-btrfs_end_transaction()
>   | | \-btrfs_start_transaction()
>   | |   Failed, e.g. -ENOSPC, the first insertion is still live.
>   | |
>   | \-btrfs_qgroup_free_refroot()
>   |   Frees qgroup_released, which is already belonging to the delayed
>   |   ref.
>   |
>   \-btrfs_free_reserved_extent()
>     Adds the live extent back to the free space cache and decrements
>     bytes_reserved again.
>
> [CAUSE]
> btrfs_replace_file_extents() reports the error, but the callers have no w=
ay
> to know whether the extent was already handed over to a delayed ref.
> extent_info::insertions tracks this, but insert_prealloc_file_extent()
> ignores it.
>
> Furthermore btrfs_insert_replace_extent() increases insertions even if
> btrfs_alloc_reserved_file_extent() failed, in which case the delayed ref
> head was not added and nothing was handed over.
>
> [FIX]
> - Only increase extent_info::insertions when the insertion succeeded.
>
> - Make insert_prealloc_file_extent() skip freeing the qgroup reservation =
if
>   insertions is not zero, and report it to the caller through a new
>   @extent_consumed parameter.
>
> - Make btrfs_prealloc_file_range() skip btrfs_free_reserved_extent() if t=
he
>   extent is consumed.
>
> Fixes: 8fccebfa534c ("btrfs: fix metadata reservation for fallocate that =
leads to transaction aborts")
> Link: https://sashiko.dev/#/bug/linux-8a4f92b4-daf7-4f57-8369-8e6ef323652=
f

Same as previous patch, wrong link here. That's about backref walking.

With the Link tag fixed (or removed if there isn't actually one):

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
>  fs/btrfs/file.c  |  3 ++-
>  fs/btrfs/inode.c | 26 +++++++++++++++++++++-----
>  2 files changed, 23 insertions(+), 6 deletions(-)
>
> diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
> index b01287248919..260b9499efd2 100644
> --- a/fs/btrfs/file.c
> +++ b/fs/btrfs/file.c
> @@ -2406,7 +2406,8 @@ static int btrfs_insert_replace_extent(struct btrfs=
_trans_handle *trans,
>                 ret =3D btrfs_inc_extent_ref(trans, &ref);
>         }
>
> -       extent_info->insertions++;
> +       if (!ret)
> +               extent_info->insertions++;
>
>         return ret;
>  }
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 6f3d3e528205..419cd4c96e18 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -9172,7 +9172,8 @@ static int btrfs_symlink(const struct mnt_idmap *id=
map, struct inode *dir,
>  static struct btrfs_trans_handle *insert_prealloc_file_extent(
>                                        struct btrfs_inode *inode,
>                                        struct btrfs_key *ins,
> -                                      u64 file_offset, bool update_times=
)
> +                                      u64 file_offset, bool update_times=
,
> +                                      bool *extent_consumed)
>  {
>         struct btrfs_file_extent_item stack_fi;
>         struct btrfs_replace_extent_info extent_info;
> @@ -9217,8 +9218,19 @@ static struct btrfs_trans_handle *insert_prealloc_=
file_extent(
>                                      file_offset + len - 1, &extent_info,
>                                      update_times, &trans);
>         btrfs_free_path(path);
> -       if (ret)
> +       if (ret) {
> +               /*
> +                * btrfs_replace_file_extents() can fail after a previous
> +                * transaction already inserted the extent, which then be=
longs
> +                * to a delayed ref together with the qgroup reservation.=
 Tell
> +                * the caller, and free neither of them.
> +                */
> +               if (extent_info.insertions > 0) {
> +                       *extent_consumed =3D true;
> +                       return ERR_PTR(ret);
> +               }
>                 goto free_qgroup;
> +       }
>         return trans;
>
>  free_qgroup:
> @@ -9254,6 +9266,8 @@ int btrfs_prealloc_file_range(struct inode *inode, =
int mode,
>         u64 end =3D start + num_bytes - 1;
>
>         while (num_bytes > 0) {
> +               bool extent_consumed =3D false;
> +
>                 cur_bytes =3D min_t(u64, num_bytes, SZ_256M);
>                 cur_bytes =3D max(cur_bytes, min_size);
>                 /*
> @@ -9279,7 +9293,8 @@ int btrfs_prealloc_file_range(struct inode *inode, =
int mode,
>
>                 last_alloc =3D ins.offset;
>                 trans =3D insert_prealloc_file_extent(BTRFS_I(inode), &in=
s,
> -                                                   cur_offset, update_ti=
mes);
> +                                                   cur_offset, update_ti=
mes,
> +                                                   &extent_consumed);
>                 /*
>                  * Now that we inserted the prealloc extent we can finall=
y
>                  * decrement the number of reservations in the block grou=
p.
> @@ -9295,8 +9310,9 @@ int btrfs_prealloc_file_range(struct inode *inode, =
int mode,
>                          * one added, which a fast fsync would miss.
>                          */
>                         btrfs_set_inode_full_sync(BTRFS_I(inode));
> -                       btrfs_free_reserved_extent(fs_info, ins.objectid,
> -                                                  ins.offset, false);
> +                       if (!extent_consumed)
> +                               btrfs_free_reserved_extent(fs_info, ins.o=
bjectid,
> +                                                          ins.offset, fa=
lse);
>                         break;
>                 }
>
> --
> 2.56.1
>
>
