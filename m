Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053244;
	b=QaVTQ+84bl3gYNROPgocjFUaG4VhmBcGaKcc6xLw/jYSu2oUZ0O/zblYpJKjO9C6i2qA
	 bY88pO0B66PfY4MX65t0kr9kWTH6ypPUVMEnhc4ZA3BZx52mCvSOF/6CBgQIK6iKs2kPj
	 raaUHlu4uZwoliwnjGou8ZVk4NyOBst7RlFW31oK3RUaVBfNyQvSO5cAiVlVlUw/F2LkA
	 s/zD1QLgUZhkrLA8ReNWVvkulWhZC8JWMz8u1ZuUq9l+OVNLQJCJS/WgIM9c19JvqFSjh
	 7sV+XU6nciFrxqZiP/g2qAVg6f26KDdkB9xPK4nTzANfxdg9aoQc1D4kLdD5qiR3e/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9vCO7EYLJff3cteb1p1IzrXR8mHU6CNNL8zcQCMp0bY=;
	b=nIpin+AxoOpoQUU22Yl5ZjbWDvvi07/LS3Szsw/uGotVkpUal4WJ1P+OyG4RLCAfFYn/
	 rpA52IPuRmuQZ/cn5Ccj1pSXy744xBduSDjU6751YmvFMr8zZz4wK53iApbsfQUKonfv/
	 ERbsTIoDnW5V7RPgrrEUMwCeA+BAPZ3kd1PAc/VGjjkIiMAH9WAIg3LI1xIwCDnXG4HSu
	 vNsP1xbKu+u3EQUd7EWkBFOUonI23FbxndMob5z12wmsmYXD8Qxww/wmgHY9m1KeN2YOo
	 jRMu3TffVLqmFmocD8o7lyFEcJTfamzmOvtJVOYUZuFe+7JicdbDywdz0Ibq90obvqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TivIpOLb;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E9F606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 19:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TivIpOLb
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-45e6091d8a1so1295799fac.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 11:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798053243; x=1798658043; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9vCO7EYLJff3cteb1p1IzrXR8mHU6CNNL8zcQCMp0bY=;
        b=TivIpOLbBao1bXhxZ6MrU+Tz87ZhTfm8Fr/AcJyktq8y8+9e9diPCn4XKF9Yh5Foo4
         j2GLRkj/USksp8T/Uru1C7xWdztflmnMVxXjV5tt509771Pzfjh/qZ37ZCTzS3IVJHrU
         WFx05cJLrvGqN7+yLmn0/zseULzdmYjKLhnHtbq892VUJvvpQxix1yJj9fmRm4w/law9
         sKBSvkAbcNOecYqKw0xpxQVNzUW1o9u/CHU2efq2BGoRO9bWz8u1cBCVZwO+1gEUdBvs
         BCrQCefol3PpQev/l1l+2OBChOViqOuR35E+EEufFMUBNntVw8oFuO/AFmt9qtGW/bk/
         pLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053243; x=1798658043;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9vCO7EYLJff3cteb1p1IzrXR8mHU6CNNL8zcQCMp0bY=;
        b=aUYcd1/IvXgFf7gWEZyLRtAIIqDtJHhIREdvieGNWeG/TADZBwbEXPQkGpk1ECCWRG
         TE0C2MLnKtswBppasCGm40s+lyl81faLb4tuZeEUyBukqMQ+1tENqjx7En+mtLJq8RYH
         ksIT/FGeaClMRAo3769NMGhYDlK9ZiaqD3UxrARYgRB30ElGCcojIPny/kHa0hbd/5WY
         FbPmK4r7WReDpTOnDx1cySfU0VKRDqIQaaj+6kdiXWLi9dP5jqZ2a7ykQ2yuOJOLIFBE
         2MDc8CITxdD6nkXaMyDbcBGAb7TT7eMWwbuci2w7XI7zLEGwQh/kFbixDa9nSrD26eYR
         VzUg==
X-Forwarded-Encrypted: i=1; AL+hErFwQvVJHyXK8EyVZ4p5xdoz/YawVzr5Ltxv9M35N+Z8QvL5KsZNP7fcnTvG/N0BLIfsJjzaFuFQFrgYMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGUdCBUns9HdOhecKHVpu9f5q5BSsRu+z8xwiC0Y9AlyHBfO0SN
	X7VUERREIHzGQAf39DTmsTWRw7x5rZy0kV2+g5w5eVeWEG9pi2+WuEUEUTEcN6bSgJ7t0u982BM
	+f2L99Y+3Dh/c6+6iLQ==
X-Received: from ila4-n1.prod.google.com ([2002:a05:6e02:5204:10b0:553:ce1:98a8])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c1aa:b0:580:4fb8:28f6 with SMTP id 5614622812f47-5899e5b717dmr6145336b6e.48.1798053242840;
 Wed, 23 Dec 2026 11:14:02 -0800 (PST)
Date: Wed, 23 Dec 2026 11:14:00 -0800
In-Reply-To: <7ca918e4-e0ae-4410-98eb-982a9c43a3bd@amd.com>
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
 <20261217170850.3003141-5-penghuang@google.com> <7ca918e4-e0ae-4410-98eb-982a9c43a3bd@amd.com>
Message-ID: <20261223191400.518457-1-penghuang@google.com>
Subject: Re: [RFC PATCH v3 4/6] sched: Apply rwsem holder boost to the fair
 load weight
From: Peng Huang <penghuang@google.com>
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, John Stultz <jstultz@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 23, 2026 at 05:18:54AM +0000, K Prateek Nayak wrote:
> Your scheme works well if all cgroups have equal weights and
> making the task more loaded will allow cgroups to grab larger
> proportions on local CPU but if you have skewed cgroup shares,
> you are still in a pickle right?
>
> Am I missing something?

Hi Prateek,

You're right, you didn't miss anything. When cgroup A has much lower
shares than B, boosting T0's task weight alone gets scaled down by
__calc_prop_weight(), so T0 still stays behind T1 on the root EEVDF
timeline.

I went with set_load_weight() in this RFC to stay within the holder's
cgroup share and keep PELT accounting consistent, and listed that
trade-off in the cover letter (RFC question #4 / known limits).

From the scheduler side, which direction do you think makes more sense
for skewed cgroup shares: keeping the boost bounded by cgroup shares
(and leaving cross-cgroup cases to Proxy Execution), or applying a
temporary floor directly on the flattened EEVDF weight in
reweight_eevdf() so a contended holder can bypass a low-share group
without disturbing PELT?

Thanks,
Peng
