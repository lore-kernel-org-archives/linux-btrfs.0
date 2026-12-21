Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797887662;
	b=uJB7fOm+/0UIspJOI0su7kglXCliXC5CBW6ASow8a3WL9eLhiZGNDL10efLrqCX+9CY8
	 4+qenoHB/Pm7Uic5S/qRuWYPLLS41QnnxtrhE8Y2604Si3fgBGuxPHH33ydto3YQvpDNK
	 c0O+fx4a/6tl5FD6Ty+V7yCBDe/FhMgcHP0itg1KrRVLNhHicy2dwRWwhMxN4QLwihuqI
	 MjKfyFZl5uVnz7rhsu/yrqVFan/YEORUxU6e9eXNc6OUP4fe94dmDUCBeYnMmcogMMs8R
	 2QQwTYBxHbkVLrkgycYY9u4uHq89qKpBZMU7yP1Zx1LUKHyKkcpuCC13/+KTHZVzHiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=3CFJRwaEUVB+uUmD+BDHIDMGVT5WkOMb2Rg8/uBL5OQ=;
	b=nBmzvhc0DtKkUoxCaqoKdKgw9Gn3hjR3kIHe+Q4nScbL/0dImt+bBzn+FpoZrHHplyXr
	 XD+ByzlheHS5rDGSmNnun77HlNAIcs1SnLYKhZ9Y+pJfdLS6Q9KpjQ211b6CuJ7KCYoin
	 u8O18f0tWimH/1Wl6FfvmMrU5u/6tM1ct+wzYM/HPuAZEyeFQg7PZFYRggbqzL9eWXzkT
	 9aMNV+NIf89FOIsp6nUWO00nOaSBtbTvqFk2mrnE2mjjlg+AN8Spa0lDCg1/0scFQuJvO
	 Klg/v3Ga1NIrrwzPqGnIQu+maAYw6p/BT3Vy3hAeiuA/quegtoMW2F0UNgjWImFxkEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5Ul0tVV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AD3606A336
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 21:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2AD3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5Ul0tVV
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f0339ec561so47667e0c.3
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 13:14:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797887661; cv=none;
        d=google.com; s=arc-20260327;
        b=STKUAWL++cMP24veFAj6gyjF3Z+JBtwC5HPbngOkcE8q/fgLCCCsd1y5onNVVfoIvQ
         O0XfGQIZ+TULuskli8rgFH+dIoQXvCjwq1onENGkBI3XBO2D3xtRO8ssv/43SOMLZmdb
         /1x8kKsRtszGbAVfrDcO9Tj/pipCkFXcGjc2cMw9eWCj+5dl08t5f7O9IjWV5/MY4p31
         98OxXZ56am1Ddcs9LScjPWW3Yf99OwywZWu9xlIxBrxz/n0DaGLT5CwZjlgPQMid/Bvo
         TbcOX+5Msolw5UPVF4x/BsoZPHapsIcECV0r0+PCb4ixWJpF8lgSKXIbMjUcLgs2qAWT
         NSSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=3CFJRwaEUVB+uUmD+BDHIDMGVT5WkOMb2Rg8/uBL5OQ=;
        fh=hWroLlKYwcr3hItAEWJNrZkw3w2VskLYE+8TLKl0MUo=;
        b=i/aeq646cFlMRcA4qCWSfWNdKnKjKJIYpM9/kT+7H+283RSRi9l/UdlH4ZkKbdNCMJ
         7pdZq7tF8a32f8Arn09nkmDFPjJk8qzqjZGjVQxIf1YvFWhAcZOBl5EZEIhg6pL7uEN8
         s9P5+zdqaU2EQ/9pyGt8K5ituiF0tUzwre1WN+VYR4Pw5OzF7qY55ZNCm80SdKtau2fP
         E+xW2x9WkQDQTfCMWaM0tqQZjaqf01raHFzsOSGtA/zBsLcBIpWP6v14xaGoH9TZivbk
         j61rPpuGWcLItdeLhSU4/l8RiHA4k8Uk1Qjaq+cuWih7tazF2J32y/ooFAox56LDcULb
         UtaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797887661; x=1798492461; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3CFJRwaEUVB+uUmD+BDHIDMGVT5WkOMb2Rg8/uBL5OQ=;
        b=E5Ul0tVVGNmdGD2mrFPTB09bE/81LLhfcOyplMnrZ8S+PRH6psX/+AqURdQUrv5fqh
         q0AB3aQdy0LRa9H31rN6t/W6zqlT7fZlyOdrws9CVtJ9aUncb7vBln2D7hlVjt6YHUOK
         qsXbCI1DKXAySv6vh7xdnG4F85rKXzn/o66an2VvHMtvmPL5aKuXZQZutz1dBGYMTXwj
         I0bbO/7uKLYHghvIdvwIbSzzHeOCjrLuh4jrc/mTJr/oGhcUzQCoEh2wqYjuPc9A+OHZ
         gF4k8ecuWhAdZvDNIXeTz/QrYYgJPWparBFR3X51iVP9ahI03IDqs0o5pyNewRod3u/k
         Fmmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887661; x=1798492461;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3CFJRwaEUVB+uUmD+BDHIDMGVT5WkOMb2Rg8/uBL5OQ=;
        b=YSLZaT/vzQHX1QrumnwheOBLWtJTEUsOlb+poqLDcIPKKGSzPhn5mzCcKPMB246ezq
         /4mmbyOPDZC96sNM3hptFrA21XGfY9Gg/qpjmbIV4j8JApNK2aE4DnWL70TOFzcCUvXn
         UBA86PsWFrJpSmTcDWnRokaCjoGWmAMEPyxlvl1gvYfKTk0dykES9hCuLvhsLxxV9jAM
         C2A6bAoUxIR2VDm7GG+1fnPSQoye1gToZmt0AtuqxjCNIcIG6oObxoUz70Yj/xa8jSGT
         CDaNVVLH8JApy85TSGVcB5DBsYxXjTfp8BIvODvLZZf8rVRa4cY9tzKa6rYweFNlPooe
         gCeA==
X-Forwarded-Encrypted: i=1; AL+hErFcduwTfKQitNhDSuv9H6yGyL8nloPYje5fEWsgd8njA13cFVm+QKPE004JumExoc1UGcyZRzzkfDq0kQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHx/Et1HXlSkJh6yEF9RDUzJMsxP6Z43XZRuLUkA6nuItApnHlI
	bSrRvYqRhkc5W7rKSBW62VKuTgfVk59EsVTI5V/g5/DxjbSsRgUtsWmV0N/ld7huyBA3hS/pEJ4
	Z8Q8pLZl3BB560/Q/nUWe2qc3oU762VM=
X-Gm-Gg: AZFdTZcc5KDa8KddNZeTbYFJsl8pJ06IqkCghKmKD91rkX3mKwAEjpnnk6Q8R7PG0WM
	coVCIFEcQi9caKcszEdADZ15STwxyRaARfy7hpwIv1CE4KypH7WOcD2Zg/jgnNl1IqlF+RSBDqH
	VUEbItyhCn9J04LNO4cdjpTdbOYM8Bq3XWqZ1XVJYoKOYyzC1uQD6N1NGdXwXhMydHPzQ9qywHS
	U8zMKJqT4KLAI9sf+DZbD01DPB+xVYl445Puk2bqBx5Hl8hImbs9hILdlvxnnyeJDiJp2KczPp+
	DtQ8e84fhw22h/HIAxGCtiVa2hCl7oGsHiIfEpTUI4I56xIMunLTP9cJrr8X9tKxjD3E2QncfhQ
	ltWPHjqePm424WGkmA7PdyyzmGBh0y9yQy5ZDowcQw9MBgtBnZGYXMOr+IszzpxrlswDL1pot/h
	SgiOy/X9SSaxhdOFE6o1ikL96zuRtgMmQN4AhJb5Bf7h9nEY0znIi8LF6sq1SsJiKrhCMpkwtEN
	7tiTKyPAdAForp+QK3CIclfIA==
X-Received: by 2002:a05:6122:c9a:b0:5f0:3994:62e9 with SMTP id
 71dfb90a1353d-5f1d89450f5mr2836943e0c.11.1797887660799; Mon, 21 Dec 2026
 13:14:20 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 15:14:20 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 13:14:16 -0800
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 21 Dec 2026 13:14:06 -0800
From: peder.bergan@gmail.com
In-Reply-To: <f22fded0-113d-40d1-964e-842cb196f866@gmx.com>
References: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
 <20261220-perf-btrfs-defrag-series-v1-3-bfb7b5e7c95e@gmail.com> <f22fded0-113d-40d1-964e-842cb196f866@gmx.com>
Date: Mon, 21 Dec 2026 15:14:20 -0600
X-Gm-Features: Aa3M54q_OXB5f3eLNUcxx36T0FkiydaxVc1JW2P_YKYFib1wcPb5TEbM7-GgeEs
Message-ID: <CAKHwh-E7v601dBRbg+uY5r-py8RjQKiqcV=1Uujzq8qoa4j8Cg@mail.gmail.com>
Subject: Re: [PATCH 3/4] btrfs: defrag: skip readahead until the first page
 cache gap
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Qu,

> I'm not a fan of direct XArray access into page cache.

I've changed the probe locally to use filemap_get_folio(). I advance
to folio_next_index() before dropping the reference, so a target can
start partway through a large folio.

> IIRC, that page_cache_sync_readahead() shouldn't need to submit any IO
> when there is already a cache folio.

Right. On a fully cached 32 MiB file with 64 KiB extents I saw zero
block requests with or without patch 3. The cost comes from walking
overlapping readahead windows. For example, page_cache_ra_unbounded()
was asked to walk 320 pages at index 128, then 448 at index 192.
Defrag had only advanced 64 pages.

With the revised patch I saw one page_cache_sync_ra event instead
of 128. The last target still triggers readahead because the probe
looks one page past EOF.

> Furthermore, unlike you previous patches, you didn't provide any micro
> benchmark.

I should have included the numbers for patch 3. I've now timed the
revised patch on top of patches 1 and 2, without patch 4 on either
side. These are command times for btrfs filesystem defragment on
32 MiB files, before fsync.

  Cache and extents     Before     After
  Cached,  4 KiB       2.58 ms   1.69 ms
  Cached, 64 KiB       1.98 ms   1.06 ms
  Cold,    4 KiB      21.65 ms  21.30 ms
  Cold,   64 KiB       9.24 ms   9.40 ms

I wrote alternating blocks in two passes with an fsync between them,
dropped caches and read the file back for the cached runs. I used a
two-vCPU KVM guest with NVMe-backed virtio storage, cache=none and
a 4 MiB readahead limit. The times are geometric means of per-boot
medians from three trials per layout in 12 paired rounds.

Both cached layouts were faster in all 12 rounds. Including a
subsequent fsync, the time saved in this run was 6.9% and 11.7%
respectively. I saw no consistent difference with a cold cache.
I've added the command times to the commit message.

Thanks,
Peder
