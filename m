Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229680;
	b=YDPzIG+OE8QcAJNp+9f0+qpEs2n/dFI+0tSuIYrM8AfZc5akI+IaHTAZdqBUmZ/myO5q
	 NpfbSbQ7Y4tNbnQIppdack0/px/GkjXBvHiqMILZ3Y2eBUnK1hTiNSDFAdtKGZt5RFILc
	 OO7Cy+sPjkT8jP8Z2YIkj4rFuAQ/ktnsUK9f38BQPK3wA5thzlXqbPqU734LGm6puMzQE
	 G11ic3E9lmHFH4XlfqVsamCVHEeeUL1pBlUzTrvWEGz6oIKUms0kUo/nsuaVSFcXjx/h7
	 YdWi6z7/+W+c2PuiI4N7V3Zjfn2DHiJnyz87ygafPKz4LN+sHMEFIK1JBHNO1TaxKXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	b=JLw8QNrwVLiMflo0wOLB8l2u/52LQbqrNXweCs8xWsfm0DGzYvuN6NoSxnTE3dq/KkEz
	 YsczfzzGSoxkCxR4Qb0jtQAnblCDfUjtMXv/fCkh5y6d9/hT4oYSw9pG4JRF19PcEvqFY
	 JNtTOF7qr6fCO+GR7Kr6o5HacvO99w2qub1EO20bqAeNAAjQU8VRz8H6lHp+B02JLV9Ga
	 FZeNNo5BkZaNuv2EuEYoSLUf2H6M9NvBDTI8NSxDPX1u2ovSBqw9+ZV1fAufpEl+F8gbD
	 8wRefTjUerfY+oSHc40XrZBrYv5UN/Ld2TvTbAFeyQAp/nNrHWFvSbLfwkO3XfxDXBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A428606A32D
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A428606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4395d31228so2330976966b.1
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 08:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=mEa+/dUG234AkzBNhXWL4+ebkCedLCZJt3TaEJ+AZKEvYmdkdLArfkfum6DeGjroVW
         y73ACwqDhMOS/Vkh3UFzE8NOy0QgBPIE1bMwXngUSZ9Z90w753cIoHHnNyaNUlOFH0Z4
         FZXo4gY89hBnbRr90BDeWeMw7IEEjwrnxqh88DcRY2QXHnVCSjK+NKeuQBbHcf8SNpBc
         lO/5zOCOIOuMfDyeOAEzC9OpO+lSwLmw8L4k03k9I7Ek8nllLbAurUbFla4R1Ei6Y1re
         UpPo+btT64SSJhMFaBzGX01dr7IqE7cVKUh5qdbe/ulSLkK/kvYgiLvRc00llQNkb1J0
         vkig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=Ic51RZe+kl7T+mz5K1KxfAnOp3xjcheNjhePat7wEGY=;
        b=III9LuHzDwy2vo8nJdmstORBn1/kX3QBnUpb0jN8UcbznuxwOjs/qy5s7EMQsrB0hf
         7g9OA2wXwEFkdgg25LVJSx33OBOSjaItIaU1x8k3Vw8Qv/E0a+69bE+amm24q7IA3+F1
         a8NMxMbslA3/msP3zlseqgXG7uoGnWFIbdzgwa8AVDxTCvqkU1FkbW0Bp2Uw1QVndlIb
         sn9y8o1FE7q1EeOVzUr7bqHT9Hua47NR5ILvK4hxYOqMJMm4Wpmf7WxS2HXAJ0SJbz5O
         o9Qqsl6OXuDK+Z2XyhV+6XoqYU1dydF1NW0UZIaHW2yVyW6ElgeFX1RDvo52vzWItEqw
         y0Ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=YLHuVWcLJQy82n3iq3b7BjtKd8jgtGm65AJL+30twWNAP4WkoU2GHwUMnaoattCgzH
         Fys9xuqvzOcvFsRmRGVoA0F8N4UgBWe/adDD5q2lyxTJFNWLCDYuqAMnjsX6Q8+UdXDu
         ulLIb977cMFjNJdwnK/yUiZHtvl4Ox00UzJ9dCPg0iSXzqtRVqovOm3b7tbV7D98Blk9
         66M/wy2nBJ3y0sfTq04LYmCNI+YbfvAZfZxQqoF6O5MsGm/JLpmPniClL5VoJadXi07m
         eTPYYpHVPedBVtYWreyNJXuSVLL+1bDQGXbk4Ri7UgGXnWHyVhIVac1MSgtZwSYE4pGE
         wbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=eXsY/6z3pjV1NXUhsrwR9JKNqBXMVebY+a15hAEuLAcG1J214qynbs8SWx5VlZUsbQ
         05X9r7yfGl5P/P7o3oWoa+RCni6eXkTAF9uDVvZ2S9hYLYGgSpr2EgnUN9W86bUR1R0z
         yP2z0CurBb2xY/xoAi5PLUqGla3vyr4zCSXCl2f0u4590b1Uo04BhmD/iv9wvHZVJrPs
         yiNN6adS0cL+JqzpzApa9dALJJznHLAT65AQV8B072bhvwVKkKHwsmiRHlT1o5VzfNa4
         j4fhkrsXaUdTufIyz9h6c0IZerNwrJupqiF0P+ak6qr+tENokVz6/SrLzozvGTj4aBx8
         T51w==
X-Forwarded-Encrypted: i=1; AL+hErGsWvA6EwiALeRNYobywNw92vPjI7pfJgksqmlh+1y6iYwAbcc705fH54enIiaNjrbv5y584i1K9N+wOg==@vger.kernel.org
X-Gm-Message-State: APuU4Z85gSRQ11PkyPjOhmweKnC4ffGku/dnjljTPnxyig71IADQQWEA
	STCEyLLhLuN741Se+6JuenR85zbdu066ap4oU9ZcHApO42j/6SOYF0StPSf2L4ISzoXbOmkPwzn
	VH1d0BJx0mese++vhmRAC7kmrcblOxndujImjJJYX
X-Gm-Gg: AZFdTZeTRLuBQORXwRn66+ETLecnwNd2yRUNeIsfVE0i+VJZEeBEWossK/wtcuVhpmM
	JeDYNF4DssWFgpfG3TIk0/sohWojmjQyKc4m+DdlUMoP+xaIG+Qn5CaXNeqFx54n9nn4jksIVEW
	n5LHLQUj7JG7HUZhYHex3a0YtsQ5Co6zf47uyagfYndBJvx3Fdn1lYT+RMqgtnosBWoC7rBsvDa
	wOOEeptEeDfulR/hmOhxHG5vd7E2e5Fs7L5mBF+J8XyDmKfjC1HsZQNTsWi8WOrDZI15nSALQqP
	qg+7xq4FhJZPa9vxQ5cKWqgWIJ51b88+MrhjV+KwDC+ETLGxH2eeFBxzjKuYcfPXNxmkX55zpfV
	dYSCKG5/ioLlgEX1mExeBSnjo8ILEyHzV4UDDUiVjYEGz5eBn5vVy8U/vOZIVrhB++PSMKWtpvX
	DxBauzoARodqzhYXdGfdFBlgCsOMoyoJ29oioACNBIeenM1tRM9V6TMRfl7nsz9Qyr2XvU6wSEf
	i1fsqaN
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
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
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip
