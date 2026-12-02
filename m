Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179181;
	b=FFqkSZm5E6SdCRwguLLpjb9p3Wo2LFPxVTvwq1Q9P3IXbnQ/QTZwhgOCmOY5pfelCc3F
	 AgakFuqnCU6BBej5So4fuwWEbcp9Tmujb7MPvRaC/gOdsenjB8RhrjVzx3f46LvnGAkLq
	 +NWH44iyi708FfpqAAOxU+i2PUIQ8tMB+XtvF64TjCA+f+G1sgdo9IGroSkm3Op1xxYRn
	 dga/ZOdHdy/kiFUo1StKDMKa65fAIYTzAJMm8iJC6EMRMGI95xfgH63g4k81Avm/bOCCz
	 E5n6daBtAaBwd4if1q8AgiEZE1p4fw+6oQp7knhIq0QtHMNz8K34pwFy8iEYmDtFLsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xlOBT8x0wV+tgyk9xaufOuV39hP7kLI2luCCt3iyyds=;
	b=MyCv8r1JKNxB+rpkr6A039VGv3ODo7GS92pREonVjGKadJOQIQkjEBjppodqmEy5iwj6
	 E4RESeG8lbX/nrgFcqJLL2WieknJXnlNYuRTb0oFoesieqfdzm2Hj8J9PjkABuePMjom3
	 tmuoeV7oEuAz1fS+IIOybW4VzY3wY4GHlWdjKgtgtG01TGicUgGf4zgERrolSqed6dPoZ
	 uc4EwLzzEV9vWoc31gy38lcyXZErCciGfc+qFp9vNh+y/meY8WO6i6HxyBEGL7uIhT/Bc
	 bZscSTEchrJgFwEws1RT8uVVJuly5PIic9tH5UaB7qow9laYVdFc4zlwu+OSM/Ygduw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="P/9D0smd";
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80E960A262B
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 02:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E80E960A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P/9D0smd
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17b9759d2so1442715ad.3
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 18:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179180; x=1796783980; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xlOBT8x0wV+tgyk9xaufOuV39hP7kLI2luCCt3iyyds=;
        b=P/9D0smdcMG5qWH0lxCMm1TGboDmik5DlgpL2Q+zDVVv4PpAVe2eOmGl0JTk5NzH7q
         yd4O8bHoqJhi3QQ7DmFBCO9s4czXYrwSbWJDWhEpmR9I3g1u8jlFaKfrH/Xew98Ot8t+
         jWbvq/6l2S5xqYZmJ6hPUUOUcw5WxyV6SOShvnMrQ1CiAUKMq9ioex8vq8rjPkM8lzEA
         sfWwcK3sQWXlgCZ6kXYUE1J7vUdriO764+WlojshVREsyPsdYwhfJ4c0ef4HaBQjyISF
         XLAHmVuc2eo9lpMwjX2OqM+ooGafC2p3eSDCx33Pp3eF9JEfPSK71KGwVY7kVGCZSgDD
         mQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179180; x=1796783980;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xlOBT8x0wV+tgyk9xaufOuV39hP7kLI2luCCt3iyyds=;
        b=Z1PpLXkGL2s8YFSi4QlqWsMsZLZd6JG2JzObJFkdmRuKrjJwXawbTFflVYz82dSoN/
         JUhd5jvA806+0//jPSnPLuVY5mI5ndMGJctxk9y58l7gvbjcLXLj22scJx14QPdfGHt8
         O7/C3a7WQj/lO5i15j7qROqo6Hnbrq11XVxWs3RyjWQ1D0SV0u1sU/IfE9ME1Cu9V7D0
         B1WVAaImtztngv/1qIIErNrwkXBuY9blZJFDS8Sj9iv7zxb937iHjJFKSwvhkTbdnaMR
         3ZX3MoXTpwPYyHHNcgEeYYrKfMk9hFrm23oFkr00asFpz82OLpY0VVHHUqC9K9/hdzjv
         yYpw==
X-Forwarded-Encrypted: i=1; AL+hErGFpSVXGHQTop3wjUdjT+BgmUsWMQi2jn2To+CNTESYsXx5D+itixoC+sHXAIcG7Svar3CCUKXhqjzb9g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/f8wmSZ5Q2zau+e2MVHavWAn7LAY4NlSf4Npfo2yfD8JeD4t1A
	wIWXbwN+orGE5EEHe2rSDELvDBDFaazDgaVxSxzt4Xn8FOIceSINnhw+YaS2CR0dADPk2EqQkFD
	0k+LTHESNcKNyj8F9Dk393w==
X-Received: from plie7.prod.google.com ([2002:a17:903:3787:b0:2f0:c7c6:ae63])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f03f27e77amr371944505ad.55.1796179179748;
 Tue, 01 Dec 2026 18:39:39 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:17 +0000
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
Message-ID: <20261202023920.595207-11-jthoughton@google.com>
Subject: [PATCH v2 10/12] uaccess: Refuse and warn in access_ok() when
 current->mm is NULL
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

Accessing user memory from a task that has no mm is always a bug. This
can happen from a kernel thread that is not using kthread_use_mm(), or
from a task that has already gone through exit_mm() (e.g. when the last
reference to a file is dropped from task_work at exit). KVM has had
bugs of exactly this kind, and other drivers may have them too.

Such an access does not reliably fail. The user portion of the address
space belongs to whatever mm happens to be lazily loaded, if any. If
the access faults, the fault handler refuses to handle it and the copy
fails, but if the page is already mapped, the access silently reads or
writes another task's memory.

Almost every user access calls access_ok() first, so make access_ok()
refuse the access, and warn, when current->mm is NULL. Callers already
handle access_ok() failing as an inaccessible user range, so no access
to user memory takes place. Add uaccess_without_mm() for this, in a new
<linux/uaccess_mm.h> that <asm-generic/access_ok.h> and the x86 and
arm64 <asm/uaccess.h> headers include. That way, the generic
access_ok(), the arm64 and riscv versions and the other inline functions
in <asm/uaccess.h> can use it, even in files that include
<asm/uaccess.h> without, or before, <linux/uaccess.h>.

This covers copy_{to,from}_user() where masked user access isn't used,
user_access_begin() and everything built on it (unsafe_*() accesses,
check_zeroed_user(), strncpy_from_user(), strnlen_user() and scoped
user accesses without masking), and get_user(), put_user() and
clear_user() on the architectures that use access_ok() for them.
x86's clear_user() calls __access_ok() directly, as access_ok() isn't
defined yet where it is, so add the check to it explicitly.

__access_ok() stays a pure range check, as it is used by callers that
may legitimately run without an mm and handle that themselves, e.g.
copy_from_user_nofault() and x86's copy_from_user_nmi(), which both
fail when nmi_uaccess_okay() is false.

The callers of the user nofault helpers that may legitimately run
without an mm check for it first (see the previous patches), so they
don't trigger the warning, e.g. through copy_to_user_nofault().

Not covered yet are the masked user access paths, which don't call
access_ok(), and the unchecked accessors such as __copy_from_user(),
which expect the caller to have called access_ok() earlier, possibly
from a different context. The next patches add the check to those.
Also not covered are x86's get_user() and put_user(), which do their
own range check in assembly, and the few other architecture-specific
paths that call __access_ok() directly, e.g. on alpha and sparc32.

These checks are only meant for user addresses, so they don't affect
kernel addresses: e.g. the generic kernel nofault accessors don't use
access_ok(), so copy_from_kernel_nofault() keeps working from tasks
without an mm.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/uaccess.h  |  4 ++++
 arch/riscv/include/asm/uaccess.h  |  3 ++-
 arch/x86/include/asm/uaccess_64.h |  4 ++++
 include/asm-generic/access_ok.h   | 10 +++++++++-
 include/linux/uaccess.h           |  1 +
 include/linux/uaccess_mm.h        | 33 +++++++++++++++++++++++++++++++
 6 files changed, 53 insertions(+), 2 deletions(-)
 create mode 100644 include/linux/uaccess_mm.h

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uaccess.h
index 9f5bd9c69c24..6ce7d0fe3bf9 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -17,6 +17,7 @@
 #include <linux/bitops.h>
 #include <linux/kasan-checks.h>
 #include <linux/string.h>
+#include <linux/uaccess_mm.h>
 
 #include <asm/asm-extable.h>
 #include <asm/cpufeature.h>
@@ -37,6 +38,9 @@ static inline int __access_ok(const void __user *ptr, unsigned long size);
  */
 static inline int access_ok(const void __user *addr, unsigned long size)
 {
+	if (uaccess_without_mm())
+		return 0;
+
 	/*
 	 * Asynchronous I/O running in a kernel thread does not have the
 	 * TIF_TAGGED_ADDR flag of the process owning the mm, so always untag
diff --git a/arch/riscv/include/asm/uaccess.h b/arch/riscv/include/asm/uaccess.h
index 5d4ec15584cf..efe4638c7eed 100644
--- a/arch/riscv/include/asm/uaccess.h
+++ b/arch/riscv/include/asm/uaccess.h
@@ -39,7 +39,8 @@ static inline unsigned long __untagged_addr_remote(struct mm_struct *mm, unsigne
 	(__force __typeof__(addr))__untagged_addr_remote(mm, __addr);		\
 })
 
-#define access_ok(addr, size) likely(__access_ok(untagged_addr(addr), size))
+#define access_ok(addr, size) \
+	(!uaccess_without_mm() && likely(__access_ok(untagged_addr(addr), size)))
 #else
 #define untagged_addr(addr) (addr)
 #endif
diff --git a/arch/x86/include/asm/uaccess_64.h b/arch/x86/include/asm/uaccess_64.h
index 20de34cc9aa6..5ef55e67f112 100644
--- a/arch/x86/include/asm/uaccess_64.h
+++ b/arch/x86/include/asm/uaccess_64.h
@@ -8,6 +8,7 @@
 #include <linux/compiler.h>
 #include <linux/lockdep.h>
 #include <linux/kasan-checks.h>
+#include <linux/uaccess_mm.h>
 #include <asm/alternative.h>
 #include <asm/cpufeatures.h>
 #include <asm/page.h>
@@ -203,6 +204,9 @@ static __always_inline __must_check unsigned long __clear_user(void __user *addr
 
 static __always_inline unsigned long clear_user(void __user *to, unsigned long n)
 {
+	/* access_ok() isn't defined yet here, so check for an mm explicitly. */
+	if (uaccess_without_mm())
+		return n;
 	if (__access_ok(to, n))
 		return __clear_user(to, n);
 	return n;
diff --git a/include/asm-generic/access_ok.h b/include/asm-generic/access_ok.h
index 2866ae61b1cd..d8fdd0691b88 100644
--- a/include/asm-generic/access_ok.h
+++ b/include/asm-generic/access_ok.h
@@ -2,6 +2,8 @@
 #ifndef __ASM_GENERIC_ACCESS_OK_H__
 #define __ASM_GENERIC_ACCESS_OK_H__
 
+#include <linux/uaccess_mm.h>
+
 /*
  * Checking whether a pointer is valid for user space access.
  * These definitions work on most architectures, but overrides can
@@ -41,8 +43,14 @@ static inline int __access_ok(const void __user *ptr, unsigned long size)
 }
 #endif
 
+/*
+ * access_ok() also refuses, and warns about, any user access from a task
+ * without an mm, see uaccess_without_mm() in <linux/uaccess_mm.h>.
+ * __access_ok() is only a range check.
+ */
 #ifndef access_ok
-#define access_ok(addr, size) likely(__access_ok(addr, size))
+#define access_ok(addr, size) \
+	(!uaccess_without_mm() && likely(__access_ok(addr, size)))
 #endif
 
 #endif
diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..6801afaabbc7 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -9,6 +9,7 @@
 #include <linux/nospec.h>
 #include <linux/sched.h>
 #include <linux/ucopysize.h>
+#include <linux/uaccess_mm.h>
 
 #include <asm/uaccess.h>
 
diff --git a/include/linux/uaccess_mm.h b/include/linux/uaccess_mm.h
new file mode 100644
index 000000000000..dd22d9e3e587
--- /dev/null
+++ b/include/linux/uaccess_mm.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef __LINUX_UACCESS_MM_H__
+#define __LINUX_UACCESS_MM_H__
+
+#include <linux/bug.h>
+#include <linux/sched.h>
+
+/*
+ * Return true, and warn, if the current task has no mm, in which case user
+ * memory must not be accessed.
+ *
+ * Accessing user memory without an mm (e.g. from a kernel thread that is not
+ * using kthread_use_mm(), or from a task that has already gone through
+ * exit_mm()) is always a bug: the user portion of the address space belongs to
+ * whatever mm happens to be lazily loaded, if any, so the access could
+ * silently hit another task's memory.
+ *
+ * Note that this only catches a missing mm. It cannot catch a valid mm that
+ * isn't the one the caller expects, e.g. when a file's release or ioctl
+ * handlers run in a different process than the one that created it. Code
+ * that keeps user addresses belonging to a specific mm must check
+ * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
+ *
+ * This is in its own header, rather than in <linux/uaccess.h>, so that
+ * <asm/uaccess.h> can use it in inline functions (e.g. through access_ok())
+ * even when it is included before <linux/uaccess.h>.
+ */
+static __always_inline bool uaccess_without_mm(void)
+{
+	return WARN_ON_ONCE(!current->mm);
+}
+
+#endif /* __LINUX_UACCESS_MM_H__ */
-- 
2.56.1.911.g883d8bcb20-goog

