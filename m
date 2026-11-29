Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956359;
	b=ucIs46E28PGeQvUHvrqjwQuYZ3QckF56+8eyB/OGN4kMkqsT2c78+gfBSNfXwN1X1uCx
	 dTvckXnoR+fOnIkzpDMogxAMYCD8x2H3LhcpD9Tba9oT9M1b6v0iTKmY+8Qj3XnpJ6yNz
	 S2akJUhSRBjnh4zUIg2qZMTmvuB1qfK7LtU1mYn7DpHwMO2MNqztM5JwcT8XFNGz7dpMJ
	 WGiKojfxiKLC1oSiFyLKNvisSFuxn8DryPVq7NBaewEp2MtzKow90k5+B/mq2Z3JIbjIq
	 o7VudYtbgCWYPghySooAjjq+kYv6FBmnjFQmKgE06SjvXlR3SOHYUnrCyVamvhzdHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956359;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0lhJom/IXqYqVaM2+pKPQ1lxDKCqfAnuHd1N6lMbjBo=;
	b=dvQcHNtXNKP8Fo3JEy2rTjsWJfU+JQ1uNCt3cq66riuCzbkDueDxgCN5BQKHChtr4aUU
	 cJJY+tIrvrMBxYod+gHjqvn9QUVPSiK79jjCao8xDawc20mcULdr58HtcMpaktdfEB9R2
	 3KCap/kErnUYjSCEPlu538eWP6duFEHP0zIj7lfbuU8i0jkM7ohLTS0o7BHd/2r/TYrI5
	 d4lgcMECiFVlArEhQ2nPYjszZZEnpuERz6WYbdiuq9XjIy2a1XCMPOvL5kRfyGTryBekW
	 yCVCAx8GEGgb1TBvWbJUO01ANkbn5KUgQc/FOjdUHTk6l925k1uAJTnh04kzWZscSzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aa/8t306";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84579606A31C
	for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 12:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aa/8t306
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B13E1F00897
	for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 12:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956359;
	bh=0lhJom/IXqYqVaM2+pKPQ1lxDKCqfAnuHd1N6lMbjBo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aa/8t306Wl0e6RV9X9+zp/Ff5nwMQsRSPtGfpdpYhDTB9fhqYMmXBPnexrbWomfYd
	 bw1DITO0e7wGKbBdAk6UyJqjAfFcnDBv41U7kQZQQJgmh5euGSvNYX3KJjaxhhK+Qc
	 6COrqcqxe8c5Wj1BCzQRB5/IybxyPiqOEyY9XVHKqd6RHE6n6Qz7eAjed2EwRIbAoO
	 NbuPvTTpr3aBbZVaVEPbKokZwbM9wQz/brHUfE0dBF7S9xeUEFIybMtwRl0/JtJAiE
	 ODuqwtbMR5/och6bFgDb2sZ369zdCTKI4h2wwmOFarN28Edn87S8C2ExHi1eBKx5Wr
	 qLVLHTvfxsAzw==
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5eae1276409so3326443e0c.3
        for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 04:45:59 -0800 (PST)
X-Gm-Message-State: APuU4Z9UgypX/taeNsY0hTc+4DDpmSsrZV7bpWQ4xdghtygu5eF2h1Jh
	R4Sj+dNVWIccvAKklk4ohfdegJss2K/JsH/YaNCwTKH+XWo6ADE/F22MKir0+57phbdPE6rxj71
	1Im/RzW52QeNicqhaXu7WWsE6nc/Sqic=
X-Received: by 2002:a05:6123:10b:b0:5ea:c6c1:8dd4 with SMTP id
 71dfb90a1353d-5ee8aea6de3mr18173303e0c.5.1795956358363; Sun, 29 Nov 2026
 04:45:58 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128210407.26387-1-mumer.mobi@gmail.com>
In-Reply-To: <20261128210407.26387-1-mumer.mobi@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 29 Nov 2026 12:45:22 +0000
X-Gmail-Original-Message-ID: <CAL3q7H6L6tbqJbBAszJTts-PsJs24PcpKXWbhQ7kOQ2jw23ueg@mail.gmail.com>
X-Gm-Features: Aa3M54rD6gAn3gCTBRQ2LY0qvekHNbwhHMCvVn5m2WjADL8bNWRIsd8-LVCSa2Q
Message-ID: <CAL3q7H6L6tbqJbBAszJTts-PsJs24PcpKXWbhQ7kOQ2jw23ueg@mail.gmail.com>
Subject: Re: [PATCH] btrfs: don't count skipped extent maps towards the fast
 fsync limit
To: Muhammad Umer <mumer.mobi@gmail.com>
Cc: linux-btrfs@vger.kernel.org, dsterba@suse.com, mason@kernel.org, 
	fdmanana@suse.com, wqu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 9:04=E2=80=AFPM Muhammad Umer <mumer.mobi@gmail.com=
> wrote:
>
> Commit 4ef2c403d24c ("btrfs: increment extent count once when logging
> extents during fast fsync") dropped the second increment of num and
> halved the limit to 16K. That keeps the limit for extent maps that get
> logged, but the remaining increment happens before the generation check,
> so extent maps from past transactions, which are skipped, now count
> against a limit half the size.
>
> Those extent maps stay on modified_extents until the next fsync, so a
> file with more than 16K extent maps written since its last fsync, in
> previous transactions, now gets -EFBIG and a full transaction commit on
> fsync. Before that commit the same happened only above 32K.
>
> Move the check after the skips, so only extent maps we are going to log
> count.

No we don't want that.
If there are many extent maps from past transactions, we spend a lot
of time processing them, which has several consequences:

1) We waste CPU time;
2) We hold the inode's extent map tree for too long, blocking concurrent re=
ads.
3) We hold the log transaction for long, delaying concurrent fsyncs
trying to sync the log.
etc

That processing must be bounded.

>
> Reproducer: write a file densely and fsync it, overwrite N 4K blocks at
> an 8K stride, sync, then overwrite one block and fsync. Transaction
> commits during the last fsync:
>
>   N        v6.18   v7.4-rc3   v7.4-rc3 + this patch
>   15000    0       0          0
>   18000    0       1          0
>   31000    0       1          0
>   34000    1       1          0

We can always create a "reproducer" that results in transaction
commits, regardless of whether we use the old 32K limit, the new 16K
limit, or some other limit.

>
> Fixes: 4ef2c403d24c ("btrfs: increment extent count once when logging ext=
ents during fast fsync")

A Fixes tag is for functional issues or severe enough performance regressio=
ns.

What you are trying to "fix" here is avoiding a transaction commit for
a scenario that is very unlikely to happen in practice.
Did you observe an actual performance regression with a real workload
or did you just analyze this with an LLM/AI and decided it must be a
bug?

16K is a fairly large limit and unlikely to be hit in real workloads.
But if we hit this limit often enough in the real world, it would be
better to bump 16K to some higher value.
Falling back to a transaction commit for extreme scenarios is not
necessarily a bad thing.


> Signed-off-by: Muhammad Umer <mumer.mobi@gmail.com>
> ---
> Also tested on 7.2.15 with 4ef2c403d24c backported: commits during the
> final fsync were 0/0/1/1/1/1 for N =3D 8000, 15000, 18000, 25000, 31000,
> 34000 without this patch, and 0 at every size with it.
>
> With this patch extent maps from past transactions don't count at all,
> so N =3D 34000 no longer commits either (v6.18 did). Happy to keep them
> counted against the old 32K limit instead if that is preferred.
>
> Reproducer: https://github.com/mumer2834/btrfs-fsync-efbig-repro
>
>  fs/btrfs/tree-log.c | 20 +++++++++++---------
>  1 file changed, 11 insertions(+), 9 deletions(-)
>
> diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
> index 62d94d1a0..f69d25692 100644
> --- a/fs/btrfs/tree-log.c
> +++ b/fs/btrfs/tree-log.c
> @@ -5344,11 +5344,21 @@ static int btrfs_log_changed_extents(struct btrfs=
_trans_handle *trans,
>
>         list_for_each_entry_safe(em, n, &tree->modified_extents, list) {
>                 list_del_init(&em->list);
> +
> +               if (em->generation < trans->transid)
> +                       continue;
> +
> +               /* We log prealloc extents beyond eof later. */
> +               if ((em->flags & EXTENT_FLAG_PREALLOC) &&
> +                   em->start >=3D i_size_read(&inode->vfs_inode))
> +                       continue;
> +
>                 /*
>                  * Just an arbitrary number, this can be really CPU inten=
sive
>                  * once we start getting a lot of extents, and really onc=
e we
>                  * have a bunch of extents we just want to commit since i=
t will
> -                * be faster.
> +                * be faster.  Only count extents we are going to log, ex=
tent
> +                * maps from past transactions are skipped above at no co=
st.
>                  */
>                 if (++num > SZ_16K) {
>                         list_del_init(&tree->modified_extents);
> @@ -5356,14 +5366,6 @@ static int btrfs_log_changed_extents(struct btrfs_=
trans_handle *trans,
>                         goto process;
>                 }
>
> -               if (em->generation < trans->transid)
> -                       continue;
> -
> -               /* We log prealloc extents beyond eof later. */
> -               if ((em->flags & EXTENT_FLAG_PREALLOC) &&
> -                   em->start >=3D i_size_read(&inode->vfs_inode))
> -                       continue;
> -
>                 /* Need a ref to keep it from getting evicted from cache =
*/
>                 refcount_inc(&em->refs);
>                 em->flags |=3D EXTENT_FLAG_LOGGING;
> --
> 2.53.0
>
>
