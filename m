Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045596;
	b=WEImWxAtTCO0ia4IGCuMiII1Gw5i1ODEOtX7upioej3ZUN7y9JzmqNx3H6lExtI8SXYQ
	 aNMwk5kW27aeACyPsHER2KLRcW2k/7oNs0xJkoE+olxaK3IcGqRCOPYHCXDLNVzmikXrt
	 ARtBY+Xt6DJwdsVklcn22gYIEMQnGMIpl8sQ5sXBMQXj19iymGBvBcNzPkaNEa3+RiMMj
	 WsJqL4BhsJ0QBM2FWy2+jA4vMcKwhWS60Y7hDT0LHF+PxKv6WSAJHUIhoEA4terEPcI5b
	 FcJOIF2Wa+ucam3zpCc3uQkBB1OZSl5C5W+HGD+8OWaNzMmzdrH+iEimqC1qgc/AlJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045596;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
	b=TLL9gUqbP0h0cSyhpMmL++lDg6zTWDMYS3LAZVqMej3uiFiQ1euvdQAHCzcI+jcNdUne
	 0x/RaTFsySWVBR1eO2CPT71j4IX1FWogBdXfa4fuwWUGKuNgqhcCrB/UGa/5SYtyuCyh7
	 spp7ACsNFWD9Cb/pnx5FYIdgslVfCdapdUTuOFzRbtQiE3srRAlf/w07VDMw479wAWq3C
	 ab2fGa9xpACp/aRi7CjQzCHdflm7n+EAsng1FFV0Cj2H7DZcX1gD5HIUzMgXdvtzXCqud
	 6K9ueSYaYE2FTgbZVea0SNddthH/9ALQl/X0Djn3qV5D9Gdn7G8c3aqZVrc6IklJKUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VV38tueD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="M2/dEdrc";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243F9606A31C
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 13:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 243F9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VV38tueD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=M2/dEdrc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796045595;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
	b=VV38tueDX7PtMiCVcPdAN9+bbA68mpLxyISQ6iHLcsGcoAwRHKwV2X8eYFvKpMSglp3uX4
	L3U8zTljJwD/JGwlUve3ohkpgbWT9U2eRqztozDs9g+BsYm0YZCko09eJ8Mh5kqSR88cHH
	yOnhAutoQ0NYBYcocT1j6B3FtBJZcCQ=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-tLPq8mzjPd-r-bIdcD8fgw-1; Mon, 30 Nov 2026 13:33:13 +0000
X-MC-Unique: tLPq8mzjPd-r-bIdcD8fgw-1
X-Mimecast-MFC-AGG-ID: tLPq8mzjPd-r-bIdcD8fgw_1796045592
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so21044535e9.2
        for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 05:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796045592; x=1796650392; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
        b=M2/dEdrcsDpOE3jCKoBA9zQnz/vvM4rodDIui3YtR326DRCDDglL0CFslId2+ybYWU
         zhVykR27QAbV01gtmUYK77tQwUatbBJeyEO/24FB0KakElTk5R98YBht+I7D/u+m6RKW
         S3eqc/ldQh2dA0Nn30nmB398KVI9UcXrKXgw0/7HsQaJUb93ffHa51QIdlBhM9y6NuZn
         zERwY8QRSmCpHdvQ/Mu8GILPem4rJaCL839c2cN61dLMa/DBMwvudJcl2sevQ4fNAKmI
         E6hWDXXnUZa4eITCzTrFwTwV7rM/EFTTRZD7WuIx1xKj3ukS9KM9TaY1Ajab5/AAsEgo
         yqVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045592; x=1796650392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
        b=wAG1d6ULcnC+RmYSmVJEkdhuzr/hvHVKUIwxbn08J9Sg1/PTgXV4GuiOhc9gWNe1Ck
         4Kh76hcrWxLtmeXgKdttPhQMS4OB+nNZHlQsZdh53KmcJLLkLCufgilxZmMjV2Ejechb
         aVe9V+/oM9sLY2i6DQzcQd6XekVQliCz+I8EdB9zvrXr5ERZVcrUd5K4E56h8ZXHXdlG
         PsKNZbVWpETvDSjPA9PCh3HmKt2vzpXwC8iarJo1FJdDPgvahAfqF5bJqa7QwGLmSl7S
         BtkrlR1jvT5+fFVIwF8vUauJjaSugIkSuWd1LZ3oDuZnp2KYYbnfhu0+hs8j8hD6pSF4
         hcoA==
X-Forwarded-Encrypted: i=1; AL+hErHdOL0ai5rPi9g2bmkE6jaomGvgunDpI9LN36rRHnpYxrE5mFOgYkZpGauDxNw7ZWWQBMGfbJ1e7OYRRQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/uc65y0Aa5ONeamT1QkkJZgzKsPu1/OoB1G8igaRk8QGMojFNk
	Rg8Rgu4Xpchc/yrfauMw5LjClFagE2nL4yo6uDPI3CM7szj+7FQeFUdJP8CXoXYmPuJVA11wz0B
	gw3bx81DKC/ovg2dlLcxIxZ0dAsZ6O7takdzfDqmDPWGT1okDQGoEbkZGCIE3CHg=
X-Gm-Gg: AZFdTZcfwNK+pCHJaqFQdeNqGFjyZc8AHEP55Qc/TL5tiyYGzbRlNvWzuQHF9t6QoFA
	gLh/8S5NKzbCuZ8TK/L/Dh+RnXBgx7dvfbJovgDgVtQ3gIi557hXSz0Sv55KC67cezX6swna3Re
	e6w78IgxJ/kdEkP5rXpSloe1M/nWD2iRlgKUJ7w4JYLSNLoabniAhVkaAP07g1jj5zPxfPuQq1A
	Nd8hxDV4J1QGNV63gBuHOxM0+kaC/nZ+vvEaar/jttUbGY5Wl/w0Vwk8gJaZDtzIYd0mTuST3Aq
	qPNtxwDjUl9o21pl9VD0XTLOdY7TjBmWP8/VqauGvDxx1bwa3AlRN18YDjOmfAjUYezuAGWAwPz
	qw3UD6xDThZ7W5ZFDr98Q3YO/hPIe4wA8kLACpNnNs2Q1ouR0W1qdwRZj+Bf7/2vQ/FSoeFozC+
	WCltvUTCo=
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bb9de0d5ffmr400418095e9.25.1796045591886;
        Mon, 30 Nov 2026 05:33:11 -0800 (PST)
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bb9de0d5ffmr400417325e9.25.1796045591291;
        Mon, 30 Nov 2026 05:33:11 -0800 (PST)
Received: from aalbersh-thinkpadx1carbongen13.rmtcz.csb ([217.30.74.39])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm562658145e9.0.2026.11.30.05.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:33:09 -0800 (PST)
Date: Mon, 30 Nov 2026 14:33:08 +0100
From: Andrey Albershteyn <aalbersh@redhat.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, 
	Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
Message-ID: <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-6-koray.fra@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129024233.2361718-6-koray.fra@gmail.com>

On 2026-11-29 03:42:33, koraynilay wrote:
> Add documentation for the fileattr API.
> 
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  Documentation/filesystems/fileattr.rst | 530 +++++++++++++++++++++++++
>  Documentation/filesystems/index.rst    |   1 +
>  Documentation/filesystems/vfs.rst      |  19 +-
>  include/uapi/linux/fs.h                |  28 +-
>  4 files changed, 568 insertions(+), 10 deletions(-)
>  create mode 100644 Documentation/filesystems/fileattr.rst
> 
> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/filesystems/fileattr.rst
> new file mode 100644
> index 000000000000..9e3515dc4517
> --- /dev/null
> +++ b/Documentation/filesystems/fileattr.rst
> @@ -0,0 +1,530 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +============
> +Fileattr API
> +============
> +
> +Overview
> +========
> +
> +The fileattr API provides a modern way (instead of the older
> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query and modify inode
> +flags (like immutable and append-only).

Note, there're man-pages for file_getattr()/file_setattr() merged
for a next release [1] and [2]. The `struct file_attr` man page is
already merged in 6.20 [3].

I think it worth referencing these and maybe focus this doc more on
internals?

1: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=f73700438c6cdbe80a28619dbc3f41708e339247
2: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=e5a0a8c70331002298f070920e18ee0ffbcdad32
3: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=8afa46e2ada9331c44d91026f1214b8ad4c1cfaf

-- 
- Andrey
