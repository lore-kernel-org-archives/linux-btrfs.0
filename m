Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216583;
	b=js6h3iniNMHLV1EkSf50tdcBJN1Db2RuPgO/EllE7+bVniieyQh1w5slIooKJ13Uh0W9
	 wXtoH4YvJ1DNt+QR2IZnXA5MKIn/kEEb9q0g5oi5EogMpCx1BbAeWpNMILG6Uyh7/rs7I
	 tYYKACP6mo4FZC3E7caw9SOiUbxtF8APS8OaPkKe2797jALK1C6qRSwJsEFUAZ10AW+sv
	 zCQs4rVO4FcO6RXYNaND8naIeBNy2lk1F67dI2bK4praf56ZW0gtsoiFLhF8p3l+Ye/6l
	 1UnCPodHCMQFKotqcLN+W7zWXCupEnXCSLag3GWAsz6CYsHptMmoJS5v2yJTlOQsnsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216583;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=9/IJK9IQi2sMfSUf13p3tXoXfvY7TZQPpcMg/xNGjpI=;
	b=db20wMadDyLnDWcjHPJxN/s765NvJHs30o4J7M7tQXqqDglEGyJMZ9IsVssqilS/rFO4
	 UwN+PIa0xxkxbuNFexUVgeI8FhNfEBvDKOY9cI/K5kX/YhZPUc9ddHWlxVHu2azhEMkjz
	 CC758ZJ7fQ8pXBoCft9UMpw4Y06IMKJf8OHdovOxuaxqrrhBCvKyIxNUtxz6N8YijY8Xg
	 1NYP16fcXVUShdwBJhhsyKnhYtA1ml4Drnr18jbbpLwMnAqdfX49fGS3xkddoaSfBKVw6
	 OaN5P4+540mkWEUNaHYfUifAXKKUZYTn3ZxLCBtR2Xv4SklWQLq9P0Nyc6gfqlAqJaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=DrxqxdiZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v+AKyt3R;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA05606A32C
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 13:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA05606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=DrxqxdiZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v+AKyt3R
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 8E3D313800B9
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 08:03:02 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 08:03:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796216560;
	 x=1796223760; bh=9/IJK9IQi2sMfSUf13p3tXoXfvY7TZQPpcMg/xNGjpI=; b=
	DrxqxdiZnilK1FP0mAQBHZGKlgYgweqhQn6Ra/EefmZxyRdArW4QkTEbamBg6VKD
	UtKUn32ryP2c8JW8aZtEYv/VdjV0SZ2X7ysG8XbFnwyIOSUg1CQ/w/fvqIXvlKDG
	SxNmS50JoRWOmTc/X//xoevjUB0s+nlmsMd8EBVUS1BRh7DksT34MRR+sR8KhFAB
	OjcHs8qgMA8THVpwe5nY+o96LvV9z32NI2onpe+/CCozsXlIrzH5zGisnPtDFwCh
	eH3mQBlE//9h6m0q/tnaGtMJ/m69FOmFjaRWjBd3BRaIFACoegSO0SDTggG8o9H/
	8IHZE6xUDIFy7Gsj94HQvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796216560; x=
	1796223760; bh=9/IJK9IQi2sMfSUf13p3tXoXfvY7TZQPpcMg/xNGjpI=; b=v
	+AKyt3RqZPc+f+5l2d4pjV+aiH5hBMHhgmPLtvu231uKIOHg4slOcTNeTkH9FIu8
	b+SM3tmSZnpKt3Ep4BCRxeOoODYdKOL/tz9dfxdAtWB5+Vf1bX7l/CiLvUfNXpjn
	6CVnIUNoMF6OiDEBT8e+6roCpXtg5hzfzUhlRQSN/239TXxOPcpk1f1v0951Vq5Y
	/1KyFZOfUXRjmLvjWYgFnXaN1zupWJJaGu6wBScy79FUMbr9VBooh3uS6rWDbXvE
	4il1mf+aAX8Y4mYXBZyGZj6GsafK+5rw104ilcXA11vszsgm95fz3l4s1tZH/r72
	8gNC/6AOUKArre/K/t3OQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796216560; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:FfXXWTt+TrBlg/Xe0RZBQbCB/S2loYAQSk9eSlWvh1Oui3A
	d72sfs2tD9a/chR6jLiZWxsUIByWKFrJ2LejRhmINhKLRIiqsF+1Crf1cINHXEog
	MttrSkgw1rFerKnVbmV+/ZzY9Nosebvsy2JqIZ6F2b/5stccJrzf7gRMxLhYRk1E
	Q/Fygkp+IVFHYY4UtM5kEqoZRIksd3MuypAgQWjxFMN3QYenq8JdQ0elD9YgIUU2
	wmTm10Kn0K+FD8q+nwwWt4hYxoDD70M3wp0wSjtL4zkgkQXkcoI3bfGST9G04TWM
	EaKffL9R1sI2h8/+/GERFmFHxCbuk11ed0CVOrQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jCLoQLoV5MS6Nd4eYahFuc7OtU+ezT8n0HGoIeKAnIw=:m9RlZYhnmQfg6KfBh7/KkP96RGAP/CmkWNXlaOZ6EjA=;
X-ME-Sender: <xms:4xYQayNbckU3AVmBOglDa_82Eq22SZBgsMIktwfVXxPK-32hd8-X2A>
    <xme:4xYQa7wTZYniiV4ke37p6zgE9rzCCsZQhwJR-jE2N8Mo_DIEn1XjPc8dWVPonR0p1
    DKJpRT-JOWxCnU-QvmcqeYpuh2wdLrbsOtnD33U0XYG2F4NEZTPxsQH>
X-ME-Proxy-Cause: dmFkZTE6rcEl3VN3Sh7oFHz0l8U3C7nldpd1EAl+fQ3vs0OZn7tKs5ADtsxPCtsJrlFXh/
    uu4YQR2I3vxboxosuASTQ5Sug04uc+2lxedqCMkivctIYEPbBQaP26vEeqyM3Tic5/XG0t
    ouS5XAsMwdK/36nUgnpCVKwcfmNhcBndwdjFB/9WDLI04KjTn1C5fo/m/I9u921w2phGpv
    4IYJcttnPR6X27UrGVFlwU9gyhiAAy0bjZZhwNdydjt3Dt/NuP5r23oTuTxVEPUP4yo/Y0
    EMUKs1HTGxa4ucSaOoliX52Bn2+q/+1j9X4wSO/slHZZAcIuDbBI1qf3Mn43KrbFZvL+BS
    AuYKT1xYeDoFrMDVNnRqvSLu8z420/g+DCcKHTWtqeJ8vJqmJdGZrD8D9Q94KYIJLnJEYN
    N9J2CaSsqygg6dqBCzk66T+Y9dmV2J6iGuuoICYDKvJvxho0VCw+Z2hcfV835Icm0iHH7Q
    bmXRbPcd11OhX0HoNR8Res4r37BCLXX0Xx8cDNjskSu6iR1afQp0Gdz3zZZZMKH+PgAdzE
    gvrOxzVydVfhPtEPeYV/z22CVU7DwvQzJ0a4DZr5OqRGh6VuEkyrKMboOb6B15Y4HKPQno
    EstLGJbYQf/WDvXdj6WHU+tvcfaejaoC+SLCWs7nBeB0vE32kiqXBn88An8A
X-ME-Proxy: <xmx:6RYQa74YB1TC9NXATHassoP3YYdLIqfwjnqCQUWulOX8aqlvAiBpiA>
    <xmx:6RYQa_Js3JFpdskpGlRWBgeXH81_r1oa7gL2hmpo8j2WwyHOrsKQEg>
    <xmx:6RYQa7nGnA65yvnoVQ3P8TCoEsDNJvXNrhaF9wuNXEGCM6MxnU89tA>
    <xmx:6RYQa9X8a0EtcfSq7_zzHC3ypStKPYXixrH2xoqvLRDeq7K2os4mvg>
    <xmx:8BYQa4pLYL7V_axr4ux7uPhIWYaPTYAOpHt51ncqIaerSt0lLAYxmYQc>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E664732A0099; Wed,  2 Dec 2026 08:02:26 -0500 (EST)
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
X-ThreadId: Aosl1Dtb0UaR
Date: Wed, 02 Dec 2026 14:01:46 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>,
 "James Houghton" <jthoughton@google.com>,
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
 "David Sterba" <dsterba@suse.com>, "Daniel Borkmann" <daniel@iogearbox.net>,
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
Message-Id: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-7-jthoughton@google.com>
 <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in tracing
 helpers
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
>> +	/*
>> +	 * Tracing programs may run in any context, including kernel threads
>> +	 * and exiting tasks, which have no user memory to read. That's not a
>> +	 * kernel bug, so fail before the user copy helpers warn about it.
>> +	 */
>> +	if (unlikely(!current->mm))
>> +		ret = -EFAULT;
>> +	else
>> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);
>
> The nofault helpers exist for callers that run in any context.
> v1 had the check inside the helpers. That was the right place.
> Nack to v2.

Looking through it all again, I agree with this now, as it simplifies
the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
silently fail on !current->mm, a couple of patches in this series
are no longer needed, and James has checked the remaining users
for correctness.

     Arnd
