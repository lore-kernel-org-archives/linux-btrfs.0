Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009666;
	b=FRGF6nmrofIqj9UixcLDFwMxstayaVml7eyEMdnz7NVhAuMM22bV+rl8jvXnTNDWgC4m
	 dbu7NblxgizDiVz8btbLfIXNBQRILHoDNxaEAUjDPkoBPDgJBxD6/uoD0Vi9RIspppDoP
	 90rZlXkrDj/OAhiFXy1KDPyKkSS/XHPbI4VpYNx40eRxkBzrjFK4S+NNdQQ58W4vhobJZ
	 zPmp2iXGUCBpSoYVibyavxe1gT7Rv3QuM1RptxHLYG1Yht3VkrXFwzKqynIoaJs4+2lq5
	 eAWoCxhVz9bX7j5gKuJLKg0GsqVT2CpLzcZ1pNioAmZzgnNgrEgdNdI+lnckIPjhlCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
	b=znZbA1PPZtvPzAHz/zxo015ZBcD6TVxJsG7005SG8zzam9nmnSwFkIK5LgSt25mzmuLQ
	 Ish8nQh7nfjBkC4sFWNxpC8tXDh5ghSH1cptQhEtu0PFqTpahMmGjXWifvc8eypUHhj5o
	 o7k1wTIQjB1u4WpOQddDZffILKP442D6+LMcR5jQrHIYEtro4gP0D89Jm+n8Ij/iVGnoN
	 idDIiX2FCOcuiWT07dOw679PWfcao0fXm5jxMQIEYihAm3HBn/5C34YPBjf/qws1Iifjr
	 TSHT6KXkV8XaMJjYRf01PG+GCXpO1G0OZ2jDMRuyAX/lY+egb8ijc4NJyU69HWuQ75g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4075606A329
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4075606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1911727a12.1
        for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 09:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009664; cv=none;
        d=google.com; s=arc-20260327;
        b=nF4+ZlZH3TkP+W7KL9yX07Xef64m9GKo16I0hr4PuH4eNT1OvQDim7ry76x5OaJzyw
         jifvRTaVDsNcw6+f03+twJ3Yb6EM5xBy65Bl08btQ2HfPFIih1sZwWyYR65CZP3viL7a
         X8dIikoiDLJiXKM5QuqMfb14N4difGSo/B48WntQ2kJeeWVPdPuUzaA063xIgoGa/E96
         Ws3kiV3eTXlsC4AveujkRZlVTnQa4WvHrq4nNcboEWMyA85vECP3MI4i1sJWEiR3SRbN
         Jqbh+uNm0JiTMVvva+smiRjQHe0iQm7Uyke9csN9RHnZqzBQrOl9yIjAb2pR51HmKoVd
         65GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        fh=YJPdJIRt2DOdTeUkooGOr+x83T0u2LD+2xH5lIMw4Zk=;
        b=mRQgmIKDUrhelH0pR+UKdix7yK9KbQTN82HYxa/O58uRkHqdUKqePuI5J6gZiBWhj/
         d9PxbhAuTO3sJUTnIES3Ix4Z8e6wWSIccfxqcESaIoMynEq8uzSQnyu36OIC9q5dQ3S5
         ac2AHgmr029YpgBAUbSd9jB8tDsN7cF4acZROZ5UM7rfQG61jECgTZgyCQl/G1ZQOGaR
         /XzZZs1l80Uofz/mBvJKul10OivcDMfGNRQVpSmiVkDE/Iov/Riu5mdxg68Mf6UqKmwf
         mhsrdqRiW1l+0QdX7l9eGUp3Q7xPPRVk3P1i+ck4W/DdOCF0p06jwftp4XwVAHYi2GSm
         nbGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009664; x=1797614464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=nVPyvtLZwdidl3yU9FTvZPZSrVTx8GyReQ0r85GRohFbyfgcCQWX/6sorhOdRVBUuM
         fHaU+lKbaM24W6AuXcMeU114WDlHGuMlWu8tep/PGyXRuC753b7ADCbLtd4zP4jpMGAr
         UW9hyzJKxtp0FA62997qGVpxAO6vJmWWgj/zJvpShHm2E4EElRNGxNxeH/x7lwi34Zvv
         QKZ+2ceKt/UpvaGS/RoqFiGaUaJ8J1vyyOWwYVBNJxytG8pwgV5XcEmXo+4urRFJZSQe
         HXAbXe90/G3cOk2s9DADQLqATEMuiE7TnxGK0ASYC3/RQuOIqo85WzrIW3eza+U6zMl1
         nn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009664; x=1797614464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=2Aw1o5WtaIMro/yzY+gTbgO+hwC15iHMf4YROV7PJYsum03RJgUWlkHRQ5cNJgYkUR
         5XNOY5E2F8Zm6Ov4UlVBMGa2nyA6KUpot8+OKVv26gZch4dW3yjoeZo1Lk6rT+/mjnSl
         2u7QbsiVoRuLLvblwpzGCVcoVyHdV532eth9DyyY1rgUfK7g/ZiKimASVxwt6ytiCfc/
         JjRLeErOzRJvvucIqNHTsg/0e5eMvPiIzzgi56KxDIRrigKuJCCDHoZH0olRS/aYzJjB
         AkpIynNyGUdPeyYEMgTxB+t73Khqg1IqkayOyVIwOO1pTwkiEVfBHDa7oK3n2XuCH4xE
         +gmg==
X-Forwarded-Encrypted: i=1; AL+hErGbpwx5zYTmcpTR79FzyiScrXcZSg4Bkw2zQnEFnFqxd8TgnqaBIbVaSE5CZiLZslIQ7Ulebvaw+DtDKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEb5EQx5AynTbZviCbBRRb5dtSXiLmgpytVH2B66uHvVv6eaWfw
	EpgjW+SmsXRI8k5hCJpUb4emB1NgWaQG7SlFw714SrOkZPEatYKEaWU47BpfHWX1SlDgSBh7SBv
	difapqmXVk6ocvmk3nPHm6ZrCKxSul3wxpgaiVwoP
X-Gm-Gg: AZFdTZdowi1G8GsaYpH9Dw70K1uAs0dQT3a1pEwmNTzW6XiEEqrdsAakhk8UdeDMYrq
	/vUSXzd917Lqvux/EqT5kphRhacYsZ1k4VGL1A1HVjBjU2yr5Oe/jWh2bViXFiPkDLe42eugPkb
	Xb8XMAzP7FjPtDX5Xzf4YzYs3OJh2xc9mEbOaP5DszSnHSd+DZX2T2/MEKTYNh2+B3UnAk1FUHh
	iR/jA4j7afHO8zF25K/c1z951M00PIAfPpU7B7kg43B9KtecgCjboEinro2MVrrE1Osucep+g7P
	kP8L1r2UyGwad7oNWHuTwjxKksGzSS3kYLNm4NQ9kyjE5DTv9u6OaEqSXiD6u8zmNL9YvipwG+E
	3NOs7eOGpys95f6Z2hphHkkjJqTaxbVvIhqsQCaoq5jIfRSagfHO3ZDDn0h/X4NSIP2ecl+MwR4
	htuDxBjdq/u9poBKFfFVuOKleSlAAPn6ofyoI8AoqXxY9aFvZKJEUHztkKNO40VD6ODiYxr6O3q
	6swPG93jwNy8EZWtFfJoSHlaMFijkXQQg==
X-Received: by 2002:a17:907:3f96:b0:c55:85f4:842f with SMTP id
 a640c23a62f3a-c55d11fe36dmr222304966b.30.1797009663642; Fri, 11 Dec 2026
 09:21:03 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com> <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
In-Reply-To: <20261211163818.108a6263@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 12:20:25 -0500
X-Gm-Features: Aa3M54qsjHjxTqzYDoAfcbGz-mGBEzhz0uwi-ren1SKLZ8ymQQYO8R77pdsZHUk
Message-ID: <CADrL8HVhn9aTT4v9-QuAfbRbyo6M_iAqBAym0xDwUEtsrUHfSA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:38=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri, 11 Dec 2026 10:32:26 -0500
> James Houghton <jthoughton@google.com> wrote:
>
> > On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> w=
rote:
> > >
> > > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> > > >
> > > > If we could make "runnable without an mm" compile-time enforceable,
> > > > then I could get behind the static analysis argument. might_sleep()=
 is
> > > > a useful preexisting analogue. If might_sleep() could be made
> > > > compile-time-enforceable, then we could make the current->mm check
> > > > compile-time-enforceable too.
> > >
> > > I think I'd also prefer a compile time option here, but perhaps
> > > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > > turned off in distros and mostly used for debugging, while
> > > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > > and by kernel/configs/hardening.config, though the default is off.
> > >
> > > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > > itself, as both the current->mm check and the object size check
> > > deal with runtime detection of usercopy bugs that can lead
> > > to data corruption.
> >
> > Putting the new check behind a Kconfig (that generally =3Dy) makes sens=
e.
> >
> > CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> > on failure (and its checks are more expensive). I think many
> > production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> > want the new check.
> >
> > So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> > EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.

I hid it behind EXPERT because the new option would just be an
unnecessary extra decision for most kernel builders. It's a pretty
obscure safety feature that kernel builders won't know if it's okay to
disable.

But if you really feel strongly, I could remove the `if EXPERT`.

> Can't you just make options like HARDENED_USERCOPY enable it.

I suppose I could make it `default HARDENED_USERCOPY || DEBUG_VM`
instead of `default y`, but I quite strongly prefer `default y`.

James
