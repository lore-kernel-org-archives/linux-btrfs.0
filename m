Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229096;
	b=36qoMy3yy8qPWo4+cVzWLHobKp2AylIvhIkq5XGlOVBPME9Rb5R5iU3q/ae557bHJJbK
	 hcadF6M+SfS/CCaWmdkPVM83r5F1Th1JCFpqsBNf8ewbofln8x/seBTJwRnvAEO/yQDDb
	 rS7nMIPJsKRNIVB8EeEHG++UuJPOydBgseDLfG8pzXxjF16WO1htCKWWIXnVo9GomsK4E
	 G/0Z9hBV/7voLkrpwKCxktND6YbV5jyvOW853h90+3bfPFzDpKW8pspUC5EmNJBmT4V8m
	 uXeVaaUWGSKLw2Vurm5o9bL0MJ4ewVOT46QIwGMmiORbBf6Efz9yEp9//K/hgD5/8eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	b=R1IxApGbCAPkvUtcgxy6A2eS6O/PF4hIvSvKf0YybA0jue8DKSG6xcBv68wBJWxyptAi
	 jt+2nHbdSEqGvvS+rGnYGInj11z81mlEx9HRxOeh53IIslvvyJaVdq3C8g2GRsVQxo8Gf
	 jDMK7J6iUk7GGuVDkMw/BjSMkyBQgAhTeCTSw7G7BjKFVRHGuhMi3tTGPq3vW1XUsRzqK
	 3nkEuEKdE7ReLvDEqiETCkzkuHGnx1QfIS6ww4p1VsJDNBqLkQRSlFjOC6UEKulOVJ2VG
	 JnZklZbexb82OFeQYGfLAvFYhVFnbJhcLUXuxjZ7k95DO5k2NbprmCbYRWST7r6Q+tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61D9606A32F
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61D9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c51bf011392so1000883066b.3
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=s1EpdngfANxJebGuLH3nS9Er8Rau/M82UaTQ2RYIMjXuKPgsSrGe8uxFaGxDd1a/sF
         8RENqEgwTQfW4i9AYyYSVcDSlPGzcnmdocttyS3AvA2sqPYPdaW41IJT37gw+ZOQ0SRx
         dHkP5MnBmvnoIteFiMD/TMwN1WgCt0NyxKYSSfg0X3LtSMOIP24aDbQPKdXj94Wlf/zm
         cOQrmLQ3s893DBiATEnhoiQILRRryhlRKTfKDLay7d1JrK1fHTxn58K+4WN7K+Yom2HL
         4NSk6tCJbzywhKBQoplH01SPoxyj2fsQ/IUiF7yTdIIL47GE0ue1jbqqM2hxjNcaxd03
         KWcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=PKFRaM51a5RImcfE7YrhtuomuODpYKiUe/zAwAqZRfs=;
        b=jgWe04wz8+AkNRjA1JTE1ir9LnbH8Tmjhi7FQLAXGwy10zRc1PZTAQg7d5fHmQIT0E
         D7N5Fe8Bw5Wbs1e3GA5heBmkGyKeHkh48vpsLHmKnrnUGK2QayWlBVxAHF5kh+SKWVJV
         dLoDFrUkofBdrm7lo8mk1iiujHV+Diy2y71f4JcCT4EatzSmXyp5qhTbc+vFtSaSQg3J
         XbTmdERXQTIePnTjjI0Ep1jrMIiKqHB6fESo7n1Tf43VpYwuANFgYkeJeYKG7zr4/s1C
         eTD4B02vsKV6jqQ30miAX+kXJnW4MNmhdzOOnEKFnxNI5eBxAY+73PVVQv822CdMIFo2
         XN1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=lYb7vWw5K+us0RpAfin6vDglY5oMTp5H6+xkhFh60bUZAePxeeAvZoR6jVLT11hAwn
         funNd8FxtVkrP5arMdQ5ZZxrTBGit42JuXyyrKqZRtruKKDGnvNQTne4GNzn46gSLnQG
         S68JV6Vxvm/bZV3+ZPbqTe4o+axDSiiy4yb14ztAoJG0N7eBwDyTshxoXJZamhWz82xM
         k9XhnSKBIkGEyu61UliCKgmL20+5FZP+gU11UOSUO+g5SIotlYUDf2FcGhJv4xfxSWEL
         8B30Tqt+YnpzgXo4yc3hqjgSLkmZ1mK4ov0lHI6ZNNyAMsJ9qogDJAuGI9CAEPTTC3xU
         prMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=h21wYky0r7uIMA1Dk7CUDZdyMtr45YfFcmtLTRPbcoYZyLKon/dkwTmtFIGtx5qY8Z
         Gk1PGClDGXziYd9p3dw8ygpCdiPjiaJS8rfzlfvDH4cHyMT3VSLoXNjAlMZ3KhtReKzr
         BcU+zvRxYRbVkLmDZ9qlkqBbwUPWtNOtVqiM9iyCmCPwesbfxf7Vc1++gLnNRZedVtNb
         Ap9KHFmU7ILzx8QdlebFZoCVCo2ax+Sppm0DiPw29o1Pju0x2XCoNNKU6dNMrtXa9uqf
         cC4fU6d0qFRzDXXt7DLMCKquzC5PfWMSa2VxrqO+R3f2f+oYTsfJubZy3cTy/J8s6E9D
         THBg==
X-Forwarded-Encrypted: i=1; AL+hErGdTM1AbLX8bDbON7pYAfOI6k7xVQb2u65AEokvHVQWgh3KDGCp5UfrLJnWWb271DdV3QpQUTPAlsmSig==@vger.kernel.org
X-Gm-Message-State: APuU4Z/B3+ZbtotTDzUGOtLLscMUtWMCVP7aJAhEh43d803affBOE72w
	bsKf8f+PPXCqtfgXmToCtdOXZjGaPX8eXnfiOxgklEeltWQPKylq1SnOBbSdlnbowl8Vdf3VFF1
	Q5hAiz1+pMOtaOON5padbAQCJgdbGDbdjzVFOVjWG
X-Gm-Gg: AZFdTZc8Oa1UxyH5EsooyUXIbT0yoNtXExcfnMybULTqLqJT7+5D9yZKhWk+pRjHhpw
	FpYf93pLLf+Gh+BzIsEeTsFhscFXb3jEueelWkqA+7KQt3gJQC6npyx30B/MaPaKXIVAMVyuYlH
	XSeDHw0GHhgCdEYynvTi8KjfH0WElNHCYoiNHULcy4qdEVY4HZvyVjinzEysbLcaBXhdYPZphlM
	C6kEIBveDcDHJ6rAsBpe4PFm3iE50HLi+9ZBpO+kFfgaY5JqM8utYF74uzmhFq8/pyFO+icBynl
	KHUN5dOMj+GjBZufDWaIQfn2sZjKFDWidlFSmj+gZsv6crhb0yrq8rM+K6pCo5o3rrhRfhjRq6M
	cRZWTUu2JUFxOFmXX14XN8LX+mQnBGZNNLTSGeQmGVEate/VfSXTKCE3LfUjt5Pi8LgnEB2s9KH
	Qbk9SnuqLJ0A9rpH8EaqUNJK1kmM3ZBc0S3RUed+WZfEAkmK+P38btHOMxmS8xiNr3BNGDHxS5D
	OxDwTrN/c9fnLwfiejnNCaNRIsOLw==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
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
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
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

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/
