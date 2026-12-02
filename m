Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234125;
	b=fSj+NJS/KTSjk727GfKwgLPhreV1hdzQKjNMs6SF6MHQIvpuP+QNdqidsE3/DuLUnAga
	 vOYbhgL7OC+iSlnAw03nViY7SlgyT4xPmF2tUnsEJbLVtF4RHZBghIwfOYNPi4xr+S8ku
	 9ebG26nwQHqpxNYOzyyEE6CUiYj+HU9j0NDhKah2G6aR8JDCMXE11geWQ6vs7iROBny5H
	 67srgm+288SxvsIHfV2t3ZP3eF5CXxgoHN6JQhtHRQTwJBMeruv1RdfuHlWyT0MzU641B
	 IJRNbs5j8l4eEtsqLQ27SCVmpi1vdF1PxMXATLgpbW8GKq63iqiW8vunZDCBcp+/tcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
	b=Dutk7fP//DpqW3p7JuubYZxsC0nSV/WQ5ijuMBQhcfhPDkNuCDkT1HfNcUxXjlMfwbQ+
	 lAqmlSOpBfIb2pAqQTD+7Gi9hp52Jf3HH7oDS0z/7U0MfUeE4VPSRGdkYCyAJQG4BMThs
	 EZuygU9qDYVAzzNZPMe2uL1jUIx1FIe6n5MwDjQPsKXetCWF6AXLVDGHbGEplUIl4Uj3Q
	 eCOt119t1eTR/n6TVSsfX5YqxdFuaThi4egO0T6qpNM+2R2BLZ9L7Dd8jMrJNMKgtaD1u
	 coFu3e+bq3mD0PEG6zmVaMN/4qX6e4fT90qbNx2GmchP74sPdFBWwCLnxEAyuCIu63A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7XbM4F8;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F629606A335
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 17:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F629606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7XbM4F8
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5979076f8f.2
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 09:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234124; x=1796838924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=G7XbM4F8xKXbcBBqy/J/V3uMAjl48/fAW3swAoflcS8O55Xy8ya5eg7+fYE3m6rOd7
         4atpByzLv7DmrjhVdrmRHXaT/0eLGkdFfUqq3dK6ubkaJrqRsAWtEXi7lCZwAsYSIfcb
         x1FpQU/JqeqCYpkk8HNai3MZlgyCQLD+vBDgvvrn4HuNexD1GEu1joS3HwRoP7g7c1lW
         Mgl5Utpb3EgFLYxwZ5MXg9TI8jh2zXIqAsmPb7mCzb+5QoNKuvd01Bkhstr0LI/AOBKp
         iQ77tYUWgA0fhLgekO7zY3WMFiPRUhxVpUdpGWo08tKNWqkj4/83V26PPgH/bEkP+V6A
         mpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234124; x=1796838924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=w9HoxpVTVHzyeWDGttBOX2e1tDuKDaA0uhsHxhHh0/UEVQQaKx9AlS0E3kXi2ACNdK
         Wr031ukStISYi/uBXf1sLEowkpy42nbfd3yeqMWJrg4J6mNBjK2WEuJdiM9t11EXo+L4
         QE23v0Wko67uYwROTdbJ3RJpptt3achI3zG2qwRTv32KSStPIX5hW0Gso8TOIAEYyE69
         MaDuK9LX9d3BSjEpNfFKkfJmCPn/yn9+3gZrZs16USepmGw8l4Byyfr4gnLgc07PlXr3
         WYAnGOrYCr5ewJoVmkJXv+7w0wLWfxeGs6WBQdKQKXRfjgZ3UgyxmqqqnX8nq1DWH/j1
         HhsQ==
X-Forwarded-Encrypted: i=1; AL+hErFdNNUaF3AHzqwWsKyphisE2MDtfLBAOzvcwxT8rij7RF5XGMt4XVa3ND0Kd92JwZPhahI8LFuVVKfOCQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z926yWIi+9mibz5cpqFHjIK9IrD81BaCFC0tlShvhf7Ml89XG7B
	0RT6xz9TkTOUK0xhHee34kyZXCxQZQgMHh/I3jcib6ZE0B7LxvbEpXiK
X-Gm-Gg: AZFdTZfqBUqwCeC7yrOAuMxPZ7mIzuLBufOokHw52EMKjx6MgINtjJsjHKvsGrzVetF
	zYYA2MrHO1FFtwOi4mh+WCdX8QmDH3nK/AmtQ2lUAyRX0SynKRfP7vKuTOjetGKNdejQzuSQ9Jp
	vHceir6Uh6V3og0aufxSeNPLxI4O+IVjVAYJssAm9KRvZQEppiGrBzIclGrJcI/MI2jFz8FPuaL
	XQAKfwI6BduDV7GYETxcXjnVRj8QWdlXK51datLMmqOGFHQ1xgUbPR5kPiH5TW4KefRzDoxjpAq
	tzBcTGCtgDXzjgY7rm3foRyolQX5wVarB1cudBwbl5PQFnZnJ/ozbhdfFLr1PylQ/zmiqQYUPXD
	jp5efxwu8n5r7hocFr9FxhrcGdq9pPTFoTF2a4xn5sd6o9oDvGB1KyuBrFw9fxOaodo7BzN9Mjd
	c28raHezTWKfzWPOlvsAKUN7NqnkXXpazRcCgGeio0KY7ZD+g4NUBAeheFmg7kfeAP+qnRIlNp5
	7D+zUYlY46KZM0s5cKkSlYMPCzyWZdNxacaPiKdsNDQWI0nD1bKyH4ejTuSP+l9z+oEmz8rqp6/
	AjKpelsWgmWSMx5bIrKsPTp72EUoVUgRalpK3ACajAb3t4cQWWK3r1mOrs7RA8w1mBjVHVD39/V
	WilNnxXiKDQ==
X-Received: by 2002:a5d:5887:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ac085bb48dmr76337620f8f.45.1796234123552;
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm137461f8f.41.2026.12.02.09.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Date: Wed, 2 Dec 2026 17:55:21 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user
 accesses without an mm
Message-ID: <20261202175521.7e07b477@pumpkin>
In-Reply-To: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-12-jthoughton@google.com>
	<20261202123552.32c99eef@pumpkin>
	<CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 2 Dec 2026 11:53:43 -0500
James Houghton <jthoughton@google.com> wrote:

> On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Wed,  2 Dec 2026 02:39:18 +0000
> > James Houghton <jthoughton@google.com> wrote:
> > =20
> > > With masked user access (x86-64 and powerpc), mask_user_address() and
> > > masked_user_*_access_begin() take the place of access_ok(), so the
> > > NULL current->mm check that the previous patch added to access_ok()
> > > doesn't cover these paths. =20
> >
> > Ugg...
> > This adds a conditional branch to hot code paths that are pretty much
> > carefully arranged to not contain one.
> >
> > The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> > than others).
> > (The same is true for the previous patch.)
> >
> > Adding tests to the unusual call paths is one thing, but not to the
> > normal paths which always run in the context of a system call for a
> > normal user process. =20
>=20
> Thanks David, yeah I think I'll put the checks back into the copying
> routines and leave them out of access_ok() and the masking routines.
> Christophe and Dave had similar concerns[1].
>=20
> The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
> measured it[2]. Let me know if those results concern you.

Try one of the architectures where it ends up being a real call.
IIRC x86 manages to use an undefined instruction and then do all
the work out of line in the trap handler.
The issue with a real call is that it reduces the number of registers
the compiler has for the enclosing function.

David

=20
>=20
> Thanks for the feedback!
>=20
> [1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@inte=
l.com/
> [2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBi=
D4-AcysFkw@mail.gmail.com/

