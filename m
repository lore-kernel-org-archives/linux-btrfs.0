Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228627;
	b=AJJBjPLQkzAPRiOH6AUiGg/16GqZhuyzafRmwB9ptlxg4bmqQssQxvFmz98WI4pCm9M/
	 vUvMUhP9DphQY3Y9zcP681spVcCBszAIN+tWj6iPiyVASQoCNDjZ4n2XWE1eFfb3yeV5D
	 onTM+PRoyXWoAW/voksMts2JY3fUFjPCyJ8vC5lB18d1eELsKHwsPjzVSK2F2D9Dk0FiU
	 WYtIuOpWyFGXMWA2M6OUMTT5n/FDe50/PLVmLTwbr1qvjzbv7sUKLlpyrU0zr6l9QaqOW
	 ycZTthB6sIugVNMnDSH8E+E7I+1xqs0X9UgMGQKj3EF5FGnaxCSaTlMfnhrDB/5tS3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
	b=d/pD15HTYWJmJ53ntuOxlVPaI9GSYfXrforH5rkSV0KPB0bCj38SYn6UBL8aO7AavUrg
	 WSkg9+PN3TpapOPWnyKgUTXBI02rzSb4YqVnZ2tUGC+vUtwfBiVDsd8UENLqIke+9yM3v
	 31IMRfJ4AUv9HR6/O1BnWxo0F8YN3UFqNRzpPt5eT4XZffgC/m40y1ZaIxspQ9T1k2HLB
	 fihqiki5dN/0ovNlWh6ZujiQ2/Vl6nxMY22ezIWUMD4FEN+CMLRbsbNMAXf6tQ9h31BgJ
	 xZG7QS4RwDrR2Hogx2sAyIndRVwaUc3DVqqk+Kz2Q0+bvoECJWBznPF7FFhmmFNI7Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eZQyUo9G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4C0606A336
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 16:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4C0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eZQyUo9G
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51373ae637so1104335266b.3
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 08:23:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228625; cv=none;
        d=google.com; s=arc-20260327;
        b=saUOvE9zK78QFJDSEpdTkVF+trWAvRjppCpMbWJJOVnLtCP8vlhZBq7ZlBQ82nkXh7
         eHX+byOsu+1UMbDoZ4O9K/8rNb2uV10nVwhQxrIskNZraZiI2YAoscFaRCe0pYqs5aC4
         YmgC89Mlt1HGLDOcMBTAGgmcQGV2V7BneDAAmSrs6C6lNMnbKmYFISXkuvdbrp0gaFh4
         7mO4MYYwzntRqPvwLBPi2napedJa9KkfaeFejNJBa8+8lXpWbCs6yf/jkgB+Q9tOvqtA
         rYjdxNGCjd8lbC0rHsDUOUqFGCSo4Msy7MOvixZVPd0DUMLMu7gQiXYnMppyREfEPejS
         W5rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        fh=WRS05Dn+fKkLRgXmugh6wbJCPkt2Urop24a+r9JLDr0=;
        b=pFR9BkbxTFywtwrNQq8V+Qyqcd/pyovo98A4svR9ZdKU6r6D/scrdbSZxx+z7ElnB5
         w8JKpuDpePnZACF85KJB5eorpHLtLOHaVXmZmi5JgjAfqfzvlH3niQBB/5N/8NJ+g2RY
         bUOuDAQmPxREv1oiW2V6sY3fegYMfp84tQNFVcEdPWdr9SCRpL0ezRqWIjncqs+QgoCa
         auvUc2tA09Pty1yPseqdHp2+EwXJ9rVkmjPDnI2x3xFTR87WGcFtbXIW39uIIrqgAuAb
         gJ57XBi3h/qPsBS2nZVU5phyDJb8Rd/Gm9eNmTf1TEOPmlCIMBdroVr+dbsOW/lsud0N
         y01Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796228625; x=1796833425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=eZQyUo9GfF5u/laLG7Sv+uLvbNMgAs+Jy2cSyTDc07Gt0/tb/XTKFocTht3Oi2Jeod
         RVV4i86qcOm39YPHT00Wu7atP1niklcp7UGN651LFE2z9AMzx4mT4NYoTVxhdg+xEEbn
         BDxC+FUnbOOKrbZrhB7IO+RMbouA+qAIZvXuVEaLgA0m4I8cbzVz5BRaVdME5pkiTTUI
         jztlG8XtqK2V0eMYnrOMiJzQnvlKL8+IyzKoVtpog97VkfSMh1gLbbdqmPr0Tn/XSGxZ
         2li16DyZCoQSsmdmKbHDvpip82y1T4JNKUfTDpVhLpLRnvoqYmAZFNvh1Lujh6EOuO3O
         JElg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228625; x=1796833425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=Knd4pguXgpMgyd5kclGWOgD5JilC1vr9+nS3Y/y8plkXjkgaOEeXO823VLNpTa+rtX
         gaBgfiAdtKSxm8DG0cTO7UuYxWp93NxN4JdRU3m/Zsr95O3aUKARivQi9OdtQoZG/iic
         K5ru258dxX9cNmTqylhle6KGD7rGZBazZm+1dOcN41CeJWWgqBIbPSOr+fKcOigCPvxM
         iEk3UEGKRDyoRPg7VhGVv2ke4f3NNkQTbuTKZXg5rQuOqUgQx5C+hjnh2CKESZJvbCjW
         VdLRWUZxEIuGkcY77bB2kfMGUK8m97nnNlHFq5gPo/8wf8JXiBPYx2Aab4RBmfPWAJMC
         HkwA==
X-Forwarded-Encrypted: i=1; AL+hErG9xHYwMYxIRUgqDe3cj9/bHPSbdl4lq7FXs8FL7kHYTylOdmZ1UHk7XW36ttovyHYwmRfcEsSuTBZwAw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9MJqiJu0lsxmJcpf1mZHwdOHRldCP88SX7b7WzRbdz8C424Ywr
	lm5E4iPz67cVcDp6WWxHz+GuyErQpkSClIFmL6O0IipHxO6lbN2wMV26WPVPz5Ulq443+LoQKH1
	fJtthoMydKh/MqgdW+DnW1amvwV65jYbfmsMLCWYR
X-Gm-Gg: AZFdTZe3pGsB6re4zVHET48o1LWLua3rH2sX6qRbRqlqg7Qz3byhZb85f0EQ4o/F6i0
	uYAXrprVQYd81ZdZ5yuvizr3FkG3z/llh8fifBT4Wg+nIUYxDaoWQqr3OZa1yI9utVEccENvPeP
	6F7Pzeecgug4vlK8l21YAVTxHV9HGXQWzkMEUdzzIsCOsCBjXhpIFnKKo8/6RTaMDSH4iMrvcTL
	WYCJoyLsNeScreYi4YVB41kbYCIN50GK2M34abTbz1bmYaDCLJBbfXgB4ek8UFVkdV7nOkOl4NF
	OAgiTa5w7Y24ZmToAv0OPmf6opEuD3u8rZoKWaG5X94MaEc39kb9/hMPAIDEQIs7yCI5+BAUWHl
	mgfvQAxv7/MrW4a12VHaBYB/tjoRCwXD2WbEbalGTvx3RLJfSvqudGaAN3gtAdKsQXfBjpg1Tp3
	EvzDj/eCwSIleM8izy+dICPkNxlyHJES/d4iSiVhhY6fDHRUqBog97+qd9uDegRF26gKE5O2Q2N
	QlWXh42
X-Received: by 2002:a17:906:1d47:b0:c46:8063:220c with SMTP id
 a640c23a62f3a-c513a84df53mr1996816966b.11.1796228624521; Wed, 02 Dec 2026
 08:23:44 -0800 (PST)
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
 <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org> <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
 <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
In-Reply-To: <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:23:07 -0500
X-Gm-Features: Aa3M54rEzvucN-exrgwhQS48oEb8NB6TYWHteVRBx0lM_B4ZxbNrnUKuFgGcF1w
Message-ID: <CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4-AcysFkw@mail.gmail.com>
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Dave Hansen <dave.hansen@intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:06=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 16:24, Dave Hansen a =C3=A9crit :
> > On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
> >> Also about the masked user access path, the principle of that path is =
to
> >> be branch-less, the whole purpose was the remove the test/branch from
> >> access_ok(). With your new check it is not anymore branch-less
> >
> > Branches themselves are OK. The problem branches are around access
> > checks because they potentially allow transient execution paths to skip
> > the checking.
> >
> > In this case, the new check forces a return before any accesses happen
> > or any bounds checks are done. If the new check was incorrectly
> > speculated, we'd just have transient execution doing what the
> > *architectural* path is allowed to do today.
> >
> > I _think_ that's OK, at least from a spectre v1 perspective. But it
> > could definitely use some more eyeballs on it.
>
> Thanks for the explanation.

Hi Christophe, Dave,

Thanks for taking a look! (I didn't know that the masked access
functions were intended to avoid spectre issues... interesting.)

I am happy to go back to how v1 was doing it, putting the checks in
the routines that actually do copying (and already have branches). v1
also added the check in __scoped_user_access_begin(); I won't add that
one back.

I could put the uaccess_ok() check behind a Kconfig (that perhaps
depends on CONFIG_DEBUG_VM?). What do you think?

> >
> > I do agree with you about the code size concerns.
> >
>
> Behind the code size, my worry is that for a simple get_user() with is
> more or less a simple memory read, we end up with 3 memory reads because
> we first need to read paca->__current, then paca->__current->mm

For what it's worth, I did some text size measurements. :) From the
(quite long) cover letter:

   With defconfig + KVM, patches 10-12 grow vmlinux by +11,702 B (+0.027%)
   on x86_64 and +65,428 B (+0.15%) on arm64. v1's last patch, which moved
   he warning out of line, is dropped: it would save ~25 KB of __bug_table
   on arm64 (but add ~4 KB of text, and ~3 KB overall on x86_64), at the
   cost of warning only once system-wide, and of fuzzers like syzkaller
   reporting every such bug as a warning in the same helper, instead of
   in its caller.

I did some measurements of v1[1] as well.

                        inline WARN_ON_ONCE()    out-of-line warning
    x86_64 total       +5,884 B (+0.014%)       +9,714 B (+0.023%)
    arm64  total      +40,948 B (+0.10%)       +24,609 B (+0.06%)

I was quite surprised that v2's text size increase wasn't *that* much
more than v1's. I'm probably going to go back to v1's approach given
the feedback I've received so far, so if v1's measurements are also
concerning, let me know.

> Other point, is current->mm =3D=3D NULL the only problematic situation ? =
No
> risk to have ->mm not NULL yet not the right one ? Isn't it this that
> had to be fixed by commit 2520694e6048 ("KVM: Reject user accesses to
> guest memory if current->mm !=3D kvm->mm") ?

That's right, current->mm =3D=3D NULL not the only problematic situation;
current->mm can just be wrong. I don't think there's a good way to
check that generically. In the KVM case, the current->mm =3D=3D NULL check
would have found the bug, even though it was *also* possible that
current->mm could be non-NULL and wrong.

[1] https://lore.kernel.org/all/20261026215226.3713941-11-jthoughton@google=
.com/
