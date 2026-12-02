Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218400;
	b=kiJa1g8o5hDb/60QXyQzSBqMTUMGuWBs7mUuMUT+rDu8jgKQNm/lGv0gj1vYUh6GveDV
	 hILOI4C1yHgeyVzXprrnHNgZycuV+hM4zqD8wcFCnvaNYTjtnrvMwWsJ+jKzjEzSeLSiw
	 u6GFacwW++LAbnsV3Cij/dyvhde5eeG3lTt4yLzQTh3BV3LJe+SWD+nNl39HgGMSmzW48
	 UxdMExuCEvKRQYZwyeGJ/CMRRmmfGpMK72oRSAnSvn0e2Odk/W7U3H4DIhmOtl/POTonh
	 aVPxMqKkejrKvtpKdSGk80mTSfTrFUyuMy0PaJnXHB3Ncc7TIf8wmhB3q38pj2dzFbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218400;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=WeM1VafyU081F26uQua432FKgi3xVR7OO1ip5I2sLf4=;
	b=uFnBLWBLo1+Dq16vpa8hwneGTGaBcO15mHBqc2mod7RQva9Z43fK+ZpukihUNNjBFMh6
	 1XS+QuaFtfF4Vcd5Mx/9mGe36k4omLIUdH6POzk8cGNOPAO4bpvu01lmdJmxL8junYhVO
	 /GAKdz0aOUyJYWIHiYua2t1B4gIF1NNmaw63LLGBjDRQOCQafmer0exVTEYz0+ngxDS5V
	 fnTysDmW2x643+ATGQyuL0Kp5W8BgUJphBSbMmuL1Oa5LdXwY3KzBKrEGnEZPMNEtyqxb
	 BJCCoFIXbEVp/XNZXEK8fVsMJvH/gSZ0vPkWPjsFvV5GVFRZ7qwDECohnQqBsSeHF5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=s9+loznD;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D17E606A31A;
	Wed,  2 Dec 2026 13:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D17E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=s9+loznD
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0CD5D12032B;
	Wed,  2 Dec 2026 13:33:14 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 744D620011;
	Wed,  2 Dec 2026 13:33:00 +0000 (UTC)
Date: Wed, 2 Dec 2026 08:32:59 -0500
From: Steven Rostedt <rostedt@goodmis.org>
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
 Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Message-ID: <20261202083259.6a20484c@gandalf.local.home>
In-Reply-To: <20261202023920.595207-8-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-8-jthoughton@google.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 744D620011
X-Stat-Signature: wzugs7xuad5kfzjkauh7wfc94fk64ioe
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19MRORN6/8+1a4i4bqG8fwkcD3Xf0wZPEw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=WeM1VafyU081F26uQua432FKgi3xVR7OO1ip5I2sLf4=; b=s9+loznDyGSJ9jaNFlatjjsk4X99OuMMP6j4/NUNAqYSoYAvLTmTbjavJu/QbqaLTmiKz5dXbyVBM+WcK1qEpOy8SYcQmdCeRwYG2CnQRGs6CknrmIzpb6VgMp2qm9NKVMKQZGPdmrNW+2/pdTlEwMF5RaEAOsB5yA13TSXSuMs=
X-HE-Tag: 1796218380-486511
X-HE-Meta: U2FsdGVkX1+mbVAGsuSbuB06S6ngxVQulKjCKCWIPlVBs0cDG38L9kzvXJaw12Qa5x+nqtumE00qPr35US20Xi9Fm72HsobkBMSUudPBic2t5cMrDBDDNr1X2nJb26PFtEvREJtZD5f5lYZEnRmlZ9JtVsOHNHjt2HQ9f0U9wSmHjxNhuVEqLSXMrwS1ckMYno/8VIs8JIMDk4wdL/sLx9Y8N/wdXy54q8UpAkcrtcsqR19uSJ2wEgIuu+NeJJucGMkZT1b3TFIo99qsKKE+cThxwmNJ/m8h1YFqmHbltlywUlhafVRQZz7UkMkrF+nDOZA/JeA84DOIsWAtJTFkVP2ON4YuN42y

On Wed,  2 Dec 2026 02:39:14 +0000
James Houghton <jthoughton@google.com> wrote:

>  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> -		if ((unsigned long)str_val < TASK_SIZE)
> -			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
> -		else
> +		if ((unsigned long)str_val < TASK_SIZE) {
> +			/*
> +			 * Synthetic events may fire in any context, including
> +			 * kernel threads, which have no user memory to read.
> +			 */
> +			if (unlikely(!current->mm))
> +				ret = -EFAULT;
> +			else
> +				ret = strncpy_from_user_nofault(str_field,
> +						(const void __user *)str_val,
> +						STR_VAR_LEN_MAX);
> +		} else
>  #endif

Instead of adding all these crazy checks, and then we need to play
whack-a-mole when we add a new one that triggers the warning, can't you add
a helper function for this?

	strncpy_from_user_trace_nofault()?

Where it can be used by places that do not care if there's an current->mm or not.

If you are reading user space for tracing purposes, it may be done from a
kernel thread too, and that's not a bug. It should simply return -EFAULT.

-- Steve
