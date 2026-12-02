Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796229835;
	b=NGXnVsChmElcvw/1dfQWSRJukABEM2zT9M1bge3iTNn5G2Au0aiQ01zRl/U+CMwadeLS
	 k9+GJDCVB6CxTPSAWoMJpwHxqSc9OxQCld1bC9mbhbqS+pugAwbirK3hRwg2UiCahhi2H
	 W4rHO7b9XR7qxdAkZSnlcg8743dQGXYMVIV9LAZI8aVouDMLFwFGgh1SiHGZZSuY9JaDx
	 FDdoWOl3GZel+Q4rfHUXb5qw8t7OQgQSo8DiwV9M8BAN6K8DSH9vOGNTDsZWWmhIs35A4
	 acIS5Xt1MUkN8tvbsc7MNLM7VjUQtz4/2YMX7qXPVxxtRIz9ALxX42Ar6tsKxd8H5Mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	b=kuDC+MTBnP8OqVsdfpAcQ41rurW2OiEjDCmKvlctHCgz0T55JtmDu+lG2PXtimIiRKjJ
	 rkOX5rR8sgU6fvK2hFNWt5rVtZlpxrZ8Xtjn7MpcFGA4wuJii1EKs46bwzwtHNTZqKwlv
	 rWhy5gIKGdSuRrg8qWxVFhmvGFp3JQNkH9XLW0hu+Ks8osGjmsm2AgmCQC0SXyPTMoO+/
	 /MNEN2I+yxnf7u+luwg4VCxXSXl/v8qdSy9atq2vn9TKGGnE7S/cNOFh7Bj0SCL7LBsC+
	 wqxVJz8Z6nl91kqQiyjafifkuDTe9gvSQY0Ae51Bwg4ugXF7RXMFGD56wDAPAed343w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW;
	arc=fail smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A180F606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 16:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A180F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c516a1623d0so1722661566b.2
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=Kabk4UHkUwVBn/rMFo7dMS1Wq8McJcumCBiKoX08gk5/sKXLFy1JpMUtDEp5BLgj23
         h0K01BtZQd15rLZds+cXKOug7HDObuuJDfqh80BO07QkPCzraLffgWhhurR2RLq0XxPs
         YKtPiH/GMes5WhBvyaFm1pAdwkq51uwinLnZQu4gOidufSm6HPD9+77yqwOpAKXTWw0V
         OwOG0mlfNNFXtZJVhqjO8gKMG5Yo7mhJ3daRIciijSiDDoBv5E0lAQ+wvoCczq/IQcx1
         h+BlYMUWmwg2CpsXK/jFFwgAid4GwbAvTwrdkEG1rnbUyMjqp70xZHT5xQN+x6ps5Fg4
         wXBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=e9gMJQr+WnQIxdCv011xxoT1DYAQGIs1vW1cczqiOj0=;
        b=gxYZdaM6mXzMgdFf6Mx8zjzUdag1iPzzijm0Y9jrJJwOFS2xzu16wGKQcrUHEVe6++
         e81LLdRky97ITCqcu+PWZgv+i5QZfMMb9+xfO5ZkeoIe2HAB0WXZFs/HUtqH8OaSdsxh
         2sWvl3dydh35X+5i7zWDRDNBmRzCAmoJ2XRpIRhAkc7SfD05juqXoExzKzi3M2/vyLUJ
         eX+uNw4r5IOtv2bFdxJtxfDLzGszUAuBv0wV33r9rSkx0Qes+8OsXOEotBnU3sFU3tGU
         bQvJG3P+2youam1JXIGFUA3CJp+7ptKNzoRyev5FZdx9iUMhxoH4AKR8ZCm/AIUDlI8z
         3DFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=MQXqIfgWuVCMmX6uSlsi+8JKzunrfoNeTgWeBGBhpFXgei234XPrJVy1CP6B8XtocU
         evX4lvF55kBVw0Un+FTE8wjhfKliChswcuYXepDz1Poqy+fk1T0dYGqIzUji12OawT/p
         EXvhiI3iTtSYsRxZIUTBJ4e5nXDOVOdosAX52MLV5dJWaj/YfMBdBDDEyL0IzB0HZemu
         vkPKEpVVmQOBimsr92D7ck8fs/Nn06PaT0D3Nj9ImROoE45pZp/TADYPzq4LkT9aA2+X
         6XXH9mZSrn/6LqsS/XdvDuRiEjRwsz9T87ry5OAPxg+q7B+zGZBm3jY2B9C+2TeRdNGy
         ulMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=r3usuqdajcWe3FDr52Z/QyNBMknQpHmkvgvPm25MGhFxlX1OrVccf5s02xxJQw+oSi
         gLi1IritpBbTONTj0Jnv+bYadM+pfjfHxcaN3EWXpNRxVGsOpwp+2neLaauDor4bML/8
         IGktM8FXnwf3A2IV92OQBKOKaFhceJaLO1sa0cZ+rDmV55JGJ10clZHhhtgU139b3hC/
         +IRmkZRAuj6jSfUwxp6U76NNdppGDsgVF/WhYKQenOqChOXUgKGuma6/w4o84VmL3Nom
         R0ehY1EkhirW9stQYUiPNq31sfWv4XK8dCjzAZRScGkFC9jYJR/CjOLJx9Pb0mOR8hGp
         8b+w==
X-Forwarded-Encrypted: i=1; AL+hErGsjw/LSdoSICO/ENQq4pj9oCnMii5A/KkkA1YG3w7yAOMvIPXZtemt8Ogk9WB/fBi/vMxA5RuFcVEV4g==@vger.kernel.org
X-Gm-Message-State: APuU4Z92ZLtg4lwgO45XiJqx9JoBvvk9S3R7UKyDlOxPTWrFwRrurSfU
	btpHM0oNtC83gk2O3CFaYST5GU8XtoVBvbIUrazHZFie2V9JhLYzQIhOeNpUoxs8GSfYglPNgXA
	vqeeJT7dmI32WrSwJjnWK1p4f3WMIad6KeSTMQnFs
X-Gm-Gg: AZFdTZc5iCRYvQad7hBbzVdJ1LItDrt/CKfMvzzPNHKbro9XU0RCdq2lRH3/guUYJho
	wOZWXYIGQWTEyVWR2NxaOfoVkfea+jBh4xUBT68kCaOd38PT9+JwdmPxaLrogcNWVxuNH1mP+Fj
	RRmXxwSGP2a/lw2TxWUdGDfVL9ptn0uPWYaPQKcJSh4GGf6IC1Vnq4panzy/wIefrS5bRcIbBz7
	+f6f2Ulhr+4Kk9+psnC2YQDP0jp72/xii9cQPXGTc/mL1Kmdgj3J2kiXTTUzhB0ZqKMg3bfEIms
	nMcB5jMuxKa4MAzGaNfTnyCmPGzLeRZFVqQ71ZoiPKjXQQt/NovdoMGXn4+scFC04qIi/FHImTW
	82zoJLrG/gS/+Y8EIY/fi8cJ2TUxu/PDjpb+uYanm0hBc1MebFSBxjs2dztwSwCaGG2UQu49aFF
	k0uKmQSKHoWnep/Qv1+tS0tr6/RWifHhTAgAJXItPZo8ylzpwn740Cp1OQZJ+RY5qUWnFKtU/nf
	5gyM39b
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/
