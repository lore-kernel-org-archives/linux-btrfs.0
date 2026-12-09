Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817135;
	b=J+jjsLIzGx0d3w1Qd87HRMj6ialjSZtlMUt3C/tI+ncwxnr2PhxCfW5OmiwP9djlQ7Nx
	 9fiwEZJJwXx6xLR6HGuFbqtvVzMS/CEc9pGOiei3D5Q8tTRE6kmNuA0uyF3qggrCCuz3j
	 uQpR3dbUOwIL0Kl+zD7KLSamrkElpJtJmoVkVg1gDw/nq/Tcy92p9trSevgS9vLrLO2KU
	 VsibLrNv05WVkaxduZaHUAw2zGxKpgXzEym/W49+qG48FK8dOuM5UEq7TAU6ZjpxJZiOd
	 lYW7J4bn+qSQxV8rP8/C9/EcqyuVhDqx7v97W5U68yAq8SZ6axEuH94brT3f6YPPH2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817135;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UPge/Q+OjQ6E97jOI/D4Y9Q3g5lNX7q6WTzoQZOpVZk=;
	b=l7QqpidzI1XSCHKFgzfVXRyMiztSiOnI7i+NKNcOKuPJIVSvLVyuF8yEI/qO+u5J5xQN
	 O6TnngrvnQEa8NoHhN//09kx2mF1AdTGfwo7P2cLiPK6Nh/Jf/9x08CZIifcuJnVEHSAm
	 CdRCk5RNNVdmlM8cmAygBROe3ptj2wIKcVs5jDkHXUWN1ljlwYPn1tBkZiuunT87ZfkPU
	 Om8osV1Augmkmyi1PJAi0SLan4/tiTCwzITrf3IVtCumYMocVlB5v9JI5u6LwSaWbd4Xb
	 v9UGWc3zng3iRhv3p7ZQ6+YTwpmb7jALlviQdZYEBOQW4PpqR5pXRltlA/UULAsNbMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSJk4rs9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA589606A32D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 11:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSJk4rs9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69ACF1F00A10
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 11:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817135;
	bh=UPge/Q+OjQ6E97jOI/D4Y9Q3g5lNX7q6WTzoQZOpVZk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OSJk4rs9tcJE4PK0lRxBEOstaajrcFMwtrMw7VI2e0EbKJryVjALkZHPmB4dc+o8V
	 LxLYBDgRc4EdQZm7KzaCb0+BqQ9QCk+ttmn97UqBq+CEF0aPMbLClzX+QubOgfTpnu
	 74FND4ebcM+VaDNoUDeeLsWfsCNzNrT0ORBmKVHHrelPiT/Zb4i2ACFUiKUrSZTBLO
	 GO5Wj3t4TE72Q8wAqJMN/i7oclPHRkdFQxVIRKd75vjTkPNBVcMmdLa3F/321Be9Vc
	 Hd1PxxWAqM8xSlBpnKKHH2RtOZEX5QIM5F/LRNHPFW+1SpifUNOTaGkRCpd8DrBmqs
	 ntq/9BLFDX9tg==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso7590071fa.1
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 03:52:15 -0800 (PST)
X-Gm-Message-State: AB4q+uEpu4F+9WxFVF4mP+tOBN//i66pMNW6vj8EGPmypzNjP6VfJ1KO
	7DDBP51a2rHM3o4VVgraA6NXMcH9aZYWvAVUtNonFF0RW+D/xwEMA6cSkZ61UuJuhcK/bGfBbfP
	Ax+m5IAzDp9sjN7tiYHUhCa0n6UsFjTI=
X-Received: by 2002:a05:6512:15a8:b0:5c0:a57:b67 with SMTP id
 2adb3069b0e04-5c3b4c27ed3mr700766e87.58.1796817133861; Wed, 09 Dec 2026
 03:52:13 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209110327.3146082-1-johannes.thumshirn@wdc.com>
In-Reply-To: <20261209110327.3146082-1-johannes.thumshirn@wdc.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 9 Dec 2026 11:51:37 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5BkqZOBhA+UkOCwusmdzoVLrZ52zWU9JLxupsHpxNUpA@mail.gmail.com>
X-Gm-Features: Aa3M54oRg2wrJuuzboMCIZiuovMYlxeKNPhSkY1WqwnQW6E7A_AmfZ05q6VXwpI
Message-ID: <CAL3q7H5BkqZOBhA+UkOCwusmdzoVLrZ52zWU9JLxupsHpxNUpA@mail.gmail.com>
Subject: Re: [PATCH v2] btrfs: fix circular dependency between cleaner and
 delayed iputs
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Naohiro Aota <naohiro.aota@wdc.com>, Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
	Filipe Manana <fdmanana@suse.com>, Qu Wenruo <wqu@suse.com>, Boris Burkov <boris@bur.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:05=E2=80=AFAM Johannes Thumshirn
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

Ok, so now it's clear what the dependency is.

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
> Run delayed iputs queued while waiting in btrfs_wait_on_delayed_iputs()
> itself, and only wait for the ones other tasks are already running.
>
> Fixes: 034f784d7cab ("btrfs: replace cleaner_delayed_iput_mutex with a wa=
itqueue")
> Reported-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>
> Changes to v1:
> - Reworded Changelog
> - Fixed Shinichiro's email address
> - Fixed Fixes: line
> - Don't use list_empty_careful() but use a helper taking
>   delayed_iput_lock
>
>  fs/btrfs/inode.c | 32 ++++++++++++++++++++++++--------
>  1 file changed, 24 insertions(+), 8 deletions(-)
>
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 9f75a0bef4e4..276671740108 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -3595,6 +3595,7 @@ void btrfs_add_delayed_iput(struct btrfs_inode *ino=
de)
>         ASSERT(list_empty(&inode->delayed_iput));
>         list_add_tail(&inode->delayed_iput, &fs_info->delayed_iputs);
>         spin_unlock_irqrestore(&fs_info->delayed_iput_lock, flags);
> +       cond_wake_up(&fs_info->delayed_iputs_wait);

So as Sashiko points out, this can be overkill, waking everyone on
every new delayed iput.

>         if (!test_bit(BTRFS_FS_CLEANER_RUNNING, &fs_info->flags))
>                 wake_up_process(fs_info->cleaner_kthread);
>  }
> @@ -3645,24 +3646,39 @@ void btrfs_run_delayed_iputs(struct btrfs_fs_info=
 *fs_info)
>         spin_unlock_irq(&fs_info->delayed_iput_lock);
>  }
>
> +static bool delayed_iputs_done_or_queued(struct btrfs_fs_info *fs_info)
> +{
> +       bool ret;
> +
> +       spin_lock_irq(&fs_info->delayed_iput_lock);
> +       ret =3D atomic_read(&fs_info->nr_delayed_iputs) =3D=3D 0 ||
> +               !list_empty(&fs_info->delayed_iputs);

So this confuses me: don't we want to stop when there are no more delayed i=
puts?
That is, when the list is empty?

> +       spin_unlock_irq(&fs_info->delayed_iput_lock);
> +
> +       return ret;
> +}
> +
>  /*
>   * Wait for flushing all delayed iputs
>   *
>   * @fs_info:  the filesystem
>   *
> - * This will wait on any delayed iputs that are currently running with K=
ILLABLE
> - * set.  Once they are all done running we will return, unless we are ki=
lled in
> - * which case we return EINTR. This helps in user operations like falloc=
ate etc
> - * that might get blocked on the iputs.
> + * This will wait on delayed iputs that are currently running with KILLA=
BLE set.
> + * Delayed iputs queued in the meantime are run here, not left to the cl=
eaner,
> + * which may itself wait for space reclaim done by the caller. Once all =
done
> + * return, unless we're killed. In this case return EINTR.
>   *
>   * Return EINTR if we were killed, 0 if nothing's pending
>   */
>  int btrfs_wait_on_delayed_iputs(struct btrfs_fs_info *fs_info)
>  {
> -       int ret =3D wait_event_killable(fs_info->delayed_iputs_wait,
> -                       atomic_read(&fs_info->nr_delayed_iputs) =3D=3D 0)=
;
> -       if (ret)
> -               return -EINTR;
> +       while (atomic_read(&fs_info->nr_delayed_iputs)) {
> +               btrfs_run_delayed_iputs(fs_info);
> +               if (wait_event_killable(fs_info->delayed_iputs_wait,
> +                                       delayed_iputs_done_or_queued(fs_i=
nfo)))
> +                       return -EINTR;

So as Sashiko pointed out in both versions, we should check for
pending fatal signals and stop.

Also, I think should be solved in a much simpler way:  simply remove
the call to btrfs_wait_on_delayed_iputs() in flush_state().
There we simply run all the delayed iputs we have at the moment. Such
a wait isn't necessary because it could theoretically cause an
infinite loop.

> +       }
> +
>         return 0;
>  }
>
> --
> 2.56.1
>
>
