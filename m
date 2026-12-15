Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351868;
	b=WETAJX5uzr+5LQ3+IUmGEP5hO9Ur65/q85tcDY01G2xSXIhkyg5VNcyXpkz4Kmt0DnN6
	 DPuSxP6l60Av+pvzTRaTd5JGsbr49IFuhnH5GdNVX15zW57MlTtCv6LC7kFzx6QPEPm6S
	 SekCIvHyuygO+So2qi5RpHE9799RT8Wrl9nxkmHktdFOjczWH8g06rPLnNdEdojmqzVqf
	 iuJOQFZiFLvVqt07yD1bYSYeFY8Row/Qnd5veySnTxXmnv2uc5e+ypVW4hsfMCX2nzSjG
	 H9Mw5d0kVxLcuOzTte2cvf1eqgbTw2RQ0XXZ9BXSpOhVPLjY0Kxy5eSr+Sd+FQ+hMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351868;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=PgHzmHTI3tmsq2ttDu6H3NOHUsedm/wJA8m/2VmlYYg=;
	b=fTBwfhdut2EPEWLJxKsX4e4edIfz0Kz80LKvcu7rsUvLeW7e1aYXOGtXQJjrvNLDDfqR
	 IzvAlLwK1j6KJT+FyqTCC87hpZV+pOLoUzlurt+QR0o4BhH+XRMSvkamlwGC+OD1YVBd/
	 CaVYkrCQyzDbGvNpC4Om5INSZY0wgWBBlXuS1i0dm+CMnefIRjacnuT4GdWO17yTLaP6C
	 OpEJai+zvD5SiBmTHjgL7U7q5X69SjHMogBldjhP4PYdav56j2mut2Eg4eXOoGaUCAWT5
	 3nSHKRIc7vBOAPO9qGEdFUQHgljlUt04ceorqgckhxbw1CA2FUDXMraL1YQeG9KL2Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lb69/mhd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0ABD606A322
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lb69/mhd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61B341F01566
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351868;
	bh=PgHzmHTI3tmsq2ttDu6H3NOHUsedm/wJA8m/2VmlYYg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Lb69/mhdkD3txsgZpXcNMaXFnnoqUf0icPL5y/JMZchvnv0tB3wcosoHv7ai5mgo/
	 DmNxKyKf/Yq9/NURGASsgs5f7Ju88MBqoofhNOq4F1eEOB98u4+dftwiA10gHpl2fx
	 luWDPSCIbkR2QJVbty8Ofjv7TLwE8puwMsBwA4WvEyn0/pw/jjVxvRmynypWmSrsNn
	 IfJ+K2GbQhNj788yyAntVcHsxg7hqMC1cjuG81ohBT0X+WK4P1C02xGymi0CkOTojC
	 oRk3XQIETNlsukzoNTmsJqSxZfmepf6VJICNxPBIyUnabKwLTjzv74sR52BJxnH+q4
	 IEblnzuHgIArg==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso791507e87.2
        for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:24:28 -0800 (PST)
X-Gm-Message-State: AB4q+uEbiieinPAI7yahx5F6c9ynf90w+vy96c4ptW0/nk/L0treJ5M6
	CRIMQMC55O8YvnaTE0WyWbOUjUemDE8Ivu4Ty8S5mmSSNpkj9BK7/bgC6UhhKPwrScrHlJJPhcc
	A1UIH0NgD6omI2mR3g0szrGKQV6lSk6s=
X-Received: by 2002:a05:6512:3a96:b0:5bf:dca8:f2a0 with SMTP id
 2adb3069b0e04-5c53f09a266mr1080369e87.59.1797351866761; Tue, 15 Dec 2026
 08:24:26 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797307802.git.wqu@suse.com> <61da1ffa8d771584ee032332c134bb61c34a62af.1797307802.git.wqu@suse.com>
In-Reply-To: <61da1ffa8d771584ee032332c134bb61c34a62af.1797307802.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Tue, 15 Dec 2026 16:23:49 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5uvMrDQs-f+G7ZdJZt48DzmdSdr8avS8vYsE2i3P=VUg@mail.gmail.com>
X-Gm-Features: Aa3M54q1Mo7zCMPcv56QmKX2fB9X_vRbo0GcuYRr_WIoOj4pURs9kXdfh5dSHXI
Message-ID: <CAL3q7H5uvMrDQs-f+G7ZdJZt48DzmdSdr8avS8vYsE2i3P=VUg@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] btrfs: set BTRFS_INODE_PREALLOC flag with the
 inserted prealloc extent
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
> If it fails after the first transaction already inserted part of the new
> prealloc extent, btrfs_prealloc_file_range() bails out before setting
> BTRFS_INODE_PREALLOC, while the prealloc extent is already inserted:
>
>   fallocate(FALLOC_FL_KEEP_SIZE)
>   \-btrfs_prealloc_file_range()
>     \-insert_prealloc_file_extent()
>       \-btrfs_replace_file_extents()
>         |-btrfs_drop_extents()
>         | Failfast rsv exhausted, returns -ENOSPC.
>         |
>         |-btrfs_insert_replace_extent()
>         | Part of the new prealloc extent is inserted beyond EOF.
>         |
>         |-btrfs_update_inode()
>         | The inode item is updated without BTRFS_INODE_PREALLOC.
>         |
>         |-btrfs_end_transaction()
>         \-btrfs_start_transaction()
>           Failed, e.g. -ENOSPC.
>
> [CAUSE]
> BTRFS_INODE_PREALLOC is only set after insert_prealloc_file_extent()
> succeeded, but the insertion can be done partially by a previous
> transaction.

I would change the wording here.
Saying "previous transaction" is inaccurate because it doesn't matter
if the partial insertion occurred in a previous transaction or the
current one.

Just say: "... but the insertion could have been done partially."

With that update:

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

>
> [FIX]
> Set BTRFS_INODE_PREALLOC in btrfs_insert_replace_extent() after a new
> prealloc extent is inserted.
>
> Fixes: 8fccebfa534c ("btrfs: fix metadata reservation for fallocate that =
leads to transaction aborts")
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
>  fs/btrfs/file.c  | 9 ++++++++-
>  fs/btrfs/inode.c | 1 -
>  2 files changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
> index 260b9499efd2..7166f2e4a3c6 100644
> --- a/fs/btrfs/file.c
> +++ b/fs/btrfs/file.c
> @@ -2406,8 +2406,15 @@ static int btrfs_insert_replace_extent(struct btrf=
s_trans_handle *trans,
>                 ret =3D btrfs_inc_extent_ref(trans, &ref);
>         }
>
> -       if (!ret)
> +       if (!ret) {
>                 extent_info->insertions++;
> +               /*
> +                * A new preallocated file extent is inserted.
> +                * Inode flag should reflect this.
> +                */
> +               if (extent_info->is_new_extent)
> +                       inode->flags |=3D BTRFS_INODE_PREALLOC;
> +       }
>
>         return ret;
>  }
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 419cd4c96e18..57577b1bea1d 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -9343,7 +9343,6 @@ int btrfs_prealloc_file_range(struct inode *inode, =
int mode,
>                 inode_inc_iversion(inode);
>                 if (update_times)
>                         inode_set_ctime_current(inode);
> -               BTRFS_I(inode)->flags |=3D BTRFS_INODE_PREALLOC;
>                 if (!(mode & FALLOC_FL_KEEP_SIZE) &&
>                     (actual_len > inode->i_size) &&
>                     (cur_offset > inode->i_size)) {
> --
> 2.56.1
>
>
