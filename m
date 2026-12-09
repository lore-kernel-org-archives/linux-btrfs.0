Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834324;
	b=ppMTmmPCNqn9etrkaCpOh3cxcAIh9lgRYa9D0bWJFgGNADqO84C8ll7kHtPAtuNhvhiu
	 Kn4Taz92XkapDjWDygZZ++ZrgPGhKPy/nL2y7hJKey7cQdZam1E4hf5ZRjSc7z5BFbJNE
	 Rz0SOxVnndajedoBiG7viqcIzm3qZYVej5tI3Zn18HEhKVHKAnjlc6gFBCOJsKPtHjy4A
	 14j7zJln7jpdwyyoLOKemNJrIEBQbSUQgwxCllgJKHwmvPOPnhfgb5gQCPitZO/hCBfjy
	 hbxQpYkbRrlyEdlNpq3rquTtkzVCvF1rNQ61yoJizkroCNqGAarkvE7kYZX/LvdmnEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ECQF7PTdQ5IMqpZzKO9Wr4d57QlbJ/QN8fXFphfrxk0=;
	b=leycF7Wxu3J8XoVi3NCrFcFT6rJORryrUE6TGRA379pV6fE3Y3ZFsE653jdRu/pg/D0t
	 i/OI9wpErNENoHxlxpFEwnpCED11H/K8Be1Zn2HECAVAZCqt0ey/WKUrIRpCoBNFz5EGX
	 riIfgOaXhByDH8/wOZQpjnRSFXl0bD9XHnFOuxlI/69YqvWOiLoOnGUJnoc/Q3w7gwvlq
	 qcJmFu6IF8UPJYldKcvxwyZ34U8oRrZ/zIXc0lHo3bjsAAPz9dTqPgWNQklKeTw0YrO05
	 5zPT940pbDEsdmIYve32CCaAY8NbjSzVZmMwAAKOTD4HL5XVB+p4z3/RjFZ/rll7y+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hXDtSZlJ;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D97360A5BD0
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 16:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D97360A5BD0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hXDtSZlJ
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so7205535ad.0
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 08:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834323; x=1797439123; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECQF7PTdQ5IMqpZzKO9Wr4d57QlbJ/QN8fXFphfrxk0=;
        b=hXDtSZlJj41Im89xubmCgYeTSeBsxyF5wbREl+MNq9Hd6SG4thjVVpE/h974iMJNVk
         /D9FwqRGK2m1VDFAQBqUt8P4wGZFJK3azPug+VDgK/HBZkp3McKt1PHRtg4ZZOhOxYxe
         aO8utKwxzW3hARO1cCwX1G7RULnPbx19UkNFbKpPiHY/iSZSd37OBsn2HlcEyZSI3rs+
         8HyYbz9uO7Rx2F8EXB74+9RouuXqw5hUJaSgjbp6W/NYv6NavQz5Kh5br8Go0ex4mePI
         vzsZmPzZdmJER8y1GJ2LOcK6DoE/Z2rPDe00BCZkV6T14LfyKk6dCAnfyxYiI+pS5t85
         l06A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834323; x=1797439123;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECQF7PTdQ5IMqpZzKO9Wr4d57QlbJ/QN8fXFphfrxk0=;
        b=jot2q5AGGEx7FuJDxwjtATS8BywtsP6hgueSilMAu9iwrbxoBeEEIgzK+CxonYYZhA
         rY2YrG0hZoYt6yFV8aQqOp1Uy8LUVZIXP9bDfIN633aZseBRPqEIR/SDw7H4FK5fsPyx
         BlbNE2upVT88r2lbp0uoz9sKOR5K9b2OAvvDzaoOHnSUH1jt5R78x5wRn+hMj6rPGzSz
         DF7rRQfSPsWYWK+xF5zGLWM4fVwfmkm8GuClaPVPMKgMRM/FY+sDPAygXCDWjiw25HL7
         OGHQ6yttQh2vjhxjaXWpRr1TiGOgEcH+nyaSgXlPf+TEl0aLFTvfY1cmqdwndI2lmrDm
         wNtQ==
X-Forwarded-Encrypted: i=1; AL+hErG8OTb+ZPJjOOBXfkxGY/OC165rdeHLQqGmpEFSZhabeCwHlRl4Qa8PevVwXpt7m4A9FslLf7nldP+NhA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEDf+Ydwld+YlTSS8Drfu7XsPRt3s7kxPCt+j5TgsXGx41eN5vM
	XoZgikdFUUzsRbiNmOT2TrL1w9CujnCJeRVIL21Rfbv6xjYvkP6xqLVRduIl01U0UEcW9oACxD8
	czoC8K0/edhsM3/DECxIqtg==
X-Received: from plpn24.prod.google.com ([2002:a17:902:9698:b0:2e8:bfd5:b889])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:1585:b0:2f0:943:118c with SMTP id d9443c01a7336-2f42c577074mr31566135ad.25.1796834322652;
 Wed, 09 Dec 2026 08:38:42 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:26 +0000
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
Message-ID: <20261209163830.476066-7-jthoughton@google.com>
Subject: [PATCH v3 6/9] uaccess: Fail user nofault helpers quietly when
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

The user nofault helpers (copy_{from,to}_user_nofault(),
strncpy_from_user_nofault() and strnlen_user_nofault()) are meant to be
callable from any context, e.g. from BPF programs, probes, trace event
filters or perf, which may run on behalf of a kernel thread or of a task
that has already gone through exit_mm(). In such a context, there is no
user memory to access, and the right answer is simply to fail.

The next patches make the uaccess helpers they use refuse, and warn
about, any user access from a task without an mm. Without this patch,
e.g. bpf_probe_read_user_str() from a BPF program attached to a
function called by a kernel thread would trip the new warning in
strncpy_from_user().

Check for a NULL current->mm up front in these helpers, and fail without
warning and without attempting the access. Doing it here, rather than in
each caller that may run in any context, keeps the rule simple: the
nofault helpers are safe to call from any context.

On x86, copy_from_user_nofault() was already refusing such accesses, as
nmi_uaccess_okay() returns false when current->mm is not the loaded mm.

Some callers only use the nofault helpers because they can't take page
faults, and always run with an mm, so a NULL mm there would be a bug
that this now hides instead of warning about. They still can't access
another task's memory, and none of them can see a NULL mm in practice:

 - btrfs's tree search ioctl, and vread_iter() through
   copy_page_to_iter_nofault(), run in process context.
 - KVM's steal time update already returns early when current->mm is
   not the VM's mm.
 - riscv's and powerpc's dumping of user instructions on faults, and the
   Freescale PCI machine check handler, only access user memory when
   the faulting context is in user mode.
 - The architectures' perf_callchain_user(), e.g. powerpc's, which is
   only called by get_perf_callchain(), and only for a user task with
   an mm.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/maccess.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/mm/maccess.c b/mm/maccess.c
index 486559d68858..b84d279c2f86 100644
--- a/mm/maccess.c
+++ b/mm/maccess.c
@@ -116,11 +116,22 @@ long strncpy_from_kernel_nofault(char *dst, const void *unsafe_addr, long count)
  *
  * Safely read from user address @src to the buffer at @dst. If a kernel fault
  * happens, handle that and return -EFAULT.
+ *
+ * This may be called from any context, including from tasks without an mm
+ * (e.g. kernel threads), which have no user memory to access. In that case,
+ * it fails without attempting the access, and without warning.
  */
 long copy_from_user_nofault(void *dst, const void __user *src, size_t size)
 {
 	long ret = -EFAULT;
 
+	/*
+	 * Without an mm, there is no user memory to access. Fail before the
+	 * uaccess helpers below warn about it, as that's not a bug here.
+	 */
+	if (!current->mm)
+		return ret;
+
 	if (!__access_ok(src, size))
 		return ret;
 
@@ -145,11 +156,19 @@ EXPORT_SYMBOL_GPL(copy_from_user_nofault);
  *
  * Safely write to address @dst from the buffer at @src.  If a kernel fault
  * happens, handle that and return -EFAULT.
+ *
+ * This may be called from any context, including from tasks without an mm
+ * (e.g. kernel threads), which have no user memory to access. In that case,
+ * it fails without attempting the access, and without warning.
  */
 long copy_to_user_nofault(void __user *dst, const void *src, size_t size)
 {
 	long ret = -EFAULT;
 
+	/* No user memory without an mm, see copy_from_user_nofault(). */
+	if (!current->mm)
+		return ret;
+
 	if (access_ok(dst, size)) {
 		pagefault_disable();
 		ret = __copy_to_user_inatomic(dst, src, size);
@@ -179,6 +198,10 @@ EXPORT_SYMBOL_GPL(copy_to_user_nofault);
  *
  * If @count is smaller than the length of the string, copies @count-1 bytes,
  * sets the last byte of @dst buffer to NUL and returns @count.
+ *
+ * This may be called from any context, including from tasks without an mm
+ * (e.g. kernel threads), which have no user memory to access. In that case,
+ * it fails without attempting the access, and without warning.
  */
 long strncpy_from_user_nofault(char *dst, const void __user *unsafe_addr,
 			      long count)
@@ -188,6 +211,10 @@ long strncpy_from_user_nofault(char *dst, const void __user *unsafe_addr,
 	if (unlikely(count <= 0))
 		return 0;
 
+	/* No user memory without an mm, see copy_from_user_nofault(). */
+	if (!current->mm)
+		return -EFAULT;
+
 	pagefault_disable();
 	ret = strncpy_from_user(dst, unsafe_addr, count);
 	pagefault_enable();
@@ -217,11 +244,19 @@ long strncpy_from_user_nofault(char *dst, const void __user *unsafe_addr,
  *
  * Unlike strnlen_user, this can be used from IRQ handler etc. because
  * it disables pagefaults.
+ *
+ * This may be called from any context, including from tasks without an mm
+ * (e.g. kernel threads), which have no user memory to access. In that case,
+ * it fails without attempting the access, and without warning.
  */
 long strnlen_user_nofault(const void __user *unsafe_addr, long count)
 {
 	int ret;
 
+	/* No user memory without an mm, see copy_from_user_nofault(). */
+	if (!current->mm)
+		return 0;
+
 	pagefault_disable();
 	ret = strnlen_user(unsafe_addr, count);
 	pagefault_enable();
-- 
2.56.1.987.g2ec0ab4260-goog

