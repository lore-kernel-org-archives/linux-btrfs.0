Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834321;
	b=mFGDU4pbCCkp4UtXiq4J79mfywO3FtNTu+11tskqU7w/7a5AuZsMJvFz8lE+ja4pWf1d
	 EywUpgqbHStBS5yP05w5l0hE61gEsxGcz1IgoCSacNt3CgwgckmihYVpFGd3aBKnsDP9S
	 EzbmtMVCDLq/89XVfCm29DnGoccovir6OUzgeuYk0AjC5BwKFsTYtED3Npiq9lp/KnNqX
	 MNXHOQe4LFxVWTp4TGdibjAsxmxAwKBZhrZgSdfFDdUA39AdHv1EEY3OjI8O68psz7oZ1
	 KAhyHkp4Q3eWj0VqzU/gmMucrUf9dOu1BoNVFwDFOc255iwzPCsvNugafo8GhjGs28A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=43LEyVg18GHYQJ3z/UMBXNShlOjwXHQWessTdRVt4Lw=;
	b=PQ4WfvWv3oqsPodCZxWtW1O8tJG2yUP3/uJkIrbs/m0Zt3iMBEA66EpnelfLpmZAJ+ks
	 VLaqs0LX6jZXhspg5dI1FSHIV4zZy+CcLZS4vGlVWZKa85+xXMCfYJBPJgf7lUuMKMui6
	 FylmqI+30pARgdE6euPtWxHGtJEhr6WCcoKcCWdOYgETC0RpSjPBuqgbWqqOWqN3xkFky
	 NTBz0kqMCTxInZQB+/cRaTgWttXUcSfWJRI/juvJWxcA8/VhqulxFLJxStIbqxhicr5Sc
	 XuI6nxKrCLM/rqSS5Wxr+Tl20mqiEbf4h2GuuMbCwTfEzrDM/dkVAlwbzslu/hKZHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z13TKt+C;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EB160A380E
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 16:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72EB160A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z13TKt+C
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce17e0975abso262186a12.3
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 08:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834320; x=1797439120; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43LEyVg18GHYQJ3z/UMBXNShlOjwXHQWessTdRVt4Lw=;
        b=Z13TKt+CsXTvAfgVX0bdiUs8j40HqGVITCoLVXRlGoRtvZkxiTJ8a91oUFBpxqMWpU
         fhJVqiP/buLy8Nh7K7W8GzceE0m7AuX5Et4L2S89ao6dHdx4WL9mqngqahmZMfZR6KLH
         oBqi3WrOT0bLf5LK6AZZY1Kisq/5nT7UFxSAaxZs0jK++SyEUu0aSURgVpi62SC/FPc0
         4HeO83Fcd4HqtaNStG9KRDcqxy3V+kD2m95vXuQnMaUPYTI5F6MBS4I4jt9qhol34pKI
         X+/eitj6Wii+MFmfd9qUW+J1070nPA3iembqviV741oCWlTpLoxln7cIpHLQplMcV/WR
         kzXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834320; x=1797439120;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43LEyVg18GHYQJ3z/UMBXNShlOjwXHQWessTdRVt4Lw=;
        b=2AR0Py42X7TxO7p3ZKWz9dbrBwR+XkKQWiyXAW4EX6tdbUHW6JfYHZw5br+vP0GzIS
         Xyyy6eeIoXbyfjflU/+J52OHYqqwjNJERKKYDjpZYZT8pwYNJw8PBDdytj8252cG33Mv
         5lPg2No2ptrrcXTtbE12j1wXhZRPrZbneppZVkgp9kOW8IC7na0mfbpS34IHyWc1gmhn
         YysaEzcQ/SYaEMOKJO4KaUvBtl3hpOX//lLij5tkJ+48ObA8fWlV93HTwb5jLK0wNOOo
         pO1Zy/lnzW+BovnEuAc3OLFj4IGx0ACAjZORF9E/l6ws/LM5L/ZnCpCk+KuIIHbFOH8g
         uVKQ==
X-Forwarded-Encrypted: i=1; AL+hErH0ftI6e6AMwmxfFTpqdpfqlNndMA8Omev3YGsDM5gCbib8dnOiv+xZZgfEHOLPkpR1OmMuR6jrjYQJ7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/wgkVUqNy4iIl308PkpuN3a2uNa8dmZiPyx88itDrYVOnuY1Ja
	YSfgywM/bR/jNDFuVKuPO9i5oUy9uV9EJZeJ2xwcC7E5fBfFK+y+l8/qyZAeKuN5aCf3gheKXTU
	k6iz5wHjarP8RhR2moJ3OCQ==
X-Received: from pgak4.prod.google.com ([2002:a05:6a02:6744:b0:ce1:6561:f5ea])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:a98:b0:3e2:6f6b:467f with SMTP id adf61e73a8af0-41c5b2dfc4fmr3776776637.33.1796834319551;
 Wed, 09 Dec 2026 08:38:39 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:24 +0000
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
Message-ID: <20261209163830.476066-5-jthoughton@google.com>
Subject: [PATCH v3 4/9] stacktrace: Don't unwind the user stack without an mm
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

stack_trace_save_user() only refuses to unwind the user stack of tasks
with PF_KTHREAD set. It used to check for !current->mm, but commit
7e8e6816c649 ("stacktrace: Use PF_KTHREAD to check for kernel threads")
switched to PF_KTHREAD, as kernel threads can temporarily use a user mm.
However, that doesn't cover all tasks without an mm:

 - A user task that has already gone through exit_mm(), e.g. when an
   event fires from exit_files(), exit_task_work() or the final context
   switch in do_exit().
 - PID 1 before it execs init, and usermode helper children before they
   exec, which are created with user_mode_thread() and don't have
   PF_KTHREAD set. E.g. booting with trace_options=userstacktrace and
   an event enabled with trace_event= unwinds PID 1's "user stack"
   during initcalls.

With the ftrace userstacktrace option enabled, the architecture
unwinders then read the user stack without an mm. That access does not
reliably fail: the user half of the address space belongs to whatever
mm happens to be lazily loaded, if any, so the unwinder may read
another task's memory.

Use is_user_task() instead, which also checks current->mm, as perf
already does for the same reason since commit 76ed27608f7d ("perf:
sched: Fix perf crash with new is_user_task() helper"). This also stops
unwinding the user stack of PF_USER_WORKER threads, which never run in
user space, matching perf.

Fixes: 7e8e6816c649 ("stacktrace: Use PF_KTHREAD to check for kernel threads")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/stacktrace.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/stacktrace.c b/kernel/stacktrace.c
index afb3c116da91..f96a5ec12f6c 100644
--- a/kernel/stacktrace.c
+++ b/kernel/stacktrace.c
@@ -228,8 +228,12 @@ unsigned int stack_trace_save_user(unsigned long *store, unsigned int size)
 		.size	= size,
 	};
 
-	/* Trace user stack if not a kernel thread */
-	if (current->flags & PF_KTHREAD)
+	/*
+	 * Trace user stack only if this is a user task that still has an mm,
+	 * i.e. not a kernel thread or user worker, and not a task that has
+	 * already gone through exit_mm().
+	 */
+	if (!is_user_task(current))
 		return 0;
 
 	arch_stack_walk_user(consume_entry, &c, task_pt_regs(current));
-- 
2.56.1.987.g2ec0ab4260-goog

