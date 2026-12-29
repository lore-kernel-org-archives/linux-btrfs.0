Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573403;
	b=4JZbo1/BrqonSVhhgCVzudpSyrR8J6rZCyYKgeEi42psbmRzM6JQc4CRbMr1EiBfjjJ+
	 WCUZwlmNB8M98pScxAt77B/Mbzi1RckG3JH8YFl5PGVU+g9UtUrOP8jddtrLJikoqME8r
	 4KXa7QARs/nwzfPL4pVp7TO7ukpgJMm3YKoZy70x77p2SpREKDFZDR2i426Ho5eLVIR40
	 EpCy0ARYmMFY/pBGIbSQpxQkoKZ7VUUSvrBl8tvSmCyELjZ9RZhPN+ZMVNQU62l1QD9Sj
	 P8S4VCsqHEKHGWwvWwrJ+yWnY4Ylc8feZOe8WLroJ3kRbmBMRwtPkWZGeWce9zUDXVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573403;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mSiV6w5/Q4itL14amm0d9cYTBxMLnJFQlFolCHRoC1Q=;
	b=VeECo6XRLifjb07QMVgvcQThnXDIAP9+tAEF/xRMCgYeYcM5DdfXdV9OyEUeVl0h/XLI
	 1iaqU+1OL6l/VVujmeAtIhHhUOBT4lJagYv6BxQEIM5bTdh5DUUDqxvjCypN0wGXW4S8O
	 0R033LaX1I+ayXHRMsEOU7ww0Y8brUUk8+/zhOb6RGHzXN7VEUT7ZpT1fQSPiFa6MY25C
	 FqHoOXAUNMx9tWhLItFikw/pmDLYSlbwyfyY8ay+QfCMqW51OF+sYFIZcatyCwV9fP7uE
	 6N9Ag40OXhGEKDMrwgVp3ChCHs4GSFva42ZS5KY0Ef1sjPt3nVlbewBZyrAC+mjGdKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=H6a7fVUF;
	arc=none smtp.remote-ip=109.224.244.117
Received: from mail-244117.protonmail.ch (mail-244117.protonmail.ch [109.224.244.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A568F606A68C
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 19:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A568F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=H6a7fVUF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798573399; x=1798832599;
	bh=mSiV6w5/Q4itL14amm0d9cYTBxMLnJFQlFolCHRoC1Q=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=H6a7fVUFc774AFY6xHyOJfyBDhwA+9e+5KrS/yIbFpzjm4d8uLusDs97FfiVJL7Ie
	 xbNu9iTYnIAmV4vSyaoQnoHfYwEfBVVsTsMMeAUqYuzekuSUbRjFWUh2iIqAHbsxcv
	 MIE7n2QE23OD5rtchyOZnqx2/pRJ1bw5PZZMN6DrWIoV8CzLQhcKl4f80/jkEFHLIx
	 JQJMVMI05bpFBadzjeJhAY6tfp+pgyLbQy5t78ScoPeyrmYZureKfOzWM0rU1sTHGy
	 OXd4mx6RlnBWvfhQsC62yWp1RK4qis87s0rnDeSMtHcEBjuTo7nYbeABuPTrWFfJqi
	 TE8uRR2OunG3w==
Date: Tue, 29 Dec 2026 19:43:15 +0000
To: Christoph Berliner <caberliner@gmail.com>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: dsterba@suse.com, mason@kernel.org, zhangboyang.id@gmail.com, lempert.fismus@web.de, ciro.iriarte+software@gmail.com, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH v2 0/2] btrfs: fix lost fsync data after a missed superblock update
Message-ID: <k5Z5C4xlogQAc2VQgrar_sVaz78hNbk7ouGIaH0g5RvWrwASQp9jmK9zbEueCMXHzIXOMHesw6pz9Rh0wKJS5QoAg_TUQm4RzNpsxJUDxU0=@raidlab.org>
In-Reply-To: <20261229190618.1727420-1-caberliner@gmail.com>
References: <20261229125517.90320-1-mc@raidlab.org> <20261229190618.1727420-1-caberliner@gmail.com>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: acdc4574cc9ec5ee3821cde6ff9c9c4587cb8920
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Christoph,

Christoph Berliner <caberliner@gmail.com> wrote:

> [ Resent as plain text, the list rejected my first mail. Sorry for the
>   duplicate. ]
>=20
> Hi Miroslav,
>=20
> thanks for v2. I tested it in VMs on 754436863abe, with raid1, raid1c3,
> and raid5/raid6 with raid1c3 metadata. The numbers are lost files /
> tested cases:
>=20
>                                      base      patch 1   both
> writes to devid 1 fail               24/24     0/24      0/24
> device missing                       132/132   132/132   0/132
> device goes missing at a random
>   time under load                    600/1200  600/1200  0/1200
>=20
> "Device missing" means that it goes missing while mounted, or is already
> missing at a degraded mount. Your two reproducers print "new" with both
> patches.
>=20
> The log group of fstests has no failures, and KASAN and lockdep are
> quiet.
>=20
> With a missing device, only the first fsync does a commit. If the
> superblock write keeps failing, every fsync does one with a single
> writer: about 2 ms instead of 1.4 ms here, on RAM disks. That looks fine
> to me for a broken device.
>=20
> Tested-by: Christoph Berliner <caberliner@gmail.com>
>=20
> Thanks,
> Christoph

Thank you very much for testing!

Miroslav
