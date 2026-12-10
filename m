Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934943;
	b=iUtb+daVF2OGeYb3Szw69s3rZ6YQEH6mJPtAPfI8umwY3TFGyf+h9WZJAzv72iY/RNTS
	 B2RAkCKEl4h65KjXDIzCVrbknK43fggVdo18Vu8YO1NjYwm3mZjrTKbpKoQhbW5Kbqaoh
	 MVE1MN7JUVe4Cy0DhMXZhJ4lW24ixr4GhLJbCXfHlx9p4A1KL1Ziz43pDi3D2juHV0PWv
	 NaVSqwmESKCZwnK65XYeM0yU9Qj80yzJoK1BXZQ3mhnKyoZNSTBcSuk29clYquBVKJMoI
	 8i6JwG5ATg2gzG9hGr5dXunubJL7HD9idelUrhaoXCSq7Mz/7c6mzLzg1qfBbwBO9Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Cz4uARW8v0iTY2LZxcS4ssPgD7CSyqxuuDXHebhgZko=;
	b=Yc7/LWa9aVujPH+PDKISGUdvkAejYxa7ku1fVd8/FpUbwupHtH7RXRxHjC3MbtTvRANC
	 bMXWBOsnUr6bidRFCEAH6Qj4hfqHxBctSItsQ5p9OawGVSeD9KllGWS8gx5qvOxH8mCfP
	 2AQGk2N6Ir69PC+dtMbwRzZWCV/UQc2cB6+7fD6QdQ+AmT0UQZmdUf2Fm423SNreNH0Ff
	 t+U7wiJonn93Oqze/65RZgNTz/XxRKheIqNc0RH3tmE50F+f/sMx/zaRPhUpHUtDE+Cy7
	 cWJxqJjxUMChEYI7TxKGAk5c+bCVdUEn4/fxypfiBkqKuWxUr3eEBCmXEte+fKoZDXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="RW7Co/LC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DE8606A32E
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 20:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DE8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RW7Co/LC
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo123102f8f.0
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 12:35:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934941; cv=none;
        d=google.com; s=arc-20260327;
        b=KZdLyBHCfcrVFfKGWFwGiAAMpKgLwp0xq3wZg4wPtT/uilp3gKeYUgF+d3Fcm/bQWz
         6Pf7Q/v0XG1msenBe0UcJA2NBKbvVL927OLXB34ks7fBBWZDfWDw0zZmWCSOIYaAXcxg
         3QinYqP2IYPVbz8xPbksg3xXj0KcensS91Qgf5eeqvB/ZTgwW2wIv9lexDFJC0CBdSlH
         WV5266LJb9TtdHSjmKziG2l5Aaq3HMbAnYrKSMoShl4i0d19KF1W9/qhQi4LyKXFF+P7
         h9DuFt0Kyq+27aJr5lnCWnFZSAckZxCeYg3UkL19XYNhXdaH2f2XiX1EYGWRYWiAuFAQ
         K52g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Cz4uARW8v0iTY2LZxcS4ssPgD7CSyqxuuDXHebhgZko=;
        fh=RhFuKwp73/x8KksFPnzjZEYxDQ9t3rFtnoJ8q5GIsWE=;
        b=hQaxwkR+IKYkLskn7439FS3qYMnuAzAZXjCJt5lhZGWQCjlKYtvrs+g89FU2gIN6Ln
         6+Vfu3F2FyeKoH433kwg6DHwVI16FW2K56SqaFARvk1O4FkOP91aqeLTIkGyilaUXcTi
         UtNBHyKwN7+0nVFT+yV1ZBeEB+kIbCsMYkErF6ZQ7Q4bS1ytQG8fLhDhIHmOX/sjSHbN
         H2YkxzUfvuGafqQRVjQHVDTNGIOrkVr0QLJcKd198WPwSLq/ZDEgjSBoZj3YdYKZtFZG
         CF1wbBxePDHpv9xIxLTA7aZ3By1ugzHqnElU+btx3wdN3KIOgUqZAUe1pbeA0Z7T8I6M
         8nBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796934941; x=1797539741; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cz4uARW8v0iTY2LZxcS4ssPgD7CSyqxuuDXHebhgZko=;
        b=RW7Co/LCvUl1NfVr8TmYBZUA3pcwgZLMVeYUncZZakyVImQ7bmVml7YkcBdMRttaPP
         7DUIsb+FVhVRKZLMhM5mofVAYialk/k94PaPkNUX6/Dwytq3X/kb0oKHHMVvEFsu3lJP
         ZbgmG/FqHxNhbM5RM03lw/hcgzdhK7YqXs8YeeDGthuESi5uXAaW0VcPBMMoPG6PRgkA
         t+RPj9zKiHfpEB1WN+R4KulGPvF0zGYIwOU41PdVL9Z+zkT29/0LOXCC33Y42fw3b4t6
         tPx3Bdqr/tzQFYFWFv2W36DK30wJ3YxmFk3LjQar/Ypi6y8NzeRdsqd3dSbdYlzaAlIR
         zdaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934941; x=1797539741;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cz4uARW8v0iTY2LZxcS4ssPgD7CSyqxuuDXHebhgZko=;
        b=z9URPPinHNCJZlMtB3O4Np14tsE5FuT0cq37iW2R694n+l9RODPH2GR05TtrzdkslZ
         h/MchhNFzlWbYE35itUUqsqFrbE4/neWpoeGwos+ry/1v4nIxBSlTCCBJP0IvP+ATZIZ
         3nl/yaBJTsMK+UTcCgosfxAXu0GLH81gadMbzEhMP0yKir1jB7duDM1b7GqCspRewohe
         KGDfP3pLlnDLroG5sEyqzbvGeCAF68Z6vAH2O0X922pgUdBP8S8Vv+pGKQjdu+LVGEjm
         hf9RoSv65pIvdZ77sSSCX56iP2OGnGuYstBwRI54zKeGmaM4RNFwyh+/EzhXr03JaZyj
         kmVw==
X-Gm-Message-State: AB4q+uEToCs25tH7efiINHdB71XNNL203cEOhioLuMCQfp97C1oubQas
	0ATortlbhurA31cXAsqNe5sMQwdpZ9xN6gFpJCQlP7yxzm7vazxif/9RFi/Wq8wUIz1mPgPhnFj
	KFLsHwjKrjhU3igm+iY1DehLAXL8Wwc/+e1kLyrrU92UVCyETawMCxi8=
X-Gm-Gg: AZFdTZdyEWohylsch6YK7mNK7KmLouipGGH4VUclamQ9vEizqbdvPaY3lqND5A4mAq1
	f+nqK2NjdC0d8l9wa2p9jF2IgI+wiILDdMHn6amWjs9B4RNYQAy76AW5EpBGN7FHgy5jae5FJdg
	vQN2WT26L4rs/RNN9XMpUNcFRNbXLKcTuUn1Pp/edpoqCVlv18cVYW+xNuo1MNMZp3TSIvHrIKg
	+IXKwTEtBd0aEk+8dazH7eWE1SA5x/n1RCxJ4Lv8amz3BhBvbJTmYz5aMSU4pCIZ2FkLqlgPBKp
	KtAYwZ9l90t0q5xTp6SZhzUuFz5RUecyUMtVdmvyWR5vl0osZBRcTMwLPlf/iZ4QPQfJfHYrLJ1
	sXKozSh2KvXPKP6ZobODuNg95kGX5OS+Sfd36PfXzNwGnz5sjS7FhU+s2kXDmAa2SMCpPFDhxNo
	JCcXAiZHNpU1XrUwzUil4sI9xK/5lLz4k6dg==
X-Received: by 2002:a05:6000:1788:b0:4e1:419c:c1c0 with SMTP id
 ffacd0b85a97d-4e33fcba023mr740732f8f.22.1796934940965; Thu, 10 Dec 2026
 12:35:40 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <a69431a99231428d6a4e167e797351139abcf82a.1796836422.git.fdmanana@suse.com>
 <393b60286b2e28782ba1d779bad4837e8cf92196.1796837518.git.fdmanana@suse.com>
In-Reply-To: <393b60286b2e28782ba1d779bad4837e8cf92196.1796837518.git.fdmanana@suse.com>
From: Daniel Vacek <neelx@suse.com>
Date: Thu, 10 Dec 2026 21:35:29 +0100
X-Gm-Features: Aa3M54p--rAupM3n2uBbxWbn7zg0NECm3st1O7DNBmxADzYbx9UcI7oRSvh0whU
Message-ID: <CAPjX3Fec3MjLh8-+zZW+uM+4o5EUuYOF75cObquUN2r_Vr07hA@mail.gmail.com>
Subject: Re: [PATCH v2] btrfs: do iput on failure to allocate path in btrfs_remove_free_space_inode()
To: fdmanana@kernel.org
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 18:33, <fdmanana@kernel.org> wrote:
> From: Filipe Manana <fdmanana@suse.com>
>
> Callers that pass an inode (only btrfs_remove_block_group() at the moment)
> expect btrfs_remove_free_space_inode() to do the delayed iput of the inode
> regardless of success or any error. So add the missing delayed iput in
> case we fail to allocate a path.
>
> Note: the inode pointer passed by btrfs_remove_block_group() can be an
>       ERR_PTR() (odd interfacing, but that's what we have atm).
>
> Link: https://sashiko.dev/#/bug/linux-e60fa513-da93-4aa8-af43-75e45040b1ac
> Fixes: 36b216c85eb9 ("btrfs: remove free space items when disabling space cache v1")
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

LGTM

Reviewed-by: Daniel Vacek <neelx@suse.com>

Thanks

> ---
>
> V2: Deal with an error inode pointer.
>
>  fs/btrfs/free-space-cache.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
>
> diff --git a/fs/btrfs/free-space-cache.c b/fs/btrfs/free-space-cache.c
> index d6bdc421f578..4f2954234fc4 100644
> --- a/fs/btrfs/free-space-cache.c
> +++ b/fs/btrfs/free-space-cache.c
> @@ -153,8 +153,15 @@ int btrfs_remove_free_space_inode(struct btrfs_trans_handle *trans,
>         int ret = 0;
>
>         path = btrfs_alloc_path();
> -       if (!path)
> +       if (!path) {
> +               /*
> +                * Our callers expect us to always do the iput, reagardless of
> +                * success or error.
> +                */
> +               if (!IS_ERR_OR_NULL(inode))
> +                       btrfs_add_delayed_iput(BTRFS_I(inode));
>                 return -ENOMEM;
> +       }
>
>         if (!inode)
>                 inode = lookup_free_space_inode(block_group, path);
> --
> 2.53.0
>
>
