Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003186;
	b=WNTHwPrrrPatSkgqvFoTJxG0hTXMGQysz9a1NxVCobAG63XeqtbPsexIYWwAvstVcFYV
	 en5GRMguWkg3D2pA/0AkeETKXV98fDzscmR4tQNVXd9m3XAcwhD3oiaTye9D3t+G3AWEH
	 cVSIYMJOGKsx1ABbPa3UFOS78ghkavzbGIeQA2Wfev6+EdTv0y86YJrKickJ+Rt9+3RXu
	 hiDguo7YtS9njo/3ZqSOUN/Kst8DDLvC6Kbf0vPH6utuP9uXrUfcbeOV5GBgSgeULwiLu
	 4UQHNi5cclID0mKcxmXF9vq8A3GTZJ8fUgZugjPxJUf4C2M1n7zGvAbU7QIXv/yd2xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
	b=2Z7t0FTcQcgIul0+4m/KaQMCGgfikMRv1V8CkKIUYol57En+2x9+X2rcjf0zwcqKwo3u
	 PxMFDyazw+HdJYhAViK8A6k7kb78CnHZVS/Gs5SLlA+rSJFM3xfq38kObnDBaf3dsOaoy
	 rscQlvVRTVtbBqYs8/9MdV3O+0yM7uvjH83IgGNaKxbT6nHB0fNKZ/vG1HcAjNRYerEGh
	 E9yugvo3fEQNgVhnSZaSj4rSRGQzaYHIDPHqUZsf/RYAgRw4WJKm8HXm2inbe6vMJ5+Ky
	 UTQnWJ/TdyLO+SVXoG1UtMEu3ctRV+V1bOn9lp4ln5L7611Zd+2qjsuQfRL249LsfQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE798606A32E
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE798606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55ceef2408so164613766b.3
        for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 07:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003184; cv=none;
        d=google.com; s=arc-20260327;
        b=FqigTKQ+7s3uN8cs40SoGmRJMHMpbUIDXHfxzVv5Zqbamo4ZjruwiO3JkfhaSBem4+
         ncQ8vVUSvN/By5yG0proporRWa3wtLxFUkGcTr7ckiLapNQqc4ovRkCzdl7eQCChMS9m
         Ag1wEqsL7GxUdhjYEEy4lPtoF80CIo7nNrS6vToAy/rZhSJCxR6AY17vUy7wATGv90Hh
         MpBElF72qdMHnCNa7oAzNXIwai1+e35DQPW3l02of8zNWzh0I7oA7bFJevvpX80RL2fa
         QGZPg3bgPdxv4/Wr5TAZu1rzBYvrwm1ugU+oalBflcHlTOWXs9xjZ6ExOqnTh7yKZ59R
         CPvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        fh=u5ZUYyrnNiDNF1vVQkuk7LPu4BydtmbMWIIx/fNUNcQ=;
        b=Z4XIsORbR2Qlg7Z4BtnbYSt5xjspsEprsm5YqC/qXJUt6NWZjUyPrDZP4OVpUEMsVo
         mc2VBgqmNJ7zxOgFxkn3oLMjBdPl7XbGZ1jL7gbcGY6JQE6hOQDsnolRD/9u7PI7EGbZ
         uvYpSu7IPW63/cfuZEMOvP4UG1RvHbqfqFfzZE+zosarWCH6LT5t2Ui+ns77yrlAXY1I
         Al9eyWOjXkyofqa6ZM2NhLvZ98I1h7kMaJ0IdfiZVecMML4JmXVNCEZMbim1csPW+Z2P
         uosBAidtSa85YYjwbO4mL/yiQDSMH1WEm3FKpMmJQfb2MEuspr4FRy3wxG7rZRO4UacI
         Pe6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797003184; x=1797607984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=F1Blg80iZFR8pzuqWYTeyOja/RJafKBOt/ibgM6YLtZWOc02R247H6vKj5Fk9tzEtW
         CHTUVmTAcpMhB1XGdBPulmC+Qe9zJfZAKKd2sq3rVd35i84ZbqTVArIKpKUHUQuPYHo1
         r/zHNMNITXaZ/RX3im7f51v8L5V/e95Z/10vYykXLsHdNVzMOraBOPFU3wnlrIPY2GGo
         K4c0REyVy+Dg7DdEQfwqc5i+NUiZgauLZx/9kypA2dpSr/ZSZAjwp4MYPcC0m473GWzl
         /+F6FkgBC97eA1jETPRJ/340eTF0+tgKDz2q2tPg2GBhfx9OWZD2JzZ0A5WQvOqU4zxQ
         cbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003184; x=1797607984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=j6PV5Y7+GH/p978fLHQ5uH0nHGyVldlD5i3aJlxukuAx0dNEudsCzujy0PdS+sypDT
         Nb9a0v14H1edM7y7dk97gvgxo/ibr1XqIrE9b5Ay7kHjlSy6ZKGNp60hlkZJMDrzKX1x
         zuecr2oShHxk8e/8le1fl0C2qyjalYLhM3NbwQgW8CnktwB7yV+Ad6TGrevSV12vPX+t
         JH1/nds+3Yxl+RRIEldoaweYPq1zFkww4r2QIU5fGc5GXHKECHJaVKOdam0ENUSVA4o0
         GPM6EZCZUgerWchqQZShcyNXbHUVhmiFvtvX+RCJnJ5+tTT2yDUvhTISpBAhHRxjLPQq
         bnow==
X-Forwarded-Encrypted: i=1; AL+hErGknOAvldXNVw8kY3N3ZgRvkykoTR/uwBgBApgHCayvNRRQOIHZcWBq7aL50z8zXxCZxkzxWmhnmfh3TQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+vZGEP5xGkRSRjTAHpyZEpw+kUGgR2HCsU6BlP+goF9VPRw73F
	8ondWxOpU+pc6L9BpHYpNOUXY+g+TI+GQC9xefdm+9Muq/uAAdiXKijiazvPgnLPvAnMQY9OnKL
	iuEHvqCxh5YGlf/hkUpu2+1tiEXFdm562zuHt56Lb
X-Gm-Gg: AZFdTZeiekbS7m3rQjR6gFaJCsOQw77gDNTCBX3WICjJa3zG3vKT8sHpjEH8b8Cj2zd
	5TMyuaH6xorQKCH1IdTgMvHhfN0/p2VA4OVso4Ln0qQMqs1rX0liik30CKtUWkP2p9ySSN/FUvI
	fHPCEFSvnJ5GGDPT0yNpHi2IBL7TMniJFUuzEDmThMc5D+57+X5OKNzOkCZD2OMby4LPYKYRaUW
	05w2OC4WxrBmXwawu2hgJ+5lsmvyuTLQlOSrahe1g8l2GRukT7Q0NFaXmnF+JJUskkqiLtU1TcN
	UqLDglRbu8ukOcesT1xyr0MsRC7Y5dqXJbpw9NQOFRvOuX+BrDpkjLANO03Mqvt5zyA1GNb4QM2
	t8u7aX4pomvLNV/BVMfgApb+gouV0UM5WAi+2AtUnxLGjBaB6kpcvJcBMt+Xtj0e8ajvLcicoRh
	rQcQVHFsem/TwZ8fFgfPI69uV83jCoIUhxt0S4vWEyAz702Sw39KDqCgs6YP1xlILc0+IvECybH
	1QmL8rgZTVyq+yrTBLKR4JwTeHzwRDUAf0UD7+WCa9HHuDEcTIrOJb5
X-Received: by 2002:a17:907:1a91:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c55d1145e06mr243311166b.18.1797003183654; Fri, 11 Dec 2026
 07:33:03 -0800 (PST)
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
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com> <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 10:32:26 -0500
X-Gm-Features: Aa3M54rLwQmb2uP-F6HoUOIM-gJLZPjvobrJ2xVT-fVDfcC_IBYqb-kTx2tAHuE
Message-ID: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: Arnd Bergmann <arnd@arndb.de>
Cc: David Laight <david.laight.linux@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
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

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> >
> > If we could make "runnable without an mm" compile-time enforceable,
> > then I could get behind the static analysis argument. might_sleep() is
> > a useful preexisting analogue. If might_sleep() could be made
> > compile-time-enforceable, then we could make the current->mm check
> > compile-time-enforceable too.
>
> I think I'd also prefer a compile time option here, but perhaps
> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> turned off in distros and mostly used for debugging, while
> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> and by kernel/configs/hardening.config, though the default is off.
>
> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> itself, as both the current->mm check and the object size check
> deal with runtime detection of usercopy bugs that can lead
> to data corruption.

Putting the new check behind a Kconfig (that generally =3Dy) makes sense.

CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
on failure (and its checks are more expensive). I think many
production kernels will leave CONFIG_HARDENED_USERCOPY off but would
want the new check.

So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
EXPERT, default y, in security/Kconfig.hardening) is probably best.

(To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
which adds the current->mm check to the nofault helpers. The nofault
helpers are meant to be callable in any context, including without an
mm. So the check must be there.)

>
> > +static __always_inline bool uaccess_should_fail(void)
> > +{
> > +     return uaccess_without_mm() || should_fail_usercopy();
> > +}
>
> I'm not a huge fan of mixing these two concepts here and think
> keeping that in the caller is more readable:
>
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, u=
nsigned long n)
>
>         might_fault();
>         instrument_copy_from_user_before(to, from, n);
> -       if (should_fail_usercopy())
> +       if (uaccess_without_mm() || should_fail_usercopy())
>                 return n;
>         check_object_size(to, n, false);
>         res =3D raw_copy_from_user(to, from, n);

I agree. I'll fix this.

Thanks, Arnd!

James
