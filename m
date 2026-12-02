Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206192;
	b=YwbIi3vkL6jWy6G9jmaB+p1CMy931BTC5on5QiYa7JkSgrnSWGzeXJq1zru0GJOJbTSj
	 vgM9cFxoSw0VhcW6IA3c2HnGkuJEHpBGR3FIgInbuDYhgyuR08LwMnTvBBLKOGwAa3OYb
	 t2rpdTFeu0GTMsEhT+GNSUGsml1loI1By7D14SB+dKItycnDMXqDOqT5y/iCqHJm/6T+4
	 VtFjX3gRGdR7rnUdVsqhASCcAcvhNd/iMbqhRUMJbqRT/W7aYpKe2cUxcMfmpFviEqO4J
	 CRno9oj4IAWHkdhZmalsmrrv3W4Payf1SJ9X0nVl8pRzAbIihKMfWvI60q8EtJToG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206192;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=;
	b=uwHTkPcny4+scZALqA8qUbrGEp6YRVZzbB3PUsHKoeqZspzBd+Rt6Trr7d74YeMZs7/j
	 nqm3wTtqwaDwkkIR2hGncMW0jv+7linm2K2muxx6fk13053CyKGrceHYFWpl2R9MwQ3yQ
	 ne8TF5oytXNodY5oUP268eSODHGVGhR/BtPw2Q62chyvzNoMuyXJeuLJkXFdhoZVM/Rec
	 qmpk15wqyzEhV5WrZht6V1p6OlqKY7y3Pbrb+kQ86FiTg4sSTMHh24UqU248Ni+34iNhL
	 XmDSQeWgLPQFkRHumH0zL40rMMmx5bhoMsUTqMeIFkfQhywencLtjyeCbrTK8lityug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=q1AxVVe9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=4nrrLSb8;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F10606A337
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 10:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F10606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=q1AxVVe9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=4nrrLSb8
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 7CEFD13002AE
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 05:09:51 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:09:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796206164;
	 x=1796213364; bh=t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=; b=
	q1AxVVe96BD84yYWLhMuFzeq3owkCMXr9VcNlPHtZHCAyqjlQ+x5M0fm6fRkjHwG
	Lix+ByxabW96UhZub+PPSeOZDCwJXDLYHi8wBKXrSKk4ctyMlg9m0Dxfxra4GZwr
	xhc0J6h8VDS/tW+BblAWgiFT07abjsB3wiNjyzKBp9upOdzp5jMf7qagnLwYF4Kd
	rpyq76TOLsHi68Ea92N1+mMRfWW2CAnItuotyXXIQGW10xZO4faSaAiiHVfBlmSE
	gWhOjVW8xK1J6CC0oAwr5xK+pqSB1WcQQc7gWS+FK2w6qWTJhqIijAXYEhjOtGsg
	rmj4UkRBPUaymqrgWG6LAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796206164; x=
	1796213364; bh=t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=; b=4
	nrrLSb8YG6DOj91NwQRvbBSTCNAEjFwliNjgMIhE1RcL2Yjxm/yZKyi2eeGLMOBu
	JiL8fTZBmrvO4WSd7VCl0u+/y0DhI3hOOykGbhR4gDE2w/+Vd15+9HW2SLfvyVy/
	hAtSzzDiCFSvOUP4A+lwTkTg7fHkdd0sMpmsMZ0aXNSx41o3getsOdMPGlyBymi2
	DpJEdu2U1OBsG2q30mKnao1Gj8NBnOO1wgWS57DiBvS96r2P3QsirsWTs8fK4eXz
	dYNhryAftlzyD/ti6X07/se9WKSvZrpNcp/vcgPxJpfKa54CuXBcx2gA5bbX7Sr2
	fCStjXvOpSQmlGgiN5Hxg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206164; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:r9cUHPmN/ASdztdge9D7av0SNpLAHx0tgv9VyWMNDdkRbjQ
	nmL2DKBqJlfz4RDp3KSDcuzgXZEups9B3rjLcQRnwQNBvnBBrLdtUcp/J6xj01QX
	aSptK+7dq7AUYCpXnMcE4eAaw/FH8g+lXoaWA8ENmx45xkqfeTUEWU+RTvqHGOjm
	yUdOvip1o+UuG2V6npkVd2MrSAqfbVPJ/nPitTJGZOGFwUfj7T8804LHZALsrz6I
	oEiuw9m4rFux6jGpxVHq3RIHejD+npyWBHxj5p8AlkaWFZ5ydiHRGzXHdIQqKl/C
	bGeV+D+bR2MGJmr4//uMLvYDMWVTBufI/Z9JSEw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vHFkDsyOR2Dtyx900QW1K+N2WwfYHNQGAPKqmUM67Yc=:t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=;
X-ME-Sender: <xms:SO4Pa7VNBXoIw9BUtqO74Ani-Mapn3q_CNxy_ocbsmI8SleuMPTjRA>
    <xme:SO4Pa-aHfSxYwWCaCyValD9kkqVuGPcCy21XypWdP315y52zCaMS22ga2N6yZSMOf
    Dth2zyF2YwtTsfyY-BbbcOi_1y2OUKasee6Y3BgbhBngJeLv3rziSg>
X-ME-Proxy-Cause: dmFkZTEBPRQlQj8/NcTyATefviJLK1BJYUecF+iRjD1BWu8/0UZg+n1onK3kCGwZcErm6V
    1MshAAKDexuFfSER3N8v6phyiKEJEb3JtSfLGS5Dq6YewMmj3ci7wOm8Ji+Cao6/qgJLBS
    XCcIKR3rS2chL3oVS2BwXhxGpEJWOCx4MAW/xeh1KtHBGi9VPDTk0lpHy3Jlcqxckt51HQ
    7O9rPgot8ZXNkAdZxVFr+Ojg8pcNJq0994N7RJaCnYgytSTAbVw/Ua3mBaKZLfccS9CZK4
    2BQb0eewh3dZVaU2kNMIqg5B1DOp6oXqbuQb9hcOTuOZiclMkamF+7IVR40Hw7axHTx6Yh
    kSaWohfyTYvBt8dKOg9g1UcUR7JrjcZJ9ZWHRQKkufFanv6XvCs2cb5PCcgQxKbQLPNQq4
    6zbu0OJgjUbZdx2Nd4FHeWPn+AYw6kX3yebJdDgkdSgiOHfDhaU+s9MLDitZvveEfNB/1Q
    bWBwf7kEfZqESE3+zKcrfBArBqeBF6xxqvHcswKTP4+bVwvZbURcya3ojLQ6Vswg2VVgc0
    wlbEccwifvaO/RWLoC/mMJd9ydcxitIAixkJXxlRS4DCiayvjB5NiyWgpwjNBSWrR5gESK
    RUWiGrtBefe19Y3PsaCJDSKoUUT9jO6LYFpRSGcDkqslKl1hWaOnVasrWC1g
X-ME-Proxy: <xmx:T-4PayCBvbBOgKUBLGgLrBnaaZxVKDVOiMJWffOZXxE3fcWZhha-yg>
    <xmx:T-4Pa6zqpiO6Bk6YCg7aDm2QzXKZahcyxQBy2YaUeYah8jx0CbFtFg>
    <xmx:T-4Pa-tqQUI0AYbA-v7PJY9RnkcFp3sUv-yH2lf1wf5mFw8PQA2vDQ>
    <xmx:T-4Pax_SIuSgF46nD9sYV3yv_5MuGjYtRc9q_07glYW9DVYopOuc0g>
    <xmx:VO4Pax-S1TkaV7sbXIjqzrG_2tEuVlhaO1M4IVpe65kpoDDST74L1vZH>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 2634E32A0099; Wed,  2 Dec 2026 05:09:12 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AmQDFjAsjG6s
Date: Wed, 02 Dec 2026 11:08:41 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Houghton" <jthoughton@google.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Sean Christopherson" <seanjc@google.com>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>,
 "Jens Axboe" <axboe@kernel.dk>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Chris Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>,
 "Dinh Nguyen" <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 "David Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <e7760992-dafb-47f6-8220-dea42bd7157c@app.fastmail.com>
In-Reply-To: <20261202023920.595207-4-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-4-jthoughton@google.com>
Subject: Re: [PATCH v2 03/12] bpf: Fail sleepable user copy helpers when current->mm is
 NULL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 2, 2026, at 03:39, James Houghton wrote:
> Sleepable BPF programs can run on behalf of a kernel thread, or of a
> task that has already gone through exit_mm(). For example, bpf_wq
> callbacks always run from a kworker, bpf_task_work callbacks queued late
> enough run from exit_task_work(), lsm.s programs may be attached to
> hooks reached from kernel threads or from exit_task_work() (e.g.
> bpf_lsm_inode_free_security() when the final __fput() of an unlinked
> file runs from delayed_fput() or from exit_task_work(), or
> bpf_lsm_bprm_check_security() during a usermode helper's
> kernel_execve()), and fentry.s programs may be attached to
> error-injectable functions called from kernel threads (e.g.
> btrfs_should_cancel_balance() from the btrfs-balance kthread).
>
> In such contexts, bpf_copy_from_user(), bpf_copy_from_user_str() and
> bpf_copy_from_user{,_str}_dynptr() (when reading from the current task)
> call copy_from_user() or strncpy_from_user() without an mm. That access
> does not reliably fail: the user half of the address space belongs to
> whatever mm happens to be lazily loaded, if any, so the program may read
> another task's memory.
>
> As there is no user memory to read from in this case, fail with -EFAULT
> without attempting the access.
>
> Fixes: 07be4c4a3e7a ("bpf: Add bpf_copy_from_user() helper.")
> Fixes: 65ab5ac4df01 ("bpf: Add bpf_copy_from_user_str kfunc")
> Fixes: a498ee7576de ("bpf: Implement dynptr copy kfuncs")
> Signed-off-by: James Houghton <jthoughton@google.com>

Reviewed-by: Arnd Bergmann <arnd@arndb.de>
