Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585977;
	b=hCSpMns6I3wuBMNpxGBG7TQGUX03pv7dmGam+IUYhVV/RMa4TKj36frlCiH7QJ495C6x
	 /5YI3X/blStQeF4MGHYgnYNRvIhiCUF8lBnC05tL9Nn76Jwyu34BIXGuFxUKn6xZmm5R9
	 XLJ3/+RElCDDsz0tjBEzAQzIEaW1NFqga0uA+xULijqOrqZQW1n+6vT8x7aZntl+wfTXX
	 F0339wRqSKei8LwmKjgWElsY/S1P6GJKkKXuf/TGFxppk8wKQnXFFYAsj5dg47WSrgbOm
	 To1L7/nP40SDCPdhOIcvOO6PrflqsFvU2sC1r2fR86WWDyhOsBQAjffgwddolyvceQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585977;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wMhprBl56sdxdvPamxX9lvW7fUm5/3Ptl+KELSnuTBI=;
	b=ZT3yKd7zYwyK3UUHVg1kLPgVBFfRTTK54XkLb3y9cGiddQoqHQDjfzE6zvwP7RRhy9JG
	 4Op+lMunYnvpF6qBTRT2Ix49/z+HRZuOXUKaE1g5Hi4A0iJb1/jg6m0ZggLraq4hiMAYC
	 zReSm9ps8Gnj5GToAYYaeq7GDQgNb56qnpcl/UCozwLhHXcn4hqlPxL5qZT8oa2YGY6yq
	 LBJR9B0VEnvwg71dfLihKJbS44sIl8RXaNZje/wknhgk3h7N+2Zf+63Ry0SwjnamebiqR
	 WmHDzk6y3V95CdlHS6VxvA4ahlS1FzwZhiYOYhKvx9jh1FaQwXjXm+lynO04tLCARTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVeATHua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6529F606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVeATHua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415F71F00A07
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585977;
	bh=wMhprBl56sdxdvPamxX9lvW7fUm5/3Ptl+KELSnuTBI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mVeATHua5FZEbT/D+AwWN4awfZc2uv2FbETwNO5C4qwkuTjsXgRB3obhPoxVAh/O0
	 ofB/tJxvGgpCbh0OlwXvymTjdcqkSnlPA5FyhLuCQGy2oYNHJUomlZGG+49nsBHa1q
	 OE4tJ+V0teYokxR2aPuA4SvUO8Dh3HTElDN/PJSPeV+qvTnkWzbp7AW5prJGBHd62h
	 gaPAGmEACDGcnBBTn1B2adiN1GOOk4tmCFPSOB9GOJJERqxDgRg6zs0vokaQA8exEq
	 8J0Bjl/R8pPzf8YEUIZSRxOlzqJVetS9TXWUM5F8pJC3Y8wlS46xQxDCZwUEoxIOHC
	 zsSGQGOT1UgjQ==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b008db1662so21511801fa.1
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 11:39:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGutVh9F/aZUrLe9i+pBfpzMXkBLW8e+vPeJGF/4+hF6FJ8qtW5LShG8QdqpsJ+5EFSLimdPdxJ9SjF3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjCrN3H4geidFCtPYnwEtPXZRnVJ1vyUAwt92sspJuxN9JtSQb
	6vz85mR9LvCey4tUDRP8pXbCQn5fK7IQp8pYISSvPOEpL5W4Ltgi+ZTB6xASKrIkHpArvG8YKx2
	wPeJk9ONLcfrSao/WU0a55SYMuPlpOe8=
X-Received: by 2002:a2e:b8d2:0:b0:3af:ef88:e442 with SMTP id
 38308e7fff4ca-3aff0d087edmr25756361fa.1.1796585975722; Sun, 06 Dec 2026
 11:39:35 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-kbug-l1999-v1-1-d786c2c1a2a3@illinois.edu>
In-Reply-To: <20261203-kbug-l1999-v1-1-d786c2c1a2a3@illinois.edu>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 6 Dec 2026 19:38:59 +0000
X-Gmail-Original-Message-ID: <CAL3q7H49VLSNtyX9wkwVaQhgMxX2d0XTo2fuw+y3gEoYx+z0JA@mail.gmail.com>
X-Gm-Features: Aa3M54r6qPknDQByh7Zvda5OHaq3jRaPbg6OMwoCgZycUxGtjnXwIXE9ye3TAzM
Message-ID: <CAL3q7H49VLSNtyX9wkwVaQhgMxX2d0XTo2fuw+y3gEoYx+z0JA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: send: only skip the exact security.capability
 xattr name
To: weidongw@illinois.edu
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	Filipe Manana <fdmanana@suse.com>, Marcos Paulo de Souza <mpdesouza@suse.com>, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 12:59=E2=80=AFAM Weidong Wang via B4 Relay
<devnull+weidongw.illinois.edu@kernel.org> wrote:
>
> From: Weidong Wang <weidongw@illinois.edu>
>
> __process_new_xattr() skips xattrs for which strncmp(name,
> XATTR_NAME_CAPS, name_len) is zero, because file capabilities are sent
> later by finish_inode_if_needed(). The comparison is bounded by the
> length of the stored name, so any name that is a prefix of
> security.capability, such as security.cap, also matches. That xattr is
> never sent, since finish_inode_if_needed() only emits the exact name,
> and it is missing on the receiving side.
>
> Compare the length and the bytes so that only security.capability is
> skipped.
>
> Found by a static analysis tool.
>
> Fixes: 89efda52e6b6 ("btrfs: send: emit file capabilities after chown")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
>
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=3D1): fs/btrfs/send.o; no new
>   warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  fs/btrfs/send.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/btrfs/send.c b/fs/btrfs/send.c
> index 3cc7749f0452..611baab803d3 100644
> --- a/fs/btrfs/send.c
> +++ b/fs/btrfs/send.c
> @@ -4862,7 +4862,8 @@ static int __process_new_xattr(int num, struct btrf=
s_key *di_key,
>         struct posix_acl_xattr_header dummy_acl;
>
>         /* Capabilities are emitted by finish_inode_if_needed */
> -       if (!strncmp(name, XATTR_NAME_CAPS, name_len))
> +       if (name_len =3D=3D strlen(XATTR_NAME_CAPS) &&
> +           !memcmp(name, XATTR_NAME_CAPS, name_len))

I've added this to the for-next branch on github and replaced ! with
=3D=3D 0 for better readability.

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

>                 return 0;
>
>         /*
>
> ---
> base-commit: b693d14c8bd748cc06c23375c146bc1a3c0cc22f
> change-id: 20261203-kbug-l1999-c751d2722a0c
>
> Best regards,
> --
> Weidong Wang <weidongw@illinois.edu>
>
>
>
