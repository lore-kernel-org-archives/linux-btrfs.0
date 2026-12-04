Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426685;
	b=fQ8QUcG7jTT+GVFwulyW6M+1hDwL0rk3u8K87Hw6K4IhG4eBoofP78qRUhm89D018R5Z
	 1f6OLFHunL1U2HVUHCu+Yr7vpG0jI/D4ePagXLDY93bOLtCClzu1WkvKg6uKe0Kh+FuuF
	 NneXylN3QmP6b/j4Tbh7kWZmMHnI4uWbX/zE57BW94fu/y9CqsKLNEYrUY8LSlCI5CT6Q
	 yHRVe8KV/vtJgSVEjtN5JOJSiRX+mq2u/TWzS2RaV+rejsNWctjCv5gmCTmp3hyc+NPXh
	 NKylqSgVEQKKi/hkYMzgv8fS9w3+xkqzqgV9Y2gwiva24ESH7BL3qujYa1UOQLBNZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426685;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JG7yzQU60P2mOhT3fVtnqVJHOKaTh82zle1RG4sWiMU=;
	b=ype6JofvUrtEqBdVcMpjs6+wIB+moaPmB3mO8Alrj8sMIywD58j/b2bK0biBrkjONsp1
	 HaYFYTgfuqBmqLCkEfCceIBhtbxPFJ9/cPPd9hbllpZ6f3Lvl0Xuh1s8VbDeH7zYnsQNV
	 cdNm0eQ+tuZzAhAG9gGlz4eaENF00/Buw0G9uHPARx6PD7ld6mlSNgSvB0b/P3fooaT2d
	 CMJNVwxeO8CfgoXXb1MZWc6UQZv8DTFBNhwIopuogMwnYNCwVrBUVUDLjBT6xZAkcq9MN
	 bnMaWG84evpvVTAuBDQ/WUpRHPi58uMztaXktwdQ7WbEmxiz777wMnoGX+ZYqR5e85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ij9SM1TW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E825606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 23:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ij9SM1TW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D8741F00A06
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 23:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796426685;
	bh=JG7yzQU60P2mOhT3fVtnqVJHOKaTh82zle1RG4sWiMU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ij9SM1TWZ3vL+GrlqpBcuFBxb89TRUt2rbfw0drHrjHrckD+zAcv+TqqlRjSo9O3q
	 pbsRwIWZsPt/O5XiOgYpCiS2lzH8A1XoSc9F4ot34iyXm3jN5a8tAiKIWeIRqTwcuW
	 glitPQiz+r2tjdkffMPBAQmqjdHbpabosfW9Z0wL4I5WcoXyDlmLNPqiJJ99vAplJ+
	 TnsJsjwCH/PTuCsIfdM3hHsl9AvHS8z7pwwxVlX2Ekx/+Pnmwo1Zmu8dHax6pms3UX
	 7+YGBri2XLy4aku6sE993wW2aYU2Wh50SgN0xSSW4a6ArHBg/CJRZqIK/HcDmpMQvL
	 9wVOtpURa05Cw==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b00dbb47d0so3787091fa.3
        for <linux-btrfs@vger.kernel.org>; Fri, 04 Dec 2026 15:24:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHInjpQPuw7oE9MI9pJ7g0ax8u7/yzCb974mbNDl+aXBruS0OyEvlz+Ye+3FTpMocXFXBBpRdVgv3OHmw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8z2bzmKUa2Pgarcyf2vX4tEuHbYrutDQP1fLk4KOt+cuFGx7oG
	gWkSEgqj6kITfE3tRKvLaxYYiSzzPx1N9GlPjwQ6fFPdf8NhnH0G98kYKPP5ywgQeAZrcioWUSr
	FZgOniBjIEFRJM7lE0+tf2bGUUQAzeS4=
X-Received: by 2002:a05:6512:1042:b0:5c0:4e3:a416 with SMTP id
 2adb3069b0e04-5c385f41d25mr867310e87.1.1796426683794; Fri, 04 Dec 2026
 15:24:43 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-btrfs-verity-release-path-v1-1-4ff9dd47f8e5@gmail.com>
In-Reply-To: <20261204-btrfs-verity-release-path-v1-1-4ff9dd47f8e5@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Fri, 4 Dec 2026 23:24:06 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5TGLy1k9yLOSkc8L6kroufxROKkzE1cj6E-bmUNk9eiQ@mail.gmail.com>
X-Gm-Features: Aa3M54oZbRRQd-_U8N-FPF4_TLINV49aaF4Sgld-7IFKHvCFuyUW9aoHjcQ--zw
Message-ID: <CAL3q7H5TGLy1k9yLOSkc8L6kroufxROKkzE1cj6E-bmUNk9eiQ@mail.gmail.com>
Subject: Re: [PATCH] btrfs: release path before ending transaction in verity
 item helpers
To: karthickkumaran.asv@gmail.com
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Boris Burkov <boris@bur.io>, 
	Eric Biggers <ebiggers@google.com>, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:15=E2=80=AFPM Karthick Kumaran via B4 Relay
<devnull+karthickkumaran.asv.gmail.com@kernel.org> wrote:
>
> From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
>
> drop_verity_items() and write_key_bytes() use a BTRFS_PATH_AUTO_FREE
> path that is only freed when the function returns. Both release the
> path before btrfs_end_transaction() on their normal per-item path, but
> not on every exit:
>
>  - drop_verity_items() breaks out of its loop when there are no more
>    items of the given type (path->slots[0] =3D=3D 0, or the previous key =
is
>    for another inode or key type) and calls btrfs_end_transaction()
>    with the leaf, and possibly upper nodes, still write locked from
>    btrfs_search_slot(..., cow=3D1). This is the normal way the loop ends,
>    so it happens on every fs-verity enable and on every cleanup of a
>    failed or interrupted enable.
>
>  - drop_verity_items() does the same when btrfs_del_items() fails.
>
>  - write_key_bytes() does the same when btrfs_insert_empty_item()
>    fails with -EEXIST, where btrfs_search_slot() found the key and left
>    the path locked.
>
> Tree locks must not be held across btrfs_end_transaction(). It may
> insert pending block group items, which searches and locks other trees,
> and it drops the handle's writer count, which lets a waiting commit go
> ahead. The commit write locks every dirty extent buffer to write it out
> (lock_extent_buffer_for_io()), and the leaf we still hold is dirty in
> that transaction, so the committing task blocks on our lock. Today the
> functions return right after, so the commit only stalls until the path
> is freed, but it is the same lock inversion that turns into a deadlock
> as soon as anything that waits for the transaction runs before the path
> is released. Lockdep does not report it.
>
> Tracing drop_verity_items() with the function tracer during 100
> fs-verity enables shows btrfs_end_transaction() called with the leaf
> still write locked, which is only unlocked later from btrfs_free_path(),
> on all 200 drop_verity_items() calls; with this patch on none of them.
>
> Found by the Sashiko automated review of linux-btrfs patches.
>
> Release the path before ending the transaction on all of these exits.
> In drop_verity_items() funnel the error exits through the common exit
> so the release is done in one place.
>
> Link: https://sashiko.dev/#/bug/linux-b28e7923-735f-4781-b6d9-ce76311edb5=
3
> Fixes: 146054090b08 ("btrfs: initial fsverity support")
> Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>

This was already fixed in for-next by:

https://lore.kernel.org/linux-btrfs/78a91fbf251780a13130fbebbf09784c26d0b3f=
f.1795717429.git.fdmanana@suse.com/

As I told you for the other patch you sent days ago, always develop
against the latest for-next branch (github) and check the mailing
list.

Thanks.

> ---
>  fs/btrfs/verity.c | 22 ++++++++++++++++------
>  1 file changed, 16 insertions(+), 6 deletions(-)
>
> diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
> index 79ace98714ad..4ef2390355ce 100644
> --- a/fs/btrfs/verity.c
> +++ b/fs/btrfs/verity.c
> @@ -154,8 +154,7 @@ static int drop_verity_items(struct btrfs_inode *inod=
e, u8 key_type)
>                                 break;
>                         path->slots[0]--;
>                 } else if (ret < 0) {
> -                       btrfs_end_transaction(trans);
> -                       return ret;
> +                       break;
>                 }
>
>                 btrfs_item_key_to_cpu(path->nodes[0], &key, path->slots[0=
]);
> @@ -171,15 +170,20 @@ static int drop_verity_items(struct btrfs_inode *in=
ode, u8 key_type)
>                  * items
>                  */
>                 ret =3D btrfs_del_items(trans, root, path, path->slots[0]=
, 1);
> -               if (ret) {
> -                       btrfs_end_transaction(trans);
> -                       return ret;
> -               }
> +               if (ret)
> +                       break;
>                 count++;
>                 btrfs_release_path(path);
>                 btrfs_end_transaction(trans);
>         }
> +       /*
> +        * The search above can leave the path holding write locks on the=
 leaf
> +        * (and possibly upper nodes). Release them before ending the tra=
nsaction.
> +        */
> +       btrfs_release_path(path);
>         btrfs_end_transaction(trans);
> +       if (ret < 0)
> +               return ret;
>         return count;
>  }
>
> @@ -257,6 +261,12 @@ static int write_key_bytes(struct btrfs_inode *inode=
, u8 key_type, u64 offset,
>
>                 ret =3D btrfs_insert_empty_item(trans, root, path, &key, =
copy_bytes);
>                 if (ret) {
> +                       /*
> +                        * On -EEXIST the search succeeded and the path s=
till
> +                        * holds write locks, release them before ending =
the
> +                        * transaction.
> +                        */
> +                       btrfs_release_path(path);
>                         btrfs_end_transaction(trans);
>                         break;
>                 }
>
> ---
> base-commit: 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f
> change-id: 20261204-btrfs-verity-release-path-58fac8d80c2f
>
> Best regards,
> --
> Karthick Kumaran <karthickkumaran.asv@gmail.com>
>
>
>
