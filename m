Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351989;
	b=Nhfpys4qX+6lNThD4Mgy+KNX0AXc/hGIFRGr5jaE0ri6VX5+t8jMzT902Sc5WpeTDRb2
	 Qdny70LmzyBFpHBjJQyXcOtc+6VSjp1Uvo3YybCCP/j7jdHI0M1+LLbKnXpNH9IB0a3Bd
	 R1tyaw1jyr63a0SaU/oOUEAO7dbR3Fw7cWWxu+m2Q3jf6JoM0byqh8hcIQ3ZptxxpEUF/
	 DhshSRgfUmrgTzVWoweRX6vq6mZraIB3o9R6PcSHs2Hh/us1tSx1bq1tFFkaZ5a0NI6G4
	 Wd/YksG8XChlGK8Zdqdy0Dk5n0oS9ppFJUiH2RHMG8K/XK1DxP+eex3eX7tq5mA0xNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351989;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=f6fzabdpyWxw/u1nKFpaS24UpGg5uVlF6wUhu4kbflc=;
	b=SWhxsopJWsJjuCAqne9o3+UcBP9jvU4lK5645wG0iBaP+D9NL6RzAreiHkw9kGKna6cu
	 W7qClz7GfFrXZdr8ImpEAQyqX+F9CsINeWDPmgTKu0FrBuKb63ZtSY7Ik7M1tWieSNyqN
	 duVZ4BRzqEhT0izwDP22MWy953qvFVDiFALrsXJK0tOyEXicGded8DYCBJs/6g433K+cM
	 i+vwYhBk0xQPVceo0EARNKSwwGlXB9ZJsPwCI9iyhGbcdr8agF9yrFhJ7ZS7cBO3C8G56
	 IeZDljdqMkogGwBg6fLHYZB1pzGgjRsD+b1mYl3z+DJ4x7/6BoSvXpd+qnRCjP5NXfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjanpEIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831FF606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjanpEIw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E3A1F01564
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351989;
	bh=f6fzabdpyWxw/u1nKFpaS24UpGg5uVlF6wUhu4kbflc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UjanpEIwMoaE3+mw5zcM2fcjp4I22h5QhkAWI70jSj6YDyziCwNNIM1IRTZsNE4Ue
	 jLP00ZhNucjjG9mY6YMLtkMbCaKmNekTJB/+M5hI4wXsgFca8cQWZVB80Y3wCl/ziw
	 U0aE/J+YvML3OnqR9oWXn+PIb+7bSln5YoKeQivR8nEfpgISGTPV/KQ8S+Wg7IjulP
	 TuuX52kwtRqzOx1OEToqU00o13EIdrcbvIpnMdAyPjafw+3zP5yUA5QPS+f+6mQId8
	 iAZXKIpV1Gza3MAfekerb1+TzT1I8xl30qmOVK/eh79LvahVWQF3c7AZKTL7j94xiq
	 r0ZJwiXJR1wIg==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso813119e87.0
        for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:26:29 -0800 (PST)
X-Gm-Message-State: AB4q+uEHMNIyDZeWhDsHaB1SOQX9XlOH6zaADyOt/oC5wRG3O51elwwj
	b7xCChNfIMw1eMKxv3E4UxKsPYxCXbrWZ/WDLiLeAq2UOK1h9Y5fzQ2cvkaREO/s4mZbkyRW5+Q
	EdevndczCTo+icNK9COAYtuf11GQxqt4=
X-Received: by 2002:a05:6512:3d8f:b0:5c3:994a:403a with SMTP id
 2adb3069b0e04-5c518815b93mr3369811e87.10.1797351987600; Tue, 15 Dec 2026
 08:26:27 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215152031.3774421-1-uaydin@amazon.de>
In-Reply-To: <20261215152031.3774421-1-uaydin@amazon.de>
From: Filipe Manana <fdmanana@kernel.org>
Date: Tue, 15 Dec 2026 16:25:51 +0000
X-Gmail-Original-Message-ID: <CAL3q7H7GLnTzxO0PviTmUpxxmO6dj4bXshwKbd84veCQQ11ENw@mail.gmail.com>
X-Gm-Features: Aa3M54qbE8fifbQWAbW4TBQGhCqnFOumK8MX7eVB1kmQ8mcaulyaSF0DJgPzyGg
Message-ID: <CAL3q7H7GLnTzxO0PviTmUpxxmO6dj4bXshwKbd84veCQQ11ENw@mail.gmail.com>
Subject: Re: [PATCH] btrfs: load properties of inodes whose back references
 start a leaf
To: Umut Ulas Aydin <uaydin@amazon.de>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:25=E2=80=AFPM Umut Ulas Aydin <uaydin@amazon.de> =
wrote:
>
> btrfs_read_locked_inode() starts looking for properties at the first
> xattr found right after the inode item, or at the end of what it scanned
> when it found none: the end of the leaf, or after 8 back references.
> iterate_object_props() stops at the first item that isn't an xattr. So
> when the inode item is the last item of its leaf, the next leaf starts
> with the inode's INODE_REF and the properties are never loaded; the same
> happens for an inode with more than 8 back references before its xattrs.
>
> The property is still on disk and `btrfs property get` shows it, but
> after the inode is evicted the kernel ignores it: a file with
> compression=3Dzstd on a filesystem mounted without compression is written
> uncompressed. In a test with 300 files with 0-14 xattrs each, 3 of 150
> files with the property lost it on a cold read with 16 KiB nodes, and 14
> of 150 with 4 KiB nodes, on the stock module.
>
> Skip the inode's back references instead of stopping at them.
>
> Fixes: 63541927c8d1 ("Btrfs: add support for inode properties")
> Signed-off-by: Umut Ulas Aydin <uaydin@amazon.de>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks. I pushed it to the for-next branch on github.

> ---
>  fs/btrfs/props.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/fs/btrfs/props.c b/fs/btrfs/props.c
> index 271f169aa5b06..445a7aa894226 100644
> --- a/fs/btrfs/props.c
> +++ b/fs/btrfs/props.c
> @@ -191,6 +191,13 @@ static int iterate_object_props(struct btrfs_root *r=
oot,
>                 btrfs_item_key_to_cpu(leaf, &key, slot);
>                 if (key.objectid !=3D objectid)
>                         break;
> +               /*
> +                * The iteration starts after the inode item. If that ite=
m ended
> +                * its leaf, the next leaf starts with the inode's back r=
eferences,
> +                * and the xattrs come after them.
> +                */
> +               if (key.type < BTRFS_XATTR_ITEM_KEY)
> +                       goto next_slot;
>                 if (key.type !=3D BTRFS_XATTR_ITEM_KEY)
>                         break;
>
>
> base-commit: d175eb4783a29f9582e17f1a3031f1ac1dd3ccd7
> --
> 2.50.1
>
>
