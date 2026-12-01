Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146896;
	b=3mfsIy0YbM4PyAzm74ZJkohrwjCLsAU7HW2Vu6OQDshLMIUPZwNpnbif9JxSYa6SU4Oj
	 GFA/hlhW2/Rt1DfQeOaPClYV5xnQSYJlfDFSvQufkoM0MQbm3zk04vOlPMHIA5BTsPzpH
	 +A9+d8XqAtKiJwItmMLpkp44exMA0x0W+j3+MNFqlUZk0jwmoOhcEey8sOot0yRwMSYNH
	 9FqOr5xyo9PRbCpgEB5vtJyRJ8uBidavMEGzYH19cA7mExZ0Zhimbnv9+9lLH/VEF0tQc
	 e/TCjnxVOlzK47GfyRvNaLPMxLHzS6Ou2MDbWpA5pwPDJnwMRC3sUKYDcBBcZZb+5NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5kPfKEdHQ/ebffkcSc66mOsEcL5VkEJR0KAlu68t4Qc=;
	b=FtrEW9HZY0tUFYKuQk+SCju0V1HKcWaD+r+k6YCk7IdgDlifX8YJxgOSvCyuUIEC+ivF
	 98X/4ogTZ9zRb8Dvis+nRtTndcD1qozutXrwppa2sqboAJkLcn+8BWvMziRUp8ELAWTdi
	 MolNlRwH0QGJiQ2AKMlvtgzHCnIOnqfhwrIHvqkIChW8pj4yBHa4nJuUJVlYcpZaW/g5+
	 ta2Q1yq4GYvNfUBMu8aZbvwqUDyWlDATA0pkh7BVg68Xe1Cm2gtwIyRnYqkX2GgQcX7aK
	 0dij56Pt1NEUyR3SPn8SKabNqyKNV5ZHJ47zx5bNTmbGFoMaQ2qG41+OSkyotJVp2WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DF1606A327
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 17:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DF1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so17532807eec.1
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 09:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146886; x=1796751686; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5kPfKEdHQ/ebffkcSc66mOsEcL5VkEJR0KAlu68t4Qc=;
        b=ZI4PjD3s5pU1n7ZU/2AMPyys36Fu3PnJPjgVrawu/hekGATmanoqkUSdo1zrGAv42N
         aLJx5tdMNw27vwhYrPYxPaf24cT3wO83x4uON3gTrkZZjBesG+bi5x9lz8CWE4YCBSXo
         makjPPAd+27wLaOZjZZla/RCekDQ95snJxxVDVJUHGWr3IuYJObc4I5uABQuB3JEwjsU
         2BHtPM7xqE2Zk0txOaL+7FlYE8jFiQLYsT5uZ7vB8Kf9YaZa4xh1F784ml6u5IGnLvHX
         GKVihQLhN4wweWNaT9Yx8EVJm8M3+Xwg6JWjFq5UaXA8HBDFkLgtqgkJKe9GWEiBtffg
         4BSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146886; x=1796751686;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kPfKEdHQ/ebffkcSc66mOsEcL5VkEJR0KAlu68t4Qc=;
        b=mOKR8AEX0YbLOTP6DxG7EaYRRET20H7EAu6EIczA7BQuJeZOp4YubRF7EzefMQgLnA
         5OxSN4IwiUDt5UoFN8M5TXdi0y7NEh5bABPDj4+TxhC757mXfyp+SWrftqHwqCy3EoWh
         LYY6GBa1dcvXe1UeK1Q2901saGNoBCuRanJwj+NdIdBUjM+/7e9MMAF+0yoJGhLrI1ek
         /k8Qy4J809ZDU3p5P2T7f3nEDQSFhUF78j97dY2ZlfZy3LZ+/eNUBw2VxhldYnb53+Ae
         su51xCGSgndwD0cE25HrX2QaaNR43c6ftX5ObnlwBuJ90C/JmQfCeSjrTRWfBQ26nYah
         n2/w==
X-Forwarded-Encrypted: i=1; AL+hErFMB6aPlqvZ1rCdsw3pBiK35k2N6QIcHt5cKnpLV4k0RztnOKgjnGPOVmV1FYYYMNJzcd5f2G7E2E+anQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/hYJ4kTW/HlY/wBcGbfXfIY3X2uj5o/O/+lq+Je7D26IBN29kp
	LS7iR4kNGZau0ofrzHZUluupd1Ut3CqJX18RX9K/M/Ufz5NhgzoGuPVnE/ATqmbVul2jdnHBeOR
	H3MSNFvOEyDSmrJjZ8w==
X-Received: from dycnn7.prod.google.com ([2002:a05:7301:1407:b0:384:71f1:1227])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:e0c8:b0:386:c724:cc68 with SMTP id 5a478bee46e88-386c724ceb2mr21012091eec.2.1796146885128;
 Tue, 01 Dec 2026 09:41:25 -0800 (PST)
Date: Tue,  1 Dec 2026 09:41:24 -0800
In-Reply-To: <aw6IE7NugiMw2-ws@infradead.org>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com>
 <20261201062738.1047159-3-penghuang@google.com> <aw6IE7NugiMw2-ws@infradead.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201174124.3578350-1-penghuang@google.com>
Subject: Re: [RFC PATCH v2 2/6] btrfs: untrack i_rwsem before io_uring encoded
 read completion
From: Peng Huang <penghuang@google.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Waiman Long <longman@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026 at 12:40:51AM -0800, Christoph Hellwig wrote:
> I only see patch 2 on the btrfs list, so something got really messed up
> in your patch sending.

Sorry, I used per-patch --cc-cmd so linux-btrfs only got patch 2.
The full series is here:
https://lore.kernel.org/all/20261201062738.1047159-1-penghuang@google.com/

I'll Cc the cover letter to linux-btrfs next time.

> But we need a better interface for that, something like a disown just
> before returning to userspace or the caller, and a "take ownership"
> called as early as possible from the completion callback.  Let's build
> such a proper highlevel interface and make it all the right things
> instead of encoding implementation details all over the tree.

Good point.  btrfs_uring_read_extent() and btrfs_uring_read_finished()
already call btrfs_lockdep_inode_release() / acquire() for this handoff,
so replacing both that and rwsem_boost_untrack() with a proper pair on
rw_semaphore makes much more sense.

One small thing: we'd want to disown before submitting the async read
(and re-own on error) since completion can unlock i_rwsem right away.

Do you or the locking folks have a preferred name, like
rwsem_disown_read() / rwsem_own_read()?

Thanks,
Peng
