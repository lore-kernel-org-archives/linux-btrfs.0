Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599353;
	b=Pj+ErOgmNbTodpUaYMeOF1MvpqPsGsrqsNcg8I57wX6+lbJsrtnoChWsn5mhjn4pynDx
	 G5B1YI22xHhRXargsuuKgEtA2idc2BjabqBJkMGDhEvgg1nHcBwwutQByem53xhUZSmBT
	 22nicF986DJ7N72BxjFj8i8Pl/zXk7hNzAeeRLMrcJN0t90ipe1LHUm62f6AB0+P8useC
	 O51OCktbTZHpMm4sV2t7USBAqNsTiXcFKOZGHK/9/Ie9WXCwTFVB2/Gpkk9+sqiNzx/dm
	 /dHtoaiTZEH+0aPcT55PRwUwnwtiZihXaRS/Wgeymse+gj6P/QAL4k2tpxbib+k2B7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599353;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7zurSn0P/FjlkoqlUwscEB9MurfLg52iLfC8GX94v8Y=;
	b=Dt2LRZjKnZerxedOh2pQBhPEp2mZ461EARwqizF2yLERw6lGLjanzaSwfpSqlC8DxnZ/
	 rR1dMJsGt1TT7/yG3RcTD+9XPqL1tGAC3KWd1q+wZr+uxwhjw+2kVTQpokMT7lmQyFLW3
	 +mqCgs3I89BOTP5BL6eDEHRWdeABS7eJrq5MqRnv3e0xnFBgTQfmXstDvhMXdCM9blGze
	 HckZoZR7zNwOQvdPH/C3IRRLcxCai9dqQ8hG7jOBrMeN+AWLD9WjCQY8Qc/GlWtEZEp95
	 +eJ7PBQ5zd97vjf10NArX93oOt5sQBSAMwFslUcOpuGEBVHSjAUDpNT376NB8XWKrDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTbIw0gP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E8E606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 23:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTbIw0gP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F1031F0092B
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 23:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599353;
	bh=7zurSn0P/FjlkoqlUwscEB9MurfLg52iLfC8GX94v8Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=iTbIw0gPykT5p+pRyBjoDteZGzAV/A+cr46v5IBb6D1OcY5ZZXmmDY1aN15MQIruK
	 +VzHGndF4ymc1oxkjnUi+GqdFqdN9MINjqAgHF/rkqfsmondIX2bfdcVqkp1sdA2zf
	 wVuWUFIiWECy+Nl7xXu6SmSxBkj8XN6MQVPSz8sQO7IpqOiZC+D23wvP65u3vWNfCJ
	 hRREFEu+774f2mtJ9eFFio5EJLcpqRfRE6r9+EF2oUUyJgKesNCPJXhWFxSnHYjr3c
	 CuaZjeYotsjbk+fC82xD8i2x3jQFBwF2BVHg3A1oPCHifqMms9FZv1VJ2C4QSmCELX
	 QdlxshllCTOeg==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso18796971fa.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 15:22:33 -0800 (PST)
X-Gm-Message-State: AB4q+uGfDkEAGx/kJn3BXIO8X1If61b1LjvO5mT+gkIPg1pMZBk3EexH
	mG2YzdizY7Xk1VUw4e6KY2hitjRTAdGsX7c9OWu/bhW0/J+JZa+UpEdx3cn5aA5Xbs0vitpxxDf
	0/+/+Lj66/AeVhFjqx9QMh4aYUgmtQ8c=
X-Received: by 2002:a05:6512:2284:b0:5c3:97ad:e9c7 with SMTP id
 2adb3069b0e04-5c397adeb35mr581928e87.37.1796599352103; Sun, 06 Dec 2026
 15:22:32 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204084803.2437674-1-zhudongjiang@fygo.io>
In-Reply-To: <20261204084803.2437674-1-zhudongjiang@fygo.io>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 6 Dec 2026 23:21:56 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5+1TFEKAyotatgdgnW+YLwsBaJi17-XudU=T_SJrSB3w@mail.gmail.com>
X-Gm-Features: Aa3M54oTokcRC1DhOK2l3MXHy2XI2HFG6P0jFhvPQnqF03twmGNExVF9Unch5ZM
Message-ID: <CAL3q7H5+1TFEKAyotatgdgnW+YLwsBaJi17-XudU=T_SJrSB3w@mail.gmail.com>
Subject: Re: [PATCH] btrfs: remove redundant level checks in insert_ptr()
To: Dongjiang Zhu <zhudongjiang@fygo.io>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:48=E2=80=AFAM Dongjiang Zhu <zhudongjiang@fygo.io>=
 wrote:
>
> insert_ptr() inserts a block pointer into an internal node, and all
> current callers pass a level greater than zero.
>
> Remove the redundant level checks around the tree modification log
> operations and add an assertion to document this constraint.
>
> No functional change.
>
> Signed-off-by: Dongjiang Zhu <zhudongjiang@fygo.io>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Pushed to the for-next branch in github, thanks.

> ---
>  fs/btrfs/ctree.c | 27 +++++++++++++--------------
>  1 file changed, 13 insertions(+), 14 deletions(-)
>
> diff --git a/fs/btrfs/ctree.c b/fs/btrfs/ctree.c
> index b05fc297ebea..8ceec1a509a8 100644
> --- a/fs/btrfs/ctree.c
> +++ b/fs/btrfs/ctree.c
> @@ -2944,6 +2944,7 @@ static int insert_ptr(struct btrfs_trans_handle *tr=
ans,
>         int nritems;
>         int ret;
>
> +       ASSERT(level > 0);
>         BUG_ON(!path->nodes[level]);
>         btrfs_assert_tree_write_locked(path->nodes[level]);
>         lower =3D path->nodes[level];
> @@ -2951,27 +2952,25 @@ static int insert_ptr(struct btrfs_trans_handle *=
trans,
>         BUG_ON(slot > nritems);
>         BUG_ON(nritems =3D=3D BTRFS_NODEPTRS_PER_BLOCK(trans->fs_info));
>         if (slot !=3D nritems) {
> -               if (level) {
> -                       ret =3D btrfs_tree_mod_log_insert_move(lower, slo=
t + 1,
> -                                       slot, nritems - slot);
> -                       if (unlikely(ret < 0)) {
> -                               btrfs_abort_transaction(trans, ret);
> -                               return ret;
> -                       }
> +               ret =3D btrfs_tree_mod_log_insert_move(lower, slot + 1, s=
lot,
> +                                                    nritems - slot);
> +               if (unlikely(ret < 0)) {
> +                       btrfs_abort_transaction(trans, ret);
> +                       return ret;
>                 }
> +
>                 memmove_extent_buffer(lower,
>                               btrfs_node_key_ptr_offset(lower, slot + 1),
>                               btrfs_node_key_ptr_offset(lower, slot),
>                               (nritems - slot) * sizeof(struct btrfs_key_=
ptr));
>         }
> -       if (level) {
> -               ret =3D btrfs_tree_mod_log_insert_key(lower, slot,
> -                                                   BTRFS_MOD_LOG_KEY_ADD=
);
> -               if (unlikely(ret < 0)) {
> -                       btrfs_abort_transaction(trans, ret);
> -                       return ret;
> -               }
> +
> +       ret =3D btrfs_tree_mod_log_insert_key(lower, slot, BTRFS_MOD_LOG_=
KEY_ADD);
> +       if (unlikely(ret < 0)) {
> +               btrfs_abort_transaction(trans, ret);
> +               return ret;
>         }
> +
>         btrfs_set_node_key(lower, key, slot);
>         btrfs_set_node_blockptr(lower, slot, bytenr);
>         WARN_ON(trans->transid =3D=3D 0);
> --
> 2.39.5
>
