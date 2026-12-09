Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834326;
	b=Nqr0edxQkVmgz6BTU/qOCLZeX1xfYYhXh2eEmpC/ANqMZHTFGL3zwltpBiLyY7aJJeN3
	 0NPcllPMeB5x0wI+OFARkv1ihNmEZ17W1QT63SRbBU57rF4KCnsK7fL+6D5jUgeX35xLI
	 7qaPRRsNozyXnFRu/bpDSMTn8f2mF9hhKiP2bUrndzBWOG9PvybAXJG2jv5gTL2On3YRj
	 +HlJv8b8EHJdUktNS8uwMX1Rhbk67VEAz7w2mY4i+KNoWw1S/Gpqludbgky3FL4TrvXet
	 f203Fe/NeBIqoqHIfdlzDQ3I09cpaOfX3KEF/GeyIZCw3sDJku0pzpOp6iAl6VD/qOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ng0qu6Bagiy5jMZMzDXvwAZ0oGECCj9jWm+KuL9mgDY=;
	b=ai5R+mVHskv2jSSt1CsSP2K4XBkMG7ig7+mmWM2ocgk2BT3lX61hobZpvCKQquLz81Xe
	 Hkf+gTByiBsgey8g17X4Y/qNSGXLbEwwba7rMwd2Y0hCZiyQ7bclsGVjD+75f0zvXD6ho
	 9t2vsbuSsVixryzeSf8KnD+tQ9Z0JLFuqlVlWYODQWBJzQOB19FfOukG3TOkrWXaBpY13
	 uPmhzqXqAMPHWk9FrkWbiNJCxW13Hgdtx2H+13Lg7REY+9sqB5QxK6Kswv6Pf7Zt47mob
	 hNhv1mWlqR7k35bq7lUbhUJC7toyWL2ITBl6liEKhjxKnBoObyFz6mAGMOum4jne2kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLjkNr6h;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A68B60A2620
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 16:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A68B60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLjkNr6h
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f033dc37cfso11834965ad.0
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 08:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834326; x=1797439126; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ng0qu6Bagiy5jMZMzDXvwAZ0oGECCj9jWm+KuL9mgDY=;
        b=cLjkNr6hfHzEAQU/qjSlyFv4VkXM/LVD7Yr07CIYjxMPwk9xnXgAvDIHHiZ9POFwDx
         85Gf8IanzvAMUCrGo1Vaqik/V1mhBZYBPmU+MnQr/eq5c/5jtToiCzSq1TY/0NG8bC7S
         c0Tn/5WDG/4stiH2oTc/V2oclb+b47HiagsSF1ad6BxzulBBtLyV3+D4q1GTzHif1rDC
         20ZUF+8sj5VCLuuX0uBpU7Gfm00tAxkSx5iUiOZXylA+4zKEvQF3w1Rm+6AodOc1dDKi
         P3CfvNZ7KoApiX1/Z0ZBdXl5sCdx9D+MC0zPz0CiYDuIOVFHDj3zbMrR7gF1VSj2NrJu
         wjCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834326; x=1797439126;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng0qu6Bagiy5jMZMzDXvwAZ0oGECCj9jWm+KuL9mgDY=;
        b=z9GFgvtmte6Kf0OZucs14zbbZKt7QrckcO4zKw3m96WNLPsXDu7PVa/AMOnzVOqj+Q
         iGhBwfbllsEzo/CNwcjwDMotKo1JMHatactMUlL1rTHFIi1IO7/Zo+rSipQ0XJ2HbDKv
         FdZ8VFGPKGTed1iRV4XWtdhJk2palsdk23vpBjsPQoJQ+YjqJU30TeD4iI2bGJscJ4ga
         3RWe+XvGaL7OcKr9gMJ40aoAeQz7ElgFrXjI6eLiyRRH/E1W6pSIgNlkCYEt5kdMQOr/
         JB8AOv1c/uUcj9dFWAXyv1GiOwqSqsyy8kzIOH5/6lCnbW1Rr6Gv1T0T0/MFPKLQMuos
         FHwQ==
X-Forwarded-Encrypted: i=1; AL+hErFa4Ybf8J+qgyuVm/Jf0vbJ+4hTFeBaJe/X9o0r+ITk8dIHDVpbx5qG7rQ5slOCnwGIeoHPMhRRvtek8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGS/5NbV+IEQ/bV8T2Dn4+2i+s1JWEe5o5J815CVy+nWyCjD/08
	beK/oUfxGN10epJOnNJ1LYISFXYClERdzJYkFdkp05vo3h9OaZaB1tGwF7Te23NdwHlLi22WRzI
	NUPC688lVBcSFAig04sncag==
X-Received: from plnw8.prod.google.com ([2002:a17:902:da48:b0:2e9:84f0:65ba])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ce10:b0:2f1:8fcd:80eb with SMTP id d9443c01a7336-2f42c34fce1mr34660905ad.8.1796834325430;
 Wed, 09 Dec 2026 08:38:45 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:27 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-8-jthoughton@google.com>
Subject: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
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
fails, but if the page is already mapped, the copy silently reads or
writes another task's memory.

Add uaccess_without_mm(), which warns and returns true when current->mm
is NULL, and uaccess_should_fail(), which combines it with the existing
should_fail_usercopy() fault injection check. Use uaccess_should_fail()
in place of every should_fail_usercopy() call in the user copy helpers.
The copy is then refused as if it had failed, so no access to user
memory takes place.

This covers copy_{to,from}_user() on all architectures, including with
masked user access, the user-backed iov_iter copies and
strncpy_from_user(). It also covers the unchecked
__copy_{to,from}_user() and __copy_to_user_inatomic(), which rely on an
access_ok() done beforehand, possibly from a different context: e.g.
KVM checks a guest's memory slots when they are set up, and then
accesses them from whichever task happens to run the vCPU, or to tear
down the VM.

__copy_from_user_inatomic() never called should_fail_usercopy(), so only
add the NULL mm check there, rather than start injecting failures that
some of its callers don't expect, e.g. __wp_page_copy_user() warns if
the copy fails twice.

These checks are only added where a whole copy is done anyway, so they
don't affect the cost of access_ok(), get_user()/put_user() or masked
user accesses.

The user nofault helpers fail quietly without an mm (see the previous
patch), before getting to these checks, and the generic user stack
unwinding entry points (perf_callchain(), get_perf_callchain() and
stack_trace_save_user()) only unwind the user stack of a user task with
an mm, so neither is affected. copy_to_user_iter_nofault() keeps calling
should_fail_usercopy() for the same reason.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/uaccess.h | 41 ++++++++++++++++++++++++++++++++++++-----
 lib/iov_iter.c          |  4 ++--
 lib/strncpy_from_user.c |  2 +-
 3 files changed, 39 insertions(+), 8 deletions(-)

diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..067f919e4732 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -9,6 +9,35 @@
 #include <linux/nospec.h>
 #include <linux/sched.h>
 #include <linux/ucopysize.h>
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
+ */
+static __always_inline bool uaccess_without_mm(void)
+{
+	return WARN_ON_ONCE(!current->mm);
+}
+
+/*
+ * Return true if a user copy must not be attempted, either because the
+ * current task has no mm, or because a failure is being injected.
+ */
+static __always_inline bool uaccess_should_fail(void)
+{
+	return uaccess_without_mm() || should_fail_usercopy();
+}
 
 #include <asm/uaccess.h>
 
@@ -100,6 +129,8 @@ __copy_from_user_inatomic(void *to, const void __user *from, unsigned long n)
 {
 	unsigned long res;
 
+	if (uaccess_without_mm())
+		return n;
 	instrument_copy_from_user_before(to, from, n);
 	check_object_size(to, n, false);
 	res = raw_copy_from_user(to, from, n);
@@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
 
 	might_fault();
 	instrument_copy_from_user_before(to, from, n);
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	check_object_size(to, n, false);
 	res = raw_copy_from_user(to, from, n);
@@ -138,7 +169,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
 static __always_inline __must_check unsigned long
 __copy_to_user_inatomic(void __user *to, const void *from, unsigned long n)
 {
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	instrument_copy_to_user(to, from, n);
 	check_object_size(from, n, true);
@@ -149,7 +180,7 @@ static __always_inline __must_check unsigned long
 __copy_to_user(void __user *to, const void *from, unsigned long n)
 {
 	might_fault();
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	instrument_copy_to_user(to, from, n);
 	check_object_size(from, n, true);
@@ -167,7 +198,7 @@ _inline_copy_from_user(void *to, const void __user *from, unsigned long n)
 {
 	unsigned long res = n;
 	might_fault();
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		goto fail;
 	if (can_do_masked_user_access())
 		from = mask_user_address(from);
@@ -195,7 +226,7 @@ static inline __must_check unsigned long
 _inline_copy_to_user(void __user *to, const void *from, unsigned long n)
 {
 	might_fault();
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	if (access_ok(to, n)) {
 		instrument_copy_to_user(to, from, n);
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index af005ef5cb82..61055cce3f42 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -17,7 +17,7 @@ static __always_inline
 size_t copy_to_user_iter(void __user *iter_to, size_t progress,
 			 size_t len, void *from, void *priv2)
 {
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return len;
 	if (access_ok(iter_to, len)) {
 		from += progress;
@@ -47,7 +47,7 @@ size_t copy_from_user_iter(void __user *iter_from, size_t progress,
 {
 	size_t res = len;
 
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return len;
 	if (can_do_masked_user_access()) {
 		iter_from = mask_user_address(iter_from);
diff --git a/lib/strncpy_from_user.c b/lib/strncpy_from_user.c
index 5bb752ff7c61..565b3125e752 100644
--- a/lib/strncpy_from_user.c
+++ b/lib/strncpy_from_user.c
@@ -115,7 +115,7 @@ long strncpy_from_user(char *dst, const char __user *src, long count)
 	unsigned long max_addr, src_addr;
 
 	might_fault();
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return -EFAULT;
 	if (unlikely(count <= 0))
 		return 0;
-- 
2.56.1.987.g2ec0ab4260-goog

