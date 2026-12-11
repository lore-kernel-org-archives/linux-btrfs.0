Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003358;
	b=OkHQKO+BbIp0R6OQCT66hjVyLHxEqSBXgSnLotWzK5w7PVNWtQtIQLl/FwROYGN8cdVT
	 /oJV+/KNjpRVLj5bz0CpwTw8/BamrGqu79n643SWI/8xOVYiwX5l/knQ/opKK4kr0j8Jx
	 jug1SYKoZxFScgwPiVMAcjWOZbsYG26cmcUD5C3KJxPHw/oDv/vjU6eyi0855/Omw5pX9
	 hRlVecChtx3g/69gGYk67WmTQSvCFNNzUbpqBhUuRBia6LUh9Bh1OWCDuWuCh45HeoTAt
	 q4mik9+kDmc+n3HgMaC9YSk5Rs/aUAx2BcmRA0J8emeIidzY0TVMO0NtEFpec50lolQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003358;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=G95JVsVyTi5Cbe7ScnFQHrJq5p+KQ+FgerBo7IniFDA=;
	b=IqJuBxPfnmPGVArRuU+o2kHDZn+UAp9GpEDaNQGgT0e/PWm7Auv1Pp+ycAj/b+/FavjX
	 JRxGOLFGVnGovkyzzvEyDRTcziRsH87V+ijPz9P2O9SnGjVsgj8XrB/srG17DslJkwGQJ
	 GxQf1rr7sBFz/OJhy6mQXZaKRtWhDnBN2pEyuXClbtt87jJO4aSAK9suE5p7Ls56ZEgA2
	 IOLMCNKwl1NO3/trvRZVaoudWxM1hkBGvMC8XkRmyekIq44dyM8N+3Se3BfYeW7YTMXz8
	 E+P63M4MlqLLp5Pa3G7mX4aHgmYvFzPmuLlekRuiZKJQ+DH73uy5VYrIac+lEbYwtbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ekv5uaKa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zhEez3Ud;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD36A606A33B
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 15:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD36A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ekv5uaKa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zhEez3Ud
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 3522F1D0030E
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 10:35:57 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 10:35:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797003336;
	 x=1797089736; bh=G95JVsVyTi5Cbe7ScnFQHrJq5p+KQ+FgerBo7IniFDA=; b=
	ekv5uaKar9J1Ex+HGX953DtdF1ftwRw67Cy6VDRAOiI55UTFCuFjnum4aI+p6y8Y
	QSwJYggthGuHFiRmGXhpK+2A0C3dwDHbkhbrY0pCTmOHW5bZu6MxzXeGUOl3eJIv
	7vqSiHxZKlOnxunWsUf8QeF+eEPsW8D6vE59eUtIDlT9dPlJJ7/CNEKEYm32KrH/
	sMNoyb8WcwtumQcgHWnC3gLMN41fW9a8u28rX4/jnddimEh/kzFipJHCTr9BkIrK
	pl9XNAoTwSO3/DWso+7Ijzk5l6PeDN0cvA+kd+XGg82IlbNs7mYvwT6nRE4zHb80
	eLeRkKPL+6vnD5lvOLXDzw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797003336; x=
	1797089736; bh=G95JVsVyTi5Cbe7ScnFQHrJq5p+KQ+FgerBo7IniFDA=; b=z
	hEez3Udb9p6vaxFjtFW2eKlldnYb/RIr5/W3EqWVxTTUjc7hSu3qDTpDfSzSmWRl
	ZZwQvwrAhJ2DYOsF30vk7PvPtBdcIratmq12r6H3yN+7czbVPPbKq1qLysH+rvG9
	AUci65mdaB5Z4a5jXFsbkRXHvgXgF694EbDUg27+4F9hf1+Ex+WT77wljEHgPyJx
	71KONlBa1FLIP/ly8y/ZQo6TwUnJJOqXhA4paC67IYPTFZBwbfu1uMyd4yiMKjuQ
	riokqrr5vDPGL9g53xEUbAw02R7l7Gs/4iO22gExTokR78t5WmAxt3s/bG3P9UfS
	/DRf2oJu70C2+hQPINl3g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797003336; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:ioG1w/FjYDKEE5PHYZ2vMmVD/+suqZnHzLD2C8GDFBd+6IF
	E8nQR6fZrJkVVLsBf1GNd4RGRNoXdBVlKP5IsdzoHbJQiI/WQe1ICHuupZZsgVUg
	Zkw1yoQdTgdV8aOlbmUDPa/f6trAnPcxbar2+TkH222gA/Ardtn9I0EeI/syVrUO
	76I1q5t9/mJzQIJIS16tNYNHNqRKpfV50tSt5OwTfrHIuSSGx1HYOHnfyNgwUSGf
	SpiaYIzgFCN0dw3MX14D51K6IQbZBlDoGAGqKzgVGZU7MdBguNCtVXJvEvec3xU1
	wX5TmKg8En0O5C7RnhKCgQFzn9xMBhiryKXXRdQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:VIrmWrVCNDpG90AnNiK7GSq90cSs/Z5cmP4D6dUVuT0=:EKBzvZ7SOmO978QtM0gS2I60KClhGkYtKunxa1OEBas=;
X-ME-Sender: <xms:Phgca1HmsvJNn6sqZ1Yv5AjFT2JP3YDSjEFhXOAQrtBxEBxpOvgI1Q>
    <xme:Phgca1KqU33gHK-LAz7f1KZqDCNqVSzWYpImRreO4Jgf5B44qukIburiypvynL9qv
    LExn2OaMDr8liHoVrL69WWAIguDmUqW8jwACtMwt5QWnA7VCTSpQiVK>
X-ME-Proxy-Cause: dmFkZTGeO2WhjtE90leM6zqAOzrl8qBp43vtjMVxFLFe+B8X5PyhYsEW6IXvTkgnG0XYFc
    PhExiOWJK8nBBNokR6wUINbhtYopyTVcRZqLSZz3cmnd36H/cOWC9+9VF5uPB41cELqfwU
    v06qbnbudgxO0+uU7m4vto89j5RFLJ1sDSxFcxm4ihgpCOkPXbDN8rwp6f2QPgs272Jo04
    9kVz1lwxMvP+a4w7kfC9iyrI08U9b3yZ/ZMWhJqs8tu2dveylSltZ7FaXGwOfN2m7Fa+ZX
    EPLjaJKU9/HHEpPKqHKBiNVxnsjWRYE0epeASEYi42sCkb8+VqWPxnKMNGhfgdwPQ5dJgJ
    VukOcEEzYG8xgJPDrzN7ybycyJ3nK95cIgp7e381/laKllbfmGEkOwHs6pnfAivfHChGvZ
    oYXNyUnyuiB96ukaFukTvgcTq2cLlHEWVn88sY84UHt0cz8bF15hzGhhzBRhk0BIm18fE6
    Sv8CVTdquh32JS52jnYRz4V5Af4sDxNcWbaOib8I70gzA7wDpAHv6/o8sDI1nE84o0kSjM
    Cx5uN4pg/Ck+4dddhLvYlluhujaxeU2qOVRFHD0teSnqrg2c6B5C8Jhfz5xX43cSsPSA7N
    3dmTfmiyJhrq7s7v6SDgAniMrwOaUmI50O1n6WhPd8K1Z/DLwjK+KsBwOUFw
X-ME-Proxy: <xmx:Qxgcaz8pATNsAk3lmY8WG5rkz_G41R7K93sanlsz4VKYtPFW5CIE5A>
    <xmx:Qxgca5G74Y612v6vcuWtzieRx3gecqeDlfzxA3gtbZTWV7l-XSUKgg>
    <xmx:Qxgca6Khb1vuSyvMziaeWNgNxKj9A_k5U96tzWYCwTS6UrlzXMIWAg>
    <xmx:QxgcayeM9PEUG1N8tpo79zxECpJJn4zRi2zJMOrWKkABUTZI0LKHQg>
    <xmx:SBgca7iSye0haGi1skgdAv1K60I86WgzfZvV8DMOerh6rODJQrWnNVvi>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CAF3E32A009C; Fri, 11 Dec 2026 10:35:26 -0500 (EST)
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
Date: Fri, 11 Dec 2026 16:35:06 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Houghton" <jthoughton@google.com>
Cc: "David Laight" <david.laight.linux@gmail.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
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
Message-Id: <af2c6268-c084-4d50-9b49-560262d4dd79@app.fastmail.com>
In-Reply-To: 
 <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com>
 <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
 <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when current->mm is
 NULL
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026, at 16:32, James Houghton wrote:
> On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> =
wrote:
>>
>> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
>> >
>> > If we could make "runnable without an mm" compile-time enforceable,
>> > then I could get behind the static analysis argument. might_sleep()=
 is
>> > a useful preexisting analogue. If might_sleep() could be made
>> > compile-time-enforceable, then we could make the current->mm check
>> > compile-time-enforceable too.
>>
>> I think I'd also prefer a compile time option here, but perhaps
>> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
>> turned off in distros and mostly used for debugging, while
>> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
>> and by kernel/configs/hardening.config, though the default is off.
>>
>> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
>> itself, as both the current->mm check and the object size check
>> deal with runtime detection of usercopy bugs that can lead
>> to data corruption.
>
> Putting the new check behind a Kconfig (that generally =3Dy) makes sen=
se.
>
> CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> on failure (and its checks are more expensive). I think many
> production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> want the new check.
>
> So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> (To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
> which adds the current->mm check to the nofault helpers. The nofault
> helpers are meant to be callable in any context, including without an
> mm. So the check must be there.)

Sounds good to me.

     Arnd
