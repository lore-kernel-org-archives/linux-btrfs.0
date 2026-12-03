Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318708;
	b=KSwPaOAxqMM+yuPxQu4gQVq8z7OEm4YxNHzAZTDlKg40Y/trXZ8lZsZxc6sg4Lz1nMTe
	 zfB7TF647dSu9SZzw73w6hk0fPVxwZtRKr6i1lXe7NcKSaA01aBrkzgSkj29fmBaXmoUL
	 G+rBXWQTU6CsAkSKho8pxHUaUxPON9Th55UJgicOIG5z08j6OlSz3HNpSHQ3j426cRF+v
	 5HGd1RFixcI2NrDloW+DnlmfBKh8D0U3QbsOmFvddR80mkvfmMFULM/gT8sI2lO29CNbu
	 srFS2riB+VYbyZSnJj+RPrO8DRGwA6KRELFbfqgoZxMPMohhomvhnpnOpFgWRBBy+ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318708;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Gjg/0zQSIZCTNlAG850/5leaE7uiDyd2ZAD6xtadKz0=;
	b=tC9/4SBN73Mpe/1pQgGfcaMAXes7YfLVhlTDRyJfIeeWiNhbwLAwHN2i+hE0jorxZuJy
	 c/gHojAAdEEdy9VQ21yRFDMAjnefdP1cAG4Z3JaiI7NrRRvJ029dFn5CuZVuyqerrkX56
	 Qri+sWc7K7vnYnBuRBWykQh316hUxS63iffD2Z6vSPL50ZGYnD8tdcUf7Mb2CPsOOxk/r
	 aLcG78Q0G0QSXMqYWuRA6vhxGPSxWJeKxLXKlrq8k1rahjVc8wCQ17ADeDAnmpAJlCAvI
	 2tC2b5Juti7mpq6XlYLdnB6XSdyAOGg56vDSnJEVl3ZFjXAmD9V9nvhQfrc5dPscTDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaGLbequ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6794F606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 17:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaGLbequ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94D21F0089B
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 17:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318707;
	bh=Gjg/0zQSIZCTNlAG850/5leaE7uiDyd2ZAD6xtadKz0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XaGLbequCHw5PLoJgSaZdeksKHaRxbX4BeZxJpfrrCsnaOm+Lfpf8lgdfG+woluQp
	 nNETZ3WeM6Ri3XBXStE+7y921EhztO/UZL+D0rxl/rI3znh+BLGbZBbYGYtUVS5d2D
	 1odkUg0bUP6csScZHKQu7bt+Aub0q3NEb10W11MrX6H2U1mTI9pHQTbnxyt5yfMZB6
	 Vo5VD5AgRBFOJOHog3mXsj0s1pJ8LWdh6jWMiIIyp6bCQzQLyNrA4gVYDDt8LbhGcN
	 g9gWnb0V/i7lZFAuQjZt9i5nAXfDL07t2iOv/Q8DNiXCY2pHpxfONk8GrF22VexU3O
	 Sl5onx5tyPflQ==
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5ee2ad94713so8942823e0c.0
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 09:25:07 -0800 (PST)
X-Gm-Message-State: APuU4Z9GN0I6PIape0706LLDjPCNIfAE5fAJDoT4vKk1r4pOGP57A1UX
	le757yT5kIU+3JnhIDzg7Jsxr51eAuu5yTEfn7Mpj2tRzpowyFIt1/wCnFBDeKViwgQ9AtJWq4y
	pNieSc5AkaY3eLTJqKVPnYGmupHI75bM=
X-Received: by 2002:a05:6102:84d3:b0:7cc:cb56:bf83 with SMTP id
 ada2fe7eead31-7d7393aff73mr26390380137.12.1796318707151; Thu, 03 Dec 2026
 09:25:07 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796158939.git.boris@bur.io> <cd9a9919bf398d1706f70a4d9d1ecf2465d7585c.1796158939.git.boris@bur.io>
In-Reply-To: <cd9a9919bf398d1706f70a4d9d1ecf2465d7585c.1796158939.git.boris@bur.io>
From: Filipe Manana <fdmanana@kernel.org>
Date: Thu, 3 Dec 2026 17:24:30 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5=Tvi6W=HDFa7+1WsFwBZ53=fF-LmKi76ZjJ6xP8CKUA@mail.gmail.com>
X-Gm-Features: Aa3M54qfV0MTXBtRXb6vbCAAcipleHVioF1pr4tvIpFCJeiLpSQhX6dn_qUXPp0
Message-ID: <CAL3q7H5=Tvi6W=HDFa7+1WsFwBZ53=fF-LmKi76ZjJ6xP8CKUA@mail.gmail.com>
Subject: Re: [PATCH 2/2] btrfs: arm periodic reclaim when it is enabled
To: Boris Burkov <boris@bur.io>
Cc: linux-btrfs@vger.kernel.org, kernel-team@fb.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:04=E2=80=AFPM Boris Burkov <boris@bur.io> wrote:
>
> periodic_reclaim_ready starts out clear and is only set by freeing
> space or making forward progress on relocation. The point of it is to
> avoid senselessly re-running relocation sweeps. Allowing one sweep after
> enablement to get past potentially horrible fragmentation (that might
> have gotten the user to want to enable reclaim) seems like a reasonable
> tradeoff.
>
> Signed-off-by: Boris Burkov <boris@bur.io>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

> ---
>  fs/btrfs/sysfs.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
> index 89b0a4ef4063..51ad79220057 100644
> --- a/fs/btrfs/sysfs.c
> +++ b/fs/btrfs/sysfs.c
> @@ -893,7 +893,10 @@ static ssize_t btrfs_sinfo_periodic_reclaim_store(st=
ruct kobject *kobj,
>         if (periodic_reclaim < 0)
>                 return -EINVAL;
>
> +       spin_lock(&space_info->lock);
>         WRITE_ONCE(space_info->periodic_reclaim, periodic_reclaim !=3D 0)=
;
> +       btrfs_set_periodic_reclaim_ready(space_info, true);
> +       spin_unlock(&space_info->lock);
>
>         return len;
>  }
> --
> 2.56.0
>
>
