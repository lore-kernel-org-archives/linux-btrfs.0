Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230463;
	b=NywNMXqMqw01dvKHCR4U1LTh6DY8+rwpMfp9yUTqbd05eslstH7X/8ev4J+Z2aFrV65w
	 hl78qmnciliAF8jN+LvmZU46PxGR26E2W3FUAp967CDMmO4QkdGBFFeTqLpJHJJKaiJhT
	 dgldWbZkJcZUlcWqczwdIfjTe7OPZZsIiRMFzq1FkrEMz7YanbuG2wrK+NSz5BindLxr0
	 ++vSe9iyIShx8muPwcJWz3zcskm4KxQXfzoxDiosxBlXWn2ycWcE87IHwbJj2Vi3TYGep
	 KkjqDNELVOyBG0DHB9JRoRa9CX4qxzTcHNZNvUaPLye8Ewr3aCiIO7KrkX4sdkIXguw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	b=VGLeK+QeQRuNqi1gSdkSqpZInb+cZj0aYzSrByUHeUYQyeRqfcv64jmRpLATil+QRaE/
	 +VulSVr6kRXyYuyyQqqk9d+W4jkin+wZu+irT98nDy1SBpM7dRgYEmQNK7OewH73fRRUy
	 kavbEJteFL+EWBCK3I5bI1c97W6GPLsxZbo9Pyt2f2gSX2hzVCzsa8DG4PcWylMlmv3Hh
	 j09RDunjZDHDp3DCkpHjOYL4s2z5PDfbdLhlrsIwsnVGdm7Ant5XHe/DMpzCTBmeiOTMG
	 3Z1d2B/lmu5StwryWJo2rU6w9DzzarQXmJExhZdFz2OmdTxvnm/lx9eWB75RohiiLeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFC1606A334
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFC1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1645086466b.1
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=m3Dob7G1dSXIk18K8MC1LqD7UYuivhI/0d4ibkds9P5zC8peqzZt3S5dMR87mZFu6q
         zBdN4gKM0y3HHx/OIutc0DV1DJirXeyb+1vrhfbHngngzWNdoZhSngF0WP2CvTRWqJPl
         S3w0Pv0+yz4Kmcioo3WcvX3C8DWdtvGUaUEW1yYXcxJcbMXz3O0pUVDhcLKLID5mKN8J
         wLeoigPTplpwOpBs7GeQp7WLjuABfrQFtE7S/irc5vpJO/y1o0GsihcHpAEq0dKh88St
         KMWka/8U4x1v7llwBzhv9/EtGbESPGoXce5h383UGXy8uxHVS+9m+IpoSWNCp9OQcpvn
         tk/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=wWh30e8/SCSon55XUmiLVCbV/rZ/BQDhIrWvosx7UEQ=;
        b=K+1zKYA6C9VqIQmZYID4HmtGi/uU8mrP/pJMdayx6CRCYHcr3KeB9fslNqn3sZXvg7
         7EIaM8XHRIzNQ9ybME67C7hrli7KWDr6FcPxP7+2esV4spzBI0I8zWX5KKXmK78/FoB0
         U2MRxVOHWRTGp/L2NR4BQIomz3uIwO2+5i3MpzCzPiikerrCBM7fPbe9At+bTlvDsxrc
         wWhUYWqXihg9X7lLwEsICWy2LzBuZ2N7UX7WJTSq+3G65RQwYGzAFtBbSr7Vqk144gMh
         nvVgerr0FI1KPqZMa0OFAJ+6reEvebkqomwkPvtJUpyburFArkHmBmTdISd/bhlMJEHs
         xJaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=Fh9PnY1agGqTe7MCnQ2gLpY2lsXyBlmDbX8iZ5xiWhzD2YxpHQ+Gr1TWCjI18zUgcL
         ZiqhGqJn3U80lDl4S/3oz+3b1BvN3CoXGUlxYBG3qqSyhCC2l2biI5TuGCel5Dkcg+v2
         q6NKzFT9CzU3T7ytD64nKJh1HBY5d9tieb7Chn7uZDkItO2DByc5gDnrW5KkoQtVPTj4
         sc1kpk/0Hurn16cGjebmp1PpbIYuqZaYK2vJ7Lbedaaqk6ye8ToOAn2jlpRmuTigyQIE
         5UZcp5HXmmVNhmacMBHOE41BpEZCsLETFBexx28FmOgFmA45+jw7SU7RuTHO2T+TL1vx
         cllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=H0Lo1N2xc6miAv4mtWp/8HfZdnvGYmfInMM+oTm8FmYObrzho8Rjweca1A4v+eS8og
         ueK/LLDHdoNyagJnW1Wa1aobQVD1x+fxHH3Yq1wvydwkyrnAKacfFJvNUYuqOrr/bsbj
         3732AJj/NXf9qAD4eOHf6dmOmtHOq0v4a6R59JR+Tsmi4UT1f+2W4HYiL9o7jyEfnahg
         Uu/K5ZgrqQlOBGDPkEqUggQ18N87Fwa4N+tfsnIoXgmTwKv+bJfuQFbCN1UIz0X4liWb
         8SMX9Q3G0TIWcqJrvBtFZ7CRXQN5QVdPHUDLZxchoRwdDsCxaEqryRLF77s0h0LwMKlf
         xdMQ==
X-Forwarded-Encrypted: i=1; AL+hErFd/41SaIf/FGmz1EQCivB/HG5/WWaU33AWEc+ETAZxcZHLYqzPeQ2XHcisg0eOq/bSlvrf48jd+wuR5w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9VhoC753+vNhVa/zKlr5xICI49KYKGEz64GqqY7qZVi6iavojx
	wxVUYMb2Zsq4kR6W3r+s9lDx2DAfvGux2WlUqbMcxisXDzu5F6Z7fduISx73bSTs9KU5Kg2WVz1
	VPxfXVNaWowBPHPWqQkuGUSLNqbe8PHxDrcFKyuxN
X-Gm-Gg: AZFdTZcBqybs+yq9Did//P2SNyGXXkGMIIS6G2yOuiBRfKgOXWrOnOA9kgUYKXMA7qQ
	cZrGib0UzL8Fr91WF6cUEoW6Hq7CkkG3hLV82jshdUEHuC+dWC6Fcflh1oAV6JoBBoM5ekBrp6Q
	NE7M2jhTKNRm+21BsvE9TduC8y53QViE9JgW5lwRMxMyGXDTCWXmSo8SsXVbCkphwZ7lebiku8t
	/AKxiN+jxKwiS+2vK7eKLY9Ua7cxzOGZ6jqCBs8sbfIkSWohMH8mrUAaKkKbN6rt1dGEVEBtAbk
	Qlq9jZ61L+JXgvSvmh5+4yv/poaZzxeNUsARyNOXoEu0I1FbU0NCr2wRR5x4NLGPV1FCYGWP7C9
	8CqZtuZj+2eQMzWHnR4rVrPRvyRocE1kQfo8IArwNqAtce5tLsLHJCtM3W7KqwMLqclVKBXVyJl
	DqEeRqq0sJosAonpb2kfAIf2xc0oFt7Zj8a0XsJlJtl8iBqOnH+skqLi7nRzbcy9mfR2AYbyWBz
	mBklLmi
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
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
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/
