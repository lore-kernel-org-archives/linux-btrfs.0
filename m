Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281965;
	b=w960g7fstr9VXfbiS6GO77InXS3iChurGBr73t2yPvQkiC95nb1vKqCail3kY+/Irby4
	 +1vXnjnwfJgDfgSg5JPIkt3OQ0Ual5dlWyGO1fmi+ipjvnzETx2uIwnrnBnnSEugrxtg6
	 qFQDWg1WqYkZ5Y9g1ko3plkFqsGj7ItQqDGxJLdkc9ho40WuMQQUQW79nYaBsoSK2U+GP
	 N15+3ZXzx6imXtBrwLKk+UqxJ0GcW6TTjSBy+qooCnBBWtn2QcQEi9klxqtFA7c/h8k4G
	 PgMjDTq++6Lj0UeHkpbOXEc9tjSvpM0rFpOAsacI26PuVvtHvAGzdkL00k5H7kL3M3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gd0EBdqQrgFJtmw+hXthTegh2JELdLlLs5uBJplpKzg=;
	b=ENf8lezuzeBU19YuTtsBmY6u5AnDFNzawtIv4tRhy2cERGiJvuVLv6J7kJb9faOez+PF
	 8s7QgkteFSY59jxglSGjU+h/PZOr4qnRG0VQvR4Qxt66+2/TSLAOhd55ZLubG3TUzQ2X3
	 aVy47hR8u4rgGs0DN7TxyMhY4FKCwc7McuA+Oymv2FN0k3NdC7h2nnMKi5W2WKRtEZ7lZ
	 G7KpwFxwLlEXaxkfayroQo+aKjsMHlvdfYDBEGlRHQWW8rzBqg+tsBhnzcXyWajL8CYa+
	 bZYDIwaptitsdt0byap0r9SNeEzJtS5VFEUoVhrzaFbE4njJ7o/IgOMf6nK95DrmwTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnV9s1Uf;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23046606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 07:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23046606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnV9s1Uf
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f1a4443407so546265ad.3
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 23:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796281964; x=1796886764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gd0EBdqQrgFJtmw+hXthTegh2JELdLlLs5uBJplpKzg=;
        b=mnV9s1Ufo/YaggcUjl4tzLbpr+0NpuNHAISuF1kmSfPY1fy9Orz5vA/gqm7jMP7weI
         FHXhcPHqIvM2iYSgAoH53jM78Li1KTDSVsY3Fv0NzaRB2rVBgmIk5Lf87R7wHHdmgQB7
         9o+uV86EQ+jH0r7qW4qXUFfl+xgKmPskksg1WNT7q3oo2uXxTkTNFpHef19pd89WB2JN
         5HSiONbEzNMawzqwFCTD6XXcbSjyOOAcWY3UyHaSjqo2U/QNtBD0EnoSQxBVhmexs2xf
         e3TbO/YG2fYVZUxz5OFg5kRJTsvPiETHMsnSVcLyQsnDVnI8t6a7HLTulrur0rLWPaUI
         TIOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281964; x=1796886764;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gd0EBdqQrgFJtmw+hXthTegh2JELdLlLs5uBJplpKzg=;
        b=EbAt/B/5X75Z38fSOcvc2g38DRE/BCxl2ReW0skmGEjBy4geFsCnLBQ9EWDI1NGnHh
         z4mC7SVTC421s06dIxXAFDq5YlMOohXg70086Huc58gPhXCseNR2XJkGezLRINS7fPFB
         2a6Tb048+j2i4xOL4xM4gFnElujbcB626LWH5VV+6LGx5Camcac29nilOj8NQ9jcaXrg
         2RArTwnmKewqRb8ZH4zYJlOvDNHKtpOTPeYuWZkmj4SMq4RhlgvVZ+Yy4N4LK4KLU0ym
         IvecwAFjNmmx5DrPDlKY3MstviAYcgFH876V5p5NC7sHsISoOOZ2lMPfAiZ91YEBiHn6
         ADBA==
X-Gm-Message-State: APuU4Z/CDi9hG3o/ZT6msCrQkVxDLa3IoXKeF/BNCPA7o/CCdI2Mh0hh
	LL9f+Nlci0Pok6N66AUUY7Bdqkds7QLLYUNjj9otx2EMIn68l1bDuaaU
X-Gm-Gg: AZFdTZeSnFJKmUxPMrlqzaGCS6kjb2BvJ96FtCobjKK3ZyX7eSlPWXZ/RexsAdU75Y3
	/XcbQFHwb2XgnYJ3eJFIrcrnoT8n38faM814ecE04KBd0l/09AwQSUsrhG5WhW6EdpuhT352jNm
	IP0iQ/eU3hvi3OyBryYiXSvPX3r4fk203Ztcxw6PABzhCHuiflkhynCMc0Ji1ME+5UuHyaAb2dW
	iV4BarEoOmDvrD4lYQ7NypsUCWBUzZM4+QP9jgy7IbLeOkvoKmcynPtX7WoekmKcWl9QWvbmDgp
	f12D8Y7OGH6CA4OdLKeRgOZ/C4o0eor6WUKJkjgWKv9tUG+vO+4NidoaRis5sbA5ToA7gzuLmt9
	9vJjr9VRMMJmX3h9RJGaiY0zuhJ8HvS61PmuOR545Efzj6V5FiBtrJRfbCbSJfmheqIL7/Jj/bI
	5vPLSv3nThM8vfsqMmqw2YMvWVMgp+vKwdr06CJse19ZOLP+5Domvatc1PLoR6p+4iqYN3E4sLe
	WnMzzlkh2rQGJ2NC9yKrH9alHiWU4NVhaGerly2ZWjReEPwxGaSFxjIWHSlfgs7VqLf7FL0Nxw/
	iLJAkSBXgMnmUw35fdJnBPHGkcwpchqOWlPkLXIUoWrjSUybBGkXqn3uxDfdd6Jn9arPpvjoZfq
	d81xh9CQZuyr7UEGokgmsqHCPPUTaRa4PlxVf2boRfFMiZ6Fft/X4
X-Received: by 2002:a17:902:cec4:b0:2ed:18cc:d3ac with SMTP id d9443c01a7336-2f03f1767c7mr472966955ad.16.1796281964234;
        Wed, 02 Dec 2026 23:12:44 -0800 (PST)
Received: from ?IPV6:2406:7400:56:7a06:68f8:3f02:14c:d31d? ([2406:7400:56:7a06:68f8:3f02:14c:d31d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84364sm217750605ad.5.2026.12.02.23.12.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:12:43 -0800 (PST)
Message-ID: <85cbb7fe-079f-4492-a888-34ee3f4027b6@gmail.com>
Date: Thu, 3 Dec 2026 12:42:39 +0530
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
Subject: Re: [PATCH v2 0/3] btrfs: add NOCOMPRESS defrag regression coverage
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Anand Jain <asj@kernel.org>,
 Filipe Manana <fdmanana@suse.com>, Zorro Lang <zlang@kernel.org>,
 Qu Wenruo <wqu@suse.com>
References: <20261025-b4-btrfs-nocomp-v2-v2-0-628c1986f9b9@gmail.com>
Content-Language: en-US
From: Dhruva G <goledhruva@gmail.com>
In-Reply-To: <20261025-b4-btrfs-nocomp-v2-v2-0-628c1986f9b9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 25-10-2026 22:51, Dhruva Gole via B4 Relay wrote:
> Add three tests for btrfs filesystem defragment --nocomp: range and EOF
> handling, preservation of holes and preallocation, and inline eligibility
> and short EOF tails. Check extent layouts and file contents after remount.
> 
> Changes in v2 (thanks to Qu Wenruo and Filipe Manana):
> - Replace the private helper framework and C ioctl probe with direct
>   btrfs-progs, xfs_io and md5sum calls checked against golden output.
> - Move the capability probe to _require_btrfs_defrag_nocompress() in
>   common/btrfs.
> - Use a test-local FIEMAP filter preserving all flags, including INLINE,
>   as suggested by Qu; leave the shared filter interface unchanged.
> - Improve naming of variables/ filenames to be more descriptive
> 
> v1: https://lore.kernel.org/linux-btrfs/b99615bd-9b7c-48b6-ac70-d450a606388c@gmail.com/
> 
> Signed-off-by: Dhruva Gole <goledhruva@gmail.com>
> ---

Hi all,

Gentle ping on this series adding NOCOMPRESS defrag regression coverage.
When you have a chance, I’d appreciate any feedback.

Please let me know if a rebase would help with review.

Thanks,
Dhruva

> Dhruva Gole (3):
>       btrfs: exercise NOCOMPRESS range and EOF handling
>       btrfs: check NOCOMPRESS preserves holes and preallocation
>       btrfs: cover NOCOMPRESS inline eligibility and short tails
> 
>  common/btrfs        | 14 +++++++++
>  tests/btrfs/355     | 76 +++++++++++++++++++++++++++++++++++++++++++++++++
>  tests/btrfs/355.out | 45 +++++++++++++++++++++++++++++
>  tests/btrfs/356     | 64 ++++++++++++++++++++++++++++++++++++++++++
>  tests/btrfs/356.out | 28 ++++++++++++++++++
>  tests/btrfs/357     | 81 +++++++++++++++++++++++++++++++++++++++++++++++++++++
>  tests/btrfs/357.out | 39 ++++++++++++++++++++++++++
>  7 files changed, 347 insertions(+)
> ---
> base-commit: 3e1ee800e52a0f53d7d9a7809be1ffc80ec1788f
> change-id: 20261025-b4-btrfs-nocomp-v2-8bf8f633623a
> 
> Best regards,
> --  
> Dhruva Gole <goledhruva@gmail.com>
> 
> 

