Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840050;
	b=0KNSIDdvtHDl0KypAKbyeAy5CJZtZiEEh5kMtgRhIu6ODV4louLw8zSnmJ5wao7idFlD
	 Z8d0bzyY9gyL+HsSFwOjz9j6Re6gC5CLDp7ikaLvv73eltV5ln52TFjJWhEmWhaujbDim
	 I2HeM1JsR+4uHUTh0ZzdzXA0hd7GxYGSh+3Urm0LcLN5gnsGihICnLs5hVjuZMbNAIRA5
	 92a6Q/yQSBFix/UkZrQzVnDRvgYoToAuzpoTx94UzYv6YgQi3p/czjuJhMDDxiSW7hY/7
	 m8s45jrjg+vhbsnWm6zr2ofOcL/E4ULDGMX/+KyVzr2gWaPv0lVhpuWSaNVsrdMg9Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=WYU/8ZR+yNxquTE8vE+jXRngum+uN94xOgndUyqAzp8=;
	b=G3S5nLe9+LVI4tV/qJpYo2moVNyR7aqxeSWRFP14oQ0/mYFCh+qPA02u6wfLiAKTRl84
	 gndqlj6KXW1PUzitiRz8Ht1Iw2ytdTczzF+QNdSSkkuRn5gtQjHXVNwA6tCNzVSkBerOi
	 DW/frDN3rAM0VX6/NQw8jNzZNN+fdLJZdjm5HERyFScbrXoOS4bSx4Mf561emVNWq2bqb
	 NzL45WAsgbITwGw6kRZdt4wFuEeaUxz654m/SooZbPgHRQe5q3wlCrVB266l7KJsfJKW+
	 3nlefNfVDOycJ624FqDS2sRf0jmgxwy2tMVWhbBwbgDkzrm/CD04QJ7PGII9fQXJ/AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AgKAy2Ru;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A1F606A31D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 18:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AgKAy2Ru
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b595601695so10825197b3.3
        for <linux-btrfs@vger.kernel.org>; Wed, 09 Dec 2026 10:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840049; x=1797444849; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WYU/8ZR+yNxquTE8vE+jXRngum+uN94xOgndUyqAzp8=;
        b=AgKAy2Ru9k2OdADtAvG3swdtcGfDcPZ3RdIx3GZTsMUPNSWpWzosYIJgbtPHEHPqmN
         k4NR06QNwwLaNeVMz+XT+16sMUtFFnmA9uADJVDzE2ZTVW3dNU+CvN7gvGqdMOEAelsI
         SwTF5PR/LSqxwYj7foIxBOHGjzCyM4QT7t1iw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840049; x=1797444849;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WYU/8ZR+yNxquTE8vE+jXRngum+uN94xOgndUyqAzp8=;
        b=1nv7kG3HyJBMnvdlUTKGJkYwIfNIQrRFYwYbKbWoFKUuYsHlpbfjTNrwSdta73lkUS
         gkRqLo6XJNUY+n5hghNCLApxHVr6DVP8jrbAe9WL1eD+qKKLm9ccUenYfCFzbil7HA+j
         c5Gx8/M2OaK7SLSDyJqNSIS5qoZwYkLAc2Pfji2Ifwf3nN/f15jQ+VZ9lBPwYBdUVZtV
         wzks/XscxhtKj7mbFJR0pUkD2J15Q4Lcut2p0cIXSN82VM9prriXgbWS6+LMEXIVxc5d
         j0iq8NUWcZ4qwHp4RCyXwdGQjtsLWoI6wLv8GckUKPFkrmEKw6yj8e5JZe15z/2wNpVU
         PPjw==
X-Forwarded-Encrypted: i=1; AL+hErF7Myw3iYa91ucY9kAK6kXwmtTWeNXLaJaa6Y4oGXPuyRGkq82G50ktbiOFexjaKuGT2ee5rmz068uLoA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+kMX8hEOdlLl6A3FJS5LxzeKuBFMca0F+zvAjxAlbr0YM3xJQY
	Jy8s1oPUpZrvxCxS6DCAli/piGgxK8xtJsHvKHcp9v9WnoiuZForaqrPs8MRRyBX1LE=
X-Gm-Gg: AZFdTZed5tGo+k0CLSoInPGvYJmCILpEfHBY4JZKJNhet/UUd6nSeD/iofnMNDlnQlE
	hT+h5ghrdRdSMBTiknFY7qbXGNxfYpQ10m+cUoL0qcRvpdxMUpNhukVWXooZHAaG0nMbOjHXRXQ
	BNC8t6cJ36ol/+Y3tYZ/UvfM50itccGulmtKmKI+gjvD5/daWjUhh4jaCUKHHeIvKLnbgkSALUQ
	WXMMZ8aT7VQd7aTzFf5IID4xUKM0hNbqNHyOALQbhUJFrArTPDksvZm+gxmFsQEeRqwCUIYxWZx
	UPwbk4UAS2lgE1GNmxjvfjRCXnVTs41K6Rx5nyvoQHPrFMfcMhCPrYCheVCgtS4je3g+d+RXsyO
	MwLY+x8L/DMI54Z8QYKUp0ElF92+MGe9Nad9uA/NLnLgq9SNmbHAGmIHP+gS/PcogPYkFd6Fbgg
	j5es1fjRg9PoXUs0NMvDiSXgYW/0+Qhkdown6QIKuPHGC30fuCYUXSSKdRVWlCD1gFB6KzgTHba
	KftfIzux1Y15+r+nLVekLhxGaoYTwmX/rrIQnKDt30rR4AqlXaWJ0QPV9r71PWPPDHV2vud9SW9
	Dm1jkTlrCOfa70T16dWrOpsxVNS607QcSF39ozM6+d9NHgf/mwk4VrPhya1OPSHYOclV1bHF5qq
	BUN529XFwa5K15YiSyK/lEDcP0f7gwHQZ/j0X3v6vGo7D96ImVff/eu+UGaCyB0M+bUq4tqcGfi
	e6uCkrfUvmbqNkCf+jL8AVwFe2gZ74n7djyY+2WRHkvZ7rsig0IUy1aUdk42fESRWFgURUeb2Gs
	6AIGN+M5+cbG9dRPR8=
X-Received: by 2002:a05:690e:12c8:b0:67d:c1b0:5f53 with SMTP id 956f58d0204a3-6802d9747c0mr1393854d50.22.1796840049150;
        Wed, 09 Dec 2026 10:14:09 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf594fsm1651536d50.18.2026.12.09.10.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:14:08 -0800 (PST)
Date: Wed, 09 Dec 2026 13:14:07 -0500
Message-ID: <cover.1796839761.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] btrfs: Fix a couple of fsync bugs in directory logging
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
    linux-btrfs@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Filipe Manana <fdmanana@suse.com>,
    kernel-team@meta.com
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

These are two directory fsync bugs that lose the removal of entries. Or
that is to say, the removed entries come back after a power failure and log
replay. Both need some of the directory's delayed items to be flushed to
the subvolume tree before the fsync, which happens once enough delayed
items pile up, eg. when removing a lot of files.

Chris Down (2):
  btrfs: track flushed dir index deletions for fsync
  btrfs: drop dir index keys with pending deletions from the log

 fs/btrfs/delayed-inode.c |  64 +++++++++++++-
 fs/btrfs/delayed-inode.h |  10 +++
 fs/btrfs/tree-log.c      | 174 +++++++++++++++++++++++++++++++++++++++
 fs/btrfs/tree-log.h      |   5 ++
 4 files changed, 252 insertions(+), 1 deletion(-)


base-commit: f6e24e2cbcf16236756705615e22353f8723ad67
-- 
2.56.1

