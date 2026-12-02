Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227604;
	b=W4mjf6TedzEhYY7VXaKOHSVD2+GcPsuuMujz59s3A4EBymweZEMYNoRnH7w9lLzRJPIZ
	 toRK3EY5Jjc7sGPVVIL0InBGReFk6Pf8Rk8IdRo1vFxMuIpZeGU9UNnzhipsFUAKPF3su
	 aFA1O2l2Dvu5EWX+/KMnuzUm7q8bNIE02aTtkfXL2gz/p4YyCGRsZKpniEdbi37qfrWWj
	 cUYxR5tmiXmOgT803lp3hP107n3IaFLoXfS47W4sN0VfbBaEOgnXmIlpA6Ptq5ZdEUtia
	 ZOPPyioGH76+9Oy5UjkPgyxXaORTg7H1/MwpQtzm22NWpO2qJQqEUqchs53bH8t6evg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227604;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=d6UFakdXganQDtJe83SFYjvbBNrcBBcnp5XxIkXwk0Q=;
	b=MefkormvJi4n/a6AGwcGH2AcY2BeM1Jot3rfVzC5OXdC5imeNsI4qQGAD5f5Eud81KdX
	 lXPPlSoslyNFvSsFRZHRktR8z/SzbnBVWp5ekxLaHrgU8smDfWii2SfXMVtllxuRumLBg
	 keiuZmq+7/7MfBmPlJQRZwnLHwx2itQ1aP4z/8lusXWSl0OLf/ZuivDtVooieYfTkzJIs
	 9pkK2LYuI/boO30rnNlZ16Yi1/Njl1CSSsxYaheP/cIzDZras7gOH5W9fLUTyGxn0kuzz
	 P0T8Zmok6ZyWDuZAfgJWRD6pMQvmpJKHQQ01w7Nb4yY5E0m2Ah14xwzp8N8MMp2y7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hWp/7PUF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBE3606A31A;
	Wed,  2 Dec 2026 16:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWp/7PUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6484F1F00896;
	Wed,  2 Dec 2026 16:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227604;
	bh=d6UFakdXganQDtJe83SFYjvbBNrcBBcnp5XxIkXwk0Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hWp/7PUFtg6BHZ65SUbT4bOKeDRyd/1EcMeHjUJg6VPgjn4Sg/dRY1CuOlgbnWzpm
	 NaXUUtBvtUHoHwDKR3wdPeRNvA7csSf+FQGStIaPpzIv+PYPOIOzOjM9E8AF4dVykS
	 E6ejfL2h5yDVTLdeYIE0L2DndozTpD6pxA7FKjj6F3kE44G2FhUriUUKwrFaeFCEyg
	 rMoDIV/0ZqOrjDeGdrJE8PCWzvd9QmpHSF/Owp0X0IXx1AHt7yU2c+QtSdrqdGwNsT
	 ZByJh8k2bXq+2dDxM8mJNqHgJ6igcfhDA3diHYA+z3XaZEYr8T4v9PWJ2vP3oRKF/N
	 hfYkYin5eVRlA==
Message-ID: <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
Date: Wed, 2 Dec 2026 17:06:30 +0100
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: Dave Hansen <dave.hansen@intel.com>,
 James Houghton <jthoughton@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>,
 Jens Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>,
 Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>,
 Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>,
 Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
References: <20261202023920.595207-1-jthoughton@google.com>
 <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
 <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 02/12/2026 à 16:24, Dave Hansen a écrit :
> On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
>> Also about the masked user access path, the principle of that path is to
>> be branch-less, the whole purpose was the remove the test/branch from
>> access_ok(). With your new check it is not anymore branch-less
> 
> Branches themselves are OK. The problem branches are around access
> checks because they potentially allow transient execution paths to skip
> the checking.
> 
> In this case, the new check forces a return before any accesses happen
> or any bounds checks are done. If the new check was incorrectly
> speculated, we'd just have transient execution doing what the
> *architectural* path is allowed to do today.
> 
> I _think_ that's OK, at least from a spectre v1 perspective. But it
> could definitely use some more eyeballs on it.

Thanks for the explanation.

> 
> I do agree with you about the code size concerns.
> 

Behind the code size, my worry is that for a simple get_user() with is 
more or less a simple memory read, we end up with 3 memory reads because 
we first need to read paca->__current, then paca->__current->mm

Other point, is current->mm == NULL the only problematic situation ? No 
risk to have ->mm not NULL yet not the right one ? Isn't it this that 
had to be fixed by commit 2520694e6048 ("KVM: Reject user accesses to 
guest memory if current->mm != kvm->mm") ?

Christophe

