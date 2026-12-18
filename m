Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594852;
	b=5NGZ/ENsueyYSeMuswtSrQ4GoUw3lLpa558ITSXUQAP2QydxHH0g+XwDEfjonqftBbeN
	 Rp3kl53TROQJd6LoI/GBWwdO9VTkylyKMYU8CroNsu2SotPnW2StbXLiqoJ0CF+tlowne
	 BkTQ4f6qByl3Xxkk0LLefHftFHA4r+WirwS78lO4gGaauWrZveEnLVIs9WfgYscEZWrDr
	 Fe/apZIQCSUx0sw9JzS01fBeavv7ubbvN1dGpp3xSSJVkANeCWWYv9fBW7rdX9vJxpaqS
	 jBdvLqQ6Se7qUBb4m/GxsCNLYpIG+1Qb8zsjxhwjlXWxE/htV4UJnx5ZUEDOx9lIJdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594852;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EOt2IwHTlW8lepsoUIu0vmffK+TfIo7cpGq+O4rAIbg=;
	b=3QdUCIfNinkUH1hG1WvhiO1C99alUKgCcrg2qMak0/pja9bvt2YKjIMa371Chz7XzhsX
	 eqJPH+unFDDZHXIt8QZRX3hb3aGWUA4mlgNZiwoENmKD84776eFFU5NJ80Eo5NYmDSA3Q
	 Tzf7JpSlxdoefZNSUqwgxwqlnuMfUTLnw+8NYsomIQ8sG0KehU7earQQJLfyvrEubFTZw
	 d0Y+G/wYhxNeeFhKNegVyPFcS3qEo6piE4juzOXbDf1fMBZQzdC+R/aJdtp4nWpS/Qb6d
	 SZeHYpfb3X0H6dHVwDKDtFXIcaLDTNbtJ+57YvH/WoPPk69Hk8t/KD4CXMZR1KTI8Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bg5KTW/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8658A606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 11:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg5KTW/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4071F000E8
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 11:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594852;
	bh=EOt2IwHTlW8lepsoUIu0vmffK+TfIo7cpGq+O4rAIbg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bg5KTW/T7YQ8FEDvhHP/Hxep3BjR5Sf0f+x7B2CnpXzt6UbItcyw8emaIbJpnbQwX
	 7HMIlKIWtr1kF9ASHNIerPLIR9jUPpkz6ESvvqWQ1STc3a9SfA7BLWTsIUtYZ4PLgY
	 W0COBw09sofCIsc7n0F6nb9LlJq8X5vRCXlDo6Ug1J3X1jmpnp3sH8ltmhmqVYnGzk
	 j0yqnbNSo+SMHOru4J1BF8AavgULeQEyHDwdvumWIIa3Ni8we6FZILaHHpRT3vhc6Y
	 lHU9bqhUBEe+NBffWyoc622XCa+XyCsRdpFgAiVYvHe4/KPpaTw7sKOzoQfdo8hChH
	 KT2IMx+PtY4nw==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c56afafe3aso678795e87.0
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 03:54:12 -0800 (PST)
X-Gm-Message-State: AB4q+uHp50kH51EpGHfZ96U1tolS++z+YGJQuInRdb5jS77njiOw5tJ2
	u7+glSbmIxXkGuYyQ1uNIPdlX2R+nLsUg5ICHOT2mucT+XK8e7grXwLYRbWb+g8XkhjQBpFiT2I
	gPRKGu7xlN5e6HjG/LhGVcujkccLK8S8=
X-Received: by 2002:a05:6512:3f10:b0:5c5:6ccf:2824 with SMTP id
 2adb3069b0e04-5c56ccf2c92mr475618e87.23.1797594850438; Fri, 18 Dec 2026
 03:54:10 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218112953.613372-1-johannes.thumshirn@wdc.com>
In-Reply-To: <20261218112953.613372-1-johannes.thumshirn@wdc.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Fri, 18 Dec 2026 11:53:34 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5sto4GiYV67nSskQa61GJPsD7vHXNiQJoqsXffGfcHKQ@mail.gmail.com>
X-Gm-Features: Aa3M54rWazC99fb8jqKNFbESOX289Cp2rIBwmADlIzPARUHMx-I2Nw8QE_gOGho
Message-ID: <CAL3q7H5sto4GiYV67nSskQa61GJPsD7vHXNiQJoqsXffGfcHKQ@mail.gmail.com>
Subject: Re: [PATCH v4] btrfs: fix circular dependency between cleaner and
 delayed iputs
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Naohiro Aota <naohiro.aota@wdc.com>, Josef Bacik <josef@toxicpanda.com>, 
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, Filipe Manana <fdmanana@suse.com>, 
	Qu Wenruo <wqu@suse.com>, Boris Burkov <boris@bur.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:30=E2=80=AFAM Johannes Thumshirn
<johannes.thumshirn@wdc.com> wrote:
>
> btrfs_wait_on_delayed_iputs() waits until nr_delayed_iputs drops to zero.
> That includes delayed iputs queued after the caller ran
> btrfs_run_delayed_iputs(), which are normally run by the cleaner.
>
> When the async metadata reclaim worker waits there in the
> RUN_DELAYED_IPUTS flush state while the cleaner waits for a metadata
> ticket in btrfs_delete_unused_bgs(), neither can make progress: the ticke=
t
> can only be satisfied by the reclaim worker, and the newly queued iputs
> can only be run by the cleaner. Unmount then hangs parking the cleaner.
> Only umount is reported as hung, the reclaim worker and the cleaner sleep
> in TASK_KILLABLE. Seen with fstests generic/751 on zoned:
>
>   kworker/u80:10  btrfs_async_reclaim_metadata_space
>     btrfs_wait_on_delayed_iputs+0x1b2/0x2c0
>     flush_space+0x3e8/0x570
>     do_async_reclaim_metadata_space+0x11b/0x310
>   btrfs-cleaner
>     handle_reserve_ticket+0x26b/0x710
>     reserve_bytes+0x4ae/0xf70
>     btrfs_reserve_metadata_bytes+0x22/0x370
>     start_transaction+0x4f8/0x1580
>     btrfs_delete_unused_bgs+0xa4e/0x2110
>     cleaner_kthread+0x2f9/0x4a0
>   umount
>     kthread_park+0x105/0x180
>     close_ctree+0x10c/0xaa0
>
> Don't wait for delayed iputs in flush_space(). Running the ones queued at
> that moment is enough. Iputs already being run by other tasks are no
> longer waited for, their space becomes available later and the reclaim
> loop goes on with the next flush states. Waiting can also loop forever if
> new delayed iputs keep coming in.
>
> Suggested-by: Filipe Manana <fdmanana@suse.com>
> Fixes: 034f784d7cab ("btrfs: replace cleaner_delayed_iput_mutex with a wa=
itqueue")
> Reported-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> Reviewed-by: Filipe Manana <fdmanana@suse.com>
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

So Sashiko has a valid comment about close_ctree() now having stale
comments after this.
It would be great to update those comments too.

Thanks.

> ---
> Changes in v4:
> - Changed the commit message according to Sashiko's review in
>   https://sashiko.dev/#/patchset/20261216191822.1765189-1-johannes.thumsh=
irn%40wdc.com
> - Updated the RUN_DELAYED_IPUTS description above data_flush_states[]
>
> Not waiting for evictions already in flight in other tasks can make data
> reclaim on a full space-info fail tickets earlier. Waiting only for those
> would need a snapshot of the in-flight iputs, as a plain counter never
> drops to zero while the cleaner keeps running newly queued ones.
>
> The delayed iput run before cancelling the reclaim workers in
> close_ctree() (a362bb864b8d) is no longer needed after this. The
> endio_write_workers flush there stays, as setting
> BTRFS_FS_STATE_NO_DELAYED_IPUT relies on it, but its comment needs to be
> rewritten. Both will be done in a separate patch to keep this fix small
> for stable.
> ---
>  fs/btrfs/space-info.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
>
> diff --git a/fs/btrfs/space-info.c b/fs/btrfs/space-info.c
> index 325908da0c65..23f6cb561bee 100644
> --- a/fs/btrfs/space-info.c
> +++ b/fs/btrfs/space-info.c
> @@ -930,7 +930,6 @@ static void flush_space(struct btrfs_space_info *spac=
e_info, u64 num_bytes,
>                  * we do our pinned bytes check below.
>                  */
>                 btrfs_run_delayed_iputs(fs_info);
> -               btrfs_wait_on_delayed_iputs(fs_info);
>                 break;
>         case COMMIT_TRANS:
>                 ASSERT(current->journal_info =3D=3D NULL);
> @@ -1398,11 +1397,11 @@ static void btrfs_preempt_reclaim_metadata_space(=
struct work_struct *work)
>   *   commits, thus the next stages.
>   *
>   * RUN_DELAYED_IPUTS
> - *   If we are freeing inodes, we want to make sure all delayed iputs ha=
ve
> - *   completed, because they could have been on an inode with i_nlink =
=3D=3D 0, and
> - *   thus have been truncated and freed up space.  But again this space =
is not
> - *   immediately reusable, it comes in the form of a delayed ref, which =
must be
> - *   run and then the transaction must be committed.
> + *   If we are freeing inodes, we want to run the queued delayed iputs, =
because
> + *   they could have been on an inode with i_nlink =3D=3D 0, and thus tr=
uncate it
> + *   and free up space.  But again this space is not immediately reusabl=
e, it
> + *   comes in the form of a delayed ref, which must be run and then the
> + *   transaction must be committed.
>   *
>   * COMMIT_TRANS
>   *   This is where we reclaim all of the pinned space generated by runni=
ng the
> --
> 2.56.1
>
>
