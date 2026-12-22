Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945662;
	b=jC30NqSUobDoA5LMvac7z8foHYw8uECtE6yStaZznRxHuUK61fUE2+0ZQgqzi700c53z
	 5qM5cC86V27iM8fOXJ6ePzyX+GW6nZ2x87k5iQ/IBdl8UxGxUviJY3vvvZ9W8A0VaYvrW
	 ISHPlbQb8XP4k4ClwLuwiPWm4+vEqQf4JT72YY/feqFohGzpNlUJoGLq29DIKkgPtzIba
	 wEgkucz6NCF5P03m+E0VxbiFI+NyLGkHegRkh/XIgMOab3qlCGlvxPKv+mD7//tHoba9v
	 VgROTIiVx2TGyz5bqaEeA3rv07RqttbgWz++e2/wzCXR4DLqkXFNEYSQLyBeCLRORlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945662;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=CTsWH0I2JylVAOOOK2c1SL2PpyokLBnBPlQO2GdBy2k=;
	b=uiIDHKgb3sAdpWTK+Asr4S6zH8enLqHnKcZO8m7e3uHpvdkhJQgTsZ2JvG+kh0lRPeNq
	 6OWzIUs6xJ2lyy2Lmqi1SGou6XGL4FNrEzcCVjdl+NiO84FP/+cITZtJdJfzg3C3UWRmU
	 Y7PAh3Gu//qPAVf/SWDyKd47mOtjtJmAEK+E9B8kJHpS5tLaznqqr6Mlu3YG7UWdRIGJp
	 KSPgoSdtO0q3E6kD8BDjx03ySt/pvCRBTRoshjOF5KLgYZq5LDma8MOuIrZ/j5N9unXSb
	 vTcb3rcG7fogR0nHrotQ7WoNQdPbEiV39O7W/3z0M0EGfgfPQnuRNH2tt6KMubJZ4Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=s4sAhZ9K;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BC1606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 13:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55BC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=s4sAhZ9K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797945662; x=1829481662;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=CTsWH0I2JylVAOOOK2c1SL2PpyokLBnBPlQO2GdBy2k=;
  b=s4sAhZ9K3ZPhus70ICFeKx2GTDbUxE3g7ZU+Mpoq2ncKM6rDp8SkxEzm
   aFLj3cbhm+gQbP2FsikwiAx6iv5LEzm6v6ZKKV+m/zpDmM6UAtOgeLJG5
   R9vP2HnvR57lmBQ5eSxuOj8b3VIVtEgsaLw898Dts9D4g/LKgW0brFPNs
   N5Bnt04C9CgCmQ2U5A1zRyJD9v5fnlh/zFDQOXjuLvVaVHWmOMegxTjmw
   ve0vIiAQneK7dK14ltQT5iBtMHZjbeHbWgs5PhgE/f4cRGi2GqsuUyiaw
   s8+N7pUL/IYqxv+bxlr147be0kX2sLD/1Z8q+pDWLh2eK4dwIebVoWOPb
   w==;
X-CSE-ConnectionGUID: HAvokuL1RXqYU+evjDjP6Q==
X-CSE-MsgGUID: fuE/5zDGQXy42rHDhP2etg==
X-IronPort-AV: E=Sophos;i="6.29,119,1794873600"; 
   d="scan'208";a="37653915"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:21:00 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:27602]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id 629d8b3d-43d4-47b9-96fb-0cacc5c8203a; Tue, 22 Dec 2026 13:20:59 +0000 (UTC)
X-Farcaster-Flow-ID: 629d8b3d-43d4-47b9-96fb-0cacc5c8203a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:20:59 +0000
Received: from dev-dsk-uaydin-1c-f236e99d.eu-west-1.amazon.com (10.15.22.141)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:20:54 +0000
From: Umut Ulas Aydin <uaydin@amazon.de>
To: Filipe Manana <fdmanana@kernel.org>, Qu Wenruo <quwenruo.btrfs@gmx.com>
CC: Umut Ulas Aydin <uaydin@amazon.de>, <linux-btrfs@vger.kernel.org>, "Filipe
 Manana" <fdmanana@suse.com>, David Sterba <dsterba@suse.com>, Chris Mason
	<mason@kernel.org>, Qu Wenruo <wqu@suse.com>
Subject: Re: [PATCH v4] btrfs: don't let metadata overcommit use uncommitted freed dev extents
Date: Tue, 22 Dec 2026 13:20:38 +0000
Message-ID: <20261222132041.847891-1-uaydin@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAL3q7H59Jijkdh7S8Des8Dzbe7fQq0U1ctq-C9mOUGc+_zU1Fw@mail.gmail.com>
References: <20261217201111.4005072-1-uaydin@amazon.de> <3fe1535f-c417-47fe-a24c-87bf68ef705c@gmx.com> <CAL3q7H59Jijkdh7S8Des8Dzbe7fQq0U1ctq-C9mOUGc+_zU1Fw@mail.gmail.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Fri, Dec 18, 2026 at 09:36:02AM +0000, Filipe Manana wrote:
> On Thu, Dec 17, 2026 at 9:12 PM Qu Wenruo <quwenruo.btrfs@gmx.com> wrote:
>> I understand this is a real bug, with real consequence, but the fixes
>> are getting out-of-control after v3.
>>
>> V3 is still more or less acceptable sized, but now I must doubt if this
>> can be done in a different way that involves less code changes.

Agreed. Below is a much smaller approach, and I'd like to know whether
it is acceptable before I send any code.

> So this code was provided by AI...

Yes. I'm new to btrfs development and would like to help make btrfs
better. I use an AI assistant to follow the list and Sashiko's reviews,
and help me test the code while keeping it to the
kernel coding style. v4 was largely produced that way from Sashiko's
report on v3, and I should have wait for all responses, I'm sorry for that
and for not saying in the changelogs that an AI assistant was used, as 
 Documentation/process/generated-content.rst asks. I will from now on.

> I also dislike that this significantly increases the size of the chunk
> map structure, which we keep in memory constantly, leading to a
> non-negligible memory increase on very large file systems.

The new approach doesn't touch struct btrfs_chunk_map. It adds one u64
to struct btrfs_device:

- btrfs_remove_dev_extents() adds the length of each deleted device
  extent to device->pending_free_bytes, under the chunk mutex;
- alloc_virtual_chunk() counts a device as using
  bytes_used + pending_free_bytes;
- btrfs_commit_device_sizes() resets it, after the commit roots are
  switched;
- at the end of a commit that freed block groups, the per-profile
  available space is recomputed under the chunk mutex.

That is 16 added lines in three files. It doesn't cover block groups
that stay frozen for discard after the commit roots are switched.

> So please take your time looking at it. Use AI more wisely, don't just
> dump what Sashiko reports to your AI and then immediately send back a
> v5 with what the AI gave you without thinking it through (and ideally
> also run fstests).

I will. I won't send v5 until you have replied, and when I do, it will
have been through the reproducer and fstests, and the changelog will
say how the AI assistant was used.

Does this direction look acceptable, or would you prefer a different
approach?

Thanks,
Umut
