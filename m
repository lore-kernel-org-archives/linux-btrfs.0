Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849577;
	b=xwByQdLKvZ5g5E0GqTKx9KAsHNF7Wn+hLUkaIAZESnXHZxLEKMDWcIB+3qH/Y2NcQ/um
	 vlHu5YhSJXqAa5pR2bXqqjZHZeCbewaTvLIpgXOX6ajlbc4X6/noL1tGof9g06x6zP+8g
	 EonnpKomBsLigzN07OG4qpoH0VLj6VJCqNbUDzK7rsUpKFe9yu8m9Fdd4FEY33Qqn0jbm
	 m0tCYhpPzra6xAlGvJ/Pzy1te3013ZGwyYgx2Tf7aFn872icnPMwPDHoXM+q3Wd6Rph8U
	 Kjw3b0GNfEkDSm4AlmiwOx+lezDrM93C+HfzKO0g17PMOnTeVnDOnCax1NxWGxbiGCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
	b=of089oYk8bs2O6/BTtCw5bNHT/WkYIxYzWIkeVuk+bep4InzACzaz1x3mqoM9O6UIprR
	 aNXolW7Qjlpfo/q+Yy9WxITGxTOz4HB0qN8FMTj+XKCchpfxXLtSWakrwQ0pFg2e6y8Lx
	 5sF8yy94znBu0PhrT84rUG2w3xTqXlIAr7HCpKC7YYHGTMt6XcKuLcyXQ1uIqESCL6GtF
	 qOqU1uEST5PxLUXAbhyV+sTTaHrxr1QvGlofpH4C5wBI+Ibwx3+jKpH26gIJUZ1SyCd9A
	 q5SYTbFKKOYDeiyE8iCrBRaVvEUSpdDbAjMQDpjGmS+VO6Lm7pj5P2VKP16h0JEkyYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0894606A689
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0894606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso414529137.1
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849576; x=1797454376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=ei6VN6teZqQzEGmRL21VlQjZT6EM8MswN1/YwmurYP2U8+xR8qDFKzftrZngAcVvmI
         3tnvLkCKKdY+aAI0vUg6+ojzdvGpjwROzQDQ4vtPhP2n+Qv5+5a8q+ek/jKragwDvgSj
         8nOrPVe00+7p9cC9wCI4mRhd1LNrKo377ncVOmEK5i3XoNb59j1svtqzFyAYlydDMoj3
         smek+KCDGqrUYvPFhrUeqR5BwY6bAqMCMLEB/Xxhskha0OKbVjcUs5biZ6RDUko4PpUR
         apNnWpRPsubXzXiuZbW1QpN0OgphzevUB3fVLjuvC5bI77qlyB7qoJvlhhHoaYViUPYO
         Aovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849576; x=1797454376;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=gHuDKBre6lFAuGjaAKwUXAFw8B4iTLwh3UqdlltqtxJ9rZtP/o9PAvAv0CQDGZR0qh
         0Qdz5aG5ry1Sm3E5y09/vrsHCOZyEqTKhzBIwiBT7cKdoPfRuzV2ZIfHUrR0ahHGXhIg
         rYh8PYw4Pqadx9q25/z/ODszfJjuHdXIgg/yTnXOJgD1oksyI9NapKoKAd50yIFoFQyS
         o1FnZeWbJl39EV+M7AwM55FBAzRrNXm5JdgTdhAoV5tWXzt76O7zaG2/CVN0ze8Mhudn
         XvLX+PX54YpvnGs5jJuetIggscxu/qHPy8fIxeCB87Gj+OjVwNR7MOzrMd0CzeTqWoYP
         exdw==
X-Forwarded-Encrypted: i=1; AL+hErGZ2wpy5lZ0Wbrrd9wN5t40Q0fY6CwbfS/PoqZZ5GqkSXRLMDpgpibYGDH4+i+JasOCOhNm11wt13U7TQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmlYIjtG6tMfwUERR0pqAi9cil1FokWXCgqZidF6E8oS3HG55z
	jE5CkYc/CosVTr8og6ZMRAidF6FFdbCApms2L4PHO5E04j7oEeJJ54Hn
X-Gm-Gg: AZFdTZdMNgUj4Dn2VCr03FLTfzWtaQ5zdhUwpf4VEbD0tXC0lNE4kG5a2k747f3B1+z
	WjjimwE5m7M7G9cxoVcUBB7D/kHe+O28IFLBRV7vhbZsMEDYanW7iStjPiQo+IgtMDWSqma4Z7F
	4Xa/RSKrRnUvnUP8vImXGd6/Z09wOn0tbjmXQv0nuNWZIQjIFmIQ88QA4gnmbpgqyU6dMTXhYsI
	2eAC9oWz/2W/76kYZHX9t7J0hOlLHuAzI7MUULg58xl9W4uy19hIFhYUsI19a1TmKRBX+GjicJv
	/+eFXUGFI9oohMZs+Z1fiQDuOMXnUt/2EU+CC/WBM2rL4SVQsPmO6a5tS3rY89EqfFkKs0/B62m
	zDlfOXXM20Blu/2AcGJfW7LPqbEbAD1F2PqynTa57LgEzLbmpOX3dscZ8SfUY0WbuzIj2Lwrr9r
	HOuLbyn/o9y01071LHecF9ZCYfiMuRYI6OfXzK3q0AYtVE+DGceXqgbm318jzl9uAQnbala+5Rf
	+3O8LH4bb62jh+bFoV0AfqaA6xBd39v9a4Q4EGCb/BbuxyYRsRnNMNyc5dP+EmI3XqKNAJ73d7h
	6Q1f+FI6BrHYq/IeJ7TwvczYSa87X8rD0BVeQS9czGyaGCbMu/1URD3O/wpMOP8iu7/Hw+jKNlz
	duGr2UhS+UAeX1BY0Gq6BmvRfoMUmJSlpTA==
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr1788188137.27.1796849575691;
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm1290768137.7.2026.12.09.12.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:52:52 -0800
Message-Id: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
Cc: <akpm@linux-foundation.org>, <viro@zeniv.linux.org.uk>, <arnd@arndb.de>,
 <seanjc@google.com>, <pbonzini@redhat.com>, <jmattson@google.com>,
 <axboe@kernel.dk>, <chleroy@kernel.org>, <david.laight.linux@gmail.com>,
 <david@kernel.org>, <chris@zankel.net>, <jcmvbkbc@gmail.com>,
 <dinguyen@kernel.org>, <schuster.simon@siemens-energy.com>,
 <dsterba@suse.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <kpsingh@kernel.org>,
 <matt@bobrowski.net>, <peterz@infradead.org>, <mingo@redhat.com>,
 <acme@kernel.org>, <namhyung@kernel.org>, <rostedt@goodmis.org>,
 <mhiramat@kernel.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <io-uring@vger.kernel.org>, <stable@vger.kernel.org>,
 <martin.lau@kernel.org>, <yonghong.song@linux.dev>, <mason@kernel.org>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, <bot+bpf-ci@kernel.org>
In-Reply-To: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org> <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> wrote:
> Thanks, yeah this is a good catch. I'm not sure if changing the return
> value in this edge case is a genuine problem, but I'll add `size == 0`
> checks (two of them) in v4 anyway, unless someone tells me not to.

Pls stop acting over every bot comment :(
-EFAULT is fine.
