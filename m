Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352670;
	b=yFlYLEQe8tMR2kvNUVeVOrJNK/6LBaTFMLJgAUIBiJ4ubgOG6Dw2hhWZXYQQBKzCjwm5
	 mrPBM+bbjVhCsH7YLTUSHunxRBOsRtjYLcpNWqmYl0YQx/PccXaDQNsTyU2UFrvmge6Kb
	 +GRnD9xgacr6TQi+P3WjuDF/sDPV003yWxI566DtLJCj2Jsj2XL8xvMcBj+XSYO9IHx6g
	 0Q30IOFCwF9aTWwo4Ldw+21nVEMo5sZ77dIZQGVX8Odo6tDWD8j6Zp7D+vNpJMfZuRzeV
	 Q48Py0QhbZsngjhBb8x3FW7GUf5CROi5lYsg3aAXiZo4pOqtfmf86t5i3cEuOujvTkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352670;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5lxRM6mHepPCoE3cJRvQsjOS9jw53hLD5pJRrBm/K6o=;
	b=V2OHSNPAMWY1gmEGU8cjMkRTm4QHg/zs9+voa6e4GsuNnEno3WPIDt67gHAm4ez9zemP
	 URorXk8JeadvYXW+WjhgL12CCrSHvdxtqbDXC6Y3pxPDXF/+Yftn+hbxb1DjCV7eCGXu6
	 k8uU3I8VoZ3q15e1yMRIanNOP1xy5F+J9CpTaz1ykB95g+dR/T1450WL/KyWWhntXdAZ1
	 HkOjNxh0DCO9J2QW8Zzql23NSC9viKBGVKi9grNfxMZr91HLyc/2tf8jHDcs1ah0PcAmc
	 vS+4BIdqN0gm2/fUaJuLr3tPBkGXgiArt5bZOsII/ZimlCV0vm5D9/Gw1PbyEiCXRWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNNpNBbh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1367606A31F
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNNpNBbh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDAC11F01567
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352669;
	bh=5lxRM6mHepPCoE3cJRvQsjOS9jw53hLD5pJRrBm/K6o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oNNpNBbhSSWQLz/Fvjv7d143Ki/bxD8FOMC1wldXtSQ9NZnoCn8Pg2WwzYwjfc8kG
	 6IKEeBtIpoguPZQHv1ujKKsQWf7M9hcxLqV3RaLOX1wC3kFQ+K5Mp6nTXnFHjp3QNY
	 5pQmXNLNLtRZxKRFgXCRo93ol/rd1+XDylv/oylkmqd/4t1bCZMIhxMLbKtc+sAIFw
	 CgDl8c6GoBNmM3UdfTiIfSmi/dKBaLF9Ijni2IFAHmsK8EHUW8P7x0Q2XUiMRLhLzz
	 D85tpnwA6c7Dng/yN1tSzSdW8GJeZfa818KUPuhZbE/J/M+J/qJxdjGZqEVbslgKNm
	 1UzkMraNP+7SA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so550431e87.3
        for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:37:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHXqFW97iJcO+hUs1B6NpEUfvgQjLmURk05ud2Ge+KuY+LYxrT2L6XviHUGJFFhS8naRYTRCuMP3GgkVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHl6diUEi6H6yJzn49pu2NjE6VjY+rxCNDMSzW9en9vff4Mloa0
	HIO3pAuRWH+jsJrLVsUmQNILSazZP1teBDbWKDfCAcO0/9IM5+Giqsqb6mYU9DvKI0EZv8RT0VT
	80kmgQnkcOaT6r6dbNq+eCr6t16Zpsd4=
X-Received: by 2002:a05:6512:3b93:b0:5c3:a0f1:c37 with SMTP id
 2adb3069b0e04-5c53f096f9emr1078727e87.50.1797352668016; Tue, 15 Dec 2026
 08:37:48 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121513-creative-circus-9015@gregkh> <20261215145612.1295861-1-neelx@suse.com>
In-Reply-To: <20261215145612.1295861-1-neelx@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Tue, 15 Dec 2026 16:37:11 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5H3gwB8LGTBUkW8Z44Bj_pk6AYzFhqipfJPO9DF=2ojA@mail.gmail.com>
X-Gm-Features: Aa3M54qJeGq65xhJvtK6V6zisSiq7eDTk4UXi3FPGXsodHBjqGIvI5EBxl_nzEw
Message-ID: <CAL3q7H5H3gwB8LGTBUkW8Z44Bj_pk6AYzFhqipfJPO9DF=2ojA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
To: Daniel Vacek <neelx@suse.com>
Cc: gregkh@linuxfoundation.org, Chris Mason <clm@fb.com>, 
	Josef Bacik <josef@toxicpanda.com>, David Sterba <dsterba@suse.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Filipe Manana <fdmanana@suse.com>, Omar Sandoval <osandov@fb.com>, 
	PeterNaulls@eaton.com, stable@vger.kernel.org, wqu@suse.com, 
	linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:56=E2=80=AFPM Daniel Vacek <neelx@suse.com> wrote=
:
>
> Peter reported [1] that running multiple RR tasks doing sync() on fully
> preemptible kernel may starve other/normal sync() tasks due to
> fs_info::trans_lock turned into rt_mutex.
>
> This is caused by RR tasks contending over the mutex with priority over
> other tasks, which in turn lack progress and they are no longer able to
> remove TRANS_STATE_COMPLETED transactions from the fs_info::trans_list.
>
> The offenders start looping in wait_for_commit() expecting the completed
> transactions to get off the trans_list but since they're bouncing the
> trans_lock the tasks with other/normal priority which are about to delist
> such transactions never get a chance to do so due to lower priority.
>
> A simple reproducer can be found in the mentioned email thread [1].
>
> The situation can be resolved by boosting the priority of the starved
> tasks or dropping priority of the offenders. Thought this fix prevents
> the situation from happening in the first place. We simply delist the
> transactions before changing them to completed state. That breaks the
> loop condition.
>
> [1] https://lore.kernel.org/linux-btrfs/SJ0PR17MB4288C46458DCE2C015839D0F=
BB9E2@SJ0PR17MB4288.namprd17.prod.outlook.com/
>
> Reported-by: Naulls, Peter <PeterNaulls@eaton.com>
> Fixes: 5fd76bf31ccfe ("btrfs: fix relocation crash due to premature retur=
n from btrfs_commit_transaction()")
> CC: stable@vger.kernel.org # 5.15+
> Tested-by: Naulls, Peter <PeterNaulls@eaton.com>
> Reviewed-by: Qu Wenruo <wqu@suse.com>
> Signed-off-by: Daniel Vacek <neelx@suse.com>
> Signed-off-by: David Sterba <dsterba@suse.com>
> (cherry picked from commit 6b456f4640f5319f1f3223cba5faddb5970ae809)
> Signed-off-by: Daniel Vacek <neelx@suse.com>

Why are you sending this again?

It's in v7.4-rc5+, with the stable tag and so on.
There's also a repeated Signed-off-by tag in this submission.

Or is this meant to be sent to a specific stable branch where the
original patch does not apply?

> ---
> cherry-pick: A simple prototype change:
>
> --      btrfs_cleanup_one_transaction(trans->transaction);
> +-      btrfs_cleanup_one_transaction(trans->transaction, fs_info);
> -+      btrfs_cleanup_one_transaction(cur_trans);
> ++      btrfs_cleanup_one_transaction(cur_trans, fs_info);
>
> ---
>  fs/btrfs/disk-io.c     | 18 +++++++-----------
>  fs/btrfs/transaction.c | 15 +++++----------
>  2 files changed, 12 insertions(+), 21 deletions(-)
>
> diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> index c6b43e61460f..b5781ff4c813 100644
> --- a/fs/btrfs/disk-io.c
> +++ b/fs/btrfs/disk-io.c
> @@ -4178,10 +4178,6 @@ static void warn_about_uncommitted_trans(struct bt=
rfs_fs_info *fs_info)
>                            trans->transid, dirty_bytes);
>                 btrfs_cleanup_one_transaction(trans, fs_info);
>
> -               if (trans =3D=3D fs_info->running_transaction)
> -                       fs_info->running_transaction =3D NULL;
> -               list_del_init(&trans->list);
> -
>                 btrfs_put_transaction(trans);
>                 trace_btrfs_transaction_commit(fs_info);
>         }
> @@ -4848,7 +4844,13 @@ void btrfs_cleanup_one_transaction(struct btrfs_tr=
ansaction *cur_trans,
>                                      EXTENT_DIRTY);
>         btrfs_destroy_pinned_extent(fs_info, &cur_trans->pinned_extents);
>
> -       cur_trans->state =3DTRANS_STATE_COMPLETED;
> +       spin_lock(&fs_info->trans_lock);
> +       if (cur_trans =3D=3D fs_info->running_transaction)
> +               fs_info->running_transaction =3D NULL;
> +       list_del_init(&cur_trans->list);
> +       spin_unlock(&fs_info->trans_lock);
> +
> +       cur_trans->state =3D TRANS_STATE_COMPLETED;
>         wake_up(&cur_trans->commit_wait);
>  }
>
> @@ -4884,12 +4886,6 @@ static int btrfs_cleanup_transaction(struct btrfs_=
fs_info *fs_info)
>                 }
>                 btrfs_cleanup_one_transaction(t, fs_info);
>
> -               spin_lock(&fs_info->trans_lock);
> -               if (t =3D=3D fs_info->running_transaction)
> -                       fs_info->running_transaction =3D NULL;
> -               list_del_init(&t->list);
> -               spin_unlock(&fs_info->trans_lock);
> -
>                 btrfs_put_transaction(t);
>                 trace_btrfs_transaction_commit(fs_info);
>                 spin_lock(&fs_info->trans_lock);
> diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
> index ea0382b1a8b3..c430f70799f6 100644
> --- a/fs/btrfs/transaction.c
> +++ b/fs/btrfs/transaction.c
> @@ -2091,12 +2091,7 @@ static void cleanup_transaction(struct btrfs_trans=
_handle *trans, int err)
>
>         spin_unlock(&fs_info->trans_lock);
>
> -       btrfs_cleanup_one_transaction(trans->transaction, fs_info);
> -
> -       spin_lock(&fs_info->trans_lock);
> -       if (cur_trans =3D=3D fs_info->running_transaction)
> -               fs_info->running_transaction =3D NULL;
> -       spin_unlock(&fs_info->trans_lock);
> +       btrfs_cleanup_one_transaction(cur_trans, fs_info);
>
>         if (trans->type & __TRANS_FREEZABLE)
>                 sb_end_intwrite(fs_info->sb);
> @@ -2588,6 +2583,10 @@ int btrfs_commit_transaction(struct btrfs_trans_ha=
ndle *trans)
>                 btrfs_clear_space_info_full(fs_info);
>
>         btrfs_set_last_trans_committed(fs_info, cur_trans->transid);
> +
> +       spin_lock(&fs_info->trans_lock);
> +       list_del_init(&cur_trans->list);
> +       spin_unlock(&fs_info->trans_lock);
>         /*
>          * We needn't acquire the lock here because there is no other tas=
k
>          * which can change it.
> @@ -2596,10 +2595,6 @@ int btrfs_commit_transaction(struct btrfs_trans_ha=
ndle *trans)
>         wake_up(&cur_trans->commit_wait);
>         btrfs_trans_state_lockdep_release(fs_info, BTRFS_LOCKDEP_TRANS_CO=
MPLETED);
>
> -       spin_lock(&fs_info->trans_lock);
> -       list_del_init(&cur_trans->list);
> -       spin_unlock(&fs_info->trans_lock);
> -
>         btrfs_put_transaction(cur_trans);
>         btrfs_put_transaction(cur_trans);
>
> --
> 2.53.0
>
>
