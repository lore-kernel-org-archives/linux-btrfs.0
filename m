Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235287;
	b=a6HYRlixVPCtRtTPLgLFa+sCIRzrdFhUWE17ytxV3LtOzHdAV/8O1OWKC+ry2seZ7Lse
	 0elrjJGnipPH5epHhY+/RbOenxYg2NqDFxEj6r5uEnI3FEFTOjbcVgnaCCujBei0kR0IO
	 PBs45CRhJ7aILH0TTBlIJNYYeQeoWylriz6veELgIR3rWuyu46eCDupMhfmbi2Im0IxYb
	 mhGWV4KA9L/WhJo+BUdFpcmI0A2h2fmxN5CQjr6VDgHt6KeZa6GqYfOY+bfi5Zf2bA77O
	 lYLOiLEP3sp/dql4vAywUYXB96DrH1AAS2xaKchHrZUKWw05JTdtafkQi5nR0oV96xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	b=uC8yzHkJBWCVx72vaju6EmCcGujeRFd/fYCr0n8ryLNalP//p/Gr5b3Ben0rC89HvLfw
	 6LHXtqEnNssMcZ7FZ2tK/YkY9gj6mmURSkC/bBilHAfJIADb+S7jouLVNeoRftwBRME+x
	 Z1OqET/Guz0/aXtNj3X9RPZOLFbJO2AYbVVtVwCzufHGNNyJ/VcNsooMQ+Dyk1Vr0WIPS
	 1eYQbY+KYjluSI8rw6jzU+0GZFb97EvYAGeLcr+0lLlsrcG5xNnIcs1STxUzZotecLom2
	 sJFSosV7DCkfZKlFTltrrpgPRv4XLD9Js6f/pxN2pGMap7tzA/BQjYx4JSon3Nse4Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6CB606A336
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 18:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C6CB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c515369b627so1533506166b.1
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=OEFF9KosU/QT0OY6WoDOLFCUzzTL9iKu44sIjRnnG//C06Rfw8z5CUFQxJP07pWoQ3
         9dOBKpUWHBTuhnmQC/TLAPPqxdzCZtucmuso/HpNyP2+H5npgRd5zf4XFWVbDoq7rgim
         kMICeIRNMmiYFjL+MNQGcol3NRm5Hqs9BTOXHFZ5dxTXS5lcDMZC1medsOh4+1KuCni9
         lQjSCN1v6MYnzeJlqV6VgPK6la8KAlr3z93tSsCrCjoLeh714G4zJuBdpcwiIuMMB7HQ
         YYAyBpATRIknIR2qrszzN03H6Fyetynottg/q18KEBGuq6qXtAe2LgplEtxCe4TB3/po
         YnZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=bq/NOWkGOsv8fgEAbKxpwAAMJTW9idutsn+fyEPM23M=;
        b=haqeqH6iyHxXLO8FKFOBENDFDcjVDByl9jbdF8LKwVKzGP3k8cRe4mogIxBzMyJa6x
         JUfADGsCStB1A5VEOiME8Ipgxp++DEa2n75WHd1ff6uLx9Q8uMop+Uff+ayq3IxaKTUY
         0XGjZTlOHUd91HpEzV1dZhhGNv2nobv6YDiLDysQveaDj5Jv5rnbnulcV4CWQWELpN0q
         fZWmGaWE3p0XxwNeJAiTERuSi4xsx6S0Fx7wMuIryxnYPemfaJiBlOKMryPYKhqgM/Lp
         BxRPMLEWYbJqA79aJGcKXwKdE674rgaypyZJmne5J0aX/ZHNaHYQSA3QNYDaTgL2OxLU
         tCQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=HwNg62a8TZof+xIkHUpS3c9POLexjOwTiwkYtnu4RnJq/DkELuLiHZ1r9d8NrRdHll
         p2+LFkY/ZdcaX1+TkXhoPxXmbXVx4rb7QpZMeV44nsK9ftmh0AV1c2/QYCZNwmVJ+E93
         DV4wqNqkusiL400pr5t+FYedLV3+/8ycyKWTxXjIPiaAGRUIdFW2gNwi53rR+r+otbrP
         3QTIpTZ2Vpp1MejnFzaQsTl9Yilz2QYkG2sEdPsm9Dg/VZJYtFqF4ns4OWehrxDmTdIj
         RjtMiS6LFusXMuMlxH439JtgS1oQv6Qm8lsL4pXS9RBqAZ97imAJAYcAZTDZLvkZisKb
         cOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=Vt6QJ3ti59kWBuhbtg69/1Gz+2VDgoWChX8FmaH9DL2IITWlilnRO5qjR4cX3DND2a
         9a+EO/deChjSN4+RDebEDv8clHJPIEYIzr49Zs9QYg44UntfRrH135ZgUTVb8aHmzPTl
         QrmOLesQ6Wpj9pHwfcxSpzOA5SbVs9MarqYFGIxn+VkE/8N8rejNGvZ1qQEkxU0LAidV
         xTYhuTX/o7Y6Y+B2LhmE3zTQ3f4riPGprutSy/63COmWUV5yaxndIkyRdowatHJwUmy/
         fTJk8Mmo25sTxyIdY1Gov8vkAccK0tHQjrLP4dVD2GvTT4AQiEbPkXQkz8Re/FIUtM6z
         1OBw==
X-Forwarded-Encrypted: i=1; AL+hErGRihiTJGYuP9tt5xEF2kzI+ifxBjqWimbpT4Fk2g5cSeMvtIwEbiuwCpAHrVhXg0evek5tig7OjZsPMw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+h6ywApU4UdyXhXkzN0z34/tVamo/ocdKBb7vDy6EMNSZfCPSK
	DpoaCeQhoptzCpcR3H3iwht+q28sR5GsMyUOVpxFrw9PcuUo0mYv+S8ET5srb820IgftyXPSc0V
	EHFPIbSQnnv8i4E1zwNg2J8BSz97E/I+CcQ280eBb
X-Gm-Gg: AZFdTZdxytu1KNuCR1jn+n6mR82TFGn9m6c/UA2RSN2zsXJEkEii4JR6VVGu8bs2Huk
	NKJY8agjivuTdj4XNdAhSVK9JjbObdV7ARCjHHWUJ4M2Jk/eXpwUqN7ooD8QKlt0Sew5glCxzdK
	5LwYBzY6ou4GxlGmEhkMtW0+uKV1ARnrhc57J9jj7jpy6xP+jkqP7hVBcrDMR+rTZ48C2KL+n5O
	dj6Bwz41o2lI6/q7E8SrCh1cfMiFKvbd/R7blJwuv/iK3kZ9dehJD0/39MJs80WpnYPzIAJeQpK
	+8dgycBmf/zXY/x1hNKKwbZui31R7YKweoGrMVpd0kIHoiazDBfdfnrEwM8J+4rfcwpGeHP5piT
	do0B1VRPWQi4j57WO0dL3vDbCBaXrTAnU0fc5PJPOz++rWfG+VPBtSx2Y5P2kNcit/qgHPt9L5a
	U8l73EjfCYHX0+QREmlIViM9voRlagjh/qBwF7sKvChhzUf98xL7rskeX5f3xkWig/ZNiQSOdwy
	ReCSdMD
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!
