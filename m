Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424777;
	b=xZiFB0PMJJRzKHuYJjwRfzXWTswH8khe4o43x0qqWet3v5Dm9Ag+KzG3+yO/XiLriuHC
	 a4RzSH/EBYml5KYjI/QU9Ngkh1s3pMtQ1K0xDncCHy/FrJvIT3Vt2zrquadotHrdv2AQ3
	 GIoLbz/HXNuLOIxtthI8IB06CFzo/nsNqeBRCw3paIeIGrV5DRXDv/So8m9cc6/Mv21G0
	 5MaZfwOINlY6he8hB+zpgkZ7WwdkvnPMuqb0ElKfmu+XVcLJOO8wD5/P5Iz3NIiI5KBd6
	 ffOchtnbWqGVB+9W/HiKhgWFU65bE+h1+niB8rUdvjjGuuEuKxs82X8APlhzxDODJow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:From:
	 Content-Language:Disposition-Notification-To:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zmGtxa6M0P3H5O3FcPdAIec+Cqg35mz6lEF1ECYeNzM=;
	b=qgxCMjc1kE+cOkhp04zbstlQBLCvUPBCp7LRPxf6FoBxbg7JNhrr43Ln8komIfoBoPRQ
	 dJcI8y7MHZPRcKzK0Pz9wD8ZXe3OOudItbEd5VugnspJM6X3zeeVPpgMSaByIizO/zCg8
	 MAcaA/g7Z88xNFCMQEVi0J8tYdn7lvPYKtV9XOGSZ5u/oykVPKa8Nj6HVr3SjdlLFPFt4
	 eb00gguPfnMP9sIuuq8f59coUtaRhWaoE5xU//yOR43A4dU2xLyRu629CfWhoe2Ypa67h
	 kbDmdxnH6WbQ+klRISTrJkNgUFJOvNZMMuVL/Q5taxz1l+oUJ4Dz8KmB4JZPBI5gUvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we5cppnV;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE0E606A31D
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 12:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we5cppnV
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so17002875e9.0
        for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 04:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424776; x=1798029576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to
         :disposition-notification-to:content-language:from:subject
         :references:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zmGtxa6M0P3H5O3FcPdAIec+Cqg35mz6lEF1ECYeNzM=;
        b=we5cppnVGZn/tVBsgP/KDJdfg90lcS9RoLYb+1vUn5skZCjDm44BCmVcxV4rAEjNkc
         StKZkUUWraZEyhKKtTnXHTlfv84/y4kua+OhALNS3/mXKE4SwWWXPJhd5KegjRRfZyM6
         ZVQSDn0K/cK1EbdPAGos16E+pn+8nYqXrAbWSR3imRSicLxzwZV32KA29cfUP4qxNa3M
         xm8mTQ4hEp2F+gU1wld0n7IkTlk2VFsWS5dQLCEBElIPnLeeoGHQLxao+Frhy3aYIAH6
         WA4OltIxoW1RPgXWLtH9AckBgxk7fZPUKcRcwcbtZuw+RT/ZCXuxzW1M+MApXTFYDWEi
         2enA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424776; x=1798029576;
        h=content-transfer-encoding:content-type:in-reply-to
         :disposition-notification-to:content-language:from:subject
         :references:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmGtxa6M0P3H5O3FcPdAIec+Cqg35mz6lEF1ECYeNzM=;
        b=F+6hNLE2RRjIM6uGhG25RHAYPIiBUEzTQO8t2uJvBMbj46bMkOcbl6rl+haMDDlsW/
         gBPz821rVuy39SpnAds+nTl9F2g/TJ+8wHXQWNcSiZtIbxpMRU5rnTlY1FAs1qD5TC9p
         OcJRdio6TLOfCGwVjrCE2u8syhkTmarWcAFlid9vaiAb04HVHUQl3siHqN51/+MBlViK
         oEjO9hKmvvMuthQDz/uwOE3gxzAeWukayxMH6nnerBpqc1oFmSoRrxPpsZfirSxCqF1E
         +Hb1J6MXdWL5YT7//E7tT2jpf5bFzwdopnJq5I3w3AwTiuxVbmVOcboK+SHS7ZmesA7n
         pdrw==
X-Forwarded-Encrypted: i=1; AL+hErHtARjmzJERMz9QyhnFPoC5B+kEFxsPPjusHWvfU0QZ2PCX1LvZzsc0M8+2z6R3oqQcRKIZVRu3ATBIqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHG6og/abo/c/PmfqfIOfYOgZ91vcKsd4PUy5a31K9TIb+XILZP
	Qrh770uUR7IBIGAoYj95VrCY25zODGsQycyUGzj+nBWvCVn7dEfcfF0x
X-Gm-Gg: AZFdTZdDCTm68sMfOvBy3pSItDs13ua2uLKW3zusUMCadOURJQwcao+/onr8QsUhm4g
	6RE3c1FH5NAHxFVJcZISQrGCPvosz84TQgdvIkQgIoOdmxo349qgWujcAuKK00qtyO6onMVCYnV
	grxeE2bqH2daZxM0rh79Ef+9F68zHEdCdXP/ey/fpc7crwNI6DfA5OgIFzjpHmLWy0pqyH3fulb
	akcDKODFvb93Yoh8nojJXqcOJYowxxGapovHbbNIijLrnLhcg6bLk6KLJnRjZEtkZxUUie5/oah
	oP+XBkvJmsYlYurMaPSuA4acOl4VLaLPMPW26TSPSqqsogYyXVqIPKMZtZ/5M2uT2lssJ2I0vbH
	HcAzGOe5Jq2iLUykkqe58TxvjIKyvel81hEpXu9rPxCeC6ZxTCwOngD5ewvV/9oVQcXSWC+1bwf
	r66fWkjgGc18NAFwV9MhqRNNgi6UtUFwTqOxIb1Q+5+HxJC5qfR3rwZkONv5WYxIAuMhQ76Sydj
	BWVn+plmcASoviFQTgto68yrPe3Zxql9OQXi4QAaUnZUmjkEVxCdBcBXdkKKvAwZ3K8SFugrWrt
	qHG2ba8C1M3tkd+arOqlcknHlX+ke/IUKVkqoMLu9v3CYUNFikq4zHGOt5jFUP4JPoFj77uBIRC
	JgWxfviJJEYf35ToPtNy6tFzoel/DYydw+KLhnbrDWjf+MH6Rv0TigWlS6hxA3FtexWyh04QkpF
	inH8bY/anYS0w=
X-Received: by 2002:a05:600c:3acf:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bd97590e96mr15625635e9.4.1797424775619;
        Wed, 16 Dec 2026 04:39:35 -0800 (PST)
Received: from ?IPV6:2003:104:8f02:f300:cbce:f0eb:131a:feb0? (p200301048f02f300cbcef0eb131afeb0.dip0.t-ipconnect.de. [2003:104:8f02:f300:cbce:f0eb:131a:feb0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm5614172f8f.40.2026.12.16.04.39.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:39:35 -0800 (PST)
Message-ID: <27491206-55b1-4181-a5fe-cd52e12e081f@gmail.com>
Date: Wed, 16 Dec 2026 13:39:34 +0100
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
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: wqu@suse.com, linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796980162.git.wqu@suse.com>
 <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
 <30e14803-02d1-4426-b620-6ecf3451387d@gmail.com>
 <ac2ca687-55d6-4066-bb41-46be0a3d3be8@gmx.com>
 <ac2ca687-55d6-4066-bb41-46be0a3d3be8@gmx.com>
Subject: Re: [PATCH v4 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
From: "Saverio M." <saverio.pub2@gmail.com>
Content-Language: en-US
In-Reply-To: <ac2ca687-55d6-4066-bb41-46be0a3d3be8@gmx.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Qu,

I tested both v4 patches on top of btrfs-devel 6fdc6382d96f in a QEMU
guest, using the reproducer from my original report (RAID1 on plain
loop devices and on dm-crypt, with and without workqueues).

Without the series, every shared-buffer mode returned EIO, and
follow-up direct reads found bad copies that Btrfs then repaired.
With the series applied, all modes completed with no EIO, no checksum
failures, no repairs and zero corruption counters, and both scrub and
a full-file verify were clean.

Tested-by: Saverio Miroddi <saverio.pub2@gmail.com>

Thanks,
Saverio
