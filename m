Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817578;
	b=xLXym/oWa3UupkF5bDoT+uOXQeBMjGW1YuKMdSd6DWrbjEyr0u2oleHcsj9tnPhctFnm
	 l5AslRPb0E+IGlqmxPTy/qDoCdOQ60Ho6KTuKnRtUU1G4jYffCWeViuom29Fmb+GoY4Tl
	 bYXXqoe50DioVOQ+iOxfYK10XurPjLSXcWo5mItqIB5icBhkI1JNAObK0GzH7P0mLMC3U
	 WxhzRwfGfUXqRRNnuf0eIM9ok511QK+yIrwLenKjyUJw9BDApTms4Myq2cIZQ45Ea3tYj
	 lav6PttVVEUG55ys0e+vAUTp5xLwJsjOIoWbJWYcr8ktPhoJRodCqx4ew/0UD+F0hAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817578;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eet8hgWHA9Fd+/rBL5hosba/9Q0BezRinb0RxNyHOZ8=;
	b=tNEjKJSODeHOV40cxjfeT8WtPhZHOmsPQFy0Ge9L7PwUpZcNTlHM1PcHFIyN/ZtqlzlA
	 kpJnJjffOpB72NZ14YA9Izhp6dpX/e7uTvwo0/xfy3nURhwcDIMDWGfDn1X9lkDyR0xnA
	 5sWyzaLeXF4M1xg49EWShX2B/0ZXHtsVXP86Em1h/LP/L63GoMeep3GmJCmnwid4oYpA2
	 x+5C53uuDau/MjDK0VsdgzSYd6gYNC3XchzOgt2qZKnYZi3JsWMA/ZFGqm1+9SKncXuzF
	 z8R9aDbcOM2y+iCpQoaTD8kOiQb2UdbhY8oe7NSYRtSZ2cd3s0rpIPK+syPPCFapx2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNcT7Nwk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216AC606A32D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 11:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNcT7Nwk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF4191F0092B
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 11:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817577;
	bh=eet8hgWHA9Fd+/rBL5hosba/9Q0BezRinb0RxNyHOZ8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cNcT7NwkLy9O39Z/Q9NvlUYfnjgkuKCb0kQX5j4O5rt0sQH42dsSxpKOu/aXiRinN
	 wVzSbLQm8m8ni1PwQlWCgaEz2ba0dAYtpA63dUS/zm/Vvr1NBf9J2iA89ujDdk3tMz
	 meZ4WIvFG6+SVaO/ZySfTZfkwN5yKszdYD+mEkPp+1O4den0BDzD/17PK1QkZKTJr5
	 2CSQ29k7hacoGI9dStX8Y70RxUj5AluklqjYiSc8mPmGR/Enht3cczqze5DNsheW4F
	 s5jelEHdyqVXUcT1UdJMOBi0FcKkiXpfUSd/HSV4+PPcmPuJCLYGxCaPwYJfu+IdJz
	 oFyqotiQtt/cw==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so6324851fa.3
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 03:59:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH9umbqCGVfIFM+3FtYBIgJq/QBXYCKu36QY9TO6cvEkZYznhOaVPLEyJ1Dda194n0/Wqauzl917yknEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8IX9ccRXD9GPY/PE/RcyOfLrWD9mg18v7AIaK7J/4xdTNsfoB
	lFXU0wTsDAyLqH59SS6lw+1JUfZf16Bfp1QunOFn5ducnsZWgSuaZZUTTE1QeUQ+i8ScMsICi9o
	asimpqL59XKMy/vqB99fOlzijoa0l/CU=
X-Received: by 2002:a05:6512:31d1:b0:5c3:a142:bab4 with SMTP id
 2adb3069b0e04-5c3b4bea7bfmr716430e87.16.1796817576280; Wed, 09 Dec 2026
 03:59:36 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209115628.3153472-1-johannes.thumshirn@wdc.com>
In-Reply-To: <20261209115628.3153472-1-johannes.thumshirn@wdc.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 9 Dec 2026 11:59:00 +0000
X-Gmail-Original-Message-ID: <CAL3q7H68mEgpWuj9Woqd7c=z_BXcw9ssvuzs06U7xsdesVYVhw@mail.gmail.com>
X-Gm-Features: Aa3M54pEHp1FD4HYkVuGZ6Dc7pNrJL3c-v7e-7aUgBjPPZszaXmXp_hANIekF-Y
Message-ID: <CAL3q7H68mEgpWuj9Woqd7c=z_BXcw9ssvuzs06U7xsdesVYVhw@mail.gmail.com>
Subject: Re: [PATCH] btrfs/364: skip on zoned devices
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: Zorro Lang <zlang@kernel.org>, Filipe Manana <fdmanana@suse.com>, linux-btrfs@vger.kernel.org, 
	fstests@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:57=E2=80=AFAM Johannes Thumshirn
<johannes.thumshirn@wdc.com> wrote:
>
> BTRFS on zoned devices does not allow the NOCOW mount option to be set,
> so the test is always failing.
>
> Simply skip the test when $SCRATCH_DEV is zoned.
>
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

> ---
>  tests/btrfs/364 | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/tests/btrfs/364 b/tests/btrfs/364
> index 61684059..f6716487 100755
> --- a/tests/btrfs/364
> +++ b/tests/btrfs/364
> @@ -18,6 +18,7 @@ _begin_fstest auto quick compress fiemap
>  _require_xfs_io_command "fiemap"
>  _require_chattr cA
>  _require_scratch
> +_require_non_zoned_device "${SCRATCH_DEV}" # no NOCOW on zoned devices
>
>  _fixed_by_kernel_commit xxxxxxxxxxxx \
>         "btrfs: dont propagate nodatacow mount option on files with inher=
ited compression"
> --
> 2.56.1
>
>
