Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836655;
	b=OJ1aiz0KYrdhSrI6Fvg1HOJFjrs0PHBQcsIvnEZMV15aoxJOutBgUth/9p3zuDgr5i6r
	 weGrNi4ptd2ddP1sTOotMjCi5rXLoo0Qi/oEdpKqHtDOHT3ztvOD18Yt8ucp4W64vHKNA
	 8VnBHAimVVEqjjUDuLD16CB05NyGsThFbIeW+tW+pw+2QbLNzpeAuOLCUgs7okzOLmCw4
	 SJI9W8WivH62dJV7o69riuEnjxstu1aoyVhVBH6QN6YTrdq9E3yQLhOrTv+ZgqUltzuVP
	 RAhiurOvLzWy3JniTIj58REvRpq2EujHXgnLHVgTCubpTao+s1gK/EPSbxUd7lqvSFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836655;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=6IHCdjTs7Rx8nFuqDnxt9BvDlmyETU0RW+MMLaAuaFQ=;
	b=d3z9FytpdMeNoHEAZ4FT4T1FIA5h6XBSKz5LIc1+zxMjJXCcuSeXB3ndXFVuJhxBcAHz
	 YG5EtI2rpAiZ6CvHZV+WQd5tEHQDlPMAxti4ygLKEBz2XDlO3uHooQXuDhQ0fEtpQg6Vs
	 F3Mxrm9W6kbypnX6mnMOepuKQ3q/xslGJiX9AHaIrPGpJkRyEsCboMcYVB7cM5JbNDd+p
	 wJ53/BMD6VHX1yCNF1RpKzAcTgZExDSutRKOjifY+JCD6GUwLVrmFfw1jdGXR/ute0Xwx
	 HaUJaKdVvfToADvhnsf7S0iorXOjoFLHSGQfbvGR0AXmnoU4AvYvGVR4ksVtusSJZVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQMm0KNc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B41606A31D;
	Wed,  9 Dec 2026 17:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQMm0KNc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8423B1F00A04;
	Wed,  9 Dec 2026 17:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836655;
	bh=6IHCdjTs7Rx8nFuqDnxt9BvDlmyETU0RW+MMLaAuaFQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=YQMm0KNc+uvH5FvkqCCaE3bJeqznxph5+9PIlrzmWcOYhtKQqVta9XCji3jMi4dFD
	 YcFgYwvvVg8XTIt5KYXUoH//Eepel2JmTLc5iWpoLmJnFxADX9YtWya7niXXzVap8Q
	 bNQDGDkL1UX/9LMK85LdstXq1lucw8sedf20DO9LM9rwm0mOvWClBPxqsF7MKFZgny
	 /D7zKlrHfzp0WAEXkFhPh+OqZWJDY31lv3LQEl2HiyH/kZC7bI5oOR+kzo3mPQJT3g
	 aSIFjXC/gkWh4R68AxmRbl+Z4+zGtsiJvmhaKZvpZG/kqzZUCzR9JoCZ5VmL2Fp5Mq
	 N+wZlbuQn9ZNg==
Content-Type: multipart/mixed; boundary="===============0761648592483735517=="
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <20261209163830.476066-4-jthoughton@google.com>
References: <20261209163830.476066-4-jthoughton@google.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when current->mm is NULL
From: bot+bpf-ci@kernel.org
To: jthoughton@google.com,akpm@linux-foundation.org,viro@zeniv.linux.org.uk,arnd@arndb.de
Cc: seanjc@google.com,pbonzini@redhat.com,jmattson@google.com,axboe@kernel.dk,chleroy@kernel.org,david.laight.linux@gmail.com,david@kernel.org,chris@zankel.net,jcmvbkbc@gmail.com,dinguyen@kernel.org,schuster.simon@siemens-energy.com,dsterba@suse.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,kpsingh@kernel.org,matt@bobrowski.net,peterz@infradead.org,mingo@redhat.com,acme@kernel.org,namhyung@kernel.org,rostedt@goodmis.org,mhiramat@kernel.org,linux-mm@kvack.org,linux-fsdevel@vger.kernel.org,linux-block@vger.kernel.org,linux-btrfs@vger.kernel.org,bpf@vger.kernel.org,linux-trace-kernel@vger.kernel.org,linux-perf-users@vger.kernel.org,linux-kernel@vger.kernel.org,kvm@vger.kernel.org,io-uring@vger.kernel.org,jthoughton@google.com,stable@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  9 Dec 2026 17:17:34 +0000 (UTC)

--===============0761648592483735517==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Fail sleepable user copy helpers when current->mm is NULL

TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() and the
dynptr variant may now return -EFAULT for zero-length copies instead of 0,
unlike the _str and task variants. Not memory unsafety, but the patch is Cc:
stable.

> diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> --- a/kernel/bpf/helpers.c
> +++ b/kernel/bpf/helpers.c

[ ... ]

> @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_proto =  {
>  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
>  	   const void __user *, user_ptr)
>  {
> -	int ret = copy_from_user(dst, user_ptr, size);
> +	int ret = -EFAULT;
> +
> +	/* Sleepable programs may run without an mm, e.g. on kernel threads. */
> +	if (likely(current->mm))
> +		ret = copy_from_user(dst, user_ptr, size);
>  
>  	if (unlikely(ret)) {
>  		memset(dst, 0, size);

Does this change the result of a zero-length copy when current->mm is NULL?

bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZERO,
so the verifier accepts size == 0.  Before this patch, a call such as
bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kworker
reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
-EFAULT and the helper returns -EFAULT.

The dynptr path behaves the same way:

kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
    if (!tsk) { /* Read from the current task */
        if (unlikely(!current->mm))
            return -EFAULT;
    ...
}

so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT without
an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
slice and the copy size is 0.

The zero-length result now depends on which variant is called:

- bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
  before the new mm check.
- copy_user_str_sleepable() checks "if (unlikely(size == 0)) return 0;"
  before its new branch.
- bpf_copy_from_user_task() returns 0 for !size before it looks at the mm.
- The tsk branch of copy_user_data_sleepable() returns 0 for size 0
  without an mm, because access_process_vm() returns 0, which equals
  size.

This is an edge-case change in the return value, not memory unsafety, but
the patch is Cc: stable.  Would it make sense to do the size == 0 early
return before the mm check in these two places?  That would keep the old
result for them, and it would also avoid the warning that the later uaccess
patch in this series would trigger if a zero-length copy reached
copy_from_user() without an mm:

ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm is NULL")

No later commit in the range 322f85d41002..1efb8e5831e0 changes this.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48354561412
--===============0761648592483735517==--
