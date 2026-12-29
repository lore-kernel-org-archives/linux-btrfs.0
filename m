Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798534658;
	b=AL1CMOjTyhZVyMb2bmUfuuLHALpcE5sW3sBvk0n3nEMhOmC/Ka1XVLXQX2N6Kdtrk8dr
	 UNmG7q4ZyKHGH+He6WBtp4AcI2IE4iSxoNG1xWTxbItdFC6Ld+Q2NyNJVSXd78b9lKePj
	 OYAYd9KjRxkkiPHuZjQzAHghFSjtJonC6eOhtD5GXyuCXL4LsYqqP4SwRx/J80ITSIoGy
	 XOXO85erxP2hTF154VFGs7Tgmu2wiY2/avG+uD43oTxa0tCf2kN9WHIa0HqeDXXAAEY3e
	 iAM1qMbQaiTay2tCTw/5qM9/Ky30RfEMtvinz+MQHpIBh/Y0Fm0XXJG1n9+ToXJVQwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=m/08V3uri+dtSNkc7MaAIgG5UpdPx163HAyKL4FlFgE=;
	b=24FeeroN+wOILR4Jih/O9g6OdKpgwU+n2i6xv2JPHEp6vaBZUQZ5rWfJWTKE4YRORdn5
	 CPDVzsWxondKS+JFQUtX8IP85uKQvMh466U3hDSWjGwd/rM+q7IAswAjnRpUaE5b3j4BR
	 K36w1JOI3RER2Xx2cBIM5zLgGn3fKqpuof+TIEFf0iXs4jBsMYlzeBV7VO1sW1oVZHDjX
	 BIWX/z9hw9VeiqKxw6qBfuVufFLYWFuUWyQziI6wQ56Cv7fhiWc2uI4Fs18OKPbHk++07
	 XsYXpN/Hlw5dtjL/dh1oILs3lCTdzlPuBrEOmSSBHcb0+D6fWYnf7Hlk9r9l1kIdlTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIxaaKXy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFFA606A31F
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 08:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EFFA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIxaaKXy
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so1239966241.1
        for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 00:57:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798534657; cv=none;
        d=google.com; s=arc-20260327;
        b=B2WAl9t78dlvtsD6kaSQfRjzmNtaQk/cSaRMTJheShRE19YrK2HKLTA9y/zFrLOcsg
         5zV+2Pb1AuuXIqwWwruVQdQO0KcT849eXCD0D8BcRIPPZEGR96kccOc/5ZtJP6o9IXeP
         1Omk/FiZ/K/tA4EfA9VQYbmLB/i2++SBjwA7E0FOmbqyJGD+QmEcyTBk0rGfhQMJGLr5
         P8ldpXTmAbSNtc5ywH/KWIuu/dqd3jBTIyowT/WEsRkjjWHbY78qOiHr9ek1po1zNwcb
         um8PZUcz/whzPrc2SEJwrADsT3eOP4FO6Yc2ATca+kPkDcXPF/CftbFCMP1TGYSYf2Ew
         yWkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=m/08V3uri+dtSNkc7MaAIgG5UpdPx163HAyKL4FlFgE=;
        fh=ExtP/cQvh3SMmMyUt+xQeqTiIsQAbu312buF8QEyluY=;
        b=SlwRfICKamq/tcZsb0gMY0yimaWDFElhM7yd7yc9O/aaqEoZhxs1Ag5C/dLaYGSV8k
         Bt4vZYiTg1i+5Q877UjiYY2Fg5fW8Vc0c7OEOHb4JKJHiqfNi+f3F/fhlRr+PhePVvvh
         Ej333awU0JntfsTav7g2Rl2jS3rBKOSiz/USdlySWnoYWz7IZcWy+kMRIityQRBgCOQm
         PApymvCFMBgW0yDo+lU4lFbhBUDhCog9/c5/3TcdL/q9b95IAHPL+wehsYZSGakUP5SE
         ZzjB7CQgI/cbIhGHmCsCiESjduJ8ftMKHQMhfvSKCQ45FebV4K1YzH2s17a1hiJAdlfe
         7xag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798534657; x=1799139457; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/08V3uri+dtSNkc7MaAIgG5UpdPx163HAyKL4FlFgE=;
        b=tIxaaKXyPIe7ZcjCMsUb7+hjh/Q3vCfzWp5u9DrqlptaKbojXjwiLqkrw8zxooUtGR
         0GgZjPDMWJlTT0PVdjwfZeDorVMVDF5uJxpYxlILDyzd6ggvJA3H/apK825VJaqoQRP4
         okhahDxzzMa8vihNasVmHIYmXewke0w5fG05RkX+x5juX1Ug+kp1Sp6WysctrWs1ow07
         fBstE+j/L6Jz/nfrdOl1JD3qt1heYkVD9T1rHS4kupq578+GhsrHXqwwPa6FwqfNk/+J
         Q5GcYD6Jk8oNXDLYYiyIz7X0blWkzGQ6MixJcg/3pue6GAcgPKZh9ik4UWm1hgeZFPUD
         5Mdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798534657; x=1799139457;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m/08V3uri+dtSNkc7MaAIgG5UpdPx163HAyKL4FlFgE=;
        b=qVl8OuhUsRw1wxQkNnA9Oi5ckV2nFYApISOSUbWpYA2M5yLeGIbPAOHlAgjit29kbj
         XgAVSBMiLoEJ3Vj4iVRmnZkXhx7uNoYmx/0xut9IDhrVAwAkzXX7RRtBcjl+KVqVS9ii
         4oNMMR22JWJSoqp5MT+TtXohHbPEUHzH+gO9f5X71226SCwSP70Tdluc/kX1Rz3fYNwA
         wyxsrG0vqye3O3CvWtNpDa+GEwnYF6KUCYzshW/cF2zNxiOqE678KIpgJ77cB0plNlNn
         Fve2o0o6Xq50ftmuN9YpWV+V2VD0NCUroXc1oC0qRU+8FjSHxo2UIcSTJ2Npt3026JBS
         DSHQ==
X-Forwarded-Encrypted: i=1; AL+hErH1b0c5reHRL8JXwVZE8G1BK+rR+JGBGY6J3iXn0w3Gpervu9PsY5eYPlqMf+c3E/pnqo4udHzTjFZrIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUebU7MdCx9M+1K00FpNmV3urFVbMTxhIuV3+D1Mvef+8dnrlK
	KLQ/mjACvcgyCDxHZ0rCZovLF9zXWOGLI3PF7hVSY32X/5PBo9NZVVodvbMAyfo/e31KdKIgGDm
	eXSxcijsUzgDqpacdtHSakVW2JQzOtHJZbMW95Aw=
X-Gm-Gg: AZFdTZcOXtxFgNC0JP56QBQV7kpE0SlNF2LtumIzzlpu4IJ9fFTepRiitvvQND0evl3
	Szlh+PSSWKDRRx3RqjGXvEGnXb8itRH/0KXludRmSRtw4t66CJRfSviAhSAxbvkgNzFwJgEV9B6
	bEhVBRQJgs2PG+x/hF9zKVgokMOY4tbusXe5JP4GFt7i1d5oS27vvkLH9UUrUIMatr0DhRXcFgN
	o0Pio5Wj8zQiL4rlB2JR0QYExsSRN7mZ0UnFj6DS3LTNa5Qab+1KWkMzzmXi+6bvfs+qxUi6wzk
	S05A5uItrKEvnzfqJwEnL6hMHV80XBLUjeXNikOxPYJv+0Ihd10/4TXT8FVpg2ehwMdcqxwqNLw
	f1NcCTdR9g+YLjFYzU/y9sZHe+LOurZqCOHtP4pVmUM09nsdkcmKisQvHGXkE/cGdq/0CL7blKC
	xlG82AJDnm6oPn321763oI40MDDq4ImmamZ+w4E2UNR0tjgEFul/h2nAxQ/kSgfuabwUxxyWreb
	dIWn6JyJeJIqm9n49gx4M0OVFuIBwt2U4NOpJ9kEoC28Ok=
X-Received: by 2002:a05:6102:158a:b0:7a7:19aa:f0d8 with SMTP id
 ada2fe7eead31-7ddc0122a28mr4945829137.37.1798534656943; Tue, 29 Dec 2026
 00:57:36 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 08:57:36 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 08:57:34 +0000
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
 Tue, 29 Dec 2026 00:57:20 -0800
From: Peder Bergan <peder.bergan@gmail.com>
In-Reply-To: <583b0d53-641d-46e0-9a4b-59b1038f69f3@suse.com>
References: <20261228-perf-btrfs-defrag-series-v3-0-3e1332ffd9fa@gmail.com>
 <20261228-perf-btrfs-defrag-series-v3-3-3e1332ffd9fa@gmail.com> <583b0d53-641d-46e0-9a4b-59b1038f69f3@suse.com>
Date: Tue, 29 Dec 2026 08:57:36 +0000
X-Gm-Features: Aa3M54runviW_zKenG7sYtZ2YR9Z1he7wT2S7WfpKd_j0huIBxA4DlSz1-8t1jE
Message-ID: <CAKHwh-Fyc9GV7h9H0RCqkV+oREhKAjTG+g9FcExTS-eHA+GSvQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] btrfs: defrag: skip readahead until the first page
 cache gap
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Qu,

I timed page_cache_sync_ra() on the parent of patch 3. On a cached
32 MiB file with 64 KiB extents, the 128 calls took 0.94 ms out of
1.36 ms in btrfs_defrag_file(). With 4 KiB extents it was 0.94 ms
out of 1.95 ms.

Sashiko gets the Btrfs default wrong. It assumes 128 KiB, but
Btrfs sets the readahead limit to at least 4 MiB at mount time.
On this mount read_ahead_kb was 4096. With targets 256 KiB apart,
the overlapping windows covered 119,232 pages in total for an
8,192-page file.

The lookup count also depends on the size of the folios allocated
in the page cache. Sashiko's count of 65 lookups per cluster holds
for 4 KiB folios. The probe advances to the end of each folio, so
a cluster backed by four 64 KiB folios takes just five lookups
including the one-page lookahead.

With tracing off, the defrag command went from 2.08 to 1.14 ms
with 64 KiB extents and from 2.68 to 1.77 ms with 4 KiB extents.
These are medians over six paired KVM boots, excluding fsync.

I also tested Sashiko's case with the whole file cached in 4 KiB
folios. The patch saved 21% with 4 MiB readahead, but took about
4% longer at both 128 and 256 KiB. At 512 KiB it was about even.

I therefore suggest keeping patch 3 and skipping the cache probe
when the readahead limit is at most one defrag cluster (256 KiB).
In that case we'd call page_cache_sync_readahead() directly as
we do today.

Would that address your concern, or would you prefer I split this
patch out?

Thanks,
Peder
