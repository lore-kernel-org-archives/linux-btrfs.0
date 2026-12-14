Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251540;
	b=NoPIRS+z30Z5v2NdbkZM6ZJnjCDh5GUHtMTUpMw9aOOBrs5WZ+6yB3oX4pNO7wU+9hYo
	 4AKgq84vDKdcPLbgKEIcHOGoRZ1Po9H339Y/xZQgfZgWAb037l6MZm8lOQ/EmXehFvj4W
	 gmcvOk2cqc+9Uzl1+MUlBuH4LcLOspQ1eLOsUgF/UwwouzvqB5vzB5obRk3itffjMIFWx
	 rktwuQ3j7zw9WqxjcUB57t0g7EOzOeKWChz8LXR7KzDwWJ0XSbw2TDsTSakSqRAuYgoy/
	 XT3sEj+Srrf+jWXsxv944Ua/utlay0ZA1TptlOsgMIsGE0jNytnljvGPSO54EaBF2hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251540;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qsY3TpBYvOlEnTVg/7PYNFgfASBRRphpO6Ex53EXgs0=;
	b=PEBvZ+ya66mEqGvR2JN/+VObOVHYz176YgrOw3BvFltTHXyNGLpM2DkrY3NS1YUOonqx
	 y4TBZhI+r0q5rMBZ4kaHn4sK4Y2996SvTcMnTBq8VxMKK4JU9BXiS2MlyhJdqhUAwklev
	 CndmSyw4mb5tnbu0LFj2rTpYY8yCVrr1Yf8biLgYqek5CeF8C5+PdxaGWimJQktA59Z6k
	 5hIe3rJvuRTOOUeV8pKaVEuS/Qwrj6JI92AlezZ0VJcGiaM9yuJLqXBUw3iCPrtAdRTLh
	 HDFXio8If47SQ2AQJEg+fBJvStlubBAgH9sEwRWauooEvdGWacj8qUKN0MmLBp4Fq6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brFIprAQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1700A606A327
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 12:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brFIprAQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36181F00936
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 12:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251539;
	bh=qsY3TpBYvOlEnTVg/7PYNFgfASBRRphpO6Ex53EXgs0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=brFIprAQOf1RxhnVHzdxG4KMHVQsqU7E0KODSGJ4atzv/qes4CwAf5MlbOag38hc0
	 jpwPd+MbNE9cYzEtZG9Z+/x3Qta+KvMSKrAxs75U22id3DELcWy35E34wtfqZVqqzy
	 L8D3/I5j+1d8AnLSjXnVgTjZLyaqBERqBMFgirul6PxaVFsbJwuXCMYwD0Gh5VS5hk
	 +C4EPdqR9RjlQR2WSZrGeXezWAioZbsnU7+vVYriXzu8UEieV+vjtbVSWXnxgB0Idt
	 ePEYJHjTXotHvbGR76hmBUQUdkBBQYz+dCFvmbfgyR1tp4eJOiTUHufDK2CwkBV/IM
	 cwwa+ehUB67yQ==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c37939f91fso2572146e87.0
        for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 04:32:19 -0800 (PST)
X-Gm-Message-State: AB4q+uG1M01Jz0HXmgLyMs9GTIgi7kDffSvwW5SXpelUU9Er6PtV8RkJ
	JAjVavF+L0I+jyYCY0jsda4Enpf2W6duiFDn2p4QbtfVU5PuTiVOm4vOTuTuKL+WryPPbhqj6lw
	Bjas6JKPvabxkpjrcTUb6oTk5BXsG0/I=
X-Received: by 2002:ac2:4c50:0:b0:5c3:35f8:f7a3 with SMTP id
 2adb3069b0e04-5c5122ea0abmr1439586e87.3.1797251538366; Mon, 14 Dec 2026
 04:32:18 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <bc76a4dd3d1f6333a0bcdcaf46c1d78a1e8d455f.1797235558.git.wqu@suse.com>
In-Reply-To: <bc76a4dd3d1f6333a0bcdcaf46c1d78a1e8d455f.1797235558.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Mon, 14 Dec 2026 12:31:42 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4dtY=VFB_jk0aRggEDXnEHa8ghBEUGsppEu51-+Ri=6Q@mail.gmail.com>
X-Gm-Features: Aa3M54r624JO92-Yf-BB992SsrJqq7LOuF-g3Ybt90psJHgXxNssOni3kzBdAWk
Message-ID: <CAL3q7H4dtY=VFB_jk0aRggEDXnEHa8ghBEUGsppEu51-+Ri=6Q@mail.gmail.com>
Subject: Re: [PATCH v2] btrfs: cleanup the transaction if btrfs_commit_super() failed
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, Yifan Deng <cucdylandeng@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:06=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>
> In btrfs_commit_super() we call btrfs_commit_current_transaction() to
> current the running transaction.
>
> But we can hit the following case, where we fail before trying to commit
> the transaction:
>
>   btrfs_commit_super()
>   \-btrfs_commit_current_transaction()
>     \-btrfs_attach_transaction_barrier()
>       \-start_transaction()
>         \-kmem_cache_zalloc()
>           Failed, very unlikely, mostly error injected.
>
> Then we return ENOMEM, leaving the fs with a possibly running
> transaction.
>
> Then later warn_about_uncommitted_trans() will be triggered for the
> running transaction. This is not a big deal, but the ASSERT() will not
> make a lot of test bots happy.
>
> Do cleanup the transaction and mark the fs error inside
> btrfs_commit_super(), and also update btrfs_cleanup_one_transaction() to
> update @cur_trans->aborted to the fs error code, so that a running
> btrfs_ioctl_wait_sync() can properly get the error.
>
> This will affect 3 call sites:
>
> - remount RO
>   Now the fs will be immediately marked as error at remount time.
>
> - unmount
> - log replay
>   No behavior change, just a proper error message instead of triggering
>   warn_about_uncommitted_trans().
>
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Link: https://lore.kernel.org/linux-btrfs/20261213092517.3942363-1-cucdyl=
andeng@gmail.com/
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
> Changelog
> v2:
> - Check BTRFS_FS_ERROR() before calling btrfs_handle_fs_error() to avoid
>   overwriting the existing error code
>
> - Update btrfs_cleanup_one_transaction() to handle race between RO
>   remount and btrfs_ioctl_wait_sync()
> ---
>  fs/btrfs/disk-io.c | 19 ++++++++++++++++++-
>  1 file changed, 18 insertions(+), 1 deletion(-)
>
> diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> index 833fb43a2962..2d551de00a78 100644
> --- a/fs/btrfs/disk-io.c
> +++ b/fs/btrfs/disk-io.c
> @@ -4324,6 +4324,8 @@ void btrfs_drop_and_free_fs_root(struct btrfs_fs_in=
fo *fs_info,
>
>  int btrfs_commit_super(struct btrfs_fs_info *fs_info)
>  {
> +       int ret;
> +
>         mutex_lock(&fs_info->cleaner_mutex);
>         btrfs_run_delayed_iputs(fs_info);
>         mutex_unlock(&fs_info->cleaner_mutex);
> @@ -4333,7 +4335,20 @@ int btrfs_commit_super(struct btrfs_fs_info *fs_in=
fo)
>         down_write(&fs_info->cleanup_work_sem);
>         up_write(&fs_info->cleanup_work_sem);
>
> -       return btrfs_commit_current_transaction(fs_info->tree_root);
> +       ret =3D btrfs_commit_current_transaction(fs_info->tree_root);
> +       /*
> +        * We may failed before calling btrfs_commit_transaction().

may -> may have

Also I think this is less confusing as: "We may have failed to commit
the current transaction."

Anyway:

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

> +        * In that case we need to mark the fs as error and cleanup the
> +        * transaction.
> +        */
> +       if (unlikely(ret < 0)) {
> +               if (!BTRFS_FS_ERROR(fs_info))
> +                       btrfs_handle_fs_error(fs_info, ret,
> +                               "failed to commit the current transaction=
: %d",
> +                                             ret);
> +               btrfs_cleanup_transaction(fs_info);
> +       }
> +       return ret;
>  }
>
>  static void warn_about_uncommitted_trans(struct btrfs_fs_info *fs_info)
> @@ -4961,7 +4976,9 @@ void btrfs_cleanup_one_transaction(struct btrfs_tra=
nsaction *cur_trans)
>  {
>         struct btrfs_fs_info *fs_info =3D cur_trans->fs_info;
>         struct btrfs_device *dev, *tmp;
> +       int error =3D BTRFS_FS_ERROR(fs_info);
>
> +       WRITE_ONCE(cur_trans->aborted, error);
>         btrfs_cleanup_dirty_bgs(cur_trans, fs_info);
>         ASSERT(list_empty(&cur_trans->dirty_bgs));
>
> --
> 2.56.1
>
>
