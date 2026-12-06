Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585861;
	b=syY22gDPuPoAxi6yLrssqtYPmFgTVGQomMyzpH1sKuBUCfO2VSiQo8H6qfh+naRsCo6s
	 Pzl6oMQ83MiiCCB0wD0Jm6P3o84rueKLTTJ+9qjacaLoTNMFSaKAtR2aQlCQ6MegAq/qH
	 V+A66B5TzVd3DwIvAcbJx0aexRZSfS2VvtR/qjmG+7yyDWs0Z050VZeqXyA1Djtx0xHAN
	 2/9Ozbu/mwOZuJN11EUJHM6IKWsHKiaEKN67ny2n4Dwf77H5+nJEHoS9QRp0wf4PYAd0l
	 Y2JUP5l7YrYJWGU5wc2YMQUJsAJLcZikG1IbY6OH9ljyYnW2k8f6sYuO9hL875X3BzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585861;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=colMRYkoP1iNxXpMprITtyRSMUJlHQQJ8yV+C3AkGcM=;
	b=whaU4dQm7NRK70RjA/nZm5+6ZZqajO5KiOhALHJVdLnIxpGzuV/+ipJAm8usANheBT2G
	 qF+zNPM/O9/Rlwdp4Gcg8xDJBOq3ozEgbR/uZsKYVROvJeBE2xuWfYqR/zyuC2G1cF7rl
	 YjgNq80GMsxIFN6lDkv2Rn0ySvuAO1CcOq0U8esLthvRnfaSHoE0dE71fZW/XD5lFfE/V
	 kt9svzTtn7zWkN6hs7FczzxaPe2xhEU41xVnO21mjmdd9r8rRhinIz3KPLhIn2kTAXruV
	 bElvOGXH+kVDa11WO2VqRkutCPjpsiqrmgLKm+9yugTOm0mztQ2WA5fTofJ0MYx5SGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYuiymSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7A7606A334
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYuiymSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AD851F00A21
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585861;
	bh=colMRYkoP1iNxXpMprITtyRSMUJlHQQJ8yV+C3AkGcM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FYuiymStfy1glklxomx+KawaMvaVGywHCHgzeZN9VR05RZsCm4kxuEKxWzHuMR7qb
	 tFbzF7XerTQEYG17VBSja2wRaP61mGANN9EB44oXunS4XDK0y81GbHAjjjG37SoY5D
	 rgfSJVkS+QE3bcF9IAsFlxAj7cmSszB/sd6bLzHD3Q1rmynrHLzC/GNP3fBT+0KMoK
	 K/W2JMDXjxKHim76tvFyGzCjkthk8IeZBemti53b0v2rv+8I4CXj8Tdzwx+5JZM0ar
	 Y2m1i5L2ZtCEN9NVA++/vWN921VdUoR/3Re7R/W/1XBl5eenlYsxhvehe+tpFxuXFz
	 qsmsLw/9v5ozA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3974c774fso456185e87.3
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 11:37:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFOLcaNHoFKXfzv0YcZ7pH2Ms+ycCXKK7Xetg19wcU4SY2AMlbeAbDh84qzFcxac17I8hXPxU9rlv3mEw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFdKPH7w84BHbCDe7HnF8njhadRo13pcGqSV4rzUtnswWENV0LV
	GkLlyHACbrighFjhplibON7ZvMNd0GveEYbVzKWMDNhOTxzO//krLXK2b68QKVEy29rxRlgV9Yy
	scTopQaxyMlCjPZY/b7Qf4gTLIJe5h4k=
X-Received: by 2002:a05:6512:2255:b0:5c3:9900:4d36 with SMTP id
 2adb3069b0e04-5c399004e9emr483107e87.23.1796585859761; Sun, 06 Dec 2026
 11:37:39 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHk-=wj=0HmkDTTNoa-BrzVs3cTM_S8r=NnabGGRw35Pbrfy-A@mail.gmail.com>
 <68efd4e3-bf51-4f2f-a43c-8db5b7065c11@suse.com> <CAHk-=wgjkTp3HkMxgECWqGFRDWshvUnErW1h_+A95R2ED7Zcww@mail.gmail.com>
 <CAHk-=wjBDw4fSAkFjJhqnF55i0Nim6exWqTbWBcWiddwDhH8Ew@mail.gmail.com> <CAHk-=wjm7K060OUBcTW15043NoOA58R0MTcupNDwnNo_k-xswA@mail.gmail.com>
In-Reply-To: <CAHk-=wjm7K060OUBcTW15043NoOA58R0MTcupNDwnNo_k-xswA@mail.gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 6 Dec 2026 19:37:03 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4k3O0kaCTHx0RW0DV-CPvsruPzJjvTn-hQO=vxqz8ohw@mail.gmail.com>
X-Gm-Features: Aa3M54qbCIvkXQLDq-C4_RXn_QXYGNkKD-WmhKqCKwxAnLsg0DYkLlbBJVgH5dI
Message-ID: <CAL3q7H4k3O0kaCTHx0RW0DV-CPvsruPzJjvTn-hQO=vxqz8ohw@mail.gmail.com>
Subject: Re: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_root
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:27=E2=80=AFPM Linus Torvalds
<torvalds@linux-foundation.org> wrote:
>
> From: Linus Torvalds <torvalds@linux-foundation.org>
> Date: Sat, 5 Dec 2026 13:20:14 -0800
> Subject: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_r=
oot
>
> That pre-allocation only exists because the function used GFP_ATOMIC
> when inserting the xarray entry in the past due to running under the
> btrfs inode_lock spinlock.  See commit 310b2f5d5a94 ("btrfs: use an
> xarray to track open inodes in a root") that introduced the code.
>
> But that spinlock was then removed in commit e2844cce75c9 ("btrfs:
> remove inode_lock from struct btrfs_root and use xarray locks") and the
> separate xa_reserve() call makes no sense any more.  Remove it, along
> with the now pointless 'prealloc' argument.

Indeed, it seems I forgot to remove that in e2844cce75c9 ("btrfs:
remove inode_lock from struct btrfs_root and use xarray locks").

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

>
> This was found because the code got the the xa_lock spinlock twice as
> much as it really needed, and it showed up in profiles.
>
> Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
> ---
>
> Ok, sending this out as base64-encoded certainly seemed to work, and
> lore is happy with it. But it makes it a completely unreadable mess
> for any human dealing with raw mailboxes.
>
> And some testing seems to have figured this out: gmail does not
> honor RFC3676, and thinks that text/plain is reflowed by default.
>
> But saying "format=3Dfixed" - which is the actual *real* default by
> the standard - does seem to make gmail finally get it right in some
> limited testing.
>
> So maybe this works. And maybe somebody inside gmail should be
> reading some actual SMTP standards instead of chewing on those
> interesting-tasting mushrooms.
>
>  fs/btrfs/inode.c | 15 ++++-----------
>  1 file changed, 4 insertions(+), 11 deletions(-)
>
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 95c9530554d0..65e1c9cd7f2b 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -3946,7 +3946,7 @@ static int btrfs_init_file_extent_tree(struct
> btrfs_inode *inode)
>         return 0;
>  }
>
> -static int btrfs_add_inode_to_root(struct btrfs_inode *inode, bool preal=
loc)
> +static int btrfs_add_inode_to_root(struct btrfs_inode *inode)
>  {
>         struct btrfs_root *root =3D inode->root;
>         struct btrfs_inode *existing;
> @@ -3956,18 +3956,11 @@ static int btrfs_add_inode_to_root(struct
> btrfs_inode *inode, bool prealloc)
>         if (inode_unhashed(&inode->vfs_inode))
>                 return 0;
>
> -       if (prealloc) {
> -               ret =3D xa_reserve(&root->inodes, ino, GFP_NOFS);
> -               if (ret)
> -                       return ret;
> -       }
> -
> -       existing =3D xa_store(&root->inodes, ino, inode, GFP_ATOMIC);
> +       existing =3D xa_store(&root->inodes, ino, inode, GFP_NOFS);
>
>         if (xa_is_err(existing)) {
>                 ret =3D xa_err(existing);
>                 ASSERT(ret !=3D -EINVAL);
> -               ASSERT(ret !=3D -ENOMEM);
>                 return ret;
>         } else if (existing) {
>                 WARN_ON(!(inode_state_read_once(&existing->vfs_inode) &
> (I_WILL_FREE | I_FREEING)));
> @@ -4186,7 +4179,7 @@ static int btrfs_read_locked_inode(struct
> btrfs_inode *inode, struct btrfs_path
>
>         btrfs_sync_inode_flags_to_i_flags(inode);
>
> -       ret =3D btrfs_add_inode_to_root(inode, true);
> +       ret =3D btrfs_add_inode_to_root(inode);
>         if (ret)
>                 goto out;
>
> @@ -6791,7 +6784,7 @@ int btrfs_create_new_inode(struct
> btrfs_trans_handle *trans,
>                 }
>         }
>
> -       ret =3D btrfs_add_inode_to_root(BTRFS_I(inode), false);
> +       ret =3D btrfs_add_inode_to_root(BTRFS_I(inode));
>         if (WARN_ON(ret)) {
>                 /* Shouldn't happen, we used xa_reserve() before. */
>                 btrfs_abort_transaction(trans, ret);
> --
> 2.56.0.313.g975a75ca90
>
