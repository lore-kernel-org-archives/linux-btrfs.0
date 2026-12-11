Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024392;
	b=iOqsCTc72xknGnUqspzedcYmnGlwlf6FXQAgO2OHUTMWwXLvXD9RuB6R3+XLmGb/f9WQ
	 Vi5YwPhRH3IsPtlGMwR53crtEDBJBMF32svFCRnFFo1iFClhdFD1pof67LFi+7alpbDm+
	 4q3oQLmay41i0hVsxuTjmj4Oa8ylGfwomTeKl/GXr2qaBNjwAXomFDyy3J5DkGVnNqv+d
	 9Y7Bpj1G8zdaEvvnmECwTcpKpnE8twc5dLyfE0WemnvQ7tsIHB0DLbcjTw9tXMLoKeFKh
	 L93dGhCK/OCKmjEHzf2BJUYxky6rMUJjKlRRsjb2JsaaOzMQMhawz/Bzd71WeilOhnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024392;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ZOwI3JEmURQ+rb7Mfy/kuj+ig7hB9yf40taIrFuJHXI=;
	b=KH1vw25VHy3TkRvwM1Rs9/YBBZ5+XcDAdP8XA4fNkU25MN4YF/i1LjpLpOtiDSHc5yvk
	 LT2HlGkRSgag4ZktS570zV2CAxXUvGqqAkXSfCoPop3/M8wVIG2U7GuoT+rXGoL4ZFXrh
	 Y15g281yu8x5yE96Cz+K3kbBiztlDF2MI9IadZg84wj921hXSljfjGDLNISOKQX6S43Md
	 /WBFt03g9O7DFCwUS3LOziCtMfIsE6HrovUCGfiOuVxhsZFPNXCbXcl7vagvoBgZJItGv
	 k1xRC6PvjNm/0m8XVwbvxoWJlNhqEpExUgVsholZjuXZ8btwBrQrW9k3qAS2UZbm/rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=MDKzwnsk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3TNQ2nPM;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C980B606A331
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 21:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C980B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=MDKzwnsk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3TNQ2nPM
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 05B80EC03E5
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 16:26:30 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 16:26:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797024376;
	 x=1797110776; bh=ZOwI3JEmURQ+rb7Mfy/kuj+ig7hB9yf40taIrFuJHXI=; b=
	MDKzwnsk9tUsXPzxYG66MMTn31IdjE0l4AZ6EXXom+bxD5uQTv3wQrbzscSMTbNH
	M5as+hWSOiRnam7rN3zuTQWqajlFTMtJ9OIV49OGRtNzqiB24DN1WZF0JUUGitBa
	TzJqFuvTgGTUFg6aAlzQ/ghAdzrXua336hOvqR4b5xifMkrFkn5cHM3iecyQhXKX
	nyY/Bv0wEMUmwnXmA/sqY6ovpvXatsW2RwI2wbOr3R70Fkcydy29KPuhNjsGxaX0
	BMrz0Rmw0qpZaVf5Pc/SYHCPR/r7FqO8py+3wfYmNxq3sVbVSnRCDpyl1xzmr3bs
	KxErZhDflwUmSPCQsCfVGA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797024376; x=
	1797110776; bh=ZOwI3JEmURQ+rb7Mfy/kuj+ig7hB9yf40taIrFuJHXI=; b=3
	TNQ2nPMqFHxLgblPkbW1k/MHOs+SD85II4KQP29ePXWxYKU9UDKdRHw9bj3fyVc4
	x3YVXrGJE4pPgvWjd4gbQEgY0kBC4Z3rim5LIuUf7wwidd7o41rH9T5hHU/JB6+J
	aZmqzsHxRCJpdTtfFOhBeiu+OoKWxa5EXNh9IOuXgJF0+2Vn/n7LTa6QSpXmsBwM
	pP8SCpuMevLrE+11WIcSh9W4ZSPG9uLsKnVp85F1iOm8VoVtrkHOhPLdfa0pCIZK
	cBYQeyPE4lqXTg0mfadrHThDSGUt5CbgG+eOuypswdqFhfl5r3qQ1X1elIlh1L9I
	gqpBpkQmmmo/2l0VjNDVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797024376; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:gjcdoR2EQopXov/YylZXR6nahkBRieTfb8zXKxXSZ8W0Wio
	gsgf38N0bNpdW5az2M9CfF4Mkka0aYlK3h2QpqmiafWfcFx6j6DH226NgeqLPIFJ
	ciD0rlZj+w/PJW7CqM6p6Qo5dMu+EK9bAzsh0jZ9Q+Q2xfGa8JdvRukznxRzPrZs
	a8LeO+Od4ep5ROVopicwPPzRzOq5aHUhjcFKXKBq/XuIucKzbP3mq6jK0iymyBgY
	ViMDtzis39km/gE+fSY8dFF8FkiCMu0lAe60yeD5dv8e2qjbMOnBRVHXK1yfWCgt
	ao4bWHdTzL2w4OwRl/AsreBYWb6E4VXNEgt54vQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:geBU2ylk5b8iSatfb0xIoGzRkTh37yt2ypJljcGreSk=:TVmLoRyIP0U0wVPn9uPxpac8U8dvmg/YzRkW9/4oTYk=;
X-ME-Sender: <xms:bGocawcnMvfMLYERd5oZphw17F2kwq5cZ2tmea1UceoDEs57zLMjvA>
    <xme:bGoca9C7bTf9qYtwciZES-ZR4FfynnwZ_GdBelGZbDE3TT67Mt1_g-3SNunl_MMJZ
    AG79K2ky08nGjl-lBXICkPIYu3_MdIoq99ezTj0Ekq7Tjr3YSNLoNL-sw>
X-ME-Proxy-Cause: dmFkZTEQJ6LxGvFwe1PnDE+g2Q15OghgRprsJWcAvFT6xV8XfoZJnm5FDpiNRDK5Pp3N7M
    Zfp+dF4Eybd/5EHgvYw49XZyuyU8CblrxmLa51YnQSUa6lY7FEemgAJVNE+gNbO7TQL8zX
    RW3tMu5aAhrmMz/hao4bQ2dL1Ehh7XD+kKyK4IOHyJiJ8xmI0qgC5fHzmfY9Vbd5KaBwGN
    mIFxHGBuvIGxVOjNGEZ2G9IoouTh7bSBxlcVddFPzHUKkRdfmUkrZy8uxdZwSD2uGVRsRW
    AnEXiC4/0za1TcR0egngl8ndyYVviDDDldk5pIRST2asQbtCR9efnVZt5hlqQ1yrWz6KCv
    1pG1mnN9/NYM9MGqg31RjNfNxUZKeLdJMrewP0PWwDVIyxXuZsKuElQ/b9g5LV3b6mRrb8
    r/vxoGSex7Wvif5CFJmC3q+FFMC/1gbGZ0RRhbAweMXYrDxEZSurT5xVdBWFBRDlEL2JEH
    qwxYI32UbkiG1YZit9fIA9oKTO2QHiFTFSAMXrFvxalkSQoMknNeT+mx9Pywby4f0T9aTX
    dz9HGuGi7kNwtby4jvluIfQKqr7lcLjWwjQBycbikvvT7nRReS7aHHWxnTgRxlCVM5QP0C
    0btPrEcKwkJsk3FR1tRexYdWUgw6dxKsCcHfqtxi0P6FNNATFk4XPbPrgEcQ
X-ME-Proxy: <xmx:cWoca6-ws5takan60byUJBTxg0YKr8VHStf5jcXY-b4vJ_BNhmB3gw>
    <xmx:cWoca912tzIMk-Tfzmsnmm09UjXcIQVmTxHXnjttZFGKKDMtoCbGYg>
    <xmx:cWoca9e75Mp-Ny1OftHNTxmvUqgmNR4i6NYyMasJJdd662XEPogbwQ>
    <xmx:cWoca3CjfY-kh1WXcG_2AUEgdB16c2TJzE9XiPhHDdfMspxSzjPAwA>
    <xmx:eGoca7RnLaKsuHmMxAxQFj1M-DWgQPE4Lwto1DCCv2QBOzkdkG0hj2Ip>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8FFEF32A009C; Fri, 11 Dec 2026 16:26:04 -0500 (EST)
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
X-ThreadId: A3GrfuC-YVK7
Date: Fri, 11 Dec 2026 22:25:44 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "David Laight" <david.laight.linux@gmail.com>,
 "James Houghton" <jthoughton@google.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Sean Christopherson" <seanjc@google.com>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>,
 "Jens Axboe" <axboe@kernel.dk>, "Christophe Leroy" <chleroy@kernel.org>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Chris Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>,
 "Dinh Nguyen" <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 "David Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>,
 "Peter Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <7fbb1a2c-6806-471c-8520-214fe20a1e82@app.fastmail.com>
In-Reply-To: <20261211163818.108a6263@pumpkin>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com>
 <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
 <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when current->mm is
 NULL
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026, at 17:38, David Laight wrote:
> On Fri, 11 Dec 2026 10:32:26 -0500 James Houghton <jthoughton@google.c=
om> wrote:
>> On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de>=
 wrote:
>> >
>> > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote: =20
>> > >
>> > > If we could make "runnable without an mm" compile-time enforceabl=
e,
>> > > then I could get behind the static analysis argument. might_sleep=
() is
>> > > a useful preexisting analogue. If might_sleep() could be made
>> > > compile-time-enforceable, then we could make the current->mm check
>> > > compile-time-enforceable too. =20
>> >
>> > I think I'd also prefer a compile time option here, but perhaps
>> > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
>> > turned off in distros and mostly used for debugging, while
>> > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
>> > and by kernel/configs/hardening.config, though the default is off.
>> >
>> > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
>> > itself, as both the current->mm check and the object size check
>> > deal with runtime detection of usercopy bugs that can lead
>> > to data corruption. =20
>>=20
>> Putting the new check behind a Kconfig (that generally =3Dy) makes se=
nse.
>>=20
>> CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
>> on failure (and its checks are more expensive). I think many
>> production kernels will leave CONFIG_HARDENED_USERCOPY off but would
>> want the new check.
>>=20
>> So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
>> EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.
> Can't you just make options like HARDENED_USERCOPY enable it.

I think hiding it behind EXPERT is fine here, though not absolutely
necessary. The "config ... if EXPERT" pattern is common when there
is an option that is dangerous to be turned off for normal users.

    Arnd
