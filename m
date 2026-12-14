Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275419;
	b=t/hK3kCJkrMYCsqJiJUBkTxk7i8x7dsR3U+p+hyq3Rrw3DSKHOLsRz8ZZhECm2OsjNED
	 RloZclb8WhDe0uEAL0RK4rh2WgW3/xmbNzcvZNaByDXze2NsEGRzaabpe/yBAVvi8jF22
	 dpeitFjzP5/1EPBcIFUAFVNn9JJOrEGtTEW1EUYUxxBHCfMTZMdRRem7HowQTW6zOsuuw
	 vW4gKPRQMwnPPXdlvoGzWsEDXL5zaKMTUBaC+uqVVEv7gUdUIdwDKtUNVQrTakP/yl1IM
	 0d8G7eR+rhGRfLpTd+emirt27PSbJHFdzcYcCFcw36JxlwxLm2y9gu+ZtrskZ5smLCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275419;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
	b=VSQMQqhn9jAKC+DoRpO52VxzHRlcGogWhob5nvIZRlMWgdxPVGZOa+b1+4bZ1zAR5brE
	 HnK0011uFibRjMsjsfpSnih1tBty/C4mVvC7NGVQmYLwDTcJ5xB7/rxNSlYrQ89W5UpCH
	 alLHfbpswLAg1sgWOANKpJ/h0enBvVWh+oN4RRFd/N4D5k6X9UO+yYe43F0mYcDjpchLs
	 qrKvILW0cHyAjyAaZ24bj5EGOqM4wSS6YMvh0LmBv3FW64Jo2MCLG/WEdHod1baBEbzEm
	 qG9ERijc8spbAj1I1e+6pOwLdP5wyA/N3bWeh3WInEWh2+CKkq23pHt0Aelyp10vrEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZmhNo6uh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mmt6un5b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C07606A33D
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 19:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C07606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZmhNo6uh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mmt6un5b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275418;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
	b=ZmhNo6uhtwZcMpSspAXNKzWeNafVxahW4KU0nR/HeNaFUeBT4kAaGh8qnBX2Z+4UU/gsHp
	gFLd/ZyAp0CFyAJpRCIU7O4eJFTjquJyvoAeyFe1VK1ixT5cLh0CkbQooBL5KdpMl0avLo
	RVDT2hRIZyuyxryMXIyE7IvnWPLrZC0=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-141-8UxQKSI7OViXg-RcskcZjw-1; Mon, 14 Dec 2026 19:10:16 +0000
X-MC-Unique: 8UxQKSI7OViXg-RcskcZjw-1
X-Mimecast-MFC-AGG-ID: 8UxQKSI7OViXg-RcskcZjw_1797275415
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-680708d94b6so2500578d50.2
        for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 11:10:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275415; cv=none;
        d=google.com; s=arc-20260327;
        b=qVwrAhHc0FPye1hMQiP9UJQPzBAdr5CAHJ4T2+26O7eeWXjzFnQzTf8WRXzEoUc4VA
         Q0zLBW0Idqj2tDzkzH1Vpl5hd6T4qhhPNBpzvN14BaFFJhk5sXf6k3KWq4icHeIBDlkb
         /VT2CDmJiUO1SISfa4XoarFFwAuP3bajfpx3k8UVN97U/aESpTZcN5sgJGQxedlBY9EN
         PrF8ORXY7fJxu3roajoOMQa6dVGwNKjj8U/PoNiGOKNYB5LffknkRih3eeDKTzVNyG6T
         boS+zxIJYqy5MaTGFGQagbCnLEIHHaw1BgCnjXn17wtw2OEgw7KVPxLka7t/ZiOb1QXA
         SpTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
        fh=V/Rw8dUVMn8PzMzEEsxhjvP36d6DBbG1EBxbvTd6CRU=;
        b=QUAWrjqwh7ysHWqgRj3fXmPzqvIQ0qc/rgyRU1AGf2fY7dawDmF212dj2Op9vLUya8
         3CUTTUOuDq3yN8lPkvY8qdTzfBtFy1s4RhYNwKU5i3E8cYhnpDpi8VO0a/3G+bBYEzg9
         eghAFBL4wIgUnbz9IvlsD2RzcaY5I0Jbr2lp79yFrcmc/L9WtbdeGAOOAP89s3yDumkb
         MaPukxRnpUW+MwNRK7vVur9fA6/CYdE8R6Ln2Z4ErhTtMc8z926IaVCgu1Ay3bvCxzNu
         5y7PrXuYo0jrkX3bYK4Wze5sFl4P2naZiA0oXzKm+Ow9WFVLOOGUI8Nu4Gn6uRLj4BFM
         Fp8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797275415; x=1797880215; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
        b=Mmt6un5bCmG+yfdUML0DvZuvGVsIXFm3diG3yhro/9i2dadGMB9gY7rTIJsf8qslct
         FZUcmu0aKh6KdITLHm5H3lD1rLP2QoPiyngALa5kPpjt6HqtO0Y0B7GIgPNawK3K2aW8
         8SquG5+W4CWNkDZjc//KpQOGpyQ24BU9iYXT6wX6u3nchybioVzJ7o9rKKQviXZA22Ur
         g/QeB66hautuz2uoN+nQvHV2SpKKTpRc3PsRHIDLtwr/J+Xwq6dBTscUlCRupje4oqK2
         ULw2hQ3DtAe2j37WJgXz/07VoSaWaR3KaDbNoG69IOzj9VJ+SBBOnQZ7zbALGBH1jO6N
         qyeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275415; x=1797880215;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
        b=CHmThwJ0BcgF/bVzaYprjx+sdmzw/dnTHlD/ltBxkmiYW7d8uzlr5cPIRl7P1Clr+F
         18CFbaBZwRaOLnMauGFEWx8jLf6mfyHbde0O3AydKg2NIGd8mWS6psahf7XZPMt9I0YD
         o40lwPtTgAcs+XI5GkCveCCrk1wKwD49Gd8V9UdvswVM1aEmLMRGMKNUoqs+e1ViqKsb
         Hv0bIoRLS8EL8KcfeE+cIHdSTUMQXGrgRR0EYa0Qgaa1jmp/GejjbpSIpJ6BkH5+tv7M
         e57NbWSqXbGA1FTAVTTQNG1OviiZZERmeQfeBbT80UWSBYMJLnC6sIZsu8WB8DAb7nEc
         GGZg==
X-Forwarded-Encrypted: i=1; AL+hErH7KBEYRSNzYn8HIv9f98B8zx2FMoBvIXTFyMrF7Tp/2BldsCCg1xoqq3TmphXhNXOTsLY2Jx+NrZ1I6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uE61ZCzbcYrSAjJsBn3+deTSBpDImn82Mc6iBwg6kJQkOmDwyVi
	JBmdXzndExHIipzHXazCv4NiZyZFPW1f1UB7Xg+oUhl/r6zlv0WbiVAGgFXBe04vJctNGExuSk3
	mmuDPIRF5oXZwZI7xc9yVBCRdzdImm2fcgymfjZsZoh/4qDyfTuJ7aCt7dCAHYz/6zC2GdThHes
	DNJdEcRTAIuoFx8kE4d+G0m2hPNwqkgCbsoiY0bJM=
X-Gm-Gg: AZFdTZfb0qmWP7LT/1g04RVSYGqXnblWAiglWnqFhVBRSJi4ivIinQdNpWcoI40nfGS
	+0GcR/scUYkaclAUU9MkKcNhy0uYXuJIwqjMFr58Pku4eCUJpK88/cliAn5NIgOAydqzHb9oUEH
	6yrQsHdiuIZLLiUMFjve50utxQafj7HigcjKuId0M27uhANayw9Sz5nR1KQPRYeXt2m8KfTWrSU
	SiSNXXKRn6iDa6sxKn0rAqo6de/Hpocp3xlvPcGeNTb4w==
X-Received: by 2002:a05:690e:11c1:b0:67d:b995:a5af with SMTP id 956f58d0204a3-68067e16295mr2466112d50.116.1797275415152;
        Mon, 14 Dec 2026 11:10:15 -0800 (PST)
X-Received: by 2002:a05:690e:11c1:b0:67d:b995:a5af with SMTP id
 956f58d0204a3-68067e16295mr2466098d50.116.1797275414715; Mon, 14 Dec 2026
 11:10:14 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-6-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-6-f7b64765130b@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 14 Dec 2026 20:10:02 +0100
X-Gm-Features: Aa3M54q81AxzK5q0CBe70u0xA38VaSitncQ2tERB40OCIFM9ArxO8ZAEkeKLYJU
Message-ID: <CAHc6FU7xaLucNpiwT_MXLVU98uozRnKOCHcH4-YcroRN8rQ8Tw@mail.gmail.com>
Subject: Re: [PATCH 6/9] gfs2: don't handle page faults in gfs2_fiemap()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 17:43, Christian Brauner <brauner@kernel.org> wrote:
> Commit e411d74cc5ba ("gfs2: fiemap page fault fix") disabled page faults
> around iomap_fiemap() and faulted in the extent array by hand because a
> page fault on the extent array could take the inode glock recursively.
>
> The extents are copied to userspace after ->fiemap() returned now so
> there can't be a page fault under the glock anymore. Remove it again.
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  fs/gfs2/inode.c | 16 ----------------
>  1 file changed, 16 deletions(-)
>
> diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> index 2c2dc459c037..fccfa8d42873 100644
> --- a/fs/gfs2/inode.c
> +++ b/fs/gfs2/inode.c
> @@ -2206,14 +2206,6 @@ static int gfs2_getattr(const struct mnt_idmap *idmap,
>         return 0;
>  }
>
> -static bool fault_in_fiemap(struct fiemap_extent_info *fi)
> -{
> -       struct fiemap_extent __user *dest = fi->fi_extents_start;
> -       size_t size = sizeof(*dest) * fi->fi_extents_max;
> -
> -       return fault_in_safe_writeable((char __user *)dest, size) == 0;
> -}
> -
>  static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>                        u64 start, u64 len)
>  {
> @@ -2223,22 +2215,14 @@ static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>
>         inode_lock_shared(inode);
>
> -retry:
>         ret = gfs2_glock_nq_init(gl, LM_ST_SHARED, 0, &gh);
>         if (ret)
>                 goto out;
>
> -       pagefault_disable();
>         ret = iomap_fiemap(inode, fieinfo, start, len, &gfs2_iomap_ops);
> -       pagefault_enable();
>
>         gfs2_glock_dq_uninit(&gh);
>
> -       if (ret == -EFAULT && fault_in_fiemap(fieinfo)) {
> -               fieinfo->fi_extents_mapped = 0;
> -               goto retry;
> -       }
> -
>  out:
>         inode_unlock_shared(inode);
>         return ret;
>
> --
> 2.53.0

Reviewed-by: Andreas Gruenbacher <agruenba@redhat.com>

Thanks,
Andreas
