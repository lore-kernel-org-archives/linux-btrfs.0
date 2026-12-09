Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834318;
	b=OpbLxoXcbh3punWP2UdKFUmfd+dbsSp2W7nHGS/Rbn/J2q4LEzwjQyhbttVLagDGqgZn
	 zGJwsGrv28oMV9HCwgNfQPuCenliHaE+kSsCyAY+ed4SjRbyrNZARgCKtkF45QXvXV9oi
	 hAdk6dtVITgF3YxTNzBMfAf6rUDydbXe2/Illk9jr59VSPs3SyRtWFqPCq4rWPTKgr6Ol
	 a0it9b4zhYyop0mCw11YkIoVyGv3I41WIQkOr+0VcSrLcuIt7EQW0HQZiuD34jQGDM8oO
	 QsPpwYtALyStP/bY5wtoRz19QIUQmlx7EaIGxr4cpQ/KhoAO8VGchmBSUzrfOf7bXlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
	b=n0cnFqvfUAEebL/DQh6ibW21lyTIxtDJCLKqDyAXdXu7YloRVGOLxa8nLDsqNF9rWbLf
	 IiUHqYK50botFru7VbzpSX/9WXFtLfTa9fxWlfT0/GzXPFDLqmsSucXzQXzZxOppOS7hR
	 8Dm5PThO3TMjCsGcT3KDT6jWNd1Mub2NzFTB2oEuvgB7f+xVaIyn0LvTENaO490uVEBiO
	 Gh2ynQGGc9NkNjyr3RQGcm9wSg+nbSITAgJO4dSPmQwGw0j/RIyGg/G5qXQ7LGxILnT0T
	 VhdB7oQF3YW/JdXHuDzl8Ecn+X+2SnPfvQf8A68XhKBR+1Mnibe7I34V9KQLMBug/YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AQ60PeSB;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E95F60A2608
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 16:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E95F60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AQ60PeSB
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f045e399acso12424225ad.2
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 08:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834316; x=1797439116; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=AQ60PeSBBJ6/CvURdnV1aAJUu0avJkz+WAZjGmwrvt1Pbk+jCFcURnVKc+dRvhy4jV
         iEPhwMCkMKA2/sxpB9LWY/kBNZ3zPWi0rBjhJJPUeFoWk/xI0EnOhO12zFC4V3SLJFiC
         lLxieX2FYsnub2MxanQFyAwYZdL8yALl9WncnYvHFiFXlSeJBK0Zpxzcc9p8JvLqUsFF
         3PGcCaZLV+1QPH/v7hEbSj04MieLN6oLWlWcSC4q/ce3H9KTjwRIVag7guGSSa0jbI5f
         IpR7rY9n9LsJpTkDaUIPOzkDt4XzXSrpXcshQyCfSsst2FV2iVomnCWnVhLP9oMyi9qV
         gPCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834317; x=1797439117;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=VPQmt+NlVzmLTJ1fPacXKl8O1Z0YnFkgL5q6zbo4p+o+8Ql71VTuAcqx1KoV5WTp8X
         UOaQiK8HfV3mXuCgpB1TKfi9OGbl09ezwrLO2Waw2OeqV2pazrYq6I3vQjM39yr0GGki
         B6E2UDTHXT7wfdRiyueL952KbbmsytKNyDEoopDWGfAblsW58uCFvI/lCT1pum4Ew+5S
         9SrdH/CEgJ4PBa+DL3YYxd2mEQqYf0XmhJqqCg3rOl3qPxdoGAZR+IzpdoxCRHhXS/Fk
         Qdl0JTI41NTytR6s+A1ewOUJ9mw+26ljgOiiI5PVgzsO3OmQuxNLw/5gaheMF/uxxLS1
         XDjg==
X-Forwarded-Encrypted: i=1; AL+hErEP1t7P630yhttox2U1ZxA//FftvS7pcatTDQN2SWHUUx006eBx/oekqC+4H6RkgywInCKIC1NZcNGhjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzy3DSH9NJ7ZTj5mDdaW7dEjLCLNQFXGXeLo4VjFuGKg8x4wKd
	q+/9LQw0f/0x1C6gCcZI1riSJUriKpzNQd5uw6M5xgPBjRH0hewPxyH4G6F+POBJiUoLDdv65oa
	Kk8TZ+GaMRsXq502iKcU6Og==
X-Received: from plpp17.prod.google.com ([2002:a17:902:c711:b0:2f0:2f04:d740])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:c12:b0:2f0:d976:651d with SMTP id d9443c01a7336-2f42c42f50amr22729315ad.14.1796834316365;
 Wed, 09 Dec 2026 08:38:36 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:22 +0000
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
Message-ID: <20261209163830.476066-3-jthoughton@google.com>
Subject: [PATCH v3 2/9] btrfs: Don't copy encoded read data to user memory
 when canceled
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
	James Houghton <jthoughton@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

btrfs_uring_read_finished() copies the data of an io_uring encoded read
to the submitter's buffers with copy_page_to_iter(). It runs as io_uring
task work, but io_uring may also run it with tw.cancel set from other
contexts when the submitting task can't run it: from a kworker when the
submitting task has exited (io_tctx_fallback_work()), or from
io_cancel_local_task_work() when a DEFER_TASKRUN ring is torn down.

In a kworker, current->mm is NULL, and the copy does not reliably fail:
the user half of the address space belongs to whatever mm happens to be
lazily loaded, if any, so the data may be written into an unrelated
process.

Don't copy the data when the task work is canceled, and complete the
command with -ECANCELED.

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Cc: stable@vger.kernel.org
Reviewed-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 fs/btrfs/ioctl.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index ba239d0d1a6d..51ac911c8afd 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4633,6 +4633,16 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 		goto out;
 	}
 
+	/*
+	 * If the request is being canceled, e.g. because the submitting task
+	 * has exited, this may run from a kworker or in a different task, so
+	 * don't copy the data to the submitter's buffers.
+	 */
+	if (unlikely(tw.cancel)) {
+		ret = -ECANCELED;
+		goto out;
+	}
+
 	if (priv->compressed) {
 		index = 0;
 		page_offset = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

