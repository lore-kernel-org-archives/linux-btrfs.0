Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796918150;
	b=YqJwTjFYltvcpjxHJAcgAGFdhSvOGc6ISgGEUIYWsQ1Hjrt5sbWFladlHQ1zXNZmp/mY
	 Xj9G4xzpX3pxY8zGT6Fjfg9gwlAFcCJB3PoZXuz2pAwZO8Wd5MWk/cb/si5A5x7l79NBE
	 mZM50iwakr4Y0CwmcGY53zvX8M5lOaSbcW4kXm8voIG1hChb2UTGoQvzr5/51ICKGFBbp
	 VriqYdkIT/ZoHM20jU+qbgobxwC9AgaC4LsygOn/0+rk6troxWl5e+klsq8ZM+9mPG6En
	 zrhct6zxXIILa+oIVDBb077ELZxDu2r6AGrwrEBiaIpE+yOo0scuEbNzIFR99sYpsDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
	b=VPCdBzoi7LEtP/TbiR1+rcD53RLChSIt5aNZmXZr4l7qvG8WLbkp/NsLt8Rnrl0e8AnT
	 JIcmcbH+k6s5QFEugi9KnoGSVbdIdc8kiSv00sBLoTTkw9jzz+/2rEodKnnuewGxH1eQP
	 l3nkZg9DZ1I/77ryzMwAUGkSbiGNjSzcnxYPVDJ/BM6rbi82t/d3Hs+VV0k/dBw/HJ/tR
	 rjtLFTYVBi5A3C1jKjZkMWCtafhBL/Vc9Kq9qAOlnp6UtUJ/fawAs5Jw8Amo6QqH8cnuv
	 oHyS+hy1v2ivu+zUZFUNc1MoYHOawAquyt381gGIbnCGKq7wxrKBjr8Wwhu0wQTUysg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB;
	arc=fail smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA4B606A335
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 15:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA4B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5235be7be9so328263566b.2
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 07:55:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918149; cv=none;
        d=google.com; s=arc-20260327;
        b=UfiCEOOP3lREgkY8u5ohaZctaKdQ079zauZuUpfxiqF+pPWD9aI8F7i6P4eTovT0w0
         nA8WdVzJFPeMAtuAbblOayx3LK+dbE3JC2RhQ0tpDklQDUMV93gRvCS+HkqkS/sFy0mp
         sKJJ+3+d4XKLKcvIYZmPw0W9RJDOnLjnOtEOaJ7upyxWeNeFOD9NTh50j9s9j++NU16h
         bLYTgBwzFICnXXeNBc9rkEsNyZMucenv9SPPeg7uspmNcVpm/trEXc5BOHi8O7hJhkn6
         wxbNFo2XJfyQygWhxtIVddy0XXJs3WG/4gzz6O9kdoxvUh/DlOf/a6VXUaQEX705RDtt
         YIYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        fh=sWEXpjlgUjF6HQa1W5VutopWbNX1tLjojDN1ksZ2DPA=;
        b=Ve84RDX+uU9gkz7L+nAo+tHxE6LHF+iW6TqDfAiUvVmO9D6qpHGF/1qNFiZ8IkGiFm
         gG1eWOiKDWGY813TV2ytpsb+kyYXJgBNHXI9XRlwbD0TyVpQgGHpy7VIFJr7qfthUVXW
         nkbvK6jy10CNaBEUNHrPqATUYhW04JT5KRYK60DEKPGTpb8hhtSvuWwlEFGuT+YIDdZ8
         Cn94k9Cr8UQj6lJOZa+v/oceP8o4U87fwO93P3obubInHWSALOpPZzlssUxMfyE96UPP
         F9w++jFrkTa9dbstDPft3OGFyZ6IUK/96WocyOtrvpbnQ+80dxnO/CZYQApk1mXmQpyA
         pGKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918149; x=1797522949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=ari06EuBjftn48efT93JjEuTj+0ggs9/G8BTsKevIg8DSLKw6aE8vjD0ZETaxQkU1K
         0oogiivGXWQ82/g8EsK0t0ZxiIbJBwUUIUzTWjmUGao97viUraFb2VoIa4x+A8WOnyZO
         BhEnGGgTsHu9JksARYOcFHEcPQJchuxsceWy+gtZNMY9XrslrxwlS5qjxqPZ/PCPzRNl
         Hj8Ui/HLwlp/1nHQ2gqAFbN5SwCFtn1DqL0+eutUCpcZ5UMC8yXHjQuXZqbY0g+ZsgXH
         yzszYqqQnK50BoyxE6WaLqFqBJ+mW7JBp6HuO4LanoX8bHXduncf4o6vz4W1W3XKj1GP
         h/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918149; x=1797522949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=nwtEym+VQOBxgKMWhHKOn8FcWOFQuUAAlZlc9WCp4Vv13JAJTonyHJGgsG8mOQCudw
         +c/1bPSZp3/xINLy3+9+QtrPk9nRJ2/FrsLf071/4uiD65sBGJLPJFKO2qCKLiDvfIR7
         w+1jwlFQu6WqU8Eev3CgHT2OD8rhROc9OSu0OC3ccFAjSiEBEfgVADILqqBwGNMahe2v
         NPFlq6bUOF47NJihYQxk6ksIm0fI+ubctnfWt0J9KCYCram9XCsZfRNYzYM6rtkRBlw5
         n2WdNoSTTn+VlYWnolpYmC3vT7oDGwzpQ21KgfvQm2VEnYmw5nrHfK9OfwpO3L6TqR04
         oIWw==
X-Forwarded-Encrypted: i=1; AL+hErEH1t0S+BmLsMZwZPWqakoLdEteqOZyHyu8vLMbfLVoPjlgcILdQeiVBulCM/HtkiTd6Y0U9+QW73supg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHY5u2WVSk0GA98XKZw7jW2LS00Kr1qDHSvQKOT9FvWanpJUXVY
	JjbMlL3RnvAUgIFR79pwx98NlSW8fLBpTRMPkqd4k+N+WcYfyqibRDMiijkxPoRr4yc6WLf2sPv
	DRgZKjzSrXeTxR7Iv2Cy51fTBLVJMF0085KJxusUe
X-Gm-Gg: AZFdTZc4ZUQs2jp9mpGWfRQPGkyG1ENYdSI/Fv06DvtlqiIC2stXmI3rq53aUe2Fv6M
	KNXOnvM4U3wJYE8bb4ouT+LzOxATfmQd2aP9+M3UVqmh1mrnu4QMeEA97aqXTiCkBL1uT6zIA+n
	3NOzJbpE4qRpTM1tYi+oHIUafx4CahZj5aj+J7miY4O4XlyzNqWoNkxJXTLeEMFp9JKsZD0rK4h
	XWES0xmZB2/SO/FgGnS7FhdSXe1bs6NE01RkHKOHz7qjjxNhqH7CndiFebxW76OaqPF5VttgFYD
	cjpWRe/TPbzmImazYQSc8gLI2kUpuz4gQ0JkLBRKEZcNVU0W0MTJpFxx4iqewiByNHZN713wUPx
	LlcSHBOSAmIwPjAgjnPkvePW5hUdTa9jlpIgHzSTPowHPGCOsnCM5WXU2sKKku2y2nD6mXYK2Qv
	sB6jR0dnfdUdLrGMzAZ3pIfjBBPZkAzZ5nRsSRlWRizZ/yyop/9kCSBl44jNhQ2ZkdyJnI9aLxe
	UZqBNxdPzUpzZRHjPYgrPln4TN32ja91Eibh4hWIS0azEmygFslJO8=
X-Received: by 2002:a17:906:3e11:b0:c55:8af2:d1d5 with SMTP id
 a640c23a62f3a-c559647436fmr348550666b.39.1796918147961; Thu, 10 Dec 2026
 07:55:47 -0800 (PST)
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
 <20261209163830.476066-10-jthoughton@google.com> <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261210101100.143fade6@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 10:55:01 -0500
X-Gm-Features: Aa3M54q-4iNP2XkXZGRjHg7-dh8gFNsZnWTufnG39vMD4lLJPSxUc1Iz4nKsUCY
Message-ID: <CADrL8HXiSc-xi1Ni8vE-Ds+=zNtLM0LFy-125qgYW72rT+m_iA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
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

On Thu, Dec 10, 2026 at 5:11=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:29 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > uaccess_without_mm() is inlined into every user copy, including every
> > copy_{to,from}_user() call site on architectures that inline user copie=
s
> > (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> > adds either a __bug_table entry or an inline slowpath call.
> >
> > Keep the NULL current->mm check inline, but move the warning into a
> > single out-of-line, __cold function, uaccess_warn_without_mm().
> >
> > The trade-off is that only the first offending access in the system
> > warns, rather than the first one from each call site. The stack trace
> > still identifies the caller, and the access is refused either way.
>
> This also adds a function call to a code which might otherwise not
> contain one - so reducing the number of registers available.

Yeah good point. I don't think this is an issue. Maybe I spent a
little too long looking into this, but I wanted to be quite
comprehensive... :)

s390 is the only somewhat concerning case, but I think the text size
measurement I already did shows it isn't important. Let me explain.

For architectures that don't define INLINE_COPY_USER:
 - `copy_{to,from}_user()` already calls the out-of-line
`_copy_{to,from}_user()`. Perhaps this could be inlined with LTO, but
my tests with CONFIG_LTO_CLANG_THIN=3Dy revealed no inlining. (Results
below.)
 - `__copy_{to,from}_user{,_inatomic}()` on powerpc/riscv/alpha calls
out-of-line assembly (like the non-s390 INLINE_COPY_USER cases below).
 - `__copy_{to,from}_user{,_inatomic}()` on x86_64 is genuinely a leaf
function right now, so that case regresses, you're right. But there
aren't many callers, and I'm looking into removing these entirely as
well. (Perhaps this line of discussion will come up again in that
series.)

For most architectures that define INLINE_COPY_USER (arm, arm64,
loongarch, mips, sparc), notably excepting s390:
raw_copy_{to,from}_user() calls assembly defined in a different .S
translation unit. AFAIA, the compiler will never inline this, and no
forms of LTO that exist today will inline this.

For s390, raw_copy_{to,from}_user() is in fact inlined, so we could
genuinely be losing registers here.
Some .text size results for s390:
 - Without this series: 21,008,672 B
 - Without this patch: +46,195 B (+0.220%)
 - With this patch: +54,440 B (+0.259%), delta: +8,245 B (+0.039%)

+0.039% extra text doesn't strike me as concerning.

For completeness, here's the __bug_table size:
 - Without this series: 178,480 B
 - Without this patch: +19,152 B (+10.731%)
 - With this patch: +96 B (+0.054%)

And the x86_64 defconfig + KVM, CONFIG_LTO_CLANG_THIN results:

Non-LTO (LLVM=3D1):
 - call/jmp to _copy_from_user: 808
 - call/jmp to _copy_to_user: 660
 - call/jmp to uaccess_warn_without_mm: 54

CONFIG_LTO_CLANG_THIN=3Dy:
 - call/jmp to _copy_from_user: 808 (+0)
 - call/jmp to _copy_to_user: 663 (+3)
 - call/jmp to uaccess_warn_without_mm: 55 (+1)

Thanks for making me look into this!

James
