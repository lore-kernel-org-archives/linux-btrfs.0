Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509344;
	b=gk45GITQE7MR0ItC0iVyqhDU4zaFPpTCULQ0cS2OWoHcKqSqGwsq5PmZpxh8o6/WS7Vz
	 YFCvmE534q2/l5w6MEB9wv3d0dPDhPUXbAyqru+Kfd9ZJ+aoTx4VMiIliydXNkjRzsehi
	 PTnljQ6TaLuVVTwYyc6Kiw67RjwIEQ1junSXqi515dkop1RUWvveJQNq8LYtWLoUCGGEx
	 mPijfl9av1NU5mVYSlLXYZxNiHUZ0To6xYWUkanvb48RWxkqNauQx8O3ZjisAYTcwPFOU
	 Qb+8DJ2pxvRR2klvhCbI+Xjli/IDrNshVVOgEhVU2OgkFA6SvVI/ObrsPzVn3sMFVfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IKHxDYkddipwpibRYPsuc5MxvZotxEfkuLSgfxTGg/Y=;
	b=uqlGDFfGmyndw1wEM6GrWy4Es6IxAV0L1ZDdiqUf49Ap7y2hUIT31LOCzQNoHoUekggO
	 hPYLULxOlVX0YpVV5cUhQD9FtpY8z1it40tKicbqWSKzrq3ZDbT7rdEI+uFoBlxmNXRlf
	 xFcsU4+ePJhoVfa3IwK3mQMli6Q0UlvreLm3+wY/OBM3FvdIx6V6w3Xb1E5CbbzMrdXlt
	 DgB7CmviksealAKUWMTxn+axK+dkkzOdQiCcPHDIE5oHjd5vABnAPvta6Bm6j0Mix1CK3
	 aBbWBJwhXtIqLFaSuVAslumUfsTaVdBGHVMFLCn5GPOOqvkZkar6o7eF24uxwIdr3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=DlOZaLLU;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02021606A687
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 22:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02021606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=DlOZaLLU
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c527383d51eso197120966b.0
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 14:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796509341; x=1797114141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKHxDYkddipwpibRYPsuc5MxvZotxEfkuLSgfxTGg/Y=;
        b=DlOZaLLUvEabzhOG5djk1mFdaxLIb3MbWOTDpMAuYaqRe/zYtU2kexvK4t6KhqT/aX
         B37nfbAyQ/ApvT1rrG6nArwgWttGALVhPyZSm0qKygCrizxcuZhhKhBD/A1BMdO9QTcr
         VMOjoGOubl9nLx4slQyeqEODKdfXBfAZOI7tQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796509341; x=1797114141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IKHxDYkddipwpibRYPsuc5MxvZotxEfkuLSgfxTGg/Y=;
        b=sZ0ZG4GfJIOgDpHXvuEOE2t2Myn+fVzXQw24FU57TqTISz7YcDxf+TU2G9zEbDGZ4H
         Mo22npO4TxzKsx+/rfpFL56rCisHRvm99+6+UcwSYAR/MFgNcBJEioo2q7tEEoFWXgPv
         fk0X6LGgrVSn8ZPfj5M3eCjhjMNl5fpYCRAvlXNa4Wo4Oxvb9zhYgFMhtXZqF99A+Azz
         4wkwcnmhBnzD44tUOauM9iB71NEBQepTefEXui4l+V453/ISi8UpffWdIdqyuq21k+zh
         cr/2t+MFdRSZXG5rvIGcIN5sAjus3R+BDU9DSbf08Y1aY6ExImKY1fa4HgDXT39Ne4o/
         CTHA==
X-Forwarded-Encrypted: i=1; AL+hErHbXqZlL0seZxY4Z2OX+665XjYU8fdrQg+/8xfm+CLciUWAmVaN/Z46+t4hqDc3nfW6QlOQTQqDogNUjA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8mmCfaUPR7Am1rM/tJNpTOqGkpR4pG52gkmAvhLNzqLMw0jZbV
	jZZnznTpwNH3e7BB23so1ktWvWjorkmJokrUwNhEHGoTu0zD+M9DmJQ8YL38GnQc7ySsWXQptfL
	pbmWZ/Bc=
X-Gm-Gg: AZFdTZevMiuPd8bU1dz1amCVtN8HlUYXZlAo603KsDglhFx/e6JmNdZbeXrtUMO2e0l
	+ve/lB9lyjqI4MLmeSBuxkT5RiIbEiLnpjIZKcp6RYzQtBOgs9njTwqeKKlqW3ABdYkbfmIXmGu
	LuTkD0R9FyBiu++Eq4yTWa/X/h/VB8Gmu7BGH5o9L3yDbPl248Nky5FCOdXwm6l7RFfd3Gpb54k
	dmUHpOfq0UJr+N2xq+410oQ+gizy3MQxJLb9C8zG2GIs9ZIayLiar4XJ+5YqYJfn2/m97QF97d3
	UoH75UtAlBmiZKUip1wW3IjPtTXUOGx+2M7oEION6BE1yZIfXS/4pETCR6lsh0s2+epqgf8XwYS
	4d8E+Vt3UFMWz/Ok95yAZt7MsPsjWm1aAtDRw9mSL2xP8oUtzxKeiVmS0F4g6Ofqac9cbqcE1dk
	yJlF46Z0XtBSgwdKH005xxTzi9IhQ3SkhAag/nMoU273clX86a19Fzu2TYC1HJ4tOC3rlBE7jzM
	fcD1SloXzbicFtT0jYS5YyMKtfEz/B3ETPw7rxTmmDdzFfKXsrJXKS96bgG5WpTJ1NeUYm6M6lH
	ddnZ+cXdnm8vL9r3SoHYp2tDG3jJPR/iIWFwvcJlexQIkptGWtDRCfQIhyM20GBWhCPTFWNqTap
	q3w==
X-Received: by 2002:a17:906:9f87:b0:c2e:7fe7:2898 with SMTP id a640c23a62f3a-c5262203fb1mr406064466b.12.1796509341276;
        Sat, 05 Dec 2026 14:22:21 -0800 (PST)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com. [209.85.218.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3eb9ebsm281108566b.47.2026.12.05.14.22.20
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 14:22:20 -0800 (PST)
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c554563b826so58795366b.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 14:22:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHbrScZ9uG/r4vX7S/C1L+YCMGmz0rRSQ2MZn3FS87gJHDYeYjEQOM6OXqgNO6XRaoAKoOEaey/8j1wJg==@vger.kernel.org
X-Received: by 2002:a17:907:944d:b0:c55:27b1:2dfd with SMTP id
 a640c23a62f3a-c5527b1325amr120435566b.15.1796509340647; Sat, 05 Dec 2026
 14:22:20 -0800 (PST)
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
 <68efd4e3-bf51-4f2f-a43c-8db5b7065c11@suse.com>
In-Reply-To: <68efd4e3-bf51-4f2f-a43c-8db5b7065c11@suse.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 5 Dec 2026 14:22:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgjkTp3HkMxgECWqGFRDWshvUnErW1h_+A95R2ED7Zcww@mail.gmail.com>
X-Gm-Features: Aa3M54r0N_1Yyv9M10ptPQiiT8_AKajUYqIjU79HeGey3ADOOQZ_bShsTXIPKTU
Message-ID: <CAHk-=wgjkTp3HkMxgECWqGFRDWshvUnErW1h_+A95R2ED7Zcww@mail.gmail.com>
Subject: Re: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_root
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 14:10, Qu Wenruo <wqu@suse.com> wrote:
>
> > @@ -3946,7 +3946,7 @@ static int btrfs_init_file_extent_tree(struct
> > btrfs_inode *inode)
>
> This line wrap breaks the patch.

Interesting. I thought I fixed the gmail breakage (twice now), and it
does look correct in my sent-folder, with

  Content-Transfer-Encoding: quoted-printable

and that line ends up looking like:

  ... btrfs_init_file_extent_tree(struct btrfs_i=
  node *inode)

in my sent folder.

But when I look at it on lore, that content-transfer-encoding has become

   Content-Type: text/plain; charset="UTF-8"

and the damn thing is wrapped anyway. So there's some *second* set of
breakage when sending things with the ostensibly "raw" gmail
interfaces.

I will explore. I can send using b4 and the kernel.org address, but I
thought I had finally figured out how to get around the gmail
braindamages.

I was wrong. But I am stubborn.

                 Linus
