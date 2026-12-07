Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684336;
	b=yGQlzjrMQ+e1PdtofnI5VeAittyy7OVRvzlQ6eRCOlJtQ+RxFJMkEtR70dlSYv9IPJi8
	 8L7CUNpA/a64cXjgxt+1/q1IOG4NTNTsPxjA7TVjeSBCevVQr45PkXXLSxAqbX2V3Q7Kk
	 cTaMyzyukoZBaxEn9D6LXaJICSc8i54/qRS6fBqEOdut+LicY934TYG6mTOSO1lO4y9De
	 ge+ZePCpTFLiQZWr7k78sM2n8V9+J+xlAgewGgHeDFC3SHTXp/xTSUgja3k0EFtrZLizv
	 i8UifTkL7QSzpLOdMC4rUYQNLnlG2vE81hZWOEw7qxaLpRCIyZSsaxsxypgC3xD8GEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
	b=TYmklUOsUo8D2T1Jgzynpft6nfIl82tEIbdT0RII4lDxEhkYnGm5dgUXdSC2UgpdlIrf
	 taOH9KdKKOXgXkEaMyvwdAENq0j+5s29fNJ9NlJzzttD3vwLuLXyPmoOIedi85S43i4BN
	 kJ3P29PJGneGQkm52yt8YDoqUyjFduTge3SPv+3AZzbFuwg7AIpVDHlwsK4jY1Arry0ni
	 PJXos0P+C0nN3pSEylFQo7H9VNUuGmeTeblxLQ7XsiKwSLLcc60WO7QI9tXTNlOjkVF7q
	 avWHiPv4KgLdqbKfdi6vs9rv+1Cd+Z97rO6+12sif8z/SrkkWWlEcv8U1XBW6qA7XRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643BE606A334
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 22:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643BE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso4668362a12.1
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 14:58:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684335; cv=none;
        d=google.com; s=arc-20260327;
        b=Vn58yrPVp6mvPPKbQtK+kbOHDsj88m8stDIcraQZC9Oly0KZh7c1ZC7Kb2LzFqM5hi
         S+Eyjax8GBhnNJp1Jh4X9ZC8qHC0VwC/LYvW71VQmMo9ASQQv2mfGZrmVqo9hHHWnifU
         IA1u8S1m/kepXdi5WSUUey2i8WcA/12k+VAmKwV5QEhm4UnJn3Kvka6OpJF6ZSf2+94O
         ZNTt8GBR4TFYPJzclUWD4S8J5qS6XgrRp8oaW93oZw2qf9vMQBiPuJQB8M6nDorhr6yN
         Fnlhpbmk+ftr1EbgJwzNg/QKZz2q1oPSFzeBypKO5g9NqJLb9SQ7a9SHeMO8dLKS2t72
         IUlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        fh=2avsKtRBv4WWQGQAXU53xVTvGVKJXRAB0m9i2S86gQM=;
        b=fUrl8PoTcFE7pSC+XXAZV9ZsITKp7pVJ0nuGksM+2W51pk0JhylSQW2vP3M2xhRAgp
         xeHRh6aaQBK6s70mINrWqESEeCaaon3i4JmdWYr2J8jlmJnDsJWFRsvddixIoUSkUhSj
         kM/oo7HLO+W17JzLAhEfBJzTGlWu7fbSbjOPZWyqobmnq2yv7kIpZ0PYzMWDTZNvIWpK
         wBUdGBCh96f77QPFTBHW6aBnpw2fYdi8jsUzth7C71LeOuIU6b0TiHDn6fp4+inGBAqv
         6UzF/72ueDbu+E8fQ6caGvytY0cPJUrYG+Fn/d5I9LknVU2KOqydZZHj7B2ofZ9ETGnv
         g+Ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684335; x=1797289135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=UBVHVJvQkTDbNLTW6ciKWSB9VmKcLSxwRV3dKaJIzqT3FqKGKVdYDa+IcLyunE+dA1
         DxPT1Y6LKVK5hPLNcj0RsggL+oUmoYnsYNJXS/Q4+fNFiTCrmz2qwYGwuysL2+T9D1jD
         DLONLla/YXVJGVeN5qkO/NjwqeHwHkYEeRp8hY/+9Nvw+s0o538ZsdslGFNB+mrw4nlK
         ZpQW/HI/+eu4xKT5G4/cmmz+Acd7DGCM5ASdOlp2eNVkYB3+6tRe33UICNr7shHWUOne
         TcSNXAWI15ieM9KNNdzWptAIkkl9/b+wvbQkTWMbBLbTPBjgajZ38kXwJbVfGrOU6v5I
         14Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684335; x=1797289135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=sagAiBb1PV22UMa+cmL7zNcspKA7jANmrXPot3AcQ5YRiGDP7UNg+T+nXZ09TQUobW
         oLtORfE80vS/AQbyuYC8hN1uLDvJ3uKrEtZMVCLMO9j1OLCz0sabJdtozVwOqg6INpTu
         ulmd9zuF78Oyo3JRDeIoCexyQT1JofV9OEUuppCBA38dCqCJ19GlyN6x29uYhvPKhX3O
         gAha9A4WrK51P0IJa4++9FhLONQJ9TFEefc8OTYuubA97CwPHbgmbo9nAQl9BWekHqU2
         J1USUkD4i5/xIfP1EwAgDuRpf413d2fXLNztE3kElc/eN7NhDh9GKBq58u0PNSELxIkw
         li0A==
X-Forwarded-Encrypted: i=1; AL+hErFNJ6C42GwgY0+bS3Ke7VmaInwCqmha6Z7uK0f1QTa7NDbyncb/BhGgUHpGu0JFMMWAvI6hJbcn99oLBw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKiREs3gxkOyUeblyJOz9twz/UTGCQjsslccNmgBAtGu8VYwg3
	9UsbLsLRAN2P6Xh7W/PWifmpd1QFlpuXxANT4Tg/atM3kTuhad5V1R0GmIGoAfHS5Ik2eHyGsma
	MofbiVtOlDF6dhuItBU8eSyxyv2VbT5M=
X-Gm-Gg: AZFdTZePHhjNor2WLw1sVMOtcjEmehjOnFyTyXup+4l+5/5S54TkpY6G14rh52sv8fY
	r1KrkzvDoIPAN4xi/IUwspc4C+bvvNJPZv8SgxcWUyRavZpOhrmYFbONt0C0F29OkqTP0rIkeXR
	gT60BOJI4rwW14Mgo0ya2iFLkaYXl+g4rn5VegHXw62MU5cWgO43JzQlXT5PAaFYzTWXlUcUir8
	voZLiPhBsnhhZWm3Mk2MYQHCySKIOb7dNou5e4HGS1MScg7BjQuRI12D6zFeq/Nn2pYuM+F1oW/
	8Vk3i8Y10c04UKA2wVrE2j8oQXn17gNquTdXN9cHrVw9cdaNgqpwXQecHjT62ybsRoZ7T2047NJ
	X4UJItpHY3zAWp7kQk69RKoNiJ3GydNF7nWF4IVYmcxOAQ2ZetVHOOCO9gqkP+FEbJ+I4Bg==
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr6830383a12.38.1796684334319; Mon, 07 Dec 2026
 14:58:54 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 7 Dec 2026 23:58:42 +0100
X-Gm-Features: Aa3M54oANVqKwkJCPLy1rTUUK1Zn1a76EnfhQKuevBh3L_Rik8WHgOTuqjOSVwQ
Message-ID: <CAOQ4uxhUFZXKFn+OY6m__D9_dMxpW3Wn25Zh3Anp_4673ar0fw@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
To: Eric Biggers <ebiggers@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, "Theodore Y . Ts'o" <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	"Darrick J . Wong" <djwong@kernel.org>, Andrey Albershteyn <aalbersh@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:30=E2=80=AFPM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> > _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?

It is not really "another" way, it's more like a different API revision.

We created the fileattr vfs api and later the syscalls for standardization =
of
features that different file systems used in various different ways.
This is one more step in that journey and it came from a need that
could not be catered with the existing API.

Thanks,
Amir.
