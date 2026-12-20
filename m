Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794297;
	b=bReovzXtvTA+MglvFKQO9IymznnUU9gqmJHAnCOx11rivBN6yb0yxgXjAdHjpKmpt5f+
	 31MEIDxO7GYnu8YA9uO1vDWuDKnDIBy/gs/Nv+IeCmCsgNloKZnf6ysD0H2z7F4C+DJjS
	 DBWK4KRI2lYMXvpCLn0Mto2njQcbmUU0Lqr4sGmd/GzJiehSetXcjTkd6w8ubU84bZX1b
	 m93PqdvLuyXGIFbtbYdcVpbx/68yWhrpI980jm9sCE2aSROVmt7hS4O8RinJgOu4DPfVn
	 w0s+fQn6JVkXTIOKP7cQARA4p0ch3OFlgX4LVl+VkeLMqY43x+8ewokE33va9FZnR8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hr8cd+Nh3P0XN6heZvFF3q78l0djDcYSecIXGnpzUQ0=;
	b=SK37tXelLAU7Uox0hBG/ZKAvQDLZU+mABfpQb9LEhd8lv4dqwTsJvUn14pbftxUht4gt
	 V56DTqUsYXrcSLSo8axUO8SRNy3DUt3CcKjRwivEXAYeadqmBTrTi70lUDr54ziHSxT3M
	 CycFendwdtOuqxPIXKTPVFSs4thD9qkuc++Z2hic570NFNwCz+MX6GobPIGGXzu3+9RHY
	 pUQf+VXbkX+0ETNEFQ87f0wzNeassEo6DpJytie6+xYVFKEpnENnazKHhYP2FAZVyr7qI
	 pDQaa2zB9vhG4uRmT2WHQKkPdkSPvK3U9ArWzNDrzAxqVT5PijNEFKS7Hl/gRM2nOdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cN3Lj5ar;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07EE606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 19:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E07EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cN3Lj5ar
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so21284385e9.3
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 11:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797794295; x=1798399095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hr8cd+Nh3P0XN6heZvFF3q78l0djDcYSecIXGnpzUQ0=;
        b=cN3Lj5armEOT0t+mMVoyZvZc4OntYYHoz4OR1jguepDylx1AL1rZOC1h2rc1XTjPxa
         VOuwxs1yEtd+6TtWJvAz5wLB4HWbxALRUO2DU7QIfcN3oUK0B617vMd50jYYPAYfD/qV
         NXJ32c7OwOgX6li/vtSc2+GUSaTSOI7UV1XKqUCIKYUZKYjSkzAFgjtZrsWBEAGzuRQp
         tmTRpF4sPs3tc182jXluT/4Uv8qfN+sAQcBG2enbJ67mrWSGj4YpQhokuslP1d8XoAIS
         Sq3nwpu/44XVBuFFTRXtVcbAvNgkGvDVwKYkntnHSfKRUtefg45mftH7vdbS/QqIXCi0
         eKTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797794295; x=1798399095;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hr8cd+Nh3P0XN6heZvFF3q78l0djDcYSecIXGnpzUQ0=;
        b=iWEpkN/9Ib35X382zEtvrAjo0GWnAmCmUCwIVPrgnJ+2M4PUdyUJA3Vk/NF+MKqFCS
         IaGUNFI/C8A8J8sQeCF0QR2dPs/MuZvgJlGvl3BVGqmB+txQtdF+AUUW7ZMC8yN7kb9l
         oxp1/LoTbhWeNx2ML4k8JILMR88MdpdqUH8l59S99e9LAi9mzOPCy/cMofYVjN8roun1
         0JAXoVmAO8SNY5S3q0ZwGE8AxNXkz22P7RPW4yyWQKCZQ1WQrJqiEqQdzJRT8q77rT07
         lKRc8bmabsFhreLCn16ghDaZ7+CkbQPdTyfd1Bw00zwsqk45xm8elfy2b08drsLn70fX
         S+uA==
X-Gm-Message-State: AB4q+uET1idqm4U1XwTyHfZyoqnBDAcKLZY9x393E8MiBkjPxB6Co337
	dIJOgLxpIuT8ii1yHUblLHerSS96DpWw4uBUQ4vOqPw5WNxXLkv4onmv
X-Gm-Gg: AZFdTZfLuYizYAzYZLwRbG1o5dCmco5eoO4KV9WdcXaKjL8695P5EFsz9jKXpq6IS27
	pjw8AptOVBkZCJcDyo5WgPGN3W3rzX/dMdl3nNIK5IBif7rr3djw7RvlVNW1dlIehQTtMIYHdX3
	Rs1UIlO05fly56S2OaDL5hJ/On2TYFRTK9jvvJQl92k6RdUfABorn2udvuzQSUavYDYqwTz+eEe
	354eXzl5g2xdpgvBIDnbxIfZx+pqcHE4nqBIR3biDf/zroDn+vyJ61d9lEZHzl+1xbuyII6ouY1
	v9S2C+rwFrz1BFw7cv/N5JNQYINjbXedSYESIAAL/eGQc/Two/CMqTZrwEn0420EQXHlAmo/nbw
	LxCgK+29Jz6x6xFBrpOGlGqnbPnW2kJ8e3ndiu9x8vEbVH+c96VEFxErmWZWPirV80SewB7Zeev
	VAuMBo8vAcDtYvj90r8ApcXZ9yQmCCMisqE7ieeNe9ta2qdhQLlTjHH4DFZGU13zzW0aq6kZe/Y
	FfJhKEavsh9Ahyf15sd5XVU5q4nhBp/E4WEySZUv6oJfcLozOkyY2T/NhS6Rkpnb6hTaudqKTcf
	hKyTzHEBFyPWckNQVyKZ5aIiKPASuRHCYb9L49Xmb53EJ9FkDKHXXNjnTcTA2VVaGHr/NtJcD/W
	HMqdAvwmFhrq8xrrkezKMEu6iRByi3cXWczMFazeLjtEyzI/EOCwcoIq4UaO52dc=
X-Received: by 2002:a05:600c:a46:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdb28a9dcfmr79454955e9.7.1797794295109;
        Sun, 20 Dec 2026 11:18:15 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db20:1100:ea35:878b:3ab4:9833])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm72612535e9.1.2026.12.20.11.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:18:14 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 1/2] btrfs: split sectorsize into datasize and sectorsize
Date: Sun, 20 Dec 2026 20:18:13 +0100
Message-ID: <20261220191813.1102331-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9eb239fc2296eca51494c60a3cceb71423cbeb10.1788417288.git.wqu@suse.com>
References: <cover.1788417288.git.wqu@suse.com> <9eb239fc2296eca51494c60a3cceb71423cbeb10.1788417288.git.wqu@suse.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Qu,

with datasize 128K, scrub and device replace crash here:

  assertion failed: IS_ALIGNED(start, fs_info->datasize) && IS_ALIGNED(end + 1, fs_info->datasize), in fs/btrfs/file-item.c:689

This patch changed the ASSERT() in btrfs_lookup_csums_bitmap() from
sectorsize to datasize, but scrub_find_fill_first_stripe() looks up
the csums of a single 64K stripe. I would expect the same for
RAID56_VSL chunks with two or more data stripes: the 32K stripe hack
from my last mail hits it at datasize 64K.

To reproduce with this series alone: data_size 128K, raid5 on 3
devices, write some files, run scrub or replace.

The function itself works in sectors. With only the ASSERT() changed
back to sectorsize, scrub repaired one damaged device (raid5) and two
(raid6), and replacing one device worked with both profiles.

Is a datasize above 64K meant to be supported? The super block check
has no upper limit, but balance can then create data extents with an
unaligned disk_bytenr, and validate_extent_map() (CONFIG_BTRFS_DEBUG)
crashes. One source is exclude_super_stripes(), which excludes a
single 64K stripe in a raid1 chunk, but there is at least one more. If
it is not meant to be supported, rejecting it would be enough.

Tested in a VM on the same base as my last mail, with the help of an
AI assistant (Claude).

Thanks,
Christoph
