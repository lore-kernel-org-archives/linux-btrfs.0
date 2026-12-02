Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179168;
	b=UMW1vDorzzOfI5HL3W8Z5XMx6K3BD46uirK3qoIiQxN9FkI5nfzRkzBhN957sL2dZ73Z
	 hqMkxo/6fAqAVjPz2PKSdoFaiLXs2S+3ZC5iaWagm2xHKeZTAORtDqOiwY1DEmK9Uge8q
	 xLasujyOuJH/gK2/qROPaNxkhAiz5T9GHKvVcsn8LLIQsnxwS723nYkKil3OubSFLfiVL
	 oRWl+046yZY199BWmsj/sXTCQ4DPl6WsbAm37ro0oukW9l2TYK2Nuz2UsEhhuakGsuWf6
	 527qpVrAFnZtGXubzl9EPOe5rZiEEhGFMbBzQE6wca4gT0fINuFEgwphX+FgxFYbUOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wSTFtUE24Bc7c0zFVcvQ2gVaU1kLVtZrN9dTT4Nts9A=;
	b=hnQQS7Aes6uLYNP+cBzfs+YzXGVa35bajaM2D1cFrqGCnx9kEuYgATiIBEqPBO3HR4al
	 j2APcnQv8z3MrPKgTCuch6b0sJnpDq0MfHt7U830GOt/Nc+MoDjU02Pza84v3L0RwTjQ1
	 3VKdkTrX5zzHaEz7tIuP8QqU/K0lMKplglnH3avy+DLHuRTRqYQROx1dvOUJD3wJmbyHE
	 0bZM8OJD15x4d3wSMBygU7G/woS9hO1PGByQwDEMYTEFJbk5E+S9ut34xsnQ3qLFhGfn6
	 o8pj7M7ARZL5DyBaWRfmju34V3GHAUTtTe5Gcb4MaRv3WXVrrxr6IxMnv4tbCDEcOLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RUVhDoTa;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4373606A338
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 02:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4373606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RUVhDoTa
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f074b87307so89585445ad.2
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 18:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179167; x=1796783967; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wSTFtUE24Bc7c0zFVcvQ2gVaU1kLVtZrN9dTT4Nts9A=;
        b=RUVhDoTa0w8EhuLd/y/ZhCymz9P6DVWIG2juOSNj85nNgmBpI/nOKerH6pRUQi8SXl
         owDZ1TSrmr62gKOi2opL79ury7q/b8SphMazyrFw28PIUbqEDGzV/xqxQmtIZFWy6LDY
         Bijnq/dBPe9jHw3qajETEgQeEwL9RE4NEb4vf+nZGqpcgBq7K4tdVRBMR8ZGSWs32vF9
         4HlmGdwIvH83fB07J1VAwgd5PTmrooLzrJRO338csRKmYsn83GWRUHGCBcImhqLMoBm6
         /cJH55PVkS0cxfSxWocbqMM08SbH66am6HwXTDClGryXSeEpED5w4nf9655xxjG7AbQv
         eL7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179167; x=1796783967;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSTFtUE24Bc7c0zFVcvQ2gVaU1kLVtZrN9dTT4Nts9A=;
        b=pp95xur+q28xXtiGuVSbyuqbz4MiRJ8aAsC6+JHU3uD4EoiBmY1/9E4qvtFJmMK9JL
         LBfmMTXhgZc/Cqo6GCJqpviEAM4K+GLhthfx54LQzcSB3l/g1nuHUBevDCIwauTF6yIf
         Wj3k0X9SjAHBpFaVr/TOyTszUKKpIcDXcx8Hx+EhofgYv1AMgazQt4yvS2YpAB8oyJAZ
         y+fnx7BnkPTVxNcqWSWzT1PoxtJESSEVADobvpVpCSuafQiXRdqxVLLhveqK7i/TqYxU
         i6eOi+C9QTGg/XowddmGilRRLnl1oteeRapt1FJ71YOBg+OjTaWBg3b3rbMYcNQddmb4
         +4VA==
X-Forwarded-Encrypted: i=1; AL+hErGUdzihU7uX8P8lCITsk/OJcVh4WztyNwiU9P2tBSFMSJlo9kmOtz4HRGn18TQG0o4XeUG3tSYS6FvphA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/n8jEHfNv0vNscbbZOFXjPB41DTxcDKNeLzA8kpL8676Hj7BUB
	r035Wy8efk9dpwY7FGn4jo91TNRfiRWYlGCJkGYZgJTSORCvStACVqLn/pjKTJScuc7wWdynJWI
	fLRjapoGmE9BwezafNPvkZw==
X-Received: from plco2.prod.google.com ([2002:a17:902:e282:b0:2f1:6daa:948f])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:32ce:b0:2ef:d0b0:c386 with SMTP id d9443c01a7336-2f03f170cb6mr439510155ad.32.1796179166968;
 Tue, 01 Dec 2026 18:39:26 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:08 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-2-jthoughton@google.com>
Subject: [PATCH v2 01/12] xtensa, nios2: Don't use __copy_{from,to}_user() in __{get,put}_user()
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

Architectures that don't define __get_kernel_nofault() or
arch_get_kernel_nofault() use the generic fallback in
include/linux/uaccess.h, which accesses *kernel* addresses with
__get_user() and __put_user(). That relies on __get_user() and
__put_user() being raw accessors, i.e. plain fixup-protected loads and
stores with no extra checks that only make sense for user memory.

xtensa and nios2 use this fallback, but don't quite meet that: on
xtensa, 8-byte __get_user() and __put_user() are implemented with
__copy_from_user() and __copy_to_user(), and on nios2, __put_user() of
any size other than 1, 2 or 4 bytes (i.e. 8-byte puts) uses
__copy_to_user(). __copy_{from,to}_user() do more than a plain copy: they
inject failures with CONFIG_FAULT_INJECTION_USERCOPY, check the kernel
object size with CONFIG_HARDENED_USERCOPY, and, with a later patch in
this series, refuse and warn on user accesses when current->mm is NULL.

As neither architecture selects HAVE_EFFICIENT_UNALIGNED_ACCESS,
copy_from_kernel_nofault() and copy_to_kernel_nofault() use 8-byte
accesses when both pointers are 8-byte aligned, so kernel nofault
accesses (used e.g. by d_path() and print_worker_info()) end up in
__copy_{from,to}_user() on kernel addresses. With the NULL mm check,
copy_from_kernel_nofault() would then fail on valid kernel memory when
called from kernel threads.

Use raw_copy_{from,to}_user() instead, as asm-generic's
__get_user_fn()/__put_user_fn() do, and as nios2 already does for 8-byte
gets (__get_user_8()). This only drops the extra checks and KASAN/KCSAN
instrumentation for 8-byte accesses, making them consistent with the 1,
2 and 4-byte cases, which are plain inline asm.

The fallback itself is fine and is still needed: it's used by alpha,
arc, csky, hexagon, microblaze, nios2, openrisc, sh, sparc and xtensa.
Of those, only xtensa and nios2 have __get_user()/__put_user() that
aren't raw. The others use either asm-generic's, which call
raw_copy_{from,to}_user(), or inline asm for all sizes. The remaining
architectures (arm, arm64, loongarch, m68k, mips, parisc, powerpc,
riscv, s390, um and x86) define their own __get_kernel_nofault() or
arch_get_kernel_nofault(), which don't use __get_user()/__put_user() or
__copy_{from,to}_user().

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/nios2/include/asm/uaccess.h  | 2 +-
 arch/xtensa/include/asm/uaccess.h | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/nios2/include/asm/uaccess.h b/arch/nios2/include/asm/uaccess.h
index 5e6e05cc6efc..f20f11bd21dc 100644
--- a/arch/nios2/include/asm/uaccess.h
+++ b/arch/nios2/include/asm/uaccess.h
@@ -161,7 +161,7 @@ do {									\
 	default:							\
 		/* XXX: This looks wrong... */				\
 		__pu_err = 0;						\
-		if (__copy_to_user(__pu_ptr, &(__pu_val),		\
+		if (raw_copy_to_user(__pu_ptr, &(__pu_val),		\
 			sizeof(*__pu_ptr)))				\
 			__pu_err = -EFAULT;				\
 		break;							\
diff --git a/arch/xtensa/include/asm/uaccess.h b/arch/xtensa/include/asm/uaccess.h
index 6538a29a2bbd..30c8805d1c83 100644
--- a/arch/xtensa/include/asm/uaccess.h
+++ b/arch/xtensa/include/asm/uaccess.h
@@ -76,7 +76,7 @@ do {									\
 	case 4: __put_user_asm(x, ptr, retval, 4, "s32i", __cb); break;	\
 	case 8: {							\
 		     __typeof__(*ptr) __v64 = x;			\
-		     retval = __copy_to_user(ptr, &__v64, 8) ? -EFAULT : 0;	\
+		     retval = raw_copy_to_user(ptr, &__v64, 8) ? -EFAULT : 0;	\
 		     break;						\
 	        }							\
 	default: __put_user_bad();					\
@@ -176,7 +176,7 @@ do {									\
 	case 4: __get_user_asm(x, ptr, retval, 4, "l32i", __cb);  break;\
 	case 8: {							\
 		u64 __x;						\
-		if (unlikely(__copy_from_user(&__x, ptr, 8))) {		\
+		if (unlikely(raw_copy_from_user(&__x, ptr, 8))) {	\
 			retval = -EFAULT;				\
 			(x) = (__typeof__(*(ptr)))0;			\
 		} else {						\
-- 
2.56.1.911.g883d8bcb20-goog

