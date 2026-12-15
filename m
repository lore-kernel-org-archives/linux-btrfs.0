Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351358;
	b=NFQS/m7wDwePDUFDJB6Oc6Bg/SKyiM8iESYKNvxCWjVjNI8wSOcaRDmcaUAdGm7YqoSq
	 bh1nM7iRPSFTJGBGL1wcO9nxgyxLlSMA8bEt4utSJU7QG0rZLvcq5sAHsGhz62nuWSLJm
	 sNCU0LaowSSuOWMgyVGOV+fn2CTS37mPhnHD/SjzVDwcWMx6Pdz60/jox1N8nfZaNssj6
	 dl8fNX7orLQeTLO5bnJftZBlxBTIdovVsZV/W56rrxRWkOOrSUAC3vfMLUWkMNNQSduFU
	 m5Tm//+OlacQzNXzz22WVCgSGU1164tyPQIzh+Cim+d0dhMHDejma6tMwUZpGgzF1/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351358;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=M7zP9PmEiUdZquQh8IA5UaNQd0NUjpdZc1OY3NTEuGc=;
	b=k6mrl87EeJEvW/CYZy6NkqgZ2clsJNQ5KNF6H40xLtuYKXy5s4ZaTmOs+3PccNuvuiZ4
	 DP6o3I/uY3uDbMiRh0W5xv9RtIe7yDykzVIbssC99ljOh40jvw+YRX/JK2yPviH2foTRt
	 M7o2wonBnHTA4rTgc8KyRxIONOZ4FXGQpzvsqZBEzHYuNFl93BVk5jBAjnBeYR38smeII
	 rF89mxMMwmX0oo0MRSh/Cy5lWQ+tVfyLFzWFOuBh211MBmBPSH6eObReTrjJ3rsTcChtE
	 1Gvwg7qvzWmeX+GZq2fYH4DUqh2aFgOQL5aopHMszi6QwCar9abFdrY15K0kbJtbp3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT16SYR3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643F2606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT16SYR3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F00C81F01564
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351358;
	bh=M7zP9PmEiUdZquQh8IA5UaNQd0NUjpdZc1OY3NTEuGc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NT16SYR38gHEBIcbPGlqSZOnJPgeS487aXHsZyh9yH5fXLU3ntAPxaLwcn6KicBuU
	 jWMx8s1k90ltdc6u+wJkxHJRj98nrsEQmQ2JDlfOajDVHKdjm3OmFVcRzvvqZT0HWF
	 tSSPak3DDZ7NEp1ISywVXlNJ0fvfkJFrrGmqqiw4lBW+xkzG7BFGOAOjJn87XdxKBi
	 MjXPz4mzpml6ic419+u98smgCZe8/quMkpsoNnIU/Coo+K17JTBWK1qGXfv4i6Q1zh
	 UodAgC+Zm2BGPUgdC4wAckqaGwUjjF7Dqns9+d127T8JknIb5uiydqJYVoWe+9ld87
	 cs/xDs8oPzrQA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b04277e6f6so9178731fa.2
        for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:15:57 -0800 (PST)
X-Gm-Message-State: AB4q+uE1uvJbMiJG4+Xa6tmR6/XpAtu48uSbLqorBNjNUdC6jz75k/pu
	0gIOBlPyVgyq1b8Epa5DEyL6Vm0iy3t8dWXoOBDajus9Ty9TGJOjxRXuT5fMEIJTRdTKlYX75y+
	JFAFk3vGvxEIGEqwGHJAKRbR05SFwfXg=
X-Received: by 2002:a05:6512:10d2:b0:5bf:b144:fcbd with SMTP id
 2adb3069b0e04-5c518968a4cmr3380446e87.42.1797351356309; Tue, 15 Dec 2026
 08:15:56 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797307802.git.wqu@suse.com> <fb9bec57a9910ecf924b17c4483836b2b6b8a40a.1797307802.git.wqu@suse.com>
In-Reply-To: <fb9bec57a9910ecf924b17c4483836b2b6b8a40a.1797307802.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Tue, 15 Dec 2026 16:15:20 +0000
X-Gmail-Original-Message-ID: <CAL3q7H7A9dJXn6xcvgT5F-ugpdqr8FWdZ0-Wp+FNtukpydNWAQ@mail.gmail.com>
X-Gm-Features: Aa3M54rzGBM5wZgfs6dq6kTzP-atV7FTbFamhYZg-jOrj4QgHX5ZltRg1ClRzKI
Message-ID: <CAL3q7H7A9dJXn6xcvgT5F-ugpdqr8FWdZ0-Wp+FNtukpydNWAQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] btrfs: force full fsync when prealloc replace
 fails midway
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
> For fallocate zero range, any regular extents will also be replaced by
> prealloc ones.
>
> If anything fails after the first transaction already replaced part of
> the range, no extent map is added for the new prealloc extent, and a
> fast fsync logs nothing for that part of the range:
>
>   fallocate(FALLOC_FL_ZERO_RANGE)
>   \-btrfs_zero_range()
>     \-btrfs_prealloc_file_range()
>       \-insert_prealloc_file_extent()
>         \-btrfs_replace_file_extents()
>           |-btrfs_drop_extents()
>           | Failfast rsv exhausted, returns -ENOSPC.
>           | The extent maps of the whole range are dropped, and part of
>           | the old regular extents are dropped.
>           |
>           |-btrfs_insert_replace_extent()
>           | The new prealloc extent is inserted for the dropped part,
>           | but still no extent map for it.
>           |
>           |-btrfs_end_transaction()
>           \-btrfs_start_transaction()
>             Failed, e.g. -ENOSPC.
>
>   fsync (before the transaction commits)
>   \-btrfs_sync_file()
>     \-btrfs_log_dentry_safe()
>       \-btrfs_log_inode_parent()
>         \-btrfs_log_inode()
>           \-btrfs_log_changed_extents()
>             Fast fsync only logs file extents from the modified extent
>             maps, but there is none for the replaced range, so neither
>             the new prealloc extent nor the dropped extents are logged.
>
> After a power failure and log replay, the range shows the old data again.

In practice it's not that bad, since the fallocate fails, a user is
unlikely to want to persist partial results.
Nevertheless it's better to set the full sync on the inode.

>
> [CAUSE]
> Only after insert_prealloc_file_extent() succeeded,
> btrfs_prealloc_file_range() adds the new extent map.
>
> So for a partial success case, no new extent map is inserted, thus later
> fsync() won't catch the new preallocated file extent.
>
> [FIX]
> Force a full fsync if insert_prealloc_file_extent() failed, like the
> extent map allocation failure path already does, so that the next fsync
> copies all file extent items of the inode from the subvolume tree.
>
> Fixes: 8fccebfa534c ("btrfs: fix metadata reservation for fallocate that =
leads to transaction aborts")
> Link: https://sashiko.dev/#/bug/linux-8a4f92b4-daf7-4f57-8369-8e6ef323652=
f

Wrong link? That link points to problems in the backref code, which is
unrelated to the code this patch touches.

> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
>  fs/btrfs/inode.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 9f75a0bef4e4..6f3d3e528205 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -9289,6 +9289,12 @@ int btrfs_prealloc_file_range(struct inode *inode,=
 int mode,
>                 btrfs_dec_block_group_reservations(fs_info, ins.objectid)=
;
>                 if (IS_ERR(trans)) {
>                         ret =3D PTR_ERR(trans);
> +                       /*
> +                        * Part of the range may have been replaced in a =
previous
> +                        * transaction, with its extent maps dropped and =
no new

I think you mean in the current transaction, not in previous
transactions (already committed, so nothing for the fsync to do).
With that fixed plus the Link tag:

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.



> +                        * one added, which a fast fsync would miss.
> +                        */
> +                       btrfs_set_inode_full_sync(BTRFS_I(inode));
>                         btrfs_free_reserved_extent(fs_info, ins.objectid,
>                                                    ins.offset, false);
>                         break;
> --
> 2.56.1
>
>
