Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571181;
	b=ek0IzAhmnlomq9dL3sw6gUxErVgiDIWo//ynUZYa1OWdGaRdK/09CCOXByavnKNG+P2d
	 mh4Q4iIcQQB5/RxdCe+DzKa8HYKxkVTJZz8ZNJFz4AcnumDvKww9zOjiMZJLM6g4xSvK8
	 OitQmfT0BHTsnxMDjttlHzcsUCKOIKZD0rK/ZwA6H62VnjXUYoD3SbySfrTb2GDPUiBAZ
	 XQdeIrVhj8WrT6Fu9p5bxs7hjO7x2q7Oik49GmF+Q+1OWZyD4oDKrevEAYGOO4UlgDCTc
	 EccNo5dhShdUdAXFlhJRkWnzCe6W2Niv8glN9iBgx60aZCEtGpjfMenas3ehTWYIUtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FVBbkbNHJcB8Dt09IwdKWtzt6yDbz5KXnnbLzm70/zQ=;
	b=1wOgp3g65wOyWwnV7ugYh4BrdjyIFlm3qTU/UP2IbL7dLNvCkuhCrnv8l50kEoMNnug2
	 pTYPSlYl89/HpkCyn+EtbJYaw5w6wM6tb2MhA1ngt5YbLxFwoIwgG9huCMPPEdoX5MKLW
	 ft7ULbpHjoaI5HQ+DN7xSBszYJMHVol8VK/6IypammNdBvLzONnoVsjM4NuzPld5dINIT
	 f7y+7TGehq/djlfxJW9XnWCE1ZZ6j4liylLZBjz2MuN+Dcv0g/XwAJVClsFSudSu36GsD
	 XXc5GHhjvocAx75KcEWWcHXRVA4697lORZpmc6S1BpHTJOZvYn3gXmnetSJgdsEdhiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSGop7yM;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6466B606A682
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 19:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6466B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSGop7yM
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so47465775e9.2
        for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 11:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571180; x=1799175980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FVBbkbNHJcB8Dt09IwdKWtzt6yDbz5KXnnbLzm70/zQ=;
        b=OSGop7yMnp96r+wK36I3r6kPGyq2aPt5qf9eM0/X/gYFLE9hUqhNDGXUmBilTReYdR
         /MO3qrMH3ftyRe9Zr0ZV7DJwRT7G0plVeDEC7Yd0bR4U2YmRtxnDHzYsWEpPSJdid519
         yWt5LtHmg8zj+4NSwBO9VwAnujGX603rjQR2b4Vj5di2E/tiSav0ESGnL51tBtcLJQp7
         FKld2lCiptAFtB2hXLgCvUuI8T6UV7OtLodHzrgMXW7L9KQ4493o9NDXM3WDKgK+9Wxg
         r6mazvhSlTpKHwfoH2TMKCXkbucqqrskn/Xiqi6TV/O8Jln9xs+Nc/yJeIj6ugGnycRg
         QNjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571180; x=1799175980;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FVBbkbNHJcB8Dt09IwdKWtzt6yDbz5KXnnbLzm70/zQ=;
        b=ggQkzJiGOTNx0aaiPWEeH3dsKx/Rzl4dGN/6XZ1U6HCIo9zUY8Qt+dnWgUrYxhzdLn
         TL8FIpf6KwiR3PLZHSQi6zqrbUzZu3kVlBV+XdXZIzTKNGDyu3ShfoDUkdt0eStdUt4h
         UrhLt+cNTu4Fu/l5nZV50JNDXM7quJbukyYXfUO3koWr1kWqLefj3b0/l5/a5Ckv71rk
         VbX665uj2A59YobMJKpPqESVkOCby20//OBUkq2pQOMUOnzpAhmS9eZOTffFXKiv3eV2
         M5PTEqByp6nKhzSHq34lAfykKy9STBZKFnFWRyKEEW3fTHG+csMBWp4jGXM1+u6eNwhc
         YSyw==
X-Forwarded-Encrypted: i=1; AL+hErHj4CtQfvFzCLXy9E6Bwmpm/FgHSWm4BXL/RpW0WJq5t/i8ms9BKKflqnh3TY/JKSumVKlIEUmlx7yOgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcrm19Irlan1OY41O4w0yhMHwCPzcZMYrq/3XfAe+Ru/NvQzJs
	UTDQ7bw6AIVmSaIa1axh1tgt2Ot828BWj1h80KLZC3tD12BvV7vPVAfq
X-Gm-Gg: AZFdTZdpDKk+CBd+dJBOB8QwPVM9YPZBYU9fyrsp7WeW2UJpPvZfu2XoNDaukhQIJUX
	r3mb5PcW8z5fSHXMbQn6dTchwTG18MvKaAvi4un7fh4tP213FyfLMiGwpI2+myac/LYPfAZogmZ
	0Y7Vfv+u0+gr9q3EptxvGG32nVaK+ezajZ3lBj9A7i/TtMqoOWDcMRKCEy+LBgJueSoZRIJ1uWk
	7FacD2mCQCsJJwY/bCpscZ5I+O0r3JUOJOdccKwHX68oLldCZNJ4cNiK3n6sTY/nLstAgL6E4eU
	gPNyOYRo8YrADD0g/OMN9hmdhB7Si/6s+dCnSgdDOXDeskhc9mGlqxwLzQPhvv2UeDbZepJahtp
	0D1hUhGv28fTPe85D8IVlVtZZvhqcDWt6yizo46n90Mvr/UIgNxeRw8UfIwU3t5v/MQ9sjOI0QQ
	8zsNpGpZCg8UZVPifC5dZZPkFfO01uAwxjxTcZ7+gsqU8+oiMbBsBIRT2BorYvIrbKQ9q7PS9uC
	juQZQMkuci+0BQM060Lzrf5qnXPz33fo2YK7/b6iS1iGd+MQJ9iSj2/ex57Q8JEt8yi/bhNlty+
	itPG7kykSNzASTN5ucm8zGe2AjlBBN+9rlY8AtvFYTxqSvE3yCx+78B24HiIJG7vfgMnST+bhrd
	bjYEZ0S3F8lgq3bCEKJTPZ2os6+9gGS3XowxajR1ssg==
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdcf8c1317mr380905355e9.35.1798571179719;
        Tue, 29 Dec 2026 11:06:19 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db1d:ec00:e644:1165:1644:2bec])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm751733435e9.15.2026.12.29.11.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:06:19 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: mc@raidlab.org
Cc: dsterba@suse.com,
	mason@kernel.org,
	zhangboyang.id@gmail.com,
	lempert.fismus@web.de,
	ciro.iriarte+software@gmail.com,
	linux-btrfs@vger.kernel.org
Subject: Re: [PATCH v2 0/2] btrfs: fix lost fsync data after a missed superblock update
Date: Tue, 29 Dec 2026 20:06:18 +0100
Message-ID: <20261229190618.1727420-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229125517.90320-1-mc@raidlab.org>
References: <20261229125517.90320-1-mc@raidlab.org>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ Resent as plain text, the list rejected my first mail. Sorry for the
  duplicate. ]

Hi Miroslav,

thanks for v2. I tested it in VMs on 754436863abe, with raid1, raid1c3,
and raid5/raid6 with raid1c3 metadata. The numbers are lost files /
tested cases:

                                     base      patch 1   both
writes to devid 1 fail               24/24     0/24      0/24
device missing                       132/132   132/132   0/132
device goes missing at a random
  time under load                    600/1200  600/1200  0/1200

"Device missing" means that it goes missing while mounted, or is already
missing at a degraded mount. Your two reproducers print "new" with both
patches.

The log group of fstests has no failures, and KASAN and lockdep are
quiet.

With a missing device, only the first fsync does a commit. If the
superblock write keeps failing, every fsync does one with a single
writer: about 2 ms instead of 1.4 ms here, on RAM disks. That looks fine
to me for a broken device.

Tested-by: Christoph Berliner <caberliner@gmail.com>

Thanks,
Christoph
