Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834328;
	b=4Je1JPh+s+RgGPkYoogb6+1SrGQ2/Ahq7iH5RNZ/nYVFIOb1vv+k4OLLJ7hE6AKcNnmh
	 njv81eUQ2SrRBe2nYDgI+5GIOiPGr8IggleehS0VQrbz32lYSRfGdbwA7sGghJOYL1RYL
	 eeHhV8I2v2jU6c7rMVGPi6IrWK7YjpZPIMFqFRjDPutTnJaPlaSSqxdJjDU6kqO6ifWcH
	 psjNcprYklT66nZkrOgw0OKqKttihiSS8VQCtVpRaxEZJwDaF2MWZhJehcFmYNMo4SAOz
	 cFwduzbswQRRcWpI7OrNBjtr92CCbVeYEFTIcQlsh5LJdEVOb/Asu7o1d51zQTTciKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
	b=ic+rFdhWX+SKGBWnfAW63oEmeafxxoiev4yGV1gef+hQYU9UH3G0H2Y+3Nyi96xZKGGS
	 6V+TY3vOB9JTWLoPNFJnZRLWFnCQe3Cl9f8txq6J591u0DNpSOdLOR/xajfl8LscHdbz7
	 43IIbMu0DGCUfToR6jOJa//A4ZzB/WRpOuFYEJnh28pfkp0inaQfG5ujBMUTaJsRdbVmZ
	 lcw8fKeNhJGAp4yZpvTiND+nGdVJKBrk3u7zc23aShTxpWc46vAL5Y/c0SEcX00wjkkr1
	 nMpQhyJg3JQicJg9bYvyORK+6/XzJZeSfy+29wZ3cZqpFw74wnUntH5ntpiJya/1WIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ow9AzVpH;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92B9606A699
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 16:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E92B9606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ow9AzVpH
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1405fb451so701469a12.3
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 08:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834327; x=1797439127; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
        b=ow9AzVpHxF2MsY8PuBHQeFRMQMS+h6dwHBNFeF+lI5ElMqgewSdl364NYUM5SVnGhb
         xVpCUzEU97RoBdcOBIOvZ+NU9sQdq2PjQCdHIV+MckcLdCxkgyTsRzugw5JU6R/GSzP3
         CVsUnFlLE5aKUkoTBPxSkqSwrt0uRjZNanUllynQTioqX8X93lP6Htj0HNGANqezoe42
         Xg/ZVUMgZQWJAA1LwMl1QxWboQfhMSiK6gF8EpuLu5DdKZrLAdbo3j7poPDqpWUrNWyw
         gB4mh6nheoeo4v/OVbuEqZU3VBHCsqBzHXKmStlg32v23QmlRMhThx9UeKkpsMqEpg3i
         rfhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834327; x=1797439127;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
        b=uPioVN9azf8FG9rD471SPUE4LzP4k+FHAlF+ANlcVYmFaU2GhuRabLWU9/ivmBZL0B
         vwNhPxBKiHIi9UBaQuf/9p3aENVEqtoutD4XepoHdFzBsuqhjBCeWR38JyBz7C5VXBI/
         8R8aVtJqSws7MO7VLT9pCxhAq+j2dtTVJ4tXVY8teuoI13GyfIWyda90Ddz7SPe7D0K8
         0fNrSL2H+f/2EpEFVnbPfPdnSXOJAsaJsfiNN9txbE0JAX955W/Uq5KCgoOy6EhcBZcg
         +xSWtyCX5ipZl/WARLnXajxKDOxoLtBnliI77AwvEpflUNoS+4fxCHiH0+7j7SzR69xH
         lmiA==
X-Forwarded-Encrypted: i=1; AL+hErFO1TwVh7K6fyX8fApq9dvzrxnTMtvD7Kq5SDex69TtILLGpMnHFgpcIOrdghLDEtjOrAtiiSjgNcqJsQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/3/fo4SshXyGDnQSAMkksBixAU1GIGU3XPaVBb6yU28LYqQB1X
	cdDfwW9NIUGWgqCdrKKMPjSzSo656JHb/7c7evnkHkTaE3UFmFuifIkzILuOOrrQ4LRMfwp6Jyt
	C2tysd3ikVX08l7tfp3x2dw==
X-Received: from pghv12.prod.google.com ([2002:a63:f20c:0:b0:ce1:5aba:2380])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:1527:b0:41d:7e9f:6d7e with SMTP id adf61e73a8af0-41d7e9f6eafmr461166637.88.1796834327126;
 Wed, 09 Dec 2026 08:38:47 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:28 +0000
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
Message-ID: <20261209163830.476066-9-jthoughton@google.com>
Subject: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses without
 an mm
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

Several generic user access paths don't go through the copy helpers
that the previous patch made check for a NULL current->mm. Add the
uaccess_without_mm() check to them as well, so that they warn and fail
without attempting the access:

 - strnlen_user().
 - check_zeroed_user().
 - The iov_iter user copy routines that call into architecture-specific
   helpers: copy_to_user_iter_mc() (copy_mc_to_user()),
   copy_from_user_iter_nocache() (copy_from_user_inatomic_nontemporal()),
   copy_from_user_iter_flushcache() (copy_from_user_flushcache()) and
   zero_to_user_iter() (clear_user()).

Like the previous patch, these are all paths that do a whole copy or
string operation, where the check's cost is negligible.

Only check for a NULL mm here rather than using uaccess_should_fail(),
so as not to start injecting failures in these paths.

Paths implemented entirely by architectures, e.g. get_user(),
put_user() and clear_user(), and direct users of user_access_begin() or
masked user access, are still not covered.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 lib/iov_iter.c     | 8 ++++++++
 lib/strnlen_user.c | 3 +++
 lib/usercopy.c     | 3 +++
 3 files changed, 14 insertions(+)

diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index 61055cce3f42..1738abf9a613 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -204,6 +204,8 @@ static __always_inline
 size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
 			    size_t len, void *from, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	if (access_ok(iter_to, len)) {
 		from += progress;
 		instrument_copy_to_user(iter_to, from, len);
@@ -277,6 +279,8 @@ static __always_inline
 size_t copy_from_user_iter_nocache(void __user *iter_from, size_t progress,
 				   size_t len, void *to, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return copy_from_user_inatomic_nontemporal(to + progress, iter_from, len);
 }
 
@@ -296,6 +300,8 @@ static __always_inline
 size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t progress,
 				      size_t len, void *to, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return copy_from_user_flushcache(to + progress, iter_from, len);
 }
 
@@ -451,6 +457,8 @@ static __always_inline
 size_t zero_to_user_iter(void __user *iter_to, size_t progress,
 			 size_t len, void *priv, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return clear_user(iter_to, len);
 }
 
diff --git a/lib/strnlen_user.c b/lib/strnlen_user.c
index 4a6574b67f82..45709798eb8f 100644
--- a/lib/strnlen_user.c
+++ b/lib/strnlen_user.c
@@ -96,6 +96,9 @@ long strnlen_user(const char __user *str, long count)
 	if (unlikely(count <= 0))
 		return 0;
 
+	if (uaccess_without_mm())
+		return 0;
+
 	if (can_do_masked_user_access()) {
 		long retval;
 
diff --git a/lib/usercopy.c b/lib/usercopy.c
index e2f0bf104a59..9146c729c47a 100644
--- a/lib/usercopy.c
+++ b/lib/usercopy.c
@@ -48,6 +48,9 @@ int check_zeroed_user(const void __user *from, size_t size)
 	if (unlikely(size == 0))
 		return 1;
 
+	if (uaccess_without_mm())
+		return -EFAULT;
+
 	from -= align;
 	size += align;
 
-- 
2.56.1.987.g2ec0ab4260-goog

