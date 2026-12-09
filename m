Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843000;
	b=OYJr7AO9XvmMYR0/UQACFtKVe5Kdrk7iGzrY6FiGaIFBZXP8O4LRu5yIdJ4rxg9T63jz
	 VMVRy44uSRi0cAdKvY3bmNXXyzX3w73ZFhAYV4hbVJPK5I8nubo6XByzlgUwrjpvwHXV+
	 tROZ/ZFc5l+NWtPZ2tx6GUaXw7Ft2tryIEGkR/deZES7lgSqMSnrlB8+NGKviggudSIya
	 0MuXPuOC9RycfVbFrQrQeJ3h94hMfxFPNVcL05SwpH1scUuR0irV3v9OgE7wCCKu00/Gr
	 eOf1OuNraYYQJq2ACJdszJgmsMIVX56tzT4P/iWC4KtIJp4FZURctBUQ9mcZoivpEnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
	b=uNpEkP6pnTVhJandXTuGp0mMIi/AqxRXYedjDQQ7IvWvajoLbBDJqyMVqwzX1d0/DQB7
	 9mRQ00VgBN20RD0kh7tGmCwKSvSDZF4ZvcyvYGbfjXrvwa43Y4F6R9QJPzdW/WJTlVL1V
	 W7/Ti9vWp+1C29G2XwiY2BkWrjk8I6IThaWVb1uI0y3FccEnmlhy8wKpOin2H16qanLUh
	 lqad3uEcsw/hEi7mlpi8A92foXD/z2X+47i4ef5fclLsL+n9yPV5/94JTcPcrq4GXV6f2
	 1+B62qZACDPWJGUmn+X5b3Jrrs39aapo/Ww6Txu07bXxEyd4gE9bhHxztKS2f2JsDnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA74606A68C
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 19:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA74606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a192844so181409866b.1
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 11:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842999; cv=none;
        d=google.com; s=arc-20260327;
        b=bBzfs8fO/fBOJ1SYlpy9bdxzGnYJdfkxKIY3n16z2WVXSKdxU9UVwLMe51X9O7R5Bc
         wze8aCR4Wi42XtoZfjXJ3Qg4pHYiKvtEeq/tq7rB9Lm/5WnaGx8/2s/yAAOB6cJV1tc8
         xXnpvS9+fUUzdjlvM6cIxQHwjdNmhW58yysVNMpk7gStm1dTbypgbJaG6y+KYPdEFd+s
         E+TeUCy8XRKASJs0wMO3H6UvKv9OzuTX9DDcgdNuoPf+OyiPFfQxCri4UdXhwIcqjTaJ
         b91//kMnzz2HT0cMds0p+4Rm4tILWEobba+TwHfp2dE9/cXB0SqNfvvlXt+Ts0L4KlCL
         QT9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        fh=GvZGzI8xTVMpg2TA0goD7tjY9dODaeVyny8EIjmrSuE=;
        b=MZpAc8RVo+2D6/9QuEUGPKqz7iCHLr6XDzSa6lgoK7jJgBuZpYjcdgAAt0Z67qfu0B
         EI0Ubs01GvZjJqcwcIm4XKTll+gS7NzYbRTya4BltB9pBRR0Nkw6+3u7FQ0a/fZJ0LYH
         FXC39cTOXPuqbOW8HMtj9LEaxo9taWr0Ri6cc9GZWrDdJccPT5NOOAJICAnkEjV/ZTTr
         WziPpyuSuhbW6BrDmA98Ru+5avxhaWosvp35+FnUallSid8NFI9khz7ugjNPaY8JW+Lh
         FrYzb+QT6sqnK6y9RWGWCtfmP1ATzkVjnHl0ArixnOu5CzwizlJnq7uvH47XsylihLLO
         M4Jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842999; x=1797447799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=Tv7abzqW9QSqKfNodX4s5PqblU5qrgN44yzORq2xS1+YMBLLK6/IwX3e+LKCK9rh7i
         1wnuaELYKOTdZ/j/NfooMYJENjKvYsg+e3gsfSjnGLxRyIyd6ZjeaR2KRUGXKZB3BI4t
         opQnUx8bCS9sRIWCa/QQgPg7f0kp/z+hDdqzceu0XimN1SjOT3h7zIawUBPv4wnd/LPv
         VSLfQNKGNWDm0aoz8jsSUWq/aXh/el+jNTyWMQSHk8J6P+G6q/hlmmFQ9j47VlhMMdCA
         jH+7MSetn8vnR8FovM6w1HwVQyPCBiogErBmVXS3gaNqMN1GoC1IDh6Il2FrHYe6XckH
         kflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842999; x=1797447799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=syNfCDsshK9UCpssO5S5lRJyy1QqJO3By2iil6R7IlMOsHtVn7SgBXJNG47GfwQ4TV
         j4Dv5r0X2p/E5PEks+xnuj+RvQe7D7M5p9Fkux6SwyIRwwUqw2BU///+wMJpo+rXfLnx
         YLIeIIwFKPu+Iu8aQGfK6NlhYnSOxr1LCemZQs+wHFGYpR2t/gORrJbJYGQBlOdt9cZN
         R/2y9vkk4aMW6YsA+TqHQgPTB2+HbAoN7KyVWfn8IRrgsYao4Ll28roKtWsszcpXM3bL
         kgANJbpl6dFdziwyV0WNp+A55UA3iEYYR5k+2FWlUKnzXNwRMAOFVQnVyE1DA0G9kREX
         kVgQ==
X-Forwarded-Encrypted: i=1; AL+hErHmanz4B9RdaBTj1dSVJdlwzDZXERhzuyZ65Ymb9eefIqw3Yl1ztCKAjwUVFTcOpR3H5kwT3uaaD/tV0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPDkAfpmjdq6WXBf8LgqU1XU2vySgv7KdIqXnCL9oD/9sNvIZj
	26dSKVs1t+qumTIR4BJDzxhf0WruMquob46eYbZsH39UGjwFXW76iAa38rttlNy3XsjW13ut7q3
	KG0KQ+GCqi2aVyc23czhKhifTpjmhYIyHim01ycb+
X-Gm-Gg: AZFdTZfPgsQbniLyYBT5MoPEyjUKWtU4jQ4phONUHhNgMAki8akqFbQqe2IyvK544J6
	qrCBPHiQiI3lr4M/boeqa5v4EEdS4+p9CjbBWZ9W4ETaZzcUBtIMnKHLxbeXRhTpL3DykN/I9v9
	r4G3A8h0cHeGdx7juHrrDfKymm7+taaHNMJkYRkWlSkeSigIi+wKzoJXlMWfZvokTAA2kVDRzWN
	C/jOpiW088aoBZjLn8+rWWWuMOp3t8gWQkMX/ky0WEMbq7L0gITxYztvCu4WzbuQxqncQ9dAYaa
	H26Xo+Y4Sh7YZlG1OFgc6EiNKwhU32HNc60oxB3jjw27EGOBivQgMUG2ZB76/E+hjie4UFGnAKI
	UbZo+dl3orPrIyBZP20sKLBtMCSVCpqggQSNpP+LCS8InzfDjDFBeO4UxTVTRhY1wMpAxhQfpOe
	v1G4PkydlcF6jrYTCj1pE58SlFI9Tb/3ypvF4ogg1ENHl/itRHs3XlNoYmW5TsuagpsmG6Nimwo
	jqWcWRtZEZ5Ylyn+v3WrxDvZ6I1fwgd5A==
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr236530966b.26.1796842998136; Wed, 09 Dec 2026
 11:03:18 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 14:02:40 -0500
X-Gm-Features: Aa3M54oAArMCboOP1iOnHEa9FfWRA8TGj7a28hHROvnQdag5DVkE3eHKrePNavU
Message-ID: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: bot+bpf-ci@kernel.org
Cc: akpm@linux-foundation.org, viro@zeniv.linux.org.uk, arnd@arndb.de, 
	seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, axboe@kernel.dk, 
	chleroy@kernel.org, david.laight.linux@gmail.com, david@kernel.org, 
	chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	kpsingh@kernel.org, matt@bobrowski.net, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:17=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > bpf: Fail sleepable user copy helpers when current->mm is NULL
>
> TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() an=
d the
> dynptr variant may now return -EFAULT for zero-length copies instead of 0=
,
> unlike the _str and task variants. Not memory unsafety, but the patch is =
Cc:
> stable.
>
> > diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> > --- a/kernel/bpf/helpers.c
> > +++ b/kernel/bpf/helpers.c
>
> [ ... ]
>
> > @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_=
proto =3D  {
> >  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
> >          const void __user *, user_ptr)
> >  {
> > -     int ret =3D copy_from_user(dst, user_ptr, size);
> > +     int ret =3D -EFAULT;
> > +
> > +     /* Sleepable programs may run without an mm, e.g. on kernel threa=
ds. */
> > +     if (likely(current->mm))
> > +             ret =3D copy_from_user(dst, user_ptr, size);
> >
> >       if (unlikely(ret)) {
> >               memset(dst, 0, size);
>
> Does this change the result of a zero-length copy when current->mm is NUL=
L?
>
> bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZE=
RO,
> so the verifier accepts size =3D=3D 0.  Before this patch, a call such as
> bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kwork=
er
> reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
> -EFAULT and the helper returns -EFAULT.
>
> The dynptr path behaves the same way:
>
> kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
>     if (!tsk) { /* Read from the current task */
>         if (unlikely(!current->mm))
>             return -EFAULT;
>     ...
> }
>
> so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT witho=
ut
> an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
> slice and the copy size is 0.
>
> The zero-length result now depends on which variant is called:
>
> - bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
>   before the new mm check.
> - copy_user_str_sleepable() checks "if (unlikely(size =3D=3D 0)) return 0=
;"
>   before its new branch.
> - bpf_copy_from_user_task() returns 0 for !size before it looks at the mm=
.
> - The tsk branch of copy_user_data_sleepable() returns 0 for size 0
>   without an mm, because access_process_vm() returns 0, which equals
>   size.
>
> This is an edge-case change in the return value, not memory unsafety, but
> the patch is Cc: stable.  Would it make sense to do the size =3D=3D 0 ear=
ly
> return before the mm check in these two places?  That would keep the old
> result for them, and it would also avoid the warning that the later uacce=
ss
> patch in this series would trigger if a zero-length copy reached
> copy_from_user() without an mm:
>
> ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm i=
s NULL")
>
> No later commit in the range 322f85d41002..1efb8e5831e0 changes this.

Thanks, yeah this is a good catch. I'm not sure if changing the return
value in this edge case is a genuine problem, but I'll add `size =3D=3D 0`
checks (two of them) in v4 anyway, unless someone tells me not to.
