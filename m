Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899506;
	b=TwQS59Tkq/ZKXCS5xNmpFZIgG5wXpfsfj/FuUtG2TRCwOsG0XLUoQ57JliYEt00TFIL0
	 WanHe76rVgzeKTyShGYGNZTGLTnFETiYzcNSE33Rob22asP40dePtH5p4i2+NCj/qsg4m
	 gT2SgqHqXR0H7u7jSWdRT8JcsqTYT5UjQHr4QATh71zE5gu5Fb2Y38ZxJuGQloyv3k+kt
	 wRDdffW+7B56WK7JSffeZeepZX+CuE8DkPkfTJhXEZXXgih0EkbqNMYr7xo0Bwnrihd+1
	 a6O9LBPUxMWLGsCZUzMEPND2/a+b8ZfRLql8Q2KvEz6XYX/+StXwLIQebr/0mUhEomQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=EAJN/e5FJ07cFXq/q26G1mdXzni8ZdpQMQgXCbxbVgE=;
	b=vobv427VQxDT9/MmJujSXjrkgAfZqJ4K/kFvM2LQIw/XwI3DYexLBQVIhBnzmTj8TEv1
	 0+gjb4KhhbdgwAjpW6o6CrC/HyaxCQ/Qhoe7tIsfmdai4XNDF1QtyRsEBI/zkOquZClqj
	 d/JS38WTskw4HQ2Hk1FZA58G1TaROeXTEHylv3YCcAS4C8YIJ9pLNP82NjYGhE0fAHTnk
	 kHGY9OUCWlvELpMC/AZYbvRLSkuKFI5u/36uUmJqMTnDAjG2SVQIq/dAY0gWYaBk040Kb
	 D56SEcaiTHyaIDPj6Br4Q1YOxa/HNIffoPaO7uEmvyqAOM24tnHhDrMWyj9RNGAoOnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HGhDqcOp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA58C606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 10:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA58C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HGhDqcOp
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so15343905e9.0
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 02:45:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796899504; cv=none;
        d=google.com; s=arc-20260327;
        b=lYQ23kQ1nQcPzabmw5n4kBylftmwPtvrby1R3DU1NcHTsJVOCoTiBF065V3YCCU6dA
         A67E5YXY1kHNQqMazJgoAaC12LWsUzgY7bNo5FmbFbro3FCU1ZUKpiXsOWP6hSVXgTrZ
         46gAMYk65mWisAekf9xFjhVLMUXjwvmHUtKtlc3nVjyK+NEeY23M6zfP+iQKI1Zye1d/
         4s85xpA5lnXS+uy5z1ka/lTi5krzXLDaec4gRct3emZ+07/Xweb8tcrzrUQD6322tnOa
         cuo2/VY15srciBIjri47+75If1v7gBM+E27aDPS8hYGtnF8CmXHp+1DmavSO/J0Y+hsU
         P0rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EAJN/e5FJ07cFXq/q26G1mdXzni8ZdpQMQgXCbxbVgE=;
        fh=aTXIhzECS4HB8Y8ZdzYgV5RXHibgMXB08Cbd+L+IvH8=;
        b=J22bJrimIzzqocutZjLZoPv7y3xx+CfKhPsk/ePBg1/Ddm3yMiiKmiEtKlIKvvglFs
         /VmLKHT91bQMpHvrAoPf/ZTME4qZmHin/7htznGIWZ8tYYUBrRThAsF31P6cBC6tLZ4u
         54yeVpoZzOi26OdjHubH0CngR3YyfHpw+YKF0C/QrHWBd3TWVSe+18r8x5jQbuQJmiuo
         7BX9NcQDZj0K/S2iilnGoyxfAtjzAVSnPP7Ih0Mvv9Y/d93vBZG7pMI5hXtu4JpeYSf2
         ZNce2O0AIaZy/T6WnTo61mPgmTX2jDP0IVp+/qMyIk5r42qPi/3aE9+o+zYwZL7R4CI3
         pt1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796899504; x=1797504304; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EAJN/e5FJ07cFXq/q26G1mdXzni8ZdpQMQgXCbxbVgE=;
        b=HGhDqcOpnvllZQCW+QdyGVqM9ePMixFfvG9M1ydw02GDNMaXvADX8DMum1V00xgCPK
         3EjS+/eQWRa68lsOJJXbVeaH5RsQivQEwISGkLGqAE9f4+zqy43GCjQqV4oH4OHxyhPl
         qDnzmKz1Gsuf2qCUtZd4D99nou44EBRkoFB73ZXKSW/uwbbsaKWznWCK1skFCcPLlMbA
         +zyzNLK/CQMt0RWthRz8bQN4RIEjXpWeaSoFepVDluUqZcQ3AvgN0S1S2awRjjdkt9nM
         CM7Vd8oorCKRUvDFNVpVGI0m3jg/50qXJIUVkQJDbX4ktAVrJvY2eEeR8s5Op0Wny09u
         Q2pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899504; x=1797504304;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EAJN/e5FJ07cFXq/q26G1mdXzni8ZdpQMQgXCbxbVgE=;
        b=ChCuUNMhq1xkk/YclLDWd57Kw5KzY+A2kl1S2adR0SiyGQRb++7G5rQgGyf83poQAC
         4i+MurB50Kb/kW1V/ho2wf8pHemxXRpeTB7iyxRC0Rs0esBAVe9p3pQE1xSY8/BO3XN3
         RrMySA7m9d0W1q974NuPKCKFlszH34T4mwnG0knsCJfz6RBC/svgp12tBz4U07+H6klS
         mTOACaMl5fPn3OZQI4jyv6kCKrhIvM4JHOtQie1GGkjTZXkemJ96F915P+puE9UjMprj
         d3m3y5z0KJoP0QnX7awtk6VZ8A9/3zKT889Og4E0SOPboH9nWeblw9y7ZLzzvaGBj5cB
         wuhw==
X-Gm-Message-State: APuU4Z8imOQ351OOTsfnkT6EJ/pubj6leJQViDoCcdgp0+opAxLJMnCC
	SjRBsUOeqzcPXRuu9bGr/GUlXgnLkpQC68QvFmJdgY2GozyVfCDlki4/e/MeglZL1AJ3Q0zSBfM
	lVj11l7FIMVvjcAJSjGdPnyZKe1Fyan+Zr4sgYR/eGg==
X-Gm-Gg: AZFdTZew8AzvACvbZypqBldAeMUPZPtRcjeyqdZRa+qefsiW0r4HRVQGS9gh76ckzni
	6LioXSYjGMfnvZ9GEiaJRsm6a7ZAZLyFijhPBSLmAb0GAwDkz9mTOJCIniAGX0Hn8ptChILfkB5
	+9TaUGFTta3uu4FyU7tS7OO0uRteop62XnCFP8nuE4wZKP563iLBEfzupIJaJJ35hcoC1K7+7Og
	WKzzqtg4cAIa3wYG5KBJbmDmoXVeLLoJmjssXsHDfPJZF7v1FKLIz/KrE160CTHkgZDAIHuDtW3
	qdneAdpto7GepnGtJHXQ/KGpPt3jFBy5NK928RQ9wsNHf9LbqXHw5crGoYkMdxnYIY8t28hXsi/
	sTVGhyi02b3NQB5zW+f+ZIW95AKbTtrnUhSXzwA/6p9+KyaIyc9qzxjUKrqtdZpnde/Tex52U03
	bmfkSHpNonxfV+Dz4X1aheR+dLQtFbjCwyzA==
X-Received: by 2002:a05:600c:1d8e:b0:4bb:e402:33b9 with SMTP id
 5b1f17b1804b1-4bc0ed41079mr110142975e9.12.1796899504239; Thu, 10 Dec 2026
 02:45:04 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <06241ebabae1513e11304ed0f4f1c5f191dea5f9.1796693183.git.wqu@suse.com>
In-Reply-To: <06241ebabae1513e11304ed0f4f1c5f191dea5f9.1796693183.git.wqu@suse.com>
From: Daniel Vacek <neelx@suse.com>
Date: Thu, 10 Dec 2026 11:44:53 +0100
X-Gm-Features: Aa3M54rCoAE6biAa2hqG7aox1Xs8tdH8Z1IdzRYaFNmF6VUIP038F6sr4N1IhbQ
Message-ID: <CAPjX3FdB-Zz4BTsN8yN7SOuq2hJEkf2xNx5sF8K=9753Ya8eKA@mail.gmail.com>
Subject: Re: [PATCH v2] btrfs: tree-checker: ensure chunk stripes layout
 matches the profile
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, Piyus Kedia <piyus@iiitd.ac.in>
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 02:27, Qu Wenruo <wqu@suse.com> wrote:
> For multi-stripe profiles (everything other than SINGLE), they all have
> some requirements on where the stripe can land:
>
> - For DUP, all stripes should be on the same device
>
> - For RAID*, all stripes should be on different devices
>
> Add such check to tree-checker, so that we can reject stupid chunk
> layout, e.g. RAID1C3 with all stripes on the same device.
>
> Reported-by: Piyus Kedia <piyus@iiitd.ac.in>
> Link: https://lore.kernel.org/linux-btrfs/20261207140632.2586581-1-piyus@iiitd.ac.in/
> Signed-off-by: Qu Wenruo <wqu@suse.com>
> ---
> Changelog:
> v2:
> - Fix the condition before calling valid_stripes()
>   As partially remapped chunks can still have stripes, but will skip the
>   valid_stripes() checks.
>
>   Change the check to "num_stripes" so that partially remapped chunks
>   will still go through the devid checks.
> ---
>  fs/btrfs/accessors.h    |  4 ++--
>  fs/btrfs/tree-checker.c | 47 +++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 49 insertions(+), 2 deletions(-)
>
> diff --git a/fs/btrfs/accessors.h b/fs/btrfs/accessors.h
> index 8938357fcb40..4f35c46bf1a1 100644
> --- a/fs/btrfs/accessors.h
> +++ b/fs/btrfs/accessors.h
> @@ -187,7 +187,7 @@ BTRFS_SETGET_STACK_FUNCS(stack_chunk_sub_stripes, struct btrfs_chunk,
>  BTRFS_SETGET_STACK_FUNCS(stack_stripe_devid, struct btrfs_stripe, devid, 64);
>  BTRFS_SETGET_STACK_FUNCS(stack_stripe_offset, struct btrfs_stripe, offset, 64);
>
> -static inline struct btrfs_stripe *btrfs_stripe_nr(struct btrfs_chunk *c, int nr)
> +static inline struct btrfs_stripe *btrfs_stripe_nr(const struct btrfs_chunk *c, int nr)
>  {
>         unsigned long offset = (unsigned long)c;
>
> @@ -215,7 +215,7 @@ static inline void btrfs_set_stripe_offset_nr(struct extent_buffer *eb,
>  }
>
>  static inline u64 btrfs_stripe_devid_nr(const struct extent_buffer *eb,
> -                                        struct btrfs_chunk *c, int nr)
> +                                       const struct btrfs_chunk *c, int nr)
>  {
>         return btrfs_stripe_devid(eb, btrfs_stripe_nr(c, nr));
>  }
> diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
> index 89eaf7e724a5..eee3c089129d 100644
> --- a/fs/btrfs/tree-checker.c
> +++ b/fs/btrfs/tree-checker.c
> @@ -956,6 +956,48 @@ static bool valid_stripe_count(u64 profile, u16 num_stripes, u16 sub_stripes)
>         }
>  }
>
> +static u64 get_stripe_devid(const struct extent_buffer *leaf,
> +                           const struct btrfs_chunk *chunk,
> +                           u16 stripe_nr)
> +{
> +       if (leaf)
> +               return btrfs_stripe_devid_nr(leaf, chunk, stripe_nr);
> +       return btrfs_stack_stripe_devid(btrfs_stripe_nr(chunk, stripe_nr));
> +}
> +
> +static bool valid_stripes(const struct extent_buffer *leaf,
> +                         const struct btrfs_chunk *chunk,
> +                         u64 type, u16 num_stripes)
> +{
> +       /* Dup stripes should be on the same device. */
> +       if (type & BTRFS_BLOCK_GROUP_DUP)
> +               return get_stripe_devid(leaf, chunk, 0) ==
> +                      get_stripe_devid(leaf, chunk, 1);
> +
> +       /*
> +        * Other multi-device raid profiles should all have their stripes
> +        * on different devices.
> +        */
> +       if (type & (BTRFS_BLOCK_GROUP_RAID0 |
> +                   BTRFS_BLOCK_GROUP_RAID56_MASK |
> +                   BTRFS_BLOCK_GROUP_RAID1_MASK |
> +                   BTRFS_BLOCK_GROUP_RAID10)) {
> +               for (int cur = 0; cur < num_stripes; cur++) {

Just a nit, `cur` could begin with 1. Other than that, it looks good to me.

Reviewed-by: Daniel Vacek <neelx@suse.com>

Thanks.

> +                       const u64 cur_devid =
> +                               get_stripe_devid(leaf, chunk, cur);
> +
> +                       for (int prev = 0; prev < cur; prev++) {
> +                               const u64 prev_devid =
> +                                       get_stripe_devid(leaf, chunk, prev);
> +
> +                               if (prev_devid == cur_devid)
> +                                       return false;
> +                       }
> +               }
> +       }
> +       return true;
> +}
> +
>  /*
>   * The common chunk check which could also work on super block sys chunk array.
>   *
> @@ -1143,6 +1185,11 @@ int btrfs_check_chunk_valid(const struct btrfs_fs_info *fs_info,
>                         type & BTRFS_BLOCK_GROUP_PROFILE_MASK);
>                 return -EUCLEAN;
>         }
> +       if (unlikely(num_stripes && !valid_stripes(leaf, chunk, type, num_stripes))) {
> +               chunk_err(fs_info, leaf, chunk, logical,
> +                         "invalid stripe(s) found for type 0x%llx", type);
> +               return -EUCLEAN;
> +       }
>
>         return 0;
>  }
> --
> 2.56.1
>
>
