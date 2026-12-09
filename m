Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845255;
	b=a+6pK9amWWp26NaqqEX/COOG1yzvXFlNWgcMBD3EfCbmO9erJUDY72YINguKK539vdXu
	 QWPhk4So+CyvSYi1uIqex379Je02i7OkOJsHFpjmTDZsvE/wnNfD0f24gwGDDiG8xDE22
	 fEmOtz7csTeIy++tzTjY4JzqidAL7fh4Hn6YYzJVY6BzuB92188pcGqIpVxw2owJf3GqY
	 vuNBi9e9i2MzdyLXT7VFNZDvSP3TmThqzvdr7uiGJv1tD8NJUxJ45ynRmY+V0emvJh3c2
	 aKQ6ZHMivr/lnfp62d2F/FSLBqxcNyoyZAiiqX4bHjss0npwZvXroVw77Qb2W6K2JJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845255;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PFnBP4cQfLL8kh135e70oHQENkodLd+2v9sB+Oa4Yvk=;
	b=yId5W+iGm7lWT8ijqaL/j8TSw4C6DTHQVJ5j1fG8BsnaFOywZN1xG/upxE3KdczBdbkb
	 2UFTb7p26Y9AAwxlpQji0NpbWmN4ivy71AyoZS1YSMKEqoYWbqJhsX8HnUzNKHsTLWGIl
	 O/k7EpQyUBHS6p/XORikzcosZBm8rGnzZWdkMishkCjcni7+ytbb8zXqXD2KHooV0aQsy
	 jyfoNgeH28Wr2acc/NnlmPIqFySNDxzPOXwSfN8ICeegXPsQLl/yYxA2Vdh7K927eoRey
	 cV6LuYg6hMtjBWVBr5T8t5yadisxjeQQHJCQHb5CIMQgaHPMzbxg8WLpL0lsiG8qzgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cLRl/BoW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A3E606A31D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 19:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLRl/BoW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD7111F00A12
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 19:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845254;
	bh=PFnBP4cQfLL8kh135e70oHQENkodLd+2v9sB+Oa4Yvk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cLRl/BoWiJxH8P4JbRgQbJsioXIWW9tbkMpHhev1H3c7AWJEmcbJ8IK/BxTi4reGq
	 byInAxaq93pgIi+25Ev04z/qW11IRZCWdkmZTHLuMHZEP+gkHb++slgSBG7UqAxBGA
	 evYvT+zYJ/QLR8Hnvrc6GAvjYXRLeiISH9qKuAvAVNJgwSc4CIax2uq3kzFcreitsc
	 TbJI0ATdOIGnkKRkQdwPtuZ3S5Wqft83FiNUOV3JUzqTniqBXyJ1dVIxnuMW+J4xWa
	 +24+KoMhFSHjGXkatCDAITQjifCzPMnuy/J8g7SfK0HppK4TN9w0+VJmx01Rc8Q7Fj
	 KidV6U1kgmcPg==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso13266931fa.3
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 11:40:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFbVUiqL8qLw/xlLRX+y5zj+P+rVzZJxEDRRv7joiPkTBCiby66RhNGNgHPk2L7DMm44tkr7JDMNRoPUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5GNPC7ih7Xk8PXiFjwtIMK0mxmBW6cB8giPeeuXsRx7w1A3wR
	8paBSjLWFXjX3UmXFZIAUoN+p5g5EHYALYVEBOtk1dKAPHOqMidN5koKqUFOXdIvsAgqELLH3/G
	xtlVcl5u8W6UCUewiTUx0YEEDTdR56u8=
X-Received: by 2002:a05:6512:ba1:b0:5c3:3e1f:54a4 with SMTP id
 2adb3069b0e04-5c3b4bbda6dmr1155426e87.27.1796845253220; Wed, 09 Dec 2026
 11:40:53 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796839761.git.chris@chrisdown.name>
In-Reply-To: <cover.1796839761.git.chris@chrisdown.name>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 9 Dec 2026 19:40:15 +0000
X-Gmail-Original-Message-ID: <CAL3q7H7Umb69NKMVKqSENDjVb2SSD1O1-Tc2PKp_b8vOoaV32A@mail.gmail.com>
X-Gm-Features: Aa3M54qb9y1HVv7tGOG3J-2tpkhoEZpexkkMp7YdkEk46mDxnv4b5FSwa9XGAHk
Message-ID: <CAL3q7H7Umb69NKMVKqSENDjVb2SSD1O1-Tc2PKp_b8vOoaV32A@mail.gmail.com>
Subject: Re: [PATCH 0/2] btrfs: Fix a couple of fsync bugs in directory logging
To: Chris Down <chris@chrisdown.name>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Filipe Manana <fdmanana@suse.com>, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:14=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> These are two directory fsync bugs that lose the removal of entries. Or
> that is to say, the removed entries come back after a power failure and l=
og
> replay. Both need some of the directory's delayed items to be flushed to
> the subvolume tree before the fsync, which happens once enough delayed
> items pile up, eg. when removing a lot of files.
>
> Chris Down (2):
>   btrfs: track flushed dir index deletions for fsync
>   btrfs: drop dir index keys with pending deletions from the log

I haven't looked at this yet, but Sashiko found some (potential) issues:

https://sashiko.dev/#/patchset/cover.1796839761.git.chris%40chrisdown.name

Also, do you have test cases for fstests? That would speedup my review
(probably tomorrow).
Thanks.

>
>  fs/btrfs/delayed-inode.c |  64 +++++++++++++-
>  fs/btrfs/delayed-inode.h |  10 +++
>  fs/btrfs/tree-log.c      | 174 +++++++++++++++++++++++++++++++++++++++
>  fs/btrfs/tree-log.h      |   5 ++
>  4 files changed, 252 insertions(+), 1 deletion(-)
>
>
> base-commit: f6e24e2cbcf16236756705615e22353f8723ad67
> --
> 2.56.1
>
>
