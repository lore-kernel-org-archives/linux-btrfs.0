Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796922046;
	b=DsaOSp28gsAMxfXh5OWgQVIj47/BjlKVQmRPoB5SKlFOxttVwsKb73lEkaaXYM3DDfZl
	 FiAdct0FSKX5y4/Wy4dSczWCOsN8hC6Vxx3uW6t+8d3Nv5rf1OMXNrpFoWUCOFSHkdmPn
	 iHuR2tmp6Yy10uakNr+2XB2HzRVA2nGEAlLrle8E2oib0jCnqQs7A6mWFcGuJo90w89Zz
	 WMkK0zQiW542DxGXw78N2W37i8tA2l3YtS4+aXkZpEQiQCB3vnQi1sMQOO/A93m+jP6+0
	 OWTuq+24z2agDKFPPAdfyZC5iMwp67drzhIseRJ9R4DchfLC1bAcU6EB0tWggXmibwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
	b=BpfLr9AacSUYfwBQLLv8WUGEj9E0ZKqFfLUjpGwh1w5hYE7LPnlrn0j6ZtjFX+ezumeT
	 /86MSmvdYZc8VgiHdT62GuVdGvwXYegSSKVCTSpqfiRbFqx0lxC0Eq+FkNvz5056RBr7c
	 tZgmeMH7ny8zh3PTX/k2f5uxDRFAVLmvQLuL/d7nybpNHxcOwkN5v3CXcozjvhYsHJQex
	 XVslyYSG7IfgEXPmfPq5JboJ8RzDARnNjY8ArboRTxCfJWQNkOBtSVHagmoq43JGsHmrO
	 m4Ukf99gRQPV7rOB0b6SOqX2DtNrwGaBi6OtpSVQw32+ZYhtZrcAv8a8orkCWKz9nJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mohEFPpa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289DB606A338
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 17:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 289DB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mohEFPpa
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so4175566b.2
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 09:00:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796922044; cv=none;
        d=google.com; s=arc-20260327;
        b=H/QXbN1zRHWHbOkXugbZ9TEvMPRxQJRIozH1pflF3o6gwiiUDKcFLZ4UH7sSOxx0yB
         CZcdK6CCewX82J4XWdA775m4OdZA5d8yXlot1F/v8kW9hLiVLwR95hRKAlkGems1INKD
         CRnlqnJ/YYDhw6RUOtHN4o+wq+AZhT1GVBAMF1AdG+b/IRz26SDGzgCga+UfbK9WKPsd
         441CFo1MUOXu/5B96N4FqG8iTgmT6gFZcEYtvN5vI+Klek2xYhSiXUoKN8JFBqL4LPYE
         uKO0YLxkRkul+dYsZSAqaQgj/qx58LlF9Mfjoq73IuZY2eEo/tFdHzvKlVQhPQomJRFB
         5pvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        fh=VeBhnPrMzFBY4kSEX62etM/NAw1sr0z20hYeNLDfpRs=;
        b=i8ECsNLggc8gYIIFDNcQQ2oU/4l8vortgkodJaehfb5v9xneOzxVxhF6SCef8Vu9i8
         17kDR09IO9qF0vYt//q1Qc7xDq+6ignpxt9v1sGwdFTGB8+OkmMBSwNGuATMp/KPmwLV
         Dp4+N48wiPiwvQ0p1UAJLsaYPVD1n6B8+umupLzoarzVgU2Xzmw1McQW5qK/Ny4QEfcE
         CyMXX5jFc/W/KVoHUmneKY6gglnnC+WrP9VGEFGQ/n/faup64vAlWGrqkRi+Ob+H/AGX
         VGVVaqObV5IiT4uoZgciSzWdEpQe17yYTM/FgbIGQ3uf80+viZ99S4HtWMfnKJrS0GKT
         q8hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796922044; x=1797526844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        b=mohEFPpa6lTQ+c+IIU+uP3gHkeV4VlmkyLh6SbX8NWvN9IXLxHfxGdDWLxWahzHspQ
         1O/j4MVPxLd3TK0V+xLTptsB4QlTgP9sUDFkzjkx7EkzGZI4CCR2ENNeUpfH+mQxPjn7
         kIu/Oi7H68CIE1w6CB6z8ZfBxnxeKYeaKodqBuPcBBiz4wcXA6bugBNPwJZDAuILpNp9
         fuLhCcxyS/NyK+TwFg0l7IqsRdah+g8b/Nv8ylmxwdXd0/YPFk75O2u/StyyYZDPFezo
         uvGdDCX5h+OQk6pEUAWvDGQN+9d9z7TCfB8A46AJD00qonTHXqKGWeMBB41nYVm1dxbE
         VERA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922044; x=1797526844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WaGPIdrCqW+RQs+VxZLKaKL7d0cfYyGLcntwufSKYaA=;
        b=YlzafsJQ1MI+UI8TBMTxq4wv4gU91SkQwsFMFIA0cS7n+gpnMUCVy9YJK89Bm14jMZ
         TFINTTuwCME5kit0jncgFmUJrUlaZWxidkCzSuV/oU+UXz6RJVHhKv7SQhWQr/KfSJTq
         Y55O54iAosx/qkuAPg4sksulopBxUX4JM0EgZYlGDKH1p/oKBkz443X7arS00iddFUIo
         E2ia77+ocu6C8IejIKmAcno7G6C+XqETyYdkgc2SuVikMNUe69M6bqiHQZiKvni1dQra
         0rR5pL7T5wXKejT5eRTw9ElvhmCQs9f78ytR3Z/SuwksVoWadAMRkEVjeslmj4FLZakp
         JY7A==
X-Forwarded-Encrypted: i=1; AL+hErEgb77IwZY5hgt+uERwCn/LQ98VzUaUC+ZTU7d9s5DwneuWEt7a2itY6Pn9uCGQvtyShVkUFXvUVAdkvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/BW5KjXeMNzGohwDoMg3dEHAgKBq6ibbBPSi0AykJc+qFyAha
	SIMCd3pJzG0Mt3TgKcjYGlz2Z+jNZI59EnqBb+1/1KHsgGxQL17/BN4REaYsV+E4UG2jMxxrrk+
	UiU5mnuc5NdUILx4+0rf9LD1bi31iFEPN6/G7OAOB
X-Gm-Gg: AZFdTZcmLEpu0kHfzwQ8IM/0H8TRKzJTRvmxu77g9faB6bPHKuYpB7IwPDLzIqZAoBe
	lhc8N6FbAI14OmFv79/VUGOajzBPLNZy6rlHY1zqRHibncjol53wix4W9Q0OMU5TfIqoMCBamZA
	avB/N1N4/jkmTbDChILwiY4aPiBLfqOoI3e+nKvyKv1JdAMoG9W6fhSomIYneYUHM0/xYwjBq7I
	4IRwMKZTK1Wdx5K/BK371tTix4AzeEYSLaEEw8mctkIYztFok4T0qX7FD8/7u3YvlHpoV2jsIIP
	MT5/yty9XRa3RWVTmgBC/PLjfvaMsgUyRN7uNSd1O/RCpabTxfkKqRmMZIHOgs4iah32xiAzWI3
	M4Iii66R2QrULR1cyxeVUH4Fb6fdpgyymwFMcHcCq7cJC0dvwTgoXzaJBexKJiSEM+YRjqPFUHd
	JqRlBFlhg/f+oTkyBiQYG40gQfW+ZIJQazSXsN//fFEopApaaD+9DNWp2kQH3Dz/RCK39y+e70S
	AvbKRmkUFqk2j82ANodhSbRnXksiPO1Yw==
X-Received: by 2002:a17:907:8511:b0:c55:71c1:4ce3 with SMTP id
 a640c23a62f3a-c55960f3f50mr480694666b.3.1796922043580; Thu, 10 Dec 2026
 09:00:43 -0800 (PST)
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
In-Reply-To: <20261210100636.08ecfdc4@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 12:00:06 -0500
X-Gm-Features: Aa3M54pRkx-UmyKZIT17Za5989crNGevXwPO9_kKesc2zfqOxd69a7ulNPWyiPk
Message-ID: <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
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

On Thu, Dec 10, 2026 at 5:06=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:27 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > Accessing user memory from a task that has no mm is always a bug. This
> > can happen from a kernel thread that is not using kthread_use_mm(), or
> > from a task that has already gone through exit_mm() (e.g. when the last
> > reference to a file is dropped from task_work at exit). KVM has had
> > bugs of exactly this kind, and other drivers may have them too.
> >
> > Such an access does not reliably fail. The user portion of the address
> > space belongs to whatever mm happens to be lazily loaded, if any. If
> > the access faults, the fault handler refuses to handle it and the copy
> > fails, but if the page is already mapped, the copy silently reads or
> > writes another task's memory.
> >
> > Add uaccess_without_mm(), which warns and returns true when current->mm
> > is NULL, and uaccess_should_fail(), which combines it with the existing
> > should_fail_usercopy() fault injection check. Use uaccess_should_fail()
> > in place of every should_fail_usercopy() call in the user copy helpers.
> > The copy is then refused as if it had failed, so no access to user
> > memory takes place.
> >
> > This covers copy_{to,from}_user() on all architectures, including with
> > masked user access, the user-backed iov_iter copies and
> > strncpy_from_user(). It also covers the unchecked
> > __copy_{to,from}_user() and __copy_to_user_inatomic(), which rely on an
> > access_ok() done beforehand, possibly from a different context: e.g.
> > KVM checks a guest's memory slots when they are set up, and then
> > accesses them from whichever task happens to run the vCPU, or to tear
> > down the VM.
>
> These look like hot paths that really don't want all the extra memory
> accesses and conditionals.
> Remember should_fail_usercopy() is almost always compiled out so
> can be ignored.
>
> I'm sure you can do static analysis to locate all the places where
> copies can be done that aren't always in the context of expected
> user process.

Let me respond to the static analysis point first, as that's the crux
of this series.

The KVM bug we hit in production (nested_flush_cached_shadow_vmcs12()
-> kvm_write_guest_cached() -> __copy_to_user()) was not trivial to
reason about *at all*. Several of us were staring directly at that
copy knowing it had to be the culprit, yet we still couldn't see how
it was corrupting another process's memory. It has many direct and
indirect callers, and tracing which paths can be reached from a file
->release() / exit_task_work() (or from io_uring cancellation,
workqueues, BPF callbacks, etc.) is hard for both humans and static
analyzers[1].

And new bugs can always show up later. The consequences of getting
this wrong are severe; user memory corruption is never acceptable. So
leaving it up to static analysis to get it right is insufficient.

If we could make "runnable without an mm" compile-time enforceable,
then I could get behind the static analysis argument. might_sleep() is
a useful preexisting analogue. If might_sleep() could be made
compile-time-enforceable, then we could make the current->mm check
compile-time-enforceable too.

Now to address the performance concern:

`current` is really hot (and is declared so, e.g.
DECLARE_PER_CPU_CACHE_HOT() on x86). It's pretty much guaranteed to be
in the L1 cache (or somewhere really fast to access, like arm64's
SP_EL0 system register) if it's not in the register file already.

`current->mm` is *usually* hot, but it could be evicted from L1, like
if we run user code for a long time without taking faults, context
switching, or calling syscalls that do uaccess. If current->mm has
been evicted, we're going to be pulling in lots of other cold cache
lines anyway when running a syscall that does uaccess.

And the `if (current->mm)` conditional will be predicted correctly
essentially 100% of the time. I'm really not concerned about that
extra conditional branch.

The microbenchmark results in the cover letter show no meaningful
performance regression, and that was with v2, where the check was in
access_ok()! I'm happy to try more microbenchmarks, but the results I
have in the cover letter give me confidence that this new check,
especially where it lives now, will not meaningfully regress
performance.

Thanks for the feedback, David. I'm curious if this argument has made
you feel more comfortable with the series.

James

[1] I'm not really an expert in what static analyzers can do in 2026,
but the call graphs can get very deep. KVM is full of indirect calls
too.
