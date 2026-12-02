Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179182;
	b=ktbhWtKcizoN9RqoZsjloSJvFi1/fWWdYdLzGhgC3c39Z0Mw+DeYR8WJ426GsWSPUol7
	 I/j0csWUq2OJLyZGDLZ7+EDsUyU+9kXVTznTPCfkxksLTiynKwPg6QKn1B+/1XKECbIc5
	 aVcwGglwc35zMuQgBJWBMFGXjY96T6Eoqec5BwQA9Pj/0ah6Axy7k8u7cXcr2NYgMx6i1
	 laMiqR6Ew2ikG7/SHKHIhItEwYeX34WHvOh5Wyvw7ztxh6k4K9zhSb6un536e507oTSAL
	 ZkJn0LkmddPTJUL0bAxXlTsgATY4FLQvQVOO2Mch0QrXVHSkj2FMKAO5Lx5zFKulnAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=a+7inMn7vYrz09vu/nTsgINnd+XMgL31rmcpqUu51d8=;
	b=BL4w7xfqo+8Dc4vpdLNKOXAhwOrYtT0N6G68wkfVOeo8OBpfhxm8dnNZCdUopjGb/7cq
	 J8rQpgexWiFtbiAO+gceX68u1sbDIh9PrvHaJIEz40yfrBlyzHdcRRZN4Bf+t+gy78uzg
	 zbyvp2wmVmnIOpR/cFdOWKR1WTm4ROhiFxibw1kcJNTr6yV8W7cccg2aWTuwvQNBh5kBX
	 9NGeB+PPA6V5C9izCwKK1n/+TD3IsEPXs0CHnWoT1mJRuOm4mj9jiHlw0fgg39fHzGqTJ
	 3Fkp9Ywf/kwImZqwaZjEQVwk21Z1co0Lh8I63i6bgPh2jHYbfUpxbC+DqgjKmQu3XtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CLFsQmcq;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C77606DBE7
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 02:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C77606DBE7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CLFsQmcq
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f045e399acso113539235ad.2
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 18:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179181; x=1796783981; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a+7inMn7vYrz09vu/nTsgINnd+XMgL31rmcpqUu51d8=;
        b=CLFsQmcqym9pVCA+u6oDkbgI8GZvpb5paJha+asyT/4xAM0sbVSKZydPpube/gwW/h
         W2z5gwQLHz+kx7/C1skvGRrLnsyDZe994YEJakKOc7nU+mOx3u4HT0Z88napc5nzLLy/
         0e9wklM7+S51GbDtj0jbyFBSC0mqCfpktit4Oi8ko+/1gCL4ntEJf1dBTfZPpRfc/MY/
         L80Wu2bCnt1jUPmSW5haHeenQTN9XamMgC838PO/ULwSL+OwdJey/AySy8zjSJyVVqsb
         s3W9uodW5xjgTE+6eaKZXGingZiLIBJkCz94QdgQooQKU1XNFKsihLub1U9FK69nGSc8
         VKmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179181; x=1796783981;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a+7inMn7vYrz09vu/nTsgINnd+XMgL31rmcpqUu51d8=;
        b=gqlVdYk0phbvHeWQzE0NE4MQV3ISPxTJOnlz58JlAWoJE2fux8WvDoTbM0auq1ZZjP
         tyTtdws3O7u1KhhJOakLpNKQsISPh/Roh+AwcriZ18/gIilhOa0epVHD7pvPzT7YOm3z
         d3Zdv5wenFTA013zB8U+z42MJ0AFhBZJfe+x/Q16tBC+BC9wz8aJ9sDlOf2wDVpqsCKK
         zWomBhBU+NSkGGTbn5TPzQtWCf37soSyepE8CJ71nx/8SYiOsydeO6SUhSHOu4EAIVDj
         AEjC1/GQviCf/CTfmHwTayWwUpdeErJ1VtVlCWrY8vGfgDIRvfYd58IFxhzsIMCGGkSe
         PsDQ==
X-Forwarded-Encrypted: i=1; AL+hErExPRRHRgAzuyiXMtSuEpQpnpxVZ5WHkxfArEGn208VEaJ/ItbVcuo+3KyWD96rM8DadDhd+D3vC8qOsg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8i4JXdeaiEk8SxoZnn6V7C6mM3txZtsg8avP92u+6EllDXkX0h
	jwoKDcGMfT+VmhKhYj4Z0YNDOHwcptjdcHG6h/38WajVjqkdsobAbEyJPPhc5qpb4kKblKelhtG
	T4D0K/oE6/HkVzn1qWLDZyA==
X-Received: from plbkb11.prod.google.com ([2002:a17:903:338b:b0:2ef:d980:1df7])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f708:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f03f24bf61mr385032495ad.41.1796179181112;
 Tue, 01 Dec 2026 18:39:41 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:18 +0000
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
Message-ID: <20261202023920.595207-12-jthoughton@google.com>
Subject: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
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

With masked user access (x86-64 and powerpc), mask_user_address() and
masked_user_*_access_begin() take the place of access_ok(), so the
NULL current->mm check that the previous patch added to access_ok()
doesn't cover these paths.

Check for a NULL current->mm explicitly in their callers, and fail
without attempting the access if there is none:

 - _inline_copy_from_user(), i.e. copy_from_user().
 - The generic copy_from_user_inatomic_nontemporal().
 - copy_from_user_iter(), used by the user-backed iov_iters.
 - strncpy_from_user() and strnlen_user().
 - __scoped_user_access_begin(), i.e. scoped_user_*_access() and
   get_user_inline()/put_user_inline().
 - x86's copy_from_user_inatomic_nontemporal() and
   copy_user_flushcache().
 - powerpc's futex operations and copy_from_user_flushcache().

These are all the callers of the masking helpers. In the generic
paths, the check is only needed when masking is used, as the other
branch calls access_ok().

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/powerpc/include/asm/futex.h  |  4 ++++
 arch/powerpc/lib/pmem.c           |  2 ++
 arch/x86/include/asm/uaccess_64.h |  2 ++
 arch/x86/lib/usercopy_64.c        |  2 ++
 include/linux/uaccess.h           | 16 ++++++++++++----
 lib/iov_iter.c                    |  3 +++
 lib/strncpy_from_user.c           |  3 +++
 lib/strnlen_user.c                |  3 +++
 8 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/include/asm/futex.h b/arch/powerpc/include/asm/futex.h
index 8cf3b2e97e17..412e74006328 100644
--- a/arch/powerpc/include/asm/futex.h
+++ b/arch/powerpc/include/asm/futex.h
@@ -33,6 +33,8 @@ static inline int arch_futex_atomic_op_inuser(int op, int oparg, int *oval,
 {
 	int oldval = 0, ret;
 
+	if (uaccess_without_mm())
+		return -EFAULT;
 	uaddr = masked_user_access_begin(uaddr);
 
 	switch (op) {
@@ -68,6 +70,8 @@ futex_atomic_cmpxchg_inatomic(u32 *uval, u32 __user *uaddr,
 	int ret = 0;
 	u32 prev;
 
+	if (uaccess_without_mm())
+		return -EFAULT;
 	uaddr = masked_user_access_begin(uaddr);
 
         __asm__ __volatile__ (
diff --git a/arch/powerpc/lib/pmem.c b/arch/powerpc/lib/pmem.c
index 0f0f2d851ac6..9a20f12629c0 100644
--- a/arch/powerpc/lib/pmem.c
+++ b/arch/powerpc/lib/pmem.c
@@ -71,6 +71,8 @@ size_t copy_from_user_flushcache(void *dest, const void __user *src,
 {
 	unsigned long not_copied, start = (unsigned long) dest;
 
+	if (uaccess_without_mm())
+		return size;
 	src = mask_user_address(src);
 	not_copied = __copy_from_user(dest, src, size);
 	clean_pmem_range(start, start + size);
diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
index 5ef55e67f112..9be404c080a5 100644
--- a/arch/x86/include/asm/uaccess_64.h
+++ b/arch/x86/include/asm/uaccess_64.h
@@ -158,6 +158,8 @@ copy_from_user_inatomic_nontemporal(void *dst, const void __user *src,
 {
 	long ret;
 	kasan_check_write(dst, size);
+	if (uaccess_without_mm())
+		return size;
 	src = mask_user_address(src);
 	stac();
 	ret = copy_to_nontemporal(dst, (__force const void *)src, size);
diff --git a/arch/x86/lib/usercopy_64.c b/arch/x86/lib/usercopy_64.c
index c47d8cd0e243..df845d00d774 100644
--- a/arch/x86/lib/usercopy_64.c
+++ b/arch/x86/lib/usercopy_64.c
@@ -48,6 +48,8 @@ size_t copy_user_flushcache(void *dst, const void __user *src, size_t size)
 	unsigned long flushed, dest = (unsigned long) dst;
 	unsigned long rc;
 
+	if (uaccess_without_mm())
+		return size;
 	src = masked_user_access_begin(src);
 	rc = copy_to_nontemporal(dst, (__force const void *)src, size);
 	user_access_end();
diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 6801afaabbc7..ff7132cdda65 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -170,9 +170,12 @@ _inline_copy_from_user(void *to, const void __user *from, unsigned long n)
 	might_fault();
 	if (should_fail_usercopy())
 		goto fail;
-	if (can_do_masked_user_access())
+	if (can_do_masked_user_access()) {
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			goto fail;
 		from = mask_user_address(from);
-	else {
+	} else {
 		if (!access_ok(from, n))
 			goto fail;
 		/*
@@ -331,11 +334,14 @@ static inline __must_check unsigned long
 copy_from_user_inatomic_nontemporal(void *to, const void __user *from,
 				  unsigned long n)
 {
-	if (can_do_masked_user_access())
+	if (can_do_masked_user_access()) {
+		if (uaccess_without_mm())
+			return n;
 		from = mask_user_address(from);
-	else
+	} else {
 		if (!access_ok(from, n))
 			return n;
+	}
 	return __copy_from_user_inatomic(to, from, n);
 }
 
@@ -751,6 +757,8 @@ static __always_inline void __scoped_user_rw_access_end(const void *p)
 	typeof(uptr) __retptr;						\
 									\
 	if (can_do_masked_user_access()) {				\
+		if (uaccess_without_mm())				\
+			goto elbl;					\
 		__retptr = masked_user_##mode##_access_begin(uptr);	\
 	} else {							\
 		__retptr = uptr;					\
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index af005ef5cb82..0bce317e2961 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -50,6 +50,9 @@ size_t copy_from_user_iter(void __user *iter_from, size_t progress,
 	if (should_fail_usercopy())
 		return len;
 	if (can_do_masked_user_access()) {
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			return res;
 		iter_from = mask_user_address(iter_from);
 	} else {
 		if (!access_ok(iter_from, len))
diff --git a/lib/strncpy_from_user.c b/lib/strncpy_from_user.c
index 5bb752ff7c61..ee8cbd21b3f5 100644
--- a/lib/strncpy_from_user.c
+++ b/lib/strncpy_from_user.c
@@ -126,6 +126,9 @@ long strncpy_from_user(char *dst, const char __user *src, long count)
 	if (can_do_masked_user_access()) {
 		long retval;
 
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			return -EFAULT;
 		src = masked_user_read_access_begin(src);
 		retval = do_strncpy_from_user(dst, src, count, count);
 		user_read_access_end();
diff --git a/lib/strnlen_user.c b/lib/strnlen_user.c
index 4a6574b67f82..7eebac5a4134 100644
--- a/lib/strnlen_user.c
+++ b/lib/strnlen_user.c
@@ -99,6 +99,9 @@ long strnlen_user(const char __user *str, long count)
 	if (can_do_masked_user_access()) {
 		long retval;
 
+		/* Masking doesn't go through access_ok(), so check here. */
+		if (uaccess_without_mm())
+			return 0;
 		str = masked_user_read_access_begin(str);
 		retval = do_strnlen_user(str, count, count);
 		user_read_access_end();
-- 
2.56.1.911.g883d8bcb20-goog

