Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053246;
	b=Ns5VTyYcDmYbq6enI2by6+MNWrWEc2/X2jBMmldNAy97Fq7q3Zxzk7sT52qnhJ6CKvEM
	 oDAGpQ3aijOjK47MavtQI3MhKiOImMafZ9ewSFoFB88YJu41QxSQk/grc0d/cvsp09mUd
	 l+Tb9g6FZKiOKf0fBnzmCpdOaESteGN6H/mD8Lpir1qGe2/hcFtQySLP37Ys55dVez/o2
	 DYRKCFdY2wnxQmKScr8Wl7IOn4pMTPFzDCIHZItaKMK2Tb1n6R8h0TDoDX4wiIjrZSKoZ
	 SyKpRZF+2mIFRcPbTZE6zce2f52SpWSSE8mL0kAPZyk+zV4Y1YcytSls5prMZljLjMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
	b=bF1YPVX7Ih0HcOLd6MWLNuoxxXAWsTBoF93tzjR8p1cChq54ah1OyRy77A886EkQF8S0
	 IjX4IMMp0wpDQycqIKqCqjI0qqooXAoY3wsdrVACFrFDO+xP66i5wyxQLE4ArekmAPqzl
	 fajV2EQGWKSNDsZ2u5dgpBa+FJkp49VoV46MXQZN8mT6NG+9JLvj46Vv6g4odTgqyVqzZ
	 Qez0tl04rMDKT+cQaU9I0uRY1B6Ct3YYZz8xHo0LEBwQ9OMvMqEPDo7yGuR44zHOc55Xi
	 oSm+SG3s6UgtBEnXAvKBD1z58fn40UnLsZzAOZ7awHSvO4ztfMsfqKJ4EE1eiRyfnww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M8RrPInX;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09222606A33A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 19:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09222606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M8RrPInX
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso2917143eec.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 11:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798053245; x=1798658045; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
        b=M8RrPInX4Z5eZzMCZBko1xjq15V5PD7GGKG1gyLS+rjGKMLY87AjLjBbl9JzmGIf62
         X13rGqzJIZ7WG1dAUkmYfF9x5um8e2IV2reONALk/vIvX6+OqM/pOA06ADDhXQnWCoDq
         JXc56DigSXYHKNkkkgZymoPEEvwMwHdvzSiEbxs2F4L615ozQumtBhWMJfR1VhF1ByuV
         aqQ6brxMZYkW6Rzdn1WXglJSdw3H9K6oKxaKsD1Tw2LMkI4O4y6hLvMRI8Jv0rPJohHa
         pSPvNMOb8jWwRfQ+JY5e7W0xKJJ+6R+pPN9ebfhCJc4bBeXgv9sgPFGK21qvCMMroQjn
         YxPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053245; x=1798658045;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
        b=WH6tdtLLnPR2AxVuYISJF5EYGSmAszkLj2SU+hpjOBUmhI+2vyMcG/RF7ldNas3MHv
         HL/uFGjcgOCjS0ppTKdPmwq8Z/J8mydV6lYwxlupHLX9iDSwtmD0LeY3k5S+TYHlXsqy
         Qmg1VVcOoL1Aen4/9iETiWG4Tepw6Dyphsy5WkVReV+N6TMJPhgtTyZ9oGhAbGz3oCYU
         uTBAAwiECzIVDNJw+NZdZwCiS5BaPKgusgTp96eUeiwb3CDlWOehCzbp1FhEaOffyZhK
         te5vXUaoJuFjguSJNn3IKh82slHSIWhia9pWftQvNpPAO77SN08QENuk3HSRvDNj+rZq
         tHWQ==
X-Forwarded-Encrypted: i=1; AL+hErFOn2k/fbjtYTuo/XMug00iczU0bt6O+yUr3qxfgiwBWOP1igUd5EzNsmdij62M9vbZDqZOa2aUZTGFvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEyc/7oe8r3OpUyQIvnScDLk0WQPisrED93NT9bFKZ4ZvQAqPhk
	o9IdTC/4PC32aLNn4OVJWACZ6S5r0X7eOAUPW0nO9okKbmtb2xIFzI9ETuVIDIxv5DgNGwEVfc4
	jcn6iiFe5v2GDvyerhA==
X-Received: from dyrv48.prod.google.com ([2002:a05:7300:8ab0:b0:38a:dca6:1ac6])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2211:10b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38b27915680mr5746441eec.23.1798053244745;
 Wed, 23 Dec 2026 11:14:04 -0800 (PST)
Date: Wed, 23 Dec 2026 11:14:04 -0800
In-Reply-To: <ayi7wEk7gUHQGZx7@infradead.org>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com> <ayi7wEk7gUHQGZx7@infradead.org>
Message-ID: <20261223191404.518457-2-penghuang@google.com>
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-btrfs@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 20, 2026 at 09:40:16PM -0800, Christoph Hellwig wrote:
> The disown/own API looks good, but it probably should be split into
> a separate prep patch, with conversions to it right after.
>
> And from grepping for rwsem_acquire_read there seems to be a few
> other candidates.

Hi Christoph,

Sounds good, I'll split rwsem_disown_read()/rwsem_own_read() into a
standalone prep patch with the conversions right after it in v4.

I checked the other rwsem_acquire_read() and rwsem_release() callers in
the tree: the rwsem_acquire_read() sites are all on synthetic lockdep
maps or non-rw_semaphore locks (blk-core, tty_ldsem, jbd2, kernfs,
ocfs2, percpu-rwsem, zsmalloc), while rwsem_release() turns up one more
real rw_semaphore user in kernel/bpf/mmap_unlock_work.h (which defers
mmap_read_unlock_non_owner() to irq_work). Converting that one to
rwsem_disown_read() as well will also let me drop the irqs_disabled()
check on the trylock path.

Thanks,
Peng
